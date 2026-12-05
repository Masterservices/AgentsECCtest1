# Corrigés détaillés des exercices

Chaque corrigé a été rédigé puis relu par un second correcteur ; les calculs numériques ont été recalculés. Pour les exercices expérimentaux, le corrigé décrit la démarche et les résultats attendus, sans inventer de mesures.

## Chapitre 1 — Le sable n'est pas encore du silicium

### Exercice 1 — Masse d'un wafer et comparaison d'échelle

**1. Calcul du volume et de la masse du wafer de 300 mm**
Le wafer est modélisé comme un cylindre de rayon $r = 15 \text{ cm}$ et d'épaisseur $h = 0,0775 \text{ cm}$.
$$V_{wafer} = \pi r^2 h = \pi \times (15)^2 \times 0,0775 \approx 54,78 \text{ cm}^3$$
Avec la densité du silicium $\rho = 2,33 \text{ g/cm}^3$, la masse est :
$$m_{wafer} = V_{wafer} \times \rho = 54,78 \times 2,33 \approx 127,6 \text{ g}$$
L'ordre de grandeur est bien de $1,3 \times 10^2 \text{ g}$ (soit environ 128 g), ce qui correspond au repère du chapitre.

**2. Calcul pour la plaquette de laboratoire**
La plaquette est un carré de côté $c = 2 \text{ cm}$ et de même épaisseur $h = 0,0775 \text{ cm}$.
$$V_{lab} = c^2 \times h = 2^2 \times 0,0775 = 0,31 \text{ cm}^3$$
$$m_{lab} = V_{lab} \times \rho = 0,31 \times 2,33 \approx 0,72 \text{ g}$$
*Note sur l'incohérence du texte* : Le chapitre indique « environ 0,2 cm³ » et « un peu moins de 0,5 g ». Ces valeurs correspondent à une approximation ou à des dimensions réelles légèrement inférieures (par exemple, une plaquette de 1,6 cm de côté). Le calcul rigoureux avec les données fournies donne bien $0,31 \text{ cm}^3$ et $0,72 \text{ g}$.

**3. Rapport des masses et puissances de dix**
En utilisant les valeurs rigoureusement calculées :
$$\text{Rapport} = \frac{m_{wafer}}{m_{lab}} = \frac{127,6}{0,72} \approx 177 \text{ soit } \approx 1,8 \times 10^2$$
Le texte annonce un rapport d'environ 250 (soit $2,5 \times 10^2$). Cet écart s'explique par l'approximation interne du texte : si l'on utilise son volume arrondi de $0,2 \text{ cm}^3$ (ou une masse de 0,5 g), le rapport devient $55 / 0,22 \approx 250$. La puissance de dix issue du calcul exact est de l'ordre de $10^2$.

**4. Principale source d'incertitude**
La principale source d'incertitude de ce calcul réside dans l'**idéalisation géométrique** et la **précision des constantes**.
- *Géométrie* : La formule $V = \pi r^2 h$ suppose un cylindre mathématique parfait. Or, le chapitre précise que le wafer réel possède des bords arrondis, une encoche et une exclusion de bord, ce qui réduit son volume réel par rapport au cylindre plein.
- *Constantes* : L'épaisseur et la densité sont des ordres de grandeur. De plus, l'épaisseur n'est pas strictement uniforme. Le calcul fournit donc une estimation théorique très proche, mais légèrement supérieure à la masse réelle.

### Exercice 2 — La chaîne annotée

Puisqu'il s'agit d'un exercice de schématisation, voici la description structurée de la chaîne à tracer de gauche à droite, avec les annotations attendues pour chaque flèche.

**1. Quartz $\rightarrow$ Silicium métallurgique**
- **Nature** : Thermique (four à arc, 1700–2000 °C) et Chimique (réduction, changement de liaisons).
- **Impureté cible** : L'**oxygène**, arraché par le carbone sous forme de gaz (CO) qui s'échappe.

**2. Silicium métallurgique $\rightarrow$ Silicium électronique (polycristallin)**
Cette étape comporte plusieurs sous-transformations qu'il faut distinguer :
- *Synthèse du trichlorosilane* : **Chimique** (création de nouvelles liaisons Si-Cl).
- *Distillation* : **Thermique / Physique** (séparation par volatilité via un gradient de température, sans changer les liaisons). **Cibles** : chlorures métalliques, bore et phosphore.
- *Dépôt en phase vapeur (tiges ou lit fluidisé)* : **Thermique et Chimique** (décomposition du gaz vers 1100 °C pour revenir au silicium solide).

**3. Silicium électronique $\rightarrow$ Lingot**
- **Nature** : Thermique (fusion à 1414 °C et solidification) et Mécanique (traction et rotation du germe).
- **Impuretés / Défauts cibles** : Les **dislocations** (éliminées par le col) et la **ségrégation de queue** (la queue du lingot, où les impuretés se concentrent, est coupée).

**4. Lingot $\rightarrow$ Wafer**
- **Nature** : Mécanique (sciage à fil, rectification, polissage) et Chimique (attaque chimique pour dissoudre les couches endommagées).
- **Impuretés / Défauts cibles** : Les **dommages de sciage** et les **particules** de surface.

**Annotation finale sous le Wafer**
- **Le dopage volontaire** : Certaines impuretés (bore ou phosphore) ne sont pas éliminées mais **rendues utiles**. Elles sont ajoutées dans le creuset lors de la croissance du lingot pour fixer la résistivité de départ (type p ou n) et préparer le terrain électrique avant la fabrication de la grille.

### Exercice 3 — Les neuf chiffres ne suffisent pas

**Exemple de réponse modèle**
« Une pureté de neuf '9' ($99,9999999\,\%$) correspond à une fraction d'impureté de $10^{-9}$, ce qui, multiplié par la densité atomique du silicium ($5 \times 10^{22}$ atomes/cm³), laisse tout de même environ $5 \times 10^{13}$ atomes étrangers par cm³. Bien que ce résidu soit environ deux cents fois inférieur à la concentration typique d'un dopant volontaire ($1,3 \times 10^{16}$ cm⁻³ pour $1\,\Omega\cdot$cm), il n'est pas nul et peut entraîner des effets de compensation électrique. Enfin, la pureté est une moyenne statistique sur un volume, alors qu'un transistor juge un point précis : une seule particule ou un seul défaut cristallin localisé suffit à compromettre le fonctionnement du circuit. »

