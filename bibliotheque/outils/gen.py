"""Page « Le meilleur du catalogue » : classement de tous les livres, PDF directs pour la sélection."""
import json, sys
P = sys.argv[1]
URL = {'Sésame': '43BC1doBFzra7VAxZjXYuY', 'Innovation Engine · Étincelle': 'D3WUtFuhMFtx42kdrHxKK2', 'Prométhée': 'DTSRyTYhtFTmLpcPW87tyU', 'Chœur': 'S2VT3X4GSBvJLaWdaxc8Lj',
       'Babel': '9TA2tKvc4ABLtdcDEZ2fbd', 'Atelier': '7xLoq9NaKtQoM2i35Gp9bz', 'Horizons': 'T1azSFktQ4DiJoM7PSWFGL', 'Anima': 'VdbaomJjCA8KAPAYyywXrB',
       'Travelling': 'Wj4pLXS51XEDGJ9RWi5Uoi', 'Charnière': '5TreCaqkzrzcmDNuMmk1za', 'Panthéon': 'Py7j7tCobi1rLoV5foFjdV', 'Écrin': 'Vobt4w4bs1Crw9arWwrDF8',
       'Cadence': '18y6yGfELCD58sfepcicmd', 'Vitrine': '7pZWTofvHiSb2UhYTRR8NY', 'Lemoon app': 'Mb4TGkEUay7wdFkseZTTbT', 'Bibliothèque historique': 'QcemggvA5hWLGW8SwJ3yNf'}
SEL = {x['slug']: x for x in json.load(open(P + '/selection/livres.json'))}
CAT = json.load(open(P + '/selection/livres_catalogue.json'))
import os
JR = {}
for x in CAT:
    fj = f"/home/user/agentsecctest1/bibliotheque/{x['slug']}/revue_jury.json"
    if os.path.exists(fj):
        j = json.load(open(fj)); JR[x['slug']] = dict(jury=j['note_jury'], jv=j['verdicts'], jr=[r['texte'] for r in j['revisions'][:3]])
    fa = f"/home/user/agentsecctest1/bibliotheque/{x['slug']}/revue_academique.json"
    if os.path.exists(fa):
        a = json.load(open(fa)); JR.setdefault(x['slug'], {}).update(acad=a['note_academique'], an=a['niveau'], ad=a['discipline'], av=a['verdicts'], at=a['rang_top10'], ar=[r['texte'] for r in a['revisions'][:3]])
D = []
for i, x in enumerate(CAT, 1):
    s = SEL.get(x['slug'])
    D.append(dict(r=i, t=x['titre'], s=(s or x).get('sous', ''), e=x['edition'], n=x.get('note'), ns=x.get('note_src'),
                  coh=x.get('coh'), fia=x.get('fia'), uti=x.get('uti'), inn=x.get('inn'), ima=x.get('ima'), ree=x.get('ree'), log=x.get('log'),
                  exc=x.get('exc'), est=x.get('estime', []), **JR.get(x['slug'], {}), p=(s or {}).get('pages'),
                  f=f"pdf/{x['slug']}.pdf" if s else None, nom=s['nom'] if s else None, lib='https://claude.ai/artifact/' + URL[x['edition']]))
data = json.dumps(D, ensure_ascii=False).replace('<', '\\u003c')
open(P + '/selection/meilleur-du-catalogue.html', 'w').write(open(P + '/selection/gabarit.html').read().replace('__DATA__', data))
print(len(D), 'livres,', sum(1 for d in D if d['f']), 'téléchargeables ici')
