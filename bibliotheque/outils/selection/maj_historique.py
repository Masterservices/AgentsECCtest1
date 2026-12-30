"""Ajoute les huit notes aux livres de la page de la bibliothèque historique."""
import json, re, sys
P = sys.argv[1]; f = P + '/bibliotheque/index.html'; h = open(f).read()
NOTES = {x['slug']: x for x in json.load(open(P + '/selection/livres_catalogue.json'))}
m = re.search(r'const BOOKS = (\[.*?\]);\n', h, re.S); B = json.loads(m.group(1)); n = 0
for b in B:
    x = NOTES.get(b['slug'], {})
    for k in ['coh', 'fia', 'uti', 'inn', 'ima', 'ree', 'log', 'exc']: b[k] = x.get(k)
    b['est'] = x.get('estime', []); n += b['exc'] is not None
h = h[:m.start(1)] + json.dumps(B, ensure_ascii=False) + h[m.end(1):]
open(f, 'w').write(h); print(n, '/', len(B), 'livres historiques notés')
