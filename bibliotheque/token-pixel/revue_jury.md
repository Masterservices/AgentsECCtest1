# Fiche de correction — Du Token au Pixel : Transformer un Grand Modèle de Langage en Générateur d'Images

Édition : Bibliothèque historique  
Note du jury : **13.7/20** (5 jurés) — verdicts : 0 publier, 5 réviser, 0 écarter

## Notes par critère

| Critère | Vérificateur des faits | Critique | Pédagogue | Éditeur grand public | Directeur commercial | Moyenne |
|---|---|---|---|---|---|---|
| Attrait pour le grand public | 15 | 6 | 11 | 14 | 12 | 11.6 |
| Qualité d'écriture et clarté | 16 | 15 | 15 | 14 | 15 | 15.0 |
| Fiabilité et exactitude | 11 | 15 | 14 | 15 | 15 | 14.0 |
| Valeur pour le lecteur | 17 | 16 | 16 | 17 | 17 | 16.6 |
| Originalité | 14 | 13 | 14 | 16 | 15 | 14.4 |
| Effort de révision | 12 | 13 | 13 | 10 | 13 | 12.2 |

## Ce que disent les jurés

**Vérificateur des faits** (reviser, 14.1/20)  
Forces : Plan très structuré, progression pédagogique claire et sujets techniques bien choisis, avec un bon équilibre entre théorie et protocoles pratiques.  
Faiblesses : Erreur factuelle sur DALL·E 1 (pas de second réseau de diffusion 1024×1024) et affirmations quantitatives ou explicatives insuffisamment sourcées, avec une bibliographie trop générale et incomplète sur les travaux fondateurs de tokenisation visuelle.

**Critique** (reviser, 12.4/20)  
Forces : Structure pédagogique claire et explications techniques précises, illustrées d'exemples concrets et d'une métaphore efficace (forêt/arbres/feuilles).  
Faiblesses : Audience très spécialisée qui limite l'attrait pour le grand public, avec des passages tronqués et des affirmations chiffrées insuffisamment sourcées.

**Pédagogue** (reviser, 13.55/20)  
Forces : Parcours pédagogique clair et systématique du token à l'image, avec une valeur pratique élevée pour ingénieurs et chercheurs grâce aux protocoles, métriques et cas d'adaptation de LLM.  
Faiblesses : Lectorat très technique qui limite l'attrait pour le grand public, résultats chiffrés et certaines références insuffisamment cités ou normalisés, et relecture à consolider.

**Éditeur grand public** (reviser, 14.25/20)  
Forces : Traité systématique et rare du pont LLM→image, avec protocoles pratiques, limites assumées et bibliographie solide.  
Faiblesses : Public très spécialisé, lecture dense, certaines affirmations numériques sans source et quelques formulations à reprendre.

**Directeur commercial** (reviser, 14.25/20)  
Forces : Traitement systématique et pratique d'un sujet porteur (LLM → génération d'images) avec protocoles exploitables pour une audience technique engagée  
Faiblesses : Cible très spécialisée et champs en évolution rapide, ce qui limite le grand public et la durée de vie commerciale, avec une relecture encore insuffisante

## Révisions à faire

1. Corriger la description de DALL·E 1 et distinguer clairement DALL·E 1, DALL·E 2 et les cascades de diffusion. *(Vérificateur des faits)*
2. Sourcer ou nuancer les chiffres avancés (gain PSNR du RQ-VAE) et les explications d’artefacts comme la postérisation. *(Vérificateur des faits)*
3. Compléter la bibliographie avec VQ-VAE, VQGAN, MaskGIT, MAR, Parti et normaliser les références. *(Vérificateur des faits)*
4. Compléter et relire les sections tronquées (chapitres 13 et 20) *(Critique)*
5. Sourcer les données chiffrées (ex. gains PSNR, coûts d'attention) *(Critique)*
6. Assouplir le style pour élargir l'accessibilité au-delà des spécialistes *(Critique)*
7. Ajouter des citations précises pour les résultats chiffrés (ex. gains PSNR RQ-VAE, coûts en tokens) et fiabiliser la bibliographie (références du type « document technique associé » à normaliser). *(Pédagogue)*
8. Relire et corriger l'ensemble du texte (mesure de relecture faible) et harmoniser structure, notation et terminologie. *(Pédagogue)*
9. Faciliter l'accès au grand public : résumer les points clés par chapitre et expliciter le lectorat visé dès l'introduction. *(Pédagogue)*
10. Sourcer ou nuancer les chiffres précis (PSNR, tailles de codebooks). *(Éditeur grand public)*
11. Alléger le style et aérer les paragraphes techniques pour le grand public. *(Éditeur grand public)*
12. Relire la fin du chapitre 20 et vérifier la complétude des citations clés. *(Éditeur grand public)*
13. Relire et fiabiliser les chiffres et références techniques (ex. gains PSNR, entrées bibliographiques vagues) *(Directeur commercial)*
14. Rééquilibrer pour élargir l'accès : glossaire, résumés de chapitre et ancrage marché plus explicite *(Directeur commercial)*
15. Mettre à jour et documenter précisément les protocoles pour réduire le risque d'obsolescence rapide *(Directeur commercial)*
