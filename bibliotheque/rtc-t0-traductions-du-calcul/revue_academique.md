# Fiche académique — Les Traductions du Calcul — Tome 0

Édition : Bibliothèque historique  
Note académique : **14.54/20** (rang 50 sur 382)  
Niveau : master · Discipline : informatique théorique · Dewey : 004  
Verdicts : 0 citable, 5 avec réserves, 0 non académique

## Notes par critère

| Critère | Méthodologiste | Bibliothécaire universitaire | Professeur de la discipline | Épistémologue | Pédagogue universitaire | Moyenne |
|---|---|---|---|---|---|---|
| Rigueur du raisonnement | 15 | 12 | 16 | 15 | 16 | 14.8 |
| Sources et références | 15 | 13 | 15 | 14 | 13 | 14.0 |
| Exactitude conceptuelle | 15 | 13 | 16 | 15 | 16 | 15.0 |
| Profondeur | 14 | 12 | 14 | 14 | 14 | 13.6 |
| Honnêteté épistémique | 15 | 11 | 17 | 16 | 16 | 15.0 |
| Usage en enseignement | 16 | 13 | 16 | 15 | 15 | 15.0 |

## Ce que disent les jurés

**Méthodologiste** (citable avec réserves, 14.95/20, niveau master)  
Forces : Définitions formelles de la largeur arborescente exactes et pédagogiquement bien construites, appuyées sur une bibliographie classique solide (Turing, Cook, Tseitin, Siegelmann-Sontag, Razborov-Rudich).  
Faiblesses : Ouvrage programmatique (Tome 0) qui mélange résultats établis et hypothèses empiriques préliminaires sur la prédiction de la difficulté des solveurs CDCL, avec des lacunes bibliographiques sur la théorie des largeurs et quelques artefacts de rédaction.

**Bibliothécaire universitaire** (citable avec réserves, 12.4/20, niveau master)  
Forces : L'ouvrage propose une synthèse ambitieuse et pédagogique des modèles de calcul et des traductions à ressources, avec un noyau formel souvent correct et une bibliographie primaire globalement fiable.  
Faiblesses : Les thèses générales sont parfois surévaluées, la distinction entre largeur structurelle, largeur de preuve et largeur de circuit reste floue, et l'appareil critique manque de références fondatrices et de données empiriques vérifiables.

**Professeur de la discipline** (citable avec réserves, 15.6/20, niveau licence)  
Forces : L'introduction et le chapitre sur la largeur arborescente sont formellement exacts (trois conditions des décompositions arborescentes, tw ≤ pw, tw(C4)=2, tw(Pn)=1, tw(Kn)=n−1) et pédagogiquement remarquables, avec une bibliographie primaire canonique et bien choisie (Turing, Church, Cook, Levin, Tseitin, Siegelmann–Sontag, Razborov–Rudich, Aaronson–Wigderson).  
Faiblesses : Le livre reste largement programmatique (Tome 0) et ses résultats empiriques (hypothèse H-B4) sont affirmés sans protocole ni données rapportés, tandis que la bibliographie omet tout le cœur de la littérature sur la largeur qu'elle prétend étudier (Robertson–Seymour, Bodlaender, Courcelle, complexité paramétrée, études empiriques treewidth/solveurs SAT).

**Épistémologue** (citable avec réserves, 14.75/20, niveau master)  
Forces : Le livre distingue explicitement résultats établis, hypothèses (H-B4) et échecs expérimentaux, avec des définitions formelles correctes et vérifiables (largeur arborescente : couverture des sommets/arêtes, intersection courante, tw(C4)=2, tw(Kn)=n−1).  
Faiblesses : Les affirmations reposent sur une bibliographie jamais citée dans le texte, qui omet les fondements mêmes de la notion centrale (Robertson–Seymour, Bodlaender, littérature sur la largeur de résolution et les solveurs CDCL), et le texte porte des artefacts de rédaction visibles (« qui_CAPTURE_ », « CONNU » en capitales) qui minent la fiabilité de l'exposé.

