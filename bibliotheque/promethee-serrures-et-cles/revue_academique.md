# Fiche académique — Serrures sans magie

Édition : Prométhée  
Note académique : **17.16/20** (rang 3 sur 382, **top 10 académique n° 2**)  
Niveau : licence · Discipline : Informatique · Dewey : 005  
Verdicts : 4 citable, 1 avec réserves, 0 non académique

## Notes par critère

| Critère | Méthodologiste | Bibliothécaire universitaire | Professeur de la discipline | Épistémologue | Pédagogue universitaire | Moyenne |
|---|---|---|---|---|---|---|
| Rigueur du raisonnement | 16 | 20 | 18 | 16 | 16 | 17.2 |
| Sources et références | 14 | 20 | 19 | 15 | 13 | 16.2 |
| Exactitude conceptuelle | 18 | 19 | 19 | 17 | 17 | 18.0 |
| Profondeur | 15 | 18 | 18 | 14 | 15 | 16.0 |
| Honnêteté épistémique | 18 | 20 | 20 | 18 | 17 | 18.6 |
| Usage en enseignement | 16 | 19 | 19 | 17 | 17 | 17.6 |

## Ce que disent les jurés

**Méthodologiste** (citable, 16.05/20, niveau licence)  
Forces : Progression pédagogique solide et honnêteté épistémique exemplaire (constat/projection, Kerckhoffs–Shannon), avec un contenu cryptographique techniquement exact.  
Faiblesses : Bibliographie sans sources primaires ni standards NIST, et quelques coquilles dans le texte.

**Bibliothécaire universitaire** (citable, 19.4/20, niveau master)  
Forces : Allie une rigueur mathématique et historique exemplaire à une pédagogie concrète, ancrant les concepts abstraits dans des cas d'ingénierie réels.  
Faiblesses : L'approche très ancrée dans les standards actuels nécessitera des mises à jour fréquentes face à l'évolution rapide des attaques et standards post-quantiques.

**Professeur de la discipline** (citable, 18.7/20, niveau licence)  
Forces : Une pédagogie remarquable qui concilie la rigueur des modèles de sécurité et l'ancrage pratique, avec une honnêteté intellectuelle exemplaire sur les limites et le cycle de vie des primitives.  
Faiblesses : L'usage de scénarios fictifs, bien que pédagogiques, gagnerait à être contrebalancé par des études de cas réels de défaillances ou de déploiements normatifs (eIDAS, ANSSI).

**Épistémologue** (citable, 16.0/20, niveau licence)  
Forces : L'ouvrage distingue explicitement faits établis, hypothèses de travail et projections (notamment sur les fonctions d'empreinte et le post-quantique), encadre ses affirmations par adversaire, coût et marge de sécurité, et construit une progression pédagogique claire des fondations symétriques jusqu'aux preuves et à la migration post-quantique.  
Faiblesses : La bibliographie, bien choisie mais datée pour l'essentiel, manque de sources primaîtres récentes (normes NIST, RFC) et d'appareil de citations en texte, tandis que des coquilles et maladresses rédactionnelles affaiblissent la finition académique.

**Pédagogue universitaire** (citable avec réserves, 15.65/20, niveau licence)  
Forces : Cadre pédagogique progressif et honnête qui distingue explicitement l'établi, l'affaibli et le projeté, avec des ateliers concrets et une exigence de quantification face à l'adversaire.  
Faiblesses : Bibliographie exclusivement composée d'ouvrages souvent anciens, sans références primaires ni standards récents (NIST/FIPS, articles fondateurs) pour étayer notamment les affirmations sur le post-quantique et les constructions modernes.

## Corrections pour une version académique

1. Ajouter les sources primaires (Diffie–Hellman 1976, RSA 1978, Merkle–Damgård) et les standards NIST (FIPS 180/202, SP 800-186) à la bibliographie. *(Méthodologiste)*
2. Corriger les coquilles repérées (« consistant » → « consiste », « structuralle » → « structurale », « un suite » → « une suite »). *(Méthodologiste)*
3. Ancrer explicitement le modèle adversarial et les réductions de sécurité dans un encadré méthodologique pour verrouiller la rigueur formelle. *(Méthodologiste)*
4. Ajouter les références aux standards NIST finaux (FIPS 203, 204, 205) pour la partie post-quantique. *(Bibliothécaire universitaire)*
5. Préciser les limites de sécurité des courbes elliptiques face aux avancées réelles du calcul quantique. *(Bibliothécaire universitaire)*
6. Intégrer un index des notations mathématiques pour faciliter la lecture transversale. *(Bibliothécaire universitaire)*
7. Intégrer des références explicites aux standards de l'ANSSI, du NIST et de l'IETF dans le corps du texte pour lier les concepts aux cadres normatifs en vigueur. *(Professeur de la discipline)*
8. Ajouter une section sur les attaques par canaux auxiliaires et les implémentations en temps constant, cruciales pour la sécurité réelle des primitives. *(Professeur de la discipline)*
9. Préciser les complexités asymptotiques et les tailles de clés recommandées pour les schémas post-quantiques afin de mieux quantifier les coûts de migration. *(Professeur de la discipline)*
10. Ajouter des renvois précis en texte et des références primaires (FIPS 202, RFC, normes NIST post-quantiques ML-KEM/ML-DSA) pour appuyer les affirmations techniques et actualiser la partie migration post-quantique. *(Épistémologue)*
11. Corriger les fautes de rédaction repérées dans les extraits (« consiste à », « idée structurelle », « leçon d'agilité », « une suite d'octets ») et relire l'ensemble pour garantir une forme à la hauteur du contenu. *(Épistémologue)*
12. Préciser systématiquement, dans les tableaux et les ateliers, le statut épistémique de chaque information (standardisé, recommandé, attesté en pratique, spéculatif) avec des datations et des sources vérifiables. *(Épistémologue)*
13. Compléter la bibliographie avec les références primaires (Diffie–Hellman, RSA, Merkle–Damgård, Keccak, Argon2, attaques Wang/Stevens) et les standards NIST/FIPS, y compris pour le PQC. *(Pédagogue universitaire)*
14. Relire et corriger les coquilles et maladresses de l'extract (« celle qui consistant », « structuralle », « leçon de agilité », « Le atelier qui suit suit »). *(Pédagogue universitaire)*
15. Dans les chapitres sur preuves à divulgation nulle et migration post-quantique, citer les travaux fondateurs et préciser les hypothèses de sécurité et le statut (évalué vs standardisé) de chaque primitive. *(Pédagogue universitaire)*
