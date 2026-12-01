"""Fabrique la page d'une bibliothèque d'édition à partir du gabarit de la bibliothèque principale.
Usage : gen_edition.py CLE [URL_ACCUEIL]
Écrit scratchpad/editions/CLE/index.html et affiche la carte {chemin publié: fichier PDF} à publier."""
import json
import os
import re
import sys

S = '/tmp/claude-0/-home-user/7b9407f0-d9f7-5a22-ac79-5e12ecb74dd8/scratchpad'
GABARIT = f'{S}/bibliotheque/index.html'
DEPOT = '/home/user/agentsecctest1/bibliotheque'

# Clé -> {nom, objectif, livres: [[slug, thème, c1, c2, collection]]}
ED = json.load(open(f'{S}/editions.json'))
cle = sys.argv[1]
accueil = sys.argv[2] if len(sys.argv) > 2 else ''
nom, objectif, livres = ED[cle]['nom'], ED[cle]['objectif'], ED[cle]['livres']

B, fichiers = [], {}
for slug, theme, c1, c2, coll in livres:
    D = f'{DEPOT}/{slug}'
    c, p = json.load(open(f'{D}/controle.json')), json.load(open(f'{D}/plan.json'))
    B.append({"slug": slug, "titre": p['titre'], "sous_titre": p['sous_titre'], "theme": theme, "collection": coll,
              "edition": c['edition'], "c1": c1, "c2": c2, "pages": c['pages'], "mots": c['mots'],
              "chapitres": sum(len(x['chapitres']) for x in p['parties']), "parties": [x['titre'] for x in p['parties']],
              "fichier": f"pdf/{slug}.pdf", "nom_fichier": c['pdf'], "note": c['note'], "note_src": c.get('note_src', 'relu'),
              "date": c.get('date', '2026-11-28T21:00')})
    fichiers[f"pdf/{slug}.pdf"] = f"{D}/{c['pdf']}"

# Notes mesurées (selection/notes.py sur tout le catalogue)
NOTES = {x['slug']: x for x in json.load(open(f'{S}/selection/livres_catalogue.json'))}
for b in B:
    n = NOTES.get(b['slug'], {})
    for k in ['coh', 'fia', 'uti', 'inn', 'ima', 'ree', 'log', 'exc']:
        b[k] = n.get(k)
    b['est'] = n.get('estime', [])
h = open(GABARIT).read()
m = re.search(r'const BOOKS = (\[.*?\]);\n', h, re.S)
h = h[:m.start(1)] + json.dumps(B, ensure_ascii=False) + h[m.end(1):]
retour = (f'<a class="retour" href="{accueil}">← Toutes les éditions</a>' if accueil else '')
R = [('<title>Bibliothèque Oussama Ghorbel</title>', f'<title>Édition {nom}</title>'),
     ('<span class="eyebrow">Collection · Première édition 2026</span>',
      f'{retour}<span class="eyebrow">Bibliothèque Oussama Ghorbel · Édition</span>'),
     ('<h1>Bibliothèque Oussama Ghorbel</h1>', f'<h1>{nom}</h1>'),
     ("<p>Des livres pratiques sur l'argent, l'entreprise et la façon de mener sa vie, et la série Innovation Engine. Chaque titre se télécharge en PDF, prêt à lire ou à imprimer.</p>",
      f"<p>{objectif} Chaque titre se télécharge en PDF, prêt à lire ou à imprimer.</p>"),
     ('.filters{', '.retour{font-size:.85rem;color:var(--accent);text-decoration:none;justify-self:start}.retour:hover{text-decoration:underline}.filters{')]
for a, b in R:
    assert h.count(a) == 1, a[:40]
    h = h.replace(a, b)
os.makedirs(f'{S}/editions/{cle}', exist_ok=True)
open(f'{S}/editions/{cle}/index.html', 'w').write(h)
print(json.dumps(fichiers, ensure_ascii=False))
