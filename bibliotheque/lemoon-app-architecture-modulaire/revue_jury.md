# Fiche de correction — Le vêtement comme système

Édition : Lemoon app  
Note du jury : **12.5/20** (5 jurés) — verdicts : 0 publier, 4 réviser, 1 écarter

## Notes par critère

| Critère | Vérificateur des faits | Critique | Pédagogue | Éditeur grand public | Directeur commercial | Moyenne |
|---|---|---|---|---|---|---|
| Attrait pour le grand public | 12 | 6 | 7 | 6 | 6 | 7.4 |
| Qualité d'écriture et clarté | 13 | 14 | 15 | 13 | 15 | 14.0 |
| Fiabilité et exactitude | 12 | 17 | 17 | 15 | 16 | 15.4 |
| Valeur pour le lecteur | 15 | 15 | 15 | 11 | 14 | 14.0 |
| Originalité | 14 | 12 | 13 | 11 | 13 | 12.6 |
| Effort de révision | 13 | 14 | 15 | 13 | 15 | 14.0 |

## Ce que disent les jurés

**Vérificateur des faits** (reviser, 12.95/20)  
Forces : Le livre propose un cadrage concret et original du vêtement comme système, avec des livrables actionnables (modules.md, events.yaml, script de validation) et une bibliographie classique exacte.  
Faiblesses : Le fond est parfois approximatif — extrait YAML invalide, machine à états des restrictions linéaire à tort, renvois de chapitres erronés et attribution trop large de l'acyclicité au DDD/hexagonal — et la forme reste fragile (coquilles, anglicismes).

**Critique** (reviser, 12.55/20)  
Forces : Structure limpide en cinq parties, délivrables concrets et analogies efficaces (tour de contrôle vs télécommande) qui rendent l'architecture modulaire vraiment actionnable.  
Faiblesses : Public ultra-niche d'architectes logiciels, prose dense en jargon technique et défauts de relecture (anglicismes, coquilles, espacement) qui cassent la tenue du texte.

**Pédagogue** (reviser, 13.2/20)  
Forces : Une pédagogie concrète qui transforme l'architecture logicielle en livrables exécutables, en contrats écrits et en décisions traçables que le lecteur technique saura appliquer.  
Faiblesses : Public très technique et cas d'usage unique qui limitent fortement l'attrait pour le grand public, avec quelques défauts de langue et de mise en forme dans les extraits.

**Éditeur grand public** (ecarter, 11.15/20)  
Forces : Structuration limpide et pédagogique, avec une méthode d'architecture modulaire concrète, des livrables exécutables et une bibliographie de référence solide.  
Faiblesses : Ouvrage ultra-spécialisé sur un projet propriétaire unique (Lemoon), saturé de jargon technique (bus d'événements, acyclicité, YAML) qui exclut le lecteur ordinaire et dont le champ d'application est trop étroit pour le grand public.

**Directeur commercial** (reviser, 12.6/20)  
Forces : Une méthode d'architecture modulaire rigoureuse, outillée par des livrables concrets (modules.md, events.yaml, script de validation) et appuyée sur une bibliographie de référence parfaitement maîtrisée.  
Faiblesses : Public d'architectes logiciels très étroit, cas adossé à la plateforme propriétaire Lemoon et en concurrence directe avec les ouvrages canoniques cités en bibliographie, ce qui limite fortement le potentiel de vente auprès du grand public.

## Révisions à faire

1. Corriger et tester l'extrait dependencies.yaml (clé content manquante, indentation, doublons). *(Vérificateur des faits)*
2. Reprendre la machine à états des restrictions et auditer tous les renvois de chapitres. *(Vérificateur des faits)*
3. Faire une passe de réécriture française et corriger l'attribution de la règle d'acyclicité. *(Vérificateur des faits)*
4. Relire intégralement pour corriger coquilles, espaces avant tirets et anglicismes (flawed, manuale, Python,Java) *(Critique)*
5. Réécrire l'accroche pour élargir l'attrait au-delà des développeurs du projet Lemoon *(Critique)*
6. Vérifier et harmoniser les références croisées entre chapitres (chapitre 15/16 cités avant d'être atteints) *(Critique)*
7. Corriger les coquilles et anglicismes (« manuale », « flawed ») et relire la mise en forme des blocs Mermaid et YAML. *(Pédagogue)*
8. Faciliter l'entrée des non-initiés : glossaire des concepts DDD et renvois plus explicites entre chapitres. *(Pédagogue)*
9. Vérifier les renvois inter-chapitres et l'alignement du sous-titre « 24 étapes » avec le plan réellement livré. *(Pédagogue)*
10. Corriger les incohérences de renvois entre chapitres (le ch. 13 renvoie au ch. 15 comme déjà lu) et les coquilles de l'introduction (« imaginede », « —-il »). *(Éditeur grand public)*
11. Alléger le vocabulaire non défini à la première occurrence et remplacer les anglicismes (« fondamentalement flawed ») pour rendre le propos accessible hors métier. *(Éditeur grand public)*
12. Ajouter une part d'explicitation du contexte métier (mode, fabrication, plateformes de contenu) qui justifie le cas Lemoon au-delà de la seule audience d'architectes logiciels. *(Éditeur grand public)*
13. Généraliser le cas Lemoon en méthodes réutilisables pour élargir le lectorat au-delà d'un seul projet. *(Directeur commercial)*
14. Corriger coquilles et anglicismes (« imaginede », « fondamentalement flawed », tirets mal placés). *(Directeur commercial)*
15. Vérifier la syntaxe des blocs Mermaid/YAML et la cohérence des renvois entre chapitres. *(Directeur commercial)*
