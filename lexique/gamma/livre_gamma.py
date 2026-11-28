#!/usr/bin/env python3
"""Met en page un tome de la collection Passerelle à partir des fiches corrigées de l'édition gamma.

Usage : livre_gamma.py ru|fr TOME [--echantillon 1,28,42] [--sortie dossier]
  ru : « Passerelle · Le russe en 10 000 mots » (mots russes, explications en français)
  fr : « Мост · Французский в 10 000 словах » (mots français, explications en russe)
Lit gamma/sortie/<langue>-t<TOME>.jsonl. --echantillon ne met en page que les rangs donnés (contrôle de la forme).
"""
import json
import sys
from pathlib import Path

from reportlab.lib import colors
from reportlab.lib.enums import TA_CENTER
from reportlab.lib.pagesizes import A4
from reportlab.lib.styles import ParagraphStyle
from reportlab.lib.units import cm
from reportlab.pdfbase import pdfmetrics
from reportlab.pdfbase.ttfonts import TTFont
from reportlab.platypus import KeepTogether, PageBreak, Paragraph, Spacer, Table, TableStyle
from reportlab.platypus.doctemplate import BaseDocTemplate, Frame, PageTemplate

ICI = Path(__file__).resolve().parent
F = "/usr/share/fonts/truetype/dejavu/"
pdfmetrics.registerFont(TTFont("DV", F + "DejaVuSans.ttf"))
pdfmetrics.registerFont(TTFont("DVB", F + "DejaVuSans-Bold.ttf"))
pdfmetrics.registerFont(TTFont("DVI", "/usr/share/fonts/truetype/freefont/FreeSansOblique.ttf"))
pdfmetrics.registerFontFamily("DV", normal="DV", bold="DVB", italic="DVI", boldItalic="DVB")
ENCRE, GRIS, LIGNE = colors.HexColor("#1d2430"), colors.HexColor("#5b6472"), colors.HexColor("#d5dbe5")

