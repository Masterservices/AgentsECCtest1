#!/usr/bin/env python3
"""Recueil « rap commercial en derja tunisienne » : une chanson par page, paroles en écriture arabe.
Usage : python3 livre.py DOSSIER_JSON SORTIE.pdf
Chaque fichier lot_XX.json du dossier est une liste de chansons :
{"titre": "...", "sujet": "résumé en français", "style": "style pour Suno (anglais)", "bpm": 92,
 "paroles": "[Intro]\\nligne\\n...\\n[Refrain]\\n..."}
"""
import glob, json, sys
import arabic_reshaper
from bidi.algorithm import get_display
from reportlab.lib.colors import HexColor
from reportlab.lib.enums import TA_CENTER, TA_RIGHT, TA_LEFT
from reportlab.lib.styles import ParagraphStyle
from reportlab.lib.units import mm
from reportlab.pdfbase import pdfmetrics
from reportlab.pdfbase.ttfonts import TTFont
from reportlab.platypus import SimpleDocTemplate, Paragraph, Spacer, PageBreak, KeepInFrame
from xml.sax.saxutils import escape

F = '/usr/share/fonts/truetype/dejavu/'
for n, f in [('DS', 'DejaVuSans.ttf'), ('DSB', 'DejaVuSans-Bold.ttf'), ('DV', 'DejaVuSerif.ttf'), ('DVB', 'DejaVuSerif-Bold.ttf')]:
    pdfmetrics.registerFont(TTFont(n, F + f))
ROUGE = HexColor('#8c1f2f'); GRIS = HexColor('#5a5a5a')
ar = lambda s: get_display(arabic_reshaper.reshape(s))
S = {
    'num': ParagraphStyle('num', fontName='DS', fontSize=8, textColor=GRIS, alignment=TA_CENTER),
    'titre': ParagraphStyle('t', fontName='DSB', fontSize=17, leading=22, alignment=TA_CENTER, textColor=ROUGE),
    'sujet': ParagraphStyle('s', fontName='DV', fontSize=8.5, leading=11, alignment=TA_CENTER, textColor=GRIS),
    'style': ParagraphStyle('st', fontName='DS', fontSize=7.5, leading=9.5, alignment=TA_LEFT, textColor=GRIS),
    'balise': ParagraphStyle('b', fontName='DSB', fontSize=8.5, leading=12, alignment=TA_LEFT, textColor=ROUGE, spaceBefore=4),
    'vers': ParagraphStyle('v', fontName='DS', fontSize=11, leading=15.5, alignment=TA_RIGHT),
    'h1': ParagraphStyle('h1', fontName='DVB', fontSize=20, leading=26, alignment=TA_CENTER, spaceAfter=10),
    'p': ParagraphStyle('p', fontName='DV', fontSize=10, leading=14.5, alignment=TA_LEFT, spaceAfter=6),
}


def page_chanson(i, c, W, H):
    fl = [Paragraph(f'Chanson {i}', S['num']), Paragraph(escape(ar(c['titre'])), S['titre']),
          Paragraph(escape(c['sujet']), S['sujet']), Spacer(1, 3),
          Paragraph(f"<b>Style (Suno) :</b> {escape(c['style'])} — {c.get('bpm', '')} BPM", S['style']), Spacer(1, 4)]
    for l in c['paroles'].split('\n'):
        l = l.strip()
        if not l:
            continue
        if l.startswith('['):
            fl.append(Paragraph(escape(l), S['balise']))
        else:
            fl.append(Paragraph(escape(ar(l)), S['vers']))
    return KeepInFrame(W, H, fl, mode='shrink')


def main(dossier, sortie):
    L = []
    for f in sorted(glob.glob(dossier + '/lot_*.json')):
        L += json.load(open(f))
    W, H = 148 * mm, 210 * mm
    doc = SimpleDocTemplate(sortie, pagesize=(W, H), leftMargin=12 * mm, rightMargin=12 * mm, topMargin=11 * mm,
                            bottomMargin=11 * mm, title='Rap de Tunis', author='Oussama Ghorbel')
    fw, fh = W - 24 * mm, H - 22 * mm
    fl = [Spacer(1, 50 * mm), Paragraph('Rap de Tunis', S['h1']),
          Paragraph(f'{len(L)} chansons de rap commercial en derja tunisienne', S['sujet']), Spacer(1, 8 * mm),
          Paragraph('Oussama Ghorbel', S['sujet']), PageBreak(),
          Paragraph('Mode d’emploi', S['h1']),
          Paragraph('Une chanson par page. Le titre et les paroles sont en derja tunisienne, en écriture arabe. '
                    'Sous le titre, une phrase en français résume le sujet. La ligne « Style (Suno) » se colle dans le champ '
                    '<i>Style of Music</i> de Suno en mode Custom ; les paroles, avec leurs balises entre crochets, se collent '
                    'dans le champ <i>Lyrics</i>.', S['p']),
          Paragraph('Toutes les chansons sont originales. Les personnages sont fictifs et adultes. Aucune marque, aucun '
                    'artiste ni aucune œuvre existante n’est cité.', S['p']),
          Paragraph('© 2026 Oussama Ghorbel. Tous droits réservés.', S['sujet']), PageBreak()]
    for i, c in enumerate(L, 1):
        fl += [page_chanson(i, c, fw, fh), PageBreak()]
    doc.build(fl)
    print(sortie, len(L), 'chansons')


if __name__ == '__main__':
    main(*sys.argv[1:3])
