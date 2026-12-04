"""Page « Verdict du jury académique » : le top 10 citable en contexte universitaire."""
import json, html, re
P = '/tmp/claude-0/-home-user/7b9407f0-d9f7-5a22-ac79-5e12ecb74dd8/scratchpad/jury'
URL = {'Sésame': '43BC1doBFzra7VAxZjXYuY', 'Innovation Engine · Étincelle': 'D3WUtFuhMFtx42kdrHxKK2', 'Prométhée': 'DTSRyTYhtFTmLpcPW87tyU', 'Chœur': 'S2VT3X4GSBvJLaWdaxc8Lj',
       'Babel': '9TA2tKvc4ABLtdcDEZ2fbd', 'Atelier': '7xLoq9NaKtQoM2i35Gp9bz', 'Horizons': 'T1azSFktQ4DiJoM7PSWFGL', 'Anima': 'VdbaomJjCA8KAPAYyywXrB',
       'Travelling': 'Wj4pLXS51XEDGJ9RWi5Uoi', 'Charnière': '5TreCaqkzrzcmDNuMmk1za', 'Panthéon': 'Py7j7tCobi1rLoV5foFjdV', 'Écrin': 'Vobt4w4bs1Crw9arWwrDF8',
       'Cadence': '18y6yGfELCD58sfepcicmd', 'Vitrine': '7pZWTofvHiSb2UhYTRR8NY', 'Lemoon app': 'Mb4TGkEUay7wdFkseZTTbT', 'Bibliothèque historique': 'QcemggvA5hWLGW8SwJ3yNf'}
