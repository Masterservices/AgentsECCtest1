# Corrigés détaillés des exercices

Chaque corrigé a été rédigé puis relu par un second correcteur ; les calculs numériques ont été recalculés. Pour les exercices expérimentaux, le corrigé décrit la démarche et les résultats attendus, sans inventer de mesures.

## Chapitre 1 — Le patron pilote : un demi-cercle et un rectangle

### Exercice 1 — Tracer à l'échelle 1:2

## Objectif

Vérifier la maîtrise de la géométrie du pilote avant la réalisation taille réelle, en réduisant toutes les cotes d'un facteur 2.

## Étape 1 — Calculer les cotes à l'échelle 1:2

Chaque dimension réelle est divisée par 2. Les valeurs de couture (10 mm réels) deviennent 5 mm sur le tracé.

**Pièce A — Demi-cercle**

| Grandeur | Réelle | Échelle 1:2 |
|---|---|---|
| Diamètre fini $D$ | 200 mm | 100 mm |
| Rayon fini $R = D/2$ | 100 mm | 50 mm |
| Valeur de couture (arc et diamètre) | 10 mm | 5 mm |
| Rayon extérieur (découpe) $R_{\text{ext}}$ | 110 mm | 55 mm |
| Diamètre extérieur (découpe) | 220 mm | 110 mm |
| Longueur de l'arc fini $L_{\text{arc}} = \pi D/2$ | $100\pi \approx 314{,}16$ mm | $50\pi \approx 157{,}08$ mm |
| Périmètre de découpe $= 2R_{\text{ext}} + \pi R_{\text{ext}}$ | $220 + 110\pi \approx 565{,}57$ mm | $110 + 55\pi \approx 282{,}79$ mm |

**Pièce B — Rectangle**

