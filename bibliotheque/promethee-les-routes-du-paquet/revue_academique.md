# Fiche académique — Le Paquet n'a pas de carte

Édition : Prométhée  
Note académique : **15.44/20** (rang 23 sur 382)  
Niveau : licence · Discipline : informatique · Dewey : 004  
Verdicts : 1 citable, 4 avec réserves, 0 non académique

## Notes par critère

| Critère | Méthodologiste | Bibliothécaire universitaire | Professeur de la discipline | Épistémologue | Pédagogue universitaire | Moyenne |
|---|---|---|---|---|---|---|
| Rigueur du raisonnement | 16 | 15 | 16 | 17 | 17 | 16.2 |
| Sources et références | 12 | 12 | 14 | 12 | 13 | 12.6 |
| Exactitude conceptuelle | 17 | 16 | 17 | 17 | 17 | 16.8 |
| Profondeur | 15 | 14 | 15 | 16 | 15 | 15.0 |
| Honnêteté épistémique | 15 | 15 | 16 | 18 | 16 | 16.0 |
| Usage en enseignement | 17 | 15 | 17 | 17 | 17 | 16.6 |

## Ce que disent les jurés

**Méthodologiste** (citable avec réserves, 15.25/20, niveau licence)  
Forces : Thèse centrale claire et correcte (acheminement hop-by-hop sans itinéraire global), distinctions méthodologiques nettes entre capacité, débit utile et ressenti, et démonstrations chiffrées vérifiables (surdébit Ethernet, formule de Padhye).  
Faiblesses : Bibliographie figée entre 1975 et 2001, sans RFC ni travaux modernes (CDN, QUIC, BBR), et citation de Padhye et al. (1998) dans le corps absent de la liste des références.

**Bibliothécaire universitaire** (citable avec réserves, 14.45/20, niveau vulgarisation)  
Forces : L'ouvrage expose clairement et généralement avec exactitude le caractère distribué du routage, distingue finement capacité, débit utile et ressenti, et s'appuie sur une bibliographie de classiques réels et pertinents.  
Faiblesses : La bibliographie est ancienne, sans notes ni sources primaires, et quelques raccourcis ou erreurs quantitatives (rendement d'un ACK pur, DNS présenté comme nécessairement lent, répartiteur censé voir chaque octet) limitent la vérifiabilité et la précision.

**Professeur de la discipline** (citable, 15.75/20, niveau licence)  
Forces : Démontage multi-niveaux et quantitatif de la mécanique IP, du premier mètre au câble sous-marin, avec une honnêteté méthodologique remarquable sur ce que chaque mesure ne dit pas.  
Faiblesses : Bibliographie exclusivement antérieure à 2002, sans RFC ni travaux empiriques récents, et quelques images qui dramatisent parfois le propos au détriment de la précision.

**Épistémologue** (citable avec réserves, 15.95/20, niveau licence)  
Forces : Livre remarquable sur le plan épistémique : il distingue explicitement capacité, débit utile et ressenti, présente des tableaux « ce que cela ne dit pas », signale les limites des mesures et hésite honnêtement sur les formules approchées.  
Faiblesses : La bibliographie est entièrement figée avant 2001, sans RFC ni littérature récente, ce qui limite la citabilité sur l'Internet contemporain.

**Pédagogue universitaire** (citable avec réserves, 15.8/20, niveau licence)  
Forces : Distinctions conceptuelles très pédagogiques (capacité/débit utile/ressenti, niveaux de mesure) étayées par des calculs vérifiables sur les en-têtes et une honnêteté constante sur ce que chaque mesure dit et ne dit pas.  
Faiblesses : Bibliographie figée avant 2001, sans RFC ni travaux récents, et incomplète au regard des sources réellement mobilisées dans le texte (p. ex. Padhye et al., 1998).

## Corrections pour une version académique

1. Compléter la bibliographie avec les RFC structurants, Padhye et al. (1998) et des ouvrages post-2005 sur CDN/routing moderne. *(Méthodologiste)*
2. Expliciter les hypothèses et contre-exemples des affirmations fortes (ex. « aucun acteur ne connaît l'itinéraire » : source routing, ECMP, anycast). *(Méthodologiste)*
3. Ajouter une section limites/conditions de validité par chapitre (modèles idéalisés, environnements non couverts). *(Méthodologiste)*
4. Ajouter des notes de bas de page et des sources primaires (RFC 791, 793, 4271, Padhye et al. 1998, études de mesure récentes) avec éditions et pages. *(Bibliothécaire universitaire)*
5. Corriger et expliciter les calculs de débit et de rendement, notamment le cas de l'ACK pur, et nuancer les généralisations sur le DNS, l'anycast et les répartiteurs de charge. *(Bibliothécaire universitaire)*
6. Mettre à jour la bibliographie, corriger les références inexactes (Perlman, 1992 vs 2e édition de 1999) et inclure des travaux postérieurs à 2001 sur BGP, les câbles sous-marins et les centres de données. *(Bibliothécaire universitaire)*
7. Compléter la bibliographie avec des sources primaires (RFC 791, 793, 1035) et des travaux post-2001 sur BGP, CDN, IPv6 et QUIC. *(Professeur de la discipline)*
8. Ajouter des appels de notes pour les données chiffrées et les formules (Padhye 1998, rendements de trames Ethernet) afin d'en permettre la vérification. *(Professeur de la discipline)*
9. Marquer explicitement les analogies (masque, armée, concierge) comme images pédagogiques et non comme descriptions littérales, et nuancer l'affirmation selon laquelle les données dynamiques « n'existent pas avant le clic ». *(Professeur de la discipline)*
10. Ajouter les RFC structurants (IP, TCP, DNS, BGP, HTTP) et une sélection d'ouvrages ou d'articles post-2001 (QUIC, IPv6, contrôle de congestion moderne, CDN). *(Épistémologue)*
11. Ancrer explicitement le périmètre temporel du livre et ce que les sources disponibles couvrent ou non. *(Épistémologue)*
12. Préciser les hypothèses et conditions de validité des approximations (modèle Padhye/Mathis, rendement Ethernet) et clarifier le calcul de rendement sur accusé de réception pur. *(Épistémologue)*
13. Mettre à jour et compléter la bibliographie : RFC de référence, éditions récentes des manuels (post-2001) et travaux de mesure contemporains (CDN, QUIC, BGP, cloud). *(Pédagogue universitaire)*
14. Faire figurer dans la bibliographie toutes les sources effectivement citées dans le texte, notamment Padhye et al. (1998). *(Pédagogue universitaire)*
15. Ajouter une explicitation systématique des limites et du statut des énoncés (faits établis, règles d'ingénieur, approximations), par exemple en fin de chapitre. *(Pédagogue universitaire)*
