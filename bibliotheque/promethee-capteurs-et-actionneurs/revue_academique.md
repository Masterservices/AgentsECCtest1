# Fiche académique — Le Corps Électrique

Édition : Prométhée  
Note académique : **15.17/20** (rang 34 sur 382)  
Niveau : licence · Discipline : mécatronique · Dewey : 629  
Verdicts : 0 citable, 5 avec réserves, 0 non académique

## Notes par critère

| Critère | Méthodologiste | Bibliothécaire universitaire | Professeur de la discipline | Épistémologue | Pédagogue universitaire | Moyenne |
|---|---|---|---|---|---|---|
| Rigueur du raisonnement | 15 | 16 | 16 | 16 | 17 | 16.0 |
| Sources et références | 15 | 15 | 13 | 14 | 11 | 13.6 |
| Exactitude conceptuelle | 14 | 16 | 16 | 17 | 16 | 15.8 |
| Profondeur | 15 | 15 | 15 | 14 | 14 | 14.6 |
| Honnêteté épistémique | 14 | 14 | 15 | 14 | 15 | 14.4 |
| Usage en enseignement | 16 | 16 | 16 | 18 | 17 | 16.6 |

## Ce que disent les jurés

**Méthodologiste** (citable avec réserves, 14.8/20, niveau licence)  
Forces : Chaîne déductive réellement solide dans le chapitre 13 (commande par modèle inverse, sensibilité unitaire en boucle ouverte, e=r-y, S=1/(1+L), T=L/(1+L), erreur statique et rôle de l'intégrale), avec des distinctions rarement bien faites en manuel — feedforward vs retour, erreur mesurée vs grandeur physique, poursuite vs régulation — et adossées à une bibliographie canonique exacte (Åström-Hägglund, Franklin, Doebelin, Thrun, Simon, Merritt).  
Faiblesses : Plusieurs énoncés dépassent leur domaine de validité ou sont faux : « une boucle ouverte ne peut pas devenir instable » (un procédé instable le reste), la réponse « d'abord dans le mauvais sens » attribuée à l'inverse alors qu'elle caractérise le procédé à zéro RHP (l'inverse, lui, a un pôle RHP), l'échauffement d'huile annoncé à 1–2 °C/100 bar alors que ΔT=Δp/(ρc_p)≈6 °C/100 bar, un réservoir dimensionné en « fois le débit » (volume vs débit, unité manquante), le théorème de la valeur finale utilisé sans poser la stabilité préalable, le compromis S+T=1 non explicitement localisé en fréquence, et une introduction qui ignore l'antériorité du retour (régulateur de Watt) sous une métaphore biologique non bornée.

**Bibliothécaire universitaire** (citable avec réserves, 15.45/20, niveau master)  
Forces : Ouvrage synthétique et pédagogique, au plan cohérent, appuyé sur une bibliographie de classiques réels et pertinents.  
Faiblesses : Bibliographie de type lectures complémentaires, sans citations précises dans le texte ni sources récentes ou normatives, avec quelques affirmations trop générales ou non sourcées.

**Professeur de la discipline** (citable avec réserves, 15.15/20, niveau licence)  
Forces : Vision holistique techniquement exacte reliant capteurs, estimation, boucle fermée et actionneurs, avec une pédagogie claire et des formules maîtrisées.  
Faiblesses : Bibliographie datée (1966–2006) sans littérature récente ni citations internes, et un style parfois métaphorique qui précède la formalisation.

**Épistémologue** (citable avec réserves, 15.5/20, niveau master)  
Forces : Structuration pédagogique claire, mathématiques du contrôle correctes (S+T=1, erreur de modèle en boucle ouverte) et exemples concrets qui relient capteurs, estimation et actionneurs.  
Faiblesses : Bibliographie datée et sans sources primaires pour les chiffres techniques (rendements, bandes passantes), et ton métaphorique qui brouille parfois la frontière entre fait, analogie et opinion.