V = json.load(open(P + '/verdict_acad.json'))
F = {x['slug']: x for x in json.load(open(P + '/fiches_acad_resume.json'))}
B = {x['slug']: x for x in json.load(open(P + '/borda_acad.json'))}
TOP = {x['rang_top10']: x for x in F.values() if x['rang_top10']}
CSS = re.search(r'<style>(.*?)</style>', open(P + '/verdict-du-jury.html').read(), re.S).group(1)
CSS = CSS.replace("le procès-verbal d'un jury éditorial", "le procès-verbal d'un jury universitaire")
e = lambda s: html.escape(str(s))
v = lambda x: str(x).replace('.', ',')
NIV = {'lycee': 'lycée', 'vulgarisation': 'vulgarisation', 'licence': 'licence', 'master': 'master', 'doctorat': 'doctorat'}
CR = [('rigueur', 'Rigueur'), ('sources', 'Sources'), ('exactitude', 'Exactitude'), ('profondeur', 'Profondeur'), ('epistemique', 'Honnêteté épist.'), ('enseignement', 'Enseignement')]
cartes = []
for l in V['laureats']:
    a = TOP[l['rang']]; b = B.get(a['slug'], {}); vv = a['verdicts']
    barres = ''.join(f'<div class="c"><span>{n}</span><b>{v(a["criteres"][k])}</b><i style="--w:{a["criteres"][k]*5}%"></i></div>' for k, n in CR)
    revs = ''.join(f'<li>{e(r)}</li>' for r in l['corrections'])
    lien = 'https://claude.ai/artifact/' + URL[a['edition']]
    cartes.append(f'''<article class="laureat"><div class="rang">{l["rang"]}</div><div class="corps">
<p class="ed">{e(a["edition"])} · niveau {e(NIV.get(a["niveau"], a["niveau"]))} · {e(a["discipline"])} · Dewey {e(a["dewey"])}</p><h3>{e(a["titre"])}</h3>
<p class="chiffres"><b>{v(a["note_academique"])}/20</b> note académique · <b>{b.get("borda", 0)}</b> points au débat · {vv.get("citable", 0)} « citable », {vv.get("reserves", 0)} avec réserves</p>
<p>{e(l["raison"])}</p><p class="public"><b>Usage :</b> {e(l["usage"])}</p>
<div class="grille">{barres}</div>
<details><summary>Les corrections demandées</summary><ol>{revs}</ol></details>
<a class="lien" href="{lien}">Ouvrir dans {e("la bibliothèque historique" if a["edition"] == "Bibliothèque historique" else a["edition"])} →</a></div></article>''')
div = ''.join(f'<li>{e(d)}</li>' for d in V.get('divergences', []))
non = ''.join(f'<li><b>{e(d["titre"])}</b> : {e(d["raison"])}</li>' for d in V.get('non_retenus', []))
N = len(F); cit = sum(1 for x in F.values() if x['verdict'] == 'citable'); nonac = sum(1 for x in F.values() if x['verdict'] == 'non_academique')
niv = {k: sum(1 for x in F.values() if x['niveau'] == k) for k in ['master', 'licence', 'vulgarisation', 'lycee']}
page = f'''<title>Verdict académique</title>
<meta name="claude:viewport-fit-sides" content="cover">
<link rel="preconnect" href="https://fonts.googleapis.com"><link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
<link rel="stylesheet" href="https://fonts.googleapis.com/css2?family=Bodoni+Moda:opsz,wght@6..96,500;6..96,700&family=Figtree:wght@400;500;600&display=swap">
<style>{CSS}
.stats{{display:grid;grid-template-columns:repeat(auto-fit,minmax(min(100%,130px),1fr));gap:10px}}
.stats div{{background:var(--panel);border:1px solid var(--line);border-radius:6px;padding:10px 12px;font-size:13px;color:var(--muted)}}
.stats b{{display:block;font-family:"Bodoni Moda",Georgia,serif;font-size:26px;color:var(--ink);line-height:1.1}}
</style>
<div class="wrap">
<header>
<a class="retour" href="https://claude.ai/artifact/FueMjt28gS5n3abhCAwWVd">← Toutes les éditions</a>
<h1>Verdict du jury académique : les dix livres citables</h1>
<p>Un jury universitaire de cinq spécialistes, chacun incarné par un modèle d'intelligence artificielle différent, a noté les {N} livres du catalogue selon des critères académiques. Il a ensuite débattu des meilleurs, puis un président a rendu le verdict. Les dix lauréats peuvent servir de support de cours ou de référence, après les corrections indiquées.</p>
<p class="muted">{e(V.get("synthese", ""))}</p>
<p><a class="lien" href="https://claude.ai/artifact/2WoMb2HPe9RDYS4wovgvFc#academique">Voir le classement académique des {N} livres →</a></p>
</header>
<section><h2>Le catalogue vu par l'université</h2><div class="stats">
<div><b>{cit}</b>livres jugés « citables »</div><div><b>{N - cit - nonac}</b>citables avec réserves</div><div><b>{nonac}</b>non académiques</div>
<div><b>{niv["master"]}</b>niveau master</div><div><b>{niv["licence"]}</b>niveau licence</div><div><b>{niv["vulgarisation"] + niv["lycee"]}</b>vulgarisation ou lycée</div></div></section>
<section><h2>Le jury</h2><div class="jury">
<div><b>Méthodologiste</b>qwen-3.8-max-thinking</div><div><b>Bibliothécaire universitaire</b>deepseek-v4.1-flash</div><div><b>Professeur de la discipline</b>qwen-3.7-max-thinking</div>
<div><b>Épistémologue</b>xiaomi-mimo-2.6</div><div><b>Pédagogue universitaire</b>qwen-3.7-max</div></div>
<p class="muted" style="margin:10px 0 0">Barème sur 20 : rigueur du raisonnement 25 %, sources et références 20 %, exactitude conceptuelle 20 %, profondeur 15 %, honnêteté épistémique 10 %, usage en enseignement 10 %. Chaque juré donne aussi un niveau (lycée, vulgarisation, licence, master), une discipline, une cote Dewey et un verdict : citable, citable avec réserves, ou non académique. Débat : chaque juré classe ses dix livres, les points s'additionnent (10 pour le premier, 1 pour le dixième).</p></section>
<section><h2>Les lauréats</h2>{"".join(cartes)}</section>
<section><h2>Les débats</h2><ul>{div}</ul></section>
<section><h2>Finalistes non retenus</h2><ul>{non}</ul></section>
<footer>Délibération sur Dialagram, 2 et 3 décembre 2026 : {N * 5} notations, 5 classements argumentés, 1 verdict. Chaque livre a sa fiche <code>revue_academique.md</code> dans le dépôt. © 2026 Oussama Ghorbel.</footer>
</div>
'''
open(P + '/verdict-academique.html', 'w').write(page)
print('ok', len(page), cit, nonac, niv)
