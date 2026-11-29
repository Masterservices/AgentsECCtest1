#!/usr/bin/env python3
"""instructions_agent.py – Ajoute à chaque chapitre la section « Instruction pour l'agent IA » s'il ne l'a pas.

Usage : python3 instructions_agent.py DOSSIER_CHAPITRES

Pour les livres de l'édition Lemoon app (exécutés par un agent IA). Dialagram rédige la section à partir du
seul contenu du chapitre. Elle n'est acceptée que si elle contient les 7 rubriques obligatoires :
Objectif, Entrées, Tâches (liste numérotée), Fichiers à produire, Critères d'acceptation, Tests, Décision humaine.
"""
import re
import sys
from concurrent.futures import ThreadPoolExecutor
from pathlib import Path

sys.path.insert(0, str(Path(__file__).parent))
from chansonnier import appel  # noqa: E402

RUBRIQUES = ['Objectif', 'Entrées', 'Tâches', 'Fichiers à produire', "Critères d'acceptation", 'Tests', 'Décision humaine']
CJK = re.compile(r'[Ѐ-ӿ぀-ヿ一-鿿가-힯]')
CONSIGNE = """Voici un chapitre d'un livre que va exécuter un agent IA de développement (projet Lemoon, application de mode à vidéos courtes).
À partir du SEUL contenu du chapitre (n'invente aucun fichier, module ou choix qu'il ne mentionne pas), écris la section finale qui permet à l'agent de réaliser le chapitre. Commence exactement par la ligne « ### Instruction pour l'agent IA », puis donne, dans cet ordre, ces rubriques en gras suivies de deux-points :
**Objectif :** une phrase.
**Entrées :** fichiers, livres ou décisions requis.
**Tâches :** liste numérotée (1., 2., 3.…), chaque tâche vérifiable.
**Fichiers à produire :** chemins exacts et contenu attendu.
**Critères d'acceptation :** liste vérifiable.
**Tests :** tests automatisés à écrire.
**Décision humaine :** ce que l'agent ne tranche pas seul, ou « aucune ».
Réponds uniquement avec la section, en français.

CHAPITRE :
"""


def valide(r):
    if not r.startswith("### Instruction pour l'agent IA") or CJK.search(r):
        return False
    if any(f'**{x}' not in r for x in RUBRIQUES):
        return False
    return bool(re.search(r'^\s*1\.', r, re.M))


def traite(f):
    t = f.read_text(encoding='utf-8')
    if re.search(r"(?i)instruction pour l.agent ia", t):
        return f.name, 'déjà présente'
    for _ in range(3):
        r = appel(CONSIGNE + t).strip()
        if r.startswith('```'):
            r = r.split('\n', 1)[1].rsplit('```', 1)[0].strip()
        if valide(r):
            f.write_text(t.rstrip() + '\n\n' + r + '\n', encoding='utf-8')
            return f.name, 'ajoutée'
    return f.name, 'ÉCHEC'


if __name__ == '__main__':
    fichiers = sorted(Path(sys.argv[1]).glob('ch*.md'))
    with ThreadPoolExecutor(4) as ex:
        for nom, etat in ex.map(traite, fichiers):
            print(nom, etat, flush=True)
