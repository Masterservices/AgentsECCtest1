"""Fiche de correction par livre à partir des notes du jury : bibliotheque/<slug>/revue_jury.md et .json"""
import json, os, glob
import jury
R = '/home/user/agentsecctest1/bibliotheque'
ROLES = {'verificateur': 'Vérificateur des faits', 'critique': 'Critique', 'pedagogue': 'Pédagogue', 'editeur': 'Éditeur grand public', 'commercial': 'Directeur commercial'}
NOMS = {k: nom.split(' (')[0] for k, nom, _ in jury.CRIT}
T = json.load(open('tous.json')); res = []
for x in T:
    s = x['slug']; av = {r: json.load(open(f'notes/{r}__{s}.json')) for r in ROLES if os.path.exists(f'notes/{r}__{s}.json')}
    if not av: continue
    moy = round(sum(a['score'] for a in av.values()) / len(av), 1)
    votes = {v: sum(1 for a in av.values() if a.get('verdict') == v) for v in ['publier', 'reviser', 'ecarter']}
    crit = {k: round(sum(float(a[k]) for a in av.values()) / len(av), 1) for k in NOMS}
    revs = []
    for r in ROLES:            # le vérificateur d'abord : ses révisions touchent l'exactitude
        for v in av.get(r, {}).get('revisions', []):
            if v and v not in [e['texte'] for e in revs]: revs.append({'juré': ROLES[r], 'texte': v})
    J = dict(slug=s, titre=x['titre'], edition=x['edition'], note_jury=moy, verdicts=votes, criteres=crit, jures=len(av),
             avis={ROLES[r]: {k: av[r][k] for k in list(NOMS) + ['verdict', 'forces', 'faiblesses', 'score']} for r in ROLES if r in av}, revisions=revs)
    md = [f"# Fiche de correction — {x['titre']}", '', f"Édition : {x['edition']}  ", f"Note du jury : **{moy}/20** ({len(av)} jurés) — verdicts : {votes['publier']} publier, {votes['reviser']} réviser, {votes['ecarter']} écarter", '',
          '## Notes par critère', '', '| Critère | ' + ' | '.join(ROLES[r] for r in ROLES if r in av) + ' | Moyenne |', '|---|' + '---|' * (len(av) + 1)]
    for k, nom in NOMS.items():
        md.append(f'| {nom} | ' + ' | '.join(str(av[r][k]) for r in ROLES if r in av) + f' | {crit[k]} |')
    md += ['', '## Ce que disent les jurés', '']
    for r in ROLES:
        if r in av: md += [f"**{ROLES[r]}** ({av[r].get('verdict')}, {av[r]['score']}/20)  ", f"Forces : {av[r].get('forces','')}  ", f"Faiblesses : {av[r].get('faiblesses','')}", '']
    md += ['## Révisions à faire', ''] + [f"{i}. {e['texte']} *({e['juré']})*" for i, e in enumerate(revs, 1)] + ['']
    os.makedirs(f'{R}/{s}', exist_ok=True)
    open(f'{R}/{s}/revue_jury.md', 'w').write('\n'.join(md)); json.dump(J, open(f'{R}/{s}/revue_jury.json', 'w'), ensure_ascii=False, indent=1)
    res.append(J)
res.sort(key=lambda j: -j['note_jury'])
json.dump([{k: j[k] for k in ['slug', 'titre', 'edition', 'note_jury', 'verdicts', 'criteres']} | {'nb_revisions': len(j['revisions'])} for j in res],
          open('fiches_resume.json', 'w'), ensure_ascii=False, indent=1)
print(len(res), 'fiches écrites')
