"""Présélection des candidats et constitution d'un dossier de lecture par livre."""
import json, glob, os, re, subprocess, sys
P = '/tmp/claude-0/-home-user/7b9407f0-d9f7-5a22-ac79-5e12ecb74dd8/scratchpad'; R = '/home/user/agentsecctest1/bibliotheque'
L = [x for x in json.load(open(P + '/selection/livres_catalogue.json')) if x.get('exc') is not None]
L.sort(key=lambda x: -x['exc'])
choisis, vus_pass = [], False
def ok(x):
    global vus_pass
    if re.match(r'(francais|russe)-10000', x['slug']):
        if vus_pass: return False
        vus_pass = True
    return True
for x in L:                                   # les 18 meilleurs du catalogue
    if len(choisis) >= 18: break
    if ok(x): choisis.append(x)
eds = {}
for x in L:                                   # puis les deux meilleurs de chaque édition
    xs = eds.setdefault(x['edition'], [])
    if len(xs) < 2 and (x in choisis or ok(x)): xs.append(x)
for e, xs in eds.items():
    for x in xs:
        if x not in choisis: choisis.append(x)
AUTRES = {'architecture-de-la-richesse': '/home/user/agentsecctest1/livre-millionnaire'}
for i, s in enumerate(['rtc-t0-traductions-du-calcul', 'rtc-t1-lambda-calcul', 'rtc-t2-machines-de-turing', 'rtc-t3-circuits-sat', 'rtc-t4-reseaux-de-neurones']):
    AUTRES[s] = f'/home/user/agentsecctest1/NCE/09_PUBLICATIONS/T{i}'
def mots(t, n): return ' '.join(t.split()[:n])
def dossier(x):
    s = x['slug']; d = AUTRES.get(s, f'{R}/{s}')
    cd = d + ('/chapitres' if s == 'architecture-de-la-richesse' else '/chapitres_v2')
    plan = json.load(open(d + '/plan.json')) if os.path.exists(d + '/plan.json') else None
    fs = sorted(glob.glob(cd + '/ch*.md'))
    intro = open(cd + '/00_introduction.md').read() if os.path.exists(cd + '/00_introduction.md') else ''
    if not fs:   # recueils de chansons
        fs = sorted(glob.glob(f'{R}/{s}/chansons/*.json'))
        chants = [c for f in fs[:3] for c in json.load(open(f))][:6]
        extraits = '\n\n'.join(f"### {c['titre']}\n" + '\n'.join(l if isinstance(l, str) else (l.get('fr') or l.get('latin') or l.get('balise_ou_vers', '')) for l in (c.get('lignes') or c.get('paroles', '').split('\n'))) for c in chants)
        corps = f"Extraits (six chansons) :\n{mots(extraits, 1800)}"
    else:
        mid, tard = open(fs[len(fs) // 2]).read(), open(fs[int(len(fs) * .8)]).read()
        corps = f"Début de l'introduction :\n{mots(intro, 450)}\n\nExtrait d'un chapitre du milieu :\n{mots(mid, 1300)}\n\nExtrait d'un chapitre de fin :\n{mots(tard, 550)}"
    lignes = [f"# {x['titre']}", f"Édition : {x['edition']}"]
    if plan:
        lignes.append(f"Sous-titre : {plan.get('sous_titre', '')}")
        for p in plan['parties']:
            lignes.append(f"- {p['titre'] if isinstance(p, dict) else p} : " + ' ; '.join(c['titre'] if isinstance(c, dict) else str(c) for c in p['chapitres']))
        bib = plan.get('bibliographie', [])
        if bib: lignes.append('Bibliographie : ' + ' ; '.join(f"{b.get('auteur')}, {b.get('titre')} ({b.get('annee')})" for b in bib))
    n = lambda k: x.get(k)
    lignes.append(f"Mesures automatiques sur /20 : relecture {n('note')}, cohérence {n('coh')}, fiabilité {n('fia')}, utilité {n('uti')}, innovation {n('inn')}, imaginaire {n('ima')}, réel {n('ree')}, logique {n('log')}, excellence {n('exc')}.")
    return '\n'.join(lignes) + '\n\n' + corps
os.makedirs('dossiers', exist_ok=True)
for x in choisis:
    open(f"dossiers/{x['slug']}.md", 'w').write(dossier(x))
json.dump([{'slug': x['slug'], 'titre': x['titre'], 'edition': x['edition'], 'exc': x['exc']} for x in choisis], open('candidats.json', 'w'), ensure_ascii=False, indent=1)
print(len(choisis), 'candidats')
for x in choisis: print(f"  {x['exc']:5} {x['edition'][:24]:24} {x['titre'][:60]}  ({len(open('dossiers/'+x['slug']+'.md').read().split())} mots)")
