# Fiche de correction — Lemoon, du flux au schéma

Édition : Lemoon app  
Note du jury : **12.3/20** (5 jurés) — verdicts : 0 publier, 3 réviser, 2 écarter

## Notes par critère

| Critère | Vérificateur des faits | Critique | Pédagogue | Éditeur grand public | Directeur commercial | Moyenne |
|---|---|---|---|---|---|---|
| Attrait pour le grand public | 12 | 7 | 7 | 3 | 6 | 7.0 |
| Qualité d'écriture et clarté | 13 | 13 | 15 | 15 | 14 | 14.0 |
| Fiabilité et exactitude | 15 | 17 | 17 | 17 | 17 | 16.6 |
| Valeur pour le lecteur | 16 | 13 | 14 | 8 | 13 | 12.8 |
| Originalité | 9 | 10 | 11 | 9 | 11 | 10.0 |
| Effort de révision | 15 | 15 | 15 | 15 | 15 | 15.0 |

## Ce que disent les jurés

**Vérificateur des faits** (reviser, 13.5/20)  
Forces : Le plan est cohérent, le périmètre MVP est bien borné et les références classiques sont globalement exactes.  
Faiblesses : La relecture est perfectible (coquille « orderedée », phrase anglaise non traduite) et plusieurs affirmations techniques ou renvois au cadrage restent insuffisamment sourcés ou vérifiables.

**Critique** (reviser, 12.3/20)  
Forces : Structure claire en cinq parties, ton direct et honnête sur les limites (juridiques, périmètre MVP), bibliographie solide et raisonnement technique traçable.  
Faiblesses : Public très niche et dépendance forte au cadrage interne Lemoon, avec coquilles et passages entièrement en anglais au milieu du texte français.

**Pédagogue** (reviser, 12.85/20)  
Forces : Méthode très concrète et traçable qui livre au lecteur des artefacts exécutables (schémas, OpenAPI, CI) pour construire un MVP sans figer le produit.  
Faiblesses : Ancrage trop spécifique au projet Lemoon et technique pointue, ce qui limite l'attrait et la portée pratique pour le grand public.

**Éditeur grand public** (ecarter, 10.75/20)  
Forces : Ouvrage technique clair, structuré et sourcé, avec une méthode rigoureuse de conception d'MVP social-commerce.  
Faiblesses : Très faible attrait pour le lecteur ordinaire : contenu ultra spécialisé, ton de documentation de projet interne, peu d'enjeux humains ou d'histoire.

**Directeur commercial** (ecarter, 12.3/20)  
Forces : Socle technique rigoureux, cadrage respecté, contrats OpenAPI et pratiques de sécurité solides, bibliographie de référence.  
Faiblesses : Public très niche adossé au seul projet Lemoon, concurrence directe avec les ouvrages classiques qu'il cite, attrait faible pour le grand public et quelques maladresses de langue.

## Révisions à faire

1. Corriger la langue, les coquilles et traduire la phrase anglaise du chapitre 13. *(Vérificateur des faits)*
2. Sourcer précisément les renvois au cadrage, les RFC OAuth/OpenAPI et les choix de dialecte SQL. *(Vérificateur des faits)*
3. Faire valider le contrat OpenAPI et les affirmations juridiques par des experts avant publication. *(Vérificateur des faits)*
4. Corriger les fautes (ex. « orderedée ») et traduire les phrases anglaises isolées *(Critique)*
5. Alléger les blocs YAML/README pour recentrer sur l'analyse plutôt que le listing *(Critique)*
6. Détacher les références au cadrage §23/livres suivants pour élargir le lecteur hors équipe projet *(Critique)*
7. Dédier le cas Lemoon en exemple transposable pour élargir le lecteur *(Pédagogue)*
8. Alléger le jargon et harmoniser français/anglais technique *(Pédagogue)*
9. Renforcer les points de décision humaine et les limites du socle *(Pédagogue)*
10. Réécrire pour un public élargi en racontant les choix et les écueils du projet *(Éditeur grand public)*
11. Alléger les blocs YAML et les spécifications brutes au profit d'exemples commentés *(Éditeur grand public)*
12. Ajouter des cas concrets, erreurs évitées et retours d'expérience accessibles *(Éditeur grand public)*
13. Généraliser le positionnement au-delà du projet Lemoon pour élargir le lectorat *(Directeur commercial)*
14. Corriger anglicismes et coquilles (« orderedée », phrases en anglais) *(Directeur commercial)*
15. Vérifier l'exécution et la mise en forme des blocs YAML et scripts *(Directeur commercial)*
