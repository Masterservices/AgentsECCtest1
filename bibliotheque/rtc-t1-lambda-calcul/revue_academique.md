# Fiche académique — Les Traductions du Calcul — Tome 1 : Le Lambda-calcul

Édition : Bibliothèque historique  
Note académique : **17.73/20** (rang 2 sur 382, **top 10 académique n° 10**)  
Niveau : master · Discipline : Informatique théorique · Dewey : 004  
Verdicts : 4 citable, 1 avec réserves, 0 non académique

## Notes par critère

| Critère | Méthodologiste | Bibliothécaire universitaire | Professeur de la discipline | Épistémologue | Pédagogue universitaire | Moyenne |
|---|---|---|---|---|---|---|
| Rigueur du raisonnement | 15 | 19 | 17 | 18 | 19 | 17.6 |
| Sources et références | 16 | 20 | 17 | 15 | 20 | 17.6 |
| Exactitude conceptuelle | 15 | 20 | 18 | 18 | 20 | 18.2 |
| Profondeur | 17 | 19 | 17 | 17 | 19 | 17.8 |
| Honnêteté épistémique | 16 | 19 | 16 | 18 | 20 | 17.8 |
| Usage en enseignement | 16 | 18 | 17 | 17 | 18 | 17.2 |

## Ce que disent les jurés

**Méthodologiste** (citable avec réserves, 15.7/20, niveau master)  
Forces : Structuration claire du noyau au coût, règles de typage simple correctes avec preuves de propriétés structurelles, bibliographie primaire classique solide et distinction assumée entre pas bêta et temps réel.  
Faiblesses : Plusieurs démonstrations restent des esquisses et l'exemple central du coût (famille M_n) confond stratégie de réduction et nombre de pas, avec un comptage de nœuds incohérent.

**Bibliothécaire universitaire** (citable, 19.3/20, niveau master)  
Forces : Une progression pédagogique exemplaire de la syntaxe pure vers la sémantique opérationnelle et la complexité, appuyée par des preuves formelles rigoureuses.  
Faiblesses : L'absence d'exercices corrigés ou de liens explicites vers des implémentations formelles limite son usage autonome en travaux dirigés.

**Professeur de la discipline** (citable, 17.1/20, niveau licence)  
Forces : Couverturetechniquement exacte et bien structurée du lambda-calcul, des fondations de Church-Rosser à la réduction optimale et aux machines abstraites, avec des preuves données et une bibliographie canonique cohérente avec le plan.  
Faiblesses : Style parfois métaphorique et marqueurs épistémiques inhabituels (CONNU/PROUVÉ) dans le corps du texte, qui altèrent la sobriété attendue d'un ouvrage académique et laissent planer un doute sur leur statut éditorial.

**Épistémologue** (citable, 17.15/20, niveau master)  
Forces : Preuves formelles explicites et marquage systématique des statuts épistémiques (CONNU, PROUVÉ), avec une distinction claire entre faits mathématiques et implications physiques.  
Faiblesses : Bibliographie limitée (11 références) pour l'ampleur du sujet, et cadre RTC partiellement original sans ancrage historique suffisant.

**Pédagogue universitaire** (citable, 19.4/20, niveau master)  
Forces : Excellente articulation entre la théorie classique du lambda-calcul et l'analyse moderne des coûts de réduction, soutenue par des preuves formelles complètes et une bibliographie canonique.  
Faiblesses : L'angle original sur le 'coût' comme ressource peut nécessiter un accompagnement pour des étudiants habitués aux présentations purement syntaxiques ou sémantiques traditionnelles.

## Corrections pour une version académique

1. Qualifier le nombre de pas de normalisation de M_n selon la stratégie (interne vs externe) et corriger le comptage des nœuds de l'arbre syntaxique. *(Méthodologiste)*
2. Compléter les preuves des lemmes d'affaiblissement et d'échange par une analyse de cas exhaustive, notamment sous abstraction. *(Méthodologiste)*
3. Préciser la citation historique de Church (1936) sur l'Entscheidungsproblem et enrichir la bibliographie sur la réduction optimale et la sémantique des coûts (Lévy, Gonthier, Asperti, sémantique des substitutions explicites). *(Méthodologiste)*
4. Ajouter des exercices d'application et de démonstration à la fin de chaque chapitre. *(Bibliothécaire universitaire)*
5. Intégrer des extraits de preuves assistées par ordinateur pour illustrer les propriétés métathéoriques. *(Bibliothécaire universitaire)*
6. Préciser les notations de complexité asymptotique avec des références en théorie de la complexité. *(Bibliothécaire universitaire)*
7. Remplacer les marqueurs (CONNU)/(PROUVÉ) par une convention typographique ou des notes de bas de page standard, en clarifiant ce qui est démontré dans l'ouvrage, cité d'une source, ou admis comme hypothèse de travail. *(Professeur de la discipline)*
8. Compléter la bibliographie avec les références manquantes au regard du plan : Girard-Lafont-Taylor (proofs and types) pour Curry-Howard, Wadsworth (1971) et Launchbury (1993) pour l'appel par besoin, Plotkin (1977) pour call-by-value/call-by-name, Kleene pour la récursion. *(Professeur de la discipline)*
9. Densifier la prose des parties techniques en réduisant les images rhétoriques (« abîmes », « anatomie ») qui allongent le texte sans ajouter de précision formelle. *(Professeur de la discipline)*
10. Élargir la bibliographie avec les sources primaires manquantes (Kleene, Girard, Statman, travaux récents sur le coût optimal de la réduction) *(Épistémologue)*
11. Ancrer historiquement le « programme RTC » ou clarifier explicitement s'il s'agit d'un cadre original de l'auteur *(Épistémologue)*
12. Ajouter une section dédiée aux limites du traitement formal lui-même (frontières entre modèle théorique et implémentation concrète) *(Épistémologue)*
13. Ajouter un index des notations et des symboles techniques pour faciliter la navigation transversale dans un cours. *(Pédagogue universitaire)*
14. Inclure des exercices corrigés reliant explicitement les preuves de métathéorie (confluence, normalisation) à l'analyse de complexité. *(Pédagogue universitaire)*
15. Préciser dès l'introduction les prérequis mathématiques attendus (logique, induction structurelle) pour calibrer le niveau d'entrée. *(Pédagogue universitaire)*
