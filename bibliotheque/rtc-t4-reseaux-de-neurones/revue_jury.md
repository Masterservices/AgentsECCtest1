# Fiche de correction — Les Traductions du Calcul — Tome 4 : Les Réseaux de Neurones comme Machines

Édition : Bibliothèque historique  
Note du jury : **15.0/20** (5 jurés) — verdicts : 0 publier, 5 réviser, 0 écarter

## Notes par critère

| Critère | Vérificateur des faits | Critique | Pédagogue | Éditeur grand public | Directeur commercial | Moyenne |
|---|---|---|---|---|---|---|
| Attrait pour le grand public | 14 | 12 | 11 | 11 | 11 | 11.8 |
| Qualité d'écriture et clarté | 16 | 16 | 17 | 16 | 17 | 16.4 |
| Fiabilité et exactitude | 13 | 18 | 18 | 18 | 18 | 17.0 |
| Valeur pour le lecteur | 16 | 15 | 16 | 14 | 14 | 15.0 |
| Originalité | 16 | 16 | 17 | 17 | 16 | 16.4 |
| Effort de révision | 12 | 16 | 17 | 16 | 17 | 15.6 |

## Ce que disent les jurés

**Vérificateur des faits** (reviser, 14.3/20)  
Forces : Le projet est clair, pédagogique et original : la comptabilité des ressources et les coûts de traduction donnent une colonne vertébrale solide à un sujet technique, avec une bibliographie historique bien choisie.  
Faiblesses : Quelques affirmations mathématiques sont fausses ou trop absolues — dérivée de la fonction de seuil « infinie », nécessité des activations continues — et la preuve « PROUVÉ » de simulation d'un automate fini par un réseau récurrent à seuil semble incorrecte dans sa construction à une porte par état.

**Critique** (reviser, 15.25/20)  
Forces : Cadre unificateur des sept colonnes et thèse nette sur le coût des traductions entre modèles, servis par une écriture directe et des preuves rigoureuses.  
Faiblesses : Cible très technique et apparatus scolaire (marqueurs CONNU/PROUVÉ, preuves intégrales) qui limitent l'attrait pour le grand public.

**Pédagogue** (reviser, 15.55/20)  
Forces : Cadre unificateur des sept colonnes de ressources et thèse des traductions entre modèles, exposés avec des preuves rigoureuses et une bibliographie de référence.  
Faiblesses : Densité théorique très élevée (circuits à seuil, profondeur bornée, complétude) qui freine l'attrait et l'accessibilité pour le grand public.

**Éditeur grand public** (reviser, 14.95/20)  
Forces : Cadre original et rigoureux — le registre à sept colonnes pour comparer ce que chaque traduction entre modèles conserve ou perd — soutenu par une écriture claire, une progression pédagogique et des preuves soignées.  
Faiblesses : Le traitement reste trop mathématique (énoncés, preuves au fil du texte, jargon de complexité) pour qu'un lecteur ordinaire achète, lira et recommande le livre sans passer un cap d'exigence rarement justifié dans l'annonce.

**Directeur commercial** (reviser, 15.15/20)  
Forces : Cadre original de comptabilité des ressources entre modèles, preuves solides et bibliographie canonique sur un sujet porteur.  
Faiblesses : Démarche trop théorique et conditionnée au reste de la série pour séduire un lectorat de grand public.

## Révisions à faire

1. Corriger la preuve automate fini → réseau récurrent à seuil : une seule porte par état ne peut pas réaliser une transition arbitraire en encodage one-hot ; introduire les portes intermédiaires nécessaires ou requalifier le résultat. *(Vérificateur des faits)*
2. Remplacer « gradient infini » par « gradient nul presque partout et non défini au seuil » et nuancer le caractère « nécessaire » des activations continues. *(Vérificateur des faits)*
3. Auditer les étiquettes « PROUVÉ » et « CONNU » ainsi que les affirmations historiques, notamment sur McCulloch-Pitts et la simulation exacte par ReLU. *(Vérificateur des faits)*
4. Alléger les marqueurs (CONNU/PROUVÉ) et l'appareil de preuves pour le lecteur non spécialiste *(Critique)*
5. Corriger les petites incohérences numériques de l'exemple en virgule flottante *(Critique)*
6. Ancrer chaque partie dans des exemples concrets accessibles sans sacrifier la rigueur *(Critique)*
7. Ajouter des ponts concrets et exemples accessibles en début de chaque partie *(Pédagogue)*
8. Encadrer ou alléger les preuves longues pour les lecteurs non théoriciens *(Pédagogue)*
9. Uniformiser le formatage numérique et vérifier les exemples de précision flottante *(Pédagogue)*
10. Basculer les preuves complètes en annexe et ne garder au fil du texte que l'intuition, l'énoncé et les conséquences sur les ressources. *(Éditeur grand public)*
11. Ancrer chaque partie dans des exemples concrets et actuels (transformers, LLM, coûts d'entraînement) pour que la comptabilité des machines devienne un enjeu lisible par tous. *(Éditeur grand public)*
12. Réécrire l'annonce et l'introduction grand public : lecteur visé, promesse claire, fil rouge sans jargon, et place de ce tome dans la série. *(Éditeur grand public)*
13. Clarifier dès l'intro les apports concrets pour un lecteur non spécialiste *(Directeur commercial)*
14. Alléger le ton académique et réduire la dépendance aux tomes précédents *(Directeur commercial)*
15. Repositionner le livre sur le marché ML grand public sans trahir la rigueur *(Directeur commercial)*
