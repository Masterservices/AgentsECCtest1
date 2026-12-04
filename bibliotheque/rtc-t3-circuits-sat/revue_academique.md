# Fiche académique — Les Traductions du Calcul — Tome 3 : Circuits, Contraintes et SAT

Édition : Bibliothèque historique  
Note académique : **15.27/20** (rang 32 sur 382)  
Niveau : master · Discipline : informatique théorique · Dewey : 005  
Verdicts : 3 citable, 2 avec réserves, 0 non académique

## Notes par critère

| Critère | Méthodologiste | Bibliothécaire universitaire | Professeur de la discipline | Épistémologue | Pédagogue universitaire | Moyenne |
|---|---|---|---|---|---|---|
| Rigueur du raisonnement | 16 | 13 | 17 | 16 | 15 | 15.4 |
| Sources et références | 14 | 13 | 15 | 14 | 15 | 14.2 |
| Exactitude conceptuelle | 15 | 13 | 17 | 16 | 16 | 15.4 |
| Profondeur | 15 | 15 | 16 | 15 | 15 | 15.2 |
| Honnêteté épistémique | 17 | 14 | 16 | 17 | 15 | 15.8 |
| Usage en enseignement | 17 | 15 | 17 | 17 | 16 | 16.4 |

## Ce que disent les jurés

**Méthodologiste** (citable, 15.45/20, niveau master)  
Forces : Cadre méthodologique cohérent (contrat de fidélité / fiche de ressources), définitions soignées et preuves explicites des théorèmes classiques de la résolution, avec une bibliographie solide des sources fondamentales du SAT.  
Faiblesses : Certaines affirmations sont énoncées sans hypothèses suffisamment précises (équivalence DPLL–résolution en arbre, conservation de la largeur arborescente par Tseitin) et la bibliographie reste incomplète sur la largeur arborescente, les transitions de phase et les solveurs CDCL modernes.

**Bibliothécaire universitaire** (citable avec réserves, 13.6/20, niveau master)  
Forces : Ouvrage pédagogique et structuré, avec des définitions formelles, des preuves explicites et une bibliographie de sources primaires authentiques sur SAT, la résolution et la complexité.  
Faiblesses : La bibliographie reste trop maigre et non paginée, la preuve du théorème 2 contient une inversion de signe, et le lemme L-01 ainsi que la conservation de la largeur arborescente sont affirmés sans énoncé ni comparaison suffisamment précis.

**Professeur de la discipline** (citable, 16.35/20, niveau master)  
Forces : Démonstrations correctes de la résolution (correction et complétude) et définitions standards (treewidth, DPLL, largeur de preuve), appuyées sur un canon bibliographique fidèle de Tseitin 1968 à Jukna 2012.  
Faiblesses : Bibliographie incomplète pour un usage recherche (Robinson 1965, transitions de phase, CDCL moderne type MiniSAT) et calques linguistiques résiduels (« nœud distinguished », « safely ») qui affaiblissent la tenue académique.

**Épistémologue** (citable, 15.65/20, niveau licence)  
Forces : Le livre affiche explicitement son statut (« aucune découverte », thèse méthodologique), marque chaque théorème d'un statut PROUVÉ et donne des preuves vérifiables (correction, complétude), ce qui distingue nettement faits, résultats établis et programme de recherche.  
Faiblesses : Le programme RTC et le lemme L-01 relèvent d'un cadre d'auteur non situé dans la littérature, et la bibliographie, bien choisie mais courte et arrêtée vers 2012, omet les sources classiques sur la largeur arborescente (Robertson–Seymour, Bodlaender) et sur les bornes de preuves de résolution.

**Pédagogue universitaire** (citable avec réserves, 15.3/20, niveau licence)  
Forces : Le livre articule avec beaucoup de pédagogie des résultats classiques solides (Tseitin, Cook–Levin, résolution, DPLL/CDCL, largeur arborescente), avec des définitions correctes, des preuves détaillées et une annonce honnête de son statut méthodologique non découvreur.  
Faiblesses : Le cadre « RTC », les contrats de fiches de ressources et le lemme L-01 relèvent de l'apparat propre à l'auteur sans ancrage ni évaluation dans la littérature, tandis que certaines preuves sont esquissées ou estampillées « STATUT : PROUVÉ » sans démonstration intégrale ni hypothèses précisément posées (cas aléatoire, transition de phase), et la langue reste inégale (anglicismes : « nœud distinguished », « safely écarter »).

