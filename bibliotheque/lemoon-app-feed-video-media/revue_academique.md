# Fiche académique — Lemoon : Le Cœur Social et Médiatique

Édition : Lemoon app  
Note académique : **14.16/20** (rang 67 sur 382)  
Niveau : master · Discipline : informatique · Dewey : 005  
Verdicts : 0 citable, 5 avec réserves, 0 non académique

## Notes par critère

| Critère | Méthodologiste | Bibliothécaire universitaire | Professeur de la discipline | Épistémologue | Pédagogue universitaire | Moyenne |
|---|---|---|---|---|---|---|
| Rigueur du raisonnement | 13 | 15 | 16 | 14 | 15 | 14.6 |
| Sources et références | 12 | 12 | 14 | 10 | 13 | 12.2 |
| Exactitude conceptuelle | 15 | 15 | 16 | 15 | 15 | 15.2 |
| Profondeur | 12 | 13 | 15 | 13 | 14 | 13.4 |
| Honnêteté épistémique | 16 | 16 | 17 | 15 | 16 | 16.0 |
| Usage en enseignement | 13 | 14 | 15 | 14 | 15 | 14.2 |

## Ce que disent les jurés

**Méthodologiste** (citable avec réserves, 13.35/20, niveau licence)  
Forces : L'honnêteté épistémique est remarquable : les hypothèses sont étiquetées comme non contractuelles, les limites de chaque option sont exposées sans survente, et l'auteur distingue soigneusement les niveaux de mesure (vue servie, démarrée, qualifiée, complétion) avec une rigueur définitionnelle peu courante dans la littérature d'architecture.  
Faiblesses : Le texte reste fondamentalement un document de conception propre à un projet unique (Lemoon), ce qui limite la généralisabilité ; l'introduction adopte un registre promotionnel (« vision radicale », « pont technologique ») qui affaiblit la posture analytique, et les références bibliographiques, bien pertinentes, ne sont pas mobilisées par des citations internes vérifiables.

**Bibliothécaire universitaire** (citable avec réserves, 14.1/20, niveau master)  
Forces : Le raisonnement est structuré, prudent et explicite sur ses hypothèses, avec des références toutes réelles et pertinentes en ingénierie logicielle.  
Faiblesses : La bibliographie reste courte et exclusivement composée d'ouvrages de praticiens, sans sources primaires ni données empiriques, et les chiffres avancés sont purement illustratifs.

**Professeur de la discipline** (citable avec réserves, 15.45/20, niveau master)  
Forces : Honnêteté épistémique remarquable : hypothèses explicitement étiquetées non contractuelles, calculs vérifiables, refus de trancher à la place de l'équipe et distinctions soignées entre vue servie, vue démarrée et vue qualifiée.  
Faiblesses : Bibliographie courte et entièrement secondaire pour l'ampleur annoncée, cadre produit Lemoon trop spécifique et section « instruction pour l'agent IA » incompatible avec un statut d'ouvrage académique.

**Épistémologue** (citable avec réserves, 13.35/20, niveau master)  
Forces : Distingue clairement hypothèses de modélisation, recommandations et arbitrages encore ouverts, avec des grilles de décision explicites et une honnêteté notable sur les limites du multi-CDN et des métriques d'engagement.  
Faiblesses : Bibliographie courte, surtout industrielle, sans sources académiques ni standards cités, et introduction au ton promotionnel qui présente une vision sans preuve d'usage ni de mesure.

**Pédagogue universitaire** (citable avec réserves, 14.55/20, niveau licence)  
Forces : Le livre fait preuve d'une honnêteté épistémique rare dans l'ingénierie pratique : hypothèses de coût explicitement étiquetées comme non contractuelles, distinctions soignées entre ce que dit le cadrage et ce qu'il ne dit pas, méfiance justifiée envers les formules rhétoriques non sourcées, et grilles de décision (mono- vs multi-CDN) qui raisonnent sur les classes de pannes plutôt que sur des slogans.  
Faiblesses : La bibliographie, bien choisie (Kleppmann, Grigorik, Nygard…), n'est jamais mobilisée dans le corps du texte : aucun renvoi, aucune discussion de positions antérieures, ce qui empêche de vérifier l'ancrage des affirmations et limite la citabilité académique.

## Corrections pour une version académique

1. Remplacer le ton promotionnel de l'introduction par une problématisation technique explicite : formuler les contraintes, les arbitrages et les critères de succès avant d'exposer la vision produit. *(Méthodologiste)*
2. Ajouter des références internes précises (RFC 8216 pour HLS, RFC 2616/9110 pour les en-têtes de cache, articles ACM/IEEE sur les stratégies Multi-CDN) afin d'ancrer les choix techniques dans la littérature plutôt que dans la seule expérience projet. *(Méthodologiste)*
3. Généraliser les grilles de décision (CDN, pipeline, analytics) en les détachant du cas Lemoon : ajouter une section « conditions de validité » et une discussion des contre-exemples où les recommandations ne tiennent pas, pour transformer un récit de projet en un outil réutilisable en cours. *(Méthodologiste)*
4. Étayer les modèles de coût et de latence par des mesures réelles ou des benchmarks sourcés, avec méthodologie documentée. *(Bibliothécaire universitaire)*
5. Intégrer des sources primaires (spécifications HLS/DASH, RFC, articles académiques) et citer explicitement les références dans le texte. *(Bibliothécaire universitaire)*
6. Corriger les coquilles récurrentes et faire relire/valider le manuscrit par des pairs avant diffusion. *(Bibliothécaire universitaire)*
7. Ajouter des sources primaires : spécifications HLS/DASH, RFC pertinentes, publications d'ingénierie (Google, Netflix, Akamai) sur le streaming et le multi-CDN. *(Professeur de la discipline)*
8. Détacher le propos du cas Lemoon ou ajouter une couche d'abstraction générique pour en faire un référentiel de génie logiciel réutilisable en cours. *(Professeur de la discipline)*
9. Supprimer ou reprendre la partie « instruction pour l'agent IA », qui relève d'un artefact opérationnel et non d'une contribution académique. *(Professeur de la discipline)*
10. Compléter la bibliographie par des standards (HLS/DASH, RFC pertinentes) et des sources académiques sur le streaming, les systèmes distribués et la mesure d'engagement. *(Épistémologue)*
11. Adoucir le discours promotionnel de l'introduction et étayer les affirmations sur le comportement utilisateur et la valeur produit par des données, des études ou des références. *(Épistémologue)*
12. Marquer plus explicitement le statut des recommandations d'architecture (heuristiques d'expérience vs résultats validés) afin de ne pas les faire passer pour des faits établis. *(Épistémologue)*
13. Ajouter des renvoi­ments bibliographiques en note ou en fin de chapitre pour ancrer chaque affirmation technique (coûts d'egress, comportement des CDN, métriques de complétion) dans ses sources. *(Pédagogue universitaire)*
14. Compléter la bibliographie avec des références primaires sur la qualité perçue vidéo et le streaming (travaux ACM/IEEE sur QoE, dash.js/HLS specs) pour sortir du seul corpus d'ouvrages pratiques. *(Pédagogue universitaire)*
15. Isoler plus nettement les parties génériques et réutilisables (pagination, transcodage, CDN, analytics) du récit produit Lemoon, afin de faciliter une extraction en extraits d'enseignement. *(Pédagogue universitaire)*
