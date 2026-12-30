# Fiche de correction — Lemoon : Le Cœur Social et Médiatique

Édition : Lemoon app  
Note du jury : **13.6/20** (5 jurés) — verdicts : 0 publier, 4 réviser, 1 écarter

## Notes par critère

| Critère | Vérificateur des faits | Critique | Pédagogue | Éditeur grand public | Directeur commercial | Moyenne |
|---|---|---|---|---|---|---|
| Attrait pour le grand public | 11 | 6 | 14 | 5 | 10 | 9.2 |
| Qualité d'écriture et clarté | 16 | 15 | 17 | 16 | 14 | 15.6 |
| Fiabilité et exactitude | 15 | 17 | 19 | 17 | 16 | 16.8 |
| Valeur pour le lecteur | 13 | 15 | 18 | 13 | 14 | 14.6 |
| Originalité | 11 | 11 | 16 | 11 | 11 | 12.0 |
| Effort de révision | 15 | 16 | 12 | 17 | 13 | 14.6 |

## Ce que disent les jurés

**Vérificateur des faits** (reviser, 13.45/20)  
Forces : La prose est claire et pédagogique, la bibliographie est réelle et pertinente, et les hypothèses de coût sont explicitées avec des calculs reproductibles.  
Faiblesses : Le sujet reste très technique pour le grand public, avec quelques coquilles, anglicismes et affirmations trop absolues sur les caches multi-CDN ou le plan de contrôle unique.

**Critique** (reviser, 12.9/20)  
Forces : Le livre offre des grilles de décision structurées, des hypothèses coûteuses clairement étiquetées et une modélisation chiffrée exacte, portée par une voix technique honnête et pédagogique.  
Faiblesses : Le contenu reste très spécialisé (infra, CDN, pipelines) avec un attrait limité pour le grand public, et laisse subsister des coquilles ainsi qu'un mélange irrégulier de français et d'anglais technique.

**Pédagogue** (reviser, 15.95/20)  
Forces : Rigueur technique exceptionnelle et pédagogie concrète sur l'architecture vidéo, avec une honnêteté intellectuelle rare concernant les compromis coûts/performance.  
Faiblesses : Le format actuel ressemble davantage à un document de cadrage interne ou à une spécification technique qu'à un livre destiné au grand public curieux de tech.

**Éditeur grand public** (ecarter, 12.65/20)  
Forces : Écriture claire et structurée, grilles de décision pragmatiques et honnêteté notable sur les hypothèses chiffrées et les limites du cadrage.  
Faiblesses : Ouvrage d'ingénierie très spécialisé (transcodage, CDN, pipelines) dont le périmètre et le jargon excluent le lecteur ordinaire malgré une accroche mode/réseaux sociaux.

**Directeur commercial** (reviser, 12.95/20)  
Forces : Cadre de décision technique rigoureux et honnête (grilles de choix CDN, budgets de latence et modèles de coûts étiquetés comme hypothèses), avec une structure claire et une bibliographie solide.  
Faiblesses : Public trop étroit et positionnement fragile : c'est le dossier d'architecture d'un produit unique (Lemoon), lu comme une note interne, qui affronte des classiques du system design déjà cités dans sa propre bibliographie.

## Révisions à faire

1. Corriger les coquilles et anglicismes (se decoded, charnième, cycle de vivent, playlist maître, prixunitaire). *(Vérificateur des faits)*
2. Nuancer les affirmations techniques non étayées, notamment les caches multi-CDN « convergents » et la vue démarrée comme « premier événement fiable ». *(Vérificateur des faits)*
3. Sourcer ou étiqueter comme hypothèses les chiffres d'usage et la promesse du Fashion Scan. *(Vérificateur des faits)*
4. Corriger les coquilles et harmoniser le français et l'anglais technique (typos, termes, tableaux). *(Critique)*
5. Réécrire l'introduction pour élargir l'accès au-delà des lecteurs spécialisés en systèmes. *(Critique)*
6. Uniformiser la terminologie des KPI et des tableaux de décision entre les chapitres. *(Critique)*
7. Transformer les références au 'document de cadrage' en études de cas narratives pour rendre le texte autonome et moins administratif. *(Pédagogue)*
8. Adoucir la densité technique des extraits (YAML, Mermaid) par des analogies visuelles accessibles aux non-spécialistes du streaming. *(Pédagogue)*
9. Clarifier dès l'introduction le niveau de prérequis techniques attendu pour éviter de perdre le lecteur généraliste. *(Pédagogue)*
10. Rendre l'accroche et les enjeux compréhensibles sans prérequis d'architecture logicielle *(Éditeur grand public)*
11. Réduire le jargon technique et les diagrammes spécialisés pour élargir le lectorat *(Éditeur grand public)*
12. Détacher le propos du seul cas Lemoon pour donner une portée plus générale *(Éditeur grand public)*
13. Réécrire l'appareil éditorial pour un lecteur externe : supprimer les références au « document de cadrage » et l'« instruction pour l'agent IA ». *(Directeur commercial)*
14. Repositionner le livre au-delà de Lemoon (manuel de référence feed vidéo/CDN) avec une promesse commerciale explicite face aux ouvrages concurrents. *(Directeur commercial)*
15. Vérifier et sourcer les chiffres et affirmations restantes avant publication. *(Directeur commercial)*
