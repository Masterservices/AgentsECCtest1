"""Vérification en Lean 4 des théorèmes d'un livre (sans rien modifier dans le livre).

Usage : python3 lean_verif.py DOSSIER_DU_LIVRE [...]     (reprend là où il s'est arrêté)

Pour chaque énoncé « Théorème / Proposition / Lemme / Propriété / Corollaire » :
  1. un modèle Dialagram (formaliseur) écrit l'énoncé et sa preuve en Lean 4 (+ Mathlib si installé) ;
  2. Lean compile : c'est lui, et non un modèle, qui juge la preuve. En cas d'erreur, le message de Lean
     est renvoyé au formaliseur (4 essais au plus). S'il pense l'énoncé faux, il peut prouver sa négation ;
  3. un second modèle, différent, vérifie que l'énoncé Lean dit bien la même chose que le livre (fidélité).
Statuts : prouvé · réfuté · non prouvé · hors champ (non formalisable sans réécrire une théorie entière).
Interdits dans la preuve : sorry, admit, axiom (une preuve qui en contient est refusée).
"""
import json, os, re, subprocess, sys, tempfile, concurrent.futures as cf
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from appel import appel

PROJET = '/tmp/claude-0/-home-user/7b9407f0-d9f7-5a22-ac79-5e12ecb74dd8/scratchpad/lean/verif'
BIN = '/tmp/claude-0/-home-user/7b9407f0-d9f7-5a22-ac79-5e12ecb74dd8/scratchpad/lean/lean-4.36.0-linux/bin'
MATHLIB = os.path.isdir(f'{PROJET}/.lake/packages/mathlib/.lake/build/lib')
FORMEL, FIDELE = 'qwen-3.7-max-thinking', 'deepseek-v4.1-flash'
ESSAIS = 4
INTERDIT = re.compile(r'\b(sorry|admit)\b|^\s*axiom\b|\baxiom\s+\w+\s*:', re.M)
NATURES = 'Théorème|Theoreme|Proposition|Lemme|Propriété|Corollaire'
TETE = re.compile(rf'^\*\*({NATURES})\b([^*]*)\*\*\s*(.*)$', re.M | re.I)


def jx(t):
    t = re.sub(r'^```(?:json)?|```$', '', t.strip(), flags=re.M)
    i, j = t.find('{'), t.rfind('}')
    return json.loads(t[i:j + 1])


def code_lean(t):
    m = re.findall(r'```(?:lean4?|)\s*\n(.*?)```', t, re.S)
    return max(m, key=len).strip() if m else t.strip()


STATUT = re.compile(r'(PROUV\w*|CONJECTUR\w*|OUVERT\w*|ADMIS\w*|HEURISTIQUE\w*|ÉTABLI\w*|EMPIRIQUE\w*|ESQUISS\w*|PARTIEL\w*)', re.I)
MARQUE = re.compile(r'\s*[—–-]?\s*[\[(]?\s*\**\s*\(?\s*\*?(statut\s*:?\s*)?\**\s*(PROUV\w*|CONJECTUR\w*|OUVERT\w*|ADMIS\w*|HEURISTIQUE\w*|ÉTABLI\w*|EMPIRIQUE\w*|ESQUISS\w*|PARTIEL\w*)\s*\**\s*\)?\s*\*?[\])]?\.?', re.I)


def enonces(livre):
    d = f'{livre}/chapitres_v1' if os.path.isdir(f'{livre}/chapitres_v1') else f'{livre}/chapitres_v2'
    res = []
    for f in sorted(os.listdir(d)):
        m = re.match(r'ch(\d+)\.md$', f)
        if not m:
            continue
        txt = open(f'{d}/{f}').read()
        for t in TETE.finditer(txt):
            tete = t.group(2) + ' ' + t.group(3)
            paras = [x.strip() for x in re.split(r'\n\s*\n', txt[t.end():t.end() + 8000]) if x.strip()]
            st = STATUT.search(tete) or STATUT.search(' '.join(paras[:1])[:300])
            enonce = MARQUE.sub(' ', t.group(3)).strip(' *.')
            k = 0
            while len(enonce) < 40 and k < len(paras) and not re.match(r'\**\s*(Preuve|Démonstration|Esquisse)', paras[k], re.I):
                enonce = (enonce + ' ' + MARQUE.sub(' ', paras[k])).strip(); k += 1
            preuve = '\n\n'.join(paras[k:])
            preuve = re.split(rf'\n\*\*({NATURES})\b', '\n' + preuve, 1, flags=re.I)[0][:3000]
            titre = MARQUE.sub(' ', t.group(2)).strip(' .()—–-')
            res.append(dict(id=f'E{len(res) + 1:03d}', chapitre=int(m.group(1)), nature=t.group(1),
                            titre=titre, enonce=enonce[:2500],
                            statut_livre=st.group(1).upper() if st else '', preuve=preuve))
    return res


