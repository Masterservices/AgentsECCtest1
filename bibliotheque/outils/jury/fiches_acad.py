"""Fiche académique par livre : bibliotheque/<slug>/revue_academique.md et .json (jury académique)."""
import json, os
R = '/home/user/agentsecctest1/bibliotheque'
ROLES = {'methodologiste': 'Méthodologiste', 'bibliothecaire': 'Bibliothécaire universitaire', 'professeur': 'Professeur de la discipline',
         'epistemologue': 'Épistémologue', 'pedagogue_univ': 'Pédagogue universitaire'}
CRIT = {'rigueur': 'Rigueur du raisonnement', 'sources': 'Sources et références', 'exactitude': 'Exactitude conceptuelle',
        'profondeur': 'Profondeur', 'epistemique': 'Honnêteté épistémique', 'enseignement': 'Usage en enseignement'}
VERD = {'citable': 'citable', 'reserves': 'citable avec réserves', 'non_academique': 'non académique'}
NIV = {'lycee': 'lycée', 'vulgarisation': 'vulgarisation', 'licence': 'licence', 'master': 'master', 'doctorat': 'doctorat'}
A = json.load(open('agregat_acad.json'))
B = {x['slug']: x for x in json.load(open('borda_acad.json'))}
V = json.load(open('verdict_acad.json'))
RANG = {}
for l in V['laureats']:
    for x in A:
        if l['titre'].startswith(x['titre']): RANG[x['slug']] = l['rang']
A.sort(key=lambda x: -x['moyenne'])
res = []
for i, x in enumerate(A, 1):
    s, av = x['slug'], x['avis']
    revs = []
    for r in ROLES:
        for t in av.get(r, {}).get('revisions', []):
            if t and t not in [e['texte'] for e in revs]: revs.append({'juré': ROLES[r], 'texte': t})
    verdict = max(x['verdicts'], key=lambda k: (x['verdicts'][k], k == 'reserves'))
    J = dict(slug=s, titre=x['titre'], edition=x['edition'], note_academique=x['moyenne'], rang_note=i, rang_top10=RANG.get(s),
             points_debat=B.get(s, {}).get('borda'), niveau=x['niveau'], discipline=x['discipline'], dewey=x['dewey'],
             verdict=verdict, verdicts=x['verdicts'], criteres=x['crit'],
             avis={ROLES[r]: {k: av[r].get(k) for k in list(CRIT) + ['niveau', 'verdict', 'forces', 'faiblesses', 'score']} for r in ROLES if r in av},
             revisions=revs)
    vv = x['verdicts']
    md = [f"# Fiche académique — {x['titre']}", '', f"Édition : {x['edition']}  ",
          f"Note académique : **{x['moyenne']}/20** (rang {i} sur {len(A)}" + (f", **top 10 académique n° {RANG[s]}**" if s in RANG else '') + ")  ",
          f"Niveau : {NIV.get(x['niveau'], x['niveau'])} · Discipline : {x['discipline']} · Dewey : {x['dewey']}  ",
          f"Verdicts : {vv.get('citable', 0)} citable, {vv.get('reserves', 0)} avec réserves, {vv.get('non_academique', 0)} non académique", '',
          '## Notes par critère', '', '| Critère | ' + ' | '.join(ROLES[r] for r in ROLES if r in av) + ' | Moyenne |', '|---|' + '---|' * (len(av) + 1)]
    for k, nom in CRIT.items():
        md.append(f'| {nom} | ' + ' | '.join(str(av[r][k]) for r in ROLES if r in av) + f" | {x['crit'][k]} |")
    md += ['', '## Ce que disent les jurés', '']
    for r in ROLES:
        if r in av:
            md += [f"**{ROLES[r]}** ({VERD.get(av[r].get('verdict'), av[r].get('verdict'))}, {av[r]['score']}/20, niveau {NIV.get(av[r].get('niveau'), av[r].get('niveau'))})  ",
                   f"Forces : {av[r].get('forces', '')}  ", f"Faiblesses : {av[r].get('faiblesses', '')}", '']
    md += ['## Corrections pour une version académique', ''] + [f"{n}. {e['texte']} *({e['juré']})*" for n, e in enumerate(revs, 1)] + ['']
    os.makedirs(f'{R}/{s}', exist_ok=True)
    open(f'{R}/{s}/revue_academique.md', 'w').write('\n'.join(md))
    json.dump(J, open(f'{R}/{s}/revue_academique.json', 'w'), ensure_ascii=False, indent=1)
    res.append({k: J[k] for k in ['slug', 'titre', 'edition', 'note_academique', 'rang_note', 'rang_top10', 'niveau', 'discipline', 'dewey', 'verdict', 'verdicts', 'criteres']})
json.dump(res, open('fiches_acad_resume.json', 'w'), ensure_ascii=False, indent=1)
print(len(res), 'fiches académiques ;', len(RANG), 'lauréats repérés')
