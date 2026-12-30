# Atelier d'Oussama Ghorbel

Livres, chansons, cours de langue et dictionnaire de compétences écrits avec des modèles d'IA (Dialagram, Claude), et les
outils qui les produisent.

**Pour commencer :** ouvrez l'application [Atelier des méthodes](web/atelier-methodes/index.html). Elle guide chaque méthode
pas à pas, contrôle les réponses et présente les thèmes et les outils du dépôt.

```bash
cd web && python3 -m http.server 8000   # puis http://localhost:8000/atelier-methodes/
```

## Ce que contient le dépôt

| Dossier | Contenu | Lancer |
|---|---|---|
| `bibliotheque/` | Un dossier par livre : plan, chapitres, contrôle, PDF | `python3 bibliotheque/outils/orchestrateur.py --cible "slug"` |
| `livre-millionnaire/` | Le premier livre, et la première version des outils | (historique) |
| `chansons/` | 1 000 chansons pour Suno, dont une partie en derja tunisienne | `python3 chansons/generer.py pop-fr` |
| `cours/` | Français pour russophones, russe pour francophones | `python3 cours/generer.py lecons` |
| `competences/` | Dictionnaire de compétences en 4 langues, pour un générateur de CV | `python3 competences/generer.py web` |
| `web/`, `api/`, `netlify/` | Le site, ses applications et le formulaire de demandes | |
| `deploy/`, `.github/workflows/` | Faire tourner l'usine sur un PC ou sur GitHub | |
| `outils/` | Inventaire du dépôt et tests de l'application | `python3 outils/inventaire.py` |
| `archives/` | Fichiers qui ne servent plus | |

Les scripts de production demandent la variable `DIALAGRAM_API_KEY`.

## La méthode commune

Toutes les productions suivent le même chemin :

1. **Cadrer** : sujet, lecteur, contraintes et format de réponse exact.
2. **Planifier** avant d'écrire, et corriger le plan.
3. **Produire par petits lots**, que l'on peut relancer sans rien perdre.
4. **Contrôler par script** : longueur, structure, mots interdits, alignement.
5. **Rectifier** dans une seconde passe, avec un rôle d'éditeur.
6. **Relire** à la main ce qu'un script ne voit pas : exactitude, langue naturelle, promesses excessives.

## Tenir l'application à jour

```bash
python3 outils/inventaire.py            # après tout nouveau livre, outil ou leçon
node --test outils/test_controles.js    # vérifie les contrôles sur les vraies productions
```

- **Ajouter une méthode** : un objet dans `web/atelier-methodes/methodes.js`, son contrôle dans `controles.js`.
- **Ajouter un outil** : une ligne dans `OUTILS`, dans `outils/inventaire.py`. Le script s'arrête si un outil est oublié.
- **Consignes en double** : celles de l'application reprennent celles des scripts Python. Si vous changez l'une, changez l'autre.
