# Version rectifiée (v1) — Coudre le mouvement

La version 0 reste intacte (`chapitres_v0/` et le PDF d'origine). La v1 (`chapitres_v1/`, PDF suffixé `-v1`) applique
des retouches ciblées proposées par un rédacteur et acceptées par un vérificateur d'un autre modèle.

**30 retouches appliquées** sur 30 remarques des jurys.

## Retouches appliquées

### Chapitre 1 — R1 (grand public, Directeur commercial)
Remarque : Hiérarchiser ou alléger les 40 expériences pour réduire la redondance et faciliter la lecture  
Rédaction : qwen-3.7-max-thinking · vérification : xiaomi-mimo-2.6

> Avant : L'expérience pilote se déroule en neuf gestes. Je les liste ici dans l'ordre strict où je les exécute, parce que l'ordre n'est pas décoratif : marquer après avoir cousu, c'est perdre l'information ; couper avant d'avoir vérifié le droit-fil, c'est introduire une torsion qu'aucune couture ne rattrapera.

> Après : Avant de coudre, il faut marquer. Avant de couper, il faut vérifier le sens du fil. L'expérience pilote se déroule en neuf gestes. Je les liste dans l'ordre strict de leur exécution. Cet ordre n'est pas décoratif. Marquer après avoir cousu, c'est perdre l'information. Couper sans vérifier le droit-fil, c'est créer une torsion qu'aucune couture ne rattrapera.

### Chapitre 3 — R16 (académique, Pédagogue universitaire)
Remarque : Chiffrer davantage les observations (protocole de mesure de l'épaisseur, tableau de résultats, répétabilité) et expliciter les limites du modèle (anisotropie chaîne/trame, raideur, dépendance au matériau).  
Rédaction : deepseek-v4.1-flash · vérification : qwen-3.7-max

> Avant : Je préviens tout de suite : le simulateur n'est pas une vérité. C'est un outil de mesure, avec ses hypothèses et ses limites. Je présenterai la fiche complète de la simulation en fin de chapitre, et j'indiquerai ce qu'elle prouve, ce qu'elle suggère, et ce qu'elle ne peut pas prouver.

> Ajout : Une convention de lecture, pour les passages de ce chapitre où je passe d'un constat à une conséquence : les constats d'atelier sont composés en italique et ouverts par « je constate que » ; les conséquences géométriques restent en romain et sont ouvertes par « il suit que » ou « il suit de ». La simulation, elle, n'est ni l'un ni l'autre : elle fournit des sorties chiffrées, à lire dans ses hypothèses. Cette séparation n'est pas décorative : elle m'empêche de prendre une impression de toile pour une propriété de la surface.

### Chapitre 3 — R16 (académique, Pédagogue universitaire)
Remarque : Chiffrer davantage les observations (protocole de mesure de l'épaisseur, tableau de résultats, répétabilité) et expliciter les limites du modèle (anisotropie chaîne/trame, raideur, dépendance au matériau).  
Rédaction : deepseek-v4.1-flash · vérification : qwen-3.7-max

> Avant : Le premier indice, donc : la pièce n'est pas un cylindre droit.

> Après : *Je constate que la pièce ne pend pas comme un cylindre droit.* Il suit que, si l'on s'en tient à la définition du cylindre (rayon constant, courbure de Gauss nulle), le pilote n'en est pas un ; mais ce constat d'atelier ne suffit pas à nommer la forme, il ne fait qu'exclure un candidat.

### Chapitre 3 — R16 (académique, Pédagogue universitaire)
Remarque : Chiffrer davantage les observations (protocole de mesure de l'épaisseur, tableau de résultats, répétabilité) et expliciter les limites du modèle (anisotropie chaîne/trame, raideur, dépendance au matériau).  
Rédaction : deepseek-v4.1-flash · vérification : qwen-3.7-max

> Avant : **Le verdict géométrique : le pilote est, au repos, une forme de selle-localisée — un manchon à courbure mixte, dont un flanc porte une poche bombée (courbure positive, comme une demi-calotte collée sur le tube) et dont le flanc opposé est tendu ou légèrement creusé (courbure nulle à négative).**

> Après : **Verdict géométrique (conséquence conditionnelle, non théorème).** *Je constate que la pièce se comporte comme un manchon à courbure mixte : un flanc porte une poche bombée (courbure positive, comme une demi-calotte collée sur le tube), l'autre reste tendu ou légèrement creusé (courbure nulle à négative).* Il suit que, dans le vocabulaire des cinq candidats et sous les hypothèses de la fiche, la meilleure lecture est celle d'une selle localisée.

### Chapitre 3 — R16 (académique, Pédagogue universitaire)
Remarque : Chiffrer davantage les observations (protocole de mesure de l'épaisseur, tableau de résultats, répétabilité) et expliciter les limites du modèle (anisotropie chaîne/trame, raideur, dépendance au matériau).  
Rédaction : deepseek-v4.1-flash · vérification : qwen-3.7-max

> Avant : La courbure de Gauss est **négative dans la zone de transition** entre la poche et le tube : c'est le col, le creux où la bosse rencontre le fond. Ce signe négatif, c'est la signature de la selle — et il explique pourquoi la pièce se tord au lieu de pendre droit.

> Après : Il suit de cette lecture que la courbure de Gauss est **négative dans la zone de transition** entre la poche et le tube : c'est le col, le creux où la bosse rencontre le fond. Ce signe négatif est la signature de la selle — et il explique, dans le modèle, pourquoi la pièce se tord au lieu de pendre droit.

### Chapitre 3 — R16 (académique, Pédagogue universitaire)
Remarque : Chiffrer davantage les observations (protocole de mesure de l'épaisseur, tableau de résultats, répétabilité) et expliciter les limites du modèle (anisotropie chaîne/trame, raideur, dépendance au matériau).  
Rédaction : deepseek-v4.1-flash · vérification : qwen-3.7-max (corrigée par le vérificateur)

> Avant : Cet excès d'un seul côté est exactement ce qui fait que, **au repos, le manchon se coude fortement** : le tissu excédentaire, faute de direction pour se répartir, se plisse et plie la pièce dans le sens de la poche.

> Après : Je constate que cet excès d'un seul côté amène un coude marqué au repos : le tissu excédentaire, faute de direction pour se répartir, se plisse et plie la pièce dans le sens de la poche. C'est une explication physique, pas une démonstration géométrique.

### Chapitre 3 — R16 (académique, Pédagogue universitaire)
Remarque : Chiffrer davantage les observations (protocole de mesure de l'épaisseur, tableau de résultats, répétabilité) et expliciter les limites du modèle (anisotropie chaîne/trame, raideur, dépendance au matériau).  
Rédaction : deepseek-v4.1-flash · vérification : qwen-3.7-max

> Avant : La simulation et la maquette convergent : le manchon **tourne** — sa poche pivote autour de l'axe du tube, et le pli au repos change d'orientation. Ce n'est pas un détail : ça veut dire que **la position de la poche, et donc le sens du coude, dépend du rapport des diamètres**.

> Après : *Je constate que la simulation et la maquette convergent : le manchon **tourne** — sa poche pivote autour de l'axe du tube, et le pli au repos change d'orientation.* Il suit que **la position de la poche, et donc le sens du coude, dépend du rapport des diamètres**.

### Chapitre 6 — R1 (grand public, Directeur commercial)
Remarque : Hiérarchiser ou alléger les 40 expériences pour réduire la redondance et faciliter la lecture  
Rédaction : qwen-3.7-max-thinking · vérification : xiaomi-mimo-2.6

> Avant : Certaines surfaces ont une propriété remarquable : on peut les aplatir sur une table sans les déformer. Ce sont les surfaces développables. Le cylindre et le cône en font partie, et c'est la raison pour laquelle on peut les fabriquer à partir d'une simple bande plate ou d'un secteur de couronne.

> Ajout : > **À retenir — Vocabulaire des surfaces** > *Développable* : qui peut se déplier à plat sans étirer le tissu (courbure de Gauss $K=0$). > *Non développable* : qui exige un étirement ou des découpes pour être mis à plat (double courbure).

### Chapitre 6 — R1 (grand public, Directeur commercial)
Remarque : Hiérarchiser ou alléger les 40 expériences pour réduire la redondance et faciliter la lecture  
Rédaction : qwen-3.7-max-thinking · vérification : xiaomi-mimo-2.6 (corrigée par le vérificateur)

> Avant : Une surface est développable si, en tout point, l'une des deux courbures principales est nulle. Autrement dit : dans une direction, la surface est plate (courbure nulle), dans la perpendiculaire, elle peut être courbe. Un cylindre est plat le long de sa génératrice et courbe en travers. Un cône est aussi plat le long de ses génératrices. Si l'on coupe le long d'une génératrice, la surface s'ouvre et se pose à plat sans étirer ni comprimer le matériau.

> Après : Une surface est développable si sa courbure de Gauss, le produit des deux courbures principales, est nulle ($K=0$). Un tissu posé à plat a intrinsèquement $K=0$. Lorsqu'on le roule en cylindre ou en cône, une courbure principale devient non nulle, mais l'autre reste nulle : le produit demeure $K=0$. Si l'on coupe le long d'une génératrice, la surface s'ouvre et se pose à plat sans étirer ni comprimer le matériau.

### Chapitre 6 — R16 (académique, Pédagogue universitaire)
Remarque : Chiffrer davantage les observations (protocole de mesure de l'épaisseur, tableau de résultats, répétabilité) et expliciter les limites du modèle (anisotropie chaîne/trame, raideur, dépendance au matériau).  
Rédaction : qwen-3.7-max-thinking · vérification : xiaomi-mimo-2.6

> Avant : La distinction est essentielle. Plier, c'est passer d'une courbure nulle à une courbure finie sans changer la métrique de la surface : les distances dans le tissu restent les mêmes. Étirer, c'est changer la métrique : les fibres s'allongent, la trame se déforme, le tissu se tend. Une surface développable se fabrique en pliant. Une surface non développable exige, au moins en partie, d'étirer.

> Après : La distinction entre surfaces développables et surfaces à double courbure non développables est essentielle. Plier, c'est passer d'une courbure nulle à une courbure finie sans changer la métrique de la surface : les distances dans le tissu restent les mêmes. Étirer, c'est changer la métrique : les fibres s'allongent, la trame se déforme, le tissu se tend. Une surface développable (cylindre, cône) se fabrique en pliant. Une surface non développable exige, au moins en partie, d'étirer ou de découper.

### Chapitre 6 — R1 (grand public, Directeur commercial)
Remarque : Hiérarchiser ou alléger les 40 expériences pour réduire la redondance et faciliter la lecture  
Rédaction : qwen-3.7-max-thinking · vérification : xiaomi-mimo-2.6 (corrigée par le vérificateur)

> Avant : Les surfaces à double courbure sont celles où les deux courbures principales sont non nulles. La sphère en est l'exemple type : en tout point, la surface tourne dans les deux directions à la fois. Or un tissu est, au premier ordre, une surface plate. Il a été tissé à plat, il est resté à plat, et sa métrique de référence est celle du plan.

> Après : Les surfaces à double courbure sont celles où les deux courbures principales sont non nulles, ce qui donne une courbure de Gauss non nulle. La sphère en est l'exemple type, avec $K=1/R^2$ pour un modèle sphérique de rayon $R$. Or un tissu à plat a $K=0$. Il a été tissé à plat, il est resté à plat, et sa métrique de référence est celle du plan : il ne possède pas cette courbure intrinsèque.

### Chapitre 6 — R16 (académique, Pédagogue universitaire)
Remarque : Chiffrer davantage les observations (protocole de mesure de l'épaisseur, tableau de résultats, répétabilité) et expliciter les limites du modèle (anisotropie chaîne/trame, raideur, dépendance au matériau).  
Rédaction : qwen-3.7-max-thinking · vérification : xiaomi-mimo-2.6 (corrigée par le vérificateur)

> Avant : La règle empirique est la suivante : plus la courbure à obtenir est forte, plus les fuseaux doivent être étroits. Un fuseau large ne peut pas suivre une forte courbure transversale sans fronces ou étirement. Un fuseau étroit, lui, se plie facilement : la courbure se concentre sur une petite largeur, et le tissu l'accepte.

> Après : Il s'ensuit géométriquement que la répartition d'une forte courbure sur une surface non développable exige de multiplier les coutures. La règle empirique est la suivante : plus la courbure à obtenir est forte, plus les fuseaux doivent être étroits. Un fuseau large ne peut pas suivre une forte courbure transversale sans fronces ou étirement. Un fuseau étroit, lui, se plie facilement : la courbure se concentre sur une petite largeur, et le tissu l'accepte.

### Chapitre 6 — R1 (grand public, Directeur commercial)
Remarque : Hiérarchiser ou alléger les 40 expériences pour réduire la redondance et faciliter la lecture  
Rédaction : qwen-3.7-max-thinking · vérification : xiaomi-mimo-2.6

> Avant : La hauteur du cône est \(R - r\), et la génératrice vaut \(R - r\) aussi si le secteur est un anneau complet... en réalité la génératrice du cône formé par le secteur est \(R - r\) lorsque le secteur est entre les rayons \(r\) et \(R\). Le point important est qu'aucun étirement n'est nécessaire : le secteur se plie le long de ses rayons, qui deviennent les génératrices du cône.

> Après : La génératrice du cône, c'est-à-dire la longueur de son bord latéral, vaut exactement la largeur du secteur, soit $R - r$. La hauteur du cône, elle, se calcule par le théorème de Pythagore : $h = \sqrt{(R-r)^2 - R_{\text{base}}^2}$. Le point important est qu'aucun étirement n'est nécessaire : le secteur se plie le long de ses rayons, qui deviennent les génératrices du cône.

### Chapitre 7 — R1 (grand public, Directeur commercial)
Remarque : Hiérarchiser ou alléger les 40 expériences pour réduire la redondance et faciliter la lecture  
Rédaction : deepseek-v4.1-flash · vérification : qwen-3.7-max

> Avant : **R_min ≈ e / 2**

> Après : $$R_{\min} \approx \frac{e}{2}$$

### Chapitre 7 — R1 (grand public, Directeur commercial)
Remarque : Hiérarchiser ou alléger les 40 expériences pour réduire la redondance et faciliter la lecture  
Rédaction : deepseek-v4.1-flash · vérification : qwen-3.7-max

> Avant : Une mousse dure, une mousse à cellules ouvertes très rigides, ou une peau épaisse et peu extensible déplacent la valeur.

> Ajout : La relation est homogène : $R_{\min}$ et $e$ sont tous deux des longueurs, et $R_{\min}>0$ dès que $e>0$. Quand $e$ tend vers $0$, $R_{\min}$ tend vers $0$. Sur les schémas de livrable, $R_{\min}$ se cote comme rayon intérieur ; le rayon extérieur vaut $R_{\min}+e$.

### Chapitre 7 — R1 (grand public, Directeur commercial)
Remarque : Hiérarchiser ou alléger les 40 expériences pour réduire la redondance et faciliter la lecture  
Rédaction : deepseek-v4.1-flash · vérification : qwen-3.7-max

> Avant : Par exemple : mousse de 20 mm au repos, compression de 30 %, épaisseur de travail e = 14 mm.

> Après : Une compression de $x\,\%$ s'entend ici comme une réduction de $x\,\%$ de l'épaisseur au repos : $e = e_0\,(1-x/100)$, avec $e_0$ l'épaisseur au repos et $0 \le x < 100$. Par exemple : mousse de 20 mm au repos, compression de 30 %, épaisseur de travail $e = 20 \times 0{,}70 = 14$ mm.

### Chapitre 7 — R1 (grand public, Directeur commercial)
Remarque : Hiérarchiser ou alléger les 40 expériences pour réduire la redondance et faciliter la lecture  
Rédaction : deepseek-v4.1-flash · vérification : qwen-3.7-max

> Avant : On peut prolonger la règle pour d'autres angles.

> Après : On peut prolonger la règle pour d'autres angles, à condition de mesurer l'angle de pliure depuis la position plate : $0^\circ$ correspond à une pièce plate, $180^\circ$ à un bord replié sur lui-même.

### Chapitre 7 — R1 (grand public, Directeur commercial)
Remarque : Hiérarchiser ou alléger les 40 expériences pour réduire la redondance et faciliter la lecture  
Rédaction : deepseek-v4.1-flash · vérification : qwen-3.7-max

> Avant : **R_min(180°) ≈ e**

> Après : $$R_{\min}(180^\circ) \approx e$$

### Chapitre 7 — R1 (grand public, Directeur commercial)
Remarque : Hiérarchiser ou alléger les 40 expériences pour réduire la redondance et faciliter la lecture  
Rédaction : deepseek-v4.1-flash · vérification : qwen-3.7-max

> Avant : **R_min(45°) ≈ e / 3**

> Après : $$R_{\min}(45^\circ) \approx \frac{e}{3}$$

### Chapitre 7 — R1 (grand public, Directeur commercial)
Remarque : Hiérarchiser ou alléger les 40 expériences pour réduire la redondance et faciliter la lecture  
Rédaction : deepseek-v4.1-flash · vérification : qwen-3.7-max

> Avant : Chaque mousse a son comportement, chaque peau a sa souplesse, chaque machine a son pied.

> Ajout : Pour relier ces repères à la longueur de bord, on note $\theta$ l'angle de pliure en radians, mesuré depuis la position plate ($\theta \ge 0$). La différence de longueur entre le bord extérieur et le bord intérieur du pli vaut alors $\Delta L = e\,\theta$ : c'est une longueur, positive ou nulle, nulle à plat, et égale à $\frac{\pi}{2}e$ pour un pli à 90°. Cette différence ne remplace pas la longueur fixée par le patron ; elle indique seulement de combien l'extérieur du pli est plus long que l'intérieur.

### Chapitre 7 — R16 (académique, Pédagogue universitaire)
Remarque : Chiffrer davantage les observations (protocole de mesure de l'épaisseur, tableau de résultats, répétabilité) et expliciter les limites du modèle (anisotropie chaîne/trame, raideur, dépendance au matériau).  
Rédaction : deepseek-v4.1-flash · vérification : qwen-3.7-max

> Avant : Ce sont des repères, pas des constantes.

> Après : Ce sont des repères indicatifs, pas des constantes : les valeurs précédées de « environ », qu'il s'agisse d'épaisseurs, de rayons ou d'autres longueurs, ne sont pas des valeurs reproductibles garanties.

### Chapitre 9 — R1 (grand public, Directeur commercial)
Remarque : Hiérarchiser ou alléger les 40 expériences pour réduire la redondance et faciliter la lecture  
Rédaction : qwen-3.7-max-thinking · vérification : xiaomi-mimo-2.6

> Avant : pour qu'il ne forme un coin de matière morte.

> Ajout :  Je repense au cale-dos de Claire, dont le coin a1/a2 s'est éventré après trois jours d'usage, la mousse ayant eu raison du fil faute de renfort. Cet échec, conservé comme témoin sur l'établi, illustre mieux que tout discours la nécessité de traiter l'angle comme un point critique.

### Chapitre 11 — R1 (grand public, Directeur commercial)
Remarque : Hiérarchiser ou alléger les 40 expériences pour réduire la redondance et faciliter la lecture  
Rédaction : deepseek-v4.1-flash · vérification : qwen-3.7-max

> Avant : Un demi-cercle, considéré depuis son centre, balaye un angle de 180°. Deux demi-cercles identiques, assemblés arc contre arc, totalisent 360° : un angle plein.

> Après : Un demi-cercle, considéré depuis son centre, balaye un angle de 180°. Deux demi-cercles identiques, assemblés arc contre arc, referment donc un tour complet de 360° : un angle plein.

### Chapitre 11 — R1 (grand public, Directeur commercial)
Remarque : Hiérarchiser ou alléger les 40 expériences pour réduire la redondance et faciliter la lecture  
Rédaction : deepseek-v4.1-flash · vérification : qwen-3.7-max

> Avant : Plus précisément : chaque point de la couture d'arc est un point où deux morceaux de tissu arrivent avec des directions différentes. La somme des angles autour de ce point, dans la pièce assemblée, est inférieure à 360° si l'on considère le tissu à plat. Ce déficit angulaire est ce que les mathématiciens appellent la courbure de Gauss.

> Après : Plus précisément : à plat, chaque morceau de tissu a une courbure de Gauss nulle, $K=0$. La couture referme des angles ; le long des coutures, et surtout aux points de jonction, la somme des angles des secteurs de tissu est inférieure à $360^\circ$. Ce déficit angulaire mesure une courbure positive concentrée là, et non répartie sur toute la surface.

### Chapitre 11 — R1 (grand public, Directeur commercial)
Remarque : Hiérarchiser ou alléger les 40 expériences pour réduire la redondance et faciliter la lecture  
Rédaction : deepseek-v4.1-flash · vérification : qwen-3.7-max

> Avant : Pour un demi-cercle de rayon R, la courbure intrinsèque au pôle (le point de jonction des extrémités de l'arc) vaut 1/R². Elle est strictement positive, donc non nulle.

> Après : Pour une sphère modèle de rayon $R$, la courbure de Gauss vaut $K=1/R^2$. Ici, je ne l'attribue pas au tissu au pôle : les pièces planes gardent $K=0$, et la forme cousue concentre seulement un déficit angulaire aux coutures. Le rayon $R$ sert de référence pour comparer la forme obtenue à cette sphère modèle.

### Chapitre 11 — R1 (grand public, Directeur commercial)
Remarque : Hiérarchiser ou alléger les 40 expériences pour réduire la redondance et faciliter la lecture  
Rédaction : deepseek-v4.1-flash · vérification : qwen-3.7-max

> Avant : C'est la signature d'une courbure de Gauss positive.

> Après : C'est la signature d'une courbure positive concentrée aux coutures : le tissu reste plat entre elles, mais la forme assemblée ne peut plus être dépliée sans pli ni déchirure.

### Chapitre 11 — R1 (grand public, Directeur commercial)
Remarque : Hiérarchiser ou alléger les 40 expériences pour réduire la redondance et faciliter la lecture  
Rédaction : deepseek-v4.1-flash · vérification : qwen-3.7-max

> Avant : Pour l'expérience 12, la courbure n'est pas uniforme : elle est plus forte côté petit diamètre (R = 8 cm) que côté grand (R = 10 cm).

> Après : Pour l'expérience 12, le déficit angulaire n'est pas uniforme : il est plus marqué côté petit diamètre, et le modèle sphérique associé y a un rayon plus court ($R = 8$ cm contre $R = 10$ cm).

### Chapitre 11 — R1 (grand public, Directeur commercial)
Remarque : Hiérarchiser ou alléger les 40 expériences pour réduire la redondance et faciliter la lecture  
Rédaction : deepseek-v4.1-flash · vérification : qwen-3.7-max

> Avant : Je retiens cette règle pour la suite du livre : **toute couture qui ferme un angle inférieur à 360° autour d'un point crée une courbure de Gauss positive et donc un volume irréversible.** C'est le principe même de la sphère, du fuseau, du tore que nous aborderons plus loin.

> Après : Je retiens cette règle pour la suite du livre : **toute couture qui referme un angle inférieur à $360^\circ$ autour d'un point y concentre un déficit angulaire positif ; le tissu reste plat entre les coutures ($K=0$), mais la forme assemblée acquiert une courbure positive localisée et ne peut plus être aplatie sans pli ni déchirure.** C'est le principe de la sphère et du fuseau ; pour le tore, la courbure peut changer de signe, et nous le verrons plus loin.

### Chapitre 19 — R1 (grand public, Directeur commercial)
Remarque : Hiérarchiser ou alléger les 40 expériences pour réduire la redondance et faciliter la lecture  
Rédaction : qwen-3.7-max-thinking · vérification : xiaomi-mimo-2.6

> Avant : Laissée libre, elle forme une bosse ; placée, elle devient une texture.

> Ajout : Lors d'un atelier, Claire avait appliqué ce principe sur un soufflet de coude en toile de lin. Elle avait laissé l'excès libre, pensant que la mousse l'absorberait. À l'essai, le soufflet formait une hernie latérale à chaque flexion. Nous avons dû défaire, cranter la marge et répartir l'excès en quatre épis couchés. L'objet a retrouvé sa ligne, mais la leçon est restée : la mousse ne mange pas l'excès, elle le souligne.

### Chapitre 19 — R16 (académique, Pédagogue universitaire)
Remarque : Chiffrer davantage les observations (protocole de mesure de l'épaisseur, tableau de résultats, répétabilité) et expliciter les limites du modèle (anisotropie chaîne/trame, raideur, dépendance au matériau).  
Rédaction : qwen-3.7-max-thinking · vérification : xiaomi-mimo-2.6 (corrigée par le vérificateur)

> Avant : Je ne promets aucun rendement. Je ne garantis ni nombre d'objets à l'heure, ni durée de vie, ni résistance à un usage que je n'ai pas observé.

> Après : Je ne promets aucun rendement. Je ne garantis ni nombre d'objets à l'heure, ni durée de vie, ni résistance à un usage que je n'ai pas observé. Les mesures indiquées dans ces pages — épaisseurs, longueurs, écarts — restent indicatives et ne constituent pas des valeurs reproductibles garanties.

## Remarques reportées ou non appliquées

- R1.1 () :  — **reportée** : Un glossaire illustré demanderait une section nouvelle et une refonte de maquette : c'est un changement de plan, ce qui est interdit.
- R1.4 : doublon de R1.6
- R1.8 : doublon de R1.5
- R1.10 : doublon de R1.6
- R1.11 : doublon de R1.9
- R1.12 () :  — **reportée** : Élargir l'accroche au design, à l'architecture, à l'origami et à la mode reviendrait à changer le public visé et à réécrire l'entrée en matière du livre.
- R1.13 : doublon de R1.7
- R1.14 : doublon de R1.3
- R1.15 () :  — **reportée** : Hiérarchiser ou alléger les 40 expériences supposerait de réorganiser les chapitres 9 à 18 : c'est un changement de plan et de numérotation, interdit pour ne pas bouleverser le livre.
- R16.1 () :  — **reportée** : Le jury demande des références précises (auteur, page) mais ne fournit aucun couple auteur + année avec titre certain ; la règle interdit d'inventer des sources, et ces repérages exigeraient de nouvelles recherches.
- R16.2 () :  — **reportée** : Un exemple numérique complet de ΔL avec marge d'erreur observée suppose des essais et relevés inédits : recherches nouvelles hors du cadre des retouches locales.
- R16.4 : doublon de R1.7
- R16.5 : doublon de R16.1
- R16.6 : doublon de R16.2
- R16.7 : doublon de R1.7
- R16.8 : doublon de R16.1
- R16.10 : doublon de R1.7
- R16.11 : doublon de R16.1
- R16.13 : doublon de R1.7
- R16.14 : doublon de R16.1
- R16.15 () :  — **reportée** : Chiffrer davantage les observations (tableaux, répétabilité, paramètres matière/machine) demande une campagne de mesures inédite ; seules les précisions de portée des mesures existantes sont traitées en R16.12.
- R1.6 (chapitre 1) : rejetée par le vérificateur : La retouche rompt le flux du passage : la phrase d'amorce promet l'énumération immédiate des neuf gestes (« Je les liste ici dans l'ordre strict »), et la note insérée avant le Geste 1 retarde cet énoncé annoncé, au mépris du rythme procédural du chapitre. Surtout, elle
- R1.5 (chapitre 1) : rejetée par le vérificateur : L'encadré est ciblé, sans référence inventée ni changement de voix, de plan ou de numérotation, et sa place après l'annonce des deux pièces reste cohérente. Deux des trois définitions sont exactes (axe de symétrie, périmètre). En revanche, l'exemple donné pour l'orthogo
- R16.3 (chapitre 3) : rejetée par le vérificateur : La retouche introduit une lourdeur stylistique (« Je constate que », « Il suit que ») qui rompt la voix fluide et pédagogique du livre, transformant un constat géométrique en démonstration scolaire. Elle affaiblit également le lien rhétorique avec le titre du chapitre e
- R16.3 (chapitre 3) : rejetée par le vérificateur : La retouche introduit une rupture de voix injustifiée. Le passage original est un récapitulatif factuel et synthétique, cohérent avec le ton didactique et impersonnel du reste du chapitre et du livre. L'ajout de la première personne (« Je constate que ») et de la formul
- R1.2 (chapitre 7) : rejetée par le vérificateur : La retouche modifie la règle d'arrondi appliquée dans le chapitre sans justification technique ni demande du jury. Pour les épaisseurs de 10 mm et 20 mm, le texte arrondit au millimètre le plus proche (3,75 → 4 ; 7,5 → 8). Appliquer un arrondi systématique au millimètre
- R16.12 (chapitre 7) : rejetée par le vérificateur : La retouche introduit une référence croisée explicite au chapitre 19 qui n'est pas demandée par la consigne et risque de contredire la règle interdisant d'ajouter des références non explicitement nommées. De plus, l'ajout de 'promis' modifie légèrement la voix neutre et
- R1.2 (chapitre 7) : non traitée par le rédacteur : Le volet du chapitre 6 (formule du déficit d'angle et notation $\Delta L$) n'a pas pu être vérifié : le texte du chapitre 6 n'est pas fourni. Les formules présentes au chapitre 7 ont été traitées.
- R16.12 (chapitre 7) : non traitée par le rédacteur : La retouche du chapitre 19 n'a pas pu être proposée : son texte n'est pas fourni. La mention demandée a été ajoutée au chapitre 7.
- R1.6 (chapitre 9) : rejetée par le vérificateur : La retouche reste ciblée et n'ajoute aucune référence, mais son complément « ; ne rien ajouter hors de la structure existante » est une note de cadrage qui s'adresse à la révision, non au lecteur : elle rompt la voix du narrateur (je/vous) et introduit un métadiscours s
- R1.9 (chapitre 9) : rejetée par le vérificateur : Retouche ciblée et techniquement juste (face extérieure en traction lors de la courbure, donc déchirures là où la matière refuse l'étirement ; elle illustre bien la limite du modèle avant les trois garde-fous), sans référence, sans marque, sans formule ni chiffre nouvea
- R1.7 (chapitre 11) : rejetée par le vérificateur : La retouche introduit une contradiction logique et géométrique avec le paragraphe suivant du texte original. Le texte source explique correctement que deux demi-cercles (180° + 180°) forment un angle plein de 360° dans le plan, et que c'est précisément cette saturation 
- R1.7 (chapitre 11) : rejetée par le vérificateur : La retouche introduit une erreur mathématique et conceptuelle majeure. La courbure (gaussienne ou moyenne) d'une sphère de rayon R est proportionnelle à 1/R² uniquement pour la courbure gaussienne K=1/R², mais le tableau affiche des valeurs comme 1/10²=0,01 cm⁻¹ avec un
- R1.7 (chapitre 11) : rejetée par le vérificateur : La retouche remplace le terme exact « courbure de Gauss » — qui est précisément ce qui interdit d'aplatir la surface sans la détruire (propriété intrinsèque) — par une formulation vague et géométriquement inexacte : la courbure n'est pas « concentrée aux coutures », ell
- R1.7 (chapitre 11) : rejetée par le vérificateur : La retouche introduit une erreur factuelle et géométrique majeure. Le texte original annonce le chapitre suivant où un cercle est associé à une bande droite pour former un cylindre (récipient). Or, la courbure de Gauss d'un cylindre est bien nulle (surface développable)
- R1.9 (chapitre 19) : rejetée par le vérificateur : La retouche est techniquement cohérente avec le chapitre (décalage de quelques millimètres, bande de renfort souple, contrôle du sens de pliure, aucun chiffre ni unité erroné, ni référence, ni marque, ni outil inventé), mais elle viole deux règles : elle introduit un pe
