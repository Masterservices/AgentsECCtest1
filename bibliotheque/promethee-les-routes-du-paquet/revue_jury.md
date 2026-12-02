# Fiche de correction — Le Paquet n'a pas de carte

Édition : Prométhée  
Note du jury : **15.5/20** (5 jurés) — verdicts : 0 publier, 5 réviser, 0 écarter

## Notes par critère

| Critère | Vérificateur des faits | Critique | Pédagogue | Éditeur grand public | Directeur commercial | Moyenne |
|---|---|---|---|---|---|---|
| Attrait pour le grand public | 16 | 14 | 15 | 14 | 12 | 14.2 |
| Qualité d'écriture et clarté | 16 | 17 | 17 | 16 | 16 | 16.4 |
| Fiabilité et exactitude | 17 | 16 | 18 | 17 | 17 | 17.0 |
| Valeur pour le lecteur | 16 | 16 | 17 | 15 | 13 | 15.4 |
| Originalité | 15 | 14 | 14 | 14 | 14 | 14.2 |
| Effort de révision | 16 | 15 | 16 | 16 | 15 | 15.6 |

## Ce que disent les jurés

**Vérificateur des faits** (reviser, 16.1/20)  
Forces : Un propos limpide et concret, servi par une écriture vivante et une vraie culture des classiques du réseau.  
Faiblesses : Quelques imprécisions techniques (compteurs d'interface, rendement d'un ACK), une bibliographie datée avec une notice Perlman mal datée, et des formules absolues sur le DNS.

**Critique** (reviser, 15.3/20)  
Forces : Démonstration claire et rigoureuse du chemin emergent, avec des calculs de surcharge et de rendement exacts et une didactique qui rend accessible un sujet technique.  
Faiblesses : Bibliographie entièrement antérieure à 2002 malgré des sujets contemporains (TLS, équilibre de charge), citation de Padhye 1998 absente des références, et ton parfois plus orné dans les chapitres tardifs que la sobriété des débuts.

**Pédagogue** (reviser, 16.25/20)  
Forces : L'intuition centrale — le paquet n'a pas de carte — et la distinction en trois niveaux (capacité, débit utile, ressenti) rendent enfin tangibles pour un lecteur non spécialiste des notions habituellement opaques comme la latence ou les tests de vitesse.  
Faiblesses : La densité technique des calculs d'octets et de formules (Padhye, rendement TCP) risque de perdre le grand public, et la bibliographie s'arrête à 2001 alors que le sujet évolue vite.

**Éditeur grand public** (reviser, 15.35/20)  
Forces : L'angle d'ouverture est excellent et tenu — aucun acteur ne connaît l'itinéraire, le paquet n'a pas de carte — et la précision technique est vérifiable jusque dans les chiffres d'encapsulation Ethernet et la formule de Padhye.  
Faiblesses : La densité technique (tables de niveaux de mesure, formules en LaTeX, chapitre 13) dépasse ce que le lecteur grand public enjolive, et une bibliographie entièrement anglo-saxonne datant de 1975-2001 laisse penser que l'état de l'art récent (RFC récentes, CDN, QUIC) n'est pas traité.

**Directeur commercial** (reviser, 14.4/20)  
Forces : Écriture claire et pédagogique autour d'une métaphore forte (le paquet sans carte), avec une précision technique solide et des tableaux qui démystifient les malentendus quotidiens sur le débit.  
Faiblesses : Public visé encore trop technique pour le grand public et bibliographie figée avant 2001, ce qui limite l'utilité pratique perçue et la fraîcheur du propos.

## Révisions à faire

1. Corriger la notice Perlman (titre de 1999 daté 1992) et compléter la bibliographie (Padhye 1998, sources récentes). *(Vérificateur des faits)*
2. Rectifier les passages sur les compteurs d'interface (préambules/IFG) et le rendement d'un ACK. *(Vérificateur des faits)*
3. Nuancer les affirmations absolues sur le DNS et corriger « Un retransmission ». *(Vérificateur des faits)*
4. Actualiser la bibliographie (RFC récentes, sources post-2001) et y intégrer Padhye 1998 *(Critique)*
5. Harmoniser le registre stylistique entre chapitres sobres et chapitres métaphoriques *(Critique)*
6. Relire les transitions et vérifier les renvois internes entre parties *(Critique)*
7. Compléter la bibliographie avec des références post-2001 (HTTP/3, QUIC, CDN contemporains) *(Pédagogue)*
8. Enrichir les digressions chiffrées d'encadrés pédagogiques pour le lecteur non spécialiste *(Pédagogue)*
9. Harmoniser le style plus fleuri des chapitres finaux avec la voix directe de l'introduction *(Pédagogue)*
10. Moderniser et alléger la bibliographie : ajouter des références récentes et des sources primaires (RFC, mesures publiques type RIPE Atlas), et expliciter les quelques 25 ans sans ouvrage. *(Éditeur grand public)*
11. Harmoniser la voix : le chapitre 20 empile les métaphores littéraires (masque, concierge, forges) là où l'introduction et le chapitre 13 restent plus nets ; réduire ces images et alléger les passages les plus denses pour le lecteur non spécialiste. *(Éditeur grand public)*
12. Faciliter l'accès grand public : renvoyer les formules et les détails d'encapsulation en encadrés ou notes, et ajouter des points de repère concrets (exemples chiffrés du quotidien) en ouverture de chaque partie. *(Éditeur grand public)*
13. Actualiser la bibliographie avec des sources post-2001 (CDN, QUIC, BGP moderne, cloud). *(Directeur commercial)*
14. Renforcer les applications pratiques et les repères concrets pour élargir au lecteur non spécialiste. *(Directeur commercial)*
15. Harmoniser le registre narratif entre l'introduction, les chapitres centraux et la fin. *(Directeur commercial)*
