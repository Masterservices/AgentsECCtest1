#!/usr/bin/env python3
"""chansonnier.py – Livre de N chansons prêtes pour Suno (style, paroles balisées, API, traduction).

Usage :
  python3 chansonnier.py CONFIG.json DOSSIER [--etape themes|chansons|livre|tout] [--n 10]

CONFIG.json :
  {"slug": "...", "titre": "...", "sous_titre": "...", "edition": "...", "langue": "derja tunisienne",
   "ecritures": ["arabe", "latin"],   # « arabe » ajoute une ligne en écriture arabe ; « latin » la translittération
   "style": "rap tunisien", "public": "...", "nb": 1000, "consignes": "..."}

Étapes (reprenables : tout ce qui est déjà écrit dans DOSSIER est gardé) :
  themes   : N idées de chansons (titre, thème, sous-style, BPM, ambiance), sans doublon, par paquets de 50.
  chansons : les chansons par lots de 5, au format JSON validé (balises Suno, API, traduction ligne à ligne).
  livre    : guide d'emploi (rédigé par Dialagram une fois) + toutes les chansons -> PDF (polices DejaVu :
             API et écriture arabe mises en forme).
"""
import argparse
import json
import re
import sys
import time
import urllib.request
from concurrent.futures import ThreadPoolExecutor
from pathlib import Path

API = 'https://dialagram.me/router/v1/chat/completions'
MODELES = ['qwen-3.8-max-thinking', 'qwen-3.7-max-thinking']
CJK = re.compile(r'[぀-ヿ㐀-䶿一-鿿가-힯]')
ARABE = re.compile(r'[؀-ۿ]')
BALISE = re.compile(r'^\[(Intro|Verse[^\]]*|Pre-Chorus|Chorus|Hook|Bridge|Outro|Break|Drop|Interlude|Refrain)\]$', re.I)
ARTISTES = re.compile(r'\b(in the style of|like [A-Z][a-z]+ [A-Z]|feat\.)', re.I)


