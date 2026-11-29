#!/usr/bin/env python3
"""fuites_cjk.py – Remplace les mots chinois, japonais ou coréens glissés par le modèle dans un texte français.

Usage : python3 fuites_cjk.py DOSSIER_CHAPITRES [--essai]

Chaque paragraphe qui contient un caractère CJK est envoyé à Dialagram, qui rend le même paragraphe
avec ces fragments remplacés par le mot français voulu. La correction n'est acceptée que si :
- elle ne contient plus aucun caractère CJK ;
- elle reste presque identique au paragraphe d'origine (ratio difflib >= 0,85, mots ±10 %).
Sinon le paragraphe est laissé tel quel et signalé. Les fichiers sont réécrits en place.
--essai : affiche les corrections sans écrire.
"""
import difflib
import json
import os
import re
import sys
import time
import urllib.request
from concurrent.futures import ThreadPoolExecutor
from pathlib import Path

API = 'https://dialagram.me/router/v1/chat/completions'
MODELES = [os.environ.get('FUITES_MODEL', 'qwen-3.8-max-thinking'), 'qwen-3.7-max-thinking']
CJK = re.compile(r'[Ѐ-ӿ぀-ヿ㐀-䶿一-鿿가-힯豈-﫿＀-｠]')
CONSIGNE = (
    "Voici un paragraphe d'un livre en français. Des mots chinois, japonais, coréens ou russes (ou des lettres cyrilliques au milieu d'un mot français) y ont été glissés par erreur, "
    "parfois au milieu d'un mot français. Remplace chacun de ces fragments par le mot ou l'expression française que le "
    "contexte demande (par exemple « une信息 fiable » → « une information fiable », « trois histoires不同 » → "
    "« trois histoires différentes »). Si le fragment forme une phrase parasite qui n'a pas de sens, supprime-la. "
    "Supprime aussi les remarques d'auto-correction qui l'accompagnent (« dirais-je en français », « pardon, je reprends », « non, oublions ce mot »). "
    "Ne change RIEN d'autre : même ponctuation, même mise en forme Markdown, mêmes mots partout ailleurs. "
    "Réponds UNIQUEMENT avec le paragraphe corrigé, sans guillemets ni commentaire.\n\nPARAGRAPHE :\n"
)


def appel(texte, modele):
    req = urllib.request.Request(API, data=json.dumps({'model': modele, 'stream': True, 'messages': [
        {'role': 'user', 'content': CONSIGNE + texte}]}).encode(), headers={'Content-Type': 'application/json'})
    out = []
    for l in urllib.request.urlopen(req, timeout=600):
        l = l.decode().strip()
        if l.startswith('data: {'):
            for c in json.loads(l[6:]).get('choices', []):
                out.append(c['delta'].get('content') or '')
    return ''.join(out).strip()


def valide(avant, apres):
    if not apres or CJK.search(apres):
        return False
    na, nb = len(avant.split()), len(apres.split())
    if abs(na - nb) > max(3, na * 0.10):
        return False
    return difflib.SequenceMatcher(None, avant, apres).ratio() >= 0.85


def corrige(par):
    for essai in range(4):
        modele = MODELES[min(essai // 2, len(MODELES) - 1)]
        try:
            r = appel(par, modele)
            if r.startswith('```'):
                r = r.split('\n', 1)[1].rsplit('```', 1)[0].strip()
            if valide(par, r):
                return r
        except Exception as e:  # réseau, quota : on réessaie puis on signale
            print('  essai', essai + 1, 'échec :', e, flush=True)
        time.sleep(5 * (essai + 1))
    return None


def main():
    dossier = Path(sys.argv[1])
    essai = '--essai' in sys.argv
    taches = []
    for f in sorted(dossier.glob('*.md')):
        pars = f.read_text(encoding='utf-8').split('\n\n')
        taches += [(f, i, p) for i, p in enumerate(pars) if CJK.search(p)]
    print(f'{len(taches)} paragraphes à corriger dans {dossier}', flush=True)
    with ThreadPoolExecutor(4) as ex:
        res = list(ex.map(lambda t: corrige(t[2]), taches))
    par_fichier = {}
    for (f, i, p), r in zip(taches, res):
        par_fichier.setdefault(f, {})[i] = r
    ok = ko = 0
    for f, corr in par_fichier.items():
        pars = f.read_text(encoding='utf-8').split('\n\n')
        for i, r in corr.items():
            if r is None:
                ko += 1
                print(f'  NON CORRIGÉ [{f.name}] {pars[i][:120]!r}')
                continue
            ok += 1
            if essai:
                print(f'  [{f.name}] {pars[i][:200]!r}\n   → {r[:200]!r}')
            pars[i] = r
        if not essai:
            f.write_text('\n\n'.join(pars), encoding='utf-8')
    reste = sum(len(CJK.findall(f.read_text(encoding='utf-8'))) for f in dossier.glob('*.md'))
    print(f'FUITES_CJK corrigés {ok}, non corrigés {ko}, caractères CJK restants {reste}')


if __name__ == '__main__':
    main()
