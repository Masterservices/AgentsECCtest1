# Fiche académique — Le Vêtement Vivant : Vision, 3D et Personnalisation au cœur de Lemoon

Édition : Lemoon app  
Note académique : **14.51/20** (rang 53 sur 382)  
Niveau : licence · Discipline : informatique · Dewey : 006  
Verdicts : 0 citable, 5 avec réserves, 0 non académique

## Notes par critère

| Critère | Méthodologiste | Bibliothécaire universitaire | Professeur de la discipline | Épistémologue | Pédagogue universitaire | Moyenne |
|---|---|---|---|---|---|---|
| Rigueur du raisonnement | 13 | 15 | 17 | 16 | 15 | 15.2 |
| Sources et références | 11 | 11 | 13 | 13 | 14 | 12.4 |
| Exactitude conceptuelle | 14 | 15 | 16 | 16 | 16 | 15.4 |
| Profondeur | 11 | 14 | 14 | 15 | 15 | 13.8 |
| Honnêteté épistémique | 15 | 16 | 17 | 18 | 17 | 16.6 |
| Usage en enseignement | 10 | 14 | 16 | 16 | 15 | 14.2 |

## Ce que disent les jurés

**Méthodologiste** (citable avec réserves, 12.4/20, niveau licence)  
Forces : Structure logique rigoureuse du pixel à la décision, distinctions conceptuelles nettes (garment/product/asset 3D) et honnêteté explicite sur le statut hypothétique des paramètres numériques.  
Faiblesses : La bibliographie, bien que pertinente, n'est jamais mobilisée in-texte pour étayer les choix algorithmiques ; le document reste un cahier des charges produit plutôt qu'une démonstration scientifique, sans comparaison quantitative ni état de l'art critique.

**Bibliothécaire universitaire** (citable avec réserves, 14.05/20, niveau master)  
Forces : L'ouvrage est structuré, techniquement cohérent et remarquablement prudent sur ses hypothèses, ses budgets, ses limites et la distinction entre visualisation et fabrication.  
Faiblesses : La bibliographie, bien que composée de références réelles et pertinentes, est ancienne, généraliste, peu citée dans le texte et insuffisante pour les standards 3D, les jeux de données mode et les travaux récents de vision par ordinateur.

**Professeur de la discipline** (citable avec réserves, 15.45/20, niveau licence)  
Forces : Raisonnement structuré en budgets et en hypothèses explicitement assumées (LOD, hystèresis, dégradation contrôlée, distinction garment/product/3D asset), avec une honnêteté épistémique rare pour un ouvrage appliqué.  
Faiblesses : Bibliographie canonique mais générique et jamais citée dans le texte, sans littérature mode/e-commerce 3D, sans standards (glTF/USD) ni architectures de détection récentes.

**Épistémologue** (citable avec réserves, 15.45/20, niveau master)  
Forces : L'ouvrage distingue nettement hypothèses, promesses et faits, annonce ses limites (MVP, fallback image, données illustratives) et construit une discipline de mesure plutôt que des affirmations non prouvées.  
Faiblesses : La bibliographie ne contient que des manuels secondaires, sans articles primaires, sans benchmarks cités et avec un document de cadrage interne utilisé comme autorité, ce qui limite la traçabilité empirique des affirmations chiffrées.

**Pédagogue universitaire** (citable avec réserves, 15.2/20, niveau licence)  
Forces : Structure méthodique, budgets et hypothèses explicitement marqués comme tels, et bibliographie canonique solide en vision par ordinateur et rendu 3D temps réel.  
Faiblesses : Ancrage très spécifique au produit Lemoon et bibliographie réduite à des ouvrages de synthèse, sans articles primaires ni travaux dédiés à la mode.

## Corrections pour une version académique

1. Intégrer des citations précises (Szeliski §, Akenine-Möller §, Hartley-Zisserman §) au fil du texte pour ancrer chaque choix technique dans la littérature et transformer la bibliographie en appareil critique. *(Méthodologiste)*
2. Remplacer les budgets indicatifs (triangles, textures) par des protocoles de mesure reproductibles avec intervalles de confiance, afin de passer de l'hypothèse de travail à la donnée vérifiable. *(Méthodologiste)*
3. Ajouter une section d'état de l'art comparatif (méthodes de décimation, architectures de segmentation spécifiques au vêtement, benchmarks 3D mobiles) pour situer les choix de Lemoon par rapport aux solutions existantes. *(Méthodologiste)*
4. Ajouter des citations inline et une bibliographie spécialisée récente (DeepFashion/Fashionpedia, segmentation et transformers visuels, glTF/USDZ, performances WebGL mobile) ainsi que les normes et documents techniques utilisés. *(Bibliothécaire universitaire)*
5. Remplacer les valeurs cibles illustratives par des résultats reproductibles de bancs d'essai : appareils, protocole, jeux de données, métriques, incertitude et code ou données disponibles. *(Bibliothécaire universitaire)*
6. Préciser le statut de l'ouvrage (retour d'expérience industriel, manuel d'ingénierie ou préprint) et faire valider les affirmations produit par une relecture indépendante. *(Bibliothécaire universitaire)*
7. Introduire des citations en texte et des sources primaires pour étayer chaque choix technique (formats d'échange, LOD, architectures de détection récentes : YOLO, Mask R-CNN, transformers). *(Professeur de la discipline)*
8. Étendre la bibliographie à la littérature fashion AI, e-commerce 3D et HCI/retail, et référencer des bancs d'essai ou benchmarks publiés. *(Professeur de la discipline)*
9. Corriger les coquilles (« Leviewer », « decodeur », « La Dégradation ») et enrichir chaque partie d'études de cas et d'exercices pour un usage en cours. *(Professeur de la discipline)*
10. Ajouter des références primaires (articles, benchmarks, études) pour étayer les seuils chiffrés (budgets ms, triangles, erreurs en pixels). *(Épistémologue)*
11. Distinguer plus explicitement dans le texte ce qui relève de standards établis, d'hypothèses de travail et de choix propres à Lemoon, avec appels renvoyés à la littérature. *(Épistémologue)*
12. Documenter la méthodologie des bancs d'essai et des métriques proposées (protocole, appareils, taille d'échantillon) pour rendre les évaluations réutilisables et citables. *(Épistémologue)*
13. Intégrer des références primaires (CVPR, ECCV, SIGGRAPH, TPAMI) et de la littérature fashion-CV pour ancrer les affirmations dans la recherche. *(Pédagogue universitaire)*
14. Insérer des citations dans le texte et distinguer plus nettement faits établis, hypothèses de travail et choix de conception propres au projet. *(Pédagogue universitaire)*
15. Détacher partiellement le propos de Lemoon en l'illustrant par des cas d'étude ou patterns d'architecture transférables à d'autres contextes produits. *(Pédagogue universitaire)*
