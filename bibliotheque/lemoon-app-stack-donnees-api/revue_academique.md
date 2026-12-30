# Fiche académique — Lemoon, du flux au schéma

Édition : Lemoon app  
Note académique : **15.68/20** (rang 17 sur 382)  
Niveau : master · Discipline : Génie logiciel · Dewey : 005  
Verdicts : 2 citable, 3 avec réserves, 0 non académique

## Notes par critère

| Critère | Méthodologiste | Bibliothécaire universitaire | Professeur de la discipline | Épistémologue | Pédagogue universitaire | Moyenne |
|---|---|---|---|---|---|---|
| Rigueur du raisonnement | 14 | 15 | 18 | 14 | 18 | 15.8 |
| Sources et références | 13 | 15 | 16 | 12 | 17 | 14.6 |
| Exactitude conceptuelle | 15 | 16 | 19 | 15 | 19 | 16.8 |
| Profondeur | 12 | 14 | 17 | 12 | 16 | 14.2 |
| Honnêteté épistémique | 16 | 17 | 19 | 16 | 20 | 17.6 |
| Usage en enseignement | 12 | 16 | 18 | 14 | 18 | 15.6 |

## Ce que disent les jurés

**Méthodologiste** (citable avec réserves, 13.7/20, niveau licence)  
Forces : L'enchaînement logique est méthodique : chaque décision technique (choix de allOf, montants en unités mineures, enum à valeur unique pour le tag manuel) est justifiée par une contrainte explicite du cadrage, et l'honnêteté épistémique est remarquable dans la délimitation de ce qui est hors périmètre (pas de conseil juridique, pas de pays supposé, pas de fonctionnalité différée).  
Faiblesses : Le livre reste un document d'architecture lié à un projet singulier (Lemoon/Fashion Ecosystem) : les références bibliographiques, bien que pertinentes, servent davantage de caution que de point de départ à une discussion critique, et la profondeur théorique (comparaison formelle de patterns, analyse de compromis quantifiés, preuves de propriétés) est absente au profit d'une prescription directe.

**Bibliothécaire universitaire** (citable avec réserves, 15.35/20, niveau master)  
Forces : L'ouvrage appuie ses décisions techniques sur une bibliographie canonique et exacte (Fowler, Evans, Kleppmann, Richardson, Humble-Farley, Anderson) et démontre une réelle maîtrise des bonnes pratiques (unités monétaires mineures, snapshots de prix, writeOnly, OAuth2+PKCE, scopes, minimisation des données), avec une honnêteté explicite sur les décisions laissées aux humains.  
Faiblesses : Édition auto-publiée sans relecture par les pairs ni citations inline, bibliographie courte et parfois anglicismes/coquilles, profondeur limitée à un périmètre MVP et extraits incomplets empêchant de vérifier l'intégralité des artefacts promis.

**Professeur de la discipline** (citable, 17.75/20, niveau master)  
Forces : L'ouvrage excelle dans la traduction rigoureuse de contraintes métier en décisions d'architecture logicielle, en s'appuyant sur un état de l'art canonique du domaine.  
Faiblesses : L'absence de références à la littérature académique en informatique limite sa portée théorique au profit d'une approche exclusivement professionnelle et industrielle.

**Épistémologue** (citable avec réserves, 13.7/20, niveau licence)  
Forces : Excellente honnêteté épistémique : périmètre MVP strictement borné, décisions réservées aux humains, refus explicite de se prononcer sur le droit, et traçabilité des choix techniques jusqu'au document de cadrage.  
Faiblesses : Bibliographie réduite à des ouvrages de pratique sans sources primaires (RFC, spécifications, OWASP) ni travaux empiriques, et recommandations étroitement adossées au projet Lemoon sans critères de transférabilité explicites.

**Pédagogue universitaire** (citable, 17.9/20, niveau master)  
Forces : Excellente articulation entre contraintes métier et décisions techniques, avec une honnêteté épistémique remarquable sur les limites juridiques et fonctionnelles du MVP.  
Faiblesses : L'ancrage fort dans un cas spécifique (Lemoon) et l'absence de bibliographie académique récente limitent la portée théorique généralisable hors contexte social-commerce.

## Corrections pour une version académique

1. Introduire une revue critique des alternatives écartées (GraphQL vs REST, NoSQL vs SQL, monolithe vs microservices) avec des critères quantifiés et des références précises aux chapitres des ouvrages cités, plutôt que de simplement mentionner les sources en bibliographie. *(Méthodologiste)*
2. Formaliser les règles de composition des schémas (allOf, writeOnly, snapshot) sous forme de propriétés vérifiables ou de théorèmes de conception, en explicitant les invariants et les cas limites, pour passer de la prescription à la démonstration. *(Méthodologiste)*
3. Ajouter une section de limites et de validité : dans quels contextes le modèle proposé cesse-t-il d'être applicable, quelles hypothèses implicites (volume, concurrence, juridiction) pourraient invalider les choix, et comment les décisions différées pourraient contraindre rétroactivement le socle. *(Méthodologiste)*
4. Ajouter des citations inline (chapitre/page) reliant chaque décision architecturale aux ouvrages de la bibliographie et aux sources primaires (RFC 6749/7636, spécification OpenAPI 3.0.3). *(Bibliothécaire universitaire)*
5. Étoffer la bibliographie sur la sécurité/confidentialité (RGPD, OIDC), les tests et la validation de contrats, avec des références académiques et normatives datées. *(Bibliothécaire universitaire)*
6. Joindre en annexe un dépôt reproductible (openapi.yaml complet, scripts, migrations) et faire relire le manuscrit pour corriger coquilles et anglicismes résiduels. *(Bibliothécaire universitaire)*
7. Intégrer des références à des articles de recherche récents sur les architectures distribuées pour compléter les ouvrages canoniques industriels. *(Professeur de la discipline)*
8. Formaliser davantage les modèles de données avec des diagrammes conceptuels complets en complément des schémas OpenAPI et SQL. *(Professeur de la discipline)*
9. Ajouter une évaluation empirique ou des benchmarks justifiant les choix de performance et de scalabilité du socle technique retenu. *(Professeur de la discipline)*
10. Compléter la bibliographie par les sources primaires du domaine (RFC OAuth2, spécification OpenAPI 3.0, OWASP) et, si possible, des travaux empiriques sur le social-commerce. *(Épistémologue)*
11. Justifier la méthodologie des grilles pondérées de choix de stack : critères retenus, provenance des poids et limites de la pondération. *(Épistémologue)*
12. Distinguer dans chaque recommandation ce qui relève de bonnes pratiques génériques de ce qui est un choix propre au cadrage Lemoon, avec des critères de transférabilité. *(Épistémologue)*
13. Intégrer des références académiques récentes en génie logiciel (post-2018) pour contrebalancer les ouvrages canoniques datés. *(Pédagogue universitaire)*
14. Ajouter une section de synthèse abstraite extrayant les principes génériques de conception d'API et de modélisation indépendamment du cas Lemoon. *(Pédagogue universitaire)*
15. Formaliser explicitement les hypothèses techniques sous-jacentes aux grilles pondérées pour en permettre la critique ou la reproduction. *(Pédagogue universitaire)*
