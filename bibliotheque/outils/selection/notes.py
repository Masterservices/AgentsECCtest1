"""Trois notes mesurées sur le texte : cohérence, fiabilité (risque d'hallucination), utilité."""
import json, glob, re, sys, os, statistics, io, contextlib
P = sys.argv[1]; R = '/home/user/agentsecctest1/bibliotheque'
import subprocess
def calculs(slug):
    out = subprocess.run(['python3', P + '/relecture/verif_calculs.py', slug], capture_output=True, text=True).stdout
    m = re.search(r'(\d+) égalités numériques vérifiées, (\d+) écarts', out)
    return (int(m.group(1)), int(m.group(2))) if m else None

STAT = re.compile(r"(selon|d'après|une étude|des études|les études|une enquête|une recherche|des chercheurs|les chercheurs|un rapport|des travaux|un sondage|une méta-analyse)[^.\n]{0,140}?\d+(?:[.,]\d+)?\s?(%|pour cent|fois)", re.I)
UTIL = {
  'exercices': re.compile(r'^\s*(#+\s*)?(\*\*)?(Exercice|Atelier|Mise en pratique|À vous)', re.I | re.M),
  'listes': re.compile(r'^\s*[-*]\s*\[[ xX]\]|^\s*☐', re.M),
  'tableaux': re.compile(r'^\|.*\|\s*$', re.M),
  'etapes': re.compile(r'^\s*\d+[.)]\s+\S', re.M),
  'exemples': re.compile(r'\b(Exemple|Cas pratique|Étude de cas|Exemple chiffré)\b', re.I),
  'prompts': re.compile(r'^```|\bprompt\b', re.I | re.M),
  'formules': re.compile(r'\$[^$\n]+\$'),
}
def phrases(t): return [s.strip() for s in re.split(r'(?<=[.!?])\s+', t) if len(s.strip()) > 60]

# écarts examinés à la main : arrondis, pas des erreurs
LEVES = {'richesse-definitive'}   # 0,99^365 = 0,0255, arrondi à 0,03 dans le texte

HORS_TEXTE = {'choeur-rap-de-tunis-100'}
# Notes estimées en relecture, faute de mesure applicable (paroles en écriture arabe, usage unique)
ESTIME = {'choeur-rap-de-tunis-100': dict(uti=15.0, inn=12.0, ima=13.0, ree=14.0, log=12.0)}
# Passerelle : listes des 10 000 mots les plus fréquents avec traduction et exemple ; les mesures sur le texte ne s'appliquent pas
for _l in ['francais', 'russe']:
    for _t in range(1, 11):
        ESTIME[f'{_l}-10000-mots-t{_t}'] = dict(coh=17.0, fia=16.0, uti=18.0, inn=8.0, ima=3.0, ree=16.0, log=15.0)
HORS_TEXTE = set(ESTIME)
AUTRES = {'architecture-de-la-richesse': '/home/user/agentsecctest1/livre-millionnaire/chapitres'}
for _i in range(5):
    AUTRES[['rtc-t0-traductions-du-calcul', 'rtc-t1-lambda-calcul', 'rtc-t2-machines-de-turing', 'rtc-t3-circuits-sat', 'rtc-t4-reseaux-de-neurones'][_i]] = f'/home/user/agentsecctest1/NCE/09_PUBLICATIONS/T{_i}/chapitres_v2'
CHANSONS = {'choeur-rap-francais-1000': 'latin', 'choeur-rap-tunisien-1000': 'fr'}   # champ du vers à mesurer
PDFS = {'chansons-suno': '/home/user/agentsecctest1/chansons/1000-chansons-pour-Suno-Oussama-Ghorbel.pdf',
        'cours-fr-pour-russes': '/home/user/agentsecctest1/cours/Le-francais-pour-russophones-Oussama-Ghorbel.pdf',
        'cours-ru-pour-francais': '/home/user/agentsecctest1/cours/Le-russe-pour-francophones-Oussama-Ghorbel.pdf'}