def compiler(code):
    with tempfile.NamedTemporaryFile('w', suffix='.lean', dir=PROJET, delete=False) as f:
        f.write(code); nom = f.name
    try:
        env = {**os.environ, 'PATH': BIN + ':' + os.environ['PATH']}
        r = subprocess.run(['lake', 'env', 'lean', nom], cwd=PROJET, capture_output=True, text=True, timeout=600, env=env)
        sortie = (r.stdout + r.stderr).replace(nom, 'Fichier.lean')
        ok = r.returncode == 0 and 'error' not in sortie
        return ok, sortie[-3000:]
    except subprocess.TimeoutExpired:
        return False, 'délai de compilation dépassé (600 s)'
    finally:
        os.unlink(nom)


def signature(code):
    """Ce que le juge de fidélité doit lire : définitions locales et énoncés, sans les preuves."""
    lignes, garder = [], True
    for l in code.splitlines():
        if re.match(r'\s*(theorem|lemma|example|def|structure|inductive|abbrev|noncomputable def|open|variable)\b', l):
            garder = True
        if garder:
            lignes.append(l)
        if ':= by' in l or l.rstrip().endswith(':=') and re.match(r'\s*(theorem|lemma)', l):
            garder = False
    return '\n'.join(lignes)[:4000]


def fidelite(e, r, code):
    q = f"""Un énoncé mathématique a été traduit en Lean 4 puis prouvé par la machine. Ta seule tâche : dire si l'énoncé Lean
dit bien la même chose que l'énoncé du livre (ni plus faible, ni plus fort, ni sur d'autres objets). Une version trivialisée
(par exemple une structure ou une hypothèse qui contient déjà la conclusion, ou un cas particulier présenté comme le cas général) n'est PAS fidèle.
Une modélisation simplifiée mais honnête des objets (définitions locales raisonnables) est acceptable.

Énoncé du livre : {e['enonce']}
Hypothèses ajoutées déclarées : {r['hypotheses_ajoutees'] or 'aucune'}
Code Lean (définitions et énoncés, sans les preuves) :
```lean
{signature(code)}
```
Le théorème `{'enonce_faux' if r['statut_lean'] == 'réfuté' else 'enonce'}` est prouvé.
Réponds en JSON : {{"fidele": true|false, "ecarts": "ce qui diffère, ou vide"}}"""
    try:
        f = jx(appel(FIDELE, q)); return bool(f.get('fidele')), f.get('ecarts', '')
    except Exception as ex:
        return False, f'vérification de fidélité impossible : {ex}'


def verifier(livre, plan, e, sortie):
    fj = f'{sortie}/{e["id"]}.json'
    if os.path.exists(fj):
        return json.load(open(fj))
    imp = 'import Mathlib\n' if MATHLIB else ''
    base = f"""Tu es un spécialiste de la preuve formelle en Lean 4 (version 4.36{', avec Mathlib' if MATHLIB else ', SANS Mathlib : bibliothèque standard seulement'}).
Livre : « {plan['titre']} », chapitre {e['chapitre']}.
Formalise fidèlement cet énoncé et prouve-le.

{e['nature']} ({e['titre']}) : {e['enonce']}

Preuve donnée par le livre (indicative) :
{e['preuve'][:2500]}

Règles :
- Le fichier commence par `{imp.strip() or '-- pas d import'}` ; tu peux définir localement les objets nécessaires (def, structure, inductive) s'ils sont simples.
- Le théorème principal s'appelle `enonce` (ou `enonce_faux : ¬ (…)` si tu montres que l'énoncé du livre est faux).
- Modélise les vrais objets du livre. Ne mets JAMAIS la conclusion, ni un fait qui la rend immédiate, dans les hypothèses ou dans les champs d'une structure : une telle preuve sera rejetée.
- Interdits : sorry, admit, axiom. Une hypothèse ajoutée doit être signalée dans "hypotheses_ajoutees".
- Si l'énoncé ne peut pas être formalisé sans reconstruire toute une théorie (sémantique complète d'un langage, probabilités sur des machines…) ou s'il est trop flou pour être formalisé, dis-le.
Réponds en JSON : {{"formalisable": true|false, "raison": "...", "sens": "vrai"|"faux", "hypotheses_ajoutees": "...", "code": "le fichier Lean complet"}}"""
    r = dict(id=e['id'], chapitre=e['chapitre'], nature=e['nature'], titre=e['titre'], enonce=e['enonce'],
             statut_livre=e['statut_livre'], statut_lean='non prouvé', fidele=None, ecarts='', essais=0,
             modele=FORMEL, derniere_erreur='', hypotheses_ajoutees='')
    q, code = base, ''
    for k in range(ESSAIS):
        r['essais'] = k + 1
        try:
            d = jx(appel(FORMEL, q))
        except Exception as ex:
            r['derniere_erreur'] = f'réponse illisible : {ex}'; continue
        if not d.get('formalisable', True):
            r['statut_lean'], r['derniere_erreur'] = 'hors champ', d.get('raison', ''); break
        code = code_lean(d.get('code', ''))
        r['hypotheses_ajoutees'] = d.get('hypotheses_ajoutees', '')
        if INTERDIT.search(code):
            err = 'La preuve contient sorry, admit ou axiom, ce qui est interdit.'
        elif not re.search(r'\b(theorem|lemma)\s+enonce(_faux)?\b', code):
            err = 'Le théorème principal doit s\'appeler `enonce` (ou `enonce_faux`).'
        else:
            ok, err = compiler(code)
            if ok:
                r['statut_lean'] = 'réfuté' if re.search(r'\b(theorem|lemma)\s+enonce_faux\b', code) else 'prouvé'
                r['fidele'], r['ecarts'] = fidelite(e, r, code)
                if r['fidele']:
                    break
                err = ("Lean accepte la preuve, mais un relecteur juge la formalisation infidèle au livre : " + r['ecarts']
                       + "\nRéécris l'énoncé pour qu'il dise exactement ce que dit le livre, sans supposer la conclusion.")
        r['derniere_erreur'] = err
        q = base + f"\n\nTon essai précédent :\n```lean\n{code}\n```\nRetour :\n{err}\nCorrige et renvoie le fichier complet (même format JSON)."
    if code:
        open(f'{sortie}/{e["id"]}.lean', 'w').write(code)
    json.dump(r, open(fj, 'w'), ensure_ascii=False, indent=1)
    return r


