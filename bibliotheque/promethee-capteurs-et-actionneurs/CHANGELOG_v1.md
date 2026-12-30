# Version rectifiée (v1) — Le Corps Électrique

La version 0 reste intacte (`chapitres_v0/` et le PDF d'origine). La v1 (`chapitres_v1/`, PDF suffixé `-v1`) applique
des retouches ciblées proposées par un rédacteur et acceptées par un vérificateur d'un autre modèle.

**8 retouches appliquées** sur 30 remarques des jurys.

## Retouches appliquées

### Chapitre 1 — R1 (grand public, Directeur commercial)
Remarque : Alléger les passages trop lyriques de l'introduction et harmoniser le ton entre chapitres pour un rendu homogène prêt pour le grand public.  
Rédaction : qwen-3.7-max-thinking · vérification : xiaomi-mimo-2.6

> Avant : Pour un modulateur d'ordre $L$, le rapport signal-sur-bruit croît d'environ $(6L+3)$ dB par

> Après : Pour un modulateur d'ordre $L$, le rapport signal-sur-bruit croît d'environ $(6L+3)$ dB par doublement de la fréquence d'échantillonnage, ce qui explique la faveur de cette architecture pour les signaux lents et précis.  Pour filer l'analogie du corps électrique, où les capteurs tiennent lieu de sens et la commande de réflexe, nous venons de décrire la physiologie de la perception ; cette image est utile mais limitée, car elle isole la mesure de son environnement. Le chapitre 2 s'attachera justement à ce qui brouille ces sens artificiels : les perturbations, les dérives thermiques et les couplages parasites qui rappellent que tout signal naît dans un monde physique imparfait.

### Chapitre 13 — R1 (grand public, Directeur commercial)
Remarque : Alléger les passages trop lyriques de l'introduction et harmoniser le ton entre chapitres pour un rendu homogène prêt pour le grand public.  
Rédaction : deepseek-v4.1-flash · vérification : qwen-3.7-max

> Avant : C’est ce passage — de l’intention à l’exigence — que ce chapitre cherche à rendre intelligible.

> Ajout : Pour filer l’analogie du « corps électrique » sans la durcir, on peut voir dans les capteurs les sens du système et dans la commande son réflexe. Image utile mais limitée : un corps ne se réduit pas à ses organes, et un asservissement ne se réduit pas à ses signaux. Elle accompagne ici l’entrée dans le chapitre : après la fragilité de l’action à l’aveugle, nous verrons comment le retour transforme une intention en exigence.

### Chapitre 13 — R16 (académique, Pédagogue universitaire)
Remarque : Bordurer chaque chapitre d'hypothèses et de limites explicites (modèles LTI, hypothèses du filtre de Kalman, approximations non linéaires) et ajouter des exercices corrigés pour l'usage en cours.  
Rédaction : deepseek-v4.1-flash · vérification : qwen-3.7-max

> Avant : Le schéma bloc est le langage dans lequel ces idées se dessinent.

> Après : L’analyse par fonction de transfert, pôles et zéros qui suit suppose un système linéaire à temps invariant (LTI) et l’hypothèse de petits signaux ; hors de ce cadre, elle ne vaut que localement. Le schéma bloc est le langage dans lequel ces idées se dessinent.

### Chapitre 13 — R16 (académique, Pédagogue universitaire)
Remarque : Bordurer chaque chapitre d'hypothèses et de limites explicites (modèles LTI, hypothèses du filtre de Kalman, approximations non linéaires) et ajouter des exercices corrigés pour l'usage en cours.  
Rédaction : deepseek-v4.1-flash · vérification : qwen-3.7-max

> Avant : L’histoire de la commande commence par une machine à vapeur.

> Après : Les repères historiques rassemblés ici, de Ktesibios à Watt, sont illustratifs et non exhaustifs. L’un des épisodes majeurs de cette histoire concerne la machine à vapeur.

### Chapitre 14 — R16 (académique, Pédagogue universitaire)
Remarque : Bordurer chaque chapitre d'hypothèses et de limites explicites (modèles LTI, hypothèses du filtre de Kalman, approximations non linéaires) et ajouter des exercices corrigés pour l'usage en cours.  
Rédaction : qwen-3.7-max-thinking · vérification : xiaomi-mimo-2.6

> Avant : Leur interprétation physique est directe : la marge de gain indique de combien on peut multiplier uniformément le gain avant d'atteindre l'oscillation entretenue ; la marge de phase indique le retard de phase supplémentaire que la boucle peut encaisser au franchissement de gain.

> Après : Leur interprétation physique est directe : pour un procédé stable en boucle ouverte, la marge de gain indique de combien on peut multiplier uniformément le gain avant d'atteindre l'oscillation entretenue ; la marge de phase indique le retard de phase supplémentaire que la boucle peut encaisser au franchissement de gain.

### Chapitre 14 — R16 (académique, Pédagogue universitaire)
Remarque : Bordurer chaque chapitre d'hypothèses et de limites explicites (modèles LTI, hypothèses du filtre de Kalman, approximations non linéaires) et ajouter des exercices corrigés pour l'usage en cours.  
Rédaction : qwen-3.7-max-thinking · vérification : xiaomi-mimo-2.6 (corrigée par le vérificateur)

> Avant : Un zéro ajouté près des pôles dominants augmente le dépassement ; un pôle supplémentaire ajoute du retard et ralentit la montée.

> Ajout : Il convient par ailleurs de distinguer la sous-oscillation initiale (réponse inverse) due à un zéro dans le demi-plan droit, qui n'est qu'un phénomène transitoire, de l'instabilité de l'inverse d'un tel procédé, qui interdit l'inversion exacte du modèle.

### Chapitre 20 — R16 (académique, Pédagogue universitaire)
Remarque : Bordurer chaque chapitre d'hypothèses et de limites explicites (modèles LTI, hypothèses du filtre de Kalman, approximations non linéaires) et ajouter des exercices corrigés pour l'usage en cours.  
Rédaction : qwen-3.7-max-thinking · vérification : xiaomi-mimo-2.6

> Avant : Il doit absorber les variations de volume, dissiper la chaleur (l'huile chauffe de 1 à 2 °C par tranche de 100 bar de perte de charge), et laisser les bulles d'air s'échapper.

> Après : Il doit absorber les variations de volume, dissiper la chaleur (l'huile s'échauffe de $\Delta T = \Delta p/(\rho \cdot c_p) \approx 6$ °C pour 100 bar de perte de charge, avec $\rho \approx 870\ \mathrm{kg/m^3}$ et $c_p \approx 2\,000\ \mathrm{J \cdot kg^{-1} \cdot K^{-1}}$ pour une huile minérale type), et laisser les bulles d'air s'échapper.

### Chapitre 20 — R16 (académique, Pédagogue universitaire)
Remarque : Bordurer chaque chapitre d'hypothèses et de limites explicites (modèles LTI, hypothèses du filtre de Kalman, approximations non linéaires) et ajouter des exercices corrigés pour l'usage en cours.  
Rédaction : qwen-3.7-max-thinking · vérification : xiaomi-mimo-2.6 (corrigée par le vérificateur)

> Avant : Un réservoir bien dimensionné fait 3 à 5 fois le débit de la pompe.

> Après : Un réservoir bien dimensionné a un volume, en litres, égal à 3 à 5 fois le débit de la pompe exprimé en litres par minute.

## Remarques reportées ou non appliquées

- R1-3 () :  — **reportée** : La demande d'actualisation générale de la bibliographie (éditions récentes, sources francophones, références post-2015) exige des recherches documentaires nouvelles. Or la règle interdit d'inventer toute référence non explicitement fournie (auteur + année + titre exact) par le jury. Les seules références explicitement nommées (normes IEC 61508, ISO 13849, ISO 10218, ISO 12100, ISO 13482) sont traitées dans la remarque R16-12. Le complément bibliographique est donc reporté à une v2 avec recherche dédiée.
- R1-4 : doublon de R1-1
- R1-5 () :  — **reportée** : Rééquilibrer le ratio équations/exemples sur l'ensemble des parties I et III modifierait la structure pédagogique du livre et son public cible (ingénierie). Cela dépasse la retouche ciblée autorisée pour la v1 et contredit la règle « ne pas bouleverser le livre ».
- R1-7 : doublon de R1-1
- R1-8 : doublon de R1-3
- R1-9 () :  — **reportée** : Ajouter des exercices et cas d'étude chiffrés à chaque grande partie constitue un ajout structurel massif (24 chapitres × exercices) qui modifie la nature de l'ouvrage et dépasse la retouche ciblée. De plus, la validation numérique des formules avancées demandée par le jury académique nécessiterait un travail de vérification indépendant.
- R1-10 : doublon de R1-1
- R1-11 : doublon de R1-5
- R1-12 : doublon de R1-3
- R1-13 : doublon de R1-1
- R1-14 () :  — **reportée** : Le positionnement commercial, les benchmarks face à des ouvrages concurrents et la justification d'achat relèvent de la stratégie éditoriale et marketing, non d'une rectification de contenu. Ajouter des comparaisons avec des livres concurrents introduirait des références externes non contrôlées par la règle « n'inventer aucune référence ».
- R1-15 : doublon de R1-1
- R16-3 () :  — **reportée** : La demande combine des appels de citation paginés (nécessite un accès aux ouvrages physiques et des recherches nouvelles), l'ajout d'exercices corrigés avec validation numérique (modification structurelle, cf. R1-9) et le sourçage de chiffres par des fiches constructeur (recherche nouvelle). Seule la partie « normes explicitement nommées » est applicable et est traitée dans R16-12.
- R16-4 : doublon de R1-3
- R16-5 : doublon de R16-2
- R16-6 () :  — **reportée** : Sourcer chaque valeur numérique (rendements, pressions, bandes passantes) par des fiches techniques ou ouvrages spécialisés exige des recherches documentaires nouvelles. Le jury ne fournit ni auteur, ni année, ni titre exact pour ces sources ; la règle interdit d'inventer une référence. Reporté à une v2 avec recherche dédiée.
- R16-7 : doublon de R1-3
- R16-8 : doublon de R16-6
- R16-9 : doublon de R1-6
- R16-10 : doublon de R1-3
- R16-11 : doublon de R1-6
- R16-13 : doublon de R1-3
- R16-14 : doublon de R16-6
- R16-15 : doublon de R16-2
- R1-6 (chap. 13) (chapitre 1) : non traitée par le rédacteur : Le texte du chapitre 13 n'a pas été fourni dans le prompt, rendant impossible l'ajout ou la révision d'un paragraphe de transition en ouverture de ce chapitre.
- R1-1 (chapitre 6) : non traitée par le rédacteur : Les chaînes exactes « la photons » et « dévance » ne figurent pas dans le chapitre 6 fourni ; aucune ancre exacte ne permet donc de les corriger sans invention. Le chapitre 20 n’est pas fourni : l’homogénéisation des unités du réservoir (litres, m³, bar) ne peut pas êt
- R16-2 (chapitre 9) : rejetée par le vérificateur : vérification impossible : xiaomi-mimo-2.6 : pas de réponse
- R16-2 (chapitre 9) : non traitée par le rédacteur : La partie de la consigne concernant le chapitre 13 (§ 13.5 et § 13.6) n'a pas été traitée car le texte source fourni ne contient que le chapitre 9. De plus, le § 9.5 du texte fourni ne mentionnant pas le théorème de la valeur finale, la phrase a été intégrée en ouvertu
- R1-2 (chapitre 13) : rejetée par le vérificateur : La retouche introduit une redondance et une incohérence structurelle. Le texte original présente d'abord le cas idéal (H=1) pour établir l'équation fondatrice, puis généralise explicitement à H≠1 trois paragraphes plus bas (« Dans la pratique, on compare rarement r à y 
- R1-2 (chapitre 13) : non traitée par le rédacteur : Le volet §16.1/§16.3 n’a pas été traité : le chapitre 16 n’est pas fourni, et une retouche hors du chapitre 13 sortirait du périmètre demandé. Le volet §13.2 est traité ci-dessus.
- R1-6 (chapitre 13) : non traitée par le rédacteur : La transition de fin de chap. 1 n’a pas été traitée : le chapitre 1 n’est pas fourni. La transition d’ouverture du chap. 13 est traitée ci-dessus.
- R16-2 (chapitre 13) : non traitée par le rédacteur : L’encadré du §9.4 et le rappel sur le §9.5 n’ont pas été traités : le chapitre 9 n’est pas fourni. Les volets §13.5 et §13.6 sont traités ci-dessus.
- R16-1 (chapitre 14) : non traitée par le rédacteur : Les consignes (c) et (d) concernent le chapitre 20 (échauffement de l'huile et dimensionnement du réservoir), qui n'est pas fourni dans le texte source. Elles ne peuvent donc pas être appliquées.
- R1-2 (chapitre 16) : non traitée par le rédacteur : La consigne ne peut pas être appliquée dans le chapitre 16 fourni : le § 13.2 n’y figure pas, et les § 16.1 et 16.3 n’évoquent pas de commande par modèle inverse ni de terme α = 1/P. Ajouter ces éléments créerait un passage hors plan et sans ancre ciblée, ce qui contre
- R1-1 (chapitre 20) : non traitée par le rédacteur : Les corrections « la photons » → « les photons » et « dévance » → « devance » concernent le chapitre 6 (télémétrie laser), qui n'a pas été fourni dans la demande : elles ne peuvent être appliquées ici. La partie de R1-1 relative à l'homogénéisation des unités du réserv
- R16-12 (chapitre 22) : rejetée par le vérificateur : La retouche introduit deux nouvelles références (ISO 10218 et ISO 13482) qui ne sont pas nommées explicitement dans la consigne du jury, ce qui viole la règle absolue interdisant l'ajout de références non citées. De plus, cette phrase est redondante avec le paragraphe p