def source(s):
    """Retourne (textes par fichier, plan, dossier des chapitres) pour un livre."""
    if s == 'choeur-rap-de-tunis-100':     # recueil : une « partie » par lot de dix chansons
        txt = {}
        for i, f in enumerate(sorted(glob.glob(f'{R}/{s}/chansons/lot_*.json')), 1):
            L = json.load(open(f))
            txt[f'ch{i:02d}.md'] = '\n\n'.join(f"### {c['titre']}\n\n```\n{c['style']} {c.get('bpm','')} BPM\n```\n\n{c['paroles']}." for c in L)
        return txt, None, None
    if s in CHANSONS:   # un « chapitre » par fichier de chansons, vers traduits ou latins
        txt = {}
        for i, f in enumerate(sorted(glob.glob(f'{R}/{s}/chansons/*.json')), 1):
            txt[f'ch{i:03d}.md'] = '\n\n'.join(f"### {c['titre']}\n\n```\n{c.get('style_suno','')} {c.get('bpm','')} BPM\n```\n\n" + '\n'.join(
                (l.get(CHANSONS[s]) or l.get('balise_ou_vers', '')) for l in c['lignes']) + '.' for c in json.load(open(f)))
        return txt, None, None
    if s in PDFS:       # texte extrait du PDF, découpé en douze parts égales
        import subprocess
        brut = subprocess.run(['pdftotext', '-layout', PDFS[s], '-'], capture_output=True, text=True).stdout
        n = max(1, len(brut) // 12)
        return {f'ch{i + 1:02d}.md': brut[i * n:(i + 1) * n] for i in range(12)}, None, None
    cd = AUTRES.get(s, f'{R}/{s}/chapitres_v2'); d = os.path.dirname(cd)
    fs = sorted(glob.glob(cd + '/*.md'))
    if len(fs) < 10 or not os.path.exists(d + '/plan.json'): return None, None, None
    return {os.path.basename(f): open(f).read() for f in fs}, json.load(open(d + '/plan.json')), cd

def mesure(x):
    s = x['slug']; txt, plan, cd = source(s)
    if not txt: return None
    chaps = [c for p in plan['parties'] for c in p['chapitres']] if plan else [{}] * len(txt)
    tout = '\n'.join(txt.values()); mots = len(tout.split())
    # --- cohérence
    corps = [t for k, t in txt.items() if re.match(r'ch\d+', k)]
    fin_ok = sum(1 for t in corps if re.search(r'[.!?»)\]*`|]\s*$', t.strip()[-3:] or '')) / max(1, len(corps))
    present = min(1, len(corps) / max(1, len(chaps)))
    secs_ok = []
    for c in chaps:
        if not cd: continue
        f = f"{cd}/ch{c['numero']:02d}.md"
        if not os.path.exists(f) or not c.get('sections'): continue
        h = ' '.join(re.findall(r'^#{2,4}\s+(.*)$', open(f).read(), re.M)).lower()
        for sec in c['sections']:
            mots_cle = [w for w in re.findall(r"[a-zàâçéèêëîïôûùüœ]{6,}", sec.lower())][:4]
            if mots_cle: secs_ok.append(sum(w in h for w in mots_cle) / len(mots_cle) >= 0.5)
    plan_ok = sum(secs_ok) / len(secs_ok) if secs_ok else 0.7
    ph = phrases(tout); vus = {}
    for p in ph: vus[p] = vus.get(p, 0) + 1
    rep = sum(n - 1 for n in vus.values() if n > 1) / max(1, len(ph))
    lg = [len(t.split()) for t in corps]
    cv = statistics.pstdev(lg) / statistics.mean(lg) if len(lg) > 1 else 0
    coh = 20 * (0.3 * fin_ok * present + 0.3 * plan_ok + 0.25 * max(0, 1 - rep / 0.05) + 0.15 * max(0, 1 - cv / 0.6))
    # --- fiabilité
    cal = calculs(s)
    rel = x.get('relecture', '') or ''
    leve = re.search(r"écarts signalés (par l'outil )?sont|aucun écart réel|sans erreur|vérifiés à la main|calculs contrôlés|écarts? signalés? .{0,40}(conversions|équivalences|arrondis)", rel, re.I)
    if not cal or cal[0] == 0: cal_ok = 0.85            # rien à recalculer
    elif leve or cal[1] == 0 or s in LEVES: cal_ok = 1.0              # calculs vérifiés, écarts levés en relecture
    else: cal_ok = max(0, 1 - cal[1] / cal[0] * 3)
    stats = len(STAT.findall(tout)) / (mots / 10000)
    auteurs = len(re.findall(r"auteurs? |est d[e'’] ?[A-Z]|et coll|mal attribu|invent|inexistant|fictiv", rel, re.I))
    dates = len(re.findall(r"\b(1[5-9]\d\d|20[0-2]\d)\b", rel)) if re.search(r"biblio|édition|date", rel, re.I) else 0
    biblio = max(0, 1 - 0.25 * auteurs - 0.04 * dates)
    fia = 20 * (0.40 * cal_ok + 0.45 * max(0, 1 - stats / 6) + 0.15 * biblio)
    corr = dict(auteurs=auteurs, dates=dates)
    # --- utilité (densité pour 10 000 mots)
    d = {k: len(r.findall(tout)) / (mots / 10000) for k, r in UTIL.items()}
    sans_code = re.sub(r'```.*?```', ' ', tout, flags=re.S)
    mots_l = re.findall(r"[a-zàâçéèêëîïôûùüœ]{7,}", sans_code.lower())
    tf = {}
    for w in mots_l: tf[w] = tf.get(w, 0) + 1
    top = sorted(tf, key=lambda w: -tf[w] * __import__('math').log(NB / (1 + DF.get(w, 0))))[:300]
    propre = sum(1 for w in top if DF.get(w, 0) <= 3) / max(1, len(top))
    gras = len(set(m.lower() for m in re.findall(r"\*\*([^*\n]{6,60})\*\*", sans_code) if 2 <= len(m.split()) <= 6)) / (mots / 10000)
    penseurs = len(PENSEURS.findall(sans_code)) / (mots / 10000)
    vocab = len(PHILO.findall(sans_code)) / (mots / 10000)
    questions = len(re.findall(r"[^?\n]{15,}\?", sans_code)) / (mots / 10000)
    logique = len(LOGIQUE.findall(sans_code)) / (mots / 10000)
    dk = mots / 10000
    imag = (len(IMAG.findall(sans_code)) + len(re.findall(r"\bcomme si\b", sans_code, re.I)) + len(re.findall(r"^\s*[—–]\s+[A-ZÀ-Ý]", sans_code, re.M))) / dk
    auteurs = [a.split()[-1] for b in (plan or {}).get('bibliographie', []) for a in re.split(r",| et ", b.get('auteur', '')) if a.strip()]
    cites = sum(sans_code.count(a) for a in set(auteurs) if len(a) > 3)
    reel = (len(MESURE.findall(sans_code)) + len(re.findall(r"\\(?:text|mathrm)\{\s*(?:mm|cm|m|km|g|kg|N|Pa|W|kW|V|A|Hz|s|ms|J|K|°C|rad)\s*\}", sans_code)) + len(re.findall(r"\b(1[5-9]\d\d|20[0-2]\d)\b", sans_code)) + 3 * cites) / dk
    struct = (len(re.findall(r"^#{2,4} ", tout, re.M)) + len(re.findall(r"^\s*\d+[.)]\s+\S", tout, re.M)) + len(re.findall(r"^\|.*\|\s*$", tout, re.M)) / 3
              + len(re.findall(r"\b(on appelle|se définit|définition|à retenir|en résumé|récapitul|autrement dit)\b", sans_code, re.I))) / dk
    brut = dict(propre=propre, gras=gras, penseurs=penseurs, vocab=vocab, questions=questions, logique=logique, imag=imag, reel=reel, struct=struct)
    return dict(coh=coh, fia=fia, dens=d, brut=brut, detail=dict(fins=round(fin_ok, 2), plan=round(plan_ok, 2), repetition=round(rep, 4), cv=round(cv, 2),
                calculs=cal, stats_non_sourcees=round(stats, 2), corrections_biblio=corr))

IMAG = re.compile(r"\b(imaginez|imaginons|imaginaire|figurez-vous|tel une?|telle une?|métaphore|fiction|fictif|fictive|fictifs|personnage|personnages|persona|créature|créatures|héros|héroïne|royaume|légende|légendaire|mythe|mythique|conte|magie|sortilège|rêve|songe|inventée?s?|langue inventée|monde imaginaire|univers|chant|chants|chanson|chansons|poème|poèmes|poétique|vers|rime|rimes|refrain)\b", re.I)
MESURE = re.compile(r"\b\d+(?:[.,]\d+)?\s?(mm|cm|m|km|g|kg|t|l|ml|€|\$|%|°|W|kW|V|A|Hz|h|min|s|ms|Mo|Go|bpm|ans|mois|jours|N|Pa|bar)\b")
LOGIQUE = re.compile(r"\b(donc|parce que|parce qu'|car|ainsi|par conséquent|c'est pourquoi|puisque|d'où|en effet|il s'ensuit|autrement dit)\b|\bsi\b[^.?!\n]{3,90}\balors\b", re.I)
PENSEURS = re.compile(r"\b(Aristote|Platon|Socrate|Héraclite|Épicure|Sénèque|Épictète|Marc Aurèle|Lucrèce|Montaigne|Pascal|Descartes|Spinoza|Leibniz|Kant|Hegel|Rousseau|Voltaire|Diderot|Hume|Locke|Nietzsche|Schopenhauer|Kierkegaard|Bergson|Husserl|Heidegger|Sartre|Camus|Beauvoir|Arendt|Simone Weil|Merleau-Ponty|Ricœur|Ricoeur|Lévinas|Levinas|Foucault|Deleuze|Simondon|Bachelard|Canguilhem|Wittgenstein|Popper|Kuhn|Jonas|Illich|Ellul|Morin|Serres|Confucius|Lao[- ]?Tseu|Bouddha|Averroès|Avicenne|Ibn Khaldoun|Thoreau|Emerson|Dewey|William James|Taleb|Bateson|Aristotle|Seneca)\b")
PHILO = re.compile(r"\b(sens|éthique|morale|liberté|vérité|valeur|valeurs|responsabilité|sagesse|conscience|doute|limite|limites|finitude|justice|dignité|vertu|bonheur|existence|humilité|prudence|consentement|attention|temps vécu|pourquoi)\b", re.I)
# fréquence documentaire sur tout le catalogue (pour mesurer le vocabulaire propre à chaque livre)
DF = {}; NB = 0
for d in glob.glob(R + '/*/chapitres_v2') + ['/home/user/agentsecctest1/livre-millionnaire/chapitres']:
    vus = set()
    for f in glob.glob(d + '/*.md'):
        vus |= set(re.findall(r"[a-zàâçéèêëîïôûùüœ]{7,}", open(f).read().lower()))
    for w in vus: DF[w] = DF.get(w, 0) + 1
    NB += 1
print('catalogue de référence :', NB, 'livres')
ENTREE = os.environ.get('LIVRES', P + '/selection/livres.json')
L = json.load(open(ENTREE))
M = {x['slug']: (None if x['slug'] in HORS_TEXTE else mesure(x)) for x in L}
ok = [m for m in M.values() if m]
# utilité : chaque famille d'éléments plafonnée au 80e centile de la sélection, moyenne pondérée
POIDS = dict(exercices=.2, listes=.1, tableaux=.15, etapes=.2, exemples=.15, prompts=.1, formules=.1)
ref = {k: sorted(m['dens'][k] for m in ok)[int(.8 * (len(ok) - 1))] or 1 for k in POIDS}
for m in ok:
    m['uti'] = 20 * sum(POIDS[k] * min(1, m['dens'][k] / ref[k]) for k in POIDS)
def plaf(k):   # référence = 80e centile de la sélection
    return sorted(m['brut'][k] for m in ok)[int(.8 * (len(ok) - 1))] or 1
RB = {k: plaf(k) for k in ['propre', 'gras', 'penseurs', 'vocab', 'questions', 'logique', 'imag', 'reel', 'struct']}
q = lambda m, k: min(1, m['brut'][k] / RB[k])
import statistics
med = {k: statistics.median(m['brut'][k] for m in ok) or 1 for k in ['vocab', 'questions', 'logique']}
for m in ok:
    m['inn'] = 20 * (0.6 * q(m, 'propre') + 0.4 * q(m, 'gras'))
    m['ima'] = 20 * q(m, 'imag')
    m['ree'] = 20 * q(m, 'reel')
    m['log'] = 20 * (0.55 * q(m, 'logique') + 0.45 * q(m, 'struct'))
for x in L:
    m = M[x['slug']]
    if x['slug'] in HORS_TEXTE:
        x.update(ESTIME[x['slug']]); x['estime'] = sorted(ESTIME[x['slug']])
        notes_ok = [x[k] for k in ['note', 'coh', 'fia', 'uti', 'inn', 'ima', 'ree', 'log'] if x.get(k) is not None]
        x['exc'] = round(sum(notes_ok) / len(notes_ok), 1)
    elif m:
        x.update(coh=round(m['coh'], 1), fia=round(m['fia'], 1), uti=round(m['uti'], 1), inn=round(m['inn'], 1), ima=round(m['ima'], 1), ree=round(m['ree'], 1), log=round(m['log'], 1),
                 detail=dict(m['detail'], **{k: round(v, 3) for k, v in m['brut'].items()}))
        notes_ok = [x[k] for k in ['note', 'coh', 'fia', 'uti', 'inn', 'ima', 'ree', 'log'] if x.get(k) is not None]
        x['exc'] = round(sum(notes_ok) / len(notes_ok), 1)
    else:
        x.update(coh=None, fia=None, uti=None, inn=None, ima=None, ree=None, log=None, exc=None)
# Utilité estimée en relecture quand la mise en forme mesurée est perdue (chansons prêtes à l'emploi, cours extraits du PDF)
PARTIEL = {'choeur-rap-francais-1000': {'uti': 15.0}, 'choeur-rap-tunisien-1000': {'uti': 15.0}, 'chansons-suno': {'uti': 15.0}, 'cours-fr-pour-russes': {'uti': 16.0}, 'cours-ru-pour-francais': {'uti': 16.0}}
for x in L:
    if x['slug'] in PARTIEL and x.get('exc') is not None:
        x.update(PARTIEL[x['slug']]); x['estime'] = sorted(set(x.get('estime', [])) | set(PARTIEL[x['slug']]))
        notes_ok = [x[k] for k in ['note', 'coh', 'fia', 'uti', 'inn', 'ima', 'ree', 'log'] if x.get(k) is not None]
        x['exc'] = round(sum(notes_ok) / len(notes_ok), 1)
json.dump(L, open(ENTREE, 'w'), ensure_ascii=False, indent=0)
for x in sorted(L, key=lambda x: -(x['exc'] or 0))[:15]:
    print(x['exc'], x['note'], x.get('coh'), x.get('fia'), x.get('uti'), x['slug'], x.get('detail'))
v = [x for x in L if x.get('exc')]
for k in ['coh', 'fia', 'uti', 'inn', 'ima', 'ree', 'log', 'exc']:
    a = [x.get(k) for x in v if x.get(k) is not None]; print(k, 'min', min(a), 'max', max(a), 'moy', round(sum(a) / len(a), 1))
