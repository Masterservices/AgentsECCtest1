"""Révision v1 d'un livre à partir des remarques des deux jurys, sans bouleverser le livre.

Usage : python3 revision.py DOSSIER_DU_LIVRE [DOSSIER ...]   (reprend là où il s'est arrêté)

Répartition des rôles entre les modèles Dialagram :
  - planificateur (qwen-3.8-max-thinking) : relie chaque remarque à un chapitre, décide appliquer / reporter ;
  - rédacteurs (qwen-3.7-max-thinking, deepseek-v4.1-flash, en alternance) : écrivent des retouches ciblées ;
  - vérificateurs (xiaomi-mimo-2.6, qwen-3.7-max) : acceptent ou rejettent chaque retouche, jamais sur leur propre texte.
Garde-fous : version 0 figée (chapitres_v0, PDF d'origine intact), retouches ancrées sur un passage exact et unique,
budget de modification par chapitre, aucune référence bibliographique inventée.
"""
import json, os, re, sys, shutil, subprocess, concurrent.futures as cf
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from appel import appel

O = '/tmp/claude-0/-home-user/7b9407f0-d9f7-5a22-ac79-5e12ecb74dd8/scratchpad/usine-pilote/outils'
PLANIF = 'qwen-3.8-max-thinking'
REDAC = ['qwen-3.7-max-thinking', 'deepseek-v4.1-flash']
VERIF = {'qwen-3.7-max-thinking': 'xiaomi-mimo-2.6', 'deepseek-v4.1-flash': 'qwen-3.7-max'}
BUDGET = 0.15          # part maximale du chapitre modifiée ou ajoutée
REGLES = """Règles absolues :
- Ne pas bouleverser le livre : retouches ciblées, même voix, même plan, mêmes personnages (adultes fictifs), même numérotation.
- Rester cohérent avec le reste du livre : ne pas contredire un autre chapitre, garder les notations déjà posées.
- N'inventer AUCUNE référence. N'ajouter une référence bibliographique que si le jury la nomme explicitement
  (auteur + année) et que tu es certain de son titre exact ; sinon, ne cite pas de source nouvelle.
- Pas de marque, pas d'artiste réel, pas de nom d'outil d'intelligence artificielle.
- Les formules en LaTeX entre $…$ (en ligne) ou $$…$$ (hors texte), vérifiées : dimensions, signes, cas limites.
- Écrire en français, au registre du livre."""


def jx(t):
    """Extrait le premier objet ou tableau JSON d'une réponse."""
    t = re.sub(r'^```(?:json)?|```$', '', t.strip(), flags=re.M)
    for o, c in (('{', '}'), ('[', ']')):
        i, j = t.find(o), t.rfind(c)
        if i != -1 and j > i:
            try:
                return json.loads(t[i:j + 1])
            except Exception:
                pass
    raise ValueError('JSON illisible')


def demander(modele, q, essais=2):
    """Appel + lecture JSON ; on redemande une fois si la réponse est illisible."""
    for i in range(essais):
        try:
            return jx(appel(modele, q + ("" if i == 0 else "\n\nTa réponse précédente n'était pas du JSON valide. Réponds UNIQUEMENT par l'objet JSON demandé.")))
        except ValueError:
            if i == essais - 1:
                raise


def rid(x):
    """Ramène un identifiant inventé (R3-a, R3.1…) à celui de la remarque : R3."""
    m = re.match(r"\s*(R\d+)", str(x or ''))
    return m.group(1) if m else x


def chapitres(plan):
    return [c for p in plan.get('parties', []) for c in p.get('chapitres', [])] or plan.get('chapitres', [])


def fichier(d, n):
    for f in (f'ch{n:02d}.md', f'ch{n}.md'):
        if os.path.exists(f'{d}/{f}'):
            return f
    return None