**Pédagogue universitaire** (citable avec réserves, 15.0/20, niveau licence)  
Forces : Définitions formelles exactes et illustrées avec une vraie pédagogie (exemples de graphes vérifiés), et honnêteté épistémique assumée sur les hypothèses et les échecs empiriques.  
Faiblesses : Bibliographie canonique mais lacunaire pour un ouvrage sur la largeur (aucune référence à Robertson–Seymour, Bodlaender ni aux manuels de complexité), et statut de « Tome 0 » manifeste de programme plutôt que de résultat établi, avec des hypothèses empiriques (H-B4) peu étayées par des données reproductibles.

## Corrections pour une version académique

1. Compléter la bibliographie avec les références fondateurs sur la largeur arborescente (Robertson–Seymour, Courcelle) et sur la largeur de résolution/CDCL (Apt, Ben-Sasson–Tighe, travaux empiriques sur les solveurs SAT). *(Méthodologiste)*
2. Nettoyer les artefacts de texte (« qui_CAPTURE_ », caractères corrompus) et vérifier la cohérence rédactionnelle entre les chapitres. *(Méthodologiste)*
3. Marquer explicitement comme conjecture ou question ouverte l'affirm selon laquelle la largeur structurelle prédit la difficulté des solveurs modernes, en distinguant bornes théoriques pire-cas et observations empiriques. *(Méthodologiste)*
4. Ajouter et discuter les travaux fondateurs sur la treewidth et la complexité des preuves (Robertson-Seymour, Bodlaender, Ben-Sasson-Wigderson, Atserias-Dalmau) et distinguer explicitement largeur de l'instance, largeur de preuve et largeur du circuit. *(Bibliothécaire universitaire)*
5. Reformuler les affirmations totalisantes comme « la seule question ouverte » ou « la clé de voûte de SAT » en conjectures conditionnelles, avec périmètre, définitions et contre-exemples. *(Bibliothécaire universitaire)*
6. Documenter le volet empirique par un protocole, des jeux de données, des métriques, des tests statistiques et des résultats reproductibles, ou le présenter clairement comme un programme de recherche non encore validé. *(Bibliothécaire universitaire)*
7. Compléter la bibliographie avec la littérature structurante sur la largeur : théorème de Robertson–Seymour, Bodlaender (largeur arborescente), Courcelle, complexité paramétrée (Flum–Grohe), et les travaux empiriques reliant treewidth/structure des instances CNF au comportement des solveurs SAT. *(Professeur de la discipline)*
8. Restituer le protocole, les données et les mesures de l'expérience du chapitre 13 (H-B4, facteur de confusion), afin que les conclusions empiriques soient vérifiables et non purement programmatiques. *(Professeur de la discipline)*
9. Préciser les hypothèses exactes des équivalences évoquées : distinction entre thèse de Church-Turing et équivalences démontrées modèle par modèle, et conditions (poids réels, Siegelmann–Sontag) sous lesquelles les réseaux de neurones simulent une machine de Turing ; corriger en passant les artefacts éditoriaux (« qui_CAPTURE_ », « CONNU », caractères corrompus). *(Professeur de la discipline)*
10. Citer systématiquement en note ou entre parenthèses (auteur, année, page) et compléter la bibliographie par les sources fondatrices de la largeur arborescente et de la largeur de résolution (Robertson–Seymour, Bodlaender, travaux sur la résolution et les solveurs CDCL). *(Épistémologue)*
11. Documenter le chapitre 13 par un protocole empirique explicite (corpus d'instances, métriques, résultats chiffrés, code ou données) afin d'appuyer l'hypothèse H-B4 au-delà de l'intuition, et marquer visuellement ce qui relève du programme à venir. *(Épistémologue)*
12. Corriger les anomalies rédactionnelles et terminologiques (« machines automates », « équivalence existentielle et asymptotique », marqueurs de gabarit non remplacés) qui sèment le doute sur la relecture. *(Épistémologue)*
13. Compléter la bibliographie avec les sources fondatrices de la largeur arborescente (Robertson–Seymour, Bodlaender) et un manuel de référence en complexité (Arora–Barak ou Sipser). *(Pédagogue universitaire)*
14. Distinguer clairement, au chapitre 13, hypothèses, résultats prouvés et données empiriques (protocole, taille d'échantillon, reproductibilité). *(Pédagogue universitaire)*
15. Retirer ou justifier explicitement la référence à Wolfram (A New Kind of Science), peu compatible avec le cadre de rigueur revendiqué. *(Pédagogue universitaire)*
