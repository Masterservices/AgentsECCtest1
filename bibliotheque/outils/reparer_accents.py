"""Répare les caractères abîmés (U+FFFD) d'un livre en devinant le mot d'après le vocabulaire des autres livres.
Usage : reparer_accents.py SLUG [--ecrire]"""
import re, sys, glob, collections
W = '/tmp/claude-0/-home-user/7b9407f0-d9f7-5a22-ac79-5e12ecb74dd8/scratchpad/usine-pilote/work'
slug, ecrire = sys.argv[1], '--ecrire' in sys.argv
DOS = slug if slug.startswith('/') else f'{W}/{slug}/chapitres_v2'
voc = collections.Counter()
for f in glob.glob(f'{W}/*/chapitres_v2/*.md') + glob.glob('/home/user/agentsecctest1/bibliotheque/*/chapitres_v2/*.md'):
    t = open(f, 'rb').read().decode('utf-8', 'replace')
    voc.update(w for w in re.findall(r"[A-Za-zÀ-ÿœŒ’']+", t))
reste = 0
for f in sorted(glob.glob(f'{DOS}/*.md')):
    t = open(f, 'rb').read().decode('utf-8', 'replace'); o = t
    def rep(m):
        global reste
        g, a, d = m.group(0), m.group(1), m.group(3)
        if not a and d in ('', ' ') : pass
        pat = re.compile('^' + re.escape(a) + r"[^\sA-Za-z]" + re.escape(d) + '$')
        cands = [(n, w) for w, n in voc.items() if pat.match(w)]
        # cas apostrophe typographique (l’état) ou guillemet (« mot) ou à isolé
        if not cands:
            for c in ('’', '«', 'à', 'é', 'è'):
                w = a + c + d
                if a == '' and d == '' : continue
                if voc.get(w) or (c in '’«' ): cands = [(1, w)]; break
        if not cands:
            reste += 1; print('  ?', f[-8:], repr(m.string[max(0,m.start()-25):m.end()+25])); return g
        w = max(cands)[1]
        if "'" in w and o.count('’') > o.count("'"): w = w.replace("'", '’')
        print('  ', f[-8:], a + '◆' + d, '→', w)
        return w
    t = re.sub(r"([A-Za-zÀ-ÿœ]*)(�+)([A-Za-zÀ-ÿœ]*)", rep, t)
    if ecrire and t != o: open(f, 'w').write(t)
print('non résolus :', reste)