# Livres rtc : dossier de travail NCE -> dossier de la bibliothèque qui porte les revues du jury
RTC = {'T0': 'rtc-t0-traductions-du-calcul', 'T1': 'rtc-t1-lambda-calcul', 'T2': 'rtc-t2-machines-de-turing',
       'T3': 'rtc-t3-circuits-sat', 'T4': 'rtc-t4-reseaux-de-neurones', 'T5': 'rtc-t5-lambda-turing',
       'T6': 'rtc-t6-turing-circuits-sat', 'T7': 'rtc-t7-circuits-reseaux', 'T8': 'rtc-t8-lambda-reseaux',
       'T9': 'rtc-t9-turing-reseaux', 'T9b': 'rtc-t9b-lambda-preuves-sat', 'T10': 'rtc-t10-invariants',
       'Crypto': 'rtc-cryptographie-et-complexite', 'Formulaire': 'rtc-formulaire',
       'Information': 'rtc-information-et-calcul', 'Ternaire': 'rtc-bits-et-trits'}


def remarques(livre):
    rs = []
    for f in ('revue_jury.json', 'revue_academique.json'):
        p = f'{livre}/{f}'
        if not os.path.exists(p):
            b = os.path.basename(livre.rstrip('/'))
            p = f"/home/user/agentsecctest1/bibliotheque/{RTC.get(b, b)}/{f}"
        if os.path.exists(p):
            jury = 'grand public' if 'jury' in f else 'académique'
            rs += [dict(id=f'R{len(rs) + 1}', jury=jury, jure=r['juré'], texte=r['texte']) for r in json.load(open(p))['revisions']]
    return rs


def planifier(livre, plan, rs, sortie):
    if os.path.exists(sortie):
        return json.load(open(sortie))
    table = '\n'.join(f"- Chapitre {c['numero']} : {c['titre']} — sections : {' ; '.join(c.get('sections', [])[:8])}" for c in chapitres(plan))
    rem = '\n'.join(f"{r['id']} ({r['jury']}, {r['jure']}) : {r['texte']}" for r in rs)
    q = f"""Tu es l'éditeur en chef qui prépare la version rectifiée (v1) du livre « {plan['titre']} ».
Deux jurys ont fait des remarques. Pour chacune, décide :
- "appliquer" si on peut la traiter par des retouches locales cohérentes ; indique le ou les chapitres concernés (2 au plus) et une consigne précise pour le rédacteur ;
- "reporter" si elle demande de réécrire le livre, de changer son plan ou son public, des recherches nouvelles, ou si elle contredit une autre remarque ; donne la raison.
Fusionne les remarques en double (même idée) : la première porte la consigne, les autres renvoient vers elle.
{REGLES}

Plan du livre :
{table}

Remarques :
{rem}

Réponds uniquement en JSON : {{"decisions": [{{"id": "R1", "decision": "appliquer"|"reporter"|"doublon", "chapitres": [3], "consigne": "...", "raison": "...", "doublon_de": null}}]}}"""
    d = demander(PLANIF, q)
    json.dump(d, open(sortie, 'w'), ensure_ascii=False, indent=1)
    return d


def appliquer(texte, patches):
    """Applique les retouches dont l'ancre est exacte et unique. Renvoie (texte, appliquées, refusées)."""
    ok, ko = [], []
    for p in patches:
        a = p.get('ancre', '')
        if not a or texte.count(a) != 1:
            ko.append({**p, 'refus': 'ancre absente ou ambiguë'})
            continue
        if p.get('type') == 'inserer_apres':
            texte = texte.replace(a, a + '\n\n' + p['texte'].strip(), 1)
        else:
            texte = texte.replace(a, p['texte'], 1)
        ok.append(p)
    return texte, ok, ko