# Libellés dans la langue du lecteur. Clé = langue des mots du livre.
ED = {
    "ru": dict(
        accent="#8c1f2f", fond="#f6e9eb", fond2="#eef2f6", collection="Passerelle", titre="Le russe en 10 000 mots",
        tome="Tome", mots="les mots {d} à {f}, du plus fréquent au moins fréquent",
        sous="Dictionnaire d'apprentissage russe-français pour francophones",
        edition="Édition révisée (gamma), 2026", fichier="Passerelle-Le-russe-en-10000-mots-Tome-{t}-Oussama-Ghorbel.pdf",
        rang="Mot n° {r} · niveau {n}", registre="registre {r}", sens="Sens et traductions", col=("Sens", "Traduction", "Exemples"),
        tournures="Tournures du quotidien", formes="Formes", expressions="Expressions", pieges="Pièges pour un francophone",
        homographes="À ne pas confondre", carte="Carte mémoire", recto="recto", verso="verso", index="Index alphabétique",
        mode="Comment utiliser ce livre",
        mode_txt=("Chaque mot ouvre une nouvelle page. Les mots sont classés par fréquence réelle d'emploi : en maîtrisant les "
                  "1 000 premiers, vous comprenez la grande majorité des mots d'une conversation courante. Pour chaque mot : l'accent "
                  "tonique (accent aigu sur la voyelle accentuée), la translittération et la prononciation en Alphabet Phonétique "
                  "International, les sens avec leur traduction et deux exemples, les tournures de tous les jours, les formes "
                  "grammaticales, les expressions, les pièges propres aux francophones et les mots à ne pas confondre. L'encadré "
                  "« Carte mémoire » donne le recto et le verso de la carte à réviser."),
        gamma=("Édition révisée : chaque fiche a été relue et corrigée par un modèle de langue (Dialagram), puis contrôlée "
               "automatiquement (accents, longueur des exemples, cohérence des champs). Les fiches que le contrôle n'a pas pu "
               "valider gardent leur meilleure version."),
        droits=("© 2026 Oussama Ghorbel. Tous droits réservés. Ouvrage conçu et dirigé par Oussama Ghorbel, rédigé avec "
                "l'assistance d'outils d'intelligence artificielle."),
        trad_tournure=("ru", "fr")),
    "fr": dict(
        accent="#1f3a5f", fond="#eef2f6", fond2="#f6e9eb", collection="Мост", titre="Французский в 10 000 словах",
        tome="Том", mots="слова с {d} по {f}, от самых частотных",
        sous="Учебный французско-русский словарь для русскоговорящих · Passerelle · Le français en 10 000 mots",
        edition="Исправленное издание (гамма), 2026", fichier="Most-Frantsuzskiy-v-10000-slovakh-Tom-{t}-Oussama-Ghorbel.pdf",
        rang="Слово № {r} · уровень {n}", registre="регистр: {r}", sens="Значения и перевод", col=("Значение", "Перевод", "Примеры"),
        tournures="Обиходные обороты", formes="Формы", expressions="Выражения", pieges="Ловушки для русскоговорящих",
        homographes="Не путать", carte="Карточка", recto="лицевая сторона", verso="оборот", index="Алфавитный указатель",
        mode="Как пользоваться книгой",
        mode_txt=("Каждое слово начинается с новой страницы. Слова расположены по реальной частоте употребления: освоив первую "
                  "тысячу, вы понимаете большинство слов обычного разговора. Для каждого слова: произношение в Международном "
                  "фонетическом алфавите, значения с переводом и двумя примерами, обиходные обороты, грамматические формы, "
                  "выражения, ловушки для русскоговорящих и слова, которые легко спутать. В рамке «Карточка» — лицевая сторона "
                  "и оборот карточки для повторения."),
        gamma=("Исправленное издание: каждая статья перечитана и исправлена языковой моделью (Dialagram), затем проверена "
               "автоматически (ударения, длина примеров, согласованность полей). Статьи, не прошедшие проверку, сохраняют "
               "свою лучшую версию."),
        droits=("© 2026 Oussama Ghorbel. Все права защищены. Книга задумана и подготовлена Oussama Ghorbel с помощью "
                "инструментов искусственного интеллекта."),
        trad_tournure=("fr", "ru")),
}


def styles(f):
    A = colors.HexColor(f["accent"])
    return {
        "coll": ParagraphStyle("co", fontName="DVB", fontSize=40, leading=48, alignment=TA_CENTER, textColor=A),
        "titre": ParagraphStyle("t", fontName="DVB", fontSize=22, leading=28, alignment=TA_CENTER, textColor=ENCRE),
        "sous": ParagraphStyle("s", fontName="DV", fontSize=12, leading=17, alignment=TA_CENTER, textColor=GRIS),
        "rang": ParagraphStyle("r", fontName="DV", fontSize=8.5, leading=11, textColor=GRIS),
        "mot": ParagraphStyle("m", fontName="DVB", fontSize=30, leading=36, textColor=A, spaceBefore=2),
        "pron": ParagraphStyle("p", fontName="DV", fontSize=11, leading=15, textColor=ENCRE),
        "nat": ParagraphStyle("n", fontName="DVI", fontSize=10, leading=14, textColor=GRIS, spaceAfter=4),
        "h": ParagraphStyle("h", fontName="DVB", fontSize=10.5, leading=14, textColor=A, spaceBefore=8, spaceAfter=3),
        "corps": ParagraphStyle("c", fontName="DV", fontSize=9.2, leading=12.6, textColor=ENCRE),
        "cell": ParagraphStyle("ce", fontName="DV", fontSize=8.6, leading=11.2, textColor=ENCRE),
        "carte": ParagraphStyle("ca", fontName="DV", fontSize=9, leading=12.5, textColor=ENCRE,
                                backColor=colors.HexColor(f["fond"]), borderPadding=7, spaceBefore=12),
    }


