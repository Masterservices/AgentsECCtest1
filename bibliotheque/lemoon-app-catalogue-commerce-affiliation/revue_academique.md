# Fiche académique — Du Feed à la Commande

Édition : Lemoon app  
Note académique : **14.31/20** (rang 62 sur 382)  
Niveau : master · Discipline : systèmes d'information · Dewey : 005  
Verdicts : 1 citable, 4 avec réserves, 0 non académique

## Notes par critère

| Critère | Méthodologiste | Bibliothécaire universitaire | Professeur de la discipline | Épistémologue | Pédagogue universitaire | Moyenne |
|---|---|---|---|---|---|---|
| Rigueur du raisonnement | 15 | 14 | 14 | 15 | 18 | 15.2 |
| Sources et références | 11 | 8 | 9 | 11 | 17 | 11.2 |
| Exactitude conceptuelle | 16 | 14 | 14 | 16 | 19 | 15.8 |
| Profondeur | 13 | 12 | 11 | 13 | 16 | 13.0 |
| Honnêteté épistémique | 18 | 15 | 15 | 17 | 20 | 17.0 |
| Usage en enseignement | 15 | 14 | 12 | 14 | 18 | 14.6 |

## Ce que disent les jurés

**Méthodologiste** (citable avec réserves, 14.4/20, niveau master)  
Forces : Honnêteté épistémique remarquable et méthode exécutable qui distingue explicitement faits du cadrage, hypothèses de grille et décisions humaines résiduelles.  
Faiblesses : Bibliographie exclusivement pratique, sans ancrage académique, empirique ou normatif (PCI-DSS, littérature sur l'attribution), et raisonnements plus déclaratifs que démontrés.

**Bibliothécaire universitaire** (citable avec réserves, 12.6/20, niveau master)  
Forces : L'ouvrage propose une démarche structurée, prudente et réutilisable, avec des grilles de décision, des états explicites et une nette distinction entre propositions techniques et décisions humaines.  
Faiblesses : La bibliographie reste générale et presque exclusivement composée de classiques du génie logiciel, sans sources primaires sur le paiement, la conformité, l'attribution ou la fraude, ni validation empirique des choix proposés.

**Professeur de la discipline** (citable avec réserves, 12.45/20, niveau licence)  
Forces : Cadres de décision méthodiques (grille PSP, machine à états, tuple d'attribution) et honnêteté épistémique rare — le livre distingue explicitement ce qu'il tranche, ce qu'il laisse ouvert et ce qu'il ne garantit pas.  
Faiblesses : Bibliographie exclusivement technique et pratique (12 ouvrages logiciels), sans aucune source académique, réglementaire (PCI-DSS, PSD2) ni littérature sur l'attribution affiliation ou le commerce électronique, ce qui affaiblit la portée citable au-delà du cas Lemoon.

**Épistémologue** (citable avec réserves, 14.2/20, niveau master)  
Forces : Honnêteté épistémique remarquable : le livre distingue explicitement les décisions techniques des choix humains, marque les incertitudes (grille notée « en_attente_de_decision_humaine », poids présentés comme « pas une vérité universelle ») et refuse les engagements prématurés tout en fournissant des cadres actionnables.  
Faiblesses : Bibliographie limitée à douze ouvrages de praticiens sans aucune source académique ou empirique, et cadrage strictement spécifique à Lemoon qui limite la généralisabilité et la citabilité en recherche.

**Pédagogue universitaire** (citable, 17.9/20, niveau master)  
Forces : Excellente application pédagogique des principes d'architecture logicielle (DDD, Clean Architecture) à un cas concret de e-commerce vidéo, avec une honnêteté épistémique remarquable sur les limites du MVP et la responsabilité humaine.  
Faiblesses : L'ancrage fort dans le contexte spécifique de Lemoon et l'absence de littérature académique récente (post-2018) en font un ouvrage plus professionnel que théorique, limitant sa portée universelle.

## Corrections pour une version académique

1. Ajouter des références académiques et empiriques (articles sur l'attribution marketing, la fraude d'affiliation, la conception des systèmes de paiement) et ancrer les affirmations techniques aux normes citées (PCI-DSS, RGPD). *(Méthodologiste)*
2. Intégrer dans le texte des citations précises (auteur, année, page) aux ouvrages déjà listés, pour que chaque affirmation architecturale soit vérifiable. *(Méthodologiste)*
3. Expliciter les hypothèses de la grille de décision (sensibilité aux poids, cas limites, contre-exemples) et montrer comment elle échoue ou se biaise selon les contextes de marché. *(Méthodologiste)*
4. Ajouter des références primaires et normatives (PCI DSS, DSP2/SCA, RGPD/CNIL, droit de la consommation, TVA, documentation des prestataires de paiement) et citer chaque affirmation réglementaire. *(Bibliothécaire universitaire)*
5. Étayer les choix d'architecture par des prototypes mesurés, des études de cas ou des retours d'expérience, en explicitant les hypothèses de volume, de coût et de charge. *(Bibliothécaire universitaire)*
6. Préciser les limites du modèle d'attribution : tous les identifiants ne sont pas indissociables, et les règles d'attribution ou d'anti-fraude doivent être illustrées par des exemples testables et des cas limites. *(Bibliothécaire universitaire)*
7. Enrichir la bibliographie avec des références académiques et normatives : littérature sur l'attribution en affiliation, standards PCI-DSS/PSD2, travaux sur les machines à états et la modélisation des flux e-commerce. *(Professeur de la discipline)*
8. Citer explicitement les sources à l'intérieur du texte (références croisées aux chapitres et aux ouvrages) et distinguer les affirmations vérifiables des hypothèses de conception propres à Lemoon. *(Professeur de la discipline)*
9. Approfondir les dimensions juridique et financière (retours, rapprochement, anti-fraude) avec des sources à jour plutôt que des principes génériques de génie logiciel. *(Professeur de la discipline)*
10. Enrichir la bibliographie avec des sources académiques et empiriques (études sur l'attribution multicanale, littérature sur les systèmes de paiement et les marketplaces, recherches en e-commerce) pour ancrer les recommandations dans un socle scientifique vérifiable. *(Épistémologue)*
11. Ajouter une section limites qui discute explicitement ce que le livre ne couvre pas : conformité juridique par pays, études utilisateurs, benchmarks de performance réels, hypothèses non testées sur les taux de conversion et d'attribution. *(Épistémologue)*
12. Situer les choix architecturaux dans un paysage plus large via des comparaisons avec des architectures documentées ou des études de cas publiées, afin de dépasser le cadre spécifique à Lemoon. *(Épistémologue)*
13. Intégrer des références académiques ou techniques post-2020 sur les architectures event-driven et le tracking privacy-first pour actualiser le cadre théorique. *(Pédagogue universitaire)*
14. Généraliser les modèles de données et les grilles de décision présentés pour les rendre applicables au-delà du seul écosystème Lemoon. *(Pédagogue universitaire)*
15. Ajouter une section méthodologique explicite sur la validation empirique des choix architecturaux proposés (benchmarks, retours d'expérience comparés). *(Pédagogue universitaire)*
