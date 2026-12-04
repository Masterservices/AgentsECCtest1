# Fiche académique — Lemoon : La Dernière Maille

Édition : Lemoon app  
Note académique : **15.49/20** (rang 22 sur 382)  
Niveau : licence · Discipline : Génie logiciel · Dewey : 005  
Verdicts : 2 citable, 3 avec réserves, 0 non académique

## Notes par critère

| Critère | Méthodologiste | Bibliothécaire universitaire | Professeur de la discipline | Épistémologue | Pédagogue universitaire | Moyenne |
|---|---|---|---|---|---|---|
| Rigueur du raisonnement | 14 | 15 | 16 | 16 | 19 | 16.0 |
| Sources et références | 12 | 12 | 15 | 15 | 18 | 14.4 |
| Exactitude conceptuelle | 15 | 16 | 16 | 16 | 20 | 16.6 |
| Profondeur | 12 | 13 | 14 | 15 | 17 | 14.2 |
| Honnêteté épistémique | 16 | 15 | 17 | 17 | 20 | 17.0 |
| Usage en enseignement | 13 | 14 | 15 | 15 | 16 | 14.6 |

## Ce que disent les jurés

**Méthodologiste** (citable avec réserves, 13.6/20, niveau licence)  
Forces : Le raisonnement est méthodiquement structuré : chaque chapitre pose ses critères de décision (ex. les deux questions-guides pour le périmètre d'audit), applique le principe de non-rétroactivité de manière cohérente sur l'ensemble des artefacts, et distingue rigoureusement les types de traces, de données et de responsabilités sans les confondre.  
Faiblesses : La bibliographie, bien que pertinente, n'est pas mobilisée par des citations in-texte systématiques ; les concepts (pyramide de tests, append-only, OWASP, zero trust) sont utilisés correctement mais rarement ancrés dans une référence précise, ce qui limite la traçabilité académique des affirmations.

**Bibliothécaire universitaire** (citable avec réserves, 14.2/20, niveau master)  
Forces : Ouvrage opérationnel structuré et cohérent, avec des distinctions utiles et des spécifications concrètes sur l’audit, la non-rétroactivité et la restauration.  
Faiblesses : Bibliographie solide mais étroite, presque exclusivement composée d’ouvrages professionnels, sans sources primaires, normes ni citations précises à l’appui des affirmations.

**Professeur de la discipline** (citable avec réserves, 15.5/20, niveau licence)  
Forces : Raisonnement opérationnel net (journal d'audit vs logs vs files, non-rétractabilité, preuve datée vs garantie) adossé à une bibliographie industrielle canonique (Accelerate, SRE, Security Engineering, Kleppmann).  
Faiblesses : Manuel de projet ancré sur Lemoon, sans littérature évaluée par les pairs ni ancrage normatif (OWASP ASVS, ISO 27001/22301, doctrine RGPD) malgré la couverture sécurité, audit et continuité.

**Épistémologue** (citable, 15.65/20, niveau licence)  
Forces : Honnêteté épistémique nette : le livre distingue faits, hypothèses et ouvertures du cadrage, refuse de combler les vides par devis et traite tests et sauvegardes comme des preuves datées et non des garanties.  
Faiblesses : Bibliographie monolithique en ouvrages métier, sans articles, normes ni standards (OWASP, NIST, RGPD) explicitement cités, et raisonner ancré dans un seul cas produit limite la généralisation.

**Pédagogue universitaire** (citable, 18.5/20, niveau master)  
Forces : Excellente articulation entre les principes théoriques (SRE, sécurité, audit) et leur implémentation concrète dans un MVP, avec une honnêteté épistémique remarquable sur les limites du système.  
Faiblesses : L'ancrage fort dans un cas spécifique (Lemoon) et le format 'guide pratique' limitent la généralisation théorique immédiate sans médiation pédagogique.

## Corrections pour une version académique

1. Introduire des citations in-texte (auteur, année, page ou section) reliant chaque concept technique à sa source dans la bibliographie, notamment pour la pyramide de tests (Beck), l'observabilité (Majors et al.) et la matrice de menaces (OWASP). *(Méthodologiste)*
2. Formaliser les critères de décision sous forme de définitions ou de théorèmes pratiques explicites (ex. « Définition 1 : une action est auditable si et seulement si… ») plutôt que de les laisser implicites dans le fil du texte. *(Méthodologiste)*
3. Ajouter une section « limites et validité » en fin d'ouvrage qui récapitule les hypothèses non vérifiées (durée de conservation, juridictions, seuils financiers) et les conditions sous lesquelles les recommandations cessent d'être applicables. *(Méthodologiste)*
4. Ajouter des références normatives et primaires (OWASP ASVS/Top 10, NIST, RGPD/CNIL, ISO 27001) avec des citations paginées dans le texte. *(Bibliothécaire universitaire)*
5. Documenter les hypothèses et résultats de validation par des protocoles reproductibles ou des données observées, notamment pour les sauvegardes, les menaces et les coûts. *(Bibliothécaire universitaire)*
6. Faire réviser le manuscrit par un pair et corriger les coquilles terminologiques (par exemple « anti-brute-force », « filetfilet »), en ajoutant un glossaire et des exercices. *(Bibliothécaire universitaire)*
7. Compléter la bibliographie par les référentiels et textes primaires réellement mobilisés : OWASP ASVS/Top 10, NIST ou ISO 27001/22301, et le cadre RGPD, au lieu de s'en tenir à des ouvrages de gestion trade. *(Professeur de la discipline)*
8. Ajouter des appels de notes avec pagination pour rattacher chaque recommandation (pyramide de tests, immutabilité ledger, RPO/RTO) à une source identifiable, y compris dans les livrables matriciels. *(Professeur de la discipline)*
9. Distinguer explicitement en fin de chapitre ce qui relève du cas Lemoon (hypothèses de cadrage) de ce qui est transférable comme pratique générique, avec une section limites dédiée. *(Professeur de la discipline)*
10. Citer les sources primaires et normatives (OWASP ASVS, textes RGPD, publications DORA/NIST) en regard des garde-fous de sécurité et de protection des données. *(Épistémologue)*
11. Séparer clairement ce qui est pratique éprouvée (références DORA/SRE) de ce qui est opinion de design propre au cadrage Lemoon. *(Épistémologue)*
12. Compléter la bibliographie d'articles ou rapports empiriques sur l'observabilité, l'audit append-only et la résilience pour ancrer les recommandations dans des résultats vérifiables. *(Épistémologue)*
13. Ajouter des encadrés synthétiques reliant explicitement les choix techniques aux concepts académiques sous-jacents (ex: lien entre append-only ledger et théorème CAP ou event sourcing). *(Pédagogue universitaire)*
14. Intégrer une bibliographie annotée justifiant le choix de chaque référence canonique par rapport aux alternatives contemporaines. *(Pédagogue universitaire)*
15. Formaliser davantage la matrice de menaces en adoptant un standard académique ou industriel reconnu (ex: STRIDE, LINDDUN) pour faciliter la comparaison avec la littérature de recherche. *(Pédagogue universitaire)*
