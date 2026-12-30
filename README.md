# Atelier d'Oussama Ghorbel

Livres, chansons, cours de langue, lexiques, fiches pour l'image et la vidéo, dictionnaire de compétences et recherche sur le
calcul, produits avec des modèles d'IA (Dialagram, Claude), et les outils qui les fabriquent.

**Pour commencer :** ouvrez l'application [Atelier des méthodes](web/atelier-methodes/index.html). Elle guide chaque méthode
pas à pas, contrôle les réponses et présente les thèmes et les outils du dépôt.

```bash
cd web && python3 -m http.server 8000   # puis http://localhost:8000/atelier-methodes/
```

## Ce que contient le dépôt

| Dossier | Contenu | Lancer |
|---|---|---|
| `bibliotheque/` | Un dossier par livre : plan, chapitres, notes des jurys, PDF | `python3 bibliotheque/outils/orchestrateur.py --cible "slug"` |
| `bibliotheque/outils/` | L'usine à livres, les 15 éditions (`editions.json`), les fiches et le chansonnier | |
| `bibliotheque/outils/jury/` | Notation par deux jurys, puis révision par retouches | `python3 bibliotheque/outils/jury/revision.py bibliotheque/slug` |
| `bibliotheque/classement_richesse/` | Tous les livres classés comme projets à lancer | |
| `lexique/` | 10 000 mots russes et 10 000 mots français expliqués, en livres et en cartes mémoire | `python3 lexique/ru/generer.py 1 100` |
| `cours/` | Français pour russophones, russe pour francophones | `python3 cours/generer.py lecons` |
| `chansons/` | 1 000 chansons pour Suno, dont une partie en derja tunisienne | `python3 chansons/generer.py pop-fr` |
| `outils-video/` | Montage de prononciations et vidéos animées | `python outils-video/supercut.py phrases.txt --langue ru --montage` |
| `NCE/` | Recherche « Les Traductions du calcul » : tomes, expériences, preuves Lean | |
| `competences/` | Dictionnaire de compétences en 4 langues, pour un générateur de CV | `python3 competences/generer.py web` |
| `web/`, `api/`, `netlify/` | Le site, ses applications et le formulaire de demandes | |
| `deploy/`, `.github/workflows/` | Faire tourner l'usine sur un PC ou sur GitHub | |
| `outils/` | Inventaire du dépôt et tests de l'application | `python3 outils/inventaire.py` |
| `livre-millionnaire/`, `archives/` | Le premier livre, et les fichiers qui ne servent plus | |

Les chiffres à jour, les thèmes et ce qui reste à reprendre sont dans la page « Thèmes » de l'application.

Les scripts de production demandent la variable `DIALAGRAM_API_KEY`.

## La méthode commune

Presque toutes les productions suivent le même chemin :

1. **Cadrer** : sujet, lecteur, contraintes et format de réponse exact.
2. **Planifier** avant d'écrire, et corriger le plan.
3. **Produire par petits lots**, que l'on peut relancer sans rien perdre.
4. **Contrôler par script** : longueur, structure, mots interdits, alignement.
5. **Rectifier** dans une seconde passe, avec un rôle d'éditeur.
6. **Faire juger** par plusieurs rôles, puis corriger par petites retouches plutôt que réécrire.
7. **Relire** à la main ce qu'un script ne voit pas : exactitude, langue naturelle, promesses excessives.

## Tenir l'application à jour

```bash
python3 outils/inventaire.py            # après tout nouveau livre, outil ou leçon
node --test outils/test_controles.js    # vérifie les contrôles sur les vraies productions
```

- **Ajouter une méthode** : un objet dans `web/atelier-methodes/methodes.js`, son contrôle dans `controles.js`.
- **Ajouter un outil** : un chemin dans `OUTILS`, dans `outils/inventaire.py`. Le script s'arrête si un outil est oublié.
- **Consignes en double** : celles de l'application reprennent celles des scripts Python. Si vous changez l'une, changez l'autre.