ETIQ = {'prouvé': 'prouvé par Lean', 'réfuté': 'réfuté par Lean (le livre se trompe)', 'non prouvé': 'non prouvé', 'hors champ': 'hors champ'}


def rapport(livre, plan, R, sortie):
    def classe(r):
        if r['statut_lean'] in ('prouvé', 'réfuté') and not r['fidele']:
            return 'prouvé, mais formalisation infidèle'
        return ETIQ[r['statut_lean']]
    cpt = {}
    for r in R:
        cpt[classe(r)] = cpt.get(classe(r), 0) + 1
    L = [f"# Vérification formelle (Lean 4) — {plan['titre']}", '',
         f"Moteur : Lean 4.36{' + Mathlib' if MATHLIB else ' (bibliothèque standard)'} · formalisation : {FORMEL} · contrôle de fidélité : {FIDELE}.",
         "Une preuve n'est comptée que si Lean la compile sans `sorry`, `admit` ni `axiom`, et si un second modèle juge l'énoncé Lean fidèle au livre.", '',
         '| Résultat | Nombre |', '|---|---|'] + [f'| {k} | {v} |' for k, v in sorted(cpt.items(), key=lambda x: -x[1])] + ['']
    ordre = ['réfuté par Lean (le livre se trompe)', 'prouvé, mais formalisation infidèle', 'non prouvé', 'hors champ', 'prouvé par Lean']
    for c in ordre:
        rs = [r for r in R if classe(r) == c]
        if not rs:
            continue
        L += [f'## {c[0].upper() + c[1:]} ({len(rs)})', '']
        for r in rs:
            L += [f"### {r['id']} · chapitre {r['chapitre']} · {r['nature']} ({r['titre']})",
                  f"Statut annoncé par le livre : {r['statut_livre'] or '—'} · essais : {r['essais']}", '', '> ' + r['enonce'].replace('\n', ' ')[:700], '']
            if r['ecarts']:
                L += [f"Écart relevé : {r['ecarts']}", '']
            if r['hypotheses_ajoutees']:
                L += [f"Hypothèses ajoutées : {r['hypotheses_ajoutees']}", '']
            if c in ('non prouvé', 'hors champ') and r['derniere_erreur']:
                L += [f"Dernier blocage : {r['derniere_erreur'][:400]}", '']
            if os.path.exists(f"{sortie}/{r['id']}.lean"):
                L += [f"Fichier : `verification_lean/{r['id']}.lean`", '']
    open(f'{sortie}/RAPPORT_LEAN.md', 'w').write('\n'.join(L) + '\n')
    return cpt


def traiter(livre):
    livre = livre.rstrip('/')
    plan = json.load(open(f'{livre}/plan.json'))
    sortie = f'{livre}/verification_lean'; os.makedirs(sortie, exist_ok=True)
    E = enonces(livre)
    with cf.ThreadPoolExecutor(3) as ex:
        R = list(ex.map(lambda e: verifier(livre, plan, e, sortie), E))
    json.dump(R, open(f'{sortie}/resultats.json', 'w'), ensure_ascii=False, indent=1)
    print(os.path.basename(livre), len(E), 'énoncés', rapport(livre, plan, R, sortie), flush=True)


if __name__ == '__main__':
    for l in sys.argv[1:]:
        try:
            traiter(l)
        except Exception as ex:
            print(l, 'ÉCHEC', ex, flush=True)