| Grandeur | Réelle | Échelle 1:2 |
|---|---|---|
| Petit côté fini (jonction) | 200 mm | 100 mm |
| Grand côté fini | 280 mm | 140 mm |
| Valeur de couture (quatre côtés, d'après le Geste 2) | 10 mm | 5 mm |
| Contour extérieur | 220 × 300 mm | 110 × 150 mm |
| Périmètre de découpe $= 2(110+150)$ | 1 040 mm | 520 mm |
| Ligne de pli P (axe vertical) | à 110 mm des grands côtés | à 55 mm des grands côtés |

> **Remarque sur la cohérence** : la section « Cotes de départ » mentionne une valeur de bord libre de 15 mm sur le grand côté opposé et sur l'arc, tandis que le Geste 2 et la fiche de simulation (livrable e) retiennent 10 mm sur les quatre côtés du rectangle, donnant un contour extérieur de 220 × 300 mm. Pour l'exercice, on suit le contour extérieur effectivement utilisé dans la fiche : **10 mm partout**, donc 5 mm à l'échelle 1:2.

## Étape 2 — Matériel et installation

- Feuille A4 (210 × 297 mm) : largement suffisante pour contenir les deux pièces côte à côte (largeur totale ≈ 110 + 50 (espacement) + 110 = 270 mm < 297 mm).
- Crayon HB, taille fine, pointe régulièrement réaffûtée.
- Règle graduée en mm, équerre, compas.
- Tracer sur l'envers de la feuille pour pouvoir gommer sans abîmer le tracé définitif.

## Étape 3 — Tracer la pièce A (demi-cercle)

1. Tracer un segment horizontal de **110 mm** (diamètre extérieur).
2. Marquer son milieu. Y placer la pointe du compas.
3. Ouvrir le compas à **55 mm** et tracer l'arc de 180° au-dessus du segment.
4. Tracer, en trait fin continu, le diamètre fini de **100 mm** centré sur le segment extérieur (il dépasse de 5 mm de chaque côté).
5. Tracer, en pointillés, l'arc fini de rayon **50 mm**, parallèle à l'arc extérieur.

## Étape 4 — Tracer la pièce B (rectangle)

1. À la règle et à l'équerre, tracer un rectangle extérieur de **110 mm × 150 mm**.
2. À l'intérieur, tracer en trait fin le rectangle fini de **100 mm × 140 mm**, décalé de 5 mm sur chaque côté.
3. Tracer la **ligne de pli P** en pointillés légers : axe vertical à **55 mm** des deux grands côtés, sur toute la hauteur de 150 mm (extérieur) / 140 mm (fini).

## Étape 5 — Placer les repères

Sur le **demi-cercle** :
- $S_1$ et $S_2$ : extrémités du diamètre fini (sur la ligne de couture, à 5 mm du bord coupé). Petites croix.
- $M_A$ : sommet de l'arc, sur l'axe de symétrie, à 5 mm du bord courbe coupé (donc à 50 mm du diamètre le long de l'axe). Croix.
- Axe de symétrie en pointillés fins, de $M_A$ au milieu du diamètre.

Sur le **rectangle** :
- $S_1$ et $S_2$ : angles du petit côté de 100 mm, marqués d'une croix à 5 mm du bord.
- $M_R$ : milieu du petit côté, à 50 mm de $S_1$ et $S_2$. Croix.
- Ligne de pli $P$ déjà tracée à l'étape 4.

## Étape 6 — Annoter les cotes

Reporter, avec des lignes de rappel fines et des flèches, les valeurs suivantes (en mm à l'échelle 1:2, mais annotées comme valeurs réelles — convention de dessin technique) :

- $D = 200$ (ou $100$ à l'échelle, au choix du correcteur — rester cohérent sur toute la planche),
- $R = 100$ ($50$),
- $L_{\text{arc}} = 100\pi \approx 314{,}16$ ($50\pi \approx 157{,}08$),
- petit côté = $200$ ($100$),
- grand côté = $280$ ($140$),
- valeur de couture = $10$ ($5$).

Indiquer explicitement sur le cartouche : **« Échelle 1:2 »**, pour éviter toute ambiguïté à la relecture.

## Étape 7 — Critères de réussite

- Lignes de construction fines et régulières (pas de trait appuyé).
- Arcs de cercle nets, sans reprise visible au compas.
- Cotes lisibles, sans chevauchement des lignes de rappel.
- Repères $S_1, S_2, M_A, M_R, P$ tous présents et identifiés.
- Cohérence numérique : $D = 2R$, $L_{\text{arc}} = \pi D/2$, contour extérieur = fini + 2 × valeur de couture.

## Résultat final attendu

Un tracé A4 contenant deux pièces séparées d'environ 5 cm, aux cotes réduites de moitié, avec tous les repères du pilote et une annotation complète. La pièce A occupe environ 110 × 55 mm ; la pièce B environ 110 × 150 mm. Aucune mesure réelle ne doit apparaître sans conversion explicite.

### Exercice 2 — Vérifier la longueur de l'arc

## Objectif

Calculer la longueur du bord courbe libre du demi-cercle et la comparer au petit côté du rectangle, pour prendre conscience de l'excès d'arc qui jouera un rôle au chapitre 4.

## Étape 1 — Formule de la longueur d'un arc de demi-cercle

Un demi-cercle de diamètre $D$ a pour périmètre courbe :

$$L_{\text{arc}} = \frac{1}{2} \times \pi D = \frac{\pi D}{2}$$

Cette formule vient du fait que le périmètre complet d'un cercle de diamètre $D$ vaut $\pi D$, et qu'un demi-cercle en est la moitié.

## Étape 2 — Application numérique

Avec $D = 200$ mm :

$$L_{\text{arc}} = \frac{\pi \times 200}{2} = 100\pi \approx 314{,}159... \text{ mm}$$

En arrondissant à deux décimales (précision cohérente avec la tolérance de marquage de ± 0,3 mm donnée dans la fiche de simulation) :

$$\boxed{L_{\text{arc}} \approx 314{,}16 \text{ mm}}$$

## Étape 3 — Vérification par la fiche de simulation

La fiche du livrable (e) indique : « Longueur de l'arc (bord courbe) : 314,16 mm ($\pi \times 100$) ». Cette écriture est un raccourci : elle utilise le rayon $R = 100$ mm et la formule équivalente $L_{\text{arc}} = \pi R$. On vérifie :

$$\pi R = \pi \times 100 \approx 314{,}16 \text{ mm} \quad \checkmark$$

Les deux écritures sont bien égales puisque $\pi D / 2 = \pi R$.

## Étape 4 — Comparaison avec le petit côté du rectangle

Le petit côté du rectangle (bord de jonction) mesure :

$$c = 200 \text{ mm}$$

La différence est :

$$\Delta = L_{\text{arc}} - c = 314{,}16 - 200 = 114{,}16 \text{ mm}$$

$$\boxed{\Delta = 114{,}16 \text{ mm}}$$

## Étape 5 — Ordre de grandeur et vérification du signe

- $\Delta > 0$ : l'arc est bien **plus long** que le petit côté. C'est cohérent avec l'intuition géométrique : le chemin courbe entre deux points est toujours plus long que le segment qui les joint (inégalité triangulaire, généralisée aux courbes).
- Ratio : $L_{\text{arc}} / c = \pi/2 \approx 1{,}57$. L'arc est environ 57 % plus long que le diamètre. C'est une constante universelle, indépendante de $D$.

## Étape 6 — Rôle (ou absence de rôle) dans le pilote

Dans le pilote du chapitre 1, seul le **diamètre** du demi-cercle est cousu au petit côté du rectangle. L'arc reste un **bord libre** : sa longueur n'intervient donc pas dans l'assemblage. La différence $\Delta = 114{,}16$ mm est une donnée mise en réserve.

Au chapitre 4, lorsque le volume sera fermé, cette longueur d'arc déterminera l'ouverture de la forme et la distribution de la contrainte le long de la couture courbe. La retenir dès maintenant, c'est préparer la suite.

## Réponse modèle à rédiger sur la copie

> « L'arc mesure $314{,}16$ mm ; le petit côté du rectangle mesure $200$ mm ; l'arc est plus long de $114{,}16$ mm. Cette différence n'intervient pas dans le pilote car l'arc n'est pas cousu au rectangle. Elle deviendra déterminante au chapitre 4 lors de la fermeture du volume. »

## Critères d'une bonne réponse

- Formule correcte : $L_{\text{arc}} = \pi D / 2$ (et non $\pi D$, qui donnerait le périmètre du cercle complet).
- Valeur numérique arrondie à deux décimales : $314{,}16$ mm.
- Différence correctement soustraite (arc − petit côté, pas l'inverse).
- Mention explicite du fait que l'arc est libre dans le pilote.
- Unités présentes à chaque étape.

### Exercice 3 — Rédiger la fiche de simulation

## Objectif

Formaliser par écrit, avant toute découpe, la géométrie complète des deux pièces du pilote. Cette fiche est la **preuve de cohérence** du patron : si une erreur existe, elle apparaît sur le papier et non dans le tissu.

## Modèle de fiche attendu

La fiche tient sur une page A4. Elle comporte un en-tête, deux blocs de pièce (A et B) et une vérification finale. Les valeurs ci-dessous sont celles du chapitre, en taille réelle (mm).

---

### En-tête

- **Titre** : FICHE DE SIMULATION — PATRON PILOTE (P-01)
- **Tissu** : toile de coton, armure toile, 140 g/m², épaisseur $e \approx 0{,}35$ mm
- **Échelle de simulation** : 1:1 (cotes réelles en mm)
- **Tolérance de découpe** : $\pm 0{,}5$ mm
- **Tolérance de marquage** : $\pm 0{,}3$ mm

---

### Pièce A — Demi-cercle

| Paramètre | Valeur |
|---|---|
| Forme | Demi-disque |
| Diamètre (bord droit de jonction) | $D = 200$ mm |
| Rayon | $R = D/2 = 100$ mm |
| Longueur de l'arc (bord courbe libre) | $L_{\text{arc}} = \pi R = 100\pi \approx 314{,}16$ mm |
| Valeur de couture (diamètre) | 10 mm |
| Valeur de couture (arc) | 10 mm |
| Contour extérieur (découpe) | Arc de rayon $R_{\text{ext}} = 110$ mm + segment de 220 mm |
| Périmètre de découpe | $220 + \pi \times 110 \approx 220 + 345{,}58 = 565{,}58$ mm |
| Axe de symétrie | Perpendiculaire au diamètre, passant par le sommet de l'arc |
| Droit-fil | Parallèle à l'axe de symétrie, orienté vers le sommet de l'arc |
| Repères | $S_1$ (extrémité gauche du diamètre), $S_2$ (extrémité droite), $M_A$ (milieu de l'arc) |
| Épaisseur tissu | $e = 0{,}35$ mm |

> **Note sur le périmètre de découpe** : le segment de 220 mm correspond au diamètre extérieur ($200 + 2 \times 10$). L'arc extérieur a pour rayon $110$ mm, donc pour longueur $\pi \times 110 \approx 345{,}58$ mm. La somme donne $\approx 565{,}58$ mm (la fiche du chapitre indique $565{,}57$ mm par arrondi intermédiaire — les deux valeurs sont acceptables à $\pm 0{,}5$ mm près).

---

### Pièce B — Rectangle

| Paramètre | Valeur |
|---|---|
| Forme | Rectangle |
| Petit côté (jonction) | 200 mm |
| Grand côté (bord libre) | $L = 280$ mm |
| Valeur de couture (petit côté de jonction) | 10 mm |
| Valeur de couture (grands côtés) | 10 mm |
| Valeur de couture (petit côté opposé) | 10 mm (d'après le Geste 2 : « 1 cm sur les quatre côtés ») |
| Contour extérieur (découpe) | $220 \times 300$ mm |
| Périmètre de découpe | $2 \times (220 + 300) = 1\,040$ mm |
| Axe de symétrie (pli) | Vertical, à 110 mm des grands côtés (sur la pièce coupée) |
| Droit-fil | Parallèle au grand côté de 280 mm |
| Repères | $S_1$ (angle gauche du petit côté), $S_2$ (angle droit), $M_R$ (milieu du petit côté), ligne de pli $P$ |
| Épaisseur tissu | $e = 0{,}35$ mm |

> **Note sur la valeur de bord libre** : la section « Cotes de départ » mentionne 15 mm sur le grand côté opposé et sur l'arc. Cependant, le Geste 2 explicite un rectangle extérieur de 22 × 30 cm obtenu en ajoutant 1 cm sur les quatre côtés, et la fiche du chapitre utilise $220 \times 300$ mm. La fiche de l'étudiant doit rester cohérente avec le contour extérieur effectivement utilisé. On conserve donc 10 mm partout pour le rectangle.

---

### Vérification de cohérence

- Longueur du bord de jonction, pièce A (diamètre fini) : $200$ mm.
- Longueur du bord de jonction, pièce B (petit côté fini) : $200$ mm.
- **Différence** : $0$ mm → assemblage sans excès ni défaut. ✓
- L'arc de la pièce A ($314{,}16$ mm) ne correspond à aucun bord de la pièce B : il reste libre dans le pilote. ✓
- Les deux axes de symétrie (pli $P$ du rectangle et axe du demi-cercle) coïncident lors de l'épinglage : les repères $M_R$ et le milieu du diamètre se superposent. ✓
- Les droit-fils des deux pièces sont orthogonaux une fois la jonction cousue : chaîne du rectangle verticale, chaîne du demi-cercle horizontale. ✓

---

## Critères d'une bonne fiche

1. **Exhaustivité** : chaque paramètre listé dans l'énoncé de l'exercice (nom, forme, dimensions, valeurs de couture, périmètre, axe, droit-fil, repères, épaisseur) est présent.
2. **Unités** : toutes les longueurs en mm, toutes les épaisseurs en mm.
3. **Cohérence interne** : $D = 2R$, périmètre = somme des contours, $220 = 200 + 2 \times 10$, $300 = 280 + 2 \times 10$.
4. **Vérification finale** : la comparaison des deux bords de jonction est explicite, avec une différence chiffrée ($0$ mm).
5. **Traçabilité** : la fiche doit pouvoir être reprise six mois plus tard sans ambiguïté sur le patron qu'elle décrit.

## Erreurs fréquentes à éviter

- Oublier les valeurs de couture et ne donner que les cotes finies.
- Confondre rayon et diamètre dans le calcul de l'arc ($\pi D / 2 \neq \pi D$).
- Utiliser $\pi \approx 3{,}14$ et écrire $L_{\text{arc}} = 314$ mm sans décimales : la précision demandée est de $\pm 0{,}3$ mm, donc deux décimales sont nécessaires.
- Omettre le droit-fil, qui est une donnée géométrique et non décorative.
- Ne pas vérifier la cohérence des deux bords de jonction.

### Exercice 4 — Rédiger le prompt (a) et son prompt négatif

## Objectif

S'exercer à la description textuelle précise d'une géométrie, en adaptant le prompt du livrable (a) par la modification d'au moins un paramètre. Comprendre comment chaque terme contrôle l'image générée.

## Étape 1 — Choisir le paramètre modifié

Trois options proposées par l'énoncé :
- changer l'échelle (ex. 1:2),
- changer le cadrage (vue inclinée à 10°),
- changer le style (croquis technique au lieu de vectoriel).

On choisit ici **le style « croquis technique à main levée »** et on passe l'échelle à **1:2**, en conservant la vue orthogonale. Ce double changement oblige à reformuler les adjectifs de rendu et à recalculer les cotes affichées.

## Étape 2 — Prompt positif (version modifiée)

```
Technical hand-drawn sketch of a sewing pattern layout on off-white
paper background, flat top-down view, 1:2 scale. Two pieces placed
side by side with 3 cm gap: (1) a semicircle with diameter 100 mm,
radius 50 mm, arc length 157 mm, seam allowance 5 mm shown as dashed
line; (2) a rectangle 100 mm × 140 mm, seam allowance 5 mm on all
sides, dashed line. Both pieces have a straight-grain arrow.
Registration marks: small crosses at both endpoints of the diameter
(S1, S2), at midpoint of the arc (MA), at midpoint of the rectangle
short side (MR), and a dotted vertical fold line on the rectangle.
All dimensions annotated in millimeters with thin pencil leader lines
and arrows. Pencil-on-paper aesthetic, slightly visible construction
lines, drafting notebook quality, HB graphite tone. Aspect ratio 3:2,
high resolution.
```

### Justification des modifications

- **Échelle 1:2** : toutes les cotes numériques sont divisées par deux (diamètre 100 mm, rayon 50 mm, arc 157 mm — arrondi de $50\pi \approx 157{,}08$ mm, petit côté 100 mm, grand côté 140 mm, couture 5 mm).
- **Style « croquis à main levée »** : remplacement de *vector-style illustration / black lines on pure white* par *hand-drawn sketch / off-white paper / pencil-on-paper / visible construction lines / HB graphite tone*. Cela oriente le rendu vers un carnet de patronage plutôt que vers une planche vectorielle.
- **Espacement** : réduit à 3 cm (au lieu de 5 cm) pour que les deux pièces tiennent confortablement dans le cadre à l'échelle réduite.

## Étape 3 — Prompt négatif (au moins huit éléments)

```
photograph, fabric texture, wrinkle, shadow, 3D render, perspective
view, color, gradient, watermark, text overlay, human hand, scissors,
sewing machine, pen ink, ballpoint, marker, digital vector look,
glossy finish, blurry, low resolution, incomplete lines, missing
annotations
```

### Décompte et justification des exclusions

1. **photograph** — on veut un dessin, pas une photo.
2. **fabric texture** — le patron est sur papier, pas sur tissu.
3. **wrinkle** — pas de pliure parasites sur la feuille.
4. **shadow** — la vue top-down est strictement orthogonale, sans ombre portée.
5. **3D render / perspective view** — exclure tout relief, garder une vue plate.
6. **color / gradient** — le croquis est au graphite monochrome.
7. **pen ink / ballpoint / marker** — contraindre l'outil au crayon HB, exclure stylos et feutres.
8. **digital vector look / glossy finish** — éviter le rendu informatique lisse qui contredirait le style carnet.
9. **watermark / text overlay** — pas de texte étranger aux cotes.
10. **human hand / scissors / sewing machine** — aucun élément de mise en scène, uniquement le patron.
11. **blurry / low resolution** — garantir la lisibilité des cotes.
12. **incomplete lines / missing annotations** — forcer la complétude du dessin.

Le prompt négatif contient ici **plus de huit éléments**, ce qui satisfait la consigne avec marge.

## Étape 4 — Analyse critique du résultat attendu

- Le prompt positif décrit **quoi** (géométrie, cotes, repères) et **comment** (style, cadrage, palette).
- Le prompt négatif élimine les **dérives** probables du générateur : tendance au photoréalisme, ajout d'objets contextuels (ciseaux, main), rendu vectoriel propre alors qu'on demande un croquis.
- Si l'image générée présente encore des défauts, on itère en ajoutant au prompt négatif le défaut observé (ex. *smudges* si le graphite bave, *isometric* si la vue reste en perspective cavalière).

## Exemple de réponse modèle (étudiant sans accès à un générateur)

> « Je reprends le prompt du livrable (a) en remplaçant l'échelle 1:1 par 1:2 et le style vectoriel par un croquis au crayon. Je divise toutes les cotes par deux : diamètre 100 mm, rayon 50 mm, arc 157 mm, petit côté 100 mm, grand côté 140 mm, couture 5 mm. Je remplace *vector-style / pure white / black lines* par *hand-drawn / off-white paper / HB graphite*. Mon prompt négatif exclut douze éléments : photograph, fabric texture, wrinkle, shadow, 3D render, perspective, color, gradient, watermark, pen ink, digital vector look, blurry. L'exercice montre que chaque adjectif de style (*vector*, *pencil*, *clean*) contrôle directement le rendu, tandis que les cotes numériques doivent être répétées explicitement pour être respectées. »

## Critères d'une bonne réponse

1. **Modification effective** d'au moins un paramètre par rapport au prompt d'origine.
2. **Cohérence numérique** : si l'échelle change, toutes les cotes sont recalculées (pas de mélange 1:1 / 1:2 dans le même prompt).
3. **Prompt négatif d'au moins huit éléments**, chacun justifiable par un défaut qu'il prévient.
4. **Style linguistique homogène** : le prompt positif est en anglais technique, descriptif, sans phrase complète (liste de qualificatifs séparés par des virgules).
5. **Réflexion méta** (dans le commentaire) sur la manière dont la description textuelle contrôle l'image — c'est l'objectif pédagogique explicite de l'exercice.

## Chapitre 2 — Assemblage : arc contre arc, pli, couture finale

### Exercice 1 — Écrire les trois prompts d'étape en anglais

## Objectif de l'exercice
Reformuler les trois prompts du livrable (b) en y intégrant des **repères de bords nommés explicitement** (*left edge*, *curved edge*, *fold line*, *top corner*, *free straight edge*). Chaque prompt doit :
- isoler **une seule couture en couleur**,
- citer **au moins deux repères de bord**,
- permettre, à l'image seule, d'identifier l'étape (1, 2 ou 3) sans ambiguïté.

## Critères d'une bonne réponse
- Une seule couleur de couture par prompt (rouge / bleu / vert), jamais deux.
- Au moins deux termes de repère en anglais, employés à bon escient géométrique.
- Absence de mains, de texte, de mannequin (prompt négatif du chapitre respecté).
- Cohérence entre les trois prompts : la pièce décrite évolue, mais reste reconnaissable.

## Corrigé modèle

### Prompt étape 1 — Arc assembly (couture rouge)
> *Flat lay technical photo on a plain grey cutting mat, even studio light, no hands, no text. A white cotton half-circle and a white cotton rectangle lie pinned together along the **curved edge** of the half-circle. The **curved edge** is highlighted with a bright red dashed seam line, running from one end of the diameter to the other. Four silver pins mark the quarter points along the **curved edge**, matching the **long edge** of the rectangle. The **left edge** of the rectangle and the straight diameter of the half-circle remain free and visible. High detail, engineering documentation style.*

**Pourquoi on reconnaît l'étape 1 :** la pièce est encore ouverte à plat, la couture rouge longe le *curved edge*, le *fold line* n'existe pas encore visuellement, aucun pli n'est formé.

### Prompt étape 2 — Fold on symmetry axis (ligne de pli bleue)
> *Top-view technical photo on a grey cutting mat, studio lighting, no hands, no text. The previously assembled white cotton piece is now folded in half along the vertical **fold line** of the half-circle, right side against right side, lying flat. The **fold line** is highlighted with a glowing blue line running from the centre of curvature to the midpoint of the **curved edge**. The red dashed seam from step 1 remains visible along the **curved edge**, perpendicular to the **fold line**. The **top corner** where the **fold line** meets the **curved edge** is sharp and aligned. Clean edges, no wrinkles.*

**Pourquoi on reconnaît l'étape 2 :** la pièce est pliée, le *fold line* bleu est l'élément nouveau, la couture rouge d'arc est toujours visible mais aucune couture finale verte n'apparaît.

### Prompt étape 3 — Final seam (couture verte)
> *Close-up technical photo on a grey mat, side lighting to reveal the two-layer thickness, no hands, no text. The folded white fabric sample shows a bright green dashed **final seam** running along the **free straight edge**, starting from the sharp **top corner** where the **fold line** and the **curved edge** meet, going downward. A 5 cm turning opening is marked with two yellow pins on the lower part of the same **free straight edge**. The **curved edge** remains smooth and unsewn along this side. Engineering documentation style, high detail.*

**Pourquoi on reconnaît l'étape 3 :** la couture verte le long du *free straight edge* est l'élément nouveau, le *top corner* est pris en tête de couture, l'ouverture de retournement (jaune) est visible.

## Vérification de cohérence
| Étape | Couture couleur | Repères de bord cités | Pièce identifiable ? |
|-------|-----------------|----------------------|----------------------|
| 1 | Rouge (arc) | *curved edge*, *long edge*, *left edge* | Oui : assemblage à plat |
| 2 | Bleu (pli) | *fold line*, *curved edge*, *top corner* | Oui : pliure visible |
| 3 | Vert (finale) | *free straight edge*, *top corner*, *fold line*, *curved edge* | Oui : fermeture + ouverture |

## Erreurs fréquentes à éviter
- Citer deux coutures colorées dans le même prompt (ex. rouge + vert) : l'image devient illisible.
- Oublier le *top corner* à l'étape 3 : c'est lui qui ancre le départ de la couture finale.
- Confondre *left edge* et *free straight edge* : le *left edge* est un bord du rectangle à plat, le *free straight edge* est le bord longitudinal après pli.
- Ajouter du texte, des cotes ou une main dans le cadre : cela viole le prompt négatif du chapitre.

### Exercice 3 — Huit erreurs d'assemblage et leur contrôle

## Corrigé détaillé — Exercice 3

### Objectif de l'exercice

Construire une table de diagnostic systématique couvrant les huit erreurs d'assemblage les plus fréquentes du chapitre 2. Pour chaque erreur, identifier :
- l'**étape où elle naît**,
- le **contrôle qui la détecte avant l'étape suivante**,
- l'**action corrective**,
- la **démontabilité** (oui dans tous les cas à ce stade, avant rembourrage).

---

### Table des huit erreurs

#### Erreur 1 — Pièces inversées

- **Erreur :** l'endroit du demi-cercle est face à l'envers du rectangle, ou les deux faces visibles après retour sont les deux envers.
- **Étape où elle naît :** étape 1, au moment de l'épinglage arc / bord rectangle.
- **Contrôle (avant étape 2) :** point de contrôle 1 — regarder la texture de surface des deux pièces. Si l'une paraît plus terne ou d'une trame différente, il y a inversion. Vérifier que les deux pièces présentent la même brillance, la même trame apparente.
- **Action :** défaire la couture de l'arc, reposer correctement (endroit contre endroit en vue d'un retour), repiquer. Aucun repassage ne rattrape une pièce inversée.
- **Démontable à la fin du chapitre 2 :** oui — la couture de l'arc est accessible, le fil peut être retiré sans dommage.

---

#### Erreur 2 — Sommet décalé

- **Erreur :** le point de rencontre pli + arc + bord rectangle n'est pas un point unique ; les trois géométries forment un petit escalier.
- **Étape où elle naît :** étape 1 (mauvais alignement des repères, milieu de l'arc glissé de plus de 2 à 3 mm) ou étape 2 (pli hors axe).
- **Contrôle (avant étape 3) :** point de contrôle 2 — après le pli, vérifier que (a) le pli tombe exactement sur l'axe marqué, (b) les bords de l'arc se superposent nettement, (c) la couture de l'étape 1 coupe le pli au milieu de l'arc. Si le milieu de l'arc a glissé, le défaut est visible dès ce stade.
- **Action :** si le défaut vient de l'étape 1, défaire toute la couture de l'arc et recommencer. S'il vient du pli, déplier, reposer le pli sur l'axe exact, repiquer uniquement la couture finale. Un sommet décalé est toujours démontable à ce stade.
- **Démontable à la fin du chapitre 2 :** oui — tant que la pièce n'est pas rembourrée, on peut revenir sur chaque couture.

---

#### Erreur 3 — Biais coincé

- **Erreur :** le tissu a été étiré le long d'une diagonale pendant l'épinglage ou la couture, et la couture a figé cette distorsion.
- **Étape où elle naît :** étape 1, pendant l'épinglage ou la piqûre de l'arc.
- **Contrôle (avant étape 2) :** point de contrôle 1 — poser la pièce à plat sans forcer. Si un coin se lève, si l'arc se déforme en selle, si le bord rectiligne mesuré à la règle n'est plus droit, le biais est coincé.
- **Action :** défaire la couture concernée, repasser, reposer **sans tirer** — guider le tissu sans l'étirer. Sur les bords suivants, répartir l'excédent éventuel par des repères intermédiaires (huit repères au lieu de quatre) plutôt que par traction.
- **Démontable à la fin du chapitre 2 :** oui.

---

#### Erreur 4 — Marge inconstante

- **Erreur :** la couture de l'arc serpente, la distance au bord varie.
- **Étape où elle naît :** étape 1, pendant la piqûre de l'arc.
- **Contrôle (avant étape 2) :** point de contrôle 1 — mesurer la couture au mètre ruban le long du fil. La marge recommandée pour le pilote est de 1 cm ; tout écart significatif par rapport à cette valeur sur une portion de l'arc signale une marge inconstante.
- **Action :** défaire, tracer la marge au fer ou au traceur avant de repiquer, utiliser un guide de pied-de-biche si disponible.
- **Démontable à la fin du chapitre 2 :** oui.

---

#### Erreur 5 — Fil tendu / fronce

- **Erreur :** la tension du fil est mal réglée, l'arc fronce au lieu de rester lisse.
- **Étape où elle naît :** étape 1, pendant la piqûre.
- **Contrôle (avant étape 2) :** point de contrôle 1 — la couture, ouverte et repassée, ne doit présenter aucun fronce. Un fronce signifie qu'on a cousu en accumulant du tissu d'un côté, ou que le fil tire trop.
- **Action :** détendre la tension, repasser. Si les fronces sont prises dans le fil, défaire — un arc froncé ne se repasse pas « tout seul ».
- **Démontable à la fin du chapitre 2 :** oui.

---

#### Erreur 6 — Pli hors axe

- **Erreur :** la ligne de pli ne coïncide pas avec le repère à la craie ; le pli dérive dès les premiers centimètres.
- **Étape où elle naît :** étape 2.
- **Contrôle (avant étape 3) :** point de contrôle 2 — déplier et regarder : la ligne de pli doit coïncider avec le repère à la craie sur toute sa longueur. Un décalage même minime sur les premiers centimètres annonce un sommet asymétrique au volume final.
- **Action :** reposer le pli sur l'axe exact, repasser à sec pour marquer le pli correctement, vérifier à nouveau avant de passer à l'étape 3. Effacer tout ancien repère à la craie susceptible d'induire en erreur : un seul repère doit exister sur la pièce au moment du pliage.
- **Démontable à la fin du chapitre 2 :** oui.

---

#### Erreur 7 — Ouverture de retournement absente

- **Erreur :** la couture finale ferme toute la cavité ; la pièce est cousue de partout et ne peut être retournée.
- **Étape où elle naît :** étape 3, par oubli de marquer l'ouverture avant de piquer.
- **Contrôle (avant retournement, donc avant la suite du processus) :** point de contrôle 3 — vérifier que l'ouverture existe, au bon endroit (bord droit, jamais sur l'arc, jamais au sommet), de taille suffisante (4 à 6 cm sur le pilote réel) pour passer la main ou le doigt.
- **Action :** ouvrir une section avec le démonte-fil à l'endroit prévu — pas « là où c'est le plus facile ». Marquer l'ouverture en fil de couleur contrastée avant de piquer, pour éviter l'oubli.
- **Démontable à la fin du chapitre 2 :** oui — le démonte-fil permet d'ouvrir proprement une section de couture.

---

#### Erreur 8 — Mauvais bords assemblés

- **Erreur :** coudre l'arc au diamètre (au lieu du bord rectangle), ou le rectangle au droit-fil transversal (au lieu du bord longitudinal $L$).
- **Étape où elle naît :** étape 1, au moment de l'épinglage.
- **Contrôle (avant couture) :** nommer à voix haute le bord que l'on pique (« arc du demi-cercle », « bord long du rectangle ») et vérifier qu'il correspond à la fiche. Ce contrôle oral, combiné au point de contrôle 1 (longueurs comparées à sec : l'arc de longueur $\pi R$ doit correspondre au bord $L$), détecte l'erreur avant même de piquer.
- **Action :** défaire, reposer correctement, repiquer.
- **Démontable à la fin du chapitre 2 :** oui.

---

### Synthèse : démontabilité

Les huit erreurs ci-dessus sont **toutes démontables à la fin du chapitre 2**. C'est un privilège de cette étape d'assemblage à plat : aucune couture n'est encore enfermée par le rembourrage, aucune tension de mousse ne fige les défauts. Le chapitre suivant (mise en volume, rembourrage) retirera cette possibilité : un défaut pris dans la mousse ne se défait plus sans dommage.

Cette table constitue un outil de diagnostic réutilisable pour les quarante expériences du livre, où les mêmes trois gestes (arc, pli, couture finale) seront répétés avec des variantes géométriques.

---

### Critères d'une bonne réponse

- Les huit erreurs imposées sont toutes couvertes.
- Chaque erreur est associée à un contrôle **antérieur** à l'étape suivante (pas un contrôle « après coup »).
- Les actions correctives sont réalistes et conformes aux méthodes du chapitre (défaire plutôt que rattraper, repasser, reposer sans tirer).
- La démontabilité est explicitement mentionnée pour chaque erreur.
- Aucune mesure ou seuil n'est inventé : seules les valeurs du chapitre sont utilisées (marge de 1 cm, glissement du milieu de l'arc toléré à 2–3 mm, ouverture de retournement de 4 à 6 cm).

### Exercice 4 — Fiche de simulation — ligne de pli

## Objectif de l'exercice
Remplir la ligne « pli » de la fiche de simulation du pilote en précisant géométrie, sens, côté d'application et effet au repos. Anticiper aussi le cas où l'on inverse le côté du pli.

## Critères d'une bonne réponse
- Les quatre items (i), (ii), (iii), (iv) sont tous remplis avec les valeurs du chapitre.
- Le côté d'application est clairement attribué (pièce A vs. pièce B).
- Le cas « inversé » est annoté avec ses conséquences sur la couture finale.
- Notations cohérentes avec le chapitre : $R$, $2R$, $L = \pi R$.

## Corrigé modèle — ligne « pli » de la fiche de simulation

### (i) Géométrie de la ligne de pli
- **Nature :** axe de symétrie du demi-cercle (pièce A).
- **Orientation :** perpendiculaire au diamètre, passant par le centre de courbure.
- **Longueur totale sur la pièce A :** $R$ (du centre de courbure au milieu de l'arc).
- **Longueur utile après pli :** $R$ — les deux moitiés du demi-cercle se superposent, la ligne de pli reste l'arête visible du volume sur une longueur $R$.
- **Sur la pièce B (rectangle) :** la ligne de pli se prolonge comme **repère d'orientation** uniquement, le long de l'axe longitudinal médian du rectangle. Elle n'y est **pas cousue**.

### (ii) Sens du pli
- **Pli choisi pour le pilote canonique :** endroit contre endroit.
- **Conséquence sur la couture finale :** couture à l'**envers** (couture invisible à l'extérieur après retournement).
- **Justification :** ce choix protège le fil des frottements, permet de repasser la marge à plat à l'intérieur, et laisse le droit extérieur libre de tout artefact pour la mise sous tension ultérieure par la mousse.

### (iii) Côté d'application
- **Le pli s'applique sur la pièce A, le demi-cercle.** C'est son axe de symétrie qui commande le pli.
- **Sur la pièce B (rectangle),** le pli se prolonge uniquement comme **repère d'orientation**, sans y être cousu. Le rectangle se plie en deux dans le mouvement, mais ce n'est pas lui qui dicte la géométrie du pli.
- **Conséquence pratique :** au moment du pliage, on aligne d'abord l'axe du demi-cercle, puis on laisse le rectangle suivre. On ne commence jamais par plier le rectangle.

### (iv) Effet attendu au repos
- Les deux moitiés du demi-cercle sont **superposées**.
- Le rectangle, plié en deux, forme un versant extérieur et une **cavité ouverte vers le bord libre** (le bord longitudinal opposé au pli).
- La pièce a un **dedans** et un **dehors** définis, un **sommet** (rencontre pli + arc + bord) et une **base** (bord libre, futur lieu de la couture finale ou de l'ouverture de retournement).
- Le volume, encore ouvert, est orienté : la forme au repos n'est plus plate.

## Cas « inversé » — annotation obligatoire si le côté change
Si l'on décide de plier **envers contre envers** (au lieu de endroit contre endroit) :
- La ligne de la fiche doit être annotée **« pli inversé »**.
- La couture finale bascule alors en **couture apparente** (à l'endroit), car l'arête extérieure change de côté.
- La couture apparente expose le fil aux frottements et laisse une arête en relief sur le volume — choix esthétique ou expérimental, mais qui doit être **explicitement écrit sur la fiche**.
- **Sinon, la fiche décrit une pièce qui n'existe pas** : une pièce dont le pli est inversé mais la couture finale invisible est contradictoire dans sa construction.

## Tableau récapitulatif de la ligne « pli »
| Item | Valeur pour le pilote canonique |
|------|----------------------------------|
| (i) Géométrie | Axe du demi-cercle, perpendiculaire au diamètre, longueur $R$ utile après pli |
| (ii) Sens | Endroit contre endroit ; couture finale à l'envers |
| (iii) Côté d'application | Pièce A (demi-cercle) ; prolongement sur pièce B comme repère seulement |
| (iv) Effet au repos | Deux moitiés superposées, cavité ouverte vers le bord libre, volume orienté |
| Cas inversé | Annotation « pli inversé » + couture finale apparente obligatoire |

## Résultat final attendu
La fiche de simulation, une fois la ligne « pli » remplie, doit permettre à un tiers (ou à soi-même, une semaine plus tard) de **reproduire exactement le même pli, dans le même sens, sur la même pièce**, sans ambiguïté. Toute fiche qui ne précise pas le côté d'application ou qui omet l'annotation « inversé » en cas de changement est une fiche inutilisable : elle décrit une pièce qui n'existe pas.

## Chapitre 3 — La forme au repos : que devient réellement le pilote ?

### Exercice 3 — Écrire les deux prompts (c)

**Critères d'une bonne réponse.** Pour (c1) : mentionner les ouvertures, le rayon de référence, la localisation de l'excès, le signe de la courbure, le comportement sous gravité, et les éléments absents. Pour (c2) : ajouter la position de liaison, l'orientation de la poche par rapport au pli, un résultat chiffré de simulation avec sa mention, et le compromis (plis intérieurs). Dix lignes maximum par prompt, phrases factuelles, aucune valeur inventée hors de la fiche du chapitre.

**Exemple de réponse modèle — (c1) Pilote au repos.**

> Manchon ouvert aux deux bouts, de longueur égale à la hauteur du rectangle du patron. Section de référence circulaire de rayon $R = 80\ \text{mm}$, fortement déformée au repos. Un seul flanc porte une poche bombée d'environ $80\ \text{mm}$ de tissu excédentaire, orientée face au sommet des demi-cercles ; le flanc opposé reste tendu. Courbure de Gauss positive sur la poche, nulle sur la partie tubulaire, négative dans la zone de transition (signature selle). Sous gravité seule, la pièce se coude fortement du côté de la poche, sans symétrie d'axe. Aucun rembourrage, aucune armature, aucune contrainte de montage. Relevé effectué au repos libre, sur table plane.

**Exemple de réponse modèle — (c2) Pilote monté en mouvement.**

> Même manchon, monté sur un pivot transversal à mi-hauteur. Configuration retenue : poche à l'extérieur du pli (config. E). Au repos sur pivot, la pièce pend en arc, poche vers le bas. À $90°$ d'inclinaison de la liaison, le flanc extérieur (poche) est le moins tendu : *résultat de simulation*, $21\,\%$ des points au-delà de $4\,\%$ d'allongement, contre $30\,\%$ pour un tube droit de mêmes dimensions. Le flanc intérieur forme des plis visibles — compromis assumé. La poche travaille peu car placée hors du pli ; le pli absorbe l'excès par des replis côté intérieur. Mouvement : rotation du pivot autour de l'axe transversal, la poche décrivant un arc extérieur. Les pourcentages cités sont des sorties du modèle (membrane élastique linéaire, sans rembourrage) et ne sont pas des mesures universelles.

**Ce qui ferait perdre des points.** Recopier mot pour mot le texte du chapitre sans respecter la contrainte de dix lignes ; inventer des chiffres autres que $21\,\%$ et $30\,\%$ ; omettre la mention « résultat de simulation » ; oublier le compromis (plis intérieurs) ; confondre la config. E (poche extérieure) et la config. P (poche intérieure).

## Chapitre 4 — Bords concave et convexe : le volume qui se ferme ou s'ouvre

### Exercice 1 — Exercice 4.1 — Trois variantes par la concavité

## Corrigé détaillé de l'exercice 4.1

### 1. Données communes aux trois variantes

On conserve, pour les trois variantes :
- Le demi-cercle identique : rayon $R$, arc de longueur $L_1$, flèche $f_1 > 0$ (bord **convexe**).
- Le rectangle de longueur $L_2 = L_1$, donc $\Delta L = L_1 - L_2 = 0$ dans les trois cas.
- Seule la flèche $f_2$ du bord du rectangle varie.

La **règle du signe de $\Delta L$** (chapitre 4) indique qu'à $\Delta L = 0$, il n'y a ni excès ni défaut de matière : le tissu n'a aucune raison de plisser ni de tirer pour loger un surplus. Les plis ou tensions résiduelles ne peuvent donc provenir que de la **règle des flèches**, c'est-à-dire de la façon dont les courbures $f_1$ et $f_2$ se répondent.

---

### 2. Variante A — $f_2 = 0$ (rectiligne contre convexe)

**Forme prédite.** Le bord rectiligne ($f_2 = 0$) n'oppose aucune courbure à la convexité du demi-cercle ($f_1 > 0$). Le volume se ferme donc modérément : la couture prend la courbure du seul bord courbé, et le rectangle cède en épousant l'arc. On obtient un **tube légèrement courbé**, dont la couture dessine une ligne courbe douce vue de face.

- **Sens de la fermeture** : fermeture partielle, le volume s'enroule côté convexe sans aller jusqu'au clos.
- **Présence de pli** : **absente**. $\Delta L = 0$, il n'y a pas d'excès à loger.
- **État au repos attendu** : tension modérée. Le rectiligne absorbe la courbure sans opposer de flèche contraire ; la couture est lisse, mais le tube n'est pas aussi net que dans le cas B.
- **État en flexion à 90° attendu** : tenue correcte, moins de points chargés que la variante B, car le bord rectiligne offre une réserve de souplesse qui se répartit mieux lorsque le tube est courbé.

**Justification (une phrase).** À $\Delta L$ nul, la flèche $f_1 > 0$ n'est pas compensée par une flèche opposée ($f_2 = 0$) ; le volume prend la courbure du bord convexe sans que la fermeture soit complète ni que la tension soit maximale.

---

### 3. Variante B — $f_2 = -f_1$ (concave complémentaire contre convexe)

**Forme prédite.** Le bord du rectangle est creusé en arc concave de flèche $-f_1$, exactement complémentaire du demi-cercle convexe de flèche $+f_1$. Les deux courbures, de signes opposés et de même valeur absolue, se répondent : la concavité accueille la convexité. Le volume se referme en **tube droit à couture courbe**, résultat établi par le simulateur 3D de l'annexe pour le montage *convexe contre concave de même diamètre*.

- **Sens de la fermeture** : fermeture nette, sans jeu, sans surplus.
- **Présence de pli** : **absente**. $\Delta L = 0$ et $|f_1| = |f_2|$ : la réception est parfaite.
- **État au repos attendu** : **tension maximale de 8 %**, le plus net des montages testés (valeur du chapitre, case 5 du livrable (f)).
- **État en flexion à 90° attendu** : **43 % des points de couture dépassent 4 % de déformation**, le plus tendu des montages testés (valeur du chapitre, case 5 du livrable (f)).

**Justification (une phrase).** À $\Delta L$ nul et flèches opposées de même valeur absolue, les courbures se complètent (règle des flèches) ; la fermeture au repos est la plus nette possible, mais la double courbure de la couture cumule ses efforts avec ceux de la flexion imposée.

---

### 4. Variante C — $f_2 = +f_1$ (convexe contre convexe, même sens)

**Forme prédite.** Les deux bords sont convexes, de flèches $+f_1$ et $+f_1$. Coudre deux convexes, c'est affronter deux renflements : la matière s'écarte de la couture des deux côtés, et l'ensemble tend à se refermer sur lui-même. Le volume prend une forme **sphérique ou de boule**, à double courbure, comme un coussin rond ou un ballon de cuir cousu de fuseaux (cas 1 du chapitre).

- **Sens de la fermeture** : fermeture totale, le volume s'enroule jusqu'à devenir un objet clos ou quasi clos.
- **Présence de pli** : **absente en principe** ($\Delta L = 0$), mais la double courbure forte concentre la tension au point de couture, ce qui peut faire apparaître de micro-plis de compression localisés.
- **État au repos attendu** : tension **élevée**. Le chapitre indique que c'est ce montage qui, à flèche égale, « accumule le plus d'effort au niveau du point de couture lorsqu'on écarte les lèvres ». Aucun chiffre n'est donné dans l'annexe pour ce cas, mais il est qualitativement le pire au repos parmi les trois variantes.
- **État en flexion à 90° attendu** : très raide. La double courbure initiale s'oppose à la courbure imposée par la flexion ; les points de couture cumulent les deux efforts et la pièce résiste au mouvement.

**Justification (une phrase).** À $\Delta L$ nul mais flèches de même signe, les deux renflements se repoussent (règle des flèches) ; le volume se referme sur lui-même en double courbure et accumule une tension résiduelle que ni le repos ni la flexion ne soulagent.

---

### 5. Tableau récapitulatif

| Grandeur | Variante A ($f_2 = 0$) | Variante B ($f_2 = -f_1$) | Variante C ($f_2 = +f_1$) |
|---|---|---|---|
| Forme | Tube légèrement courbé | Tube droit à couture courbe | Volume clos, double courbure |
| Fermeture | Partielle | Nette | Totale |
| Pli | Absent | Absent | Absent (micro-plis possibles) |
| Repos | Tension modérée | **8 % max** (le plus net) | Tension élevée (le pire) |
| Flexion 90° | Tenue correcte | **43 % des points > 4 %** (le plus tendu) | Très raide |

Les valeurs chiffrées de la variante B (8 % et 43 %) sont celles du simulateur 3D de l'annexe, reportées dans le tableau du chapitre. Pour les variantes A et C, aucune valeur chiffrée n'est donnée par l'annexe : on s'en tient à la prédiction qualitative, que la vérification expérimentale viendra confirmer ou infirmer.

---

### 6. Vérification des prédictions

L'exercice demande de vérifier les prédictions par le simulateur (annexe) ou, à défaut, par un montage papier à l'échelle 1:1. Voici la démarche attendue pour le montage papier.

**Matériel.** Papier à patron (80 g/m² environ, suffisamment souple pour se courber, suffisamment rigide pour tenir sa forme), règle graduée, compas, crayon, ciseaux, ruban adhésif fin (type masking tape) pour simuler la couture.

**Tracé.** Pour chaque variante, tracer :
- Le demi-cercle de rayon $R$ (par exemple $R = 100\,\text{mm}$ pour une manipulation aisée). Son arc a pour longueur $L_1 = \pi R$.
- Le rectangle de longueur $L_2 = L_1 = \pi R$ et de largeur arbitraire (par exemple 60 mm), dont le bord supérieur porte la flèche $f_2$ de la variante considérée :
  - A : bord supérieur droit, $f_2 = 0$.
  - B : bord supérieur creusé en arc concave de flèche $f_2 = -f_1$.
  - C : bord supérieur bombé en arc convexe de flèche $f_2 = +f_1$.

**Assemblage.** Affronter les deux bords bord à bord, les maintenir par du ruban adhésif posé à cheval sur la jointure, en commençant par les milieux puis en subdivisant (quarts, huitièmes) pour respecter la méthode d'épinglage du chapitre.

**Observations attendues.**

- **Variante A.** Le tube se courbe légèrement côté demi-cercle. La couture dessine une courbe douce. Aucune tension visible, aucun pli. En forçant la flexion à 90°, le papier résiste modérément et la jointure reste lisse.
- **Variante B.** Le tube est droit, la couture dessine une courbe nette. Au repos, la pièce est parfaitement stable. En forçant la flexion à 90°, le papier résiste fortement : la jointure a tendance à se déformer, voire à se déchirer si le papier est fragile. C'est la signature du comportement « net au repos, raide en flexion ».
- **Variante C.** Le volume se referme spontanément en boule. La jointure est difficile à maintenir plane : le ruban adhésif se plisse ou se tend fortement selon la façon dont on le pose. En forçant la flexion à 90°, la pièce refuse de se courber proprement : elle pivote ou se déforme hors de l'axe.

**Erreurs fréquentes à éviter.**
- Confondre la longueur $L$ et la flèche $f$ : deux bords de même longueur peuvent porter des flèches de signes opposés. Vérifier au compas que les arcs ont bien la même corde et que seule la flèche change.
- Tracer les arcs à main levée : la moindre asymétrie fausse l'observation. Utiliser le compas et la règle.
- Utiliser un papier trop rigide (carton) ou trop souple (soie de papier) : le comportement observé ne correspondrait à aucun des trois cas. Un papier à patron standard ou un papier d'imprimante 80 g/m² convient.
- Oublier de subdiviser l'épinglage : si l'on ne fixe que les deux extrémités et le milieu, les variantes B et C présentent des plis parasites qui masquent le phénomène géométrique pur.

**Conclusion de la vérification.** Le montage papier confirme qualitativement les prédictions : la variante B est bien la plus nette au repos et la plus raide en flexion, la variante C produit bien un volume clos sous tension, la variante A est bien un intermédiaire. Les valeurs chiffrées (8 % et 43 %) ne sont accessibles que par le simulateur 3D de l'annexe ; le papier ne donne que la tendance.

## Chapitre 5 — Différence de longueur : l'excès, le défaut et ce qu'ils produisent

### Exercice 2 — Deux bandes de longueurs différentes

**Données.** Deux bandes de même largeur $40\,$mm, longueurs $L_{\text{court}} = 300\,$mm et $L_{\text{long}} = 340\,$mm. Assemblage sans préparation (pas d'épis, pas de répartition volontaire).

**Calcul préalable.**

$$\Delta L = 340 - 300 = 40\,\text{mm} \quad (\text{excès, pas un défaut})$$

**Densité linéique** (rapportée au bord long, qui porte l'excès) :

$$\frac{\Delta L}{L_{\text{long}}} = \frac{40}{340} \approx 0{,}118\,\text{mm/mm} \approx 1{,}2\,\text{mm/cm}$$

Cette densité ($\approx 1{,}2\,$mm/cm) est nettement inférieure au seuil d'embu ($\sim 10\,$mm/cm mentionné dans le chapitre pour des concentrations extrêmes). **On attend donc une fronce régulière, pas un embu.** Attention : l'écart de $40\,$mm est un **excès** de matière sur le bord long, pas un défaut sur le bord court. Le bord court n'a pas « moins de matière qu'il ne devrait » : il a exactement la longueur qu'on lui a donnée. C'est le bord long qui a $40\,$mm à ranger.

---

### Observations attendues aux quatre étapes

| Étape | Observation attendue | Régime | Localisation des 40 mm |
|---|---|---|---|
| 1. À plat, avant de serrer le fil | Les deux bandes sont posées bord à bord, alignées sur l'encoche d'origine. Le bord long dépasse de $40\,$mm à l'extrémité opposée. Aucune déformation. | Aucun (géométrie libre) | Écart brut, visible en bout |
| 2. Après le premier point, pièce tenue à bout de bras | La couture force les deux bords à coïncider. Le bord long, ayant $40\,$mm de matière à ranger sur $300\,$mm de couture, commence à onduler. Ondulations **irrégulières** car non préparées. | Amorce de fronce mal répartie | L'excès se range en géométrie sur le bord long |
| 3. Après repassage | Le fer aplatit les ondulations mais ne supprime pas l'excès : les $40\,$mm sont toujours là. Les fronces s'aplatissent en texture visible, ou, si l'excès s'est concentré en certains points pendant la couture, un léger embu local apparaît. La ligne de couture peut denteler légèrement. | Fronce aplatie ou embu localisé | L'excès est toujours dans la pièce, redistribué |
| 4. En tendant dans le sens de la longueur | La pièce s'incurve : le bord long ($340\,$mm) décrit un arc plus grand que le bord court ($300\,$mm). Les fronces s'accentuent ou se redistribuent. **Pas de couture qui tire, pas de bord court tendu sans ondulation** : ces symptômes sont ceux du défaut (chapitre, section « Défaut »), or nous sommes dans un **excès**. Si la tension appliquée est modérée, le bord court s'étire élastiquement et la pièce revient au repos dès qu'on relâche. | Accentuation des fronces ; courbure de la pièce | Les $40\,$mm d'excès forcent la pièce à quitter le plan |

---

### Points pédagogiques à retenir

1. **L'excès se range toujours.** Sans préparation (épis, repères), il se range mal : fronces irrégulières, couture qui dentelle. Mais il se range. Le défaut, lui, ne se range pas : il se paie en tension résiduelle.
2. **La densité $1{,}2\,$mm/cm reste dans le régime de la fronce**, pas de l'embu. L'embu nécessite une concentration bien plus forte ($\gtrsim 10\,$mm/cm selon le chapitre).
3. **Étape 4 — piège fréquent.** On pourrait croire que « tendre la pièce » révèle un défaut. Non : tendre une pièce en excès accentue la courbure et les fronces, parce que le bord long garde sa longueur supplémentaire. Tendre une pièce en *défaut* révèle au contraire la tension résiduelle dans la couture.
4. **Ordre de grandeur.** $40\,$mm sur $300\,$mm, c'est $\sim 13\%$ d'excès : c'est visible, mais pas catastrophique. Le cas $80/100$ du chapitre ($31\,$mm sur $157\,$mm, soit $\sim 20\%$) est plus extrême et donne $55\%$ de tension au modèle avant conversion géométrique.

---

### Erreurs fréquentes des étudiants

- Confondre excès et défaut : ici, c'est bien un excès ($340 > 300$), donc les symptômes du défaut (couture qui tire, bord court tendu) **n'apparaissent pas**.
- Croire que le repassage supprime l'excès : il le redistribue, pas le supprime. Les $40\,$mm sont toujours là.
-Attribuer à cette expérience le seuil de $10\,$mm/cm du chapitre : ce seuil est donné pour un cas de concentration extrême ($31\,$mm sur $30\,$mm), pas pour une répartition sur $300\,$mm.

### Exercice 3 — Classer cinq exemples de la vie courante

**Critères de classification (chapitre 5).**

- **Excès réparti** : l'excès est étalé sur toute la longueur, densité uniforme, ondulations fines et mobiles (fronce régulière). Pas de ligne nette, pas d'arête.
- **Excès localisé** : l'excès est concentré sur une zone courte ou borné par des ancrages. Trois formes : **embu** (bosse lisse, sans arête), **pli** (arête fixe, ligne de dessin), **soufflet** (pli ouvrable, fonctionnel, borné par deux lignes d'ancrage).

---

### 1. Jupe plissée — plis réguliers du col à l'ourlet

**Classification : excès localisé (répété).**

**Justification.** Chaque pli individuel est une concentration d'excès dotée d'une **arête fixe** (obtenue au fer), ce qui correspond exactement à la définition du pli dans le chapitre : « une embu dotée d'une arête. Il a une géométrie fixe, il tient. » Le pli est classé dans la catégorie *excès localisé* (tableau du chapitre). La répétition des plis sur toute la longueur est une stratégie de répartition *globale*, mais la nature géométrique de chaque pli reste celle d'un excès localisé avec arête. On ne doit pas confondre avec la fronce (sans arête, texture mobile).

---

### 2. Coussin au genou d'un pantalon quand on plie la jambe

**Classification : excès localisé — soufflet.**

**Justification.** Le chapitre cite **explicitement** le genou de pantalon comme exemple de soufflet : « Le soufflet est un pli que je borne à deux lignes d'ancrage […] de sorte qu'il puisse s'ouvrir et se fermer. L'excès y est stocké à plat, puis restitué quand l'objet bouge : **genou de pantalon**, coude… » Le coussin qui se forme est un excès fonctionnel, borné par les coutures du pantalon, qui se déploie quand la jambe plie et se referme quand elle se tend. Ce n'est pas un embu (qui serait une bosse lisse sans fonction), ni une fronce (qui serait mobile et sans ancrage).

---

### 3. Manchette de chemise froncée par un élastique

**Classification : excès réparti.**

**Justification.** L'élastique répartit l'excès sur tout le tour du poignet en **petites ondulations égales**, sans arête, sans ligne nette. C'est la définition même de la fronce régulière : « ondulations fines, mobiles, texture, pas de ligne nette » (tableau du chapitre). La densité est uniforme, la répartition continue, les plis sont mobiles et non fixés au fer.

---

### 4. Renflement sous l'aisselle d'un vêtement trop serré à l'épaule

**Classification : excès localisé — embu.**

**Justification.** Le renflement est une **bosse lisse, sans arête**, apparue parce que l'excès de tissu s'est concentré dans une zone courte (sous l'aisselle) sans trouver de direction de pliage préférentielle. Le chapitre le décrit ainsi : « L'embu est la réponse d'un tissu souple à une surdensité locale. […] un renflement lisse à proximité immédiate de la couture, qui disparaît dès qu'on tire dessus. » Ce n'est pas un pli (pas d'arête), pas un soufflet (pas de fonction ouvrable), pas une fronce (pas réparti).

---

### 5. Housse de canapé à couture de côté entièrement froncée

**Classification : excès réparti.**

**Justification.** La couture est **entièrement froncée** pour absorber l'épaisseur de l'assise : l'excès est étalé sur toute la longueur de la couture, en ondulations fines et régulières, sans arête, sans concentration locale. C'est la fronce régulière du chapitre : densité uniforme, aspect contrôlé, texture continue. La fonction (absorber l'épaisseur) est assurée par la répartition, pas par une concentration.

---

### Tableau récapitulatif

| # | Situation | Classification | Forme précise |
|---|---|---|---|
| 1 | Jupe plissée | Excès localisé (répété) | Pli (arête fixe) |
| 2 | Genou de pantalon | Excès localisé | Soufflet |
| 3 | Manchette froncée | Excès réparti | Fronce régulière |
| 4 | Renflement sous l'aisselle | Excès localisé | Embu |
| 5 | Housse de canapé froncée | Excès réparti | Fronce régulière |

---

### Critères d'une bonne réponse

- **Identifier la forme précise** (fronce, embu, pli, soufflet) avant de classer en réparti/localisé.
- **Justifier par un critère géométrique** : présence ou absence d'arête, longueur de répartition, caractère fonctionnel (soufflet).
- **Ne pas confondre** : pli ≠ fronce (le pli a une arête, la fronce non) ; embu ≠ soufflet (le soufflet est borné et fonctionnel, l'embu est une bosse libre) ; genou de pantalon = soufflet (pas embu, le chapitre le dit explicitement).
- **Cas limite discutable** : la jupe plissée peut être défendue comme « excès réparti » si l'on considère la répartition *globale* des plis sur toute la longueur, mais la nature géométrique de chaque pli (arête fixe) en fait un excès localisé au sens du chapitre. Une bonne réponse discute cette ambiguïté.

### Exercice 4 — Mesurer ΔL sur une pièce déjà montée

## Contexte

Quand la couture est déjà faite, les deux bords ont été forcés à coïncider le long d'une même ligne. L'écart $\Delta L$ a été « rangé » dans le volume (fronce, embu, pli) ou dans la tension (couture qui tire). Pour le mesurer **a posteriori**, il faut « dérouler » mentalement la couture et retrouver les deux longueurs d'origine.

---

## Procédure en cinq points

### 1. Identifier la ligne de mesure

**Ce qu'il faut faire.** Repérer la ligne de couture réelle, celle que l'aiguille a suivie. C'est cette ligne, et non le bord de coupe ni la lisière brute, qui définit les deux longueurs $L_1$ et $L_2$. Si la couture est visible (fil, surpiqûre), on la suit directement. Si elle est cachée (doublure, couture intérieure), on la repère en palpant le bourrelet du fil ou en ouvrant légèrement la pièce.

**Pourquoi.** Le chapitre insiste : « je mesure chacun d'eux le long de cette ligne — pas le long de la lisière brute, pas le long du bord de coupe ». Sur une courbe, la marge de couture n'est pas équidistante en longueur, donc mesurer le bord de coupe donnerait un $\Delta L$ faux.

---

### 2. Définir le sens et l'origine commune

**Ce qu'il faut faire.** Choisir une **origine unique** sur la ligne de couture : une couture traversante, une encoche de montage, un point de repère visible (étiquette, début de surpiqûre). À partir de cette origine, on mesurera les deux bords **dans le même sens** (par exemple, de gauche à droite, ou du haut vers le bas). Placer des repères temporaires (épingles, craie) tous les 50 ou 100 mm le long de la couture, en partant de l'origine.

**Pourquoi.** Le chapitre prévient : « sans origine commune, je compare des longueurs qui ne commencent pas au même endroit, et $\Delta L$ n'a plus de sens ». Les repères intermédiaires permettent aussi de voir **où** l'excès se trouve (étalé ou concentré).

---

### 3. Choisir l'outil et mesurer sans tirer

**Ce qu'il faut faire.** Utiliser un **ruban souple** (mètre de couturière), posé à plat sur la table, sans tirer. Suivre la ligne de couture par segments successifs si la courbe est serrée (rayon < 50 mm). Lire la longueur totale de chaque bord le long de la couture, depuis l'origine jusqu'à l'extrémité.

**Pourquoi.** Le chapitre insiste : « je ne tends pas. Un mètre ruban tiré s'allonge sur une diagonale de tissu et ment de plusieurs millimètres ». Sur une pièce montée, le tissu peut être en tension (surtout en cas de défaut) : si on tire le ruban, on mesure la longueur sous contrainte, pas la longueur au repos.

**Alternative.** Si la pièce est trop déformée pour être mesurée à plat, on peut la découdre partiellement (sur quelques centimètres) pour libérer la contrainte, puis mesurer les deux bords séparément.

---

### 4. Calculer $\Delta L$ avec le signe

**Ce qu'il faut faire.** Noter $L_1$ la longueur du bord le plus long, $L_2$ la longueur du bord le plus court. Calculer :

$$\Delta L = L_1 - L_2$$

Puis comparer à la **longueur de référence** (celle que le plan exige, ou celle du partenaire déjà monté) pour déterminer le signe effectif :

- Si $\Delta L > 0$ par rapport à la référence : **excès** (j'ai plus de matière que d'espace).
- Si $\Delta L < 0$ par rapport à la référence : **défaut** (j'ai moins de matière que d'espace).

**Pourquoi.** Le chapitre explique : « $\Delta L$ est un nombre signé, pas une valeur absolue ». Le signe indique le régime : excès (fronce, embu, pli, soufflet) ou défaut (tension, déformation).

---

### 5. Relier le nombre au comportement visible

**Ce qu'il faut faire.** Calculer la densité linéique :

$$\text{densité} = \frac{|\Delta L|}{\ell}$$

où $\ell$ est la longueur de répartition (en général le bord le plus long). Puis observer la pièce et vérifier la cohérence :

- **Si $\Delta L > 0$ (excès) et densité faible** (quelques mm/cm, uniforme) : on doit voir une **fronce régulière**, avec des ondulations fines et perpendiculaires à la couture.
- **Si $\Delta L > 0$ et densité élevée** (> 10 mm/cm, concentrée) : on doit voir un **embu** (bosse lisse) ou un **pli** (arête fixe).
- **Si $\Delta L < 0$ (défaut)** : on doit voir un **bord qui se tend**, une **couture qui tire** (points enfoncés, fil tendu), et éventuellement une **déformation d'angle**.

**Pourquoi.** Le chapitre établit la chaîne complète : « $\Delta L$ → tension au modèle → manifestation sur la matière ». Mesurer $\Delta L$ a posteriori, c'est vérifier que le comportement observé correspond bien à la valeur calculée. Si on voit des fronces mais que $\Delta L$ est négatif, c'est qu'il y a une erreur de mesure ou que l'excès vient d'ailleurs (biais, déformation du tissu).

---

## Exemple de réponse modèle

> **Procédure de mesure de $\Delta L$ sur une pièce montée :**
>
> 1. **Ligne de mesure** : suivre la ligne de couture réelle, pas le bord de coupe.
> 2. **Origine commune** : partir d'une encoche de montage ou d'une couture traversante, placer des repères tous les 100 mm.
> 3. **Outil** : ruban souple posé à plat, sans tirer, en suivant la courbe par segments.
> 4. **Calcul** : $\Delta L = L_1 - L_2$ (bord long − bord court), puis comparer à la référence pour le signe.
> 5. **Vérification** : calculer la densité $|\Delta L|/\ell$ et vérifier que le comportement visible (fronce, embu, tension) correspond à la valeur obtenue.

---

## Critères d'une bonne réponse

Une procédure complète doit :

1. **Préciser la ligne de mesure** (ligne de couture, pas bord de coupe).
2. **Définir une origine commune** et un sens unique.
3. **Choisir un outil adapté** (ruban souple) et une méthode sans tension.
4. **Calculer $\Delta L$ avec le signe**, en distinguant l'écart entre les deux bords et l'écart par rapport à la référence.
5. **Relier le nombre au comportement visible** (densité, régime, manifestation).

Une procédure qui oublie l'origine commune, qui mesure le bord de coupe au lieu de la ligne de couture, ou qui ne vérifie pas la cohérence entre le nombre et l'observation, est incomplète.

## Chapitre 6 — Courbure et couture : ce que le tissu accepte et ce qu'il refuse

### Exercice 1 — Calculer le défaut d'angle

## Étape 1 : Calculer l'angle demandé par le cône

Le cône a une base de rayon $B = 8$ cm et une génératrice $G = 12$ cm. L'angle de développement nécessaire est :

$$\theta_{\text{demandé}} = \frac{2\pi B}{G} = \frac{2\pi \times 8}{12} = \frac{16\pi}{12} = \frac{4\pi}{3} \text{ rad}$$

Conversion en degrés :

$$\theta_{\text{demandé}} = \frac{4\pi}{3} \times \frac{180°}{\pi} = 240°$$

**L'angle demandé est donc exactement 240°.**

---

## Étape 2 : Analyser chaque secteur

### Secteur A
- Angle fourni : $\theta_A = 240°$
- Défaut d'angle : $\Delta\theta = |240° - 240°| = 0°$

**Conclusion** : Aucun défaut. Le secteur correspond exactement au cône demandé. La couture refermante se fermera sans tension ni excès. Le cône sera géométriquement parfait.

---

### Secteur B
- Angle fourni : $\theta_B = 300°$
- Défaut d'angle : $\Delta\theta = |300° - 240°| = 60°$

Le secteur fournit **60° de trop** (excès de matière).

**Conversion en longueur d'arc** sur le rayon extérieur $R = 12$ cm :

$$L_{\text{excès}} = \frac{60°}{360°} \times 2\pi \times 12 = \frac{1}{6} \times 75,4 \approx 12,6 \text{ cm}$$

La couture refermante a une longueur de $R - r = 12 - 4 = 8$ cm. Il faut donc compenser **12,6 cm d'excès sur 8 cm de couture**, soit environ 1,6 cm par centimètre de couture.

**Conclusion** : Excès (bosse). La compensation demandée est **énorme** : plus de 1,5 fois la longueur de couture. Même un tissu souple refusera cet excès sans fronces très visibles ou vrillage du cône. Le bord de la base ondulera fortement.

---

### Secteur C
- Angle fourni : $\theta_C = 270°$
- Défaut d'angle : $\Delta\theta = |270° - 240°| = 30°$

Le secteur fournit **30° de trop** (excès de matière).

**Conversion en longueur d'arc** sur le rayon extérieur $R = 14$ cm :

$$L_{\text{excès}} = \frac{30°}{360°} \times 2\pi \times 14 = \frac{1}{12} \times 87,96 \approx 7,3 \text{ cm}$$

La couture refermante a une longueur de $R - r = 14 - 6 = 8$ cm. Il faut donc compenser **7,3 cm d'excès sur 8 cm de couture**, soit environ 0,9 cm par centimètre de couture.

**Conclusion** : Excès (bosse). La compensation demandée est **importante mais envisageable** pour un tissu souple sur une couture de 8 cm. Un tissu raide refusera et formera des plis rigides le long de la couture refermante.

---

## Synthèse

| Secteur | $\Delta\theta$ | Type | Compensation | Acceptable ? |
|---------|----------------|------|--------------|--------------|
| A | 0° | Parfait | Aucune | Oui, idéal |
| B | 60° | Excès | 12,6 cm sur 8 cm | Non, impossible |
| C | 30° | Excès | 7,3 cm sur 8 cm | Limite, tissu souple uniquement |

**Règle pratique** : Un défaut d'angle supérieur à 5° (tissu souple) ou 2° (tissu raide) nécessite une correction du patron. Ici, seul le secteur A est utilisable tel quel.

### Exercice 2 — Assembler deux arcs de rayons différents

## Démarche expérimentale attendue

### Matériel nécessaire
- Deux bandes de tissu (idéalement un tissu souple type jersey ou coton fin)
- Première paire : largeurs 4 cm et 6 cm, longueur 30 cm chacune
- Deuxième paire : largeurs 4 cm et 8 cm, longueur 30 cm chacune
- Mètre ruban, épingles, machine à coudre

---

## Protocole

**Premier assemblage (4 cm et 6 cm)** :
1. Poser les deux bandes bord à bord, endroit contre endroit
2. Épingler en répartissant uniformément la différence de largeur (2 cm) sur toute la longueur de 30 cm
3. Coudre à 1 cm du bord
4. Mesurer la longueur réelle de chaque bord après assemblage
5. Observer la forme prise par l'assemblage : pli, courbure, tension

**Deuxième assemblage (4 cm et 8 cm)** :
1. Répéter avec les bandes de 4 cm et 8 cm (différence de 4 cm)
2. Mesurer et observer de la même manière

---

## Observations attendues

### Premier assemblage (écart de 2 cm)
- **Longueur mesurée** : Les deux bords devraient mesurer environ 30 cm après couture (la couture force l'égalisation)
- **Forme obtenue** : L'assemblage se courbe naturellement. Le bord de 6 cm (le plus long) forme un léger excès qui se traduit par une courbure convexe du côté du bord de 4 cm
- **Intensité du pli** : Modérée. Si le tissu est souple, la courbure est régulière et le pli est fin et réparti

### Deuxième assemblage (écart de 4 cm)
- **Longueur mesurée** : Environ 30 cm également
- **Forme obtenue** : La courbure est nettement plus prononcée. Le bord de 8 cm forme un excès important qui crée une courbure forte, voire des fronces si le tissu ne peut pas s'étirer suffisamment
- **Intensité du pli** : Forte. Le pli est plus marqué, plus serré, et peut former des vagues visibles

---

## Relation observée

**Plus l'écart de largeurs est grand, plus la courbure imposée est forte, et plus le pli (ou les fronces) est intense.**

Cette relation est linéaire en première approximation : doubler l'écart de largeurs double approximativement l'intensité de la courbure.

---

## Vérification avec la formule du défaut d'angle

La formule donnée est :

$$\Delta\theta = L \frac{|R_1 - R_2|}{R_1 R_2}$$

Dans notre cas, les « rayons » correspondent aux largeurs des bandes (car la largeur détermine la courbure lorsqu'on roule la bande). Posons :
- $R_1 = 4$ cm (bande étroite)
- $R_2 = 6$ cm (première bande large), puis $R_2 = 8$ cm (deuxième bande large)
- $L = 30$ cm (longueur de couture)

**Premier cas** ($R_1 = 4$, $R_2 = 6$) :

$$\Delta\theta = 30 \times \frac{|4 - 6|}{4 \times 6} = 30 \times \frac{2}{24} = 30 \times 0,083 = 2,5 \text{ rad} \approx 143°$$

**Deuxième cas** ($R_1 = 4$, $R_2 = 8$) :

$$\Delta\theta = 30 \times \frac{|4 - 8|}{4 \times 8} = 30 \times \frac{4}{32} = 30 \times 0,125 = 3,75 \text{ rad} \approx 215°$$

**Rapport** : $\frac{3,75}{2,5} = 1,5$

Le défaut d'angle est 1,5 fois plus grand dans le deuxième cas, ce qui correspond bien à l'observation : la courbure est nettement plus prononcée quand l'écart de largeurs passe de 2 cm à 4 cm.

---

## Erreurs fréquentes

- **Ne pas répartir uniformément** : Si l'on concentre la différence de largeur à un seul endroit, on obtient un pli localisé au lieu d'une courbure régulière
- **Tirer sur le tissu pendant la couture** : Cela fausse les mesures et crée des tensions artificielles
- **Mesurer avant couture** : Les bords ont des longueurs différentes avant assemblage ; c'est après couture que la contrainte s'exerce et que la courbure apparaît

---

## Conclusion

L'expérience confirme que la formule $\Delta\theta = L |R_1 - R_2| / (R_1 R_2)$ prédit correctement la tendance : un écart de rayons (ou de largeurs) plus grand produit un défaut d'angle plus important, donc une courbure plus forte et un pli plus intense.

## Chapitre 7 — Rembourrage : une mousse sous la peau

### Exercice 4 — Rédiger un paragraphe de prudence

**Nature de l'exercice.** Exercice ouvert de rédaction. Le corrigé propose un exemple de réponse modèle (200–250 mots, ton direct, trois risques + gestes), suivi des critères d'évaluation.

---

**Exemple de réponse modèle.**

> La mousse donne du volume, mais elle ne garantit rien d'autre que sa présence sous la peau. Elle ne garantit pas la tenue dans le temps : une mousse peu dense s'affaisse après des semaines d'usage, et la pièce perd son volume initial — un échantillon vieilli en compression répétée permet d'anticiper ce comportement sans le supprimer. Elle ne garantit pas l'absence de défauts : la précontrainte lisse en apparence les irrégularités de patron, mais celles-ci réapparaissent au premier lavage ou après quelques compressions — coudre un échantillon, le laver, le manipuler, puis le comparer à l'original, révèle ce que la tension initiale masquait. Elle ne garantit pas la durabilité de la couture : si la tension est mal répartie, la mousse use le fil par frottement continu, plus vite qu'une peau seule — renforcer le point et choisir un fil adapté réduit ce risque sans l'éliminer. Elle ne garantit pas le confort : une mousse ferme donne un beau volume mais une assise rigide — tester la main sur un coupon de la mousse choisie, avant de couper, est le seul moyen de trancher. Elle ne garantit pas la beauté de la forme : un volume plein peut être aussi inélégant qu'un volume vide, si le patron n'a pas été pensé pour l'épaisseur choisie. Ce que la mousse promet, c'est une poussée. Ce qu'elle exige en retour, c'est un essai, un échantillon, une mesure. Aucune table, aucune règle de ce chapitre, aucune expérience rapportée ne dispense de coudre un rectangle, dans la matière exacte de la pièce, et de regarder ce qui se passe vraiment.

*(environ 240 mots)*

---

**Critères d'une bonne réponse.**

- Longueur respectée : $200$–$250$ mots.
- Au moins **trois risques concrets** cités (tenue dans le temps, défauts masqués, durabilité de la couture, confort, beauté de la forme, solidité du volume — au choix).
- Pour chaque risque, un **geste d'atelier** précis qui le réduit sans le supprimer (échantillon vieilli, lavage de l'échantillon, fil renforcé, test de la main sur coupon, etc.).
- **Ton direct** : ni promesse absolue (« ça tiendra toujours »), ni alarmisme (« ça ne tiendra jamais »).
- **Pas de référence inventée** : pas de marque, pas de nom d'outil, pas d'artiste cité.
- Mention explicite que **l'essai sur la matière réelle est indispensable**, cohérente avec la conclusion du chapitre.
- Cohérence avec les notations et valeurs du chapitre (compression, précontrainte, longueur utile, retrait).

**Erreurs fréquentes.**

- Ton dramatique ou au contraire trop rassurant.
- Risques énoncés sans geste d'atelier correspondant.
- Confusion entre densité et dureté (ex. : « une mousse dense est forcément ferme »).
- Promesse implicite de rendement garanti, en contradiction avec la conclusion du chapitre.

## Chapitre 8 — Où cela se déchire, et comment on l'empêche

### Exercice 1 — Repérer les cinq points de déchirure probable

## Corrigé détaillé — Exercice 1

### Objet d'étude choisi

Pour cet exercice, on prend l'exemple d'un **sac à bandoulière en toile**, avec doublure intérieure, poche plaquée sur le devant, et sangle réglable passée dans des passants cousus. Cet objet cumule plusieurs géométries critiques décrites au chapitre 8.

### Méthode d'observation

Selon le protocole du chapitre, on examine la pièce sous **lumière rasante**, en la manipulant doucement. La lumière rasante révèle les micro-déformations : fils surélevés, fibres qui peluchent, trous d'aiguille élargis. On inspecte aussi l'intérieur quand c'est possible (doublure, envers des coutures).

---

### Les cinq points de déchirure probable

#### Point 1 — Amorçage par **cran** (sollicitation : **pelage**)

**Localisation** : angle rentrant de la doublure, à la jonction entre le fond du sac et le côté.

**Description** : Pour que la doublure épouse le volume du sac, un cran triangulaire a été coupé dans la marge de couture de l'angle rentrant. Selon le chapitre, « le cran est le premier coupable » : il crée une entaille qui, sous charge, concentre la contrainte à sa pointe. Si le cran dépasse la ligne de couture (règle : « la pointe du cran doit s'arrêter à un millimètre du dernier point »), il devient une amorce de déchirure.

**Sollicitation dominante** : **Pelage**. Le fond du sac, alourdi par le contenu, tire la doublure vers le bas ; le tissu se replie à l'angle rentrant et sollicite la couture en arrachement.

**Usure observée** : Sur un sac usagé, on voit souvent à cet endroit un début d'effilochage de la doublure, ou un petit trou qui s'agrandit à chaque lavage.

---

#### Point 2 — Amorçage par **angle vif** (sollicitation : **traction**)

**Localisation** : coin supérieur du sac, à la jonction entre le panneau avant et le gousset latéral.

**Description** : Le patron présente un angle à 90°, non arrondi. Le chapitre indique qu'« un angle à 90 degrés, ou pire, à 60 degrés, concentre toute la tension du tissu en un seul sommet ». La solution géométrique est d'arrondir avec « un rayon de trois à cinq millimètres ».

**Sollicitation dominante** : **Traction normale**. Quand on tire sur le rabat ou la bandoulière, les deux panneaux s'écartent et la couture travaille en tension pure.

**Usure observée** : Fil du tissu qui cède fibre par fibre au sommet de l'angle ; petit trou triangulaire qui apparaît après quelques mois d'usage.

---

#### Point 3 — Amorçage par **fin de couture** (sollicitation : **traction**)

**Localisation** : extrémité de la couture de la poche plaquée, en haut à droite.

**Description** : La ligne de points s'arrête net. Selon le chapitre, « les deux derniers fils ne sont retenus que par un nœud ou un point d'arrêt ». Si le point d'arrière est trop court (« deux points au lieu de quatre »), la couture se défait. Le chapitre recommande : « quatre points d'arrière, puis un nœud, puis un point de couture à la main rabattu sur lui-même ».

**Sollicitation dominante** : **Traction normale**. Quand on glisse la main dans la poche ou qu'on y range un objet lourd, la couture est tirée dans l'axe du fil.

**Usure observée** : La couture commence à bâiller par l'extrémité ; un ou deux fils cassent, puis la couture s'ouvre progressivement, « comme une fermeture éclair qu'on ouvre à l'envers ».

---

#### Point 4 — Amorçage par **surpiquage mal placé** (sollicitation : **cisaillement**)

**Localisation** : surpiquage décoratif qui traverse l'angle du rabat, à moins de 2 mm du bord.

**Description** : Le surpiquage est trop près du bord et traverse l'angle sans le suivre. Le chapitre avertit : « s'il est trop près du bord, il perfore le tissu dans une zone déjà tendue. S'il traverse un angle sans le suivre, il crée une ligne de perforation qui agit comme un pointillé de découpe. » Règle : « ne jamais surpiquer à moins de trois millimètres d'une couture structurelle, et à toujours suivre la courbe plutôt que la couper ».

**Sollicitation dominante** : **Cisaillement**. Le rabat pivote et frotte contre le corps du sac ; la couture est sollicitée en coupe, les points cisaillés latéralement.

**Usure observée** : Tissu qui se fend le long de la ligne de surpiquage, surtout à l'angle ; abrasion interne visible sous lumière rasante.

---

#### Point 5 — Amorçage par **trou** (sollicitation : **pelage**)

**Localisation** : trou de passage de la sangle, dans le passant cousu sur le côté du sac.

**Description** : Le trou dans le tissu est une amorce de déchirure. Le chapitre précise : « la contrainte se concentre autour du périmètre du trou ». La solution est l'œillet : « L'œillet métallique ou cousu transforme ce périmètre fragile en un anneau rigide qui répartit la charge sur toute sa circonférence. » Dans les pièces articulées, chaque point de pivot est doté d'un œillet cousu main, avec huit points rayonnants.

**Sollicitation dominante** : **Pelage**. La sangle tire le passant vers le haut, hors du plan du tissu ; la couture est sollicitée en arrachement.

**Usure observée** : Tissu qui se déchire autour du trou, surtout si l'œillet est absent ou mal posé ; déformation permanente du passant.

---

### Croquis de synthèse

```
        [2] Angle vif
         ↓
    ┌────────────┐
    │            │
    │   [4] Surpiquage
    │    ↗       │
    │  ┌──────┐  │
    │  │Poche │  │
    │  └──[3]─┘  │ ← Fin de couture
    │            │
    │      [5] ←── Trou (passant)
    └────────────┘
         ↓
      [1] Cran (doublure, angle rentrant)
```

---

### Comparaison avec l'usure réelle

Sur un sac ayant servi plusieurs mois, on observe typiquement :
- **Point 1 (cran)** : petit trou dans la doublure, à l'angle rentrant.
- **Point 3 (fin de couture)** : couture de poche qui s'ouvre par l'extrémité.
- **Point 5 (trou)** : passant déformé, tissu effiloché autour du trou.

Les points 2 et 4 sont souvent moins visibles à l'œil nu, mais apparaissent sous lumière rasante : micro-fissures au sommet de l'angle, ligne de perforation le long du surpiquage.

**Conclusion** : Les cinq types d'amorçage identifiés dans le chapitre (cran, angle, fin de couture, surpiquage, trou) correspondent chacun à un mécanisme mécanique précis. Les repérer avant la couture permet de choisir le renfort adapté : arrondi pour l'angle, surpiqué plus long pour la fin de couture, entoilage pour le trou, œillet pour le point de pivot.

### Exercice 2 — Décrire la différence mécanique entre traction, cisaillement et pelage

## Exemple de réponse modèle

### Traction normale

**Direction de la force** : perpendiculaire à la couture, les deux panneaux sont écartés l'un de l'autre. La force s'exerce dans l'axe du fil.

**Mécanisme de rupture** : traction du fil. Chaque point est sollicité en tension pure ; si la couture est régulière, la charge se répartit entre les points. La rupture, si elle survient, vient du tissu lui-même plutôt que du fil (chapitre : « la rupture, si elle vient, vient du tissu lui-même plutôt que de la couture »).

**Signe visible avant rupture** : les points bâillent légèrement, le fil s'étire, les trous d'aiguille s'élargissent de façon uniforme le long de la couture.

**Renfort le plus adapté** : surpiqué simple, parallèle à la couture principale, à $3$–$4 \, \text{mm}$, et dépassant la couture de $5 \, \text{mm}$ de chaque côté pour ne pas déplacer la concentration.

### Cisaillement

**Direction de la force** : parallèle à la couture, les deux panneaux glissent en sens opposés. La force s'exerce latéralement sur les points.

**Mécanisme de rupture** : coupe du fil par abrasion. Le fil frotte contre les bords des trous d'aiguille et s'use fibre par fibre. La rupture n'est pas franche mais progressive (chapitre : « elle affaiblit progressivement »).

**Signe visible avant rupture** : peluchage des fibres du fil, usure visible sous lumière rasante, déformation ovale des trous d'aiguille.

**Renfort le plus adapté** : surjet rabattu. Les deux marges de couture couchées dans le même sens puis surpiquées créent une épaisseur de quatre couches qui transforme la ligne fragile en bande rigide.

### Pelage

**Direction de la force** : hors du plan du tissu, un panneau est replié à $90°$ ou plus, comme on pèle la peau d'une orange. La force arrache les points hors du plan.

**Mécanisme de rupture** : arrachement du fil. Chaque point concentre la totalité de la force sur une surface minuscule. C'est le mode de rupture le plus destructeur pour une peau cousue (chapitre : « la sollicitation la plus destructrice »).

**Signe visible avant rupture** : déformation localisée autour du dernier point, trou d'aiguille qui s'agrandit en cône, tissu qui se soulève hors du plan.

**Renfort le plus adapté** : combinaison d'un entoilage (dépassant d'au moins $1 \, \text{cm}$ dans toutes les directions) et d'un galon cousu à cheval sur la couture.

### Schéma à main levée (description)

Trois petits dessins côte à côte :
- **Traction** : deux rectangles séparés par une ligne de couture, deux flèches horizontales s'éloignant l'une de l'autre.
- **Cisaillement** : deux rectangles superposés, deux flèches horizontales de sens opposés, parallèles à la couture.
- **Pelage** : deux rectangles dont l'un est replié vers le haut, une flèche verticale soulevant le panneau replié.

## Critères d'une bonne réponse

- **Exactitude mécanique** : les directions de force et les mécanismes correspondent strictement aux définitions du chapitre.
- **Précision du vocabulaire** : « traction du fil », « coupe du fil », « arrachement du fil » sont clairement distingués et correctement attribués.
- **Signes observables** : chaque mode est associé à un signe visible, pas uniquement à une description théorique.
- **Renfort adapté** : la réponse mentionne le renfort spécifique recommandé par le chapitre (surpiqué / surjet rabattu / entoilage + galon), et non un renfort générique.
- **Schéma** : un schéma à main levée avec flèches de force pour chaque mode atteste d'une compréhension spatiale.
- **Longueur et densité** : une page maximum, descriptions denses, pas de redondances. Une réponse trop longue signale souvent une compréhension floue.
- **Usage des propres mots** : la reformulation montre que l'étudiant a intégré les mécanismes ; le copier-coller du chapitre ne démontre rien.

## Erreurs fréquentes

- Inverser traction et pelage (confusion entre « écartement des panneaux » et « repli hors du plan »).
- Omettre le signe avant rupture : l'exercice le demande explicitement.
- Citer un renfort inadapté (ex. : surpiqué simple pour du pelage, alors que le chapitre prescrit entoilage + galon).
- Ne pas mentionner que le pelage est le mode le plus destructeur : c'est une hiérarchie essentielle du chapitre.
- Rédiger au-delà d'une page : la concision fait partie de l'exercice.

### Exercice 4 — Rédiger un cahier de mesure

## Démarche attendue

Le cahier de mesure est l'outil central du protocole maison du chapitre (« ce cahier est précieux parce qu'il permet de comparer »). Il doit être **réutilisable**, **comparatif** et **conservé** comme bibliothèque de données mécaniques personnelle. Aucune valeur ne doit être inventée : le tableau est rempli lors d'essais réels.

## Exemple de protocole complet

**Objet testé** : couture droite de $10 \, \text{cm}$ assemblant deux rectangles de tissu identique, renforcée par un surpiqué parallèle.

**Variable observée principale** : résistance en traction normale (charge à laquelle la couture cède, ou déformation maximale sous charge donnée).

**Mode de sollicitation** : traction normale. Deux panneaux écartés perpendiculairement à la couture, conformément à la définition du chapitre.

**Protocole de chargement** : charge progressive, par paliers, selon la méthode du chapitre :
$$
100 \, \text{g} \;\rightarrow\; 200 \, \text{g} \;\rightarrow\; 500 \, \text{g} \;\rightarrow\; 1 \, \text{kg} \;\rightarrow\; 2 \, \text{kg} \;\rightarrow\; \dots
$$
À chaque palier, la charge est maintenue $30 \, \text{s}$ avant de passer au suivant. La charge équivalente en newtons se calcule par $F = m \cdot g$, avec $g \approx 9{,}81 \, \text{m/s}^2$.

**Critère d'arrêt (défaillance)** — à fixer avant l'essai et à conserver identique entre essais comparables. Choisir un critère unique parmi :
- Premier fil cassé,
- **ou** déformation permanente $\geq 2 \, \text{mm}$,
- **ou** séparation visible des panneaux sur $\geq 1 \, \text{mm}$.

**Renfort en place** : décrire précisément (type, dimensions, fil, densité de points, terminaison) pour pouvoir reproduire l'essai.

## Tableau de mesures (à remplir lors des essais — aucune valeur inventée)

| Essai n° | Date | Charge (g) | Charge (N) | Durée (s) | Mode (traction / cisaillement / pelage) | Point d'amorçage observé | Renfort en place | Défaillance ? (oui/non, type) |
|----------|------|------------|------------|-----------|------------------------------------------|--------------------------|------------------|--------------------------------|
| 1 | | | | | | | | |
| 2 | | | | | | | | |
| 3 | | | | | | | | |
| 4 | | | | | | | | |
| 5 | | | | | | | | |
| 6 | | | | | | | | |
| 7 | | | | | | | | |
| 8 | | | | | | | | |

## Colonnes indispensables (justification)

- **Essai n° et date** : pour comparer dans le temps et retrouver le contexte.
- **Charge appliquée (g et N)** : masse pour la manipulation, force en newtons pour la comparaison mécanique ($F = m \cdot g$).
- **Durée sous charge** : le fluage est une variable invisible mais décisive (chapitre : « sur la durée — heures, jours, semaines — cette poussée statique fatigue le fil »).
- **Mode de sollicitation** : traction, cisaillement, pelage — une couture qui tient $500 \, \text{g}$ en traction peut n'en tenir que $200$ en pelage.
- **Point d'amorçage observé** : sous lumière rasante, noter précisément où apparaît le premier signe.
- **Renfort en place** : description complète pour comparaison future.
- **Défaillance** : oui/non, et type (fil cassé, déformation, séparation).

## Observations qualitatives à consigner en marge du tableau

- État du fil sous lumière rasante (peluchage, étirement, trou d'aiguille élargi).
- Migration éventuelle de la mousse (si la pièce est rembourrée).
- Tenue de l'entoilage (a-t-il glissé, cloqué ?).
- Déformation visible du tissu, localisation précise.
- Bruit éventuel (craquement de fil, glissement).

## Itérations : la règle de la variable unique

Entre deux essais, **ne changer qu'une seule variable à la fois** (chapitre : « si la couture cède, je ne change qu'une seule variable à la fois »). Ajouter un surpiqué, OU élargir l'entoilage, OU changer de fil, OU remplacer le point droit par un point zigzag. La comparaison entre deux essais qui ne diffèrent que par une variable indique exactement ce que cette variable apporte.

## Objectif de tenue

Répéter le cycle jusqu'à ce que la pièce tienne une charge double de la charge maximale prévue en usage. Ce facteur $2$ est la marge de sécurité du chapitre : il compense fluage, fatigue, usure du fil, et sollicitations non prévues.

## Erreurs fréquentes

- Changer plusieurs variables à la fois entre deux essais : impossible alors d'attribuer un effet à une cause.
- Ne pas noter la durée : le fluage est une variable invisible mais décisive.
- Oublier de fixer un critère d'arrêt unique : sans critère fixe, les essais ne sont pas comparables.
- Ne pas observer sous lumière rasante : les micro-déformations échappent à l'œil nu en lumière directe.
- Inventer des valeurs dans le tableau au lieu de le laisser vide en attente d'essais réels.
- Perdre le cahier : c'est la bibliothèque de données mécaniques personnelle, et selon le chapitre, « au bout de trente-deux expériences, le cahier vaut plus qu'un diplôme ».
- Abandonner l'essai au premier résultat : la valeur du cahier vient de la comparaison entre essais, pas d'une mesure isolée.

## Chapitre 10 — Expériences 5 à 8 : rectangle et triangle

### Exercice 1 — Tracer et mesurer

## Objectif
Construire à l'échelle 1:1 les deux pièces de l'expérience 5, vérifier la compatibilité de la couture commune et calculer le défaut d'angle qui génère le volume conique.

## Étape 1 — Tracé du rectangle
- Tracer un rectangle R1–R2–R3–R4 dans le sens horaire.
- Côté R1–R2 = Côté R3–R4 = **24 cm** (côté A).
- Côté R1–R4 = Côté R2–R3 = **12 cm** (côté B).
- Vérifier les diagonales : $d = \sqrt{24^2 + 12^2} = \sqrt{720} \approx 26{,}83\ \text{cm}$. Des diagonales égales garantissent les angles droits.

## Étape 2 — Tracé du triangle isocèle
- Tracer la base de **24 cm**.
- Placer le milieu de la base, puis élever la perpendiculaire sur **12 cm** : c'est la hauteur $h$.
- Relier le sommet S aux deux extrémités de la base. Les deux côtés latéraux ont pour longueur :
$$L = \sqrt{h^2 + \left(\frac{\text{base}}{2}\right)^2} = \sqrt{12^2 + 12^2} = 12\sqrt{2} \approx 16{,}97\ \text{cm}$$

## Étape 3 — Longueur de couture commune
La couture principale assemble le côté R1–R2 du rectangle à la base du triangle. Par construction :
$$\ell_{\text{couture}} = 24\ \text{cm} \quad \text{sur les deux pièces.}$$
La concordance est parfaite en théorie. En pratique, on prévoit **0,5 cm de marge** de chaque côté (rappel du chapitre : le biais du triangle étire légèrement la ligne).

## Étape 4 — Angle à la base du triangle
On applique la formule donnée :
$$\tan(\alpha) = \frac{h}{\text{base}/2} = \frac{12}{12} = 1$$
$$\alpha = \arctan(1) = 45°$$

> **Remarque sur la valeur du chapitre.** Le texte indique « environ 63° » pour ce même triangle. Cette valeur correspondrait à $\tan(\alpha) \approx 1{,}96$, donc à un rapport $h/(\text{base}/2) \approx 2$, ce qui n'est pas le cas ici (rapport = 1). L'écart provient très probablement d'une inversion de rapport dans le calcul-source du chapitre ($\text{base}/h = 24/12 = 2 \Rightarrow \arctan(2) \approx 63{,}4°$). Pour le présent exercice, on s'en tient strictement à la formule prescrite, qui donne **$\alpha = 45°$**.

## Étape 5 — Défaut d'angle par bout de couture
Le rectangle aborde la couture à 90°. Le triangle l'aborde à $\alpha$. Le défaut par extrémité vaut :
$$\delta = 90° - \alpha = 90° - 45° = 45°$$
Sur les deux bouts cumulés :
$$\Delta = 2\delta = 2 \times 45° = 90°$$
C'est cette rotation relative totale de **90°** entre les bords du rectangle qui, une fois la couture fermée, transforme l'assemblage plat en volume conique.

## Résultat final
- Longueur de couture commune : $24\ \text{cm}$ (identique des deux côtés).
- Angle à la base du triangle : $\alpha = 45°$.
- Défaut d'angle par bout : $45°$. Défaut cumulé : $90°$.

## Points de vigilance
- Bien reporter les cotes **au crayon** et non au stylo, pour pouvoir corriger.
- Vérifier l'équerrage du rectangle par les diagonales avant de couper.
- Ne pas confondre la hauteur du triangle (perpendiculaire à la base) avec la longueur du côté latéral ($\approx 16{,}97\ \text{cm}$).

### Exercice 3 — Fiche complète de l'expérience 5

## Nature de l'exercice
Exercice ouvert de rédaction. Le corrigé propose un **exemple de réponse modèle** puis liste les **critères d'une bonne réponse**.

---

## Exemple de réponse modèle

### Fiche de simulation — Expérience 5

- **Nom :** Cône tronqué symétrique.
- **Pièces :**
  - 1 rectangle R1–R2–R3–R4, 24 × 12 cm.
  - 1 triangle isocèle, base 24 cm, hauteur 12 cm, sommet S.
- **Cotes clés :**
  - Couture commune : 24 cm.
  - Angle à la base du triangle : $\alpha = 45°$ (par $\tan\alpha = 12/12 = 1$).
  - Défaut d'angle par bout : $\delta = 90° - 45° = 45°$.
  - Défaut cumulé : $\Delta = 90°$.
  - Côtés latéraux du triangle : $12\sqrt{2} \approx 16{,}97\ \text{cm}$.
- **Ordre d'assemblage :**
  1. Couture principale : base du triangle sur R1–R2 (endroit contre endroit, épinglée par segments de 4 cm).
  2. Seconde couture : R2–R3 sur le côté latéral droit du triangle.
  3. Fermeture de R3–R4.
- **Ligne de pli :** oui, marquée au fer au milieu de R3–R4, juste sous S. Elle fait office de nervure et fixe l'axe de symétrie du cône.
- **Excès :** 2 cm répartis sur l'arc de base du cône (côté base large).
- **Méthode de rattrapage :** fronce douce répartie sur 8 cm de longueur d'arc. On préfère la fronce au gousset car elle est réversible et conserve le caractère artisanal du volume.
- **Mousse compatible :** rectangle de mousse 20 × 10 cm, épaisseur 2 cm, densité 30 kg/m³. Insérée plié dans le cône ; elle épouse la paroi conique, reste plane sur la base large et se comprime légèrement au sommet.
- **Liaison obtenue :**
  - Liaison principale : **charnière linéaire** le long de R1–R2 / base du triangle.
  - Liaison secondaire : **liaison fixe** le long de R2–R3 / côté du triangle.
- **Forme au repos :** cône tronqué stable, base large en haut, posé sur sa petite base. Volume symétrique, tenue debout sans appui.
- **Remarque pratique :** variante la plus équilibrée du chapitre ; à réaliser en premier pour calibrer la méthode avant d'aborder les becs et pointes.

### Points de vigilance — trois erreurs fréquentes

1. **Erreur : inverser l'ordre des coutures.**
   - *Symptôme :* le sommet S ne tombe pas au milieu de R3–R4 ; le cône penche.
   - *Correction :* toujours coudre la couture principale **avant** la fermeture. Si l'erreur est faite, découdre la fermeture, repositionner S, puis refermer.

2. **Erreur : piquer la couture principale en une seule passe.**
   - *Symptôme :* le biais du triangle étire, la couture commune ne mesure plus 24 cm des deux côtés, un bec apparaît.
   - *Correction :* épingler par segments de 4 cm, piquer segment par segment, en tenant le tissu du triangle légèrement en compression sous le pied-de-biche.

3. **Erreur : oublier la ligne de pli au fer.**
   - *Symptôme :* le volume s'aplatit, perd son axe de symétrie, le cône « tombe » d'un côté.
   - *Correction :* marquer le pli au fer sur le milieu de R3–R4 avant l'assemblage final, et le rafraîchir après retournement.

---

## Critères d'une bonne réponse

Une fiche complète et recevable doit contenir **toutes les rubriques** du modèle du chapitre, dans l'ordre :

1. **Nom** de l'expérience (descriptif, pas un simple numéro).
2. **Pièces** avec cotes exactes (rectangle ET triangle, tous deux cités).
3. **Cotes clés** incluant au minimum : longueur de couture commune, angle à la base $\alpha$, défaut d'angle par bout $\delta$, défaut cumulé $\Delta$.
4. **Ordre d'assemblage** en trois étapes (couture principale → seconde couture → fermeture), dans cet ordre impératif.
5. **Ligne de pli** : préciser « oui » ou « non » et sa position.
6. **Excès** : valeur chiffrée (en cm) et localisation.
7. **Méthode de rattrapage** : nommer la technique (fronce, empu ou gousset) avec ses dimensions.
8. **Mousse compatible** : dimensions et épaisseur, comportement dans le volume.
9. **Liaison obtenue** : type de la liaison principale (charnière linéaire) et secondaire (liaison fixe).
10. **Forme au repos** : description qualitative de la tenue (stable, instable, couchée, etc.).
11. **Remarque pratique** : conseil d'usage ou avertissement.
12. **Section « points de vigilance »** ajoutée : au moins **trois erreurs** identifiées, chacune accompagnée de son **symptôme** et de sa **correction**.

### Qualité de la rédaction
- Vocabulaire technique du chapitre respecté (charnière linéaire, liaison fixe, empu, fronce, gousset, défaut d'angle).
- Cotes numériques cohérentes avec celles du chapitre (24 × 12 cm pour le rectangle, 24 × 12 cm pour le triangle isocèle).
- Pas d'invention de marque, d'outil ou de référence extérieure.
- Formules en LaTeX si des calculs sont rappelés.
- La section « points de vigilance » doit porter sur des erreurs **réalistes** d'atelier, pas sur des fautes de calcul abstraites.

## Chapitre 11 — Expériences 9 à 12 : deux demi-cercles

### Exercice 2 — Excès de 8 % sur un arc

## Corrigé détaillé

### Étape 1 — Calcul des longueurs d'arc

Pour deux demi-cercles de diamètre $D = 20$ cm ($R = 10$ cm) :

- **Arc de référence (petit arc)** : $L_1 = \pi \times 10 \approx 31{,}4$ cm.
- **Arc avec excès de 8 %** : $L_2 = 31{,}4 \times 1{,}08 \approx 33{,}9$ cm.
- **Différence (excès à résorber)** : $\Delta L = L_2 - L_1 \approx 2{,}5$ cm.

### Étape 2 — Méthode de traçage de l'arc allongé

Deux options géométriques sont possibles pour obtenir un arc de $33{,}9$ cm :

- **Option A — Augmenter le rayon.** Pour un demi-cercle ($\theta = \pi$ rad), le nouveau rayon doit valoir :
$$R' = \frac{L_2}{\pi} \approx \frac{33{,}9}{\pi} \approx 10{,}8 \text{ cm}$$
soit un diamètre $D' \approx 21{,}6$ cm. La pièce garde sa forme de demi-cercle, mais son bord droit est plus long que celui de l'autre pièce.

- **Option B — Élargir l'angle.** En gardant $R = 10$ cm, l'angle balayé devient :
$$\theta = \frac{L_2}{R} = \frac{33{,}9}{10} = 3{,}39 \text{ rad} \approx 194°$$
Le bord « droit » n'est alors plus un diamètre strict : il forme une corde légèrement plus courte que $20$ cm, et la pièce dépasse le demi-cercle.

L'option A est la plus simple à mettre en œuvre et la plus proche de l'esprit des expériences du chapitre.

### Étape 3 — Assemblage et observations

Lorsqu'on coud les deux arcs ensemble en résorbant l'excès du grand arc sur le petit (méthode de l'embu, grand arc placé dessous contre les griffes d'entraînement de la machine, comme indiqué dans la note d'atelier pour l'expérience 12), on observe :

- **La couture d'arc n'est plus au milieu du volume.** Elle se déplace vers le côté du petit arc. C'est exactement le phénomène observé dans l'expérience 12 du chapitre (avec $D_1 = 20$ cm et $D_2 = 16$ cm), mais provoqué ici par un excès de longueur plutôt que par une différence de diamètre.

- **L'excès se place préférentiellement aux pôles et le long de la couture.** Aux extrémités de l'arc, le tissu du grand demi-cercle forme un léger bombement, une « joue » plus convexe que l'autre face. Le volume ressemble à un **galet asymétrique**.

- **La pièce n'est plus symétrique.** Le côté du grand arc (celui qui portait l'excès) bombe davantage ; le côté du petit arc se tend. Le déficit angulaire n'est plus réparti uniformément : il est plus marqué côté petit arc, qui devient plus rigide.

- **La couture d'arc est décalée** : si l'on pose la pièce sur sa tranche, la ligne de couture n'est plus à mi-hauteur mais plus proche de la face tendue (côté petit arc).

### Étape 4 — Croquis attendu

Le croquis doit comporter deux vues :

- **Vue de profil** : montrer deux faces de courbure différente, avec la couture d'arc clairement décalée vers le bas (côté petit arc), et une épaisseur maximale légèrement supérieure à celle de l'expérience 9 ($> 3{,}5$ cm) du côté du grand arc.
- **Vue de dessus** : montrer l'asymétrie du bombement, avec une face plus convexe que l'autre.

Légendes indispensables : position de la couture d'arc, sens du décalage, indication « côté excès » et « côté tendu ».

### Interprétation géométrique

L'excès de 8 % introduit un surplus de matière qui ne peut pas être aplati. Le tissu excédentaire se répartit en courbure positive supplémentaire du côté du grand arc, tandis que le petit arc, plus contraint, concentre le déficit angulaire. C'est le même principe que l'expérience 12, où le petit demi-cercle ($D_2 = 16$ cm, $R = 8$ cm) a une courbure de référence $K = 1/8^2 \approx 0{,}0156$ cm⁻¹ plus forte que le grand ($K = 1/10^2 = 0{,}01$ cm⁻¹).

### Critères d'une bonne réponse

- Description précise de l'asymétrie et du décalage de la couture.
- Croquis légendé avec les deux vues demandées.
- Lien explicite avec l'expérience 12 et la notion de déficit angulaire non uniforme.
- Mention de la méthode d'assemblage (embu, grand arc dessous, crans pour répartir l'excès).

### Exercice 3 — Prompt de la forme au repos (expérience 11)

## Corrigé détaillé

### 1. Rappel des caractéristiques de l'expérience 11

D'après le chapitre :
- Deux demi-cercles identiques de diamètre $D = 26$ cm.
- Fermeture du diamètre par un **pli plat de 1,5 cm**, surpiqué à **2 mm** du bord.
- Toile de coton moyenne, 220 g/m², écru.
- Forme au repos : **coussin à arête**, avec une ligne de flexion nette le long du diamètre ; double courbure douce et étalée.
- Épaisseur au centre : environ 4,5 cm (valeur du tableau-synthèse du chapitre).
- Courbure maximale : $1/13^2 \approx 0{,}006$ cm⁻¹.

### 2. Prompt modèle (5 phrases)

> Vue de trois quarts en légère contre-plongée d'un coussin de coton écru à double courbure, posé sur une table d'atelier en bois clair, mesurant environ 26 cm de long pour une épaisseur de 4,5 cm au centre, soit près de 87 % de la longueur d'une règle graduée de 30 cm disposée à côté pour l'échelle. Une couture apparente court le long de l'arc qui borde la pièce, tandis qu'un pli plat surpiqué à 2 mm du bord ferme le diamètre et forme une arête vive traversant tout le volume. La lumière latérale et douce, venant de la gauche, modèle la double courbure et révèle le sombre sillon du pli de fermeture ainsi que le léger bombement des deux faces. Le tissu, un coton moyen de 220 g/m², présente un grain visible et une teinte écrue naturelle, sans aucun motif. L'arrière-plan, flou mais lisible, laisse deviner le plateau en bois clair de la table d'atelier, sans autre objet que la règle et la pièce.

### 3. Critères d'une bonne réponse

Un prompt réussi doit contenir, dans un ordre logique et en 3 à 5 phrases :

| Élément attendu | Valeur / précision |
|---|---|
| Cadrage | Vue de trois quarts + légère contre-plongée |
| Échelle | Règle de 30 cm ; la pièce (26 cm) en occupe $26/30 \approx 86{,}7 \%$, soit **près de 87 %** (et non « les deux tiers » qui correspondraient à 67 %) |
| Matière | Coton écru, 220 g/m², couture d'arc apparente, pli surpiqué à 2 mm |
| Lumière | Latérale, douce, révélant le pli du diamètre et la double courbure |
| Arrière-plan | Table d'atelier en bois clair, neutre |
| Forme | Coussin à arête, épaisseur ≈ 4,5 cm, double courbure douce |

### 4. Points de vigilance

- **Ne pas mentionner de « crans visibles le long de la courbe »** : les crans sont taillés dans la marge de couture, à l'intérieur du volume retourné ; ils sont donc invisibles une fois la pièce assemblée.
- **Ne pas inventer d'épaisseur** : la valeur 4,5 cm figure explicitement dans le tableau-synthèse du chapitre pour l'expérience 11 ; toute autre valeur serait une invention.
- **Ne pas confondre avec l'expérience 9** (boule aplatie, couture totale) ni l'expérience 10 (calotte double, diamètre ouvert).
- **Préciser le surpiquage à 2 mm** : c'est un détail distinctif de l'expérience 11 par rapport aux trois autres.
- **Proportion correcte** : 26 cm sur une règle de 30 cm représente bien $\frac{26}{30} \times 100 \approx 86{,}7 \%$, et non $\frac{2}{3} \approx 66{,}7 \%$.

## Chapitre 12 — Expériences 13 à 16 : cercle et rectangle (fond de cylindre)

### Exercice 1 — Calcul du rayon

**Objectif** : déterminer le rayon de coupe du disque pour obtenir une circonférence de couture (ligne de piqûre) de 620 mm, avec une marge de couture de 10 mm.

**Étape 1 – Identifier la circonférence utile.**
La circonférence utile est celle qui sera effectivement assemblée au rectangle, mesurée sur la ligne de couture. L'énoncé impose :
$$C_{\text{utile}} = 620\ \text{mm}.$$

**Étape 2 – Calculer le rayon utile.**
La relation fondamentale du chapitre est $C = 2\pi r$. On isole $r$ :
$$r_{\text{utile}} = \frac{C_{\text{utile}}}{2\pi} = \frac{620}{2\pi} \approx \frac{620}{6{,}2832} \approx 98{,}68\ \text{mm}.$$
On retient $r_{\text{utile}} \approx 98{,}7\ \text{mm}$ (arrondi au dixième, cohérent avec la précision du mètre ruban).

**Étape 3 – Ajouter la marge de couture.**
Le chapitre précise systématiquement une marge de 10 mm tout autour du disque. Le rayon de coupe est donc :
$$r_{\text{coupe}} = r_{\text{utile}} + 10\ \text{mm} \approx 98{,}7 + 10 = 108{,}7\ \text{mm}.$$
Le diamètre de coupe correspondant est $D_{\text{coupe}} = 2 \times 108{,}7 \approx 217{,}4\ \text{mm}$.

**Étape 4 – Vérification expérimentale.**
Une fois le disque coupé, on pose un mètre ruban souple sur la ligne située à 10 mm du bord (c'est-à-dire à $r_{\text{utile}}$ du centre) et on lit le périmètre. Théoriquement, on doit retrouver exactement :
$$C_{\text{mesurée}} = 2\pi \times r_{\text{utile}} = 2\pi \times 98{,}7 \approx 620\ \text{mm}.$$

**Écart attendu.**
- Si la coupe est soignée (ciseaux cranteurs ou rotary cutter guidé), l'écart doit rester inférieur à $\pm 1\ \text{mm}$.
- Un écart supérieur à 2 mm est significatif : le chapitre rappelle qu'« un écart de deux millimètres se voit, se sent sous les doigts, et produit soit un léger embu, soit une tension qui déforme le cercle ».
- Sources d'erreur fréquentes : épaisseur du trait de craie, tissu qui glisse sous la règle, déformation du disque lors de la manipulation.

**Résultat final** :
$$\boxed{r_{\text{coupe}} \approx 108{,}7\ \text{mm}\quad (D_{\text{coupe}} \approx 217{,}4\ \text{mm}).}$$

### Exercice 2 — Prédiction de l'embu

**Données de l'erreur.**
Le disque est coupé avec un diamètre supérieur de 20 mm à la valeur prévue, soit un rayon excédentaire de $\Delta r = +10\ \text{mm}$. L'excès de circonférence sur la ligne de couture vaut :
$$\Delta C = 2\pi \times \Delta r = 2\pi \times 10 \approx 62{,}83\ \text{mm} \approx 63\ \text{mm}.$$

**Prédiction : embu localisé plutôt que fronce régulière.**
Avec 4 crans cardinaux (0°, 90°, 180°, 270°), l'excès de 63 mm se répartit en 4 quartiers, soit environ $63/4 \approx 15{,}7\ \text{mm}$ d'excès par quartier. Or, entre deux crans, le bord du disque reste un arc de cercle rigide : on ne peut pas « absorber » 15 mm d'excès sur une longueur d'arc de $\approx 141\ \text{mm}$ (un quart de la circonférence utile de 565 mm) sans former des godets. La prédiction est donc :
- un **godaillage/embu localisé entre les crans**, car le tissu du disque, en excès, ne trouve pas à se loger dans la couture droite du rectangle ;
- pas de fronce régulière, car la fronce suppose un serrage continu (fil de fronce), ce qui n'est pas le cas ici : la couture est une liaison linéaire annulaire à longueur fixe.

Le chapitre le formule clairement : « Quand le disque est trop grand, le tissu du disque est en excès : il faut l'écraser en fronce pour le faire tenir dans la circonférence du rectangle. » Mais sans fil de fronce, cet « écrasement » se traduit par des plis radiaux localisés entre les crans.

**Vérification expérimentale attendue.**
À l'assemblage, on observera :
- 4 zones lisses (au niveau des crans, là où l'épinglage a forcé l'alignement) ;
- 4 zones godaillées entre les crans, avec de petits plis rayonnants partant de la couture vers l'extérieur du disque ;
- le fond du cylindre sera légèrement bombé de manière irrégulière.

**Comparaison avec un disque 10 mm trop petit.**
Si le rayon est cette fois $\Delta r = -10\ \text{mm}$, le déficit de circonférence est le même en valeur absolue ($\approx 63\ \text{mm}$), mais le mécanchange de mécanisme :
- c'est **le rectangle qui est en excès** par rapport au disque ;
- l'excès se traduit par des **plis verticaux le long de la paroi du cylindre**, et non par des godets radiaux sur le fond ;
- la couture tire le disque vers le haut et déforme le cercle en polygone.

**La tension n'est donc pas symétrique.** Le chapitre le souligne : « Il faut distinguer ici deux situations qui se ressemblent visuellement mais qui relèvent de mécanismes différents. » Les deux défauts ont la même amplitude géométrique (63 mm) mais des manifestations morphologiques distinctes :
- disque trop grand → godaillage radial sur le fond (excès de courbure) ;
- disque trop petit → plis verticaux sur la paroi (excès de longueur linéaire).

**Critères d'une bonne réponse.**
- Calcul correct de $\Delta C = 2\pi\times 10 \approx 63\ \text{mm}$.
- Prédiction argumentée par la répartition des crans (4 quartiers, excès par quartier).
- Distinction claire des deux mécanismes (disque en excès vs rectangle en excès).
- Conclusion explicite sur l'asymétrie des tensions : la liaison annulaire n'est pas symétrique par échange des rôles des deux pièces.

### Exercice 3 — Contours en coordonnées

**Données.**
Expérience 13 : disque de diamètre 200 mm, ligne de couture à $r = 90\ \text{mm}$ (rayon utile = rayon de coupe 100 mm − marge 10 mm). On cherche les coordonnées de 12 points régulièrement espacés, soit un pas angulaire de $\Delta\theta = 360°/12 = 30°$.

**Formules.**
$$x(\theta) = r\cos\theta,\qquad y(\theta) = r\sin\theta,\qquad r = 90\ \text{mm}.$$

**Valeurs de référence.**
On utilise $\cos 30° = \frac{\sqrt{3}}{2} \approx 0{,}8660$, $\sin 30° = \frac{1}{2} = 0{,}5$. Donc :
$$90\cos 30° = 90 \times \frac{\sqrt{3}}{2} = 45\sqrt{3} \approx 77{,}94\ \text{mm},\qquad 90\sin 30° = 45\ \text{mm}.$$

**Tableau des 12 points** (arrondi au centième de millimètre) :

| $\theta$ (°) | $x$ (mm) | $y$ (mm) |
|---:|---:|---:|
| 0 | 90,00 | 0,00 |
| 30 | 77,94 | 45,00 |
| 60 | 45,00 | 77,94 |
| 90 | 0,00 | 90,00 |
| 120 | −45,00 | 77,94 |
| 150 | −77,94 | 45,00 |
| 180 | −90,00 | 0,00 |
| 210 | −77,94 | −45,00 |
| 240 | −45,00 | −77,94 |
| 270 | 0,00 | −90,00 |
| 300 | 45,00 | −77,94 |
| 330 | 77,94 | −45,00 |

**Vérifications rapides (ordre de grandeur et cas limites).**
- Aux angles cardinaux (0°, 90°, 180°, 270°), on retrouve bien $(\pm r, 0)$ et $(0, \pm r)$ : cohérent avec la définition des 4 crans cardinaux du chapitre.
- La symétrie est respectée : $x(\theta) = x(-\theta)$ et $y(\theta) = -y(-\theta)$.
- Le module de chaque point vaut $\sqrt{x^2 + y^2} = r = 90\ \text{mm}$ (vérifiable par exemple pour $\theta = 30°$ : $77{,}94^2 + 45^2 \approx 6075 + 2025 = 8100 = 90^2$).

**Usage en atelier.**
- Les 4 lignes correspondant à 0°, 90°, 180°, 270° donnent les positions des **crans cardinaux** sur le gabarit.
- Les 8 points intermédiaires servent de **crans secondaires** (le chapitre prévoit 4 crans principaux + 12 crans intermédiaires pour un crantage tous les 10 mm ; ici, on dispose de 8 crans secondaires espacés de 30°, suffisants pour guider l'épinglage avant d'ajouter les crans de marge).
- Ce tableau permet de tracer la circonférence par points sur un papier-carton, puis de la reporter sur le tissu avec une précision supérieure au compas pour les grands rayons.

### Exercice 4 — Prompt d'étape de couture circulaire

**Exemple de réponse modèle (5 phrases à l'impératif, conforme aux consignes du chapitre).**

> 1. Épingle le disque à l'intérieur de l'anneau, endroit contre endroit, en alignant d'abord les quatre crans cardinaux (0°, 90°, 180°, 270°) puis en répartissant uniformément la circonférence entre eux.
> 2. Couds au point droit, longueur 2,5 mm, dans le sens anti-horaire, sans lever le pied, en laissant la main gauche guider le tissu vers l'aiguille.
> 3. Maintiens en permanence les marges de couture couchées vers le rectangle, du même côté, pour éviter tout basculement sous le pied-de-biche.
> 4. Vérifie que la couture se referme exactement sur le premier point, sans chevauchement ni trou, puis arrête par trois points arrière.
> 5. Cranter la marge du disque tous les 10 mm sur 5 mm de profondeur, sans atteindre la ligne de couture, puis retourne l'ouvrage et presse le fond au fer.

**Critères d'une bonne réponse.**
- **Nombre de phrases** : 5 maximum, toutes à l'impératif (consigne opérationnelle directe).
- **Couverture des 5 points obligatoires** :
  1. *Repérage des quatre crans* : mention explicite des crans cardinaux (0°, 90°, 180°, 270°) et de leur alignement.
  2. *Sens de couture* : anti-horaire pour un droitier (justification du chapitre : la main gauche guide, la droite reste libre).
  3. *Longueur de point* : 2,5 mm (valeur nominale du chapitre pour le sergé de coton standard ; 3 mm admis uniquement pour tissus épais/enduits, ce qui n'est pas le cas ici).
  4. *Gestion des marges* : couchées vers le rectangle (et non vers le disque), car c'est la paroi cylindrique qui doit prolonger le fond sans rupture.
  5. *Crantage final* : tous les 10 mm, profondeur 5 mm, sans entailler la ligne de couture (valeurs exactes du chapitre pour un rayon utile de 90 mm).
- **Précision technique** : présence d'éléments concrets (arrêt de couture, pied-de-biche, épinglage endroit contre endroit).
- **Affichage** : la consigne doit être lisible d'un coup d'œil au-dessus de la machine — phrases courtes, verbes d'action en tête.
- **Exclusion** : aucune mention de marque, d'outil d'IA ou de référence externe ; uniquement le vocabulaire de l'atelier tel que défini dans le chapitre (liaison linéaire annulaire, crans cardinaux, crantage, marge de 10 mm).

## Chapitre 13 — Expériences 17 à 20 : secteur de couronne (le cône)

### Exercice 1 — Calculer l’angle du cône et la différence des arcs

**Corrigé détaillé**

**Rappels des formules :**
- Conversion en radians : $\alpha_{rad} = \alpha_{deg} \times \frac{\pi}{180}$
- Arc intérieur : $L_{int} = r \times \alpha_{rad}$
- Arc extérieur : $L_{ext} = R \times \alpha_{rad}$
- Différence (excès) : $L_{ext} - L_{int} = (R - r) \times \alpha_{rad}$
- Angle au sommet : $\sin(\beta/2) = \frac{\alpha_{rad}}{2\pi}$

---

**Secteur A ($r = 4$ cm, $R = 12$ cm, $\alpha = 90^\circ$)**
- $\alpha_{rad} = 90 \times \frac{\pi}{180} = \frac{\pi}{2} \approx 1,571$ rad.
- a) $L_{int} = 4 \times \frac{\pi}{2} = 2\pi \approx 6,28$ cm. $L_{ext} = 12 \times \frac{\pi}{2} = 6\pi \approx 18,85$ cm.
- b) Différence : $18,85 - 6,28 = 12,57$ cm (valeur exacte : $4\pi$ cm).
- c) $\sin(\beta/2) = \frac{\pi/2}{2\pi} = \frac{1}{4} = 0,25$. Donc $\beta/2 = \arcsin(0,25) \approx 14,48^\circ$, soit un angle au sommet $\beta \approx 28,96^\circ$.

---

**Secteur B ($r = 0$ cm, $R = 10$ cm, $\alpha = 60^\circ$)**
- $\alpha_{rad} = 60 \times \frac{\pi}{180} = \frac{\pi}{3} \approx 1,047$ rad.
- a) $L_{int} = 0$ cm (cas limite du secteur de disque, la pointe est fermée). $L_{ext} = 10 \times \frac{\pi}{3} = \frac{10\pi}{3} \approx 10,47$ cm.
- b) Différence : $10,47 - 0 = 10,47$ cm (valeur exacte : $\frac{10\pi}{3}$ cm).
- c) $\sin(\beta/2) = \frac{\pi/3}{2\pi} = \frac{1}{6} \approx 0,167$. Donc $\beta/2 = \arcsin(1/6) \approx 9,59^\circ$, soit $\beta \approx 19,19^\circ$.

---

**Secteur C ($r = 6$ cm, $R = 14$ cm, $\alpha = 150^\circ$)**
- $\alpha_{rad} = 150 \times \frac{\pi}{180} = \frac{5\pi}{6} \approx 2,618$ rad.
- a) $L_{int} = 6 \times \frac{5\pi}{6} = 5\pi \approx 15,71$ cm. $L_{ext} = 14 \times \frac{5\pi}{6} = \frac{35\pi}{3} \approx 36,65$ cm.
- b) Différence : $36,65 - 15,71 = 20,94$ cm (valeur exacte : $\frac{20\pi}{3}$ cm).
- c) $\sin(\beta/2) = \frac{5\pi/6}{2\pi} = \frac{5}{12} \approx 0,417$. Donc $\beta/2 = \arcsin(5/12) \approx 24,62^\circ$, soit $\beta \approx 49,25^\circ$.

### Exercice 3 — Ligne de pli et paires de bords

**Expérience 19 (Secteur de disque, $r = 0$, $R = 11$ cm, $\alpha = 120^\circ$) :**
- **Ligne de pli :** Aucune. Le secteur de disque est une pièce plate ; la courbure naît exclusivement de l'assemblage des rayons qui transforme la surface plane en volume.
- **Paires de bords à coudre :** Les deux rayons (segments de 11 cm). Couture endroit contre endroit, en partant du centre fictif (la pointe, $r=0$) vers le bord extérieur convexe ($R=11$ cm).
- **Bords libres :** L'arc extérieur ($L_{ext} = 11 \times \frac{120\pi}{180} \approx 23,04$ cm). Il n'y a pas d'arc intérieur. L'arc extérieur deviendra la base circulaire du cône (grande ouverture) pour l'appui plan.

---

**Expérience 17 (Secteur de couronne, $r = 4$ cm, $R = 12$ cm, $\alpha = 90^\circ$) :**
- **Ligne de pli :** Aucune, pour la même raison géométrique.
- **Paires de bords à coudre :** Les deux rayons. Couture endroit contre endroit, mais cette fois en partant du rayon intérieur ($r=4$ cm) vers le rayon extérieur ($R=12$ cm).
- **Bords libres :** L'arc intérieur ($L_{int} = 4 \times \frac{90\pi}{180} \approx 6,28$ cm) qui servira de petite base ou goulot, et l'arc extérieur ($L_{ext} = 12 \times \frac{90\pi}{180} \approx 18,85$ cm) qui servira de grande base ou bord libre.

---

**Ce qui change entre les deux fiches :**
L'Expérience 19 produit un cône complet (pointe fermée, un seul bord libre). La couture part d'un point unique (le centre). L'Expérience 17 produit un cône tronqué (ouvert aux deux extrémités, deux bords libres). La couture part d'un segment (l'arc intérieur) et s'arrête à l'arc extérieur, laissant un « trou » à la pointe qui correspond au rayon intérieur $r > 0$.

### Exercice 4 — Rédiger le prompt (a) du secteur

**Exemple de réponse modèle (basé sur l'Expérience 17) :**

> **Prompt (a) — Secteur de couronne**  
> Pièce plate. Secteur de couronne.  
> Angle : 90° ($\pi/2$ rad $\approx 1,57$ rad).  
> Rayon intérieur : 4 cm.  
> Rayon extérieur : 12 cm.  
> Largeur radiale ($R - r$) : 8 cm.  
> Arc intérieur : $2\pi \approx 6,28$ cm.  
> Arc extérieur : $6\pi \approx 18,85$ cm.  
> Rayon de courbure moyen : 8 cm (convention de fiche : $r_c = \frac{r + R}{2}$, sans courbure intrinsèque à plat).  
> Bords à coudre : les deux rayons (paires : bord droit 1 $\leftrightarrow$ bord droit 2, du petit vers le grand).  
> Bords libres : arc intérieur (goulot), arc extérieur (grande base).  
> Volume attendu après assemblage : cône tronqué.  
> Angle au sommet attendu : 29,0°.  
> Marge de couture : 5 mm sur les rayons uniquement.

---

**Critères d'une bonne réponse :**
1. **Exhaustivité et exactitude mathématique :** Tous les champs du modèle sont remplis. Les conversions degrés/radians et les calculs de longueurs d'arcs ($L = r \times \alpha_{rad}$) sont corrects.
2. **Cohérence terminologique :** Utilisation stricte du vocabulaire du chapitre (secteur de couronne, cône tronqué, rayons, arcs, largeur radiale).
3. **Précision sur le rayon de courbure moyen :** L'étudiant doit explicitement mentionner qu'il s'agit d'une convention de fiche et non d'une propriété physique du tissu à plat, comme demandé dans l'énoncé.
4. **Clarté de l'assemblage :** Le sens de la couture (du petit vers le grand rayon) et le rôle futur des bords libres sont clairement identifiés pour guider le montage en atelier.

## Chapitre 14 — Expériences 21 à 24 : losange et gousset

### Exercice 1 — Tracer un gousset d'ouverture 60° et calculer les longueurs des côtés à coudre

**Question 1 — Calcul de $SP$ et $SQ$**

L'énoncé indique que la distance entre les repères d'ancrage $P'$ et $Q'$ sur le losange vaut 80 mm, appoint de couture compris. Or, le chapitre précise : « $P'$ et $Q'$, distants sur le bord du losange exactement de la longueur $PQ$ (plus un petit appoint de couture, le plus souvent 7 mm) ». On a donc :

$$P'Q' = PQ + 7 \text{ mm}$$
$$80 = PQ + 7$$
$$PQ = 73 \text{ mm}$$

La ligne d'ouverture du gousset vaut donc $PQ = 73$ mm.

Le triangle $SPQ$ est isocèle en $S$ avec un angle au sommet de 60°. La hauteur issue de $S$ coupe $PQ$ en son milieu $M$, créant deux triangles rectangles $SMP$ et $SMQ$. Dans le triangle $SMP$ :
- L'angle en $S$ vaut $60° / 2 = 30°$
- L'angle en $P$ vaut $90° - 30° = 60°$

Les trois angles du triangle $SPQ$ valent donc 60°, 60°, 60° : le triangle est **équilatéral**.

**Conclusion :** $SP = SQ = PQ = 73$ mm.

---

**Question 2 — Tracé à plat à l'échelle 1:1**

Démarche de tracé :
1. Tracer un segment horizontal $PQ$ de 73 mm.
2. Au compas, ouvrir à 73 mm. Piquer en $P$, tracer un arc au-dessus de $PQ$.
3. Piquer en $Q$, tracer un second arc. L'intersection des deux arcs donne le sommet $S$.
4. Joindre $S$ à $P$ et $S$ à $Q$. Vérifier au rapporteur que l'angle $\widehat{PSQ} = 60°$.

Vérification de la hauteur : dans un triangle équilatéral de côté $c$, la hauteur vaut $h = c \times \frac{\sqrt{3}}{2}$. Ici :
$$h = 73 \times \frac{\sqrt{3}}{2} \approx 73 \times 0{,}866 \approx 63{,}2 \text{ mm}$$

On peut mesurer la hauteur sur le tracé pour contrôler : elle doit être proche de 63 mm.

---

**Question 3 — Repères d'appoint de couture et point de pivot**

L'appoint de couture de 7 mm se reporte **uniquement sur les côtés à coudre** $SP$ et $SQ$, car ce sont eux qui seront assemblés aux bords du losange. La ligne $PQ$ est la **ligne d'ouverture** : elle n'est pas cousue, elle définit l'angle du volume. On ne lui ajoute donc pas d'appoint.

Procédure de report :
- Sur le côté $SP$, tracer une ligne parallèle à $SP$, décalée de 7 mm vers l'extérieur du triangle. Cette ligne définit le bord de coupe.
- Faire de même sur $SQ$.
- La longueur de coupe de $SP$ et $SQ$ devient donc $73 + 7 = 80$ mm, mais la **ligne de couture** (à 7 mm du bord) reste à 73 mm, conformément à la règle d'équilibrage du chapitre.
- Sur $PQ$, couper à ras (ou laisser une marge de finition minime, non comptée dans l'appoint).

**Point de pivot :** il se situe au sommet $S$ du gousset. C'est là que l'aiguille reste en place à la fin de l'étape 2, sans couper le fil, pour permettre la rotation de la pièce (étape 3 du chapitre). On marque ce point d'un petit repère au feutre effaçable.

---

**Question 4 — Somme des angles et conséquence pour la fermeture en volume**

Somme des angles du triangle tracé :
$$\widehat{S} + \widehat{P} + \widehat{Q} = 60° + 60° + 60° = 180°$$

C'est la propriété classique de tout triangle euclidien. Mais cette vérification a une conséquence directe pour la couture en volume, expliquée dans le chapitre :

Une fois le gousset cousu, le sommet $S$ devient un point de convergence où se rencontrent quatre segments (deux côtés du gousset, deux bords du losange). Dans le plan, la somme des angles autour d'un point doit être 360°. En volume, la somme est **inférieure à 360°**, et ce défaut d'angle constitue la **courbure concentrée** qui fait se relever le tissu.

Pour un gousset de 60° associé à un losange fournissant par exemple deux angles de 70° au sommet, la somme des angles convergents serait $60° + 70° + 70° = 200°$. Le défaut angulaire vaut alors $360° - 200° = 160°$, ce qui correspond à une courbure concentrée modérée — cohérente avec la plage d'ouverture 30°–60° qui, selon le chapitre, produit un **bec** (arête vive) plutôt qu'un renflement sphérique. Plus l'ouverture du gousset est faible (proche de 30°), plus le défaut angulaire est grand et plus le bec est marqué ; à 60°, on est à la limite supérieure de cette plage.

## Chapitre 15 — Expériences 25 à 28 : fuseaux (la sphère)

### Exercice 1 — Découper quatre fuseaux identiques et calculer la largeur maximale pour un rayon donné

**Données :** $R = 12\,\text{cm}$, $n = 4$, marge de couture $m = 8\,\text{mm} = 0{,}8\,\text{cm}$ de chaque côté.

---

**1. Longueur d'axe $L$**

D'après le chapitre, la longueur d'axe d'un fuseau (pôle à pôle) vaut le demi-périmètre d'un grand cercle de rayon $R$ :

$$L = \pi \cdot R = \pi \times 12 \approx 37{,}70\,\text{cm}$$

**Résultat :** $L \approx 37{,}7\,\text{cm}$.

---

**2. Largeur maximale $w$ au milieu du fuseau**

La largeur maximale au niveau de l'équateur est la corde qui sous-tend l'angle $360°/n$ sur le cercle équatorial :

$$w = 2 \cdot R \cdot \sin\!\left(\frac{180°}{n}\right) = 2 \times 12 \times \sin(45°) = 24 \times \frac{\sqrt{2}}{2} = 12\sqrt{2}$$

$$w \approx 12 \times 1{,}4142 \approx 16{,}97\,\text{cm}$$

**Résultat :** $w = 12\sqrt{2} \approx 17{,}0\,\text{cm}$.

---

**3. Cotes de coupe avec marge de couture**

La marge de couture de $8\,\text{mm}$ s'ajoute de chaque côté des **bords cousus**. Un fuseau possède :
- deux arcs latéraux (bords méridiens) : marge à gauche et à droite → $+2m$ en largeur ;
- deux pointes aux pôles : marge en haut et en bas → $+2m$ en longueur (pour pouvoir ajuster la pointe après couture).

Cotes de coupe définitives :

$$L_{\text{coupe}} = L + 2m = 37{,}70 + 2 \times 0{,}8 = 39{,}30\,\text{cm}$$

$$w_{\text{coupe}} = w + 2m = 16{,}97 + 2 \times 0{,}8 = 18{,}57\,\text{cm}$$

**Résultat :** découper quatre fuseaux dans un rectangle de patron d'environ $39{,}3\,\text{cm}$ (longueur) $\times\; 18{,}6\,\text{cm}$ (largeur maximale), en traçant les deux arcs à l'intérieur de ce rectangle, avec $0{,}8\,\text{cm}$ de marge tout autour.

---

**4. Compatibilité avec le périmètre équatorial**

Périmètre équatorial théorique de la sphère :

$$P_{\text{éq}} = 2\pi R = 2\pi \times 12 \approx 75{,}40\,\text{cm}$$

Somme des largeurs maximales des quatre fuseaux :

$$\Sigma w = 4 \times w = 4 \times 12\sqrt{2} = 48\sqrt{2} \approx 67{,}88\,\text{cm}$$

On constate que $\Sigma w < P_{\text{éq}}$ (environ $67{,}9\,\text{cm}$ contre $75{,}4\,\text{cm}$, soit un écart de $\approx 7{,}5\,\text{cm}$, soit $\approx 10\,\%$).

**Explication en une phrase :** la largeur $w$ est une *corde* du cercle équatorial, alors que le périmètre suit l'*arc* ; la corde étant toujours plus courte que l'arc qu'elle sous-tend, la somme des cordes des quatre fuseaux est nécessairement inférieure au périmètre équatorial complet — et c'est précisément cette différence qui oblige le tissu à se courber (courbure de Gauss positive) pour rejoindre les bords.

### Exercice 2 — Monter une sphère à huit fuseaux et mesurer l'écart à la sphère parfaite

**Question 1 — Réalisation du montage**

On applique les formules du chapitre :

- Longueur d'axe (pôle à pôle) : $L = \pi \cdot R = \pi \times 10 \approx 31{,}42 \text{ cm}$.
- Largeur maximale au milieu : $w = 2 \cdot R \cdot \sin(180°/n) = 2 \times 10 \times \sin(22{,}5°) \approx 20 \times 0{,}3827 \approx 7{,}65 \text{ cm}$.
- Marge de couture : $8 \text{ mm}$ de chaque côté, soit $1{,}6 \text{ cm}$ ajoutés à la largeur. Cote de coupe en largeur : $w_{\text{coupe}} = 7{,}65 + 1{,}6 \approx 9{,}25 \text{ cm}$. Cote de coupe en longueur : on ajoute la marge aux deux pôles, soit $L_{\text{coupe}} = 31{,}42 + 1{,}6 \approx 33{,}02 \text{ cm}$.

**Incohérence à signaler entre l'énoncé et le chapitre.** L'énoncé de l'exercice indique « fermeture par un pôle ouvert » pour l'expérience 26. Or le chapitre affirme explicitement que « les expériences 25 et 26 utilisent la première méthode » — c'est-à-dire *coudre à plat, presque jusqu'au bout*, puis refermer les derniers centimètres à la main — tandis que la seconde méthode (retourner par un pôle ouvert) est affectée aux expériences 27 et 28, où les fuseaux sont « plus fins et plus nombreux ». L'étudiant doit relever cette contradiction plutôt que la reprendre à son compte. En atelier, on suivra la méthode effectivement attribuée à l'expérience 26 par le chapitre : fermeture à plat presque jusqu'au bout, retournement par l'ouverture restante, derniers centimètres au point perdu.

**Séquence de couture pour $n = 8$ (couture en éventail, sens horaire vu du pôle supérieur) :**

| Étape | Couture | Description |
|---|---|---|
| 1 | BD₁ ↔ BG₂ | On assemble les fuseaux 1 et 2, endroits contre endroits, du pôle supérieur au pôle inférieur. |
| 2 | BD₂ ↔ BG₃ | On ajoute le fuseau 3 sur le bord libre du fuseau 2. |
| 3 | BD₃ ↔ BG₄ | Ajout du fuseau 4. |
| 4 | BD₄ ↔ BG₅ | Ajout du fuseau 5. |
| 5 | BD₅ ↔ BG₆ | Ajout du fuseau 6. |
| 6 | BD₆ ↔ BG₇ | Ajout du fuseau 7. |
| 7 | BD₇ ↔ BG₈ | Ajout du fuseau 8. La pièce forme un éventail presque refermé. |
| 8 | BD₈ ↔ BG₁ | **Fermeture** : le bord droit du fuseau 8 rejoint le bord gauche du fuseau 1. |

Soit **8 coutures méridiennes au total** (une de moins que le nombre de fuseaux pour l'éventail ouvert, plus une pour la fermeture).

On s'arrête à quelques millimètres des pôles (rappel du chapitre : « on s'arrête quelques millimètres avant et on fait un point de rattrapage en étoile ») pour éviter le nœud dur où convergent huit pointes.

**Rembourrage** : introduit avant la fermeture complète, par l'ouverture laissée le long de la couture BD₈ ↔ BG₁, puis les derniers centimètres sont refermés à la main.

---

**Question 2 — Mesure des diamètres (exercice pratique)**

Cet exercice étant expérimental, on ne peut pas prévoir les valeurs mesurées : elles dépendent du tissu, de la tension du fil, du rembourrage et du soin apporté au montage. On décrit ici la **démarche attendue**.

- **Diamètre polaire $D_p$** : à l'aide d'un pied à coulisse ou d'une règle rigide, mesurer la distance entre les deux pôles (points de convergence des huit coutures). Prendre la mesure sur la pièce posée à plat, sans la comprimer.
- **Diamètre équatorial $D_e$** : repérer visuellement la plus grande largeur de la pièce, perpendiculairement à l'axe des pôles (en général proche du plan médian des fuseaux). Mesurer d'un flanc à l'autre.
- Répéter chaque mesure au moins deux fois, en tournant la pièce d'un quart de tour, pour détecter une éventuelle asymétrie.

**Valeur théorique de référence** : pour une sphère parfaite de rayon $R = 10 \text{ cm}$, on attendrait $D_p = D_e = 2R = 20 \text{ cm}$. Le chapitre annonce pour l'expérience 26 un écart typique de 2 à 5 % selon la tension du fil et la nature du tissu.

**Exemple pédagogique (valeurs fictives données à titre illustratif)** : si l'on mesure par exemple $D_p = 19{,}6 \text{ cm}$ et $D_e = 20{,}3 \text{ cm}$, on obtient un ordre de grandeur cohérent avec ce que produit habituellement un montage à huit fuseaux en tissu souple.

**Erreurs fréquentes à éviter** :
- Mesurer la pièce comprimée entre les doigts (sous-estimation).
- Confondre le plan équatorial réel (qui peut être légèrement décalé si le rembourrage a migré) avec le plan médian géométrique.
- Négliger l'épaisseur des coutures dans la lecture du diamètre équatorial.

---

**Question 3 — Calcul de l'écart relatif**

Formule donnée par l'énoncé :
$$\text{Écart relatif} = \frac{D_e - D_p}{D_p} \times 100 \,\%$$

Avec l'exemple pédagogique $D_p = 19{,}6 \text{ cm}$, $D_e = 20{,}3 \text{ cm}$ :
$$\text{Écart relatif} = \frac{20{,}3 - 19{,}6}{19{,}6} \times 100 \approx \frac{0{,}7}{19{,}6} \times 100 \approx 3{,}6 \,\%$$

Cet ordre de grandeur (quelques pourcents) est cohérent avec l'annonce du chapitre pour $n = 8$. L'étudiant doit ensuite remplacer par ses propres mesures.

**Cas limites à discuter** :
- Si $D_e = D_p$, l'écart est nul : la pièce est une sphère parfaite (cas théorique, jamais atteint en tissu).
- Si $D_e > D_p$, la pièce est un sphéroïde aplati (forme de mandarine) — cas le plus fréquent avec un rembourrage qui migre vers l'équateur.
- Si $D_e < D_p$, la pièce est un sphéroïde allongé (forme de ballon de rugby) — plus rare, lié à une tension excessive le long des méridiens.

---

**Question 4 — Écarts au gabarit circulaire**

**Démarche attendue** : poser la pièce (ou la placer en coupe, suivant le gabarit disponible) contre un gabarit circulaire de rayon $R = 10 \text{ cm}$ et mesurer, en au moins trois points répartis, la distance entre la surface réelle du tissu et le cercle théorique.

Points de mesure recommandés :
1. **Au milieu d'un fuseau** (loin de toute couture) : c'est là que la surface s'écarte le plus de la sphère, car le centre d'un fuseau large reste quasi plat (rappel du chapitre : « les centres des fuseaux restent presque plats » quand $n$ est petit).
2. **À proximité immédiate d'une couture méridienne** : la couture concentre la courbure ; la surface peut être en retrait (sillon) ou en saillie selon la tension.
3. **Près d'un pôle** : zone de convergence de huit coutures, souvent marquée par un léger creux ou un bombement suivant la manière dont le point de rattrapage en étoile a été réalisé.

**Ce qu'on doit observer** : les écarts les plus grands se situent en général au milieu des fuseaux (la surface « facette »), et les écarts les plus faibles près des coutures (où la courbure est concentrée). Près des pôles, l'écart dépend surtout de la qualité du rembourrage et du traitement du nœud.

**Valeurs attendues** : pour $n = 8$ et $R = 10 \text{ cm}$, un écart maximal de l'ordre de quelques millimètres au gabarit est cohérent (correspondant aux 2 à 5 % annoncés).

**Erreurs fréquentes** :
- Poser le gabarit sur la pièce sans la maintenir : la sphère roule et la mesure est fausse.
- Mesurer l'écart depuis le bord du tissu et non depuis la surface réelle (la marge de couture fausse la lecture).

---

**Question 5 — Paragraphe de synthèse (exemple de réponse modèle)**

> « Sur ma sphère à huit fuseaux, les écarts à la sphère parfaite se concentrent principalement au milieu de chaque fuseau : la surface y reste légèrement facetée, car la courbure est concentrée le long des coutures méridiennes plutôt que répartie sur toute la pièce. Aux pôles, on observe un léger creux dû à la convergence de huit pointes et au point de rattrapage en étoile, qui absorbe une partie du volume. Le long des coutures elles-mêmes, la surface est en léger retrait, formant des sillons méridiens visibles. Pour réduire ces écarts, je tenterais deux modifications : d'une part, passer à douze fuseaux (expérience 27) pour répartir la courbure sur plus de lignes et rétrécir les zones plates ; d'autre part, ajuster le rembourrage par petites touches après fermeture (méthode de la fente) afin de soutenir uniformément les centres de fuseaux sans créer de côtes près des coutures. »

**Critères d'une bonne réponse** :
- Localiser précisément les zones d'écart (milieu des fuseaux, pôles, coutures) en s'appuyant sur l'observation réelle.
- Relier l'observation à la théorie du chapitre (courbure concentrée le long des coutures, zones plates au centre des fuseaux larges).
- Proposer au moins une modification concrète du patron (nombre de fuseaux, largeur, tracé des arcs) ou du montage (méthode de rembourrage, traitement des pôles).
- Ne pas affirmer que la pièce « est une sphère parfaite » : l'écart existe toujours, le chapitre le rappelle.

### Exercice 3 — Rédiger la liste des paires de bords dans l'ordre réel d'assemblage

**Question 1 — Liste ordonnée des coutures (méthode en éventail, $n = 6$)**

On numérote les fuseaux de 1 à 6 dans le sens horaire vu du pôle supérieur. Chaque fuseau possède un **bord droit (BD)** — celui qui pointe vers le fuseau suivant dans le sens horaire — et un **bord gauche (BG)** — celui qui pointe vers le fuseau précédent. La couture en éventail ajoute les fuseaux un par un, toujours sur le bord libre de l'ensemble déjà constitué.

| Étape | Couture | Description |
|---|---|---|
| 1 | BD₁ ↔ BG₂ | Assemblage initial des fuseaux 1 et 2, endroits contre endroits, du pôle supérieur au pôle inférieur. |
| 2 | BD₂ ↔ BG₃ | On ajoute le fuseau 3 : son bord gauche rejoint le bord droit libre du fuseau 2. |
| 3 | BD₃ ↔ BG₄ | On ajoute le fuseau 4 : son bord gauche rejoint le bord droit libre du fuseau 3. |
| 4 | BD₄ ↔ BG₅ | On ajoute le fuseau 5 : son bord gauche rejoint le bord droit libre du fuseau 4. |
| 5 | BD₅ ↔ BG₆ | On ajoute le fuseau 6 : son bord gauche rejoint le bord droit libre du fuseau 5. |
| 6 | BD₆ ↔ BG₁ | **Fermeture** : le bord droit du fuseau 6 rejoint le bord gauche libre du fuseau 1. |

**Règle générale** : pour $n$ fuseaux assemblés en éventail, on effectue $(n - 1)$ coutures d'ajout successif, puis 1 couture de fermeture, soit **$n$ coutures méridiennes au total**. Ici, $6$ coutures pour $6$ fuseaux.

À chaque étape d'ajout, le fuseau ajouté est présenté avec son **bord gauche** contre le **bord droit** libre de l'ensemble. Le bord droit du fuseau ajouté reste libre pour l'étape suivante (sauf pour le dernier fuseau, dont le bord droit sert à la fermeture).

---

**Question 2 — Moment et conditions de la fermeture**

La couture BD₆ ↔ BG₁ intervient en **dernière étape** (étape 6), une fois les cinq autres coutures réalisées et ouvertes au fer. À ce moment, la pièce forme un éventail quasi refermé : les cinq premiers fuseaux forment une nappe courbe, et il ne reste qu'un interstice entre le bord droit du fuseau 6 et le bord gauche du fuseau 1.

**Conditions de réalisation** : le chapitre distingue deux méthodes de fermeture.

- **Première méthode** (coudre à plat, presque jusqu'au bout) : on coud le dernier bord à la machine en gardant la pièce aussi ouverte que possible, puis on retourne par l'ouverture restante et on referme les derniers centimètres à la main, au point de surjet ou au point perdu.
- **Seconde méthode** (retourner par un pôle ouvert) : on laisse un pôle non cousu sur quelques centimètres, on coud tout le reste à la machine, on retourne la pièce par ce pôle, puis on referme le pôle à la main.

Le chapitre attribue la première méthode aux expériences 25 ($n = 4$) et 26 ($n = 8$), et la seconde aux expériences 27 ($n = 12$) et 28. Pour $n = 6$, le chapitre **ne formule aucune recommandation explicite**. Par la logique interne du texte — la première méthode est employée quand les fuseaux sont assez larges et peu nombreux, la seconde quand ils sont « plus fins et plus nombreux » — un montage à six fuseaux relève plutôt de la **première méthode**, analogue en cela à l'expérience 26. Le choix de la seconde méthode peut être défendu comme un **choix d'atelier** (par exemple si le tissu est raide ou si les pôles sont difficiles à aligner), mais il ne doit pas être présenté comme une recommandation du chapitre.

**Réponse recommandée** : fermeture à plat presque jusqu'au bout (première méthode), retournement par l'ouverture restante, derniers centimètres au point perdu. On s'arrête à quelques millimètres des pôles pour éviter le nœud dur où convergent six pointes (rappel du chapitre : « on s'arrête quelques millimètres avant et on fait un point de rattrapage en étoile »).

---

**Question 3 — Variante « en étoile »**

**Principe** : on forme d'abord trois paires indépendantes, puis on réunit les paires deux à deux, enfin on ferme.

| Étape | Couture | Description |
|---|---|---|
| A | BD₁ ↔ BG₂ | Paire (1+2). |
| B | BD₃ ↔ BG₄ | Paire (3+4), indépendante de A. |
| C | BD₅ ↔ BG₆ | Paire (5+6), indépendante de A et B. |
| D | BD₂ ↔ BG₃ | Jonction de la paire (1+2) avec la paire (3+4). |
| E | BD₄ ↔ BG₅ | Jonction de l'ensemble (1+2+3+4) avec la paire (5+6). |
| F | BD₆ ↔ BG₁ | **Fermeture** : le bord droit du fuseau 6 rejoint le bord gauche du fuseau 1. |

**Nombre total de coutures** : $6$, identique à la méthode en éventail — ce qui est logique, puisqu'on réalise les $n$ mêmes coutures méridiennes, seul l'ordre change.

**Comparaison des deux méthodes** :

| Critère | Éventail | Étoile |
|---|---|---|
| Nombre d'assemblages séquentiels | 6 étapes linéaires, chacune dépendant de la précédente. | 3 étapes parallèles (A, B, C) + 3 étapes séquentielles (D, E, F). |
| Manipulation sous l'aiguille | La pièce grandit d'un seul côté ; à partir de l'étape 4, on porte tout l'éventail sous le bras de la machine. | Les trois paires initiales sont petites et faciles à coudre. Les jonctions D et E impliquent des sous-ensembles déjà courbes, plus délicats à positionner. |
| Défauts aux pôles | Les pôles s'alignent progressivement, couture après couture ; on peut ajuster à chaque étape. | Les trois paires forment trois « noyaux » indépendants ; leurs pôles doivent coïncider lors des jonctions D, E et F. Le chapitre signale que cette méthode « multiplie les jonctions centrales et augmente le risque d'accumuler des défauts au niveau des pôles ». |
| Intérêt principal | Méthode sûre, régulière, adaptée aux petits et moyens nombres de fuseaux. | Permet de paralléliser (deux personnes peuvent coudre des paires simultanément) et évite de porter une masse croissante sous l'aiguille. |

**Difficulté prévisible** : pour $n = 6$ (nombre modéré), la méthode en éventail est plus simple et plus régulière — c'est celle que le chapitre décrit comme méthode principale. La méthode en étoile devient intéressante pour de très grands nombres de fuseaux ($n \geq 12$), quand la masse de tissu sous l'aiguille devient gênante et que la parallélisation compense le risque de défauts aux pôles. Pour $n = 6$, le surcoût de difficulté aux pôles (trois jonctions à aligner au lieu d'une fermeture progressive) n'est en général pas justifié.

**Critères d'une bonne réponse** :
- Lister exactement les 6 coutures dans l'ordre, sans en omettre ni en ajouter.
- Distinguer clairement les 3 paires initiales (parallélisables) des 3 jonctions (séquentielles).
- Identifier la fermeture BD₆ ↔ BG₁ comme dernière étape dans les deux méthodes.
- Citer l'avertissement du chapitre sur les défauts aux pôles dans la méthode en étoile.
- Conclure sur le compromis (parallélisation vs. régularité) sans affirmer qu'une méthode est « meilleure » dans l'absolu.

### Exercice 4 — Écrire le prompt de la forme montée en rotule et son prompt négatif

> **Nature de l'exercice :** exercice ouvert de rédaction. On donne un **exemple de réponse modèle** pour chaque partie, puis les **critiers** qu'une bonne réponse doit satisfaire.

---

### 1. Prompt positif (exemple de réponse modèle)

> *Forme à produire : une sphère de tissu rembourrée, constituée de fuseaux méridiens cousus bord à bord du pôle au pôle, dont le volume plein et souple suggère une liaison rotule — c'est-à-dire une liberté d'orientation dans toutes les directions autour de son centre. La surface porte visiblement ses coutures (méridiens en relief léger) ; les pôles, point de convergence fragile des pointes de fuseaux, doivent être laissés souples ou renforcés par un disque rapporté pour éviter la déchirure en torsion. La pièce accepte de rouler, de s'incliner, de céder sous une pression ponctuelle, mais oppose une résistance élastique à toute torsion appliquée entre les deux pôles.*

**Critères d'un bon prompt positif :**
- mention du **matériau** (tissu, rembourrage) et de la **structure** (fuseaux méridiens, pôles) ;
- mention du **volume** (plein, souple, quasi sphérique) ;
- mention du **degré de liberté suggéré** (rotule : rotations libres autour d'un point) ;
- mention du **point faible identifié** (les pôles, lieu de convergence des coutures et de la torsion) ;
- utilisable comme instruction de fabrication ou de description sans reformulation.

---

### 2. Prompt négatif (exemple de réponse modèle)

> *Cette forme n'est pas une rotule mécanique rigide : elle ne permet pas une orientation libre sans résistance ni usure. Elle n'est pas une sphère géométriquement parfaite : sa surface est facettée par les coutures, son diamètre peut différer de quelques pour cent entre l'axe polaire et l'équateur, et ses pôles sont des points singuliers, non des points lisses. Elle n'est pas un volume sans couture, ni un ballon gonflé, ni une enveloppe tendue sur armature. Il ne faut pas lui demander : une torsion prolongée ou forcée entre les deux pôles (risque de rupture du fil ou du tissu au niveau des pointes), une rotation continue sous charge, un appui prolongé sur un seul point de la surface (migration du rembourrage), ni une précision dimensionnelle de l'ordre du millimètre sur l'ensemble du volume.*

**Critères d'un bon prompt négatif :**
- au moins trois « ce que la forme n'est pas » distincts (pas une rotule mécanique, pas une sphère parfaite, pas un volume sans couture…) ;
- au moins deux « ce qu'il ne faut pas lui demander » opérationnels (torsion excessive, appui ponctuel prolongé…) ;
- chaque interdiction est **justifiée implicitement** par une propriété du montage (convergence des coutures aux pôles, nature souple du rembourrage, courbure de Gauss redistribuée par les coutures).

---

### 3. Analyse de l'apport du prompt négatif (réponse modèle)

> Le prompt négatif prévient trois malentendus principaux. D'abord, le malentendu **mécanique** : en nommant la rotule, on risque de faire croire à l'atelier ou au lecteur que la pièce fonctionne comme une articulation d'ingénierie, avec un centre de rotation fixe et une amplitude illimitée ; le prompt négatif rappelle que la « rotule » est ici un *vocabulaire de forme*, une suggestion, et non une liaison normalisée. Ensuite, le malentendu **géométrique** : parler de sphère fait imaginer une surface lisse et parfaite, alors que la sphère de fuseaux est un polyèdre arrondi dont la courbure est concentrée le long des coutures — ce que le prompt négatif explicite en évoquant le facettage et l'écart à la sphère. Enfin, le malentendu **d'usage** : sans le prompt négatif, on pourrait demander à la pièce des mouvements (torsion polaire, rotation sous charge) qui dépassent ce que la peau en torsion accepte, et provoquer la rupture au point faible identifié par le chapitre (les pôles). Dans un chapitre qui parle de *liaison*, le prompt négatif est donc indispensable : il transforme une analogie (sphère ↔ rotule) en un cahier des charges honnête, où l'intention de mouvement est encadrée par les limites réelles du montage cousu.

**Critères d'une bonne analyse :**
- identification d'au moins **deux malentendus** distincts (mécanique, géométrique, d'usage) ;
- explication du **pourquoi** chaque malentendu survient (analogie trompeuse, vocabulaire de liaison) ;
- lien explicite avec le chapitre (courbure de Gauss, rotule souple, faiblesse des pôles, peau en torsion) ;
- conclusion sur l'utilité du prompt négatif comme **cahier des charges** et non comme simple liste d'interdits.

## Chapitre 16 — Expériences 29 à 32 : bande en arc (le tore)

### Exercice 1 — Exercice 1 — Calculer les deux longueurs d'arc

### Exercice 1 — Calculer les deux longueurs d'arc

**Données et formules :**
L'angle est $\alpha = 120° = \frac{2\pi}{3}\,\text{rad}$.
Les formules à utiliser sont :
- $L_i = R_i \cdot \alpha$
- $L_e = R_e \cdot \alpha$
- $\Delta L = L_e - L_i$
- Vérification : $\Delta L = L \cdot \alpha$, avec $L = R_e - R_i$.

**Cas (a) :** $R_i = 60\,\text{mm}$, $R_e = 120\,\text{mm}$
- Largeur : $L = 120 - 60 = 60\,\text{mm}$
- $L_i = 60 \times \frac{2\pi}{3} = 40\pi \approx 125,7\,\text{mm}$
- $L_e = 120 \times \frac{2\pi}{3} = 80\pi \approx 251,3\,\text{mm}$
- $\Delta L = 80\pi - 40\pi = 40\pi \approx 125,7\,\text{mm}$
- *Vérification :* $L \cdot \alpha = 60 \times \frac{2\pi}{3} = 40\pi \approx 125,7\,\text{mm}$. C'est cohérent.
- Rapport $L/R_i = 60 / 60 = 1,0$.

**Cas (b) :** $R_i = 100\,\text{mm}$, $R_e = 160\,\text{mm}$
- Largeur : $L = 160 - 100 = 60\,\text{mm}$
- $L_i = 100 \times \frac{2\pi}{3} = \frac{200\pi}{3} \approx 209,4\,\text{mm}$
- $L_e = 160 \times \frac{2\pi}{3} = \frac{320\pi}{3} \approx 335,1\,\text{mm}$
- $\Delta L = \frac{320\pi}{3} - \frac{200\pi}{3} = \frac{120\pi}{3} = 40\pi \approx 125,7\,\text{mm}$
- *Vérification :* $L \cdot \alpha = 60 \times \frac{2\pi}{3} = 40\pi \approx 125,7\,\text{mm}$. C'est cohérent.
- Rapport $L/R_i = 60 / 100 = 0,6$.

**Cas (c) :** $R_i = 40\,\text{mm}$, $R_e = 140\,\text{mm}$
- Largeur : $L = 140 - 40 = 100\,\text{mm}$
- $L_i = 40 \times \frac{2\pi}{3} = \frac{80\pi}{3} \approx 83,8\,\text{mm}$
- $L_e = 140 \times \frac{2\pi}{3} = \frac{280\pi}{3} \approx 293,2\,\text{mm}$
- $\Delta L = \frac{280\pi}{3} - \frac{80\pi}{3} = \frac{200\pi}{3} \approx 209,4\,\text{mm}$
- *Vérification :* $L \cdot \alpha = 100 \times \frac{2\pi}{3} = \frac{200\pi}{3} \approx 209,4\,\text{mm}$. C'est cohérent.
- Rapport $L/R_i = 100 / 40 = 2,5$.

**Commentaire :**
Le cas **(c)** présente le rapport $L/R_i$ le plus élevé, avec une valeur de $2,5$. 
D'après le chapitre, le rapport $L/R_i$ est le bon indicateur du comportement du bord intérieur. Dans l'expérience 32, un rapport de $1,2$ ($60/50$) conduit à un bord intérieur acculé, où la compression se concentre et forme de vrais plis. Avec un rapport de $2,5$, le cas (c) laisse présager une compression encore bien plus forte : le bord intérieur sera extrêmement acculé, la matière n'aura pas la place de se répartir et formera des plis très marqués (festons), nécessitant des précautions particulières lors du rembourrage pour éviter un pli drastique. À l'inverse, le cas (b) avec un rapport de $0,6$ aura une compression visible mais modérée, et le cas (a) avec $1,0$ sera à la limite où la compression exige d'être gouvernée avec soin.

### Exercice 2 — Une bande dont l'intérieur est 15 mm plus court

**Données de la bande.** Largeur $L = 40\,\text{mm}$, angle $\alpha = 90° = \pi/2\,\text{rad}$. L'écart théorique entre les deux bords vaut $\Delta L = L\,\alpha = 40 \times \pi/2 = 20\pi \approx 62{,}8\,\text{mm}$. On introduit en plus un **défaut volontaire de $15\,\text{mm}$ sur la couture intérieure** : la longueur effective du bord intérieur après couture est donc $L_i^{\text{coutu}} = L_i - 15\,\text{mm}$, ce qui revient à concentrer encore davantage la compression sur ce bord.

**Réponse modèle (en dix lignes environ).**

(i) *Le pli obtenu.* Un pli net, localisé, se forme sur le bord intérieur, de préférence vers le milieu de l'arc — là où la couture intérieure a été la plus sollicitée et où la fenêtre de rembourrage se serait trouvée. Sa forme est celle d'une **cassure en V ou d'un feston unique** plutôt que d'une série de micro-plis : les $15\,\text{mm}$ manquants ne peuvent pas se répartir en ondulation douce, ils se concentrent en un nœud. Le pli est dirigé vers l'intérieur du coude, perpendiculairement à l'axe du manchon.

(ii) *Influence sur la section apparente.* La section en U ou en C du manchon se referme localement au niveau du pli : les deux lèvres du bord intérieur se touchent, voire se chevauchent, sur quelques millimètres. La section, ailleurs ouverte, présente à cet endroit une **quasi-fermeture** qui rompt la continuité du C. Le reste de la bande garde sa courbure régulière, mais le pli crée un point dur autour duquel la section pivote légèrement.

(iii) *Repassage à plat.* Si l'on tente de repasser le pli à plat, on constate qu'il **résiste** : le tissu a été forcé en compression pendant la couture, et la mémoire du pli persiste. Un repassage appuyé aplatit localement la bande mais fait apparaître, en contrepartie, une tension sur la couture extérieure et un léger bâillement aux extrémités. Le pli marqué à chaud risque de devenir définitif et de fragiliser les fibres sur l'arête. La bonne pratique est de ne pas chercher à l'effacer, mais de le **gouverner** — par exemple en le rembourrant pour l'immobiliser, ou en l'acceptant comme effet voulu.

**Critères d'une bonne réponse.** L'étudiant doit : (1) localiser le pli plutôt que le décrire de façon abstraite ; (2) relier la taille du défaut ($15\,\text{mm}$, non négligeable devant $L_i$) à la nature *localisée* du pli (et non à une ondulation répartie) ; (3) mentionner la quasi-fermeture de la section au droit du pli ; (4) expliquer pourquoi le repassage ne supprime pas le pli sans créer un autre désordre.

### Exercice 3 — Exercice 3 — Rédiger la fiche de simulation

### Exercice 3 — Rédiger la fiche de simulation

**Données de l'expérience 30 :**
- $R_i = 80\,\text{mm}$, $R_e = 140\,\text{mm}$, $L = 60\,\text{mm}$
- $\alpha = 90° = \frac{\pi}{2}\,\text{rad}$

**Calculs préalables :**
- $\Delta L = L \cdot \alpha = 60 \times \frac{\pi}{2} = 30\pi \approx 94,2\,\text{mm}$.
- Rapport $L/R_i = 60 / 80 = 0,75$.
- Rayon moyen de l'axe du manchon : $(80 + 140) / 2 = 110\,\text{mm}$.
- Longueurs d'arc : $L_i = 80 \times \frac{\pi}{2} = 40\pi \approx 125,7\,\text{mm}$ et $L_e = 140 \times \frac{\pi}{2} = 70\pi \approx 219,9\,\text{mm}$.

**Fiche de simulation (réponse modèle) :**

- **Gravité :** La pièce posée à plat sur l'établi voit son centre de masse se décaler vers l'extérieur du coude, car la matière du bord extérieur ($L_e \approx 219,9\,\text{mm}$) est bien plus abondante que celle du bord intérieur ($L_i \approx 125,7\,\text{mm}$). Du fait de l'amplitude de $90°$, la courbure est vive et le banneau a tendance à se redresser davantage sur la table, cherchant un appui stable sur ses extrémités plutôt que de s'allonger comme un croissant.
- **Liaison :** Hélicoïdale. L'axe du manchon est courbe (rayon moyen de $110\,\text{mm}$). Une tige enfilée peut tourner et coulisser, mais la courbure prononcée du quart de tore impose une contrainte de frottement et de guidage nette dans le coude. (La liaison linéaire annulaire est exclue ici, car elle nécessite une amplitude proche de $360°$ pour former un anneau fermé).
- **Position d'appui :** Le banneau de $90°$ se redresse : il prend appui sur ses deux extrémités (qui forment un angle droit) et sur la partie centrale du coude. La zone supérieure du manchon se décolle de l'établi, créant une position de repos en arc-bouté.
- **Forme au repos :** Banneau formant un quart de tore. La section apparente est en U ou C. Le rapport $L/R_i = 0,75$ indique que la compression du bord intérieur est visible mais reste modérée et répartie (contrairement à l'expérience 32 où le bord est acculé). L'écart $\Delta L \approx 94,2\,\text{mm}$ est résorbé par la courbure du manchon et de légers micro-plis sur l'arc intérieur, sans pli drastique majeur une fois la mousse en place.

**Critères d'une bonne réponse :**
1. **Cohérence géométrique :** Les valeurs de $\Delta L$ et $L/R_i$ sont correctes et explicitement liées aux observations (ex. $L/R_i = 0,75$ explique une compression modérée, $\alpha = 90°$ explique le redressement).
2. **Respect du vocabulaire du chapitre :** Utilisation des termes *banneau*, *liaison hélicoïdale*, *section apparente*, *compression du bord intérieur*.
3. **Absence de confusion sur la liaison :** Ne pas attribuer une liaison linéaire annulaire (réservée aux angles proches de $360°$) ou une liaison "presque linéaire" (qui concernerait des rayons très grands et des amplitudes fortes comme l'expérience 31, mais pas un angle de $90°$).
4. **Observation physique juste :** Comprendre que la gravité et la position d'appui changent entre une pièce de $150°$ (qui s'allonge) et une pièce de $90°$ (qui se redresse).

### Exercice 4 — Rédiger le prompt de la forme au repos (expérience 32)

**Objectif du prompt.** Obtenir d'un modèle ou d'un confrère une description structurée, vérifiable à l'œil, de la forme au repos de la pièce de l'expérience 32 ($R_i = 50\,\text{mm}$, $R_e = 110\,\text{mm}$, $L = 60\,\text{mm}$, $\alpha = 120°$), sans recourir à des qualificatifs subjectifs.

---

**Exemple de prompt modèle (une dizaine de lignes).**

> Décris la forme au repos de la pièce textile suivante, posée librement sur un établi horizontal, sans être tenue ni contrainte. La pièce est un banneau obtenu par l'assemblage de deux bandes en arc identiques cousues face à face, puis rembourré de mousse souple. Données géométriques : rayon intérieur $R_i = 50\,\text{mm}$, rayon extérieur $R_e = 110\,\text{mm}$, largeur de bande $L = 60\,\text{mm}$, angle d'ouverture $\alpha = 120°$, différence de longueur entre bords $\Delta L = L\,\alpha \approx 125{,}7\,\text{mm}$, rapport $L/R_i = 1{,}2$.
>
> Ta réponse doit comporter quatre paragraphes numérotés :
>
> 1. **Section apparente** : décris la forme de la coupe transversale visible (U, C, O presque fermé, etc.), son degré d'ouverture ou de fermeture chiffré ou comparé à une lettre, et la façon dont la largeur $L$ se courbe pour former cette section.
>
> 2. **Position des extrémités par rapport à l'appui** : indique combien de zones de la pièce touchent l'établi (une, deux ou trois), lesquelles (extrémité basse, partie centrale du coude, extrémité haute), et si l'extrémité haute est décollée — si oui, de quel ordre de grandeur.
>
> 3. **Pli(s) à l'intérieur du coude** : indique s'il y a un pli ou plusieurs, leur position le long de l'arc (plutôt au centre, plutôt vers les extrémités), leur nature (micro-plis répartis, festons, pli drastique localisé) et la raison géométrique liée au rapport $L/R_i$.
>
> 4. **Liaison** : si une tige droite était enfilée dans le manchon, quelle liaison mécanique observerait-on (type, axe courbe ou droit, degré de contrainte au passage dans le coude) ?
>
> Interdis-toi les termes « joli », « organique », « poétique », « intéressant » ou tout autre qualificatif non vérifiable. Chaque affirmation doit pouvoir être confirmée ou contredite par une observation directe de la pièce posée sur l'établi.

---

**Critères d'une bonne réponse à l'exercice.**

Le prompt rédigé par l'étudiant est jugé bon s'il remplit les conditions suivantes :

1. **Contraintes géométriques fournies.** Le prompt rappelle au destinataire au moins $R_i$, $R_e$, $L$, $\alpha$ et, idéalement, $\Delta L$ et $L/R_i$, afin que la description demandée soit ancrée dans les valeurs du chapitre.
2. **Quatre catégories explicitement exigées.** Section apparente, position des extrémités par rapport à l'appui, plis du bord intérieur, nature de la liaison — chacune nommée, chacune attendue dans un paragraphe distinct.
3. **Observations vérifiables.** Le prompt demande des formes nommées (U, C, O), des comptages (une, deux ou trois zones d'appui), des localisations (centre, extrémités) et non des impressions.
4. **Exclusion du vocabulaire vague.** Au moins une consigne explicite interdisant les termes « joli », « organique » ou équivalents.
5. **Longueur raisonnable.** Environ huit à douze lignes, suffisamment précises pour guider sans imposer la réponse.

## Chapitre 17 — Expériences 33 à 36 : excès et défaut contrôlés, bords dissociés

### Exercice 1 — Remplir le tableau de prévision

## Corrigé détaillé — Exercice 1

**Objectif pédagogique** : s'entraîner à remplir le tableau de prévision *avant* toute découpe, en appliquant systématiquement la convention de signe $\Delta L = L_A - L_B$ et en identifiant la concavité de chaque bord.

---

### (i) Deux bords droits de 180 mm et 195 mm

**Calcul** : $\Delta L = 180 - 195 = -15$ mm.

**Concavité** : bord A droit, bord B droit.

**Phrase de prédiction** : « $\Delta L = -15$ mm, deux bords droits, le bord B (195 mm) porte l'excès de 15 mm par rapport au bord A (180 mm) ; lors de l'épinglage et de la couture, c'est donc B qui devra être résorbé — on attend une ondulation, un embu ou une fronce côté B selon la répartition de l'égalage, tandis que le bord A restera tendu ; liaison souple côté B, tendue côté A. »

**Point pédagogique** : un $\Delta L$ négatif signifie que le bord désigné comme A est *plus court*. L'excès matériel se trouve donc du côté B, et c'est B qui présentera les déformations d'excès (ondulation, embu ou fronce). Inversement, A, en défaut relatif, reste lisse et tendu. Ne pas écrire « A fronce » quand $\Delta L < 0$ et que A est le bord court.

---

### (ii) Bord convexe de 200 mm contre bord concave de 170 mm, corde commune 185 mm

**Vérification de cohérence géométrique** : le bord convexe mesure 200 mm > 185 mm (corde), ce qui est cohérent — un bord convexe s'écarte de sa corde vers l'extérieur, sa longueur dépasse celle de la corde. Le bord concave mesure 170 mm < 185 mm, cohérent également — un bord concave s'enfonce vers l'intérieur, sa longueur est inférieure à celle de la corde.

**Calcul** : $\Delta L = 200 - 170 = +30$ mm.

**Concavité** : bord A convexe, bord B concave.

**Phrase de prédiction** : « $\Delta L = +30$ mm, bord A convexe contre bord B concave, donc opposition des courbures ; selon la règle du chapitre, convexe contre concave produit une **fermeture** en capsule avec retour élastique ; la liaison est une charnière de fermeture active, les deux courbures se complétant pour replier le volume sur lui-même. »

**Point pédagogique** : la fermeture dépend de l'*opposition* des courbures, non de l'identité de la pièce qui porte le convexe. C'est la leçon centrale de l'expérience 35.

---

### (iii) Deux bords concaves de 160 mm, corde commune 185 mm

**Vérification** : 160 mm < 185 mm pour les deux bords, cohérent avec la concavité.

**Calcul** : $\Delta L = 160 - 160 = 0$ mm, mais les deux bords sont en défaut absolu par rapport à la corde (chacun mesure 25 mm de moins que la corde).

**Concavité** : bord A concave, bord B concave.

**Phrase de prédiction** : « $\Delta L = 0$ mais les deux bords sont concaves et plus courts que leur corde commune ; selon l'expérience 36, on attend une **tension de couture**, un **plissement** (rides courtes perpendiculaires à la couture, apparaissant autour de la couture), et un volume qui ne se referme pas — il s'évase en entonnoir irrégulier ; la liaison est passive et sous tension, sans retour élastique utile. »

**Point pédagogique** : un $\Delta L$ nul ne signifie pas « rien ne se passe ». Il faut toujours lire le tableau en deux temps : le signe de $\Delta L$, puis la concavité effective de chaque bord par rapport à la corde. Ici, le défaut absolu des deux côtés produit des effets mécaniques importants malgré $\Delta L = 0$.

---

### (iv) Bord circulaire de périmètre 314 mm contre rectangle de 290 mm

**Calcul** : $\Delta L = 314 - 290 = +24$ mm.

**Concavité** : bord A circulaire (convexe, car un cercle s'écarte toujours de sa corde vers l'extérieur), bord B rectiligne (droit).

**Phrase de prédiction** : « $\Delta L = +24$ mm, bord circulaire convexe contre bord rectiligne droit, excès important côté A ; selon l'expérience 33, on attend une ondulation régulière si l'excès est réparti sur toute la circonférence, ou un embu et une fronce localisée si l'égalage est concentré dans un quadrant ; rotation légère possible si la répartition est inégale ; liaison souple de type bourrelet, le surplus formant un relief à la couture. »

**Point pédagogique** : cet exercice reprend directement le cas de l'expérience 33 (diamètre augmenté). L'excès de $\pi d \approx 24$ mm correspondrait à $d \approx 7,6$ mm d'augmentation de diamètre. Le comportement dépend de la répartition de l'égalage à l'épinglage, pas seulement du montant de $\Delta L$.

---

### (v) Deux bords droits de 240 mm, mais couture haute à 240 mm et couture basse à 215 mm

**Analyse** : ce cas relève de l'expérience 34 (différence de longueurs de coutures parallèles). On définit $\Delta C = C_{\text{haut}} - C_{\text{bas}} = 240 - 215 = +25$ mm.

Sur chaque pièce latérale reliant les deux coutures, le bord haut mesure 240 mm et le bord bas 215 mm, donc $\Delta L = 240 - 215 = +25$ mm côté haut.

**Concavité** : bords rectilignes droits des deux côtés, mais longueurs inégales entre couture haute et couture basse.

**Phrase de prédiction** : « $\Delta L = +25$ mm sur chaque latéral côté haut, $\Delta C = +25$ mm entre les deux coutures parallèles ; on attend une fronce le long de la couture haute, un volume tendu côté bas, une perte de planéité (la pièce ne repose plus à plat sur ses quatre angles) et une **rotation d'ensemble** du volume ; la liaison vrille, la charnière haute travaillant plus que la basse. »

**Point pédagogique** : $\Delta C$ (différence entre coutures parallèles) et $\Delta L$ (différence entre bords d'une même couture sur un latéral) sont deux descriptions du même fait géométrique. La rotation est un effet macroscopique, détectable par le test du banc (un ou plusieurs angles décollent de la table plane).

---

### (vi) Deux bords convexes de 150 mm, même corde

**Calcul** : $\Delta L = 150 - 150 = 0$ mm, mais les deux bords sont convexes et donc *plus longs* que leur corde commune (en excès absolu des deux côtés).

**Concavité** : bord A convexe, bord B convexe.

**Phrase de prédiction** : « $\Delta L = 0$ mais les deux bords sont convexes et tous deux en excès par rapport à leur corde ; par symétrie avec le cas concave-concave de l'expérience 36 (mais en excès plutôt qu'en défaut), on attend un embu ou une ondulation des deux côtés de la couture, un volume qui s'évase ou s'ouvre (les deux convexités poussent la matière vers l'extérieur, en sens opposés), et une liaison souple mais instable, sans charnière de fermeture nette. »

**Point pédagogique** : le cas convexe-convexe est l'exact symétrique du cas concave-concave. Là où deux concaves produisent tension et plissement (défêt absolu), deux convexes produisent embu ou ondulation (excès absolu) et une tendance à l'ouverture. Le chapitre ne traite pas explicitement ce cas dans le tableau, mais le raisonnement par symétrie est valide : l'opposition des courbures (convexe-concave) ferme, l'identité des courbures (convexe-convexe ou concave-concave) ouvre ou déforme.

---

### Synthèse du tableau rempli

| N° | Signe de $\Delta L$ | Concavité A / B | $\Delta L$ (mm) | Forme attendue | Liaison |
|---|---|---|---|---|---|
| (i) | $-$ | droit / droit | $-15$ | fronce ou embu côté B, tendu côté A | souple côté B |
| (ii) | $+$ | convexe / concave | $+30$ | fermeture en capsule | charnière active |
| (iii) | $0$ (défaut absolu) | concave / concave | $0$ | plissement, volume ouvert | sous tension, passive |
| (iv) | $+$ | circulaire convexe / droit | $+24$ | ondulation ou fronce côté A | bourrelet souple |
| (v) | $+$ (côté haut) | droit / droit, longueurs inégales | $+25$ par latéral | rotation, perte de planéité | vrille |
| (vi) | $0$ (excès absolu) | convexe / convexe | $0$ | embu ou ondulation, évasement | souple, instable |

**Critères d'une bonne réponse** :
- Chaque phrase de prédiction mentionne le signe *et* la valeur de $\Delta L$, la concavité de chaque bord, la forme attendue et le type de liaison.
- Les cas (iii) et (vi) distinguent bien $\Delta L = 0$ (différence nulle entre bords) du défaut ou de l'excès absolu par rapport à la corde.
- Le cas (i) attribue correctement l'excès au bord B (le plus long), et non au bord A.
- Aucune découpe n'a été effectuée avant la rédaction complète des six phrases.

### Exercice 2 — Réaliser l'expérience 35 et vérifier

## Corrigé détaillé — Exercice 2

**Objectif pédagogique** : exécuter l'expérience 35 selon le protocole normalisé, vérifier la prédiction de fermeture par opposition des courbures, et confirmer que l'inversion des rôles (quelle pièce est convexe) ne change pas la fermeture.

---

### Étape 1 — Préparation des pièces et fiche de paramètres (livrable a)

**Cotes de coupe** :
- Deux bandes rectangulaires de 40 mm de large et 200 mm de corde.
- Pièce A : arête supérieure bombée (convexe), flèche $f = 12$ mm au milieu de la corde.
- Pièce B : arête supérieure en creux (concave), flèche $f = 12$ mm au milieu de la corde.

**Calcul des longueurs de bord** (approximation parabolique) :

Pour un arc parabolique de corde $c$ et de flèche $f$, la longueur d'arc est approximée par :
$$L \approx c + \frac{8f^2}{3c}$$

Application :
- Bord convexe (A) : $L_A \approx 200 + \frac{8 \times 12^2}{3 \times 200} = 200 + \frac{8 \times 144}{600} = 200 + \frac{1152}{600} = 200 + 1{,}92 \approx 201{,}9$ mm
- Bord concave (B) : $L_B \approx 200 - \frac{8 \times 12^2}{3 \times 200} = 200 - 1{,}92 \approx 198{,}1$ mm

**Différence signée** :
$$\Delta L = L_A - L_B \approx 201{,}9 - 198{,}1 = +3{,}8 \text{ mm}$$

**Point pédagogique** : $\Delta L \approx +3{,}8$ mm est un excès modeste, réparti sur 200 mm de couture. Chaque bord s'écarte de la corde d'environ $1{,}9$ mm (la moitié de $\Delta L$). L'approximation parabolique est valable pour $f \ll c$ ; ici $f/c = 12/200 = 0{,}06$, ce qui justifie l'usage de la formule. Pour des flèches plus importantes, l'écart à la corde serait plus grand et $\Delta L$ augmenterait comme $f^2$.

**Prédiction écrite avant couture** : « $\Delta L \approx +3{,}8$ mm, bord A convexe contre bord B concave, opposition des courbures → **fermeture** en capsule avec retour élastique. Liaison : charnière de fermeture active. »

---

### Étape 2 — Exécution et observation normalisée

**Protocole d'observation en trois temps** (selon la cinquième règle du chapitre) :

1. **À plat, sur la table, sans tirer** : observer si la pièce repose à plat ou si des angles décollent. Noter la présence éventuelle de plissement, d'ondulation ou d'embu.

2. **Tenu par un seul point** (comme il sera monté) : observer le comportement en suspension, la tendance à la rotation ou à la fermeture.

3. **En rotation lente sous lumière rasante** (venant de la gauche) : faire apparaître les embus et ondulations que la lumière frontale masque.

---

### Étape 3 — Réponses aux questions

**Question 1 : Le volume se ferme-t-il ou s'ouvre-t-il ?**

**Réponse attendue** : Le volume se **ferme**. Les deux bandes ne restent pas dans le plan ; elles se relèvent et forment une section qui se referme en arc, presque circulaire. C'est la signature de l'opposition des courbures : la convexité de A pousse la matière vers l'extérieur du futur volume, la concavité de B l'attire vers l'intérieur, et les deux gestes se complètent pour replier la surface sur elle-même.

**Question 2 : Le retour élastique est-il présent ?**

**Réponse attendue** : Oui, le retour élastique est présent. Tenue à plat, la pièce refuse de s'étaler ; il faut la forcer pour l'ouvrir, et dès qu'on lâche, elle revient à sa forme fermée. Ce retour élastique est la signature d'une fermeture par excès de courbure : le $\Delta L$ positif a été converti en tension de surface, et cette tension travaille à refermer. La liaison est donc **active**.

**Question 3 : Un test du banc révèle-t-il une perte de planéité ?**

**Réponse attendue** : Oui, le test du banc (pièce posée sur une table plane, en vérifiant qu'aucun angle ne décolle) révèle une perte de planéité. La pièce ne repose pas à plat ; elle se cambre, un ou plusieurs angles décollent. Cette perte de planéité est cohérente avec la fermeture : le volume ne peut pas rester dans un plan s'il se referme sur lui-même.

---

### Étape 4 — Inversion des courbures

**Protocole** : recouper les pièces en inversant les courbures — A devient concave (flèche 12 mm en creux), B devient convexe (flèche 12 mm en bosse). Toutes les autres cotes restent identiques (40 mm de large, 200 mm de corde).

**Nouveau calcul** :
- Bord A (maintenant concave) : $L_A \approx 198{,}1$ mm
- Bord B (maintenant convexe) : $L_B \approx 201{,}9$ mm
- $\Delta L = 198{,}1 - 201{,}9 = -3{,}8$ mm

**Observation** : le volume se **ferme encore**. La rotation éventuelle change de sens, l'embu se déplace d'un bord à l'autre, mais la fermeture reste.

**Justification par la règle du chapitre** : « Un bord convexe cousu à un bord concave referme le volume. » La fermeture dépend de l'**opposition** des courbures, pas de l'identité de la pièce qui porte le convexe. Que A soit convexe et B concave, ou l'inverse, l'opposition reste, et la fermeture aussi. C'est la distinction que l'expérience 35 teste explicitement : la forme obtenue dépend du *fait* qu'une convexe rencontre une concave, pas de *quelle* pièce est convexe.

---

### Critères d'une bonne réponse

- Les calculs de $L_A$, $L_B$ et $\Delta L$ utilisent l'approximation parabolique et donnent $\Delta L \approx +3{,}8$ mm (et non une valeur inventée comme $+24$ mm, qui résulterait d'une confusion avec un autre exercice ou d'une erreur de formule).
- La prédiction est écrite **avant** la couture, sur la fiche (a).
- Les trois temps d'observation sont respectés.
- La justification de l'essai inversé invoque la règle sur l'opposition des courbures, pas une impression subjective.
- Aucune mesure n'est inventée : on décrit ce qu'on *doit* observer et pourquoi, sans prétendre avoir mesuré des valeurs qu'on n'a pas réellement obtenues.

---

### Erreurs fréquentes à éviter

- **Confusion numérique** : annoncer $\Delta L \approx +24$ mm au lieu de $+3{,}8$ mm. Cette erreur vient souvent d'une confusion avec l'exercice 1 (cas iv) ou d'une application incorrecte de la formule (oubli du facteur $1/3$ dans $8f^2/(3c)$).
- **Attribuer la fronce au mauvais bord** : quand $\Delta L < 0$ (essai inversé), c'est B (le convexe, maintenant plus long) qui porte l'excès et qui fronce, pas A.
- **Confondre embu et fronce** : l'embu est un excès non converti en plis (il gonfle en surface) ; la fronce est un excès converti en plis orientés. Les deux signalent $\Delta L > 0$, mais l'embu signale un défaut d'égalage, la fronce un égalage réussi.

### Exercice 4 — Un prompt d'étape où la concavité est explicite

## Corrigé détaillé — Exercice 4

**Objectif pédagogique** : rédiger une consigne (prompt d'étape) assez précise pour qu'un exécutant sans patron puisse couper et assembler les deux pièces, en nommant sans ambiguïté la concavité de chaque bord et le sens de cette concavité par rapport au volume futur.

---

### Exemple de prompt d'étape (réponse modèle)

**Assemblage de deux bandes courbes — fermeture par opposition de courbures**

**Pièces** :
- **Pièce A** : bande rectangulaire de 50 mm de large et 250 mm de corde. Le bord supérieur (bord de couture) est **convexe** : il bombe vers l'extérieur du patron, avec une flèche de $f_A = 15$ mm au milieu de la corde. Sa longueur est $L_A \approx 252{,}4$ mm (calculée par l'approximation parabolique $L \approx c + 8f^2/(3c)$, soit $250 + 8 \times 15^2 / (3 \times 250) = 250 + 1800 / 750 = 250 + 2{,}4 = 252{,}4$ mm).
- **Pièce B** : bande rectangulaire de 50 mm de large et 250 mm de corde. Le bord supérieur (bord de couture) est **concave** : il s'enfonce vers l'intérieur du patron, avec une flèche de $f_B = 15$ mm au milieu de la corde. Sa longueur est $L_B \approx 247{,}6$ mm (calculée par $L \approx c - 8f^2/(3c) = 250 - 2{,}4 = 247{,}6$ mm).

**Sens de la concavité par rapport au volume futur** :
- Le bord convexe de A bombe vers l'**extérieur** du futur volume : la bosse fait face à l'extérieur, le creux (si on prolongeait la courbe) ferait face à l'intérieur.
- Le bord concave de B s'enfonce vers l'**intérieur** du futur volume : le creux fait face à l'intérieur, la bosse (si on prolongeait la courbe) ferait face à l'extérieur.
- Les deux courbures sont donc opposées : l'une pousse vers l'extérieur, l'autre tire vers l'intérieur.

**Différence signée** :
- $\Delta L = L_A - L_B = 252{,}4 - 247{,}6 = +4{,}8$ mm (arrondi à $+5$ mm pour la répartition de l'égalage).
- $\Delta L > 0$ : le bord A est excédentaire de 5 mm par rapport au bord B.

**Forme attendue** :
- **Fermeture** en capsule, avec retour élastique. Les deux courbures opposées se complètent pour replier le volume sur lui-même.
- Répartition de l'égalage : 5 mm d'excès côté A, à répartir en quatre zones de $1{,}25$ mm chacune (ou en épinglant tous les 60 mm environ).
- Déformation attendue : légère fronce côté A si l'égalage est bien réparti, ou léger embu si l'égalage est insuffisant. Côté B, tendu et lisse.

**Consigne de coupe** :
- Couper la pièce A avec le bord supérieur bombé de 15 mm vers l'extérieur du patron.
- Couper la pièce B avec le bord supérieur en creux de 15 mm vers l'intérieur du patron.
- Vérifier les longueurs de bord au ruban souple avant assemblage : $L_A \approx 252{,}4$ mm, $L_B \approx 247{,}6$ mm.

**Consigne d'assemblage** :
- Épingler les extrémités et le milieu, puis répartir l'excès de 5 mm côté A en quatre zones égales.
- Coudre lentement, en vérifiant que le bord B reste tendu et que le bord A se résorbe sans former d'embu localisé.
- Observer selon les trois temps normalisés : à plat, tenu, lumière rasante.

---

### Grille d'auto-évaluation du prompt

Relire le prompt et vérifier que chaque case est cochée :

- [ ] La pièce A est nommée et ses dimensions sont données (largeur, corde, longueur de bord).
- [ ] La pièce B est nommée et ses dimensions sont données.
- [ ] Pour chaque pièce, le bord de couture est qualifié : **convexe**, **concave** ou **droit**.
- [ ] La profondeur de courbure (flèche) est donnée en millimètres pour chaque bord courbe.
- [ ] Le signe et la valeur de $\Delta L$ sont explicités : $\Delta L = L_A - L_B = +4{,}8$ mm.
- [ ] La forme attendue est annoncée : fermeture, ouverture, fronce, rotation, etc.
- [ ] Le sens de la concavité par rapport au volume futur est précisé : « le creux fait face à l'intérieur du volume » plutôt que « le creux est en bas ».
- [ ] La répartition de l'égalage est indiquée en millimètres par zone.
- [ ] Les consignes de coupe et d'assemblage sont assez précises pour qu'on puisse, sans autre information, couper les deux pièces au bon endroit.

**Test de complétude** : si la phrase « le bord A est concave » apparaît sans préciser *dans quel sens* il est concave (vers l'intérieur ou l'extérieur du volume futur), la consigne est incomplète et doit être réécrite. La concavité n'est pas une propriété absolue du bord ; elle dépend de l'orientation du patron et du volume qu'on construit.

---

### Critères d'une bonne réponse

- Le prompt nomme explicitement les deux pièces et qualifie chaque bord (convexe, concave, droit).
- Le sens de la concavité est donné par rapport au volume futur, pas par rapport au patron ou à la table de coupe.
- Les calculs de $L_A$ et $L_B$ utilisent l'approximation parabolique $L \approx c \pm 8f^2/(3c)$ et donnent des valeurs cohérentes (ici, $L_A \approx 252{,}4$ mm et $L_B \approx 247{,}6$ mm pour $f = 15$ mm et $c = 250$ mm, donc $\Delta L \approx +4{,}8$ mm).
- La forme attendue (fermeture) est justifiée par l'opposition des courbures, pas seulement par le signe de $\Delta L$.
- La grille d'auto-évaluation est fournie et utilisée pour vérifier la complétude du prompt.

---

### Erreurs fréquentes à éviter

- **Erreur de calcul** : utiliser la formule $L \approx c \pm 8f^2/c$ (sans le facteur $1/3$) donne $L_A \approx 250 + 8 \times 225 / 250 = 250 + 7{,}2 = 257{,}2$ mm, ce qui est faux. La formule correcte est $L \approx c \pm 8f^2/(3c)$, qui donne $252{,}4$ mm.
- **Omettre le sens de la concavité** : dire « le bord A est concave » sans préciser « le creux fait face à l'intérieur du volume » laisse l'exécutant dans le doute : faut-il couper le creux vers le haut ou vers le bas du patron ?
- **Confondre flèche et longueur de bord** : la flèche $f$ est la distance entre le milieu de la corde et le milieu de l'arc, pas la longueur de l'arc. La longueur de l'arc se calcule par la formule parabolique.
- **Annoncer une répartition d'égalage incohérente avec $\Delta L$** : si $\Delta L \approx +4{,}8$ mm, répartir en quatre zones de $1{,}5$ mm donne $6$ mm, ce qui dépasse l'excès réel. Il faut répartir $4{,}8 / 4 = 1{,}2$ mm par zone (ou arrondir à $1{,}25$ mm pour faciliter le geste).

## Chapitre 18 — Expériences 37 à 40 : pinces, découpes, plis, empiècements et soufflets

### Exercice 1 — Dessiner une pince de 60 mm et calculer la réduction effective du contour

## Corrigé détaillé — Exercice 1

### 1. Tracé du patron (échelle 1:1)

Sur une feuille, tracer un rectangle de $300\,\text{mm} \times 180\,\text{mm}$. Le grand côté inférieur (300 mm) est horizontal. Repérer son milieu à $150\,\text{mm}$ de chaque extrémité : c'est l'**axe central** de la pince.

- Marquer, sur le bord inférieur, deux points à $30\,\text{mm}$ de part et d'autre de l'axe (donc à $120\,\text{mm}$ et $180\,\text{mm}$ du coin gauche). Ces deux points sont les **pieds des branches**.
- Tracer, perpendiculairement au bord inférieur et passant par l'axe, une ligne de $90\,\text{mm}$ vers le haut. Son extrémité haute est la **pointe** de la pince.
- Troncature de la pointe : remplacer le sommet géométrique par un arrondi de $4\,\text{mm}$ (petit segment horizontal ou petit arc de rayon $2\,\text{mm}$) pour obtenir une pointe *moue* (conforme au chapitre).
- Relier chaque pied de branche à l'extrémité de l'arrondi : on obtient un **V renversé** symétrique.

#### (a) Branches et sens de pliage
- **Branche gauche** : segment joignant le point à $120\,\text{mm}$ du coin gauche à la pointe.
- **Branche droite** : segment joignant le point à $180\,\text{mm}$ du coin gauche à la pointe.
- **Sens de pliage** : rabattre les deux branches l'une sur l'autre, faces tissu contre faces tissu. L'axe central devient la ligne de pli ; la matière comprise dans le V (triangle de $60\,\text{mm}$ de base et $90\,\text{mm}$ de hauteur) bascule à l'intérieur de la pièce.

#### (b) Nouveau contour du grand côté inférieur
Les deux pieds de branche, distants de $60\,\text{mm}$, sont ramenés au contact l'un de l'autre après couture. Le contour utile du grand côté inférieur devient :
$$L_{\text{après}} = 300\,\text{mm} - 60\,\text{mm} = 240\,\text{mm}.$$

#### (c) Longueur de couture du V
Chaque branche mesure, par Pythagore (base $30\,\text{mm}$, hauteur $90\,\text{mm}$) :
$$\ell_{\text{branche}} = \sqrt{30^2 + 90^2} = \sqrt{900 + 8100} = \sqrt{9000} \approx 94{,}87\,\text{mm}.$$
Le chapitre simplifie en prenant $90\,\text{mm}$ par branche (branches quasi verticales, faible ouverture relative). En comptant l'écrêtage de la pointe ($\approx 4\,\text{mm}$ non cousus), on obtient :
$$L_{\text{couture}} \approx 90 + 90 - 4 \approx 176\,\text{mm},$$
valeur arrondie à $180\,\text{mm}$ dans la fiche de simulation du chapitre.

---

### 2. Réduction effective et rapport coût/bénéfice (pince 60 × 90)

- **Réduction effective du contour** : $\Delta C = 60\,\text{mm}$ (égale à l'ouverture au bord, *indépendante* de la longueur du V — propriété énoncée au chapitre).
- **Longueur de couture consommée** : $L_{\text{couture}} \approx 180\,\text{mm}$.
- **Rapport coût/bénéfice** :
$$R = \frac{L_{\text{couture}}}{\Delta C} = \frac{180}{60} = 3{,}0.$$
On dépense donc $3\,\text{mm}$ de couture pour retirer $1\,\text{mm}$ de contour — rapport **3:1**, qualifié de *coût élevé* dans le chapitre.

---

### 3. Analyse d'une pince de 120 mm d'ouverture et 60 mm de longueur

Nouvelle configuration : ouverture au bord $120\,\text{mm}$ (soit $60\,\text{mm}$ de chaque côté de l'axe), longueur $60\,\text{mm}$.

- **Réduction effective** : $\Delta C' = 120\,\text{mm}$.
- **Longueur d'une branche** (Pythagore, base $60\,\text{mm}$, hauteur $60\,\text{mm}$) :
$$\ell'_{\text{branche}} = \sqrt{60^2 + 60^2} = 60\sqrt{2} \approx 84{,}85\,\text{mm}.$$
- **Longueur de couture** (deux branches, en négligeant l'écrêtage) :
$$L'_{\text{couture}} \approx 2 \times 84{,}85 \approx 169{,}7\,\text{mm}.$$
- **Nouveau rapport** :
$$R' = \frac{L'_{\text{couture}}}{\Delta C'} = \frac{169{,}7}{120} \approx 1{,}41.$$

**Le rapport s'améliore très nettement** : on passe de $3{,}0$ à $\approx 1{,}41$. Une pince *courte et large* consomme proportionnellement beaucoup moins de couture pour une réduction de contour donnée.

---

### 4. Conclusion — efficacité relative

- **Géométriquement**, les pinces courtes et larges sont plus économiques en fil et en temps : le rapport $L_{\text{couture}}/\Delta C$ se rapproche de $\sqrt{2} \approx 1{,}41$ (cas limite d'un V à $45°$), alors qu'il tend vers des valeurs bien supérieures pour des pinces longues et étroites.
- **Mais** le chapitre rappelle un critère décisif : *ce que le tissu et la mousse acceptent*. Une pince large et courte concentre une forte courbure à la pointe et comprime la mousse sur deux rainures rapprochées. Si l'angle au sommet devient trop ouvert, le V forme un bourrelet dur. Inversement, une pince longue et fine (rapport coût/bénéfice élevé) crée une pointe aiguë qui *perce* la peau rembourrée (risque de « bouchon »).
- **Règle d'atelier** : on préfère les pinces courtes et larges *tant que la pointe reste moue* (arrondi de $3$ à $5\,\text{mm}$). Au-delà d'une certaine largeur ($> 80\,\text{mm}$), on privilégie une **découpe symétrique** (Exp. 38) qui, elle, a un rapport coût/bénéfice quasi nul (pas de réduction de contour) et préserve la surface développable.

### Exercice 2 — Monter trois types de plis sur le même volume et comparer les formes au repos

## Corrigé détaillé — Exercice 2 (exercice pratique)

> ⚠️ Il s'agit d'un exercice de réalisation et de mesure. Le corrigé ne fournit **aucune mesure inventée** : il décrit la démarche attendue, les valeurs théoriques prévisibles d'après le chapitre, les observations à consigner et les erreurs fréquentes.

### 1. Démarche de fabrication

1. **Patron commun** : couper trois rectangles identiques de $400 \times 200\,\text{mm}$.
2. **Volume de base** : pour chaque rectangle, coudre un fond de $50\,\text{mm}$ sur le grand côté inférieur, refermer les côtés, retourner. Dimensions finales attendues du coussin : environ $200 \times 150\,\text{mm}$.
3. **Rembourrage** : utiliser la **même mousse**, la **même masse** (pesée) et la **même méthode de remplissage** pour les trois coussins, afin que la comparaison soit loyale.
4. **Zone de plis** : appliquer sur la face supérieure de chaque coussin, au centre, une bande de $100\,\text{mm}$ de large traitée selon les trois variantes A (plat), B (creux), C (soufflet) du prompt de l'Expérience 39.

### 2. Protocole de mesure et de prise de vue

- Poser les trois coussins **côte à côte** sur une table plane, face supérieure vers le haut, sur la même ligne de mire.
- Placer une règle graduée verticale en arrière-plan (référence $0\,\text{mm}$ au niveau de la table ou du plan de la face supérieure hors zone de plis).
- Photographier **de profil**, objectif à hauteur de la face supérieure, focale fixe, même éclairage pour les trois.
- Pour chaque coussin, mesurer au pied à coulisse ou à la règle :
  - $H_{\text{tot}}$ : hauteur totale du coussin (table → point le plus haut) ;
  - $h_{\text{pli}}$ : hauteur de la zone de plis **par rapport au plan moyen** de la face supérieure (positive si saillie, négative si enfoncement) ;
  - $e_{\text{pli}}$ : épaisseur locale de la zone de plis (tissu + mousse comprise dans le pli).

### 3. Valeurs théoriques attendues (d'après le chapitre)

| Coussin | $h_{\text{pli}}$ attendue | $e_{\text{pli}}$ | État de la mousse |
|---|---|---|---|
| A — pli plat | $0\,\text{mm}$ (pas de saillie) | $\times 3$ l'épaisseur du tissu | Comprimée en 3 strates |
| B — pli creux | $-15$ à $-20\,\text{mm}$ (rigole) | Fine au fond du creux | Tirée vers le bas |
| C — soufflet | $+20$ à $+25\,\text{mm}$ (ailette) | Épaisse, déployée | Libre, en extension |

Ces valeurs doivent être **vérifiées à la règle** et reportées dans un tableau personnel. Trois profils nettement distincts sont attendus : plat (silhouette régulière), creux (ombre centrale), soufflet (ailette saillante).

### 4. Exemple de paragraphe de synthèse (réponse modèle)

> « Sur les trois coussins, c'est le **soufflet (C)** qui offre le plus grand changement de forme entre l'état rembourré à plat et l'état comprimé à la main. Au repos, l'ailette du soufflet dépasse de $20$ à $25\,\text{mm}$ au-dessus du plan de la face supérieure, et la mousse y est libre, en extension. Lorsqu'on comprime le coussin à la main, les deux ailes du soufflet (bords latéraux non cousus) peuvent se replier l'une vers l'autre : la saillie positive disparaît, la mousse circule du volume secondaire vers le volume principal, et le profil passe d'une silhouette à ailette à une silhouette quasi plane. Le pli plat (A), déjà figé en trois couches cousues latéralement, ne change presque pas de profil sous compression — c'est un bloc. Le pli creux (B) peut s'aplatir légèrement, mais la rigole est limitée en débattement par la profondeur du creux ($15$–$20\,\text{mm}$) et par la tension du tissu au fond. Le soufflet reste donc l'organe dont la *plage de formes* est la plus large. »

### 5. Critères d'une bonne réponse

- Citer **explicitement** les trois valeurs de saillie/enfoncement mesurées (ou les valeurs théoriques du chapitre si la mesure n'a pas pu être faite).
- Justifier le choix du soufflet par **deux arguments** : la liberté des bords latéraux (déploiement/repli) et la circulation de la mousse entre volumes.
- Mentionner au moins un **contre-exemple** (pourquoi le pli plat ne change pas de forme).

### 6. Erreurs fréquentes à éviter

- Utiliser des densités de mousse différentes d'un coussin à l'autre → fausse la comparaison.
- Coudre par erreur les bords latéraux du soufflet : on obtiendrait alors une butée (cas 40c) et non une réserve, et le coussin C ne s'aplatirait plus sous la main.
- Mesurer la saillie par rapport à la table au lieu du plan de la face supérieure : cela mélange hauteur du coussin et hauteur du pli.
- Confondre *épaisseur de la zone de plis* (tissu) et *hauteur de saillie* (volume).

### Exercice 3 — Rédiger la fiche de simulation d'un soufflet fermé puis ouvert

## Corrigé détaillé — Exercice 3 (rédaction de fiches)

> Exercice ouvert. On donne ci-dessous un **exemple de réponse modèle** conforme au format des fiches de simulation du chapitre (Exp. 37–40), puis les critères d'évaluation.

### Fiche de simulation — 40c : soufflet fermé (butée active)

- **Dimensions du soufflet** : bande centrale de $100\,\text{mm}$ de large sur la hauteur du coussin ($200\,\text{mm}$).
- **Lignes de pli** : 2 lignes parallèles, écartement $40\,\text{mm}$.
- **Sens des replis** : accordéon — 1ʳᵉ ligne pliée *vers le haut*, 2ᵉ ligne pliée *vers le bas*. Les deux lèvres se rejoignent sur un fond commun.
- **Couture de base** : ligne médiane cousue pour fixer le fond du soufflet.
- **Coutures latérales** : **présentes** — les deux bords latéraux du soufflet sont cousus.
- **Taux de remplissage** : $100\,\%$ (remplissage serré, mousse dense).
- **Hauteur de saillie obtenue** : $+20$ à $+25\,\text{mm}$, maintenue en permanence.
- **Zone de mousse comprimée** : totalité du volume intérieur du soufflet, en compression permanente ; la mousse pousse sur les deux lèvres et les maintient ouvertes.
- **Zone de mousse libre** : le reste du volume principal, hors zone du soufflet.
- **Liberté laissée à une liaison placée sur l'aile** : **nulle** — l'aile est figée par les coutures latérales et la compression interne. La liaison hérite d'une butée, pas d'un débattement.
- **Fonction** : butée active, alimentée par sa propre mousse.

### Fiche de simulation — 40d : soufflet ouvert (réserve souple)

- **Dimensions du soufflet** : bande centrale de $100\,\text{mm}$ de large sur la hauteur du coussin ($200\,\text{mm}$).
- **Lignes de pli** : 2 lignes parallèles, écartement $40\,\text{mm}$.
- **Sens des replis** : accordéon — 1ʳᵉ ligne *vers le haut*, 2ᵉ ligne *vers le bas*.
- **Couture de base** : ligne médiane cousue.
- **Coutures latérales** : **absentes** — les deux bords latéraux du soufflet restent libres, formant une poche ouverte sur les côtés.
- **Taux de remplissage** : $0\,\%$ à $50\,\%$ (remplissage moyen ou nul).
- **Hauteur de saillie obtenue** : variable, $0$ à $+25\,\text{mm}$ selon la pression extérieure.
- **Zone de mousse comprimée** : aucune en permanence ; compression uniquement lorsque la pièce principale est tendue.
- **Zone de mousse libre** : mousse du volume principal et mousse du soufflet **communiquent** par les bords latéraux ouverts.
- **Liberté laissée à une liaison placée sur l'aile** : **maximale** — l'aile peut se déployer, se replier, s'ouvrir largement.
- **Fonction** : réserve de matière ouverte, prête à donner du tissu au volume qui en a besoin.

### Fiche de simulation — état intermédiaire : bords cousus, remplissage à 50 %

- **Dimensions / lignes / sens des replis / couture de base / coutures latérales** : identiques au cas 40c (bords latéraux cousus).
- **Taux de remplissage** : $50\,\%$ (mousse moyennement dense, non comprimée au repos).
- **Hauteur de saillie au repos** : $+10$ à $+15\,\text{mm}$ (les lèvres sont entrouvertes mais non tendues).
- **Comportement à l'appui manuel** :
  - Sous pression modérée : le soufflet **cède**, les lèvres se referment partiellement, la saillie diminue jusqu'à $\approx +5\,\text{mm}$. La mousse interne se comprime sans atteindre sa limite.
  - Sous pression forte : la mousse arrive en butée contre elle-même et contre les coutures latérales ; le soufflet **résiste** et ne s'aplatit pas complètement.
  - Au relâchement : le soufflet **revient** à sa forme de repos ($+10$ à $+15\,\text{mm}$) par détente de la mousse.
- **Zone de mousse comprimée** : variable, proportionnelle à la pression appliquée.
- **Zone de mousse libre** : le reste du volume principal.
- **Liberté laissée à une liaison sur l'aile** : **encadrée** — débattement possible sur une course de $\approx 10\,\text{mm}$, au-delà de laquelle la butée mousse+coutures latérales bloque le mouvement.
- **Fonction** : butée **semi-active** à seuil — réserve sous faible charge, butée au-delà d'un seuil de pression.

### Critères d'une bonne réponse

1. **Structure respectée** : chaque fiche reprend les mêmes rubriques que celles du chapitre (dimensions, lignes, sens, coutures latérales, remplissage, saillie, mousse comprimée, mousse libre, liberté liaison).
2. **Cohérence des valeurs numériques** avec celles du chapitre (saillie $+20$ à $+25\,\text{mm}$, écartement $40\,\text{mm}$, etc.).
3. **État intermédiaire décrit dynamiquement** : le comportement attendu sous pression manuelle doit mentionner les trois phases (cède / résiste / revient) et la notion de *seuil*.
4. **Dualité réserve/butée** clairement identifiée : 40c = butée active, 40d = réserve, intermédiaire = butée à seuil.

### Erreurs fréquentes

- Oublier de préciser le **sens des replis** (accordéon : haut/bas), ce qui rend la fiche inexploitable en atelier.
- Confondre « bords latéraux cousus » et « couture de base sur la ligne médiane » : ce sont deux coutures distinctes.
- Décrire l'état intermédiaire comme un simple « mixte » sans expliquer la notion de seuil de compression.

### Exercice 4 — Rédiger le prompt de l'expérience 39 en indiquant le sens de repli de chaque pli

## Corrigé détaillé — Exercice 4 (rédaction d'un prompt d'atelier)

> Exercice ouvert de rédaction. On propose ci-dessous un **prompt complet, autonome et exécutable**, conforme au format des prompts du chapitre, puis les critères d'évaluation.

---

### PROMPT — Expérience 39 (trois plis sur volume identique)

**Objectif.** Monter trois coussins strictement identiques en volume de base, différant uniquement par l'organe de plis appliqué sur leur face supérieure. À la fin du montage, les trois coussins doivent être identifiables au seul vu de leur profil.

**Patron commun aux trois coussins.**
- Couper trois rectangles de tissu de $400 \times 200\,\text{mm}$.
- Pour chaque rectangle : coudre un fond de $50\,\text{mm}$ sur le grand côté inférieur, refermer les deux petits côtés, retourner.
- Dimensions finales du coussin : environ $200 \times 150\,\text{mm}$.
- Rembourrer les trois coussins avec la **même mousse, à la même masse**.
- Sur la face supérieure de chaque coussin, réserver au centre une **bande de plis de $100\,\text{mm}$ de large**, sur toute la hauteur de la face supérieure.

---

#### Coussin A — Pli plat (renfort, sans saillie)

- **Nombre de lignes de pli** : 3 lignes parallèles, tracées dans la bande de $100\,\text{mm}$.
- **Intervalle** : $20\,\text{mm}$ entre chaque ligne.
- **Sens de chaque repli** : **alterné**.
  - 1ʳᵉ ligne : pli *vers le haut* ;
  - 2ᵉ ligne : pli *vers le bas* ;
  - 3ᵉ ligne : pli *vers le haut*.
  - Le tissu forme un **zigzag face contre face**, en trois couches empilées.
- **Couture qui fige le pli** : piquer les **bords latéraux** de la bande de $100\,\text{mm}$, perpendiculairement aux lignes de pli, pour maintenir les trois couches solidaires.
- **Saillie / enfoncement attendu** : $0\,\text{mm}$. Aucune saillie visible, la face supérieure reste plane.
- **Signature au toucher** : zone centrale nettement plus épaisse ($\times 3$) et plus rigide que le reste du coussin.

---

#### Coussin B — Pli creux (rigole, relief négatif)

- **Nombre de lignes de pli** : 2 lignes parallèles.
- **Intervalle** : $30\,\text{mm}$ entre les deux lignes.
- **Sens de chaque repli** : les deux lèvres sont pliées **vers le haut**, puis le milieu de la bande est **enfoncé vers le bas** pour former la rigole.
  - Repli gauche : *vers le haut* ;
  - Repli droit : *vers le haut* ;
  - Fond du creux : poussé *vers le bas*.
- **Couture qui fige le pli** : piquer **la ligne médiane** (fond du creux) à plat sur la face supérieure du coussin, en laissant les deux lèvres libres au-dessus.
- **Saillie / enfoncement attendu** : enfoncement de $-15$ à $-20\,\text{mm}$ par rapport au plan de la face supérieure.
- **Signature visuelle** : ligne d'ombre centrale, profil en V ou en U selon la compression de la mousse.

---

#### Coussin C — Soufflet (ailette, relief positif)

- **Nombre de lignes de pli** : 2 lignes parallèles.
- **Intervalle** : $40\,\text{mm}$ entre les deux lignes.
- **Sens de chaque repli** : **accordéon**.
  - 1ʳᵉ ligne : pli *vers le haut* ;
  - 2ᵉ ligne : pli *vers le bas* ;
  - Les deux plis se rejoignent en un **fond commun**.
- **Couture qui fige le pli** : piquer la **ligne médiane** (fond de l'accordéon) sur la face supérieure du coussin.
- **Bords latéraux** : **laissés libres** (non cousus). Les deux ailes du soufflet forment une poche ouverte sur les côtés.
- **Saillie / enfoncement attendu** : saillie de $+20$ à $+25\,\text{mm}$ au-dessus du plan de la face supérieure.
- **Signature visuelle** : ailette dressée qui accroche la lumière ; profil en toit ou en double pente.

---

**Contrôle final — identification après montage.**
- **Coussin A** : face supérieure plane, zone centrale épaisse et rigide au toucher → *pli plat*.
- **Coussin B** : rigole sombre au centre, creux de $15$–$20\,\text{mm}$ → *pli creux*.
- **Coussin C** : ailette saillante de $20$–$25\,\text{mm}$, ailes libres sur les côtés → *soufflet*.

---

### Critères d'une bonne réponse

1. **Autonomie du prompt** : une tierce personne n'ayant pas lu le chapitre peut exécuter la consigne de bout en bout.
2. **Sens de repli précisé pour chaque ligne** (et non un seul sens global) — point explicitement demandé par l'énoncé.
3. **Point de couture identifié** : bords latéraux (A) ou ligne médiane (B, C).
4. **Valeurs numériques cohérentes** avec le chapitre : intervalles $20/30/40\,\text{mm}$, saillies $0\,\text{mm}$, $-15$ à $-20\,\text{mm}$, $+20$ à $+25\,\text{mm}$.
5. **État des bords latéraux du soufflet** clairement mentionné (libres ici — cas 39C / 40d — et non cousus comme en 40c).
6. **Clé d'identification finale** : chaque coussin possède une signature (visuelle ou tactile) permettant de le reconnaître après montage.

### Erreurs fréquentes

- Donner un sens de repli global (« vers le haut ») sans détailler ligne par ligne : l'exécutant ne sait alors pas comment former le zigzag ou l'accordéon.
- Oublier de préciser que les bords latéraux du soufflet restent **libres** (sinon on obtient par défaut un soufflet fermé type 40c, ce qui change radicalement le résultat).
- Confondre la couture de **base** (ligne médiane) et la couture **latérale** (bords de la bande).
- Inverser les valeurs d'intervalle (ex. $40\,\text{mm}$ pour le pli plat) : les trois largeurs $20/30/40\,\text{mm}$ sont spécifiques à chaque type de pli et ne sont pas interchangeables.

## Chapitre 20 — Le grand tableau et la méthode pour inventer une nouvelle forme

### Exercice 1 — Exercice 1 — Compléter le grand tableau

## Corrigé détaillé

### Étape 1 — Relever, pour chaque forme, la liaison associée et le risque dominant

On lit le **tableau principal** ligne par ligne, en extrayant les colonnes 2 (liaison) et 4 (risque dominant). On reporte les dix formes dans l'ordre donné par l'énoncé.

| Forme cousue | Liaison associée | Risque dominant |
|---|---|---|
| Deux rectangles superposés, couture droite | Charnière linéaire | Concentration de tension au bout de la couture ; éclatement des points d'arrêt |
| Rectangle + triangle assemblés | Charnière à axe dévié | Basculement brutal au niveau de l'arête du triangle ; perte de maîtrise de l'axe |
| Deux demi-cercles, arc contre arc | Charnière circulaire | Surépaisseur au centre de l'arc ; plis parasites qui bloquent la fermeture |
| Cercle + rectangle (fond de cylindre) | Liaison tournante complète | Coincement en fin de course ; défaut de rondeur qui fait « sauter » la rotation |
| Secteur de couronne (le cône) | Liaison conique | Écart de longueur entre grand arc et petit arc ; le cône « part de travers » |
| Losange cousu | Charnière à double axe | Flambage latéral quand les deux axes sont sollicités ensemble |
| Gousset | Charnière à angle variable | Fermeture du gousset sur lui-même ; il disparaît et la liaison devient rigide |
| Fuseaux (la sphère) | Liaison sphérique | Rupture le long d'un fuseau quand l'excès de volume dépasse la capacité d'accueil de la couture |
| Bande en arc (le tore) | Liaison torique | Déformation de la section en anneau ; le tore se « voile » et perd sa régularité |
| Pince, pli ou empiècement (variante) | Liaison à contrainte imposée | Fatigue du tissu au niveau du pli ; la pince s'aplatit et le mouvement disparaît |

### Étape 2 — Recopier sous forme de liste à deux colonnes

Dans le carnet, la liste se présente ainsi (colonne de gauche = liaison, colonne de droite = risque) :

1. **Charnière linéaire** — concentration de tension au bout de la couture.
2. **Charnière à axe dévié** — basculement brutal à l'arête du triangle.
3. **Charnière circulaire** — surépaisseur au centre de l'arc, plis parasites.
4. **Liaison tournante complète** — coincement en fin de course, défaut de rondeur.
5. **Liaison conique** — écart de longueur entre grand arc et petit arc.
6. **Charnière à double axe** — flambage latéral.
7. **Charnière à angle variable** — fermeture du gousset sur lui-même.
8. **Liaison sphérique** — rupture le long d'un fuseau.
9. **Liaison torique** — déformation de la section en anneau, voilement.
10. **Liaison à contrainte imposée** — fatigue du tissu au pli, aplatissement.

### Étape 3 — Identifier le risque de nature *globale*

Le chapitre distingue explicitement trois natures de risque, qui ne s'aggravent pas de façon linéaire :

- En haut du tableau : risque de **rupture localisée** (bout de couture, point d'arrêt).
- Au milieu : risques de **coincement** et de **perte d'axe**.
- En bas du tableau : risque de **déformation globale**.

En parcourant la colonne « risque dominant », on constate que neuf formes sur dix présentent un risque localisé sur une zone précise (bout de couture, arête du triangle, centre de l'arc, fin de course, écart d'arcs, flambage, fermeture du gousset, rupture de fuseau, fatigue du pli). Une seule forme voit son risque porter sur **l'ensemble de la pièce** : la **bande en arc (le tore)**, dont le risque est la *déformation de la section en anneau* et le *voilement* — une déformation qui affecte toute la boucle, et non un point précis.

### Réponse finale à la question de justification

> La forme qui présente un risque de nature **globale** plutôt que localisée est la **bande en arc (le tore)**, parce que son risque dominant — le voilement de la section en anneau — affecte la géométrie entière de la boucle fermée et non un point unique de la couture.

### Points de vigilance

- Ne pas confondre « risque grave » et « risque global ». La rupture d'un fuseau (sphère) est grave, mais elle reste localisée le long d'un fuseau.
- Ne pas oublier la dixième forme (variante pince/pli/empiècement), souvent omise car elle figure sur la dernière ligne du tableau.

### Exercice 2 — Exercice 2 — Choisir une liaison, déduire trois formes

## Corrigé détaillé

### Étape 1 — Choisir une liaison parmi les dix du tableau principal

On choisit ici la **liaison « ouverture en éventail dans un plan »**, qui correspond à la troisième ligne du **tableau inverse**. Ce choix est pédagogique parce qu'il mobilise trois familles bien distinctes et trois moteurs différents.

> Remarque : l'étudiant peut choisir une autre liaison (par exemple « rotation continue autour d'un axe » ou « boucle fermée »). La méthode reste identique ; seules les familles et les moteurs changent.

### Étape 2 — Déduire trois familles de formes compatibles

La ligne « Ouverture en éventail dans un plan » du tableau inverse donne trois familles :

1. **Deux demi-cercles** (charnière circulaire).
2. **Gousset** (charnière à angle variable).
3. **Pince élargie** (variante de la liaison à contrainte imposée).

La colonne « Pourquoi ces familles » du tableau inverse indique : *l'arc et le gousset créent un rayon variable* ; la pince élargie ouvre un angle en relâchant une contrainte.

### Étape 3 — Attribuer à chaque famille le moteur de variation qui la différencie le plus

On se réfère à la section « Moteurs de variation » du chapitre, qui en définit cinq : diamètre, longueur de couture, concavité, pli, gousset.

| Famille | Moteur principal | Justification |
|---|---|---|
| Deux demi-cercles | **Diamètre** | Le chapitre précise : « un diamètre grand donne un éventail ample, un diamètre petit donne une fermeture presque complète ». C'est le réglage direct de l'ouverture angulaire. |
| Gousset | **Gousset** (profondeur) | Le chapitre indique : « un gousset de 8 mm et un gousset de 40 mm n'offrent pas la même liaison, même dessin ». La profondeur est le paramètre distinctif. |
| Pince élargie | **Pli** | Le pli est le moteur qui « introduit un arrêt et un retour » et « impose un angle ». C'est lui qui règle l'amplitude de l'éventail ouvert par la pince. |

Les trois moteurs activés sont donc **différents deux à deux**, ce qui garantit que les trois familles produisent des comportements mécaniques distincts.

### Étape 4 — Choisir la forme pour un mouvement de 90 degrés

On raisonne à partir des contraintes du mouvement visé :

- Amplitude fixée : $\theta = 90°$.
- Plan unique, ouverture en éventail.
- On cherche la forme la plus simple et la plus prévisible pour cette amplitude précise.

**Analyse des trois candidates** :

- **Pince élargie** : le pli impose un angle, mais le chapitre avertit que « le pli est le moteur des mouvements partiels » et que son risque est la *fatigue du tissu* après quelques centaines de cycles. Pour un angle net et répétable, la pince est adaptée, mais elle introduit une ligne de faiblesse contrôlée qui dérive dans le temps.
- **Gousset** : sa profondeur doit être calculée avant la piqûre (« un gousset se calcule avant, se pique après, et ne se rattrape jamais en cours de route »). Pour $90°$, il faut un gousset relativement profond, ce qui augmente le risque de *fermeture du gousset sur lui-même*.
- **Deux demi-cercles** : le diamètre se règle sans modifier la couture ni son risque (« c'est le moteur le plus sûr à manipuler, parce qu'il ne modifie ni la couture ni son risque »). Pour $90°$, on choisit un diamètre tel que l'arc utile corresponde à un quart de cercle, soit un angle au centre de $\dfrac{\pi}{2}$ rad.

### Réponse finale

> Pour un mouvement de $90°$ en éventail dans un plan, je retiens la famille **deux demi-cercles**, parce que le moteur *diamètre* permet de régler précisément l'angle d'ouverture sans introduire de nouveau risque (ni fatigue de pli, ni calcul irréversible de gousset), et parce que le risque dominant — surépaisseur au centre de l'arc — reste localisé et contrôlable sur un essai réduit.

### Critères d'une bonne réponse

- La liaison choisie est nommée explicitement.
- Les trois familles proviennent bien de la ligne correspondante du tableau inverse.
- Chaque famille est associée à un moteur différent, justifié par une citation ou une référence au chapitre.
- Le choix final pour $90°$ s'appuie sur au moins un argument tiré des risques dominants ou des propriétés des moteurs.

### Exercice 3 — Exercice 3 — Appliquer la méthode en sept temps

## Corrigé détaillé

### Choix du mouvement (exemple modèle)

On choisit ici : **une poche qui s'ouvre en éventail**, par exemple une poche rapportée sur un sac, dont le rabat bascule vers l'extérieur pour donner accès au contenu, puis revient se fermer seule.

> L'étudiant peut choisir un autre mouvement (fenêtre qui bascule, couvercle, jambe de pantalon articulée…). La structure des sept temps reste identique ; seules les valeurs changent.

---

### Premier temps — Écrire le mouvement en une phrase, sans mentionner de patron

> « Je veux une pièce qui s'ouvre en éventail sur $90°$, dans un plan vertical, et qui revient d'elle-même à la position fermée sous l'effet de la gravité et de la raideur du tissu. »

**Justification pédagogique** : la phrase ne contient aucun nom de forme cousue (pas de « demi-cercle », pas de « gousset »). Elle contient le geste (ouvrir / fermer), l'amplitude ($90°$), le plan (vertical), et le rappel (retour spontané). Si l'étudiant a écrit « je couds deux demi-cercles », il doit recommencer : il a confondu cause et effet.

---

### Deuxième temps — Identifier le ou les axes de liberté

Le mouvement décrit impose :

- **Un seul axe de flexion**, horizontal, situé à la base de la poche.
- Une course angulaire limitée à $90°$ (pas de rotation continue).

D'après le **tableau inverse**, la ligne « Un seul axe de flexion, très net » renvoie aux familles : *deux rectangles* et *rectangle + triangle*. La ligne « Ouverture en éventail dans un plan » renvoie à : *deux demi-cercles*, *gousset*, *pince élargie*. On retient la seconde ligne, car le mouvement est bien une ouverture en éventail.

---

### Troisième temps — Chiffrer l'amplitude et la course

- Amplitude angulaire : $\theta = 90° = \dfrac{\pi}{2}$ rad.
- Longueur de couture (base de la poche) : $L = 120$ mm (valeur d'exemple, à adapter à l'objet réel).
- Vitesse de mouvement : manuelle, lente, environ $1$ cycle toutes les $3$ secondes.

Ces nombres décident, selon le chapitre, « entre un demi-cercle large ou étroit, entre un gousset profond ou superficiel ».

---

### Quatrième temps — Choisir la famille de formes, puis la variante

- **Famille retenue** : deux demi-cercles, arc contre arc (charnière circulaire).
- **Variante** : l'excès de longueur est logé dans la différence entre l'arc extérieur (grand rayon) et l'arc intérieur (petit rayon). L'arc intérieur est celui qui borde la poche ; l'arc extérieur forme le soufflet d'ouverture.

À ce stade, on a un **nom de forme** (deux demi-cercles en éventail), pas encore un patron.

---

### Cinquième temps — Calculer l'excès et le défaut

On note :

- $R$ : rayon de l'arc extérieur.
- $r$ : rayon de l'arc intérieur.
- $\theta = \dfrac{\pi}{2}$ : angle d'ouverture.

La longueur de l'arc extérieur est $L_{\text{ext}} = R \cdot \theta$ et celle de l'arc intérieur est $L_{\text{int}} = r \cdot \theta$. L'excès à loger est :

$$\Delta L = L_{\text{ext}} - L_{\text{int}} = (R - r) \cdot \theta$$

Avec, par exemple, $R = 80$ mm et $r = 50$ mm :

$$\Delta L = (80 - 50) \times \dfrac{\pi}{2} \approx 30 \times 1{,}571 \approx 47{,}1 \text{ mm}$$

Soit un excès d'environ $47$ mm à répartir sur la couture de base de $120$ mm, ce qui donne un rapport :

$$\dfrac{\Delta L}{L} \approx \dfrac{47}{120} \approx 0{,}39 \text{ mm d'excès par mm de couture}$$

Ordre de grandeur cohérent : le chapitre indique que si l'excès est trop faible, la pièce reste plate, et que s'il est trop fort, elle se fripe ou se déchire. Un rapport proche de $0{,}4$ est significatif mais maîtrisable.

---

### Sixième temps — Dessiner le patron au format d'essai

- Échelle retenue : **$1/2$** de la taille finale (règle du chapitre : « un tiers ou un demi »).
- Dimensions du patron d'essai : $L_{\text{essai}} = 60$ mm, $R_{\text{essai}} = 40$ mm, $r_{\text{essai}} = 25$ mm.
- Trois annotations obligatoires sur le patron :
  1. **Axe de mouvement** : trait horizontal à la base, flèche indiquant le sens de bascule.
  2. **Sens de l'excès** : flèche allant de l'arc intérieur vers l'arc extérieur.
  3. **Point de risque dominant** : croix rouge au centre de l'arc, là où la surépaisseur risque de bloquer la fermeture.

---

### Septième temps — Fiche de simulation, puis prompt (c)

**Fiche de simulation** (sept rubriques) :

1. *Mouvement recherché* : ouverture en éventail sur $90°$, plan vertical, retour spontané.
2. *Famille de formes* : deux demi-cercles, arc contre arc.
3. *Moteurs activés* : diamètre ($R = 80$ mm, $r = 50$ mm).
4. *Excès chiffré* : $\Delta L \approx 47$ mm, logé dans la différence des deux arcs.
5. *Risque dominant* : surépaisseur au centre de l'arc, plis parasites bloquant la fermeture.
6. *Moyen de contrôle* : observer, après trente cycles manuels, si un pli parasite apparaît au centre de l'arc.
7. *Critère d'abandon* : si la fermeture ne revient pas à $0° \pm 5°$ après trente cycles, ou si un pli parasite persiste en position fermée, la version est abandonnée.

**Prompt (c) — phrase unique** :

> « Réaliser un essai à l'échelle $1/2$ d'une poche s'ouvrant en éventail sur $90°$ dans un plan vertical avec retour spontané à zéro, en utilisant la famille *deux demi-cercles arc contre arc* avec un excès de $\Delta L \approx 47$ mm logé dans la différence de rayon ($R = 80$ mm, $r = 50$ mm sur la pièce finale), en surveillant comme risque dominant la surépaisseur au centre de l'arc pouvant créer des plis parasites, et en abandonnant la version si, après trente cycles manuels, la fermeture ne revient pas à $0° \pm 5°$ ou si un pli parasite persiste en position fermée. »

### Vérification du prompt (c)

On vérifie que la phrase contient bien les cinq éléments exigés :

| Élément | Présent ? |
|---|---|
| Mouvement choisi | ✓ (éventail $90°$, plan vertical, retour spontané) |
| Famille de formes retenue | ✓ (deux demi-cercles arc contre arc) |
| Excès chiffré | ✓ ($\Delta L \approx 47$ mm, avec rayons) |
| Risque dominant | ✓ (surépaisseur au centre, plis parasites) |
| Critère d'abandon | ✓ (retour hors de $0° \pm 5°$ ou pli persistant après 30 cycles) |

Le prompt est suffisant pour qu'un atelier fabrique l'essai sans question complémentaire.

### Critères d'une bonne réponse pour l'étudiant

- Les sept temps sont traités dans l'ordre, sans saut.
- Le premier temps ne contient **aucun nom de forme cousue**.
- Le cinquième temps aboutit à un **nombre** (mm d'excès), pas à une vague indication.
- Le prompt (c) tient en **une seule phrase** et contient les cinq éléments.

### Exercice 4 — Exercice 4 — La planche-synthèse finale

## Corrigé détaillé

### Rappel de la consigne

La planche-synthèse regroupe **huit cases fixes**, dans un ordre imposé, avec un **code couleur constant** du premier au dernier chapitre. Chaque case contient au maximum cinq lignes. Une case vide doit être signalée comme telle.

| Case | Contenu | Couleur |
|---|---|---|
| 1 | Mouvement voulu et amplitudes | Bleu |
| 2 | Forme choisie et patron | Vert |
| 3 | Excès, valeur et emplacement | Jaune |
| 4 | Libertés obtenues (axes, course) | Orange |
| 5 | Risque dominant | Rouge |
| 6 | Moteurs de variation activés | Gris |
| 7 | Essais réalisés et verdict | Violet |
| 8 | Décision finale | Noir |

On reprend ici l'objet de l'exercice 3 : **poche s'ouvrant en éventail sur $90°$**, famille *deux demi-cercles*.

---

### Case 1 — Mouvement voulu (Bleu)

> Ouverture en éventail sur $90°$ ($\pi/2$ rad), dans un plan vertical.
> Retour spontané à la position fermée ($0°$) par gravité et raideur du tissu.
> Usage : poche rapportée sur sac, manipulation manuelle, environ $1$ cycle / $3$ s.

---

### Case 2 — Forme et patron (Vert)

> Famille : deux demi-cercles, arc contre arc (charnière circulaire).
> Variante : excès logé dans la différence de rayon.
> Patron d'essai à l'échelle $1/2$ : $L = 60$ mm, $R = 40$ mm, $r = 25$ mm.
> Annotations : axe horizontal à la base, sens de l'excès, croix au centre de l'arc.

---

### Case 3 — Excès et emplacement (Jaune)

> Excès calculé : $\Delta L = (R - r) \cdot \theta$.
> Valeurs finales : $R = 80$ mm, $r = 50$ mm, $\theta = \pi/2$.
> $\Delta L \approx 47$ mm, soit $\approx 0{,}39$ mm d'excès par mm de couture.
> Porteur de l'excès : arc extérieur (grand rayon).

---

### Case 4 — Libertés obtenues (Orange)

> Un seul axe de flexion, horizontal, à la base de la poche.
> Course angulaire limitée : $0° \rightarrow 90°$.
> Pas de rotation continue, pas de degré de liberté supplémentaire.
> Retour élastique spontané à $0°$.

---

### Case 5 — Risque dominant (Rouge)

> Surépaisseur au centre de l'arc.
> Plis parasites pouvant bloquer la fermeture complète.
> Risque de nature **localisée** (centre de l'arc), pas global.
> À surveiller en priorité sur l'essai physique.

---

### Case 6 — Moteurs activés (Gris)

> **Diamètre** : $R = 80$ mm, $r = 50$ mm (moteur principal).
> Longueur de couture : $L = 120$ mm (fixée, non variée).
> Concavité : arc extérieur convexe vers l'extérieur (ouverture).
> Pli : non activé. Gousset : non activé.

---

### Case 7 — Essais et verdict (Violet)

> *Cette case doit être remplie après les essais physiques. Exemple de contenu attendu :*
> Essai 1 (échelle $1/2$, coton fin) : $30$ cycles, retour à $0° \pm 3°$, aucun pli parasite.
> Essai 2 (tissu définitif, échelle $1$) : en cours, $15$ cycles réalisés.
> Verdict provisoire : comportement conforme, à confirmer à $30$ cycles.

> **Important** : si l'étudiant n'a pas encore réalisé l'essai, cette case doit être **explicitement signalée vide** — c'est le signe que la simulation est incomplète et que la décision n'est pas encore possible (règle du chapitre).

---

### Case 8 — Décision finale (Noir)

> Trois options possibles : **retenir**, **corriger**, **abandonner**.
> Exemple de formulation (si essais concluants) :
> « Retenir la version actuelle pour fabrication définitive. Surveiller le centre de l'arc lors des premiers cycles d'usage. »
> Exemple (si plis parasites apparus) :
> « Corriger en réduisant le rayon extérieur à $R = 70$ mm (nouveau $\Delta L \approx 31$ mm), refaire un essai. »
> Exemple (si case 7 vide) :
> « Décision suspendue : case 7 non remplie, essais physiques non réalisés. On ne coupe pas le tissu définitif. »

---

### Points de vigilance pour l'étudiant

- **Respect strict de l'ordre** des huit cases : tout changement d'ordre rend la planche incomparable avec les autres planches du livre.
- **Respect strict du code couleur** : un risque en vert ou un excès en rouge rend la planche illisible dans le système de comparaison prévu.
- **Maximum cinq lignes par case** : au-delà, la case devient un paragraphe et perd sa fonction d'outil de comparaison rapide.
- **Case 7 vide = décision impossible** : c'est la traduction directe de la sixième règle de la série Charnière, « la décision vient de l'essai, pas de la planche ».
- **Aucune case ne doit être remplie par une valeur inventée** : si l'essai n'a pas eu lieu, on laisse la case vide et on le signale, conformément à la règle générale sur les exercices pratiques.

