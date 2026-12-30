"""Ajoute un livre terminé à la page de la bibliothèque (copie locale), sans toucher aux autres.
Usage : ajout_biblio.py SLUG "THEME" "#c1" "#c2" [collection]
Lit controle.json (note, edition) et plan.json du livre dans le dépôt."""
import json
import re
import sys

PAGE = '/tmp/claude-0/-home-user/7b9407f0-d9f7-5a22-ac79-5e12ecb74dd8/scratchpad/bibliotheque/index.html'
slug, theme, c1, c2 = sys.argv[1:5]
coll = sys.argv[5] if len(sys.argv) > 5 else ""
D = f'/home/user/agentsecctest1/bibliotheque/{slug}'
c, p = json.load(open(f'{D}/controle.json')), json.load(open(f'{D}/plan.json'))
h = open(PAGE).read()
m = re.search(r'const BOOKS = (\[.*?\]);\n', h, re.S)
B = json.loads(m.group(1))
n0 = len(B)
assert not any(b['slug'] == slug for b in B), 'déjà présent'
B.insert(0, {"slug": slug, "titre": p['titre'], "sous_titre": p['sous_titre'], "theme": theme, "collection": coll,
             "edition": c['edition'], "c1": c1, "c2": c2, "pages": c['pages'], "mots": c['mots'],
             "chapitres": sum(len(x['chapitres']) for x in p['parties']), "parties": [x['titre'] for x in p['parties']],
             "fichier": f"pdf/{slug}.pdf", "nom_fichier": c['pdf'], "note": c['note'], "note_src": c.get('note_src', 'relu'),
             "date": "2026-11-28T21:00"})
h = h[:m.start(1)] + json.dumps(B, ensure_ascii=False) + h[m.end(1):]
open(PAGE, 'w').write(h)
print(n0, '→', len(B), '|', p['titre'], '|', c['edition'], c['note'])