def reviser_chapitre(livre, plan, n, taches, k, rdir):
    src = fichier(f'{livre}/chapitres_v0', n)
    if not src:
        return n, [], [{'refus': 'chapitre introuvable', 'ids': [t['id'] for t in taches]}]
    fp, fv = f'{rdir}/patches_ch{n:02d}.json', f'{rdir}/verif_ch{n:02d}.json'
    texte = open(f'{livre}/chapitres_v0/{src}').read()
    red = REDAC[k % 2]; ver = VERIF[red]
    if not os.path.exists(fp):
        cons = '\n'.join(f"{t['id']} : {t['consigne']}" for t in taches)
        q = f"""Tu es le rédacteur de la version rectifiée du livre « {plan['titre']} », chapitre {n}.
Applique ces consignes par des retouches ciblées :
{cons}
{REGLES}
Format des retouches :
- "remplacer" : "ancre" = un passage COPIÉ EXACTEMENT du chapitre (une à trois phrases, unique dans le chapitre), "texte" = sa nouvelle version ;
- "inserer_apres" : "ancre" = la fin exacte d'un paragraphe, "texte" = le paragraphe à ajouter.
Au total, ne modifie ou n'ajoute pas plus de {int(BUDGET * 100)} % du chapitre. Si une consigne ne peut pas être appliquée sans bouleverser le chapitre, ne la traite pas et explique-le.

Chapitre {n} :
<<<
{texte}
>>>

Dans "id", recopie exactement l'identifiant de la consigne traitée (R3, pas R3-a).
Réponds uniquement en JSON : {{"retouches": [{{"id": "R3", "type": "remplacer"|"inserer_apres", "ancre": "...", "texte": "...", "justification": "..."}}], "non_traitees": [{{"id": "R5", "raison": "..."}}]}}"""
        d = demander(red, q); d['modele'] = red
        json.dump(d, open(fp, 'w'), ensure_ascii=False, indent=1)
    d = json.load(open(fp))
    pts = [p for p in d.get('retouches', []) if isinstance(p, dict)]
    if not os.path.exists(fv):
        verifs = []
        for i, p in enumerate(pts):
            a = p.get('ancre', ''); j = texte.find(a)
            ctx = texte[max(0, j - 1500): j + len(a) + 1500] if j >= 0 else '(ancre introuvable)'
            q = f"""Tu es le vérificateur de la version rectifiée du livre « {plan['titre']} ». Un autre modèle propose une retouche du chapitre {n}.
{REGLES}
Vérifie : exactitude (faits, formules, unités, signes), cohérence avec le contexte et le reste du livre, respect de la voix,
absence de référence inventée, et qu'elle traite bien la consigne sans bouleverser le chapitre.

Consigne : {next((t['consigne'] for t in taches if t['id'] == rid(p.get('id'))), '')}
Contexte autour de l'ancre :
<<<
{ctx}
>>>
Passage remplacé ou point d'insertion : <<<{a}>>>
Retouche ({p.get('type')}) : <<<{p.get('texte', '')}>>>

Réponds uniquement en JSON : {{"accepte": true|false, "raison": "...", "texte_corrige": null}}
(texte_corrige : seulement si une petite correction suffit à rendre la retouche acceptable.)"""
            try:
                v = demander(ver, q)
            except Exception as e:
                v = {'accepte': False, 'raison': f'vérification impossible : {e}'}
            v['modele'] = ver; verifs.append(v)
        json.dump(verifs, open(fv, 'w'), ensure_ascii=False, indent=1)
    verifs = json.load(open(fv))
    retenues = []
    for p, v in zip(pts, verifs):
        if v.get('accepte'):
            if v.get('texte_corrige'):
                p = {**p, 'texte': v['texte_corrige'], 'corrige_par_verificateur': True}
            retenues.append({**p, 'verificateur': ver, 'redacteur': red})
    # budget : on garde les retouches dans l'ordre tant que le volume reste sous le plafond
    vol, budget, garde, hors = 0, BUDGET * len(texte), [], []
    for p in retenues:
        dv = len(p['texte']) if p.get('type') == 'inserer_apres' else max(len(p['texte']), len(p.get('ancre', '')))
        if vol + dv <= budget:
            garde.append(p); vol += dv
        else:
            hors.append(p)
    nouveau, ok, ko = appliquer(texte, garde)
    ko += [{**p, 'refus': 'budget de modification du chapitre atteint'} for p in hors]
    ko += [{**p, 'refus': 'rejetée par le vérificateur : ' + v.get('raison', '')} for p, v in zip(pts, verifs) if not v.get('accepte')]
    ko += [{'id': x.get('id'), 'refus': 'non traitée par le rédacteur : ' + x.get('raison', '')} for x in d.get('non_traitees', []) if isinstance(x, dict)]
    open(f'{livre}/chapitres_v1/{src}', 'w').write(nouveau)
    return n, ok, ko