def appel(msg, essais=4):
    for e in range(essais):
        try:
            req = urllib.request.Request(API, data=json.dumps({'model': MODELES[min(e // 2, 1)], 'stream': True,
                                                               'messages': [{'role': 'user', 'content': msg}]}).encode(),
                                         headers={'Content-Type': 'application/json'})
            out = []
            for l in urllib.request.urlopen(req, timeout=1500):
                l = l.decode().strip()
                if l.startswith('data: {'):
                    for c in json.loads(l[6:]).get('choices', []):
                        out.append(c['delta'].get('content') or '')
            t = ''.join(out).strip()
            if t:
                return t
        except Exception as ex:
            print('  appel échoué :', ex, flush=True)
        time.sleep(20 * (e + 1))
    return ''


def json_de(t):
    t = t.strip()
    if t.startswith('```'):
        t = t.split('\n', 1)[1].rsplit('```', 1)[0]
    a, b = min([i for i in (t.find('['), t.find('{')) if i >= 0] or [0]), max(t.rfind(']'), t.rfind('}'))
    try:
        return json.loads(t[a:b + 1])
    except json.JSONDecodeError:
        import json_repair  # guillemets non échappés, virgules manquantes : fréquents dans les réponses longues
        return json_repair.loads(t[a:b + 1])


REGLES = """RÈGLES ABSOLUES :
- Paroles 100 % originales. Aucun nom d'artiste, de chanson, de marque, de club, de personne réelle ou publique. Aucun extrait de chanson existante.
- Pas d'appel à la violence, à la haine, au crime ; pas d'apologie de la drogue ; pas d'insulte visant un groupe ; pas de contenu sexuel explicite. Les personnages sont adultes.
- Le prompt de style Suno est en anglais, 120 à 200 caractères, et décrit genre, tempo, instruments, voix, ambiance — jamais un nom d'artiste.
- Les paroles sont attractives : images concrètes, rimes et assonances, refrain court et répétable, punchlines ; peu de mots abstraits."""


def themes(cfg, d, n):
    f = d / 'themes.json'
    T = json.load(open(f)) if f.exists() else []
    while len(T) < n:
        k = min(50, n - len(T))
        deja = ' ; '.join(x['titre'] for x in T[-300:])
        msg = f"""Tu prépares un recueil de {cfg['nb']} chansons originales en {cfg['langue']}, style {cfg['style']}, pour {cfg.get('public', 'un large public adulte')}.
{cfg.get('consignes', '')}
Propose {k} idées de chansons NOUVELLES, variées (thèmes de la vie réelle, sous-styles, tempos, ambiances), différentes de celles-ci : {deja or '(aucune)'}.
{REGLES}
Réponds UNIQUEMENT avec un JSON : liste de {k} objets {{"titre": "...", "theme": "une phrase en français", "sous_style": "...", "bpm": 90, "ambiance": "..."}}."""
        try:
            L = json_de(appel(msg))
            vus = {x['titre'].lower() for x in T}
            L = [x for x in L if x.get('titre') and x['titre'].lower() not in vus]
            T += L[:k]
            json.dump(T, open(f, 'w'), ensure_ascii=False, indent=1)
            print(f'  thèmes : {len(T)}/{n}', flush=True)
        except Exception as ex:
            print('  thèmes : réponse invalide', ex, flush=True)
    return T[:n]


def format_champs(cfg):
    ar = 'arabe' in cfg.get('ecritures', [])
    champs = {"titre": "titre dans la langue", "titre_fr": "titre traduit en français",
              "style_suno": "prompt de style en anglais", "bpm": 90, "tonalite": "ex. La mineur"}
    lignes = {"balise_ou_vers": "[Verse 1] ou un vers"}
    if ar:
        lignes["arabe"] = "le vers en écriture arabe (vide pour une balise)"
    lignes.update({"latin": "le vers en écriture latine / translittération (la balise recopiée pour une balise)",
                   "api": "le vers en API, entre barres obliques /…/ (vide pour une balise)",
                   "fr": "traduction française du vers (vide pour une balise)"})
    if cfg.get('sans_traduction'):  # chansons déjà en français : pas de ligne de traduction
        del lignes["fr"]
        champs["titre_fr"] = "le même titre"
    champs["lignes"] = [lignes]
    return champs, ar


VOY = set('aeiouyɛɔœøəɑɐæɪʊʏɨʉɯɤʌɒɜɞɘɵ')


def rime(api):
    """Rime d'un vers d'après son API : dernière voyelle (nasale comprise) et consonnes qui suivent."""
    s = re.sub(r"[/ˈˌ.,;:!?«»'’‿\-\s]+$", '', api.strip().rstrip('/').strip())
    s = re.sub(r"[ˈˌ‿]", '', s)
    i = len(s) - 1
    while i >= 0 and s[i] not in VOY:
        i -= 1
    if i < 0:
        return ''
    j = i
    while j > 0 and (s[j - 1] in VOY or s[j] == '\u0303' or s[j - 1] == '\u0303'):
        j -= 1
    return s[j:].replace('ɑ̃', 'ã').replace('ɛ̃', 'ẽ')


def taux_rimes(vers):
    """Part des vers dont la rime revient dans un vers voisin (1 ou 2 vers avant ou après)."""
    R = [rime(v.get('api', '')) for v in vers]
    ok = sum(1 for k, r in enumerate(R) if r and any(0 <= k + d < len(R) and R[k + d] == r for d in (-2, -1, 1, 2)))
    return ok / max(1, len(R))


def valide(c, ar, trad=True, rimes=0):
    """Rend None si la chanson est bonne, sinon le motif du refus."""
    try:
        if not (c.get('titre') and c.get('titre_fr')):
            return 'titre manquant'
        if not 60 <= len(c.get('style_suno', '')) <= 320:
            return f"style Suno de {len(c.get('style_suno', ''))} caractères"
        if ARTISTES.search(c['style_suno']):
            return 'nom ou référence d artiste dans le style'
        L = c['lignes']
        tag = lambda l: (l.get('latin') or l.get('balise_ou_vers') or '').strip()
        balises = [l for l in L if BALISE.match(tag(l))]
        vers = [l for l in L if not BALISE.match(tag(l))]
        if len(balises) < 3 or len(vers) < 12:
            return f'{len(balises)} balises, {len(vers)} vers'
        if not any(re.search('chorus|hook|refrain', tag(l), re.I) for l in balises):
            return 'pas de refrain'
        manque = sum(1 for v in vers if not (v.get('latin', '').strip() and (v.get('fr', '').strip() or not trad) and v.get('api', '').strip()))
        if manque > 1:
            return f'{manque} vers sans latin, API ou traduction'
        if ar and sum(1 for v in vers if not ARABE.search(v.get('arabe', ''))) > 1:
            return 'vers sans écriture arabe'
        if rimes and taux_rimes(vers) < rimes:
            return f'rimes faibles ({taux_rimes(vers):.0%})'
        if CJK.search(json.dumps(c, ensure_ascii=False)):
            return 'caractères chinois'
        return None
    except Exception as ex:
        return f'forme invalide ({ex})'


def chansons(cfg, d, T, lot=5, par=3):
    dc = d / 'chansons'
    dc.mkdir(exist_ok=True)
    champs, ar = format_champs(cfg)
    lots = [(i, T[i:i + lot]) for i in range(0, len(T), lot)]

    def fait(i, idees):
        f = dc / f'{i:05d}.json'
        if f.exists():
            return
        gardees = {}
        for essai in range(4):
            reste = [x for x in idees if x['titre'] not in gardees]
            if not reste:
                break
            msg = f"""Écris {len(reste)} chansons originales en {cfg['langue']}, style {cfg['style']}, prêtes à coller dans Suno.
{cfg.get('consignes', '')}
Idées à développer, dans l'ordre : {json.dumps(reste, ensure_ascii=False)}
Chaque chanson : 2 à 3 couplets, un refrain (Chorus ou Hook) répété, éventuellement un pont ; balises Suno en anglais entre crochets, chacune sur sa propre ligne ([Intro], [Verse 1], [Chorus], [Verse 2], [Bridge], [Outro]…). 20 à 40 vers.
Pour CHAQUE vers : la forme {'en écriture arabe ET en translittération latine' if ar else 'dans la langue'}, la prononciation en API (alphabet phonétique international, précise, avec l'accent tonique){'' if cfg.get('sans_traduction') else ' et la traduction française'}.
Dans le JSON, échappe les guillemets à l'intérieur des textes (\\") ou utilise « ».
{REGLES}
Réponds UNIQUEMENT avec un JSON : liste de {len(reste)} objets de la forme {json.dumps(champs, ensure_ascii=False)}."""
            try:
                L = json_de(appel(msg))
                for idee, c in zip(reste, L):
                    motif = valide(c, ar, not cfg.get('sans_traduction'), cfg.get('rimes_min', 0))
                    if motif is None:
                        c['theme'] = idee.get('theme', '')
                        gardees[idee['titre']] = c
                    else:
                        print(f'  lot {i}: refusée ({motif})', flush=True)
            except Exception as ex:
                print(f'  lot {i}: JSON invalide ({ex})', flush=True)
        ok = [gardees[x['titre']] for x in idees if x['titre'] in gardees]
        if ok:
            json.dump(ok, open(f, 'w'), ensure_ascii=False, indent=1)
        print(f'  lot {i}: {len(ok)}/{len(idees)} chansons gardées', flush=True)

    with ThreadPoolExecutor(par) as ex:
        list(ex.map(lambda a: fait(*a), lots))
    toutes = []
    for f in sorted(dc.glob('*.json')):
        toutes += json.load(open(f))
    return toutes


def guide(cfg, d):
    f = d / 'guide.md'
    if f.exists():
        return f.read_text()
    ar = 'arabe' in cfg.get('ecritures', [])
    msg = f"""Écris en français le guide d'emploi (1 800 à 2 500 mots, Markdown, titres ##) d'un recueil de chansons originales en {cfg['langue']}, style {cfg['style']}, destiné à être chanté avec le générateur de musique Suno.
Sections : 1) comment utiliser une fiche dans Suno (champ « Style of Music » = le prompt de style ; champ « Lyrics » = les paroles {'en écriture latine ou arabe — tester les deux' if ar else ''} avec leurs balises ; mode Custom) ; 2) pourquoi l'API (alphabet phonétique international) aide à obtenir une belle prononciation, et comment s'en servir pour corriger une syllabe mal chantée (réécrire le mot selon l'API) ; 3) les sons propres à {cfg['langue']}, chacun avec son symbole API, un exemple et l'équivalent approché en français{' ; la correspondance des chiffres de l arabizi (3, 7, 9, 5…)' if ar else ''} ; 4) conseils de tempo, de structure et de refrain pour ce style ; 5) règles : chansons originales, aucune voix ou nom d'artiste réel dans les prompts, droits et usage.
Ne cite aucune source que tu n'es pas sûr d'exister. Réponds uniquement avec le texte du guide."""
    t = appel(msg)
    f.write_text(t)
    return t


# ───────────────────────── PDF ─────────────────────────
def livre(cfg, d, L):
    import arabic_reshaper
    from bidi.algorithm import get_display
    from reportlab.lib.colors import HexColor
    from reportlab.lib.enums import TA_CENTER, TA_RIGHT
    from reportlab.lib.styles import ParagraphStyle
    from reportlab.lib.units import mm, inch
    from reportlab.pdfbase import pdfmetrics
    from reportlab.pdfbase.ttfonts import TTFont
    from reportlab.platypus import (BaseDocTemplate, Frame, PageBreak, PageTemplate, Paragraph, Spacer,
                                    KeepTogether)
    from xml.sax.saxutils import escape

    D = '/usr/share/fonts/truetype/dejavu/'
    for n, f in [('DV', 'DejaVuSerif.ttf'), ('DVB', 'DejaVuSerif-Bold.ttf'), ('DVI', 'DejaVuSerif.ttf'),
                 ('DS', 'DejaVuSans.ttf'), ('DSB', 'DejaVuSans-Bold.ttf'), ('DM', 'DejaVuSansMono.ttf')]:
        pdfmetrics.registerFont(TTFont(n, D + f))
    encre, doux, accent = HexColor('#1c1c1c'), HexColor('#5f5f5f'), HexColor(cfg.get('couleur', '#7a1f1f'))
    S = {
        'titre': ParagraphStyle('t', fontName='DVB', fontSize=26, leading=31, alignment=TA_CENTER, textColor=accent),
        'st': ParagraphStyle('st', fontName='DVI', fontSize=12, leading=16, alignment=TA_CENTER, textColor=doux),
        'aut': ParagraphStyle('a', fontName='DV', fontSize=13, leading=17, alignment=TA_CENTER, spaceBefore=30),
        'h1': ParagraphStyle('h1', fontName='DVB', fontSize=17, leading=21, spaceBefore=10, spaceAfter=8, textColor=accent),
        'h2': ParagraphStyle('h2', fontName='DVB', fontSize=12.5, leading=16, spaceBefore=8, spaceAfter=4),
        'p': ParagraphStyle('p', fontName='DV', fontSize=9.8, leading=13.2, spaceAfter=5),
        'ch': ParagraphStyle('ch', fontName='DVB', fontSize=13, leading=16, spaceBefore=4, textColor=accent),
        'meta': ParagraphStyle('m', fontName='DS', fontSize=8.2, leading=10.5, textColor=doux),
        'suno': ParagraphStyle('s', fontName='DM', fontSize=7.8, leading=10, backColor=HexColor('#f3efe8'),
                               borderPadding=4, spaceBefore=3, spaceAfter=6),
        'bal': ParagraphStyle('b', fontName='DSB', fontSize=8.5, leading=11, spaceBefore=5, textColor=accent),
        'ar': ParagraphStyle('ar', fontName='DS', fontSize=11, leading=14, alignment=TA_RIGHT),
        'la': ParagraphStyle('la', fontName='DVB', fontSize=9.6, leading=12),
        'api': ParagraphStyle('api', fontName='DS', fontSize=8.6, leading=11, textColor=HexColor('#2f4f6f')),
        'fr': ParagraphStyle('fr', fontName='DVI', fontSize=8.6, leading=11, textColor=doux, spaceAfter=3),
    }

    def ar(t):
        return escape(get_display(arabic_reshaper.reshape(t)))

    def mixte(t, police='DSB'):
        """Texte qui mêle écriture arabe et latine (titres) : l'arabe passe en DejaVu Sans, mis en forme."""
        if not ARABE.search(t):
            return escape(t)
        v = escape(get_display(arabic_reshaper.reshape(t)))
        return re.sub(r'([\u0600-\u06FF\uFB50-\uFDFF\uFE70-\uFEFF][\u0600-\u06FF\uFB50-\uFDFF\uFE70-\uFEFF\s]*)',
                      lambda m: f'<font name="{police}">{m.group(1)}</font>', v)

    def md(t):
        t = escape(t)
        t = re.sub(r'\*\*(.+?)\*\*', r'<b>\1</b>', t)
        return re.sub(r'(?<![*\w])\*(?!\s)(.+?)(?<!\s)\*', r'<i>\1</i>', t)

    W, H = 6 * inch, 9 * inch

    def pied(c, doc):
        c.saveState()
        c.setFont('DS', 7.5)
        c.setFillColor(doux)
        c.drawCentredString(W / 2, 10 * mm, f"{doc.page}  ·  © 2026 Oussama Ghorbel  ·  {cfg.get('edition', '')}")
        c.restoreState()

    doc = BaseDocTemplate(str(d / 'livre.pdf'), pagesize=(W, H), title=cfg['titre'], author='Oussama Ghorbel')
    doc.addPageTemplates([PageTemplate(frames=[Frame(15 * mm, 16 * mm, W - 30 * mm, H - 32 * mm, id='f')], onPage=pied)])
    F = [Spacer(1, 50 * mm), Paragraph(escape(cfg['titre']), S['titre']), Spacer(1, 6),
         Paragraph(escape(cfg.get('sous_titre', '')), S['st']), Paragraph('Oussama Ghorbel', S['aut']),
         Spacer(1, 30 * mm), Paragraph(escape(cfg.get('edition', '')), S['st']), PageBreak()]
    for bloc in guide(cfg, d).split('\n\n'):
        b = bloc.strip()
        if not b:
            continue
        if b.startswith('# '):
            F.append(Paragraph(md(b[2:]), S['h1']))
        elif b.startswith('## ') or b.startswith('### '):
            F.append(Paragraph(md(b.lstrip('#').strip()), S['h2']))
        else:
            for l in b.split('\n'):
                F.append(Paragraph(md(l.lstrip('-* ').strip()) if l.lstrip().startswith(('- ', '* ')) else md(l),
                                   S['p']))
    for k, c in enumerate(L, 1):
        if (k - 1) % 50 == 0:
            F += [PageBreak(), Paragraph(f'Chansons {k} à {min(k + 49, len(L))}', S['h1'])]
        tt = f'{k}. {mixte(c["titre"])}' + ('' if c["titre_fr"].strip() == c["titre"].strip() else f' — <i>{escape(c["titre_fr"])}</i>')
        tete = [Paragraph(tt, S['ch']),
                Paragraph(f'{escape(c.get("theme", ""))} · {c.get("bpm", "")} BPM · {escape(str(c.get("tonalite", "")))}', S['meta']),
                Paragraph('<b>Style (Suno)</b> : ' + escape(c['style_suno']), S['suno'])]
        F.append(KeepTogether(tete))
        for l in c['lignes']:
            la = l.get('latin', '').strip()
            if BALISE.match(la):
                F.append(Paragraph(escape(la), S['bal']))
                continue
            vers = []
            if l.get('arabe', '').strip():
                vers.append(Paragraph(ar(l['arabe'].strip()), S['ar']))
            vers += [Paragraph(escape(la), S['la']), Paragraph(escape(l.get('api', '')), S['api'])]
            if l.get('fr', '').strip() and l.get('fr', '').strip() != la:
                vers.append(Paragraph(escape(l['fr']), S['fr']))
            F.append(KeepTogether(vers))
        F.append(Spacer(1, 8))
    doc.build(F)
    return d / 'livre.pdf'


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument('config')
    ap.add_argument('dossier')
    ap.add_argument('--etape', default='tout')
    ap.add_argument('--n', type=int)
    a = ap.parse_args()
    cfg = json.load(open(a.config))
    d = Path(a.dossier)
    d.mkdir(parents=True, exist_ok=True)
    n = a.n or cfg['nb']
    T = themes(cfg, d, n) if a.etape in ('themes', 'chansons', 'tout') else json.load(open(d / 'themes.json'))[:n]
    if a.etape in ('chansons', 'tout'):
        chansons(cfg, d, T)
    if a.etape in ('livre', 'tout'):
        L = []
        for f in sorted((d / 'chansons').glob('*.json')):
            L += json.load(open(f))
        print('PDF :', livre(cfg, d, L[:n]), len(L[:n]), 'chansons', flush=True)


if __name__ == '__main__':
    main()