## Corrections pour une version académique

1. Compléter la bibliographie : Bodlaender sur la largeur arborescente, Gent–Walsh sur les transitions de phase, Impagliazzo–Paturi–Zane pour le modèle fine-grained, et les travaux fondateurs des solveurs CDCL modernes (MiniSat, Glucose). *(Méthodologiste)*
2. Préciser les hypothèses du théorème 3 (propagation unitaire, gestion des sous-clauses, absence de suppression de clauses) pour que l'équivalence DPLL–résolution en arbre soit correctement qualifiée. *(Méthodologiste)*
3. Corriger la rédaction (« safely écarter », « nœud distinguished ») et distinguer clairement, dans les statuts, les résultats classiques cités des éventuelles contributions propres au programme RTC. *(Méthodologiste)*
4. Corriger la preuve du théorème 2, notamment l'inversion entre les cas x=1 et x=0, puis vérifier toutes les étapes de l'élimination de Davis-Putnam. *(Bibliothécaire universitaire)*
5. Étoffer la bibliographie avec les références manquantes sur les bornes inférieures de résolution, la largeur arborescente et le 3-SAT aléatoire, en ajoutant éditeurs, pages et DOI, et en citant chaque résultat au fil du texte. *(Bibliothécaire universitaire)*
6. Reformuler le lemme L-01 et la thèse de conservation de la largeur en théorème précis avec bornes explicites, hypothèses sur le degré d'entrée et preuve complète. *(Bibliothécaire universitaire)*
7. Compléter la bibliographie avec les références manquantes sur la résolution (Robinson 1965), les transitions de phase du k-SAT et les solveurs CDCL modernes (Eén & Sörensson, Marques-Silva & Sakallah 2008). *(Professeur de la discipline)*
8. Clarifier le statut exact du lemme L-01 : s'il est démontré dans le livre, dire explicitement en quoi il est illustratif et non une revendication de nouveauté, en cohérence avec l'aveu « aucune découverte ». *(Professeur de la discipline)*
9. Corriger les anglicismes et soigner la mise en forme des statuts de théorèmes (« PROUVÉ ») pour un ton résolument académique. *(Professeur de la discipline)*
10. Adjoindre les références canoniques de la largeur arborescente et des bornes inférieures de résolution (Robertson–Seymour, Bodlaender, Ben-Sasson et al.), et situer L-01 par rapport à elles. *(Épistémologue)*
11. Vérifier et documenter les équivalences annoncées (DPLL/preuve en arbre, conservation de la largeur arborescente sous encodage de Tseitin) par des références précises ou des preuves complètes, en distinguant plus nettement résultats établis et conjectures du programme RTC. *(Épistémologue)*
12. Corriger les relents et anglicismes de rédaction (« safely », « nœud distinguished ») qui affaiblissent la crédibilité d'un texte par ailleurs soigné. *(Épistémologue)*
13. Compléter et fiabiliser la bibliographie en y ajoutant les sources de référence manquantes (Bodlaender/Marx pour la largeur arborescente, Urquhart ou Ben-Sasson pour la complexité des preuves, un manuel de synthèse type Sipser/Kozen), avec éditions et pages citées. *(Pédagogue universitaire)*
14. Distinguer explicitement dans le texte les résultats établis et cités des apports propres au programme RTC (contrat de fidélité, fiche de ressources, lemme L-01), en donnant la démonstration intégrale de chaque théorème étampillé et en énonçant les hypothèses exactes des résultats sur le 3-SAT aléatoire. *(Pédagogue universitaire)*
15. Faire relire et harmoniser la langue (suppression des anglicismes et anglicismes techniques, cohérence du registre) et ajouter des exercices progressifs pour permettre un usage réel en cours. *(Pédagogue universitaire)*
