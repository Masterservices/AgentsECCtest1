# Fiche de correction — Du Feed à la Commande

Édition : Lemoon app  
Note du jury : **12.8/20** (5 jurés) — verdicts : 0 publier, 3 réviser, 2 écarter

## Notes par critère

| Critère | Vérificateur des faits | Critique | Pédagogue | Éditeur grand public | Directeur commercial | Moyenne |
|---|---|---|---|---|---|---|
| Attrait pour le grand public | 12 | 11 | 11 | 5 | 6 | 9.0 |
| Qualité d'écriture et clarté | 15 | 15 | 15 | 17 | 14 | 15.2 |
| Fiabilité et exactitude | 16 | 17 | 17 | 18 | 13 | 16.2 |
| Valeur pour le lecteur | 16 | 15 | 16 | 14 | 11 | 14.4 |
| Originalité | 11 | 9 | 11 | 11 | 7 | 9.8 |
| Effort de révision | 15 | 14 | 15 | 10 | 8 | 12.4 |

## Ce que disent les jurés

**Vérificateur des faits** (reviser, 14.2/20)  
Forces : Une architecture concrète, prudente et bien ordonnée, appuyée sur une bibliographie réelle et sans promesses invérifiables.  
Faiblesses : Ouvrage très technique et parfois répétitif, avec quelques coquilles et des généralisations à préciser sur le stateless, la conformité et le paiement.

**Critique** (reviser, 13.65/20)  
Forces : Structure en quatre parties limpide, transitions solides et approche pragmatique qui transforme un cadrage produit en décisions d'architecture traçables et réversibles.  
Faiblesses : Cible très spécialisée (équipe fondatrice et développeurs du seul projet Lemoon), avec un appui presque exclusif sur le document de cadrage interne et peu de retours d'expérience externes ou de références empiriques.

**Pédagogue** (reviser, 14.15/20)  
Forces : Le livre transforme un cadrage produit en architecture concrète et exécutable, avec des grilles, des machines à états et des règles d'attribution directement utilisables par une équipe qui construit une chaîne vidéo-vers-achat.  
Faiblesses : Le propos reste très adossé au cas Lemoon et à des patrons classiques (DDD, adaptateurs PSP, états de commande), ce qui limite l'attrait pour un grand public et l'originalité, avec en plus quelques négligences de relecture (espaces manquants, coquille « lasession »).

**Éditeur grand public** (ecarter, 12.1/20)  
Forces : La rigueur technique, la clarté de l'architecture et la qualité pédagogique des extraits sont remarquables pour un public spécialisé.  
Faiblesses : Le sujet est beaucoup trop pointu et centré sur le cas interne d'une seule startup pour capter l'intérêt du grand public.

**Directeur commercial** (ecarter, 9.75/20)  
Forces : Structure méthodique et exhaustivement cadrée, avec des artefacts concrets (grilles, états, identifiants) qui en font un manuel opérationnel interne solide pour une équipe produit.  
Faiblesses : Public grand public inexistant : le livre est une documentation d'architecture fermée sur une seule application (Lemoon), sans nom de prestataire ni cas d'usage généralisable, ce qui limite drastiquement le marché, la différenciation et le potentiel de ventes.

## Révisions à faire

1. Corriger les coquilles et harmoniser la typographie, notamment au chapitre 20. *(Vérificateur des faits)*
2. Ajouter des cas chiffrés ou anonymisés pour ancrer les décisions dans le réel. *(Vérificateur des faits)*
3. Préciser les limites juridiques, fiscales et PCI par pays avec les vérifications à mener. *(Vérificateur des faits)*
4. Corriger les coquilles et défauts de rendu (« lasession », « seulementREST ») et relire l'ensemble à la recherche de glissements typographiques. *(Critique)*
5. Désolidariser le texte de l'instance Lemoon : ajouter des exemples génériques et des cas concrets de projets comparables pour élargir l'audience au-delà des initiés. *(Critique)*
6. Appuyer les choix normatifs (grilles de notation, règles d'attribution) sur des sources ou retours d'expérience cités, pas seulement sur le document de cadrage interne. *(Critique)*
7. Relire et corriger les coquilles et espaces manquants (ex. « n'est pas seulementREST », « lasession ») pour retoucher la mise en page et les extraits de code YAML/texte *(Pédagogue)*
8. Dédier un chapitre ou des encadrés à des cas génériques et transposables hors Lemoon, pour élargir l'audience au-delà de l'équipe fondatrice *(Pédagogue)*
9. Actualiser et sourcer la partie paiement/conformité (PCI, rétrofacturation, mentions juridiques) avec des références récentes et vérifiables *(Pédagogue)*
10. Généraliser le propos pour en faire un guide de l'architecture social-commerce applicable à n'importe quel projet. *(Éditeur grand public)*
11. Gommer les références au document de cadrage interne de Lemoon pour adopter une posture d'expert universelle. *(Éditeur grand public)*
12. Illustrer les concepts techniques avec des exemples tirés de plateformes grand public connues (TikTok Shop, Instagram). *(Éditeur grand public)*
13. Élargir le cadrage pour en faire un guide générique du commerce vidéo-vers-achat, applicable à n'importe quelle plateforme, pas seulement Lemoon *(Directeur commercial)*
14. Supprimer le ton de note interne (auto-promotion du document de cadrage, statuts 'en_attente_de_decision_humaine') et ajouter des cas concrets chiffrés *(Directeur commercial)*
15. Désigner des prestataires, benchmarks et chiffres de marché pour remplacer les catégories abstraites et asseoir l'expertise vérifiable *(Directeur commercial)*