def reviser(livre):
    livre = livre.rstrip('/')
    plan = json.load(open(f'{livre}/plan.json'))
    if not os.path.isdir(f'{livre}/chapitres_v0'):
        shutil.copytree(f'{livre}/chapitres_v2', f'{livre}/chapitres_v0')      # version 0 figée
    os.makedirs(f'{livre}/chapitres_v1', exist_ok=True)
    for f in os.listdir(f'{livre}/chapitres_v0'):
        if not os.path.exists(f'{livre}/chapitres_v1/{f}'):
            shutil.copy(f'{livre}/chapitres_v0/{f}', f'{livre}/chapitres_v1/{f}')
    rdir = f'{livre}/revision_v1'; os.makedirs(rdir, exist_ok=True)
    rs = remarques(livre)
    dec = planifier(livre, plan, rs, f'{rdir}/plan_revision.json')['decisions']
    par_ch = {}
    for x in dec:
        if x.get('decision') == 'appliquer':
            for n in (x.get('chapitres') or [])[:2]:
                if isinstance(n, int):
                    par_ch.setdefault(n, []).append(x)
    res = {}
    with cf.ThreadPoolExecutor(3) as ex:
        fs = [ex.submit(reviser_chapitre, livre, plan, n, t, k, rdir) for k, (n, t) in enumerate(sorted(par_ch.items()))]
        for f in fs:
            try:
                n, ok, ko = f.result(); res[n] = (ok, ko)
            except Exception as e:
                print(livre, 'chapitre en échec :', e)
    # journal des modifications
    R = {r['id']: r for r in rs}
    L = [f"# Version rectifiée (v1) — {plan['titre']}", '',
         "La version 0 reste intacte (`chapitres_v0/` et le PDF d'origine). La v1 (`chapitres_v1/`, PDF suffixé `-v1`) applique",
         "des retouches ciblées proposées par un rédacteur et acceptées par un vérificateur d'un autre modèle.", '']
    nb_ok = sum(len(v[0]) for v in res.values())
    L += [f"**{nb_ok} retouches appliquées** sur {len(rs)} remarques des jurys.", '', '## Retouches appliquées', '']
    for n in sorted(res):
        for p in res[n][0]:
            r = R.get(rid(p.get('id')), {})
            L += [f"### Chapitre {n} — {rid(p.get('id'))} ({r.get('jury', '?')}, {r.get('jure', '?')})", f"Remarque : {r.get('texte', '')}  ",
                  f"Rédaction : {p['redacteur']} · vérification : {p['verificateur']}" + (" (corrigée par le vérificateur)" if p.get('corrige_par_verificateur') else ''), '',
                  '> Avant : ' + p.get('ancre', '').replace('\n', ' ')[:600], '',
                  ('> Ajout : ' if p.get('type') == 'inserer_apres' else '> Après : ') + p['texte'].replace('\n', ' ')[:900], '']
    L += ['## Remarques reportées ou non appliquées', '']
    for x in dec:
        if x.get('decision') == 'reporter':
            L.append(f"- {x['id']} ({R.get(x['id'], {}).get('jury', '')}) : {R.get(x['id'], {}).get('texte', '')} — **reportée** : {x.get('raison', '')}")
        elif x.get('decision') == 'doublon':
            L.append(f"- {x['id']} : doublon de {x.get('doublon_de')}")
    for n in sorted(res):
        for p in res[n][1]:
            ids = p.get('id') or ', '.join(p.get('ids', []))
            L.append(f"- {ids} (chapitre {n}) : {p.get('refus', '')[:300]}")
    open(f'{livre}/CHANGELOG_v1.md', 'w').write('\n'.join(L) + '\n')
    json.dump({'remarques': len(rs), 'appliquees': nb_ok, 'reportees': sum(1 for x in dec if x.get('decision') == 'reporter')},
              open(f'{rdir}/bilan.json', 'w'))
    # PDF v1 à côté du PDF v0
    pdf = [f for f in os.listdir(livre) if f.endswith('-Oussama-Ghorbel.pdf')]
    if pdf and nb_ok:
        out = f"{livre}/{pdf[0][:-4]}-v1.pdf"
        r = subprocess.run(['python3', f'{O}/mise_en_page.py', 'plan.json', 'chapitres_v1', out, '--corps', '11.3'],
                           cwd=livre, capture_output=True, text=True)
        print(os.path.basename(livre), nb_ok, 'retouches ;', (r.stdout.strip().splitlines() or ['?'])[-1][:80])
    else:
        print(os.path.basename(livre), nb_ok, 'retouches ; pas de PDF v1')


if __name__ == '__main__':
    for l in sys.argv[1:]:
        try:
            reviser(l)
        except Exception as e:
            print(l, 'ÉCHEC', e)
