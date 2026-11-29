#!/usr/bin/env python3
"""complete_fiches.py – Ajoute un prompt prêt à copier et un prompt négatif aux fiches qui n'en ont pas.

Usage : python3 complete_fiches.py DOSSIER_CHAPITRES CODE [--essai]
  CODE : lettre des fiches (C, P, V, S, H, E, D).

Une fiche commence par un paragraphe « **C-012 — Titre.** … » ; elle s'étend jusqu'à la fiche suivante
ou au prochain titre Markdown. Si elle ne contient pas déjà « Prompt : », Dialagram rédige, à partir de la
seule description de la fiche, trois lignes ajoutées à sa fin :
  *Âge apparent :* … (adulte, plage d'âge reprise de la fiche ou du chapitre)
  *Prompt :* `…` (anglais, commence par « adult »)
  *Prompt négatif :* `…` (exclut child, teenager, minor, childlike face or body, brand, logo, text, watermark)
Contrôles : 3 lignes exactement, « adult » dans le prompt, « child » et « minor » dans le négatif, aucun
nom propre de marque connu. Sinon la fiche reste telle quelle et est signalée.
"""
import json
import re
import sys
import time
import urllib.request
from concurrent.futures import ThreadPoolExecutor
from pathlib import Path

API = 'https://dialagram.me/router/v1/chat/completions'
MARQUES = re.compile(r'\b(Nike|Adidas|Apple|Gucci|Prada|Chanel|Disney|Pixar|Marvel|Ghibli|Zara|Uniqlo|Rolex|Midjourney)\b', re.I)
CONSIGNE = """Voici une fiche de personnage d'un livre de référence pour la génération d'images et de vidéos par IA. Le personnage est fictif et ADULTE.
À partir de la SEULE description de la fiche (n'ajoute aucun trait qu'elle ne contient pas), écris exactement trois lignes, sans rien d'autre :
*Âge apparent :* <plage d'âge adulte reprise de la fiche ; si elle n'en donne pas, « adulte, 25–40 ans »>
*Prompt :* `<prompt en anglais, 40 à 90 mots, qui commence par « adult » et reprend les mesures, repères, volumes, posture et lumière de la fiche>`
*Prompt négatif :* `<liste en anglais qui contient : child, teenager, minor, childlike face or body, plus les défauts que la fiche écarte, plus brand, logo, text, watermark>`
Aucun nom de marque, d'artiste, de studio ou d'œuvre existante.

FICHE :
"""


def appel(msg, modele):
    req = urllib.request.Request(API, data=json.dumps({'model': modele, 'stream': True, 'messages': [
        {'role': 'user', 'content': msg}]}).encode(), headers={'Content-Type': 'application/json'})
    out = []
    for l in urllib.request.urlopen(req, timeout=600):
        l = l.decode().strip()
        if l.startswith('data: {'):
            for c in json.loads(l[6:]).get('choices', []):
                out.append(c['delta'].get('content') or '')
    return ''.join(out).strip()


def valide(r):
    L = [l for l in r.split('\n') if l.strip()]
    if len(L) != 3 or not L[0].startswith('*Âge apparent :*') or not L[1].startswith('*Prompt :*') \
            or not L[2].startswith('*Prompt négatif :*'):
        return None
    if 'adult' not in L[1].lower() or 'child' not in L[2].lower() or 'minor' not in L[2].lower() or MARQUES.search(r):
        return None
    if re.search(r'[぀-ヿ一-鿿가-힯]', r):
        return None
    return '  \n'.join(L)


def complete(fiche):
    for essai in range(4):
        modele = 'qwen-3.8-max-thinking' if essai < 2 else 'qwen-3.7-max-thinking'
        try:
            r = valide(appel(CONSIGNE + fiche, modele))
            if r:
                return r
        except Exception as e:
            print('  essai', essai + 1, 'échec :', e, flush=True)
        time.sleep(5 * (essai + 1))
    return None


def main():
    dossier, code = Path(sys.argv[1]), sys.argv[2]
    essai = '--essai' in sys.argv
    debut = re.compile(r'^(\*\*|#{2,4} (Fiche )?)' + code + r'-\d{3}\b')   # « **C-012 — » ou « #### M-021 — »
    taches = []  # (fichier, index du dernier paragraphe de la fiche, texte de la fiche)
    for f in sorted(dossier.glob('*.md')):
        pars = f.read_text(encoding='utf-8').split('\n\n')
        i = 0
        while i < len(pars):
            if debut.match(pars[i].lstrip()):
                j = i
                while j + 1 < len(pars) and not debut.match(pars[j + 1].lstrip()) and not pars[j + 1].lstrip().startswith('#'):
                    j += 1
                bloc = '\n\n'.join(pars[i:j + 1])
                if not re.search(r'(?i)\bprompt\s*:', bloc):
                    taches.append((f, j, bloc))
                i = j + 1
            else:
                i += 1
    print(f'{len(taches)} fiches sans prompt dans {dossier}', flush=True)
    with ThreadPoolExecutor(4) as ex:
        res = list(ex.map(lambda t: complete(t[2]), taches))
    ok = ko = 0
    par_fichier = {}
    for (f, j, bloc), r in zip(taches, res):
        if r is None:
            ko += 1
            print(f'  NON COMPLÉTÉE [{f.name}] {bloc[:80]!r}')
            continue
        ok += 1
        par_fichier.setdefault(f, {})[j] = r
        if essai:
            print(f'  [{f.name}] {bloc[:60]!r}\n{r}\n')
    if not essai:
        for f, ajouts in par_fichier.items():
            pars = f.read_text(encoding='utf-8').split('\n\n')
            for j in sorted(ajouts, reverse=True):
                pars.insert(j + 1, ajouts[j])
            f.write_text('\n\n'.join(pars), encoding='utf-8')
    print(f'FICHES complétées {ok}, non complétées {ko}')


if __name__ == '__main__':
    main()
