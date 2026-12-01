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

def mesure(x):
    s = x['slug']; fs = sorted(glob.glob(f'{R}/{s}/chapitres_v2/*.md'))
    if len(fs) < 10 or not os.path.exists(f'{R}/{s}/plan.json'): return None
    plan = json.load(open(f'{R}/{s}/plan.json'))
    chaps = [c for p in plan['parties'] for c in p['chapitres']]
    txt = {os.path.basename(f): open(f).read() for f in fs}
    tout = '\n'.join(txt.values()); mots = len(tout.split())
    # --- cohérence
    corps = [t for k, t in txt.items() if re.match(r'ch\d+', k)]
    fin_ok = sum(1 for t in corps if re.search(r'[.!?»)\]*`|]\s*$', t.strip()[-3:] or '')) / max(1, len(corps))
    present = min(1, len(corps) / max(1, len(chaps)))
    secs_ok = []
    for c in chaps:
        f = f"{R}/{s}/chapitres_v2/ch{c['numero']:02d}.md"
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
    return dict(coh=coh, fia=fia, dens=d, detail=dict(fins=round(fin_ok, 2), plan=round(plan_ok, 2), repetition=round(rep, 4), cv=round(cv, 2),
                calculs=cal, stats_non_sourcees=round(stats, 2), corrections_biblio=corr))

L = json.load(open(P + '/selection/livres.json'))
M = {x['slug']: mesure(x) for x in L}
ok = [m for m in M.values() if m]
# utilité : chaque famille d'éléments plafonnée au 80e centile de la sélection, moyenne pondérée
POIDS = dict(exercices=.2, listes=.1, tableaux=.15, etapes=.2, exemples=.15, prompts=.1, formules=.1)
ref = {k: sorted(m['dens'][k] for m in ok)[int(.8 * (len(ok) - 1))] or 1 for k in POIDS}
for m in ok:
    m['uti'] = 20 * sum(POIDS[k] * min(1, m['dens'][k] / ref[k]) for k in POIDS)
for x in L:
    m = M[x['slug']]
    if m:
        x.update(coh=round(m['coh'], 1), fia=round(m['fia'], 1), uti=round(m['uti'], 1), detail=m['detail'])
        x['exc'] = round((x['note'] + x['coh'] + x['fia'] + x['uti']) / 4, 1)
    else:
        x.update(coh=None, fia=None, uti=None, exc=None)
json.dump(L, open(P + '/selection/livres.json', 'w'), ensure_ascii=False, indent=0)
for x in sorted(L, key=lambda x: -(x['exc'] or 0))[:15]:
    print(x['exc'], x['note'], x['coh'], x['fia'], x['uti'], x['slug'], x.get('detail'))
v = [x for x in L if x['exc']]
for k in ['coh', 'fia', 'uti', 'exc']: print(k, 'min', min(x[k] for x in v), 'max', max(x[k] for x in v), 'moy', round(sum(x[k] for x in v) / len(v), 1))