**Analyse pédagogique et critères d'une bonne réponse**
L'exercice teste la capacité à passer d'un pourcentage de raffinerie à une réalité physique et électrique.
1. **La conversion (Phrase 1)** : L'étudiant doit mobiliser la densité atomique donnée dans le cours ($5 \times 10^{22}$ atomes/cm³). Multiplier $5 \times 10^{22}$ par $10^{-9}$ donne $5 \times 10^{13}$ atomes/cm³. C'est un nombre gigantesque à l'échelle humaine, ce qui brise l'illusion du mot « pur ».
2. **La comparaison (Phrase 2)** : Il faut comparer ce résidu au dopant de départ. Le texte donne $1,3 \times 10^{16}$ cm⁻³ pour un silicium de $1\,\Omega\cdot$cm. Le rapport est d'environ $200$ à $300$. Le résidu est donc minoritaire, mais le texte rappelle la notion de **compensation** : si le résidu est de type opposé au dopant, il modifie la résistivité nette.
3. **La moyenne vs le local (Phrase 3)** : C'est le cœur du chapitre. Le texte affirme : « La pureté annoncée est une affirmation sur un volume ; le circuit, lui, est une affirmation sur un point. » Une bonne réponse doit souligner que la statistique moyenne ne protège pas contre un défaut local (une particule sur la grille, un joint de grain dans le canal) qui, lui, a un impact binaire et fatal sur le composant.

**Erreurs fréquentes à éviter**
- Se contenter de dire « il reste des impuretés » sans donner l'ordre de grandeur ($5 \times 10^{13}$ cm⁻³).
- Oublier de mentionner le dopant volontaire comme point de comparaison.
- Confondre la pureté chimique (atomes étrangers) avec la perfection cristalline (défauts, lacunes, dislocations), bien que les deux soient critiques pour le circuit.

## Chapitre 2 — La pureté comme discipline

### Exercice 1 — Trois contaminants imaginaires

### Corrigé détaillé

**1. Classification des contaminants**

- **Élément A** : Il possède 5 électrons de valence et un niveau à 45 meV sous la bande de conduction ($E_C$). C'est un **donneur peu profond** (similaire au phosphore).
- **Élément B** : Il possède 3 électrons de valence et un niveau à 45 meV au-dessus de la bande de valence ($E_V$). C'est un **accepteur peu profond** (similaire au bore ou à l'aluminium).
- **Élément C** : Métal de transition interstitiel avec un niveau profond au milieu de la bande interdite et une forte section de capture. C'est un **piège profond** (centre de recombinaison).

**2. Effet sur la conductivité du silicium de type p ($N_A = 10^{16} \text{ cm}^{-3}$)**

La conductivité est donnée par $\sigma = q \cdot p \cdot \mu_p$ (les électrons libres sont négligeables dans ce matériau de type p).

- **Avec l'élément A (donneur)** : Il compense les accepteurs. La concentration de trous libres devient $p \approx N_A - N_D$. Comme $p$ diminue, la conductivité **diminue** (la résistivité augmente). La sonde à quatre points le détecte facilement.
- **Avec l'élément B (accepteur)** : Il s'ajoute au dopage initial. $p \approx N_A + N_B$. La concentration de trous augmente, donc la conductivité **augmente** (la résistivité diminue).
- **Avec l'élément C (piège)** : Les niveaux profonds ne s'ionisent pas pour fournir des porteurs libres à température ambiante. La concentration de trous $p$ reste inchangée. La conductivité ne montre **aucun changement notable** à la sonde à quatre points. *Attention* : la durée de vie des porteurs minoritaires, elle, s'effondre, mais cela nécessite une autre mesure (ex. photovoltage de surface ou DLTS).

**3. Effet d'une compensation partielle (A et B à concentrations comparables)**

Si on introduit simultanément A et B avec $N_D \approx N_B'$, leurs effets sur la concentration de porteurs libres s'annulent : $p \approx N_A + N_B' - N_D \approx N_A$. 

Cependant, la conductivité va tout de même **diminuer légèrement**. Pourquoi ? Parce que la mobilité $\mu_p$ dépend de la concentration *totale* d'impuretés ionisées, qui agissent comme des centres de diffusion. Ici, $N_{\text{total}} = N_A + N_B' + N_D$. Le réseau est plus encombré, les porteurs sont plus diffusés, $\mu_p$ baisse, et donc $\sigma$ baisse. De plus, le matériau devient très compensé, ce qui le rend extrêmement sensible aux moindres variations de température ou à la présence de pièges.

### Exercice 2 — Lire une courbe de ségrégation

### Corrigé détaillé

**1. Tracé et description des courbes**

La loi de Scheil s'écrit : $C_s = k \cdot C_0 \cdot (1 - g)^{k-1}$.
Avec $k = 0,3$, l'exposant est $k - 1 = -0,7$.

