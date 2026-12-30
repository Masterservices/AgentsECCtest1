import json, html
P = '/tmp/claude-0/-home-user/7b9407f0-d9f7-5a22-ac79-5e12ecb74dd8/scratchpad/jury'
URL = {'Sésame': '43BC1doBFzra7VAxZjXYuY', 'Innovation Engine · Étincelle': 'D3WUtFuhMFtx42kdrHxKK2', 'Prométhée': 'DTSRyTYhtFTmLpcPW87tyU', 'Chœur': 'S2VT3X4GSBvJLaWdaxc8Lj',
       'Babel': '9TA2tKvc4ABLtdcDEZ2fbd', 'Atelier': '7xLoq9NaKtQoM2i35Gp9bz', 'Horizons': 'T1azSFktQ4DiJoM7PSWFGL', 'Anima': 'VdbaomJjCA8KAPAYyywXrB',
       'Travelling': 'Wj4pLXS51XEDGJ9RWi5Uoi', 'Charnière': '5TreCaqkzrzcmDNuMmk1za', 'Panthéon': 'Py7j7tCobi1rLoV5foFjdV', 'Écrin': 'Vobt4w4bs1Crw9arWwrDF8',
       'Cadence': '18y6yGfELCD58sfepcicmd', 'Vitrine': '7pZWTofvHiSb2UhYTRR8NY', 'Lemoon app': 'Mb4TGkEUay7wdFkseZTTbT', 'Bibliothèque historique': 'QcemggvA5hWLGW8SwJ3yNf'}
