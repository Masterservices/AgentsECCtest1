# Fiche académique — Le vêtement comme système

Édition : Lemoon app  
Note académique : **15.2/20** (rang 33 sur 382)  
Niveau : master · Discipline : Génie logiciel · Dewey : 005  
Verdicts : 2 citable, 3 avec réserves, 0 non académique

## Notes par critère

| Critère | Méthodologiste | Bibliothécaire universitaire | Professeur de la discipline | Épistémologue | Pédagogue universitaire | Moyenne |
|---|---|---|---|---|---|---|
| Rigueur du raisonnement | 16 | 14 | 17 | 16 | 15 | 15.6 |
| Sources et références | 14 | 14 | 18 | 14 | 13 | 14.6 |
| Exactitude conceptuelle | 15 | 13 | 18 | 16 | 16 | 15.6 |
| Profondeur | 14 | 14 | 17 | 15 | 14 | 14.8 |
| Honnêteté épistémique | 15 | 12 | 18 | 15 | 14 | 14.8 |
| Usage en enseignement | 15 | 14 | 17 | 17 | 15 | 15.6 |

## Ce que disent les jurés

**Méthodologiste** (citable avec réserves, 14.9/20, niveau master)  
Forces : La progression logique de la vision à l'architecture exécutable est solidement charpentée : machines à états formelles, règle d'acyclicité démontrée par construction, distinction nette entre appel synchrone et événement, et principe de non-rétroactivité (retroactive: false) rigoureusement justifié.  
Faiblesses : Le livre reste un document de conception propre au projet Lemoon ; les concepts (DDD, architecture hexagonale, event-driven) sont correctement appliqués mais jamais discutés de manière critique ni comparés à des alternatives, ce qui limite la portée académique au-delà du cas d'usage.

**Bibliothécaire universitaire** (citable avec réserves, 13.6/20, niveau master)  
Forces : Le livre expose un parcours d'architecture concret et structuré, avec des frontières de modules, des contrats d'événements, des livrables vérifiables et une bibliographie canonique pertinente.  
Faiblesses : Les références ne sont pas citées dans le texte, plusieurs exemples techniques ou renvois de chapitres sont incohérents, et l'ouvrage manque de validation empirique et de discussion approfondie des compromis.

**Professeur de la discipline** (citable, 17.5/20, niveau master)  
Forces : L'application rigoureuse des principes du Domain-Driven Design et de l'architecture événementielle à un cas métier concret offre une excellente étude de cas pour l'enseignement supérieur.  
Faiblesses : L'ancrage fort dans un projet spécifique et le format de guide pratique limitent parfois la portée théorique et la généralisation attendues dans un ouvrage de recherche pure.

**Épistémologue** (citable, 15.45/20, niveau master)  
Forces : Méthode modulaire explicite, livrables exécutables et distinctions épistémiques soignées (vision/architecture, signalement/décision, badge/qualité) qui rendent le raisonnement traçable et pédagogique.  
Faiblesses : Raisonnement adossé à un seul cas (Lemoon) et à une bibliographie uniquement canonique, sans validation empirique ni engagement avec la littérature de recherche sur l'efficacité réelle de ces architectures.

**Pédagogue universitaire** (citable avec réserves, 14.55/20, niveau master)  
Forces : Application cohérente et exécutable du DDD et de l'architecture événementielle à un cas concret, avec règles tracées, machines à états et livrables vérifiables.  
Faiblesses : Ancrage uniquement dans la littérature pratique, sans sources empiriques ni articles évalués par les pairs, et limité à une étude de cas unique.

## Corrections pour une version académique

1. Introduire une discussion comparative explicite avec d'approches architecturales alternatives (monolithe modulaire, CQRS pur, serverless) pour montrer que les choix retenus ne sont pas les seuls possibles et justifier leur supériorité dans ce contexte. *(Méthodologiste)*
2. Formaliser la preuve d'acyclicité du graphe de dépendances en notation de théorie des graphes (DAG, ordre topologique) plutôt que de la laisser implicite dans le script de validation. *(Méthodologiste)*
3. Ajouter une section de limites et de validité externe précisant dans quelles conditions les décisions d'architecture présentées cesseraient d'être pertinentes (changement d'échelle, évolution réglementaire, pivot fonctionnel). *(Méthodologiste)*
4. Ajouter des citations précises dans le texte (auteur, ouvrage, page) et rattacher chaque affirmation théorique à une source. *(Bibliothécaire universitaire)*
5. Corriger et tester tous les extraits de code, fichiers YAML et renvois de chapitres, notamment l'exemple de dependencies.yaml incomplet. *(Bibliothécaire universitaire)*
6. Expliciter systématiquement les limites, les alternatives architecturales et les critères de validation empirique des choix proposés. *(Bibliothécaire universitaire)*
7. Intégrer des retours d'expérience empiriques (métriques de performance, complexité opérationnelle) pour valider les choix architecturaux proposés. *(Professeur de la discipline)*
8. Étoffer la discussion sur les compromis liés à la cohérence à terme et à la résilience du bus d'événements partagé. *(Professeur de la discipline)*
9. Ajouter une analyse critique de la dette technique engendrée par la maintenance manuelle du fichier de déclaration des dépendances. *(Professeur de la discipline)*
10. Étayer les « règles d'or » (acyclicité, propriété des données) par des références à des études de cas ou résultats empiriques, et signaler quand il s'agit de conventions de projet plutôt que de faits établis. *(Épistémologue)*
11. Distinguer systématiquement dans le texte ce qui relève de la littérature, des hypothèses de design et des préférences d'équipe, notamment sur les formulations absolues du genre « il n'y a pas de place pour la négociation ». *(Épistémologue)*
12. Étendre la bibliographie au-delà des ouvrages de référence (articles, retours d'expérience, comparaisons d'approches) pour permettre une citation plus solide en contexte académique. *(Épistémologue)*
13. Ajouter des références à la littérature académique évaluée par les pairs (érosion architecturale, dette technique, études empiriques sur les microservices). *(Pédagogue universitaire)*
14. Corriger les imperfections linguistiques (anglicismes non traduits, coquilles) et uniformiser la langue de rédaction. *(Pédagogue universitaire)*
15. Expliciter davantage les hypothèses, limites et alternatives non retenues de l'approche proposée. *(Pédagogue universitaire)*