def x(t):
    return str(t if t is not None else "").replace("&", "&amp;").replace("<", "&lt;").replace(">", "&gt;")


def tab(lignes, largeurs, S, fond2, entete=True):
    t = Table([[c if isinstance(c, Paragraph) else Paragraph(x(c), S["cell"]) for c in l] for l in lignes], colWidths=largeurs)
    s = [("VALIGN", (0, 0), (-1, -1), "TOP"), ("LINEBELOW", (0, 0), (-1, -1), 0.25, LIGNE),
         ("TOPPADDING", (0, 0), (-1, -1), 2.5), ("BOTTOMPADDING", (0, 0), (-1, -1), 2.5)]
    if entete:
        s.append(("BACKGROUND", (0, 0), (-1, 0), colors.HexColor(fond2)))
    t.setStyle(TableStyle(s))
    return t


class Livre(BaseDocTemplate):
    def __init__(self, f, titre):
        super().__init__(f, pagesize=A4, leftMargin=1.9 * cm, rightMargin=1.9 * cm, topMargin=1.6 * cm, bottomMargin=1.6 * cm,
                         title=titre, author="Oussama Ghorbel")
        self.titre, self.mot = titre, ""
        self.addPageTemplates([PageTemplate("p", [Frame(self.leftMargin, self.bottomMargin, self.width, self.height)],
                                            onPageEnd=self.pied)])

    def pied(self, c, d):
        c.saveState()
        c.setFont("DV", 7.3)
        c.setFillColor(GRIS)
        c.drawString(1.9 * cm, 0.95 * cm, f"{self.titre} — © 2026")
        c.drawRightString(A4[0] - 1.9 * cm, 0.95 * cm, f"{self.mot}   {d.page}")
        c.restoreState()

    def afterFlowable(self, fl):
        if isinstance(fl, Paragraph) and fl.style.name == "m":
            self.mot = fl.getPlainText()


def entree(f, e, S, W):
    tete = f["rang"].format(r=e["rang"], n=x(e.get("niveau", "")))
    if e.get("registre") and e["registre"] not in ("neutre", "нейтральный"):
        tete += " · " + f["registre"].format(r=x(e["registre"]))
    fl = [Paragraph(tete, S["rang"]), Paragraph(x(e.get("mot_accent") or e.get("mot")), S["mot"]),
          Paragraph(x(e.get("api", "")), S["pron"]), Paragraph(x(e.get("nature", "")), S["nat"])]
    lignes = [list(f["col"])]
    for i, s in enumerate(e.get("sens") or [], 1):
        trad = f"<b>{x(s.get('traduction'))}</b>"
        if s.get("aussi"):
            trad += "<br/><font color='#5b6472'>" + x(", ".join(s["aussi"])) + "</font>"
        ex = "<br/>".join(f"{x(p[0])}<br/><font color='#5b6472'><i>{x(p[1])}</i></font>"
                          for p in s.get("exemples") or [] if isinstance(p, (list, tuple)) and len(p) == 2)
        lignes.append([Paragraph(f"<b>{i}.</b> {x(s.get('sens'))}", S["cell"]), Paragraph(trad, S["cell"]), Paragraph(ex, S["cell"])])
    fl += [Paragraph(f["sens"], S["h"]), tab(lignes, [W * 0.30, W * 0.20, W * 0.50], S, f["fond2"])]
    a, b = f["trad_tournure"]
    tr = [t for t in e.get("tournures") or [] if isinstance(t, dict) and t.get(a)]
    if tr:
        fl += [Paragraph(f["tournures"], S["h"]),
               tab([[t.get(a, ""), Paragraph(f"<i>{x(t.get(b, ''))}</i>", S["cell"])] for t in tr], [W * 0.45, W * 0.55], S,
                   f["fond2"], entete=False)]
    fo = list(dict.fromkeys(str(v) for v in e.get("formes") or [] if v))
    if len(fo) > 1:
        fl += [Paragraph(f["formes"], S["h"]), Paragraph(x(" · ".join(fo)), S["corps"])]
    ex = [p for p in e.get("expressions") or [] if isinstance(p, dict) and p.get("expr")]
    if ex:
        fl.append(Paragraph(f["expressions"], S["h"]))
        fl += [Paragraph(f"• <b>{x(p['expr'])}</b> — <i>{x(p.get('trad', ''))}</i>", S["corps"]) for p in ex]
    if e.get("pieges"):
        fl.append(Paragraph(f["pieges"], S["h"]))
        fl += [Paragraph("• " + x(p), S["corps"]) for p in e["pieges"] if p]
    ho = [h for h in e.get("homographes") or [] if isinstance(h, dict) and h.get("mot")]
    if ho:
        fl += [Paragraph(f["homographes"], S["h"]),
               Paragraph(" · ".join(f"<b>{x(h['mot'])}</b> (<i>{x(h.get('trad', ''))}</i>)" for h in ho), S["corps"])]
    c = e.get("carte") or {}
    fl.append(KeepTogether([Paragraph(f"<b>{f['carte']}</b> — {f['recto']} : <b>{x(c.get('recto', e.get('mot')))}</b>"
                                      f"   ·   {f['verso']} : <b>{x(c.get('verso', ''))}</b>", S["carte"])]))
    return fl + [PageBreak()]