V = json.load(open(P + '/verdict.json')); A = {x['titre']: x for x in json.load(open(P + '/agregat.json'))}
B = {x['titre']: x for x in json.load(open(P + '/borda.json'))}
e = lambda s: html.escape(str(s))
v = lambda x: str(x).replace('.', ',')
CR = [('attrait', 'Attrait'), ('ecriture', 'Écriture'), ('fiabilite', 'Fiabilité'), ('valeur', 'Valeur'), ('originalite', 'Originalité'), ('revision', 'Prêt à publier')]
cartes = []
for l in V['laureats']:
    a = A[l['titre']]; b = B.get(l['titre'], {})
    barres = ''.join(f'<div class="c"><span>{n}</span><b>{v(a["crit"][k])}</b><i style="--w:{a["crit"][k]*5}%"></i></div>' for k, n in CR)
    revs = ''.join(f'<li>{e(r)}</li>' for r in l['revisions'])
    lien = 'https://claude.ai/artifact/' + URL[a['edition']]
    cartes.append(f'''<article class="laureat"><div class="rang">{l["rang"]}</div><div class="corps">
<p class="ed">{e(a["edition"])}</p><h3>{e(l["titre"])}</h3>
<p class="chiffres"><b>{v(a["moyenne"])}/20</b> note du jury · <b>{b.get("borda", "–")}</b> points au débat · 5 jurés sur 5 : réviser puis publier</p>
<p>{e(l["raison"])}</p><p class="public"><b>Public :</b> {e(l["public"])}</p>
<div class="grille">{barres}</div>
<details><summary>Les trois révisions demandées</summary><ol>{revs}</ol></details>
<a class="lien" href="{lien}">Ouvrir dans {e("la bibliothèque historique" if a["edition"] == "Bibliothèque historique" else a["edition"])} →</a></div></article>''')
div = ''.join(f'<li>{e(d)}</li>' for d in V.get('divergences', []))
non = ''.join(f'<li><b>{e(d["titre"])}</b> : {e(d["raison"])}</li>' for d in V.get('non_retenus', []))
page = f'''<title>Verdict du jury</title>
<meta name="claude:viewport-fit-sides" content="cover">
<link rel="preconnect" href="https://fonts.googleapis.com"><link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
<link rel="stylesheet" href="https://fonts.googleapis.com/css2?family=Bodoni+Moda:opsz,wght@6..96,500;6..96,700&family=Figtree:wght@400;500;600&display=swap">
<style>
/* VOICE work : le procès-verbal d'un jury éditorial
   IDEA un palmarès de prix littéraire, numéroté, avec les attendus du jury
   PICTURE la liste des dix lauréats, chacun avec ses six notes en barres
   COLOUR fond de la maison, encre vert sombre, or pour les rangs
   TYPE Bodoni Moda + Figtree, comme le portail
   LAYOUT verdict et méthode en tête, puis les dix lauréats, puis débats et écartés */
:root{{color-scheme:light dark;--bg:light-dark(#f6f5f0,#141917);--panel:light-dark(#ffffff,#1c2320);--ink:light-dark(#1c2421,#e6ebe7);--muted:light-dark(#5a6560,#9aa69f);--line:light-dark(#dcdcd3,#2d3632);--accent:light-dark(#2f5d50,#7fb8a6);--or:light-dark(#9a6b12,#e0b257)}}
:root[data-theme=light]{{color-scheme:light}}:root[data-theme=dark]{{color-scheme:dark}}
*{{box-sizing:border-box;min-width:0}}
body{{background:var(--bg);color:var(--ink);font:16px/1.55 "Figtree",system-ui,sans-serif;margin:0;overflow-x:clip}}
.wrap{{max-width:980px;margin:0 auto;padding-left:max(5vw,16px,env(safe-area-inset-left,0px));padding-right:max(5vw,16px,env(safe-area-inset-right,0px));padding-block:40px 64px;display:grid;gap:30px}}
h1{{font-family:"Bodoni Moda",Georgia,serif;font-weight:700;font-size:clamp(34px,5vw,50px);line-height:1.05;letter-spacing:-.02em;margin:0}}
h2{{font-family:"Bodoni Moda",Georgia,serif;font-weight:500;font-size:26px;margin:0 0 10px}}
h3{{margin:0;font-size:21px;line-height:1.25}}
header{{display:grid;gap:12px;border-bottom:1px solid var(--line);padding-bottom:22px}}
header p{{margin:0;max-width:68ch}}.muted{{color:var(--muted)}}
.retour{{color:var(--accent);font-size:14px;text-decoration:none}}
.jury{{display:grid;grid-template-columns:repeat(auto-fit,minmax(min(100%,170px),1fr));gap:10px}}
.jury div{{background:var(--panel);border:1px solid var(--line);border-radius:6px;padding:10px 12px;font-size:14px}}
.jury b{{display:block;font-size:15px}}
.laureat{{display:grid;grid-template-columns:56px minmax(0,1fr);gap:14px;border-top:1px solid var(--line);padding-top:18px}}
.rang{{font-family:"Bodoni Moda",Georgia,serif;font-weight:700;font-size:44px;line-height:1;color:var(--or)}}
.corps{{display:grid;gap:8px}}.corps p{{margin:0}}
.ed{{font-size:13px;color:var(--muted);font-weight:600}}
.chiffres{{font-size:14px;color:var(--muted)}}.chiffres b{{color:var(--ink)}}
.public{{font-size:15px}}
.grille{{display:grid;grid-template-columns:repeat(3,minmax(0,1fr));gap:6px 14px;max-width:520px}}
.c{{display:grid;gap:2px;font-size:12px;color:var(--muted)}}.c b{{color:var(--ink);font-size:14px}}
.c i{{display:block;height:4px;border-radius:2px;background:var(--line);overflow:hidden}}.c i::after{{content:"";display:block;height:100%;width:var(--w);background:var(--accent)}}
details summary{{cursor:pointer;font-weight:600;font-size:15px}}details ol{{margin:6px 0 0;padding-left:20px}}
.lien{{color:var(--accent);font-weight:600;text-decoration:none;font-size:15px}}
ul{{margin:0;padding-left:20px;display:grid;gap:8px}}
footer{{font-size:13px;color:var(--muted);border-top:1px solid var(--line);padding-top:16px}}
@media(max-width:560px){{.laureat{{grid-template-columns:40px minmax(0,1fr)}}.rang{{font-size:34px}}.grille{{grid-template-columns:repeat(2,minmax(0,1fr))}}}}
</style>
<div class="wrap">
<header>
<a class="retour" href="https://claude.ai/artifact/FueMjt28gS5n3abhCAwWVd">← Toutes les éditions</a>
<h1>Verdict du jury : les dix livres à publier</h1>
<p>Un jury de cinq spécialistes, chacun incarné par un modèle d'intelligence artificielle différent, a lu les dossiers de 41 livres, les a notés, a débattu des 16 meilleurs, puis son président a rendu le verdict. Les dix lauréats méritent d'être révisés puis publiés pour le grand public.</p>
<p class="muted">{e(V.get("synthese", ""))}</p>
<p><a class="lien" href="https://claude.ai/artifact/2WoMb2HPe9RDYS4wovgvFc#jury">Voir le classement du jury pour les 382 livres →</a></p>
</header>
<section><h2>Le jury</h2><div class="jury">
<div><b>Éditeur grand public</b>qwen-3.7-max-thinking</div><div><b>Vérificateur des faits</b>deepseek-v4.1-flash</div><div><b>Critique</b>xiaomi-mimo-2.6</div>
<div><b>Directeur commercial</b>qwen-3.8-max-thinking</div><div><b>Pédagogue</b>qwen-3.7-max</div><div><b>Président</b>xiaomi-mimo-2.5</div></div>
<p class="muted" style="margin:10px 0 0">Barème sur 20 : attrait pour le grand public 25 %, fiabilité 20 %, écriture 15 %, valeur pour le lecteur 15 %, prêt à publier 15 %, originalité 10 %. Débat : chaque juré classe ses dix livres, les points s'additionnent (10 pour le premier, 1 pour le dixième). Aucun livre n'a reçu « publier tel quel » : tous demandent une révision.</p></section>
<section><h2>Les lauréats</h2>{"".join(cartes)}</section>
<section><h2>Les débats</h2><ul>{div}</ul></section>
<section><h2>Finalistes non retenus</h2><ul>{non}</ul></section>
<footer>Délibération sur Dialagram, 1er et 2 décembre 2026 : 205 notations, 5 classements argumentés, 1 verdict. © 2026 Oussama Ghorbel.</footer>
</div>
'''
open(P + '/verdict-du-jury.html', 'w').write(page)
print('ok', len(page))
