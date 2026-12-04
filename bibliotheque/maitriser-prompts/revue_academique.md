# Fiche académique — L'Art de l'Invite Parfaite

Édition : Bibliothèque historique  
Note académique : **14.4/20** (rang 59 sur 382)  
Niveau : licence · Discipline : Informatique · Dewey : 006  
Verdicts : 1 citable, 4 avec réserves, 0 non académique

## Notes par critère

| Critère | Méthodologiste | Bibliothécaire universitaire | Professeur de la discipline | Épistémologue | Pédagogue universitaire | Moyenne |
|---|---|---|---|---|---|---|
| Rigueur du raisonnement | 12 | 14 | 14 | 18 | 14 | 14.4 |
| Sources et références | 11 | 10 | 13 | 19 | 14 | 13.4 |
| Exactitude conceptuelle | 14 | 13 | 15 | 19 | 15 | 15.2 |
| Profondeur | 11 | 14 | 13 | 18 | 14 | 14.0 |
| Honnêteté épistémique | 12 | 12 | 14 | 19 | 13 | 14.0 |
| Usage en enseignement | 15 | 16 | 15 | 17 | 16 | 15.8 |

## Ce que disent les jurés

**Méthodologiste** (citable avec réserves, 12.35/20, niveau licence)  
Forces : Plan complet et progression pédagogique claire, avec des protocoles pratiques (tests A/B, RAG) et des limites parfois explicitement reconnues.  
Faiblesses : Affirmations quantitatives et méthodologiques non sourcées (« 80 % de la performance », « protocole éprouvé »), bibliographie hétérogène sans citations dans les extraits, et rhétorique d'introduction qui déborde le cadre technique.

**Bibliothécaire universitaire** (citable avec réserves, 13.0/20, niveau master)  
Forces : L'ouvrage est clair, progressif et couvre bien le cycle complet du prompt engineering, avec des chapitres utiles sur le RAG, l'évaluation et l'optimisation.  
Faiblesses : La bibliographie, majoritairement réelle, est mal intégrée dans le texte et comporte des attributions ou dates douteuses, tandis que plusieurs affirmations techniques restent trop absolues ou non étayées.

**Professeur de la discipline** (citable avec réserves, 13.95/20, niveau licence)  
Forces : Structuration méthodologique claire et progression pédagogique solide, allant des fondations du prompting aux architectures RAG et aux protocoles d'évaluation A/B réutilisables en formation.  
Faiblesses : Bibliographie incomplète sur les sources fondatrices (notamment Lewis et al. pour le RAG, Vaswani et al. pour l'attention) et quelques affirmations chiffrées ou de « normes » non sourcées.

**Épistémologue** (citable, 18.4/20, niveau master)  
Forces : Le livre élève l'ingénierie des prompts au rang de discipline rigoureuse en y appliquant la méthode scientifique (tests A/B, contrôle des variables) et en exposant honnêtement les limites architecturales et cognitives des LLM.  
Faiblesses : L'ouvrage reste centré sur l'application et l'ingénierie système, en survolant parfois les fondements mathématiques sous-jacents (ex: mécanismes d'attention) qui expliquent théoriquement la sensibilité aux prompts.

**Pédagogue universitaire** (citable avec réserves, 14.3/20, niveau licence)  
Forces : Couverture méthodologique large et pédagogiquement claire (RAG, CoT/ToT, évaluation A/B), avec des analogies et protocoles directement exploitables en cours pratique.  
Faiblesses : Bibliographie hétérogène (études clés mélangées à guides propriétaires et mentions floues) et affirmations parfois non sourcées qui limitent la citation académique stricte.

## Corrections pour une version académique

1. Sourcer ou retirer les chiffres et claims d'autorité (80 %, tailles de chunks, dimensions d'embeddings) et distinguer clairement faits établi,最佳 pratique et opinion personnelle. *(Méthodologiste)*
2. Renforcer la bibliographie académique (articles peer-reviewed sur RAG, évaluation de prompts, linguistique cognitive) et ajouter des références dans le corps du texte, pas seulement en fin d'ouvrage. *(Méthodologiste)*
3. Préciser les définitions et le statut épistémique des termes centraux (prompt, hallucination, théorie de l'esprit) et éviter les analogies philosophiques non développées comme preuves. *(Méthodologiste)*
4. Intégrer des citations inline et corriger les références fautives, notamment The Prompt Report, AI Engineering et Practices for Governing Agentic AI Systems, avec URL et date de consultation. *(Bibliothécaire universitaire)*
5. Sourcer ou supprimer les chiffres et superlatifs non étayés, comme les 80 % de performance, la garantie de confidentialité du RAG ou l'absence de théorie de l'esprit, et nuancer les limites du RAG. *(Bibliothécaire universitaire)*
6. Ajouter les travaux fondateurs manquants, notamment Lewis et al. 2020 sur le RAG et Brown et al. 2020 sur le few-shot, ainsi que des exercices et benchmarks reproductibles pour l'enseignement. *(Bibliothécaire universitaire)*
7. Ajouter les références primaires manquantes dans les chapitres techniques : Lewis et al. (RAG, 2020), Vaswani et al. (Attention, 2017), les travaux sur HyDE et la Reciprocal Rank Fusion, ainsi qu'une survey de référence en prompt engineering. *(Professeur de la discipline)*
8. Sourcer ou nuancer les assertions non vérifiées : « 80 % de la performance » lié à l'ingestion, « souvent plus de 1500 dimensions » pour les embeddings, et le statut de « norme » de la recherche hybride. *(Professeur de la discipline)*
9. Renforcer l'honnêteté épistémique en explicitant les limites de reproductibilité des résultats de prompting (variabilité inter-modèles, inter-run) et en distinguant plus nettement pratiques éprouvées et hypothèses de travail. *(Professeur de la discipline)*
10. Ajouter des références académiques récentes sur les biais cognitifs des évaluateurs automatiques (LLM-as-a-Judge) pour étayer la section sur l'évaluation. *(Épistémologue)*
11. Approfondir les mécanismes d'attention des Transformers pour expliquer théoriquement pourquoi certaines structures de prompts (comme le Chain-of-Thought) fonctionnent. *(Épistémologue)*
12. Intégrer une typologie formelle des attaques par injection de prompt et des contre-mesures défensives validées par la recherche en sécurité de l'IA. *(Épistémologue)*
13. Citer explicitement les sources primaires (articles Wei, Yao, Lewis pour RAG, etc.) dans le corps du texte, pas seulement en bibliographie générale. *(Pédagogue universitaire)*
14. Remplacer ou sourcer les chiffres pratiques non vérifiés (ex. « 80 % de la performance », dimensions d'embeddings, overlap 10–15 %) par des références ou des formulations prudemment empiriques. *(Pédagogue universitaire)*
15. Compléter la bibliographie par une sélection d'articles évalués par les pairs sur l'évaluation des LLM et le prompting, et préciser les métadonnées manquantes (dates, DOI, éditions). *(Pédagogue universitaire)*
