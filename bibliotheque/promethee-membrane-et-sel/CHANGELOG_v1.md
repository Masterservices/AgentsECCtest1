# Version rectifiée (v1) — Membrane et sel

La version 0 reste intacte (`chapitres_v0/` et le PDF d'origine). La v1 (`chapitres_v1/`, PDF suffixé `-v1`) applique
des retouches ciblées proposées par un rédacteur et acceptées par un vérificateur d'un autre modèle.

**24 retouches appliquées** sur 30 remarques des jurys.

## Retouches appliquées

### Chapitre 3 — R16 (académique, Pédagogue universitaire)
Remarque : Distinguer systématiquement dans le texte les valeurs constructeur, les hypothèses de calcul et les données de littérature, avec références chiffrées à l'appui.  
Rédaction : qwen-3.7-max-thinking · vérification : xiaomi-mimo-2.6 (corrigée par le vérificateur)

> Avant : où l'on a utilisé le fait que \(c_w^{\text{eau}} V_w \approx 1\). Le flux \(J_w\) est ici un flux volumique, en m·s⁻¹.

> Après : où l'on a utilisé le fait que \(c_w^{\text{eau}} V_w \approx 1\). Le cas limite est simple : si \(\Delta P = \Delta \pi\), alors \(J_w = 0\) — la pression appliquée ne fait que compenser la pression osmotique. Le flux \(J_w\) est ici un flux volumique, en m·s⁻¹.

### Chapitre 3 — R16 (académique, Pédagogue universitaire)
Remarque : Distinguer systématiquement dans le texte les valeurs constructeur, les hypothèses de calcul et les données de littérature, avec références chiffrées à l'appui.  
Rédaction : qwen-3.7-max-thinking · vérification : xiaomi-mimo-2.6 (corrigée par le vérificateur)

> Avant : avec \(B\) en m·s⁻¹. Ici encore, deux facteurs se multiplient.

> Après : avec \(B\) en m·s⁻¹. Écrite avec la concentration que la membrane voit réellement à son interface — notée \(c_{\text{interface}}\) —, l'équation devient \(J_s = B\,(c_{\text{interface}} - c_p)\), avec les concentrations en kg·m⁻³ et \(J_s\) en kg·m⁻²·s⁻¹ ; elle se réduit à \(B\,(c_f - c_p)\) quand la polarisation de concentration est négligeable. Cas limite : si \(B \to 0\), alors \(J_s \to 0\). Ici encore, deux facteurs se multiplient.

### Chapitre 3 — R16 (académique, Pédagogue universitaire)
Remarque : Distinguer systématiquement dans le texte les valeurs constructeur, les hypothèses de calcul et les données de littérature, avec références chiffrées à l'appui.  
Rédaction : qwen-3.7-max-thinking · vérification : xiaomi-mimo-2.6

> Avant : Ce sont des ordres de grandeur, pas des garanties : la valeur dépend de la température, du compactage, du pH et de la salinité.

> Ajout : Deux équations résument dès lors tout ce qui précède. La première, $J_w = A\,(\Delta P - \Delta \pi)$, avec $A$ en L·m⁻²·h⁻¹·bar⁻¹ et $J_w$ en L·m⁻²·h⁻¹ — d'où le LMH —, ne dépend que de la pression nette : si $\Delta P = \Delta \pi$, alors $J_w = 0$, et un $A$ très élevé ne produit alors rien. La seconde, $J_s = B\,(c_m - c_p)$, avec $B$ en m/s, les concentrations en kg·m⁻³ et $J_s$ en kg·m⁻²·s⁻¹, donne le cas limite symétrique : si $B \to 0$, alors $J_s \to 0$, quel que soit l'écart de concentration. Dans le tableau ci-dessus, $c_f$ tient lieu de $c_m$ — les deux se confondent quand la polarisation de concentration est négligeable.

### Chapitre 5 — R16 (académique, Pédagogue universitaire)
Remarque : Distinguer systématiquement dans le texte les valeurs constructeur, les hypothèses de calcul et les données de littérature, avec références chiffrées à l'appui.  
Rédaction : qwen-3.7-max-thinking · vérification : xiaomi-mimo-2.6

> Avant : On définit le **taux de conversion** $Y = Q_p/Q_f$ et le **rejet observé** $R = 1 - C_p/C_f$.

> Après : On définit le **taux de conversion** $Y = Q_p/Q_f$ et le **rejet observé** $R = 1 - C_p/C_f$, sans dimension et compris entre $0$ et $1$. On peut aussi écrire $C_p \approx J_s/J_w$ ; cette approximation diverge quand $J_w \to 0$ et doit alors céder la place au bilan de matière.

### Chapitre 11 — R1 (grand public, Directeur commercial)
Remarque : Corriger les coquilles et espacements (« une.frontière », « grandeurhydraulique », « Structures »)  
Rédaction : qwen-3.7-max-thinking · vérification : xiaomi-mimo-2.6

> Avant : où la concentration polarization élève la concentration locale

> Après : où la polarisation de concentration élève la concentration locale

### Chapitre 11 — R1 (grand public, Directeur commercial)
Remarque : Corriger les coquilles et espacements (« une.frontière », « grandeurhydraulique », « Structures »)  
Rédaction : qwen-3.7-max-thinking · vérification : xiaomi-mimo-2.6

> Avant : surfaces de nucleation déjà présentes

> Après : surfaces de nucléation déjà présentes

### Chapitre 11 — R1 (grand public, Directeur commercial)
Remarque : Corriger les coquilles et espacements (« une.frontière », « grandeurhydraulique », « Structures »)  
Rédaction : qwen-3.7-max-thinking · vérification : xiaomi-mimo-2.6

> Avant : Pourquoi une euprsaturée ne forme-t-elle pas

> Après : Pourquoi une eau sursaturée ne forme-t-elle pas

### Chapitre 11 — R1 (grand public, Directeur commercial)
Remarque : Corriger les coquilles et espacements (« une.frontière », « grandeurhydraulique », « Structures »)  
Rédaction : qwen-3.7-max-thinking · vérification : xiaomi-mimo-2.6

> Avant : une soustraction mental.

> Après : une soustraction mentale.

### Chapitre 11 — R1 (grand public, Directeur commercial)
Remarque : Corriger les coquilles et espacements (« une.frontière », « grandeurhydraulique », « Structures »)  
Rédaction : qwen-3.7-max-thinking · vérification : xiaomi-mimo-2.6

> Avant : un pH comprise entre 7 et 9

> Après : un pH compris entre 7 et 9

### Chapitre 11 — R1 (grand public, Directeur commercial)
Remarque : Corriger les coquilles et espacements (« une.frontière », « grandeurhydraulique », « Structures »)  
Rédaction : qwen-3.7-max-thinking · vérification : xiaomi-mimo-2.6

> Avant : à cause de la polarization.

> Après : à cause de la polarisation.

### Chapitre 11 — R1 (grand public, Directeur commercial)
Remarque : Corriger les coquilles et espacements (« une.frontière », « grandeurhydraulique », « Structures »)  
Rédaction : qwen-3.7-max-thinking · vérification : xiaomi-mimo-2.6

> Avant : marges de sécuritédu dimensionnement

> Après : marges de sécurité du dimensionnement

### Chapitre 13 — R1 (grand public, Directeur commercial)
Remarque : Corriger les coquilles et espacements (« une.frontière », « grandeurhydraulique », « Structures »)  
Rédaction : deepseek-v4.1-flash · vérification : qwen-3.7-max

> Avant : 4. **Étape acide** : acide chlorhydrique ou citrique selon le diagnostic, circulée puis éventuellement laissée au repos, avec suivi de la dissolution.

> Après : 4. **Étape acide** : acide chlorhydrique à pH voisin de 1 ou acide citrique selon le diagnostic, circulée puis éventuellement laissée au repos, avec suivi de la dissolution.

### Chapitre 14 — R1 (grand public, Directeur commercial)
Remarque : Corriger les coquilles et espacements (« une.frontière », « grandeurhydraulique », « Structures »)  
Rédaction : qwen-3.7-max-thinking · vérification : xiaomi-mimo-2.6

> Avant : Un jumeau numérique nourri de données non validées ne fera que rendre l'erreur plus élégante.

> Ajout : **Encadré — Définitions et emploi du facteur de correction thermique et de la pression nette motrice**  La pression nette, ou *net driving pressure*, s'écrit :  $$P_{\text{net}} = \frac{P_{\text{alim}} + P_{\text{conc}}}{2} - P_{\text{perm}} - (\pi_{\text{alim,moy}} - \pi_{\text{perm}})$$  où $\pi$ désigne la pression osmotique estimée à partir de la salinité. La moyenne arithmétique entre alimentation et concentrat est une simplification commode ; certains logiciels utilisent une moyenne logarithmique ou pondérée par la récupération, plus fidèle quand la concentration varie beaucoup le long du train. Le terme de pression osmotique du perméat est souvent petit, mais il ne faut pas le supprimer par principe : sur une eau saumâtre à forte salinité, il peut représenter une part non négligeable du bilan.  Une fois la pression nette connue, on normalise le flux :  $$J_{\text{norm}} = \frac{J_

### Chapitre 14 — R16 (académique, Pédagogue universitaire)
Remarque : Distinguer systématiquement dans le texte les valeurs constructeur, les hypothèses de calcul et les données de littérature, avec références chiffrées à l'appui.  
Rédaction : qwen-3.7-max-thinking · vérification : xiaomi-mimo-2.6 (corrigée par le vérificateur)

> Avant : Le diviser par 1,13 ne punit pas la membrane, il la replace sur un terrain commun.

> Ajout : Cette normalisation repose sur plusieurs hypothèses : une température de référence fixée à 25 °C, un état de propreté initial de la membrane, une pression nette motrice et une salinité de référence constantes. Son domaine de validité se limite aux écarts modérés autour de ces références ; au-delà, les non-linéarités (polarisation de concentration, compression du gâteau, variation de la perméabilité avec la pression) rendent la correction approximative. Par construction, le facteur de correction thermique vaut exactement 1 à 25 °C, et le flux d'eau $J_w = A\,P_{\text{net}}$ — où A désigne la perméabilité de la membrane — s'annule quand $P_{\text{net}} = 0$, c'est-à-dire quand la pression appliquée égale la différence de pression osmotique, puis change de signe si $P_{\text{net}} < 0$, ce qui correspondrait à un régime d'osmose directe que la normalisation ne décrit plus. Notons enfin que 

### Chapitre 16 — R16 (académique, Pédagogue universitaire)
Remarque : Distinguer systématiquement dans le texte les valeurs constructeur, les hypothèses de calcul et les données de littérature, avec références chiffrées à l'appui.  
Rédaction : deepseek-v4.1-flash · vérification : qwen-3.7-max

> Avant : Le plancher thermodynamique d'environ 1 kWh/m³ paraissait alors lointain, presque théorique.

> Après : Le plancher thermodynamique d'environ 1 kWh/m³ (ordre de grandeur typique) paraissait alors lointain, presque théorique.

### Chapitre 16 — R16 (académique, Pédagogue universitaire)
Remarque : Distinguer systématiquement dans le texte les valeurs constructeur, les hypothèses de calcul et les données de littérature, avec références chiffrées à l'appui.  
Rédaction : deepseek-v4.1-flash · vérification : qwen-3.7-max

> Avant : Les valeurs rapportées descendent alors dans la plage 2,5–3 kWh/m³ pour l'ensemble du train.

> Après : Les valeurs rapportées descendent alors dans la plage 2,5–3 kWh/m³ (ordre de grandeur typique) pour l'ensemble du train.

### Chapitre 16 — R16 (académique, Pédagogue universitaire)
Remarque : Distinguer systématiquement dans le texte les valeurs constructeur, les hypothèses de calcul et les données de littérature, avec références chiffrées à l'appui.  
Rédaction : deepseek-v4.1-flash · vérification : qwen-3.7-max

> Avant : Des valeurs plus basses, proches de 1,8–2,0 kWh/m³ pour le seul train, ont été rapportées sous des conditions favorables.

> Après : Des valeurs plus basses, proches de 1,8–2,0 kWh/m³ (ordre de grandeur typique) pour le seul train, ont été rapportées sous des conditions favorables.

### Chapitre 16 — R16 (académique, Pédagogue universitaire)
Remarque : Distinguer systématiquement dans le texte les valeurs constructeur, les hypothèses de calcul et les données de littérature, avec références chiffrées à l'appui.  
Rédaction : deepseek-v4.1-flash · vérification : qwen-3.7-max

> Avant : Une eau saumâtre se dessale couramment avec moins de 1 kWh/m³ ; ce n'est pas une prouesse, c'est la conséquence directe du logarithme de la section 1.

> Après : Une eau saumâtre se dessale couramment avec moins de 1 kWh/m³ (ordre de grandeur typique) ; ce n'est pas une prouesse, c'est la conséquence directe du logarithme de la section 1.

### Chapitre 20 — R16 (académique, Pédagogue universitaire)
Remarque : Distinguer systématiquement dans le texte les valeurs constructeur, les hypothèses de calcul et les données de littérature, avec références chiffrées à l'appui.  
Rédaction : qwen-3.7-max-thinking · vérification : xiaomi-mimo-2.6 (corrigée par le vérificateur)

> Avant : la pression osmotique se situe souvent autour de 25 à 30 bar selon la salinité et la température ; la pression de service doit la dépasser largement, typiquement dans une plage de 55 à 70 bar selon le procédé, la récupération et le type d’éléments.

> Après : la pression osmotique se situe souvent autour de 25 à 30 bar (ordre de grandeur typique) selon la salinité et la température ; la pression de service doit la dépasser largement, typiquement dans une plage de 55 à 70 bar selon le procédé, la récupération et le type d’éléments.

### Chapitre 20 — R16 (académique, Pédagogue universitaire)
Remarque : Distinguer systématiquement dans le texte les valeurs constructeur, les hypothèses de calcul et les données de littérature, avec références chiffrées à l'appui.  
Rédaction : qwen-3.7-max-thinking · vérification : xiaomi-mimo-2.6

> Avant : L’énergie spécifique d’une installation d’osmose inverse d’eau de mer se situe fréquemment entre 2,5 et 4 kWh/m³, prétraitement et auxiliaires inclus selon les frontières du bilan.

> Après : L’énergie spécifique d’une installation d’osmose inverse d’eau de mer se situe fréquemment entre 2,5 et 4 kWh/m³ (ordre de grandeur typique), prétraitement et auxiliaires inclus selon les frontières du bilan.

### Chapitre 20 — R16 (académique, Pédagogue universitaire)
Remarque : Distinguer systématiquement dans le texte les valeurs constructeur, les hypothèses de calcul et les données de littérature, avec références chiffrées à l'appui.  
Rédaction : qwen-3.7-max-thinking · vérification : xiaomi-mimo-2.6

> Avant : un vent qui passe de 6 à 9 m/s ne multiplie pas l’énergie par 1,5, mais par presque 3,4.

> Après : un vent qui passe de 6 à 9 m/s (ordre de grandeur typique) ne multiplie pas l’énergie par 1,5, mais par presque 3,4.

### Chapitre 20 — R16 (académique, Pédagogue universitaire)
Remarque : Distinguer systématiquement dans le texte les valeurs constructeur, les hypothèses de calcul et les données de littérature, avec références chiffrées à l'appui.  
Rédaction : qwen-3.7-max-thinking · vérification : xiaomi-mimo-2.6

> Avant : La limite maximale admissible doit être lue sur la fiche technique des éléments ; pour beaucoup de membranes d’eau de mer, elle se situe dans la plage des 80 bar, mais je ne l’écris jamais comme une règle universelle.

> Après : La limite maximale admissible doit être lue sur la fiche technique des éléments ; pour beaucoup de membranes d’eau de mer, elle se situe dans la plage des 80 bar (limite constructeur à confirmer), mais je ne l’écris jamais comme une règle universelle.

### Chapitre 21 — R16 (académique, Pédagogue universitaire)
Remarque : Distinguer systématiquement dans le texte les valeurs constructeur, les hypothèses de calcul et les données de littérature, avec références chiffrées à l'appui.  
Rédaction : deepseek-v4.1-flash · vérification : qwen-3.7-max

> Avant : où *r* est le taux d'actualisation et *t* l'année considérée. Dans la pratique, on utilise souvent le facteur d'annuité pour transformer le CAPEX en charge annuelle équivalente avant de l'ajouter à l'OPEX. C'est l'approche que je suivrai dans l'exercice proposé en fin de chapitre.

> Ajout : > **Encadré — hypothèses du coût nivelé.** Le calcul suppose fixés le taux d'actualisation $r$, la durée de vie, le facteur de charge et le périmètre des coûts retenus — investissements $I_t$ et charges d'exploitation $O_t$ en euros, volumes $Q_t$ en mètres cubes —, et s'écrit $\mathrm{LCOW} = \dfrac{\sum_t (I_t + O_t)(1+r)^{-t}}{\sum_t Q_t (1+r)^{-t}}$, en €/m³ ; les fourchettes citées dans ce chapitre ne sont que des ordres de grandeur incertains. Toute modification de ces hypothèses, en particulier de $r$ ou du facteur de charge, déplace le résultat et interdit de lire ces ordres de grandeur comme des prix garantis.

### Chapitre 24 — R16 (académique, Pédagogue universitaire)
Remarque : Distinguer systématiquement dans le texte les valeurs constructeur, les hypothèses de calcul et les données de littérature, avec références chiffrées à l'appui.  
Rédaction : qwen-3.7-max-thinking · vérification : xiaomi-mimo-2.6

> Avant : Copier une cellule ne protège pas d'un nettoyage en place à pH onze. C'est une image que je garde en tête chaque fois qu'on me présente une « membrane vivante » comme la fin du problème.

> Après : 

## Remarques reportées ou non appliquées

- R1-2 () :  — **reportée** : Le sourçage des chiffres et la vérification d'approximations dispersées (structure de l'eau, énergie spécifique, perte au feu) exigent une recherche bibliographique nouvelle et touchent bien plus de deux chapitres ; le jury ne nomme aucune référence (auteur + année), donc aucune source ne peut être ajoutée en v1. Seule la correction numérique immédiatement vérifiable est faite (voir R1-1) ; les hypothèses de calcul sont explicitées par R16-6.
- R1-3 () :  — **reportée** : Une « passe de réécriture grand public » changerait la voix et le lectorat du livre, ce qui sort du cadre d'une v1 à plan et voix constants. La part typographique et anglicismes est traitée par R1-4.
- R1-5 : doublon de R1-2
- R1-6 () :  — **reportée** : Trancher ou repositionner le lectorat est un arbitrage éditorial qui change le public du livre, hors périmètre d'une v1 ; la demande est de plus contradictoire entre l'orientation grand public (R1-3, R1-11) et l'orientation professionnels/étudiants (R1-13). L'aération par encadrés est traitée localement par R1-12.
- R1-7 : doublon de R1-4
- R1-8 () :  — **reportée** : Un encadré de synthèse pour chaque procédé, un glossaire et des schémas de principe constituent un dispositif nouveau et systématique couvrant tous les chapitres de procédés et une annexe supplémentaire : nouvelle rédaction, nouvelle maquette, nouveau lectorat, bien au-delà de deux chapitres.
- R1-9 : doublon de R1-8
- R1-10 : doublon de R1-4
- R1-11 : doublon de R1-8
- R1-13 : doublon de R1-6
- R1-14 : doublon de R1-2
- R1-15 : doublon de R1-4
- R16-1 : doublon de R1-2
- R16-2 () :  — **reportée** : Ajouter les dérivations complètes de la pression osmotique, du facteur de correction thermique, de la pression nette motrice et de l'énergie spécifique réécrit la partie fondamentale sur au moins quatre chapitres et alourdit la voix. La part utile et locale est couverte par R16-6 (hypothèses, domaines de validité) et R16-9 (équations de transport).
- R16-3 () :  — **reportée** : Des études de cas avec bilans matière et énergie complets exigent des données de projet nouvelles, et les exercices ajoutent un dispositif pédagogique et un lectorat différents : nouvelle rédaction hors v1.
- R16-4 : doublon de R1-2
- R16-5 : doublon de R1-1
- R16-7 : doublon de R1-2
- R16-10 : doublon de R1-2
- R16-11 : doublon de R1-2
- R16-13 : doublon de R1-2
- R16-14 : doublon de R1-2
- R16-15 : doublon de R16-8
- R16-9 (chapitre 3) : non traitée par le rédacteur : La seconde partie de la consigne, explicitement rattachée au chapitre 5 section 1 (rappel de $R = 1 - C_p/C_f$, sans dimension avec $0 \le R \le 1$, approximation $C_p \approx J_s/J_w$ et sa divergence en $J_w \to 0$ au profit du bilan de matière), n'a pas été appliqué
- R1-4 (chapitre 4) : non traitée par le rédacteur : Aucune des chaînes exactes à corriger (« grandeurhydraulique », « perturberles », « polarization », « une.frontière », « Structures », « barium ») n’apparaît dans le chapitre 4 fourni, et le chapitre 11 n’est pas inclus dans l’extrait. Il est donc impossible de constru
- R16-9 (chapitre 5) : non traitée par le rédacteur : Les volets de la consigne visant le chapitre 3 (sections 2 et 3 : $J_w = A\,(\Delta P - \Delta \Pi)$, $J_s = B\,(C_m - C_p)$, unités et cas limites) ne peuvent pas être appliqués dans ce chapitre 5 sans y introduire un contenu étranger au plan et à la progression déjà 
- R16-12 (chapitre 9) : rejetée par le vérificateur : La balise '**[avis d'ingénieur]**' est une méta-donnée éditoriale qui ne doit pas apparaître dans le corps du texte publié. Elle rompt la voix narrative fluide et le registre littéraire du livre, où l'expertise s'exprime par le style et le contenu ('J'ai pris l'habitude
- R16-12 (chapitre 9) : rejetée par le vérificateur : La retouche se limite à remplacer l'étiquette **Établi.** par **[établi]** : c'est une pure modification typographique qui dégrade le texte au lieu de l'améliorer. Elle rompt la parallélisme avec les deux autres catégories du même paragraphe, rédigées en **Pilote avanci
- R16-12 (chapitre 9) : rejetée par le vérificateur : La retouche introduit des balises de métadonnées ([avis d'ingénieur], [établi]) directement dans le corps du texte narratif, ce qui bouleverse la voix et le registre du livre. Le chapitre est rédigé à la première personne par un ingénieur ; ces annotations explicites br
- R16-12 (chapitre 9) : rejetée par le vérificateur : La retouche introduit un marqueur de formatage explicite '**[avis d'ingénieur]**' qui constitue une rupture de la voix narrative et du registre du livre. Le narrateur s'exprime déjà à la première personne avec une autorité technique implicite ; ajouter une étiquette mét
- R16-12 (chapitre 9) : rejetée par le vérificateur : La retouche se limite à préfixer la phrase d'un marqueur éditorial « [avis d'ingénieur] », qui n'appartient pas à la voix du livre : c'est une annotation de relecture, non une correction de fond, et elle rompt le registre du chapitre sans rien améliorer. La phrase d'ori
- R16-12 (chapitre 9) : rejetée par le vérificateur : L'ajout du marqueur « **[avis d'ingénieur]** » est une annotation éditoriale étrangère à la voix du chapitre : tout le passage est déjà tenu en première personne par un narrateur-ingénieur (« Trois critères me suffisent », « je me garderais », « J'en tire »), ce qui ren
- R16-12 (chapitre 9) : rejetée par le vérificateur : La retouche introduit des balises de formatage (**[établi]**, **[avis d'ingénieur]**) qui ne correspondent pas au style rédactionnel du livre ni à la voix narrative établie dans le chapitre. Le texte original intégrait ces nuances de manière fluide dans le paragraphe ; 
- R16-12 (chapitre 9) : rejetée par le vérificateur : L'ajout **[hypothèse de procédé]** est une marque éditoriale entre crochets, pas de la voix du livre : elle casse le registre, redouble l'amorce déjà posée **Spéculatif.** et ressemble à une note de brouillon plutôt qu'à un texte publié. La phrase d'origine exprime déjà
- R16-12 (chapitre 9) : rejetée par le vérificateur : L'ajout des balises **[avis d'ingénieur]** et **[hypothèse de procédé]** en gras au milieu des phrases rompt la voix narrative continue et le registre littéraire du livre. Le texte original exprime déjà clairement cette distinction par sa structure rhétorique (« Mais pu
- R16-12 (chapitre 9) : rejetée par le vérificateur : La retouche ajoute une balise de formatage '**[avis d'ingénieur]**' qui n'appartient pas au registre du livre et constitue une rupture de voix narrative. Le texte original s'inscrit dans un discours continu à la première personne ('je m'en méfie aussi') ; l'insertion d'
- R16-12 (chapitre 9) : rejetée par le vérificateur : La retouche ajoute une balise de formatage '**[avis d'ingénieur]**' qui n'appartient pas au registre littéraire et narratif du livre. Elle introduit un artefact visuel de type rapport technique ou annotation éditoriale, ce qui bouleverse la voix et la typographie établi
- R16-12 (chapitre 9) : rejetée par le vérificateur : La retouche introduit une redondance majeure et une rupture de ton. La phrase « je me méfie des comparaisons qui ne précisent pas leurs hypothèses » et la référence au « vendeur de miracles » répètent mot pour mot l'avertissement situé deux paragraphes plus haut dans le
- R16-12 (chapitre 9) : non traitée par le rédacteur : Le chapitre 24, section 2, n'est pas fourni dans la demande : impossible d'y préfixer les phrases ou d'y placer l'encadré sans inventer le texte. Le volet chapitre 9, section 5, est traité ci-dessus.
- R1-4 (chapitre 11) : ancre absente ou ambiguë
- R1-4 (chapitre 11) : ancre absente ou ambiguë
- R1-1 (chapitre 13) : rejetée par le vérificateur : La conversion pH/centration est juste (0,5–1 % de HCl donne bien un pH de l'ordre de 1 ; pH 1,5–2,5 correspond bien à ~0,01–0,12 % massique), mais deux défauts subsistent : (1) l'affirmation « trop dilué pour dissoudre un tartre carbonate » est fausme — un acide à pH 1,
- R1-12 (chapitre 13) : non traitée par le rédacteur : Le déplacement demandé inclut le chapitre 14, section 2, qui n'est pas fourni, et porterait dans le chapitre 13 sur des blocs opératoires entiers (listes et paragraphes) dépassant le format d'ancre de une à trois phrases. Le traiter par découpage imposerait de nombreus
- R1-12 (chapitre 14) : rejetée par le vérificateur : La retouche renvoie le calcul à un « encadré en fin de section » qui n'apparaît ni dans le passage ni dans le contexte fourni : renvoi invérifiable, donc référence non posée dans le livre. Elle supprime au passage les formules de la pression nette et du flux normalisé a
- R1-12 (chapitre 14) : non traitée par le rédacteur : La consigne R1-12 s'applique également au chapitre 13, sections 2 à 4, mais ce chapitre n'a pas été fourni ; seuls les déplacements concernant le chapitre 14, section 2 ont été traités.
- R16-6 (chapitre 14) : non traitée par le rédacteur : La consigne R16-6 demande également un encadré sur le coût nivelé (LCOW) au chapitre 21, section 3, mais ce chapitre n'a pas été fourni ; seule la partie concernant le chapitre 14, section 2 a été traitée.
- R16-8 (chapitre 16) : rejetée par le vérificateur : La retouche est rejetée car elle alourdit inutilement la phrase et contrevient au principe de conservation de la voix du livre. L'ajout de la parenthèse '(ordre de grandeur typique)' est redondant avec le terme 'couramment' déjà présent dans la phrase originale, qui ind
- R16-8 (chapitre 16) : rejetée par le vérificateur : La retouche ajoute deux fois la parenthèse « (ordre de grandeur typique) » dans une même phrase, ce qui alourdit inutilement le texte et nuit à la fluidité de la voix narrative du livre. De plus, cette précision est redondante car le paragraphe suivant précise déjà expl
- R16-8 (chapitre 16) : rejetée par le vérificateur : La retouche alourdit inutilement la phrase et brise le rythme didactique du paragraphe. Les valeurs 2,2 kWh/m³ et 1,0 kWh/m³ ont déjà été explicitement contextualisées comme des ordres de grandeur dans les paragraphes précédents ('Ce sont des ordres de grandeur relevés 
- R16-8 (chapitre 16) : non traitée par le rédacteur : Le chapitre 20, sections 1 et 2, n'est pas fourni : ses valeurs, notamment la plage de consommation spécifique de 2 à 4 kWh/m³ et les rampes de pression admissibles au démarrage et à l'arrêt, n'ont donc pas pu être qualifiées. Ces rampes ne figurent pas non plus dans l
- R16-8 (chapitre 20) : rejetée par le vérificateur : La retouche proposée introduit une redondance maladroite : la mention entre parenthèses « (limite constructeur à confirmer) » fait doublon avec la suite immédiate de la phrase (« valeur indicative à confirmer avec le constructeur des membranes »). Cette répétition alour
- R16-6 (chapitre 21) : non traitée par le rédacteur : Le volet Chapitre 14, section 2, ne peut pas être appliqué à partir du seul chapitre 21 fourni : le texte du chapitre 14 n'est pas disponible, donc aucune ancre exacte et unique ne peut être copiée, et l'insertion de ces phrases dans le chapitre 21 romprait le plan et 
- R16-12 (chapitre 24) : rejetée par le vérificateur : La retouche se contente de préfixer la phrase du marqueur éditorial « [établi] », entre crochets. Ce n'est pas une retouche de texte mais une annotation de travail : ce marqueur n'appartient pas à la voix du livre, rompt le flux narratif du chapitre 24 et ne corrige auc
- R16-12 (chapitre 24) : rejetée par le vérificateur : L'ajout « [avis d'ingénieur] » rompt la voix en focal du chapitre (« J'aime… », « Je me méfie… », « Je demande… ») par une étiquette métatextuelle qui n'est pas posée ailleurs : registre de note de marge ou de didascalie, pas de prose. Rien dans le contexte ne légitime 
- R16-12 (chapitre 24) : rejetée par le vérificateur : La retouche est vide : elle revient à supprimer intégralement le passage des « quatre chiffres » et du cinquième (le taux de disponibilité). Ce n'est pas une retouche ciblée mais l'amputation de deux phrases qui portent la voix du narrateur, fixent le cadre d'évaluation
- R16-12 (chapitre 24) : rejetée par le vérificateur : L'insertion de la mention entre crochets « [hypothèse de procédé] » brise le registre du livre et la voix de l'auteur. Il s'agit d'une note de brouillon ou d'une balise méta qui n'a pas sa place dans le corps d'un texte publié. Le passage original était déjà parfaitemen
- R16-12 (chapitre 24) : rejetée par le vérificateur : La retouche est vide : elle supprime sans rien remplacer la conclusion du paragraphe sur les MOF, c'est-à-dire le jugement à deux temps (« Je leur vois… / Je ne leur vois pas… ») qui porte la voix du chapitre. Ce verdict équilibre les trois récits, face à « Ce n'est pas
- R16-12 (chapitre 24) : rejetée par le vérificateur : La retouche se limite à faire précéder la phrase d'une marque éditoriale « [établi] » entre crochets, ce qui introduit un artefact de travail dans la prose et rompt la voix du livre sans corriger quoi que ce soit. La phrase d'origine est par ailleurs exacte (aquaporines
- R16-12 (chapitre 24) : rejetée par le vérificateur : L'ajout de la mention métatextuelle « [avis d'ingénieur] » rompt le registre littéraire, la voix narrative et la fluidité du texte. Il s'agit d'une didascalie ou d'un commentaire externe qui n'a pas sa place dans le corps du livre.
- R16-12 (chapitre 24) : rejetée par le vérificateur : La retouche présente plusieurs défauts : (1) elle duplique à l'identique un paragraphe déjà présent quelques lignes plus haut (« Copier une cellule ne protège pas… »), ce qui alourdit inutilement la fin de section ; (2) « Je leur vois un avenir intéressant… » n'a aucun 
- R16-12 (chapitre 24) : non traitée par le rédacteur : La portion « chapitre 9, section 5 » de la consigne n'a pas été traitée : seul le texte du chapitre 24 était fourni pour application ciblée.