def main():
    lang, tome = sys.argv[1], int(sys.argv[2])
    f = ED[lang]
    ech = [int(r) for r in sys.argv[sys.argv.index("--echantillon") + 1].split(",")] if "--echantillon" in sys.argv else None
    sortie = Path(sys.argv[sys.argv.index("--sortie") + 1]) if "--sortie" in sys.argv else ICI / "pdf"
    sortie.mkdir(parents=True, exist_ok=True)
    E = [json.loads(l) for l in open(ICI / "sortie" / f"{lang}-t{tome}.jsonl", encoding="utf-8") if l.strip()]
    E.sort(key=lambda e: e["rang"])
    d, fin = (tome - 1) * 1000 + 1, tome * 1000
    if ech:
        E = [e for e in E if e["rang"] in ech]
    titre = f"{f['collection']} · {f['titre']} — {f['tome']} {tome} — O. Ghorbel"
    nom = f["fichier"].format(t=tome)
    if ech:
        nom = nom.replace(".pdf", "-echantillon.pdf")
    doc = Livre(str(sortie / nom), titre)
    S, W = styles(f), doc.width
    fl = [Spacer(1, 4 * cm), Paragraph(f["collection"], S["coll"]), Spacer(1, 14),
          Paragraph(f"{f['titre']} — O. Ghorbel", S["titre"]), Spacer(1, 12),
          Paragraph(f"{f['tome']} {tome} — " + f["mots"].format(d=d, f=fin), S["sous"]), Spacer(1, 8),
          Paragraph(x(f["sous"]), S["sous"]), Spacer(1, 6), Paragraph(f["edition"], S["sous"]),
          Spacer(1, 5 * cm), Paragraph("Oussama Ghorbel", S["sous"]), PageBreak(),
          Paragraph(f["mode"], S["h"]), Paragraph(f["mode_txt"], S["corps"]), Spacer(1, 6),
          Paragraph(f["gamma"], S["corps"]), Spacer(1, 6), Paragraph(f["droits"], S["corps"]), PageBreak()]
    for e in E:
        fl += entree(f, e, S, W)
    fl.append(Paragraph(f["index"], S["h"]))
    fl.append(Paragraph(" · ".join(f"{x(e.get('mot'))} {e['rang']}" for e in sorted(E, key=lambda e: str(e.get("mot", "")).lower())),
                        S["corps"]))
    doc.build(fl)
    print(f"{len(E)} mots | {sortie / nom}")


if __name__ == "__main__":
    main()