**Pédagogue universitaire** (citable avec réserves, 14.95/20, niveau licence)  
Forces : Une pédagogie claire et progressive qui relie capteurs, estimation, commande et actionneurs avec des démonstrations exactes, des formules maîtrisées et des exemples concrets immédiatement exploitables en cours.  
Faiblesses : Une bibliographie réduite à douze ouvrages tous antérieurs à 2012, sans citation dans le texte ni recours aux normes et travaux récents, laisse des règles empiriques et des chiffres techniques non sourcés.

## Corrections pour une version académique

1. Corriger les énoncés fautifs ou sur-généralisés : restreindre l'affirmation de non-instabilité aux procédés stables, distinguer sous-oscillation initiale du procédé à zéro RHP et instabilité de son inverse, rectifier l'échauffement hydraulique par ΔT=Δp/(ρc_p)≈6 °C/100 bar et écrire « 3 à 5 fois le débit minute exprimé en litres ». *(Méthodologiste)*
2. Expliciter systématiquement les hypothèses de validité (LTI, boucle stable avant tout usage de la valeur finale, compromis S/T valable fréquence par fréquence, petits signaux pour les bandes passantes de servovalve) et borner l'analogie biologique ainsi que la frise historique (Ktesibios, Watt) dès l'introduction. *(Méthodologiste)*
3. Ancrer les affirmations : appels de citation paginés dans le texte, éditions récentes des manuels, normes de sûreté (IEC 61508, ISO 13849, ISO 10218) pour la partie VI, sources constructeur ou bancs d'essai pour les chiffres (rendements, filtration, bande passante à amplitude donnée), et ajout d'exercices corrigés avec validation numérique des formules avancées. *(Méthodologiste)*
4. Intégrer des citations précises (auteur, page, édition) et actualiser la bibliographie avec des références récentes, des normes de sûreté et des sources industrielles. *(Bibliothécaire universitaire)*
5. Nuancer les affirmations absolues, notamment sur la stabilité en boucle ouverte, et distinguer explicitement règles empiriques, ordres de grandeur et résultats démontrés. *(Bibliothécaire universitaire)*
6. Sourcer et contextualiser les valeurs numériques (rendements, pressions, bandes passantes) par des fiches techniques ou des ouvrages spécialisés, en précisant leur domaine de validité. *(Bibliothécaire universitaire)*
7. Actualiser la bibliographie avec des références post-2015 (robotique moderne, commande par apprentissage, normes de sûreté récentes) et des sources primaires pour les valeurs numériques. *(Professeur de la discipline)*
8. Ajouter des citations en note ou en fin de chapitre pour appuyer les affirmations techniques et les ordres de grandeur (bandes passantes, rendements, résolutions). *(Professeur de la discipline)*
9. Réserver les analogies littéraires à l'introduction et aux transitions, en maintenant un registre formel dans le corps des chapitres techniques. *(Professeur de la discipline)*
10. Ajouter des références récentes (post-2015) et citer une source pour chaque valeur numérique (rendements de pompes, résolution et bande passante des servovalves, pertes de charge). *(Épistémologue)*
11. Distinguer explicitement les registres énonciatifs : marquer les métaphores (« corps électrique », « procédé vivant ») comme analogies pédagogiques et isoler les affirmations d'auteur des faits établis. *(Épistémologue)*
12. Compléter la partie sûreté/limites par des normes de référence (ISO 13849, IEC 61508, ISO 10218) et par une section explicite des hypothèses de validité des modèles employés (linéarisation, bruit gaussien, modèle de procédé). *(Épistémologue)*
13. Enrichir la bibliographie : ajouter des références postérieures à 2011, des articles de référence (Kalman, SLAM, vision, contrôle) et les normes applicables (ISO 12100, ISO 13482, IEC 61508). *(Pédagogue universitaire)*
14. Citer en texte les chiffres et règles de conception (rendements de pompes, montée en température, bande passante des servovalves) et distinguer explicitement les mesures établies des heuristiques d'ingénieur. *(Pédagogue universitaire)*
15. Bordurer chaque chapitre d'hypothèses et de limites explicites (modèles LTI, hypothèses du filtre de Kalman, approximations non linéaires) et ajouter des exercices corrigés pour l'usage en cours. *(Pédagogue universitaire)*