- **Courbe de Scheil (idéale)** : À $g = 0$ (tête du lingot), $C_s = 0,3 \cdot C_0$. La courbe monte très lentement au début, puis diverge brutalement (tend vers l'infini) lorsque $g \rightarrow 1$ (queue du lingot).
- **Courbe réaliste (avec coefficient effectif $k_{\text{eff}}$)** : En raison de la couche limite et de la vitesse de tirage, $k_{\text{eff}}$ est plus grand que $k$ (par exemple $k_{\text{eff}} = 0,5$). La courbe part de plus haut ($0,5 \cdot C_0$) et l'exposant est moins négatif ($-0,5$). La montée vers la queue est donc **moins abrupte** et la concentration finale est moins extrême que dans le modèle idéal.

**2. Pourquoi la queue est contaminée et pourquoi on la coupe**

- **Contamination de la queue** : Puisque $k < 1$, le solide « refuse » l'impureté et la rejette dans le liquide. Au fur et à mesure de la solidification, le bain liquide s'enrichit continuellement. La dernière fraction solidifiée (la queue) piège ce liquide saturé en contaminants.
- **Pourquoi couper plutôt que diluer** : Les impuretés sont intégrées dans le réseau cristallin (sites substitutionnels ou interstitielles). On ne peut pas « diluer » un solide. La seule méthode pour éliminer cette zone hautement contaminée est l'usinage mécanique (la coupe).

**3. Deux paramètres de tirage modifiant la pente**

1. **La vitesse de tirage** : Si on l'augmente, l'interface avance plus vite que la diffusion des impuretés dans la couche limite. Le coefficient effectif $k_{\text{eff}}$ se rapproche de 1. *Conséquence* : la courbe s'aplatit (pente globale diminuée, départ plus haut, queue moins concentrée).
2. **L'agitation du bain (rotation du creuset / convection)** : Si on l'augmente, la couche limite s'amincit et le liquide est mieux mélangé. Le coefficient effectif $k_{\text{eff}}$ se rapproche du $k$ thermodynamique réel (0,3). *Conséquence* : la courbe retrouve une pente plus forte (départ plus bas, queue plus concentrée).

### Exercice 3 — Mini-procédure de propreté en cinq étapes

### Corrigé détaillé

**1. Tableau de la procédure de propreté**

| Étape | Risque visé | Mesure de vérification |
|---|---|---|
| 1. Contrôle de l'air ambiant (flux laminaire) | Particules en suspension retombant sur les wafers ouverts. | Compteur de particules laser (vérification de la classe ISO). |
| 2. Habillage et port de gants adaptés | Contamination humaine (ions mobiles comme le sodium, squames, organiques). | Test de surface sur un wafer témoin manipulé, analysé par TXRF ou scanner. |
| 3. Ouverture et inspection du boîtier (FOUP) | Contamination croisée, dégazage de plastiques ou résidus de lots précédents. | Wafer témoin laissé dans le boîtier vide, puis analysé (TXRF pour les métaux). |
| 4. Nettoyage de surface (ex. bain RCA) | Résidus organiques, particules ou métaux issus du transport ou du sciage. | Photovoltage de surface ou sonde à quatre points (vérification de la résistivité de surface). |
| 5. Traçabilité et enregistrement du lot | Erreur d'identité, perte de l'historique thermique ou chimique (mémoire du procédé). | Scan code-barres et validation automatique dans le système de contrôle (MES). |

**2. Phrase de conclusion (Limites de la mesure)**

La dernière mesure ne valide que l'état du wafer à l'instant précis où elle est effectuée ; elle ne garantit pas sa propreté pour la suite car la pureté n'est pas un état acquis mais une discipline continue : toute manipulation ultérieure, transport, ou étape de procédé peut réintroduire des contaminants ou des défauts, rendant nécessaire un contrôle à chaque interface critique.

## Chapitre 3 — Le lingot et ses défauts invisibles

### Exercice 1 — Deux vitesses de tirage

### a) Uniformité du dopage le long du lingot

L'uniformité du dopage dépend du coefficient de ségrégation effectif $k_{\text{eff}}$, qui relie la concentration dans le solide à celle du liquide au niveau de l'interface.

- **Tirage lent** : Le système se rapproche de l'équilibre thermodynamique. La couche limite liquide a le temps de s'enrichir en dopants (la plupart ayant un coefficient de ségrégation $k < 1$, comme l'antimoine avec $k \approx 0,07$). Ainsi, $k_{\text{eff}}$ tend vers $k$. La concentration dans le solide suit fidèlement la relation de Scheil : $$C_s(g) = k C_0 (1 - g)^{k - 1}$$ où $g$ est la fraction solidifiée. Puisque $k < 1$, l'exposant $(k-1)$ est négatif : la concentration $C_s$ augmente fortement vers la queue du lingot ($g \to 1$). Le profil axial est très marqué, ce qui nuit à l'uniformité.
- **Tirage rapide** : L'interface avance vite, la couche limite n'a pas le temps de s'enrichir par diffusion. Le liquide au contact du solide garde une composition proche du bain, donc $k_{\text{eff}}$ tend vers $1$. Le profil de dopage s'aplatit et devient beaucoup plus uniforme le long de l'axe.

### b) Risques cristallins et chimiques

La vitesse de tirage $V$ modifie directement le rapport $V/G$ (où $G$ est le gradient thermique axial à l'interface).

- **Tirage rapide** : Le rapport $V/G$ augmente. S'il dépasse la valeur critique (de l'ordre de $0,1$ à $0,15 \text{ mm}^2/(\text{min}\cdot\text{K})$), le cristal devient sursaturé en lacunes, favorisant la formation de cavités (*voids* ou COP). De plus, la chaleur latente de fusion ($50 \text{ kJ/mol}$) doit être évacuée ; si $V$ est trop élevée, l'interface se courbe, devient instable, et des défauts étendus (macles, dislocations) apparaissent.
- **Tirage lent** : Le rapport $V/G$ est faible, ce qui favorise cette fois les atomes interstitiels et leurs amas (boucles de dislocations). Chimiquement, le séjour prolongé à haute température ($1420 \text{ °C}$) accroît la dissolution de l'oxygène du creuset de quartz et peut provoquer l'évaporation de certains dopants. La productivité s'effondre également.

### c) Effet de la rotation du creuset et du germe

La rotation (en sens opposés) brasse le bain, ce qui homogénéise la température et amincit la couche limite liquide. En réduisant l'épaisseur de cette couche, on force $k_{\text{eff}}$ à se rapprocher de $k$ même à des vitesses modérées, accentuant ainsi la ségrégation axiale. Cependant, un brassage trop énergique rend l'écoulement instable (tourbillons), créant des oscillations de température à l'interface. Ces oscillations s'impriment dans le cristal sous forme de stries de croissance (variations microscopiques de dopage).

### Exercice 2 — Lire un lingot

L'analyse d'un lingot nécessite de le découper en zones thermiques et mécaniques distinctes. Voici les zones où l'on attend le plus de défauts, avec leurs justifications :

1. **Le germe et le début du col** : C'est la zone de transmission des défauts initiaux. Le germe peut contenir des dislocations héritées. Le col (*necking*) est tiré très vite et très fin pour forcer ces dislocations à glisser vers la surface libre et s'y annihiler. Si le col est mal réalisé, les dislocations se propagent dans tout le lingot.
2. **L'épaule** : Zone de transition où le diamètre passe de quelques millimètres à la taille finale (ex. $300 \text{ mm}$). Ce changement brutal modifie le champ thermique et le rapport $V/G$. C'est une zone critique pour la génération de nouvelles dislocations dues aux contraintes thermiques.
3. **Le corps du cylindre** : Bien que le diamètre soit stabilisé, c'est ici qu'on observe les stries de croissance (variations de dopage) dues aux oscillations de température causées par le brassage du bain ou les instabilités de la régulation. La périphérie du corps est aussi soumise aux plus forts gradients thermiques de refroidissement, ce qui peut y concentrer les contraintes résiduelles et les précipités.
4. **La queue** : C'est la zone de rejet. Les dopants à faible coefficient de ségrégation (comme l'antimoine, $k \approx 0,07$, ou le phosphore, $k \approx 0,35$) ainsi que le carbone ($k \approx 0,07$) s'y accumulent massivement selon la loi de Scheil. La résistivité y est hors spécification. Dans le cas d'une croissance par zone fondue (FZ), les impuretés métalliques balayées s'y concentrent également.
5. **Périphérie globale** : Lors du refroidissement, la surface se contracte avant le cœur, générant des contraintes mécaniques qui peuvent dépasser la limite élastique et créer des dislocations ou des boucles d'interstitiels en périphérie.

*Conclusion* : Un schéma de lingot ne se lit pas comme un cylindre homogène, mais comme une suite de régimes thermiques successifs qui laissent chacun une signature defectuelle spécifique.

### Exercice 3 — Le polissage n'est pas cosmétique

**Exercice de rédaction et d'argumentation**

*Critères d'une bonne réponse :*
- Identifier la nature de la couche laissée par le meulage (micro-fissures, contraintes, déformations plastiques).
- Lier ces défauts de surface à leurs conséquences sur au moins trois étapes majeures du procédé (oxydation, implantation, lithographie).
- Conclure sur le rôle fonctionnel de la surface (contrat implicite avec le procédé).

*Exemple de réponse modèle :*

« Supprimer le polissage chimio-mécanique (CMP) reviendrait à conserver la couche endommagée laissée par le meulage, qui contient des micro-fissures, du silicium déformé plastiquement et des contraintes résiduelles. Cette couche n'est pas cosmétique, elle interagit physiquement et chimiquement avec les étapes ultérieures.

Premièrement, lors de la croissance de l'oxyde de grille, l'oxydation thermique consomme du silicium. Sur une surface endommagée, la cinétique d'oxydation devient locale et hétérogène, créant une interface $\text{Si/SiO}_2$ rugueuse et peuplée de défauts. Cela dégrade l'intégrité diélectrique de l'oxyde, augmente les courants de fuite et modifie la tension de seuil des transistors.

Deuxièmement, l'implantation ionique des jonctions repose sur un parcours calculé depuis une surface plane. Une rugosité résiduelle rend la profondeur effective des dopants incertaine, créant des jonctions irrégulières. De plus, les zones endommagées servent de sites de nucléation préférentiels pour les précipités d'oxygène. Au lieu d'être confinés dans le volume pour le *gettering* interne, ces précipités se formeraient dans la zone active, ruinant le dispositif.

Enfin, lors de la lithographie, une rugosité même de l'ordre du nanomètre agit comme un masque de phase aléatoire ou diffuse la lumière, détruisant la résolution. Le CMP retire cette mémoire mécanique pour offrir au procédé une surface dont le réseau cristallin est intact, seule condition pour que les géométries dessinées par les masques soient fidèlement transcrites. »

## Chapitre 6 — La grille face au canal court

### Exercice 1 — Deux profils de potentiel

### Démarche et construction des graphiques

L'exercice demande de représenter le potentiel électrostatique $\psi(x)$ le long du canal. Selon le texte, pour les électrons, ce potentiel forme une « colline » qui agit comme une barrière d'énergie. L'axe des ordonnées représente donc cette barrière (potentiel croissant vers le haut), et l'axe des abscisses va de la Source ($x=0$) au Drain ($x=L_{eff}$). La grille est polarisée sous le seuil ($V_{GS} < V_T$), ce qui signifie que le canal n'est pas inversé et que la barrière est haute.

#### 1. Transistor à canal long ($L_{eff} \gg \lambda$)
- **Courbe 1 (Faible $V_{DS}$)** : Le potentiel monte abruptement depuis la source, forme un plateau horizontal sur la majeure partie du canal, puis redescend vers le drain. 
- **Courbe 2 (Fort $V_{DS}$)** : La courbe est superposée à la Courbe 1 sur toute la première moitié du canal. Près du drain, le potentiel chute plus brutalement. 
- **Annotations** : 
  - *Sommet de la barrière* : Il se situe sur le plateau, légèrement côté source. Sa hauteur est identique sur les deux courbes.
  - *Zone d'influence de la grille* : Elle couvre tout le plateau central, là où le potentiel est plat.
  - *Distance d'influence du drain* : Elle est confinée à l'extrême droite du graphique, sur une distance $\lambda$ très petite devant $L_{eff}$.

#### 2. Transistor à canal court ($L_{eff} \sim \lambda$)
- **Courbe 1 (Faible $V_{DS}$)** : Le potentiel monte depuis la source et redescend immédiatement vers le drain sans former de plateau. Le sommet est plus bas que dans le cas long (à cause du partage de charge) et les influences de la source et du drain se chevauchent.
- **Courbe 2 (Fort $V_{DS}$)** : Le drain « creuse » le potentiel de son côté, et ce creusement se propage vers l'amont sur une distance $\lambda$ qui est ici comparable à $L_{eff}$. La colline est donc abaissée et asymétrique.
- **Annotations** :
  - *Sommet de la barrière* : Il est nettement plus bas sur la Courbe 2 que sur la Courbe 1 (c'est le DIBL). De plus, ce sommet (le col) s'est déplacé vers le drain.
  - *Zone d'influence de la grille* : Elle est réduite à la portion centrale résiduelle, là où les champs de la source et du drain s'atténuent.
  - *Distance d'influence du drain* : Elle s'étend sur $\lambda$ depuis le drain, mais comme $\lambda \approx L_{eff}/2$, cette zone recouvre directement le sommet de la barrière.

### Ce qu'il faut retenir
Le canal long protège le sommet de la barrière de l'influence du drain : la grille décide seule de la hauteur de la colline. Le canal court expose le sommet de la barrière au champ du drain, ce qui l'abaisse et le déplace, détruisant la fonction d'interrupteur commandé.

### Exercice 2 — Quatre phrases sur la tension d'alimentation

### Réponse modèle

Baisser la tension d'alimentation réduit le champ de drain et donc le DIBL, mais cela dégrade simultanément le courant d'allumage, ce qui pousse les concepteurs à abaisser la tension de seuil pour maintenir les performances.
Or, le courant de fuite sous le seuil dépend exponentiellement de cette tension de seuil, et la pente sous le seuil, fixée par la température et le couplage capacitif, ne peut pas être améliorée par la simple réduction de la tension d'alimentation.
De plus, d'autres mécanismes de fuite, comme la tunnelisation directe à travers l'oxyde de grille ou la tunnelisation bande à bande aux jonctions, dépendent du champ électrique local et de l'épaisseur des isolants plutôt que de la tension d'alimentation globale du circuit.
Enfin, réduire l'alimentation oblige à diminuer la marge de bruit du dispositif, le rendant plus vulnérable aux perturbations sans pour autant supprimer la puissance statique générée par l'accumulation de ces fuites incompressibles.

### Critères d'une bonne réponse
1. **Contrainte de forme** : Exactement quatre phrases (quatre points finaux). Ni trois, ni cinq.
2. **Courant d'allumage** : Mention explicite du fait que baisser $V_{DD}$ réduit le courant d'allumage ($I_{on}$), ce qui oblige à compenser en baissant $V_T$.
3. **Pente sous le seuil** : Mention explicite que la pente sous le seuil ($SS$ ou $n \cdot kT/q$) est une limite physique (thermique et capacitive) indépendante de $V_{DD}$.
4. **Autre mécanisme de fuite** : Citation d'au moins un mécanisme autre que le DIBL (tunnelisation de grille, GIDL, fuite de jonction, BTBT).
5. **Cohérence avec le chapitre** : Reprise de l'idée que réduire l'alimentation est un « déplacement du compromis, pas sa disparition ».

### Exercice 3 — Trois mesures à faible courant

### Démarche attendue et mesures proposées

#### Mesure 1 : Extraction du DIBL (Abaissement de la barrière induit par le drain)
- **Paramètre varié** : La tension de drain $V_{DS}$. On trace deux courbes $I_D(V_{GS})$ en régime sous le seuil : l'une à faible $V_{DS}$ (ex. $50 \text{ mV}$) et l'autre à $V_{DS}$ nominal (tension d'alimentation).
- **Ce que l'on relève** : La tension de grille $V_{GS}$ nécessaire pour atteindre un courant de référence constant $I_{ref}$ (par exemple $100 \text{ nA} \cdot \mu\text{m}^{-1}$) sur les deux courbes.
- **Symptôme d'alerte** : Un décalage $\Delta V_T$ important entre les deux courbes. La valeur théorique attendue pour un transistor long bien contrôlé est proche de $0 \text{ mV/V}$. Un transistor court dégradé présentera un DIBL ($-\Delta V_T / \Delta V_{DS}$) de plusieurs dizaines de $\text{mV/V}$, indiquant que le drain abaisse la barrière à la place de la grille.
- **Erreurs fréquentes** : Choisir un courant de référence trop élevé (en inversion forte) où le DIBL est masqué par la résistance série, ou trop faible (noyé dans le bruit de mesure). Oublier de normaliser le courant par la largeur du transistor.

#### Mesure 2 : Pente sous le seuil (Subthreshold Swing, SS)
- **Paramètre varié** : La tension de grille $V_{GS}$, balayée en régime de faible inversion, à $V_{DS}$ faible et constant pour s'affranchir du DIBL.
- **Ce que l'on relève** : Le courant de drain $I_D$ en échelle logarithmique en fonction de $V_{GS}$. On extrait la pente inverse : $SS = \partial V_{GS} / \partial (\log_{10} I_D)$.
- **Symptôme d'alerte** : Une valeur de $SS$ nettement supérieure à la limite thermodynamique. À $25^\circ\text{C}$, la valeur théorique minimale est $60 \text{ mV/décade}$ (soit $\ln(10) \cdot kT/q$). Un transistor court avec un mauvais couplage électrostatique aura une pente de $70$ à $100 \text{ mV/décade}$ ou plus, signant une perte de netteté de l'interrupteur.
- **Erreurs fréquentes** : Extraire la pente sur une seule décade trop proche du bruit de fond, ou ne pas préciser la température (la limite théorique monte à environ $79 \text{ mV/décade}$ à $125^\circ\text{C}$, ce n'est pas une dégradation du procédé mais la physique thermique).

#### Mesure 3 : Conductance de sortie en faible inversion (Fuite vs $V_{DS}$)
- **Paramètre varié** : La tension de drain $V_{DS}$, balayée de $0$ à la tension maximale, tandis que la grille est maintenue à $V_{GS} = 0 \text{ V}$ (ou une tension fixée sous le seuil).
- **Ce que l'on relève** : L'évolution du courant de fuite $I_{off}$ en fonction de $V_{DS}$.
- **Symptôme d'alerte** : Dans un transistor long idéal, le courant sous le seuil sature rapidement dès que $V_{DS} > 3 \text{ ou } 4 \cdot kT/q$ (environ $100 \text{ mV}$), car le drain se contente d'être une « sortie ouverte ». Si le courant continue de croître exponentiellement avec $V_{DS}$ à $V_{GS}$ fixé, c'est le symptôme d'un DIBL sévère, d'un effet de queue, ou d'un début de *punch-through* (les déplétions source et drain se rejoignent sous la grille).
- **Erreurs fréquentes** : Confondre cette fuite de canal avec le courant de fuite de la jonction de drain (qui augmente avec la racine carrée de la polarisation inverse) ou le GIDL (qui apparaît à fort champ près de la grille). Il faut bien s'assurer de mesurer le courant traversant le canal.

## Chapitre 7 — De la grille plate à la grille enveloppante

### Exercice 1 — Compter les faces de commande

**Démarche attendue pour les schémas**
L'étudiant doit produire trois coupes transversales schématiques :
- *Planaire* : un substrat, une couche d'oxyde, une grille au-dessus. Le canal est l'interface horizontale.
- *Ailette (FinFET)* : une lame verticale de silicium. La grille l'enserre sur les deux flancs et le sommet.
- *Feuillets empilés (Nanosheet)* : trois lames horizontales suspendues, séparées par du vide (ou de l'isolant sacrifié), la grille remplissant tout l'espace autour de chaque lame.

**1. Nombre de contacts grille-canal**
- *Planaire* : **1 face** (l'interface supérieure).
- *Ailette* : **3 faces** (les deux parois latérales et le sommet). La base reste hors du contrôle de la grille.
- *Feuillets* : **4 faces par feuillet** (haut, bas, et les deux côtés). Pour $N=3$ feuillets, on compte donc $3 \times 4 = 12$ interfaces de commande.

**2. Chemin du champ du drain**
- *Planaire* : Le champ du drain remonte sous la couche d'inversion, en passant par le volume de silicium non surveillé (sous le canal). C'est la cause du DIBL.
- *Enveloppé (feuillets)* : Le champ du drain est bloqué de tous les côtés par la grille. Les lignes de champ se terminent sur le métal de grille plutôt que de remonter vers la source. La longueur naturelle $\lambda$ s'en trouve réduite.

**3. Largeur effective ($W_{eff}$)**
- *Planaire* : $W_{eff} = W$
- *Ailette* : $W_{eff} \approx 2H + t$
- *Empilement de feuillets* : $W_{eff} \approx N \cdot 2(W + t)$

**4. Vérification de l'intuition**
À empreinte au sol égale (la surface occupée sur le substrat ne change pas), l'ajout de feuillets ($N$) multiplie linéairement la largeur effective $W_{eff}$. On augmente ainsi le courant disponible sans agrandir la surface du circuit, ce qui est le principal avantage géométrique de cette architecture.

### Exercice 2 — Contrôle et capacité

**Exemple de réponse modèle (rédaction attendue)**

Envelopper le canal améliore le contrôle électrostatique car la grille capte les lignes de champ du drain sur tout son pourtour. La longueur naturelle $\lambda \approx \sqrt{(\varepsilon_{Si}/\varepsilon_{ox}) \cdot t_{ox} \cdot t_{Si}}$ dépend de l'épaisseur du canal ; en multipliant les faces, la dimension effective qui subit le champ du drain est mieux maîtrisée, ce qui réduit le DIBL. Cependant, cette opération augmente mécaniquement la capacité de grille, donnée par $C_{gg} \approx C_{ox} \cdot W_{eff} \cdot L$, car la surface d'oxyde face au canal explose sans que l'empreinte au sol ne change.

Numériquement, pour un planaire de largeur $W = 40$ nm, $W_{eff} = 40$ nm. Pour une ailette ($H=40$ nm, $t=8$ nm), $W_{eff} \approx 2(40) + 8 = 88$ nm. Pour trois feuillets ($W=40$ nm, $t=5$ nm), $W_{eff} \approx 3 \times 2(40 + 5) = 270$ nm. La capacité par empreinte est donc multipliée par $2,2$ (ailette) à $6,75$ (feuillets) par rapport au planaire.

L'énergie dynamique de commutation est $P_{dyn} = \alpha \cdot C \cdot V^2 \cdot f$. Une capacité plus élevée n'est acceptable que si le courant $I$ croît au moins aussi vite, de sorte que le retard de commutation, proportionnel au rapport $CV/I$, ne se dégrade pas. Si le courant n'augmente pas autant que la capacité (à cause de résistances de contact ou de mobilité dégradée), le gain de vitesse est annulé et la consommation énergétique par opération augmente.

**Critères d'une bonne réponse :**
- Mentionner explicitement les formules de $\lambda$, $C_{gg}$ et $P_{dyn}$.
- Fournir les trois calculs de $W_{eff}$ avec les unités (nm).
- Expliquer le compromis $CV/I$ : la capacité n'est un penalty que si le courant ne suit pas.
- Respecter la contrainte de longueur (environ 15 lignes).

## Chapitre 8 — L'interrupteur imparfait et le budget d'énergie

### Exercice 1 — La puissance d'une capacité

**Données et conversion des unités :**
- Capacité : $C = 200 \text{ fF} = 200 \times 10^{-15} \text{ F} = 2 \times 10^{-13} \text{ F}$.
- Facteur d'activité : $\alpha = 0,25$.
- Fréquence : $f = 2 \text{ GHz} = 2 \times 10^9 \text{ Hz}$.

La formule de la puissance dynamique donnée dans le chapitre est :
$$P_{dyn} = \alpha C V^2 f$$

**a. Puissance dynamique sous $V = 0,9 \text{ V}$**
Application numérique :
$$P_{dyn} = 0,25 \times (2 \times 10^{-13}) \times (0,9)^2 \times (2 \times 10^9)$$
$$P_{dyn} = 0,25 \times 2 \times 10^{-13} \times 0,81 \times 2 \times 10^9$$
$$P_{dyn} = 0,81 \times 10^{-4} \text{ W} = 8,1 \times 10^{-5} \text{ W}$$
Soit **$81 \text{ \mu W}$**.

**b. Puissance dynamique sous $V = 0,6 \text{ V}$**
Application numérique :
$$P_{dyn} = 0,25 \times (2 \times 10^{-13}) \times (0,6)^2 \times (2 \times 10^9)$$
$$P_{dyn} = 0,25 \times 2 \times 10^{-13} \times 0,36 \times 2 \times 10^9$$
$$P_{dyn} = 0,36 \times 10^{-4} \text{ W} = 3,6 \times 10^{-5} \text{ W}$$
Soit **$36 \text{ \mu W}$**.

**c. Énergie moyenne par cycle et commentaire**
L'énergie dissipée par cycle s'obtient en divisant la puissance par la fréquence (ou en multipliant par la période $T = 1/f$) :
$$E_{cycle} = \frac{P_{dyn}}{f} = \alpha C V^2$$
- À $0,9 \text{ V}$ : $E_{cycle} = \frac{8,1 \times 10^{-5}}{2 \times 10^9} = 4,05 \times 10^{-14} \text{ J}$, soit **$40,5 \text{ fJ}$**.
- À $0,6 \text{ V}$ : $E_{cycle} = \frac{3,6 \times 10^{-5}}{2 \times 10^9} = 1,8 \times 10^{-14} \text{ J}$, soit **$18 \text{ fJ}$**.

**Commentaire sur le rapport :**
Le rapport des énergies (ou des puissances) est exactement le rapport des carrés des tensions :
$$\frac{E_{0,6}}{E_{0,9}} = \left(\frac{0,6}{0,9}\right)^2 = \left(\frac{2}{3}\right)^2 = \frac{4}{9} \approx 0,44$$
Une baisse de tension d'un tiers (de $0,9 \text{ V}$ à $0,6 \text{ V}$) réduit la puissance dynamique de plus de la moitié ($55,5 \%$ d'économie). C'est la conséquence directe de la dépendance au carré de $V$ dans la formule. 

De plus, on observe que l'énergie par cycle ($\alpha C V^2$) est indépendante de la fréquence $f$. Si l'on modifiait uniquement la fréquence sans toucher à la tension, la puissance instantanée changerait, mais l'énergie dépensée pour accomplir le même nombre de cycles resterait identique. Enfin, rappelons que sur un cycle complet (charge puis décharge), la source fournit $CV^2$ et le circuit dissipe cette même énergie, moitié dans le transistor de charge, moitié dans le transistor de décharge.

### Exercice 2 — Le scénario du catalogueur imaginaire

**Données du problème :**
- Phase active : durée $t_a = 200 \text{ ms} = 0,2 \text{ s}$, puissance totale $P_{tot,a} = 60 \text{ W}$, puissance de fuite $P_{fuite,a} = 12 \text{ W}$.
- Phase de veille : durée $t_v = 1,8 \text{ s}$, puissance de fuite $P_{fuite,v} = 0,4 \text{ W}$ (horloge arrêtée, donc puissance dynamique nulle).

**a. Séparation des énergies dynamique et statique sur les 2 s**
La puissance dynamique pendant la phase active est la différence entre la puissance totale et la puissance de fuite :
$$P_{dyn,a} = P_{tot,a} - P_{fuite,a} = 60 - 12 = 48 \text{ W}$$

L'énergie dynamique (la « note de déplacement ») n'est consommée que pendant la phase active :
$$E_{dyn} = P_{dyn,a} \times t_a = 48 \times 0,2 = \mathbf{9,6 \text{ J}}$$

L'énergie statique (le « loyer ») est consommée pendant les deux phases :
$$E_{stat} = (P_{fuite,a} \times t_a) + (P_{fuite,v} \times t_v)$$
$$E_{stat} = (12 \times 0,2) + (0,4 \times 1,8) = 2,4 + 0,72 = \mathbf{3,12 \text{ J}}$$

**b. Proportion de la fuite dans le budget total**
L'énergie totale dépensée sur les 2 secondes est :
$$E_{tot} = E_{dyn} + E_{stat} = 9,6 + 3,12 = 12,72 \text{ J}$$
La proportion représentée par la fuite est :
$$\frac{E_{stat}}{E_{tot}} = \frac{3,12}{12,72} \approx 0,245$$
La fuite représente donc **environ $24,5 \%$** (soit un quart) de l'énergie totale.

**c. Ajout du *power gating* en veille**
Le *power gating* réduit la fuite en veille à $P'_{fuite,v} = 0,01 \text{ W}$. La fuite pendant la phase active reste inchangée.
Nouvelle énergie statique :
$$E'_{stat} = 2,4 + (0,01 \times 1,8) = 2,4 + 0,018 = 2,418 \text{ J}$$
Nouveau total :
$$E'_{tot} = E_{dyn} + E'_{stat} = 9,6 + 2,418 = \mathbf{12,018 \text{ J}}$$

**Commentaire pédagogique :**
L'économie absolue réalisée grâce au *power gating* est de $0,702 \text{ J}$, ce qui peut paraître modeste rapporté aux $12 \text{ J}$ de la phase active. C'est parce que dans ce scénario, l'accélérateur travaille longtemps ($10 \%$ du temps total). Cependant, si le circuit ne travaillait que $2 \text{ ms}$ toutes les $2 \text{ s}$, la phase de veille dominerait écrasantement le budget, et le *power gating* deviendrait l'outil décisif. Cela illustre le concept de *race to idle* : l'efficacité dépend de la durée relative des régimes et de la capacité à couper le « loyer » dès que le calcul est terminé.

### Exercice 3 — Beaucoup de watts, peu de bascules

**Nature de l'exercice :** Exercice ouvert et de rédaction. L'objectif est de mobiliser les concepts du chapitre (loyer, déplacement, fuite, dispersion) pour expliquer un paradoxe apparent : une activité logique quasi nulle mais une puissance dissipée très élevée.

### Exemple de réponse modèle

**1. Les causes possibles de cette consommation (le budget caché) :**
- **Le courant de fuite (le loyer) :** Avec des milliards de transistors sous tension, les courants sous le seuil et à travers les jonctions s'additionnent pour former une puissance statique de plusieurs watts, totalement indépendante de l'activité de l'unité de calcul.
- **L'arbre d'horloge :** Si le *clock gating* n'est pas assez fin, le signal d'horloge continue de commuter à chaque cycle sur l'ensemble de la puce (buffers, fils), générant une puissance dynamique $CV^2f$ massive sans aucun calcul utile.
- **Les bancs de cache en rétention :** Les mémoires SRAM (6 transistors par bit) doivent rester alimentées pour conserver leur état. Leurs jonctions et leurs canaux fuient en permanence, même sans aucun accès en lecture ou écriture.
- **La dispersion de seuil et les marges :** Les variations statistiques de $V_T$ (dispersion *within-die*) imposent de maintenir une tension d'alimentation $V$ bien au-dessus du minimum théorique pour garantir le fonctionnement des transistors les plus lents. Cette marge se paie au carré ($V^2$) sur la dynamique et exponentiellement sur la fuite.
- **Les *glitches* et courts-circuits :** Les différences de délais dans les chemins logiques créent des transitions parasites (*glitches*) et des courants de court-circuit directs entre l'alimentation et la masse, dissipant de l'énergie sans produire de résultat.
- **L'emballement thermique :** La fuite double environ tous les $10 \text{ °C}$. Un processeur chaud voit sa fuite augmenter, ce qui augmente sa température, créant une boucle de rétroaction qui alourdit le budget statique.
- **Les blocs périphériques :** Les PLL, les convertisseurs de tension (qui ont un rendement $< 1$), les liaisons d'E/S et les contrôleurs mémoire ont leur propre budget qui n'est pas reflété par le facteur d'activité des unités arithmétiques.

**2. Mesures pour distinguer ces contributions :**
- **Arrêter l'horloge (*clock stop*) :** En figeant l'horloge, on annule la puissance dynamique ($P_{dyn} = 0$). La puissance résiduelle mesurée correspond uniquement au loyer statique (la fuite pure).
- **Activer le *clock gating* sélectivement :** En coupant l'horloge bloc par bloc tout en laissant le reste tourner, on peut isoler et quantifier la part exacte consommée par l'arbre de distribution d'horloge.
- **Faire varier la tension et la température :** Baisser la tension permet de séparer le dynamique (qui chute en $V^2$) du statique (qui chute moins vite ou de façon exponentielle selon le régime de fuite). Refroidir la puce (ex: avec un banc de test thermique) permet de mesurer la part de la fuite liée à la température.
- **Instrumenter les accès mémoire :** Utiliser des compteurs de performance pour corréler la puissance avec le trafic sur le bus mémoire et les E/S, confirmant que le transport (et son attente) domine le calcul.

### Critères d'une bonne réponse
- **Vocabulaire :** Utilisation correcte des métaphores et termes du chapitre (« loyer », « note de déplacement », « fuite », « dispersion », « clock gating »).
- **Exhaustivité :** Identification d'au moins 5 causes distinctes couvrant à la fois le statique, le dynamique parasite et les marges de conception.
- **Méthodologie :** Proposition de protocoles de mesure réalistes (comme l'arrêt de l'horloge) permettant d'isoler les variables, et non de simples suppositions.
- **Compréhension systémique :** L'étudiant doit montrer qu'un processeur n'est pas seulement ses unités de calcul, mais un système où le transport, la rétention et l'incertitude statistique dictent le budget réel.

## Chapitre 9 — L'empilement comme langage

### Exercice 1 — Annoter une coupe simplifiée

**Objectif** : Apprendre à lire une coupe de procédé comme une phrase, en identifiant les matériaux et les verbes qui les ont produits.

**1. Annotation de bas en haut (les matériaux et leurs verbes)**
- **Substrat (Silicium)** : C'est le point de départ, le « nom » de la phrase. Il n'est pas déposé, il est le terrain initial.
- **Oxyde de grille (Isolant)** : Verbe **croître** (oxydation thermique). C'est une transformation intime du substrat ($\text{Si} + \text{O}_2 \rightarrow \text{SiO}_2$).
- **Grille (Électrode)** : Verbe **déposer** (apport de poly-silicium ou de métal), suivi d'une **gravure** sèche pour lui donner sa forme finale.
- **Isolant inter-couche** : Verbe **déposer** (généralement par CVD ou PECVD) pour recouvrir la grille.
- **Contact (Ouverture)** : Verbe **graver** (pour ouvrir le trou à travers l'isolant), suivi d'un **dépôt** (pour le remplir) et souvent d'un **polissage** (CMP) pour aplanir.
- **Métal d'interconnexion** : Verbe **déposer** (PVD ou électrolyse), puis **polir** (CMP dans le cas d'un procédé damasquiné) ou **graver** pour dessiner la ligne.

**2. L'interface critique : Oxyde / Substrat vs Isolant / Métal**
- **Interface Oxyde/Substrat ($\text{SiO}_2$ / $\text{Si}$)** : Cette frontière mérite une attention maximale car elle détermine les propriétés électriques du transistor. L'oxyde thermique prolonge le réseau cristallin du silicium, créant une transition chimiquement progressive avec très peu d'états électroniques piégés. C'est la condition de grammaire qui permet au canal de fonctionner.
- **Interface Isolant/Métal** : C'est une simple frontière mécanique et électrique. Il n'y a pas de continuité de réseau ni d'enjeu de canal de conduction. Les défauts ici relèvent de l'adhérence ou de la résistance de contact, mais ne dictent pas la physique fondamentale de l'interrupteur.

### Exercice 2 — Choisir entre oxydation et dépôt

**Objectif** : Comprendre l'arbitrage entre « transformer » (oxydation) et « ajouter » (dépôt) en fonction du budget thermique, de l'épaisseur et de la nature du matériau.

**Cas 1 : Diélectrique de quelques nanomètres sous une grille, sur substrat nu.**
- **Choix** : **Oxydation thermique** (sèche).
- **Justification** : L'épaisseur est très faible et le rôle est critique (diélectrique de grille). Le substrat est nu, donc le budget thermique est disponible. L'oxydation sèche fournit un film dense et une interface $\text{Si}/\text{SiO}_2$ de très haute qualité, indispensable pour limiter les états piégés et assurer le contrôle du canal.

**Cas 2 : Couche d'environ 400 nm recouvrant un wafer portant déjà de l'aluminium.**
- **Choix** : **Dépôt** (PECVD).
- **Justification** : L'aluminium ne supporte pas les températures d'un four d'oxydation (800 à 1 100 °C) ; il fondrait ou se dégraderait bien avant. Le dépôt PECVD, activé par plasma, permet d'obtenir une couche épaisse (400 nm) à basse température, respectant ainsi le budget thermique de la couche métallique sous-jacente.

**Cas 3 : Couche très mince d'oxyde de hafnium ($\text{HfO}_2$).**
- **Choix** : **Dépôt** (ALD - Dépôt atomique).
- **Justification** : Le silicium ne sait « faire pousser » que son propre oxyde ($\text{SiO}_2$). Pour obtenir un matériau à forte constante diélectrique comme l'oxyde de hafnium, il faut l'apporter de l'extérieur. L'ALD est privilégié ici car il permet un contrôle de l'épaisseur à l'échelle de la couche atomique et une excellente conformité, tout en maintenant une interface de qualité après une éventuelle couche tampon.

**Cas 4 : Oxyde sacrificiel d'environ 1 µm, destiné à être retiré.**
- **Choix** : **Oxydation thermique** (humide) **ou Dépôt** (CVD/PECVD), selon le contexte.
- **Justification** : 
  - *Oxydation humide* : Si le budget thermique le permet, c'est le choix historique. La vapeur d'eau accélère la croissance (régime parabolique de Deal et Grove), permettant d'atteindre 1 µm rapidement. Attention cependant à la consommation de substrat : faire croître 1 µm d'oxyde consomme environ $0,44 \text{ µm}$ de silicium ($1 \times 0,44$).
  - *Dépôt* : Si le silicium a déjà été structuré et que la consommation de 0,44 µm de relief est inacceptable, ou si le budget thermique est épuisé, on choisira un dépôt d'oxyde.

### Exercice 3 — Six verbes pour une grille isolée

**Objectif** : Synthétiser la séquence minimale de fabrication en utilisant le vocabulaire de la « grammaire » des procédés, et distinguer les actions principales de la « ponctuation ».

**La séquence en six verbes :**
1. **Oxyder** (ou *Croître*) : Faire pousser l'oxyde de grille par oxydation thermique sur le substrat nu.
2. **Déposer** : Apporter le matériau qui constituera l'électrode (par exemple, du silicium polycristallin par LPCVD).
3. **Enduire** : Déposer une couche de résine photosensible par centrifugation.
4. **Exposer** : Insoler la résine à travers le réticule (masque) pour définir le complément de lieu (« ici, et pas ailleurs »).
5. **Développer** : Dissoudre les parties exposées (résine positive) pour révéler le motif.
6. **Graver** : Retirer le matériau de grille non protégé par la résine (gravure sèche anisotrope).

**Vérification de l'état final :**
Le sixième verbe (*graver*) est une gravure directionnelle. Il retire l'électrode partout où la résine a été développée, ne laissant « plus rien d'électrode ailleurs ». L'isolant situé *sous* l'électrode est protégé par l'électrode elle-même (qui agit comme un masque auto-aligné pour l'oxyde, ou on s'arrête sur l'oxyde). L'isolant sous la grille est donc bien préservé.

**La ponctuation (étapes hors séquence des 6 verbes) :**
- *Nettoyage initial* : Retrait de l'oxyde natif (la « phrase non écrite ») juste avant l'oxydation.
- *Recuit post-oxydation* : Pour densifier l'oxyde et relaxer les contraintes.
- *Recuit post-exposition* : Pour les résines chimiquement amplifiées, afin de catalyser la réaction de l'acide.
- *Décapage* : Retrait de la résine après la gravure, car « l'encre ne fait pas partie du livre ».
- *Nettoyage post-gravure* : Élimination des polymères de flanc et des résidus de plasma.

