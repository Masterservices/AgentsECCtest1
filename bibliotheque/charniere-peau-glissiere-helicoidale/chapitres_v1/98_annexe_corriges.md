# Corrigés détaillés des exercices

Chaque corrigé a été rédigé puis relu par un second correcteur ; les calculs numériques ont été recalculés. Pour les exercices expérimentaux, le corrigé décrit la démarche et les résultats attendus, sans inventer de mesures.

## Chapitre 2 — La forme dynamique : surface balayée, étirement, compression, glissement

### Exercice 1 — Génératrice balayée et zones de comportement

## Démarche attendue

Cet exercice est un tracé à main levée. Il ne s'agit pas d'un dessin technique au millimètre, mais d'un **croquis de compréhension** qui montre que vous avez identifié les trois régimes mécaniques que subit une même zone de peau au cours d'un cycle complet.

**Support** : feuille A4 en paysage (297 × 210 mm), ce qui laisse environ 280 mm de largeur utile pour représenter la course de 250 mm à une échelle proche de 1:1.

**Axes à tracer** :
- En abscisse : la position axiale $x$ le long de la tige, de $x = 0$ (vérin rentré) à $x = 250\,$mm (vérin sorti).
- En ordonnée : l'état local de la peau au point considéré — on peut par exemple porter la *longueur de matière mobilisée* ou simplement indiquer qualitativement l'état (déployé / glissant / replié).

**Point de départ** : le point P est initialement au repère B, soit à mi-course. D'après la fiche 02, B se situe à $143\,$mm du bord inférieur de la bande, ce qui correspond à une course utile de $143 - 15 = 128\,$mm depuis la position rentrée — proche de la mi-course théorique $C/2 = 125\,$mm.

---

## Tracé attendu (description)

La génératrice balayée par P doit présenter **trois segments de comportement distinct**, reliés par des transitions douces (le tissu ne passe pas d'un état à l'autre de façon discontinue) :

1. **Zone de glissement** (portion centrale du cycle, autour de la mi-course) : la génératrice est une droite horizontale ou quasi horizontale. Le point P translate avec la tige sans que la peau locale ne s'étire ni ne se comprime. La longueur de matière entre deux fils de trame reste constante.

2. **Zone d'allongement** (en fin de sortie, quand la tige approche de $x = 250\,$mm) : la génératrice s'incurve vers le haut. La peau est tirée par l'ancrage supérieur ; la matière s'étire mécaniquement.

3. **Zone de tassement** (en fin de rentrée, quand la tige approche de $x = 0$) : la génératrice s'incurve vers le bas, éventuellement en formant de petits festons (évocation du repli en soufflet). La peau se comprime, les plis s'empilent.

---

## Exemple de justification des trois frontières (réponse modèle)

> **Frontière glissement → allongement** : « La peau cesse de coulisser librement sur la tige lorsque l'ancrage supérieur arrive en butée ; à partir de cette position, tout déplacement supplémentaire de la tige est intégralement repris par l'étirement du textile. »
>
> **Frontière glissement → tassement** : « En fin de rentrée, la peau excédentaire ne peut plus être absorbée par le coulissement ; elle s'accumule en plis successifs contre la butée inférieure, ce qui fait passer la zone d'un régime de translation à un régime de compression locale. »
>
> **Caractère continu des transitions** : « Les deux frontières ne sont pas des points géométriques nets mais des zones de transition de quelques millimètres, car le tissu possède une raideur finie et le rembourrage s'écrase progressivement avant de se bloquer. »

---

## Critères d'une bonne réponse

- [ ] Les trois zones sont clairement identifiées et nommées (glissement, allongement, tassement).
- [ ] Le point B (mi-course) figure comme point de départ du tracé.
- [ ] La course totale de $250\,$mm est respectée en abscisse.
- [ ] Chaque frontière est accompagnée d'au moins une phrase de justification mécanique (pas seulement descriptive).
- [ ] Le tracé montre que les transitions sont progressives et non des décrochages brutaux.

---

## Erreurs fréquentes

- Tracer trois segments rectilignes avec des angles vifs : le tissu a une raideur, les transitions sont courbes.
- Confondre *position du point dans l'espace* et *état mécanique de la peau* : ce qui est demandé, c'est bien le second.
- Oublier la zone de tassement en fin de rentrée : elle est symétrique de la zone d'allongement et tout aussi critique pour la durée de vie du rembourrage.
- Placer la zone d'allongement au milieu de la course : au contraire, l'allongement maximal se produit en fin de sortie, quand la peau est la plus tendue.

### Exercice 2 — Calcul et interprétation de l'allongement

## Exercice 2 — Calcul et interprétation de l'allongement

### Étape 1 — Calcul de l'allongement relatif

Données :

- Longueur initiale au repos : $L_0 = 200$ mm
- Augmentation de longueur : $\Delta L = 26$ mm

On applique la définition du chapitre :

$$
\varepsilon = \frac{\Delta L}{L_0} = \frac{26}{200}
$$

Calcul :

$$
\frac{26}{200} = \frac{13}{100} = 0{,}13
$$

### Étape 2 — Conversion en pourcentage

$$
\varepsilon = 0{,}13 = 13\,\%
$$

**Résultat final :** $\boxed{\varepsilon = 13\,\%}$

---

### Étape 3 — Application du critère de conception du chapitre

Le critère énoncé dans le chapitre est le suivant : **l'allongement local maximal ne doit jamais dépasser $80\,\%$ de l'allongement à rupture du textile choisi**, soit :

$$
\varepsilon \leq 0{,}8 \times \varepsilon_{\text{rupture}}
$$

ou, de manière équivalente :

$$
\frac{\varepsilon}{\varepsilon_{\text{rupture}}} \leq 80\,\%
$$

On teste ce critère pour chaque textile cité dans le chapitre.

#### Cas du jersey de coton ($\varepsilon_{\text{rupture}}$ entre $15\,\%$ et $20\,\%$)

**Fourchette basse, $\varepsilon_{\text{rupture}} = 15\,\%$ :**

Limite admissible :

$$
0{,}8 \times 15\,\% = 12\,\%
$$

Or $13\,\% > 12\,\%$ : **non conforme**.

Vérification par le rapport :

$$
\frac{13}{15} \approx 0{,}87 = 87\,\% > 80\,\%
$$

Le critère est dépassé : avec un jersey de coton en bas de fourchette, la conception n'est **pas acceptable** telle quelle.

**Fourchette haute, $\varepsilon_{\text{rupture}} = 20\,\%$ :**

Limite admissible :

$$
0{,}8 \times 20\,\% = 16\,\%
$$

Or $13\,\% < 16\,\%$ : **conforme**.

Vérification par le rapport :

$$
\frac{13}{20} = 0{,}65 = 65\,\% \leq 80\,\%
$$

**Conclusion pour le jersey :** l'acceptabilité dépend de la position dans la fourchette. En haut de fourchette, oui ; en bas de fourchette ($15\,\%$), **non** : on franchit la limite des $80\,\%$. Il ne suffit donc pas de constater que $13\,\%$ est « inférieur » à $15\,\%$ ou $20\,\%$ — il faut impérativement appliquer la marge de sécurité à $80\,\%$.

*Repère du chapitre :* pour $\varepsilon = 13\,\%$ et une rupture à $22\,\%$, on serait à $13/22 \approx 59\,\%$ de la limite, ce qui est confortable ; pour une rupture à $16\,\%$, on serait à $13/16 \approx 81\,\% > 80\,\%$, ce qui impose de changer de textile ou de revoir le patron.

#### Cas de la toile de lin enduite

Le chapitre indique que cette toile **commence à souffrir au-delà de $5\,\%$** — ce n'est pas une valeur de rupture de la fibre, mais le seuil à partir duquel le matériau se dégrade. Avec :

$$
\varepsilon = 13\,\% \gg 5\,\%
$$

On dépasse largement ce seuil : la toile de lin enduite est **inadaptée** à cet allongement de $13\,\%$. Ce textile ne convient pas à la sollicitation calculée.

#### Cas d'un textile ne tolérant que $8\,\%$ d'allongement

Si la tolérance n'est que de $8\,\%$ :

$$
13\,\% > 8\,\%
$$

**Non conforme**, et même en supposant que $8\,\%$ soit déjà la rupture :

$$
\frac{13}{8} = 1{,}625 = 162{,}\% \gg 80\,\%
$$

On dépasse très largement le critère (et d'ailleurs la rupture elle-même). **Action à mener :** changer de textile (choisir un matériau dont l'allongement à rupture $\varepsilon_{\text{rupture}}$ vérifie $13\,\% \leq 0{,}8\,\varepsilon_{\text{rupture}}$, c'est-\u00e0-dire $\varepsilon_{\text{rupture}} \geq 13/0{,}8 = 16{,}25\,\%$), ou revoir le patron pour réduire $\varepsilon$ en dessous de $8\,\%$ (ancrages, répartition de la course, etc.).

---

### Étape 4 — Commentaire (trois phrases minimum)

1. L'allongement relatif vaut $\varepsilon = 13\,\%$ ; pour un jersey de coton, l'acceptabilité dépend de la fourchette : à $20\,\%$ de rupture on est à $65\,\%$ de la limite admissible ($0{,}8 \times 20\,\% = 16\,\%$), donc conforme, mais à $15\,\%$ de rupture on monte à $87\,\%$ de la limite ($0{,}8 \times 15\,\% = 12\,\%$), donc **non conforme**.
2. Pour une toile de lin enduite, qui commence à souffrir au-delà de $5\,\%$, un allongement de $13\,\%$ est largement au-dessus du seuil de tolérance : ce textile convient mal à la sollicitation, sans qu'il soit question d'atteindre la rupture de la fibre.
3. Si le textile choisi ne tolère que $8\,\%$, le montage est inacceptable ($13\,\% > 8\,\%$) : il faut impérativement changer de textile — dont l'allongement à rupture soit au moins $16{,}25\,\%$ pour respecter le critère des $80\,\%$ — ou revoir le patron pour diminuer l'allongement local en dessous de $8\,\%$.

---

### Résultat final

$$
\varepsilon = \frac{26}{200} = 0{,}13 = \boxed{13\,\%}
$$

- **Jersey de coton :** conforme seulement si $\varepsilon_{\text{rupture}} \geq 16{,}25\,\%$ (donc non conforme en bas de fourchette à $15\,\%$).
- **Toile de lin enduite :** inadaptée ($13\,\%$ dépasse le seuil de $5\,\%$ à partir duquel elle commence à souffrir).
- **Tissu à $8\,\%$ de tolérance :** non conforme ; changer de textile ou revoir le patron.

### Erreurs fréquentes

1. oublier le critère des $80\,\%$ et se contenter de comparer $13\,\%$ à la valeur de rupture brute (conclure « à $15\,\%$ on est en dessous, donc OK » est faux : $13/15 \approx 87\,\% > 80\,\%$) ;
2. traiter la fourchette du jersey comme une valeur unique, en ne testant que le haut de fourchette ($20\,\%$) ;
3. dire que le lin enduit « rompt » à $5\,\%$ : le chapitre parle d'un seuil à partir duquel il **commence à souffrir**, pas d'une rupture ;
4. mélanger allongement géométrique et allongement mécanique : ici $13\,\%$ est bien un allongement **mécanique** du textile ($\Delta L/L_0$), pas le facteur de majoration géométrique du patronage évoqué pour le chapitre 4.

### Exercice 3 — Tassement et stratégies de répartition

## Étape 1 — Calcul du tassement initial

Le tassement local est défini par :

$$\varepsilon_c = \frac{\delta}{t_0}$$

avec $t_0 = 20\,$mm (épaisseur initiale) et $\delta = 6\,$mm (écrasement en fin de course).

$$\varepsilon_c = \frac{6}{20} = 0{,}30 = 30\,\%$$

**Résultat** : $\boxed{\varepsilon_c = 30\,\%}$

Ce taux est acceptable pour une mousse à cellules ouvertes de densité 25 kg/m³, mais **dépasse la limite de déformation permanente** (25 %) d'une mousse à cellules fermées de densité 60 kg/m³. Une redistribution s'impose dans le second cas.

---

## Étape 2 — Stratégie 1 : répartir sur plusieurs plis

**Principe** : au lieu d'un seul pli qui absorbe tout l'écrasement $\delta = 6\,$mm, on répartit cet écrasement sur $n = 3$ plis. Chaque pli subit alors :

$$\delta_{\text{pli}} = \frac{\delta}{n} = \frac{6}{3} = 2\,$$mm

Le tassement local par pli devient :

$$\varepsilon_c^{(1)} = \frac{2}{20} = 0{,}10 = 10\,\%$$

**Résultat** : $\boxed{\varepsilon_c^{(1)} = 10\,\%}$

| Avantage | Inconvénient |
|---|---|
| Contrainte divisée par 3, très douce pour la mousse ; durée de vie fortement augmentée. | Complexité de couture accrue : il faut assembler et cloisonner 3 plis distincts. Nombre de pièces multiplié, temps de fabrication plus long. |

---

## Étape 3 — Stratégie 2 : augmenter l'épaisseur initiale

**Principe** : on conserve un pli unique, mais on porte l'épaisseur initiale du rembourrage de $t_0 = 20\,$mm à $t_0' = 30\,$mm. L'écrasement total reste $\delta = 6\,$mm, donc :

$$\varepsilon_c^{(2)} = \frac{6}{30} = 0{,}20 = 20\,\%$$

**Résultat** : $\boxed{\varepsilon_c^{(2)} = 20\,\%}$

| Avantage | Inconvénient |
|---|---|
| Mise en œuvre simple : une seule pièce de rembourrage, pas de couture supplémentaire. | Encombrement au repos accru : la peau est plus volumineuse, le diamètre extérieur du manchon augmente d'environ $2 \times (30 - 20) = 20\,$mm. Peut gêner dans un environnement contraint. |

---

## Étape 4 — Synthèse et stratégie combinée

Le chapitre souligne que **les deux stratégies ne s'excluent pas**. En combinant $n = 3$ plis *et* $t_0 = 30\,$mm, on obtiendrait :

$$\varepsilon_c^{(\text{combiné})} = \frac{6/3}{30} = \frac{2}{30} \approx 6{,}7\,\%$$

Ce taux est extrêmement confortable pour toute mousse, au prix d'un volume au repos plus important — un compromis typique des prototypes d'atelier.

---

## Critères d'une bonne réponse

- [ ] Calcul correct de $\varepsilon_c = 30\,\%$ avec unité.
- [ ] Deux stratégies **distinctes** proposées (pas deux variantes de la même idée).
- [ ] Pour chaque stratégie : nouvelle valeur chiffrée de $\varepsilon_c$, un avantage et un inconvénient.
- [ ] Cohérence des ordres de grandeur (un tassement ne peut pas être négatif ni supérieur à 100 %).

---

## Erreurs fréquentes

- Confondre $\delta$ (écrasement absolu) et $\varepsilon_c$ (taux relatif) dans le calcul des stratégies.
- Proposer comme stratégie « utiliser une mousse plus dure » : cela ne *répartit* pas le tassement, cela change seulement le matériau — la question portait sur la répartition.
- Oublier que multiplier les plis augmente aussi le nombre de coutures, donc les points de faiblesse potentiels.

### Exercice 4 — Figure à tracer de la fiche 02 — patron d'une bande longitudinale

## Objectif de l'exercice

Il s'agit de produire le **premier patron de travail** du livre, à conserver pour le chapitre 5. Ce n'est pas un simple croquis : c'est un document d'atelier qui doit être lisible, coté, et porter les conventions graphiques définies au chapitre 2 (hachures obliques pour les zones glissantes, pointillés pour les zones d'allongement, traits doubles pour les zones de tassement).

---

## Étape 1 — Cotes de la bande (rappel de la fiche 02)

Chaque bande est un rectangle de :

**Longueur** :
$$L_0 = C + 2\,m_r + m_c = 250 + 2 \times 15 + 8 = 288\,$$mm

**Largeur** (pour $r = 20\,$mm) :
$$l = \frac{\pi\,r}{2} + 2\,m_c = \frac{\pi \times 20}{2} + 16 \approx 31{,}4 + 16 = 47{,}4\,$$mm

Valeur arrondie retenue : $\boxed{l = 48\,$mm$}$

---

## Étape 2 — Placement des trois repères

Les repères sont mesurés depuis le **bord inférieur** de la bande (celui qui sera fixé au corps du vérin) :

| Repère | Position depuis le bord inférieur | Signification |
|---|---|---|
| **A** | $15\,$mm | Position en fin de rentrée (vérin comprimé) |
| **B** | $143\,$mm | Mi-course |
| **C** | $273\,$mm | Position en fin de sortie (vérin déployé) |

Vérification de cohérence :
- Distance A–B : $143 - 15 = 128\,$mm (proche de $C/2 = 125\,$mm, l'écart vient des marges).
- Distance B–C : $273 - 143 = 130\,$mm (symétrique à A–B à 2 mm près, dû à l'asymétrie des marges).
- Distance A–C : $273 - 15 = 258\,$mm, légèrement supérieure à la course $C = 250\,$mm à cause des marges de part et d'autre.

---

## Étape 3 — Tracé des flèches de comportement

**Entre A et B — zone de glissement** :
- Tracer des **flèches horizontales** (parallèles à la largeur de la bande), orientées dans le sens du déplacement relatif de la peau par rapport à la tige.
- Convention graphique du chapitre : **hachures obliques** sur cette zone.
- Interprétation : la peau coulisse sans s'étirer ; la longueur de matière entre A et B reste constante.

**Entre B et C — zone d'allongement** :
- Tracer des **flèches verticales** (parallèles à la longueur de la bande), orientées du bas vers le haut (sens de l'étirement).
- Convention graphique : **pointillés**.
- Interprétation : la peau est tirée par l'ancrage ; l'allongement local $\varepsilon$ y est maximal au voisinage de C.

**Aux extrémités (au-delà de A et de C) — zones de tassement / repli** :
- Les marges de repli $m_r = 15\,$mm (en bas) et la zone au-delà de C sont le siège d'un repli en fin de course.
- Convention graphique : **traits doubles**.

---

## Étape 4 — Légende à placer en marge

> **Légende du patron (bande 1/4 — fiche 02)**
>
> - ▤ Zone glissante (A ↔ B) : longueur de matière constante, frottement dominant.
> - ··· Zone d'allongement (B ↔ C) : étirement mécanique, $\varepsilon$ maximal près de C.
> - ═ Zone de tassement / repli : extrémités et ourlets, compression du rembourrage éventuel.
> - ↦ Flèche de trame : à indiquer impérativement sur la bande (sens chaîne ou trame, cf. notes d'atelier du chapitre 2).

---

## Étape 5 — Démarche pratique recommandée

1. Prendre une feuille A4 (ou A3 si disponible pour un vrai 1:1).
2. Tracer un rectangle de $288 \times 48\,$mm à la règle.
3. Reporter les repères A, B, C sur le grand axe.
4. Hachurer, pointer et doubler les trois zones selon les conventions.
5. Ajouter la flèche de trame et la légende en marge.
6. **Dater et signer** le patron : c'est un document d'atelier, pas un exercice scolaire.
7. Le conserver dans une pochette pour le chapitre 5 (transformation en soufflet à plis annulaires).

---

## Ce que l'on doit observer une fois le patron tracé

- La zone d'allongement (B–C) est visiblement plus longue ($130\,$mm) que la zone glissante utile ; c'est elle qui imposera le choix du textile au chapitre 3.
- Les marges de couture $m_c = 8\,$mm apparaissent clairement aux deux extrémités et sur les bords latéraux : elles ne doivent pas être confondues avec les zones fonctionnelles.
- La largeur de $48\,$mm correspond à un quart de la circonférence ($\pi r / 2$) plus les coutures : quatre bandes assemblées reconstituent le tour complet de la tige.

---

## Critères d'une bonne réponse

- [ ] Rectangle aux cotes exactes ($288 \times 48\,$mm).
- [ ] Trois repères A, B, C placés aux bonnes positions.
- [ ] Flèches horizontales entre A et B, flèches verticales entre B et C.
- [ ] Respect des conventions graphiques du chapitre (hachures, pointillés, traits doubles).
- [ ] Légende complète en marge.
- [ ] Flèche de trame indiquée (point souvent oublié mais explicitement demandé dans les notes d'atelier).

---

## Erreurs fréquentes

- Confondre la course utile $C = 250\,$mm avec la longueur totale $L_0 = 288\,$mm : le patron doit bien faire 288 mm.
- Oublier les marges de couture latérales dans la largeur : $l = 48\,$mm et non $\pi r/2 \approx 31{,}4\,$mm.
- Tracer les flèches d'allongement horizontalement : l'allongement se produit **le long de la bande**, donc verticalement sur le patron.
- Ne pas dater le patron : en atelier, un patron non daté est un patron orphelin.

## Chapitre 3 — Le rembourrage sur mesure : épaisseur, densité, cloisonnement

### Exercice 1 — Répartition des trois familles de rembourrage sur un pli annulaire

## Corrigé — Exercice 1

On reprend le croquis de la fiche 02 (soufflet à plis annulaires) et on colorie trois zones : **fond du pli**, **flanc du pli**, **sommet du pli**. Pour chacune, on attribue **une famille principale** parmi *épaisseur variable*, *densité*, *cloisonnement*, en restant fidèle au chapitre.

### 1. Fond du pli — famille : épaisseur variable

**Justification (deux phrases).** Au fond du pli, la peau se replie sur elle-même et le rayon de courbure est minimal : le chapitre y place un rembourrage **mince, presque absent**, afin de permettre la fermeture complète. C'est donc l'**épaisseur** qu'on module localement (on la réduit presque à zéro), parce que le problème géométrique est l'encombrement matériel dans le pli fermé.

**Pourquoi cette famille plutôt que les deux autres.** Une **densité** plus faible ou plus forte ne supprime pas le volume qui bloque la fermeture : à épaisseur inchangée, la matière occupe toujours le fond du pli. Un **cloisonnement** répartit et retient la matière dans des compartiments, mais n'en retire pas au point le plus contraint ; il est donc inadapté comme réponse première ici.

### 2. Flanc du pli — famille : épaisseur variable

**Justification (deux phrases).** Sur le flanc, la peau **s'étire** : le chapitre y place une épaisseur **modérée, de deux à quatre millimètres selon l'échelle**, pour soutenir la courbure sans rigidifier. On note donc une cote d'épaisseur positive et contrôlée sur le patron, en augmentant la matière par rapport au fond.

**Pourquoi cette famille plutôt que les deux autres.** La consigne du texte est explicite : flanc → épaisseur de $2$ à $4\ \mathrm{mm}$ ; ce n'est pas la famille *densité* qui est prescrite pour cette zone. Une densité choisie seule, à géométrie d'épaisseur inchangée, ne donne pas le soutien géométrique demandé ; le **cloisonnement** sert surtout à empêcher la migration de matière, besoin secondaire sur un flanc qui s'étire de façon régulière et non un glissement latéral de remplissage.

> **Point de rigueur (erreur à ne pas commettre).** On ne justifie pas le flanc par « une simple épaisseur se tasserait après quelques cycles » : cette formulation n'est pas dans le chapitre. On ne cite pas non plus la règle « densité moyenne à forte » : elle vise le **pivot glissant en rotation continue**, pas le soufflet en extension-compression lente, où le chapitre indique qu'**une densité plus faible suffit**.

### 3. Sommet du pli — famille principale : densité (avec cloisonnement transversal en complément)

**Justification (deux phrases).** Le sommet travaille en **compression-extension alternée** : le chapitre y recommande d'abord **une densité moyenne**, adaptée à ce cycle, pour que la matière accompagne l'alternance sans se tasser ni durcir excessivement. Le texte ajoute immédiatement **un cloisonnement transversal** pour empêcher la matière de glisser vers le fond du pli ; cette famille est donc un **complément** nécessaire, pas l'unique réponse.

**Pourquoi densité (et cloisonnement en appui) plutôt que les seules alternatives.** Une simple **épaisseur variable** ne règle pas le comportement de retour sous cycles alternés : elle donne du volume, pas une réponse de compression calibrée. Un **cloisonnement** seul empêcherait la migration, mais ne définirait pas la fermeté de la zone sous compression-extension ; c'est pourquoi le chapitre **commence** par la densité moyenne, puis complete par le cloisonnement transversal.

### Synthèse (à colorier sur le croquis)

| Zone | Famille principale | Valeur / indication du chapitre | Rôle |
|---|---|---|---|
| Fond du pli | Épaisseur variable | mince, presque absent | permettre la fermeture |
| Flanc du pli | Épaisseur variable | $2$ à $4\ \mathrm{mm}$ selon l'échelle | soutenir la courbure sans rigidifier |
| Sommet du pli | Densité + cloisonnement transversal | densité moyenne ; cloison transversal | répondre à l'alternance et bloquer la migration vers le fond |

**Résultat final.** Fond → *épaisseur variable* (réduite) ; flanc → *épaisseur variable* ($2$–$4\ \mathrm{mm}$) ; sommet → *densité moyenne*, complétée par le *cloisonnement transversal*. Toutes les justifications s'appuient sur les formulations du chapitre, sans invention de protocole ni de règle densité pour le soufflet.

### Exercice 2 — Coupe radiale d'une butée souple de 12 mm à trois densités

## Corrigé — Exercice 2

### 1. Cahier des charges de l'exercice

- Épaisseur totale au repos : $e_{\text{tot}} = 12\ \mathrm{mm}$.
- Trois couches, trois densités distinctes, en **coupe radiale**.
- Hachures différentes par couche.
- Flèche + annotation : sens où la densité **augmente**.
- Une phrase : pourquoi la densité la plus forte est de ce côté.

Le chapitre (fiche 03) donne pour la butée de référence $15\ \mathrm{mm}$ les densités **exactes** $20$, $45$ et $80\ \mathrm{kg/m^3}$ (externe, intermédiaire, interne), avec l'ordre des épaisseurs $4$, $6$, $5\ \mathrm{mm}$ (l'intermédiaire la plus épaisse). On **réutilise ces trois densités**, qu'on écrit comme des valeurs numériques du patron — pas comme des « fourchettes », terme que le chapitre réserve aux tolérances d'essai (ex. « densité entre quarante et cinquante »).

### 2. Étalonnage des épaisseurs pour $12\ \mathrm{mm}$

Il faut $e_1 + e_2 + e_3 = 12\ \mathrm{mm}$ en conservant l'ordre de la fiche 03 : couche intermédiaire la plus épaisse, couche externe la plus fine.

Un choix entier cohérent :

$$
e_{\text{externe}} = 3\ \mathrm{mm},\quad e_{\text{interm.}} = 5\ \mathrm{mm},\quad e_{\text{interne}} = 4\ \mathrm{mm}$$

$$
3 + 5 + 4 = 12\ \mathrm{mm}\quad\checkmark
$$

(Éventuellement : $4/6/5\ \mathrm{mm}$ multipliés par $12/15 = 0{,}8$ donnent $3{,}2/4{,}8/4{,}0\ \mathrm{mm}$ ; l'arrondi $3/5/4$ reste pédagogique et conserve l'ordre $e_{\text{interm.}} > e_{\text{interne}} > e_{\text{externe}}$.)

### 3. Densités (valeurs exactes)

$$
\rho_{\text{externe}} = 20\ \mathrm{kg/m^3},\qquad
\rho_{\text{interm.}} = 45\ \mathrm{kg/m^3},\qquad
\rho_{\text{interne}} = 80\ \mathrm{kg/m^3}
$$

Vérification du sens : $20 < 45 < 80$ : la densité **augmente** de la peau vers la structure.

### 4. Descriptif de la coupe (ce qu'on dessine)

**De l'extérieur (côté peau) vers l'intérieur (côté structure) :**

1. **Couche externe** — $3\ \mathrm{mm}$, $\rho = 20\ \mathrm{kg/m^3}$. Hachures **espacées, obliques fines**. Rôle (fiche 03) : accompagner la déformation de la peau, rester souple.
2. **Membrane de cloison** — trait fin continu entre externe et intermédiaire (tissu fin / non-tissé), pour contenir la migration de la couche souple sous compression.
3. **Couche intermédiaire** — $5\ \mathrm{mm}$, $\rho = 45\ \mathrm{kg/m^3}$. Hachures **croisées**. Rôle : absorber l'énergie de fin de course.
4. **Couche interne** — $4\ \mathrm{mm}$, $\rho = 80\ \mathrm{kg/m^3}$. Hachures **serrées, parallèles lourdes**. Rôle : empêcher le contact avec la structure métallique.
5. (Si on le représente) appui structure côté face interne de la couche dense.

**Flèche :** de la peau vers la structure, avec l'annotation :

> « Densité croissante vers la structure : $20 \rightarrow 45 \rightarrow 80\ \mathrm{kg/m^3}$. »

### 5. Phrase de justification demandée

> La densité la plus forte ($80\ \mathrm{kg/m^3}$) se trouve **du côté structure** pour que la couche interne empêche le contact direct avec le métal et encaisse la fin de course sans s'écraser totalement, pendant que les couches moins denses restent libres d'absorber puis d'accompagner la déformation.

(Sens conforme au chapitre : graduation $20/45/80$, couche dense **la plus proche de la structure**, couche souple **côté peau**.)

### 6. Erreurs fréquentes à éviter

- Appeler les densités des « fourchettes » : ici ce sont les **valeurs exactes** $20$, $45$, $80\ \mathrm{kg/m^3}$ du chapitre.
- Inverser le sens de la graduation (dense côté peau) : cela contredit la fiche 03 et le rôle « empêcher le contact ».
- Oublier la **membrane** entre externe et intermédiaire : sans elle, la matière souple migre et expose la couche dense.
- Présenter $3+5+4$ comme si c'était les cotes fiche 03 : celles-ci sont $4+6+5=15\ \mathrm{mm}$ ; $3/5/4$ est l'adaptation à $12\ \mathrm{mm}$ qui **conserve l'ordre** des épaisseurs.

**Résultat final.** Coupe de $12\ \mathrm{mm}$ : $3\ \mathrm{mm}$ @ $20\ \mathrm{kg/m^3}$ (peau) — membrane — $5\ \mathrm{mm}$ @ $45\ \mathrm{kg/m^3}$ — $4\ \mathrm{mm}$ @ $80\ \mathrm{kg/m^3}$ (structure) ; hachures distinctes ; flèche de densité croissante vers la structure ; justification : contact évité et encaissement de fin de course sur la couche dense interne.

### Exercice 3 — Prompt en anglais pour illustrer la fiche 03

**Objectif.** Rédiger un prompt de quatre à six phrases en anglais, décrivant une illustration de la butée souple de la fiche 03 sans nommer d'outil, de marque ni d'artiste.

**Critères d'une bonne réponse.**
- Mention explicite des trois matériaux visibles : *open-cell foam*, *thin fabric membrane*, *cardboard disc*.
- Précision de la lumière : direction, qualité (douce/diffuse), ombres portées.
- Cadrage défini : *radial cross-section*, vue en légère plongée, fond neutre.
- Longueur : 4 à 6 phrases, en anglais, sans superflu.
- Aucun nom propre (outil, marque, artiste).

**Exemple de réponse modèle.**

> *A radial cross-section of a cylindrical soft end-stop, viewed in a slight top-down angle so that the three concentric foam layers are clearly visible. The outermost layer is a pale open-cell foam, separated from a medium-density middle layer by a thin woven fabric membrane, while the innermost layer is a firmer dark foam bonded to a thin cardboard disc pierced by four small vent holes. The lighting is soft and directional, coming from the upper left, casting gentle contact shadows that reveal the thickness of each layer without harsh contrasts. The background is a plain neutral grey, and the cut surfaces show the porous texture of the open cells. The overall mood is technical and didactic, as if extracted from a workshop manual.*

**Auto-vérification.**
- Phrases : 5 (dans la fourchette 4–6). $\checkmark$
- Matériaux : *open-cell foam*, *fabric membrane*, *cardboard disc*, *firmer foam*. $\checkmark$
- Lumière : *soft and directional, upper left, gentle contact shadows*. $\checkmark$
- Cadrage : *radial cross-section, slight top-down, neutral grey background*. $\checkmark$
- Aucun nom propre ni référence à un outil existant. $\checkmark$

**Pièges à éviter.**
- Nommer un générateur d'image précis (interdit par la consigne).
- Omettre la membrane de tissu fin, qui est un élément distinctif de la fiche 03.
- Utiliser un cadrage de face qui cacherait la structure en couches.

## Chapitre 5 — Le vérin et son fourreau à plis annulaires

### Exercice 1 — Choisir un nombre de plis sous contrainte d'enveloppe radiale

**Objectif pédagogique.** On cherche le plus petit nombre entier de plis $N$ qui permette d'absorber la course $C = 260\,\text{mm}$ du vérin V-260 tout en restant à l'intérieur d'une enveloppe radiale imposée : rayon de base $R_{\text{bas}} = 45\,\text{mm}$, rayon de crête maximal $R_{\text{max}} = 75\,\text{mm}$. L'étudiant doit comprendre que le nombre de plis n'est pas un choix esthétique mais la conséquence d'une inégalité géométrique.

**Étape 1 — Traduire l'enveloppe en excursion maximale.** L'excursion radiale maximale admissible au repli est la différence entre le rayon de crête autorisé et le rayon de vallée :
$$A_{\max} = R_{\text{max}} - R_{\text{bas}} = 75 - 45 = 30\,\text{mm}.$$
C'est la hauteur radiale dont dispose chaque pli pour « ranger » sa réserve de toile.

**Étape 2 — Mobiliser la formule du chapitre.** Avec le coefficient de matière $k = 1{,}02$ et les données du vérin V-260 (distance entre collerettes au repos $27\,\text{mm}$, en extension $287\,\text{mm}$), le chapitre établit l'approximation :
$$A_{\text{rep}} \approx \frac{145{,}8}{N}\,\text{mm}.$$
Cette relation vient de $A_{\text{rep}} = \tfrac{1}{2}\sqrt{\ell^2 - p_{\text{rep}}^2}$ avec $\ell = k\,p_{\text{ext}}$ et $p_{\text{rep}} = 27/N$, $p_{\text{ext}} = 287/N$.

**Étape 3 — Résoudre l'inégalité.** Il faut que l'excursion au repli reste inférieure ou égale à l'excursion maximale :
$$\frac{145{,}8}{N} \le 30 \quad\Longleftrightarrow\quad N \ge \frac{145{,}8}{30} = 4{,}86.$$
Le plus petit entier supérieur ou égal est $N = 5$.

**Étape 4 — Vérification numérique complète.**
- Pas au repos : $p_{\text{rep}} = 27/5 = 5{,}4\,\text{mm}$.
- Pas en extension : $p_{\text{ext}} = 287/5 = 57{,}4\,\text{mm}$.
- Course absorbée par pli : $p_{\text{ext}} - p_{\text{rep}} = 52{,}0\,\text{mm}$, soit $5 \times 52 = 260\,\text{mm}$ ✓.
- Longueur développée d'un pli : $\ell = 1{,}02 \times 57{,}4 = 58{,}5\,\text{mm}$.
- Excursion au repli recalculée : $A_{\text{rep}} \approx 145{,}8/5 = 29{,}2\,\text{mm}$, bien inférieure à $30\,\text{mm}$.
- Rayon de crête au repli : $R_{c,\text{rep}} = 45 + 29{,}2 = 74{,}2\,\text{mm}$, soit un diamètre $\approx 148\,\text{mm}$, compatible avec l'enveloppe de la fiche 07.

**Étape 5 — Pourquoi pas $N = 3$ ?** Avec trois plis, l'excursion serait $A_{\text{rep}} \approx 145{,}8/3 = 48{,}6\,\text{mm}$, donnant un rayon de crête de $93{,}6\,\text{mm}$ (diamètre $\approx 188\,\text{mm}$) : c'est la fiche 06, qui dépasse largement l'enveloppe demandée de $75\,\text{mm}$. Trois plis sont donc exclus par la contrainte.

**Réponse finale.** Le nombre de plis retenu est $\boxed{N = 5}$, correspondant à la fiche 07. C'est le plus petit entier qui respecte l'enveloppe radiale imposée.

**Erreurs fréquentes à éviter.**
- Oublier que l'excursion se mesure depuis le rayon de vallée ($45\,\text{mm}$) et non depuis l'axe : on obtiendrait alors une inégalité incohérente.
- Arrondir $4{,}86$ à $4$ au lieu de prendre l'entier supérieur : un pli de plus n'est pas optionnel, il est imposé par la géométrie.
- Confondre $A_{\text{rep}}$ et $A_{\text{ext}}$ : c'est au repli que le fourreau est le plus gonflant, c'est donc cet état qui dimensionne.

### Exercice 2 — Coupe axiale cotée de la fiche 06 (trois plis, extension)

**Objectif pédagogique.** Savoir produire une coupe axiale lisible, correctement cotée, qui distingue l'état étendu (trait plein) de l'enveloppe repliée (trait fantôme). L'étudiant doit identifier toutes les grandeurs à faire figurer et les disposer sans surcharger le dessin.

**Étape 1 — Rappeler les données de la fiche 06.**
- Course $C = 260\,\text{mm}$, saillie $s_0 = 45\,\text{mm}$.
- Distance entre brides : $D(0) = 45\,\text{mm}$ au repos, $D(260) = 305\,\text{mm}$ en extension.
- Collerettes : $L_b = 2 \times 9 = 18\,\text{mm}$.
- Nombre de plis : $N = 3$.
- Rayon de vallée (fibre neutre) : $R_v = 45\,\text{mm}$.
- Épaisseur de toile : $e = 1{,}0\,\text{mm}$.
- Coefficient de matière : $k = 1{,}02$.

**Étape 2 — Calculer pas et longueurs.**
$$p_{\text{rep}} = \frac{27}{3} = 9{,}0\,\text{mm},\qquad p_{\text{ext}} = \frac{287}{3} = 95{,}7\,\text{mm}.$$
Longueurs totales entre brides :
$$L_{\text{repli}} = 18 + 3 \times 9{,}0 = 45\,\text{mm},\qquad L_{\text{ext}} = 18 + 3 \times 95{,}7 = 305\,\text{mm}.$$

**Étape 3 — Calculer les rayons de crête.**
- En extension : $A_{\text{ext}} \approx 28{,}8/3 = 9{,}6\,\text{mm}$, donc $R_{c,\text{ext}} = 45 + 9{,}6 = 54{,}6\,\text{mm}$.
- Au repli (enveloppe fantôme) : $A_{\text{rep}} \approx 145{,}8/3 = 48{,}6\,\text{mm}$, donc $R_{c,\text{rep}} = 45 + 48{,}6 = 93{,}6\,\text{mm}$.

**Étape 4 — Placer les points caractéristiques sur l'axe $x$.** L'origine est la bride fixe ($x=0$). La première collerette va de $0$ à $9\,\text{mm}$, la seconde de $296$ à $305\,\text{mm}$. Entre $x = 9$ et $x = 296$, on répartit trois plis de pas $95{,}7\,\text{mm}$ :
- Vallées (toile au rayon $R_v = 45\,\text{mm}$) : $x = 9{,}0\ ;\ 104{,}7\ ;\ 200{,}3\ ;\ 296{,}0$.
- Crêtes étendues (toile au rayon $R_{c,\text{ext}} = 54{,}6\,\text{mm}$) : $x = 56{,}8\ ;\ 152{,}5\ ;\ 248{,}2$.

**Étape 5 — Tracer et coter.** On dessine :
1. L'axe horizontal et la tige centrale de $30\,\text{mm}$ de diamètre.
2. Les deux collerettes hachurées, de $9\,\text{mm}$ chacune.
3. En trait plein, les trois « V » du fourreau étendu reliant vallées et crêtes.
4. En trait fantôme (pointillés longs), l'enveloppe repliée à $R_{c,\text{rep}} = 93{,}6\,\text{mm}$, déportée au-dessus pour ne pas chevaucher les traits pleins.
5. Un double trait intérieur/extérieur pour traduire l'épaisseur $e = 1{,}0\,\text{mm}$.

**Schéma de principe (coupe axiale, demi-vue supérieure) :**
```
 R (mm)
 93,6 ─ ─ ─ ─ ─ ─ ─ ─ ─ ─ ─ ─ ─ ─ ─ ─ ─ ─  (enveloppe fantôme repliée)
 54,6 ───────╱╲─────────╱╲─────────╱╲───────  crêtes étendues
 45,0 ─[c9]─╱────╲─────╱────╲─────╱────╲─[c9]  vallées
 15,0 ──────│tige Ø30 │─────│──────────│──────  axe
       0   9  56,8 104,7 152,5 200,3 248,2 296 305   x (mm)
```

**Cotes à faire figurer explicitement :**
- Au-dessus : $L_{\text{ext}} = 305\,\text{mm}$, $p_{\text{ext}} = 95{,}7\,\text{mm}$.
- Sur les rayons : $R_v = 45\,\text{mm}$, $R_{c,\text{ext}} = 54{,}6\,\text{mm}$.
- En dessous, en fantôme : $L_{\text{repli}} = 45\,\text{mm}$, $p_{\text{rep}} = 9{,}0\,\text{mm}$, $R_{c,\text{rep}} = 93{,}6\,\text{mm}$.
- Mention manuscrite en marge : « crête maxi au repli, pas à l'extension ».

**Réponse finale.** La coupe axiale complète est entièrement définie par les valeurs suivantes :
$$\boxed{R_v = 45\,\text{mm},\quad R_{c,\text{ext}} = 54{,}6\,\text{mm},\quad p_{\text{ext}} = 95{,}7\,\text{mm},\quad p_{\text{rep}} = 9{,}0\,\text{mm},\quad L_{\text{ext}} = 305\,\text{mm},\quad L_{\text{repli}} = 45\,\text{mm}}$$
et l'enveloppe fantôme repliée culmine à $R_{c,\text{rep}} = 93{,}6\,\text{mm}$.

**Critères d'un bon rendu.**
- Les deux états (étendu et replié) sont lisibles simultanément sans confusion.
- Les collerettes sont hachurées, la toile ne l'est pas.
- Aucune cote ne manque ; aucune cote n'est en double.
- La mention « crête maxi au repli » figure explicitement.

### Exercice 3 — Tableau comparatif des fiches 06 et 07

**Objectif pédagogique.** Savoir résumer un compromis de conception en trois lignes structurées. Chaque ligne doit opposer les deux fiches sur un critère précis, avec des valeurs numériques issues du chapitre, et non des impressions.

**Méthode.** On relit les fiches 06 et 07 pour en extraire : (i) la course et les distances entre brides, identiques par construction puisqu'il s'agit du même vérin V-260 ; (ii) la géométrie au repli (longueur, nombre de plis, pas, diamètre de crête) ; (iii) les contraintes de montage et de couture décrites dans le texte.

**Réponse modèle.**

| Critère | Fiche 06 | Fiche 07 |
|---|---|---|
| **Course** | $C = 260\,\text{mm}$, de $45\,\text{mm}$ à $305\,\text{mm}$ entre brides | $C = 260\,\text{mm}$, de $45\,\text{mm}$ à $305\,\text{mm}$ entre brides |
| **Repli** | $L_{\text{repli}} = 45\,\text{mm}$, $N=3$ plis de $p_{\text{rep}} = 9{,}0\,\text{mm}$, diamètre de crête $\approx 188\,\text{mm}$ | $L_{\text{repli}} = 45\,\text{mm}$, $N=5$ plis de $p_{\text{rep}} = 5{,}4\,\text{mm}$, diamètre de crête $\approx 150\,\text{mm}$ |
| **Difficulté de couture** | Faible : 3 bandes larges, peu de coutures, mais gonflement radial important | Plus élevée : 5 bandes, alternance $H/B/H/B/H$ à respecter, arrondi des vallées logé dans la marge |

**Commentaire pédagogique sur les trois lignes.**
- *Course* : c'est la ligne « invariante ». Les deux fiches répondent au même vérin V-260, donc la course et les distances entre brides sont strictement identiques. L'étudiant doit le mentionner explicitement pour montrer qu'il a compris que le nombre de plis ne change pas la course totale, seulement sa répartition.
- *Repli* : c'est la ligne « compromis ». On y lit le gain de compacité radiale ($188 \to 150\,\text{mm}$, soit $38\,\text{mm}$ de diamètre gagnés) au prix d'un pas plus fin ($9{,}0 \to 5{,}4\,\text{mm}$) et de deux plis supplémentaires. Les valeurs numériques doivent être présentes ; un « plus compact » sans chiffre ne suffit pas.
- *Difficulté de couture* : c'est la ligne « métier ». On y traduit la géométrie en gestes : nombre de bandes à couper, ordre d'alternance, traitement des vallées. C'est ici que la fiche 07 « paie » sa compacité.

**Ce qui distingue une bonne réponse.**
- Les trois lignes sont bien présentes et dans l'ordre demandé.
- Les valeurs numériques clés ($260$, $45 \to 305$, $3$ vs $5$, $9{,}0$ vs $5{,}4$, $188$ vs $150$) figurent toutes.
- La ligne « difficulté » ne se contente pas de « facile / difficile » : elle explique pourquoi (alternance, marges, arrondis).
- Aucune invention : pas de matériau, de marque ou d'outil qui ne soit dans le chapitre.

### Exercice 4 — Prompts image et négatif pour la fiche 07

**Objectif pédagogique.** Savoir traduire une fiche technique en une paire de prompts (positif et négatif) qui pilote une génération d'image sans trahir les données du chapitre. Le prompt positif décrit ce qu'il faut voir ; le prompt négatif interdit les dérives fréquentes des modèles de synthèse.

**Méthode.** On extrait de la fiche 07 tous les paramètres visuellement signifiants : type de vue, géométrie, cotes, matières, ambiance. On liste ensuite les artefacts courants que l'on veut éviter (références à des objets réels, styles hors sujet, détails anatomiques, textes illisibles).

**Réponse modèle — Prompt image (positif).**
> *Coupe axiale technique d'un fourreau textile plissé monté sur un vérin fictif, tige centrale de $30\,\text{mm}$, deux brides annulaires, cinq plis alternés oscillant entre rayon bas $46\,\text{mm}$ et rayon haut $75\,\text{mm}$, toile enduite de $1\,\text{mm}$, collerettes de $9\,\text{mm}$, cotations discrètes en millimètres, pas étendu $57{,}4\,\text{mm}$, pas replié $5{,}4\,\text{mm}$, éclairage d'atelier, style plan de patronage, net et pédagogique.*

**Réponse modèle — Prompt négatif.**
> *pas de soufflet automobile, pas de métal chromé, pas de plis tous identiques, pas de crête unique, pas de texte généré illisible, pas de logo, pas de marque, pas de perspective exagérée, pas de doigts, pas de promesse publicitaire, pas de déformation impossible de la toile.*

**Justification pédagogique, terme à terme.**

*Prompt positif :*
- « coupe axiale technique » : impose le type de vue (coupe, pas photo réaliste).
- « vérin fictif » : évite que le modèle n'aille chercher un vérin industriel réel.
- « cinq plis alternés oscillant entre $46$ et $75\,\text{mm}$ » : force l'alternance $H/B/H/B/H$ propre à la fiche 07, par opposition à la fiche 06 où tous les plis reviennent à $45\,\text{mm}$.
- « toile enduite de $1\,\text{mm}$ » : fixe l'épaisseur visible sur la coupe.
- « cotations discrètes en millimètres » : demande des annotations lisibles mais non envahissantes.
- « pas étendu $57{,}4\,\text{mm}$, pas replié $5{,}4\,\text{mm}$ » : ancre la géométrie dans les valeurs exactes du chapitre.
- « éclairage d'atelier, style plan de patronage » : oriente l'esthétique vers un document technique plutôt que vers un rendu marketing.

*Prompt négatif :*
- « pas de soufflet automobile » : empêche la contamination par les soufflets de cardan, visuellement proches mais géométriquement différents.
- « pas de métal chromé » : le fourreau est textile, pas métallique.
- « pas de plis tous identiques / pas de crête unique » : protège la spécificité alternée de la fiche 07.
- « pas de texte généré illisible » : les modèles produisent souvent des cotes fantaisistes ; on les exclut.
- « pas de logo / pas de marque » : règle générale de neutralité, cohérente avec l'interdiction d'inventer des références.
- « pas de perspective exagérée » : on veut une coupe orthogonale, pas une vue éclatée.
- « pas de doigts » : artefact fréquent des générateurs d'images.
- « pas de déformation impossible de la toile » : rappelle que la fibre ne s'étire pas de $260\,\text{mm}$, elle déplie une réserve.

**Critères d'une bonne réponse.**
- Les deux prompts sont présents et clairement distingués.
- Le prompt positif contient au moins : le type de vue, le nombre de plis ($5$), l'alternance des rayons ($46$ et $75\,\text{mm}$), les deux pas ($57{,}4$ et $5{,}4\,\text{mm}$), l'épaisseur ($1\,\text{mm}$) et le style.
- Le prompt négatif exclut au moins : les objets réels (soufflet automobile), les marques, les textes illisibles, les artefacts (doigts), la confusion avec la fiche 06 (plis identiques).
- Aucune référence réelle (marque, artiste, outil d'IA) n'est mentionnée, conformément aux règles du chapitre.

## Chapitre 6 — Compression et extension d'un pli de soufflet rond

### Exercice 1 — Superposition graphique

**Démarche attendue**

Cet exercice est expérimental et pratique : il ne faut **jamais inventer de mesures**. On décrit ici la démarche, les valeurs théoriques calculables, ce qu'on doit observer, et les erreurs fréquentes.

**1. Tracé à l'échelle 2:1**

Sur une feuille A3 paysage, on trace trois silhouettes superposées du pli en coupe méridienne, avec les conversions d'échelle suivantes (réel → papier) :

- $R_s = 52$ mm → 104 mm sur le papier
- $R_v = 30$ mm → 60 mm sur le papier
- $t_0 = 18$ mm → 36 mm sur le papier
- État extension : $h = 26$ mm → 52 mm sur le papier
- État compression : $h = 9$ mm → 18 mm sur le papier
- $\rho_s = 6{,}6$ mm → 13,2 mm sur le papier

**2. Valeurs théoriques des distances sommet-vallée**

Avant toute mesure au curvimètre, on calcule les distances droites (cordes) entre le sommet S et la vallée V pour chaque état. L'arc de flanc mesuré au curvimètre devra être **strictement supérieur** à ces cordes.

**État repos** ($h = 18$ mm) :
$$\text{Demi-hauteur} = t_0/2 = 9 \text{ mm}$$
$$\text{Corde S-V} = \sqrt{(R_s - R_v)^2 + (t_0/2)^2} = \sqrt{22^2 + 9^2} = \sqrt{484 + 81} = \sqrt{565} \approx 23{,}8 \text{ mm}$$
L'arc de flanc au repos doit donc être **supérieur à 23,8 mm**.

**État extension** ($h = 26$ mm) :
$$\text{Demi-hauteur} = 13 \text{ mm}$$
$$\text{Corde S-V} = \sqrt{22^2 + 13^2} = \sqrt{484 + 169} = \sqrt{653} \approx 25{,}6 \text{ mm}$$
L'arc de flanc en extension doit être **supérieur à 25,6 mm**.

**État compression maximale** ($h = 9$ mm, $\varepsilon_c = 0{,}50$) :
$$R_s(\varepsilon_c) = R_s(0) \times (1 + 0{,}15 \times 0{,}50) = 52 \times 1{,}075 = 55{,}9 \text{ mm}$$
$$\text{Demi-hauteur} = 4{,}5 \text{ mm}$$
$$\text{Corde S-V} = \sqrt{(55{,}9 - 30)^2 + 4{,}5^2} = \sqrt{25{,}9^2 + 4{,}5^2} = \sqrt{670{,}81 + 20{,}25} \approx \sqrt{691} \approx 26{,}3 \text{ mm}$$
L'arc de flanc en compression doit être **supérieur à 26,3 mm**.

**3. Calcul de l'allongement théorique**

La formule du chapitre donne :
$$\Delta L \approx r \cdot \Delta\theta$$
Avec les valeurs de l'exemple illustratif du chapitre ($r = 12$ mm, $\Delta\theta = 0{,}4$ rad) :
$$\Delta L = 12 \times 0{,}4 = 4{,}8 \text{ mm}$$

**Attention** : ces valeurs $r$ et $\Delta\theta$ proviennent de l'exemple illustratif du chapitre, pas de mesures spécifiques à la Fiche 08. Pour les obtenir, il faudrait les relever sur le tracé (rayon de courbure local au milieu du flanc, variation angulaire entre repos et compression).

**4. Comparaison avec la réserve de compression**

La Fiche 08 indique une réserve de compression de 5 mm. L'allongement calculé $\Delta L = 4{,}8$ mm représente 96 % de cette réserve. L'écart est de $5 - 4{,}8 = 0{,}2$ mm, soit **4 %**. Cet écart est acceptable mais **non nul** : il ne faut pas affirmer que l'accord est « exact ».

**5. Contradiction à signaler**

La formule $R_s(\varepsilon_c)$ prédit un gonflement radial de $55{,}9 - 52 = 3{,}9$ mm à $\varepsilon_c = 0{,}50$. Or la section « Figure à tracer » du chapitre annonce « 1 à 2 mm » pour ce même état. Cette incohérence doit être relevée : soit la formule surestime le gonflement, soit la figure sous-estime l'effet. En pratique, le gonflement dépend de la raideur circonférentielle du tissu (facteur 0,15 empirique).

**6. Correction du demi-angle au repos**

La Fiche 08 annonce $\alpha_0 = 50°$. Vérifions :
$$\tan(\alpha_0) = \frac{R_s - R_v}{t_0/2} = \frac{22}{9} \approx 2{,}444$$
$$\alpha_0 = \arctan(2{,}444) \approx 67{,}7°$$

La valeur $\alpha_0 = 50°$ est **incohérente** avec les dimensions de la Fiche 08. Elle correspondrait à un pli de hauteur $t_0 = 2 \times 22 / \tan(50°) \approx 36{,}9$ mm. La Fiche 08 doit donc être lue avec $\alpha_0 \approx 67{,}7°$.

**7. Mesure au curvimètre et sources d'erreur**

Lors de la mesure réelle, on s'attend à observer :
- Un arc au repos supérieur à 23,8 mm
- Un arc en extension supérieur à 25,6 mm
- Un arc en compression supérieur à 26,3 mm
- Un allongement $\Delta L$ entre repos et compression de l'ordre de 4 à 6 mm

Les écarts entre mesure et théorie proviennent de :
- L'épaisseur du trait de crayon
- L'étirement du fil souple lors du report sur la règle
- Le fait que le rayon $r$ n'est pas constant le long du flanc (il faut le lire au milieu du flanc, pas au congé du sommet)

Une tolérance d'écart de **8 %** est acceptable ; au-delà, c'est le tracé qu'il faut reprendre.

### Exercice 2 — Taux de compression et cloisonnement

**a) Calcul du taux de compression**

Le taux de compression est défini par :
$$\varepsilon_c = \frac{\delta}{t_0}$$
Avec $\delta = 9$ mm et $t_0 = 18$ mm :
$$\varepsilon_c = \frac{9}{18} = 0{,}50$$
Ce taux est **sans dimension**.

**b) Acceptabilité selon la limite de 0,60**

Le chapitre indique qu'on limite $\varepsilon_c$ à 0,55 ou 0,60 pour un soufflet textile à plis annulaires. Au-delà, les flancs entrent en contact et le pli ne peut plus se déplier sans « repli dur ».

Ici, $\varepsilon_c = 0{,}50 < 0{,}60$ : la course est **acceptable**.

Cependant, $\varepsilon_c = 0{,}50$ se situe dans une zone où les flancs commencent à se rapprocher. Le chapitre mentionne qu'à $\varepsilon_c$ élevé, le jeu entre deux flancs voisins tombe à environ 1,5 mm. Il ne faudrait pas ajouter 3 mm de course supplémentaire sans reprendre le patron, car on atteindrait $\varepsilon_c = 12/18 = 0{,}67$, ce qui dépasse la limite de 0,60.

**c) Proposition de cloisonnement**

**Attention** : l'énoncé demande une proposition. Le cloisonnement ci-dessous est une suggestion argumentée, **non issue d'essais spécifiques mentionnés dans le chapitre**.

**Proposition :**
- **Nombre de compartiments** : 4 compartiments radiaux, obtenus par 4 cloisons en ruban de polyester de 0,4 mm d'épaisseur, réparties tous les 90°.
- **Densité de mousse** : 25 kg/m³ (conforme à la Fiche 08).
- **Épaisseur avant compression** : 3 mm (conforme à la Fiche 08, collée côté intérieur au niveau de la vallée sur une largeur annulaire de 8 mm).

**Justification du nombre de compartiments :**
- Avec **2 compartiments** seulement, la mousse peut migrer circonférentiellement et former un bourrelet d'un seul côté de la vallée, ce qui déséquilibre le repli.
- Avec **8 compartiments**, les alvéoles deviennent trop étroites pour des diamètres de 60 à 200 mm, la mousse n'a plus la place de se déformer latéralement, et le rappel devient sec.
- **4 compartiments** est un compromis fréquent sur ces diamètres.

**Justification de la densité :**
La mousse polyéther de densité 25 kg/m³ est suffisamment souple pour se tasser sans créer un bloc dur. À $\varepsilon_c = 0{,}50$, la mousse subit un tassement important. Si la mousse était trop dense (par exemple > 35 kg/m³), elle serait plus raide et s'opposerait davantage au tassement, ce qui pourrait bloquer le repli et nuire à la reprise de forme.

**Objectif** : la vallée doit rester souple pour ne pas bloquer le repli. Le rembourrage local (mousse de densité 25 kg/m³, épaisseur 3 mm) vise à éviter le pincement à plat de la vallée en fin de compression, tout en permettant un rappel élastique suffisant.

### Exercice 3 — Renfort de flanc de la Fiche 08 — coupe méridienne

## Consignes de dessin

- Échelle **3:1** : 1 mm réel = 3 mm sur le papier.
- Vue : **coupe méridienne** (coupe par un plan contenant l'axe de la liaison).
- Seul le flanc est représenté en gros plan, entre son congé de sommet et son congé de vallée.

## Éléments à faire apparaître et à légender

### 1. Le flanc

- Tracer le flanc comme un arc de cercle de rayon $\rho_f$ reliant le sommet (S) à la vallée (V).
- Épaisseur du tissu principal : toile enduite 220 g/m² (non chiffrée sur le dessin, mais mentionnée en légende).

### 2. La ligne médiane du flanc

- Tracée en **pointillé fin**.
- Elle court du congé de sommet au congé de vallée, à mi-chemin des deux bords du flanc.
- C'est sur cette ligne que la bande de renfort est centrée.

### 3. La bande de renfort

- Largeur réelle : **14 mm**, soit **42 mm** sur le dessin à l'échelle 3:1.
- Largeur de recouvrement : **7 mm** de chaque côté de la ligne médiane (soit $7 \times 3 = 21$ mm papier de part et d'autre).
- Épaisseur : 0,6 mm (1,8 mm papier), à suggérer par un trait plus épais ou une hachure.
- **Marges de 3 mm** (9 mm papier) entre chaque extrémité de la bande et le début du congé correspondant :
  - 3 mm avant le sommet,
  - 3 mm avant la vallée.
- La bande **ne recouvre jamais** le sommet ni la vallée.

### 4. Les deux lignes de couture

- **Parallèles**, espacées de **12 mm** réels, soit **36 mm** papier.
- Placées symétriquement de part et d'autre de la ligne médiane, à $\pm 6$ mm réels ($\pm 18$ mm papier).
- Point droit de **3 mm** (à indiquer en légende, pas à dessiner à l'échelle).

### 5. L'arête de couture principale rabattue

- Représentée du côté du plateau fixe (préciser lequel sur le dessin).
- Couture rabattue double avec **surpiqûre à 2 mm du bord** (6 mm papier).
- Montrer le repli du tissu sur lui-même.

### 6. Sens de la trame du ruban de renfort

C'est le point technique le plus important du dessin :

- **La trame suit la génératrice du flanc** (sens méridien, c'est-à-dire de S vers V).
- **La chaîne suit la circonférence** (perpendiculaire au plan de coupe, sortant de la feuille).

**Pourquoi ?** C'est la trame qui encaisse l'allongement $\Delta L \approx r \cdot \Delta\theta$. Si la trame était circonférentielle, le ruban se comporterait comme un anneau élastique et n'apporterait presque aucune limitation de courbure : le renfort serait inefficace.

À annoter par une flèche « sens de trame » le long de la génératrice du flanc.

## Points de vigilance au montage (à mentionner en légende)

- Le ruban doit être **posé à plat, sans pré-tension** : un renfort pré-tendu impose sa propre courbure et le pli « choisit » son sens de repli avant le premier cycle.
- Les deux lignes de couture encadrent la ligne médiane et ne doivent pas chevaucher les congés.
- Le fil de couture est en polyester filé, titre 40, résistance $\geq 40$ N.

## Critères d'une bonne réponse

- Échelle 3:1 respectée (vérifier les cotes : 14 mm → 42 mm, 12 mm → 36 mm, 3 mm → 9 mm).
- Ligne médiane en pointillé, deux coutures parallèles, marges de 3 mm aux deux extrémités.
- Arête rabattue avec surpiqûre à 2 mm représentée.
- **Sens de trame explicitement indiqué** et justifié par la mécanique du renfort.
- Légende complète désignant chaque élément (sommet, vallée, flanc, ligne médiane, bande, coutures, arête).

### Exercice 4 — Prompt d'image (rédaction en anglais)

**Critères d'une bonne réponse :**
- Longueur : 120 à 180 mots
- Les quatre éléments imposés sont présents : soufflet rond à trois plis en tissu enduit gris clair, machine fictive à glissière verticale, pli central en compression avec flancs bombés et sommet gonflé, lumière rasante révélant coutures et bande de renfort, atelier sobre avec établi en bois et épingles de patronage
- Descriptif et technique
- Aucune référence à une marque existante, aucun nom d'artiste réel, aucun nom d'outil d'IA
- Vocabulaire technique pertinent

**Exemple de réponse modèle :**

> Technical product visualization, side-lit studio photograph of a fictional vertical linear slide mechanism: a round bellows with three annular folds in light grey polyurethane-coated fabric, mounted vertically on a plain steel shaft with a fixed base plate and a moving carriage above. The central fold is halfway through compression, its flanks bulging outward under radial stress, the crest slightly swollen by Poisson effect, the valley tucked close to the shaft with minimal radial clearance. Raking light from the left reveals the stitch lines along each seam, a 14 mm reinforced polyester web lying across the mid-flank, and a doubled fell seam on the far side. Clean wooden workbench in the background, six dressmaker pins and a torn paper pattern fragment beside the mechanism, a small brass caliper resting on the bench surface. No branding, no text, shallow depth of field, muted grey-brown palette, realistic textile weave visible, 85 mm lens, high detail.

**Comptage : 152 mots** (dans la plage 120-180).

**Vérification des éléments imposés :**
- ✓ Soufflet rond à trois plis en tissu enduit gris clair : « round bellows with three annular folds in light grey polyurethane-coated fabric »
- ✓ Machine fictive à glissière verticale : « fictional vertical linear slide mechanism », « plain steel shaft with a fixed base plate and a moving carriage above »
- ✓ Pli central en compression, flancs bombés, sommet gonflé : « central fold is halfway through compression, its flanks bulging outward under radial stress, the crest slightly swollen by Poisson effect »
- ✓ Lumière rasante révélant coutures et bande de renfort : « Raking light from the left reveals the stitch lines along each seam, a 14 mm reinforced polyester web lying across the mid-flank, and a doubled fell seam »
- ✓ Atelier sobre, établi en bois, épingles de patronage : « Clean wooden workbench in the background, six dressmaker pins and a torn paper pattern fragment beside the mechanism, a small brass caliper »
- ✓ Aucune marque, aucun artiste, aucun outil d'IA

**Remarque sur le vocabulaire :**
Le terme « slide » (glissière) est préférable à « actuator » (vérin/actuateur) pour traduire fidèlement « glissière verticale ». Le prompt reste descriptif et technique, sans promesse de performance ni référence à un catalogue.

## Chapitre 7 — Le soufflet rectangulaire : plis en cadre et coins critiques

### Exercice 1 — Développement d'une face

## Corrigé détaillé

### 1. Lecture de l'énoncé et données

On part d'une face de largeur utile $L = 120\,\text{mm}$ comportant $n = 2$ plis de profondeur $p = 30\,\text{mm}$ chacun. Trois types d'ajouts verticaux sont demandés :

- les **lignes de sommet (S)** et **de vallée (V)** qui structurent l'alternance du pli ;
- une **réserve de 4 mm par sommet** pour l'arrondi du pli ;
- des **marges de couture de 8 mm** sur les deux bords longitudinaux (haut et bas du rectangle développé).

### 2. Détermination du nombre de lignes S et V

Avec deux plis complets, l'alternance verticale, lue de haut en bas, est :

$$V \;–\; S \;–\; V \;–\; S \;–\; V$$

soit cinq lignes au total, dont **trois vallées** et **deux sommets**. Seuls les deux sommets internes (ceux qui séparent une vallée amont d'une vallée aval) reçoivent la réserve d'arrondi : la vallée extrême de chaque bord est absorbée par la marge de couture et ne reçoit pas de réserve supplémentaire.

On retient donc :

$$n_S = 2 \quad\text{sommets actifs recevant chacun } 4\,\text{mm.}$$

### 3. Calcul de la hauteur développée

On additionne quatre contributions verticales :

| Contribution | Valeur |
|---|---|
| Profondeur cumulée des plis | $2 \times (30 + 30) = 120\,\text{mm}$ |
| Réserves d'arrondi (2 sommets × 4 mm) | $2 \times 4 = 8\,\text{mm}$ |
| Marges de couture (2 bords × 8 mm) | $2 \times 8 = 16\,\text{mm}$ |

$$H_{\text{développée}} = 120 + 8 + 16 = 144\,\text{mm}.$$

La formule écrite dans l'énoncé, $2 \times (30+30) + 2 \times 4 + 2 \times 8$, conduit donc à **144 mm** et non 136 mm. Il y a une coquille dans le résultat affiché.

### 4. D'où peut venir la valeur erronée de 136 mm ?

Deux lectures alternatives plausibles de l'expression produisent 136 mm si l'un des trois termes est oublié :

- **Oubli des réserves d'arrondi** : $120 + 0 + 16 = 136\,\text{mm}$ ;
- **Oubli des marges de couture** : $120 + 8 + 0 = 128\,\text{mm}$ (ce qui ne donne pas 136) ;
- **Comptage d'un seul bord de couture** : $120 + 8 + 8 = 136\,\text{mm}$.

La première et la troisième lecture expliquent la valeur affichée. Dans les deux cas, l'erreur provient de l'omission d'un terme de la somme, et non d'une faute de calcul sur les termes conservés. Le corrigé retient l'application littérale et complète de la formule de l'énoncé, soit **$H = 144\,\text{mm}$**.

### 5. Largeur du rectangle développé

La largeur du rectangle est la largeur utile augmentée des deux marges de couture latérales :

$$W_{\text{développée}} = 120 + 2 \times 8 = 136\,\text{mm}.$$

### 6. Tracé attendu

Le rectangle final mesure donc $136\,\text{mm} \times 144\,\text{mm}$. Il comporte :

- **5 lignes horizontales** espacées de 30 mm entre les deux marges de couture, étiquetées alternativement $V$ et $S$ (en partant du haut : $V, S, V, S, V$) ;
- une **zone de 4 mm** matérialisée au droit de chaque ligne $S$ (hachurée ou cotée) ;
- une **bordure de 8 mm** tout autour, repérée par un fin pointillé.

### 7. Résultat final

$$\boxed{H_{\text{développée}} = 144\,\text{mm}, \quad W_{\text{développée}} = 136\,\text{mm}.}$$

L'énoncé contient une coquille sur la hauteur : la somme qu'il écrit vaut 144 mm, pas 136 mm.

### Exercice 2 — Comparaison des solutions de coin

## Objectif
Dessiner à l'échelle 2:1 les deux solutions de coin (gousset et pli diagonal) et identifier pour chacune le point faible et sa mitigation.

## Échelle 2:1 – cotes réelles → cotes dessin
| Paramètre | Réel | Dessin (×2) |
|---|---|---|
| **Gousset** – base | $15\ \text{mm}$ | $30\ \text{mm}$ |
| **Gousset** – hauteur | $21\ \text{mm}$ ($= 30 \times 0{,}7$) | $42\ \text{mm}$ |
| **Pli diagonal** – longueur | $42\ \text{mm}$ ($= 30 \times 1{,}4$) | $84\ \text{mm}$ |
| **Pli diagonal** – angle | $45°$ | $45°$ |

## Tracé – démarche attendue (exercice pratique, pas de mesure inventée)

### À gauche : gousset triangulaire (Fiche 09)
1. Tracer un angle droit représentant l'arête du coin (face longue × face courte).
2. À partir du sommet intérieur du cadre, tracer un **triangle isocèle** dont la base ($30\ \text{mm}$ dessin) coïncide avec l'arête du pli et dont le sommet pointe vers l'intérieur du cadre.
3. Hachurer le triangle pour signaler la zone rapportée.
4. Indiquer la couture sandwich sur les deux bords adjacents avec points d'arrêt de $5\ \text{mm}$ (soit $10\ \text{mm}$ dessin).

**Ce qu'on doit observer** : le gousset crée un volume en « coussin d'angle » qui absorbe la double flexion sans tirer sur les coutures voisines.

### À droite : pli diagonal continu (Fiche 10)
1. Tracer le même angle droit de cadre.
2. Depuis le sommet, tracer une **diagonale à 45°** de $84\ \text{mm}$ (dessin) vers l'intérieur.
3. Ajouter une micro-pince de $4\ \text{mm}$ dessin ($2\ \text{mm}$ réel) au sommet pour résorber l'excédent.
4. Marquer d'un point rouge le **sommet du pli**, zone critique.

**Ce qu'on doit observer** : aucun ajout de matière, mais une ligne nette de concentration de contrainte.

## Points faibles et mitigations

### Gousset triangulaire (Fiche 09)
- **Point faible principal** : la **surépaisseur locale** créée par le gousset et son rembourrage peut gêner le repli complet lorsque la course est longue (les plis successifs s'empilent et le coin devient trop rigide).
- **Mitigation** : amincir le rembourrage à $1{,}5\ \text{mm}$ au droit du gousset (contre $3\ \text{mm}$ en face courante) afin de conserver la souplesse du coin sans sacrifier la géométrie.

### Pli diagonal continu (Fiche 10)
- **Point faible principal** : la **concentration de contrainte au sommet du pli diagonal**, où la fissuration apparaît entre $60\,000$ et $90\,000$ cycles en essai accéléré.
- **Mitigation** : coller un **renfort adhésif circulaire de $8\ \text{mm}$ de diamètre** sur la face extérieure au sommet, ce qui prolonge la durée de vie d'environ 40 % sans altérer l'encombrement minimal du coin.

## Erreurs fréquentes à éviter
- Confondre la **base du gousset** ($p/2 = 15\ \text{mm}$) avec sa hauteur ($0{,}7p = 21\ \text{mm}$) — respecter le rapport $h/b = 1{,}4$.
- Oublier l'angle de $45°$ pour le pli diagonal : un angle différent rompt la symétrie biaxiale du coin.
- Dessiner le gousset pointant vers l'extérieur : le sommet du triangle doit **toujours** pointer vers l'intérieur du cadre.

### Exercice 4 — Prompt négatif commun

## Corrigé détaillé

### 1. Analyse de la consigne

Le prompt négatif doit :

- couvrir les **quatre exclusions** demandées : fabricant réel de soufflets ou de guidages linéaires, modèle commercial connu, référence à un brevet spécifique, marque de tissu technique ;
- rester **générique**, c'est-à-dire applicable indifféremment à la Fiche 09 (goussets) et à la Fiche 10 (pli d'angle continu) ;
- tenir en **une seule phrase négative** ;
- ne contenir **aucune virgule superflue**.

### 2. Choix de construction

Pour éviter la virgule d'énumération, on remplace la virgule par la conjonction *ni* répétée, qui porte naturellement la négation et énumère sans ponctuation interne. Le verbe *exclure* ou la tournure *ne faire apparaître* portent la négation globale.

### 3. Phrase modèle

> Ne faire apparaître aucun fabricant réel de soufflets ou de guidages linéaires ni aucun modèle commercial connu ni aucune référence à un brevet spécifique ni aucune marque de tissu technique.

### 4. Vérification des critères

| Critère | Vérification |
|---|---|
| Les quatre exclusions sont présentes | fabricant réel, modèle commercial, brevet, marque de tissu : oui |
| Applicabilité aux deux fiches | aucune mention propre à la Fiche 09 ou à la Fiche 10 : oui |
| Une seule phrase | un seul point final : oui |
| Négation portée | *Ne … aucun … ni … ni … ni* : oui |
| Pas de virgule | aucune virgule dans la phrase : oui |
| Pas de nom propre | aucun nom de marque, d'entreprise, de brevet, d'outil : oui |

### 5. Critères d'une bonne réponse (exercice ouvert)

Une réponse satisfaisante doit :

1. **Couvrir les quatre exclusions** sans en omettre et sans en ajouter d'autres (pas de dérive vers l'exclusion de noms d'artistes, d'outils numériques, ou de procédés non demandés).
2. **Rester générique** : aucune allusion à la géométrie particulière du gousset (Fiche 09) ni au pli diagonal (Fiche 10).
3. **Être formulée négativement** (interdiction, exclusion) et non positivement (liste de ce qui est autorisé).
4. **Tenir en une phrase unique**, ce qui impose de recourir à la coordination (*ni*, *ou*, *ainsi que*) plutôt qu'à la juxtaposition par virgules.
5. **Éviter toute virgule superflue**, c'est-à-dire toute virgule qui ne serait pas grammaticalement obligatoire. L'absence totale de virgule est la solution la plus sûre.
6. **Ne contenir aucun nom propre** réel, qu'il s'agisse d'une entreprise, d'un modèle, d'un brevet déposé ou d'une marque.

### 6. Variante acceptable

Une variante équivalente, également sans virgule, peut utiliser l'infinitif d'instruction :

> Exclure tout fabricant réel de soufflets ou de guidages linéaires ainsi que tout modèle commercial connu et toute référence à un brevet spécifique et toute marque de tissu technique.

Les deux formulations sont recevables ; la première, par la répétition de *ni*, marque plus nettement le caractère cumulatif des exclusions.

## Chapitre 8 — Nombre de plis, course utile et longueur repliée

### Exercice 1 — Dimensionnement à deux nombres de plis pour C = 400 mm et h = 50 mm

**Données communes** (chapitre 8) : $t = 1{,}2\;\text{mm}$, $j = 0{,}8\;\text{mm}$ donc $a = 2t + j = 3{,}2\;\text{mm}$, $m = 8\;\text{mm}$, $L_c = 28\;\text{mm}$, $r_c = 6\;\text{mm}$, $h = 50\;\text{mm}$, $C = 400\;\text{mm}$.

**Étape 1 — Pas moyen requis.** On réarrange le budget de course $C = \sum(p_i - a - m)$ en $\bar{p}_{\text{req}} = \dfrac{C}{n} + a + m = \dfrac{400}{n} + 11{,}2\;\text{mm}$.

**Étape 2 — Proposition A ($n = 4$).**
- $\bar{p} = 400/4 + 11{,}2 = 111{,}2\;\text{mm}$
- Angle de flanc $\alpha = \arctan\!\left(\dfrac{2h}{p}\right) = \arctan\!\left(\dfrac{100}{111{,}2}\right) \approx 42{,}0°$
- $L_0 = L_c + n\,a + r_c = 28 + 4 \times 3{,}2 + 6 = 46{,}8\;\text{mm}$
- $L_1 = L_0 + C = 46{,}8 + 400 = 446{,}8\;\text{mm}$
- Taux $\tau = 400 / 446{,}8 \approx 89{,}5\;\%$

**Étape 3 — Proposition B ($n = 5$).**
- $\bar{p} = 400/5 + 11{,}2 = 91{,}2\;\text{mm}$
- $\alpha = \arctan\!\left(\dfrac{100}{91{,}2}\right) \approx 47{,}7°$
- $L_0 = 28 + 5 \times 3{,}2 + 6 = 50{,}0\;\text{mm}$
- $L_1 = 50 + 400 = 450{,}0\;\text{mm}$
- Taux $\tau = 400 / 450 \approx 88{,}9\;\%$

**Comparaison en cinq lignes.**
1. A gagne $3{,}2\;\text{mm}$ d'encombrement replié ($46{,}8$ contre $50\;\text{mm}$), décisif si le carter est serré en position fermée.
2. A impose $111{,}2 - 3{,}2 - 8 = 100\;\text{mm}$ de course utile par dent contre $80\;\text{mm}$ pour B : flexion au sommet plus sévère, rayon de pli critique.
3. B ajoute une crête donc une couture et un point d'étanchéité de plus, ce qui pénalise l'étanchéité en ambiance propre mais tolère mieux la salissure.
4. Le taux $\tau$ ne varie que de $0{,}6$ point : il ne décide pas du choix.
5. **Choix** : B pour service salissant ou cycle long ; A si l'enveloppe fermée est la contrainte dominante.

### Exercice 2 — Longueurs repliée, en extension et contrôle de cohérence de la fiche 11

**Données de la fiche 11** : $n = 5$, $a = 3{,}2\;\text{mm}$, $m_i = 8\;\text{mm}$ (uniforme avant correction), $L_c = 28\;\text{mm}$, $r_c = 6\;\text{mm}$, $C = 400\;\text{mm}$, $\sum p_i = 456\;\text{mm}$.

**1. Longueur repliée $L_0$.**
$$L_0 = L_c + \sum a_i + r_c = 28 + 5 \times 3{,}2 + 6 = 28 + 16 + 6 = 50\;\text{mm}$$
C'est la distance entre plans de référence des collerettes à la butée comprimée.

**2. Longueur en extension utile $L_1$.**
$$L_1 = L_0 + C = 50 + 400 = 450\;\text{mm}$$
C'est la distance entre collerettes à la butée de service.

**3. Longueur géométrique maximale $L_g$.**
$$L_g = L_c + \sum p_i + r_c = 28 + 456 + 6 = 490\;\text{mm}$$

**4. Vérification de cohérence.** La relation du chapitre impose :
$$L_g - L_1 = \sum m_i$$
Or $\sum m_i = 5 \times 8 = 40\;\text{mm}$ et $L_g - L_1 = 490 - 450 = 40\;\text{mm}$. **L'égalité est satisfaite** : aucune marge n'a été comptée deux fois ni oubliée. Le budget de course est cohérent et la fiche peut être signée.

**Vérification complémentaire du budget de course :** $C = \sum p_i - \sum a_i - \sum m_i = 456 - 16 - 40 = 400\;\text{mm}$, ce qui retombe exactement sur la course demandée.

### Exercice 3 — Annotation de la règle graduée avec les quatre cotes axiales

**Principe.** La règle de la figure porte déjà les repères numériques $0$, $50$, $450$ et $490\;\text{mm}$. On ajoute quatre flèches cotées, deux au-dessus de la bande et deux en dessous, pour éviter les superpositions.

**Flèches à tracer (dans l'ordre recommandé) :**

- **$L_0$ (longueur repliée)** : flèche horizontale de $0$ à $50\;\text{mm}$, au-dessus de la bande, trait fin, étiquette « $L_0 = 50$ ».
- **$C$ (course utile)** : flèche de $50$ à $450\;\text{mm}$, au-dessus également, trait fort (cote fonctionnelle principale), étiquette « $C = 400$ ». Elle part de la butée comprimée et s'arrête à la butée de service.
- **$L_1$ (longueur en extension utile)** : flèche de $0$ à $450\;\text{mm}$, placée **en dessous** de la bande pour ne pas chevaucher $C$, trait moyen, étiquette « $L_1 = 450$ ». On vérifie graphiquement que $L_1 = L_0 + C$.
- **$\sum m_i$ (réserve de traction cumulée)** : flèche de $450$ à $490\;\text{mm}$, en dessous, hachurée ou coloriée en rouge, étiquette « $\sum m_i = 40$ ». Elle ne doit **jamais** être confondue avec $C$ : elle se situe au-delà de la butée de service et appartient à la zone « interdite en service ».

**Règles de lecture à inscrire en légende.**
1. Les trois longueurs axiales $L_0$, $C$, $L_1$ partagent la même origine (plan de référence de la collerette fixe).
2. $L_1 = L_0 + C$ se lit par juxtaposition des deux flèches supérieures.
3. $\sum m_i$ est la seule cote qui ne part pas de $0$ : elle relie la butée de service à la butée géométrique.
4. $L_g = L_1 + \sum m_i = 490\;\text{mm}$ correspond à l'extrémité droite totale de la règle ; on peut l'ajouter en flèche globale tout en haut, en trait très fin, pour rappeler l'ouverture maximale avant traction des flancs.

**Critère d'une bonne annotation** : aucune flèche ne chevauche une autre, chaque cote porte son symbole et son unité, et la zone $[450;\,490]$ est visuellement distincte (hachure ou couleur) pour signaler l'interdit de service.

### Exercice 4 — Essai de réception du soufflet de la fiche 11 : cinq vérifications

**Corrigé de l'exercice 4 — cinq points de vérification par essai du soufflet de la fiche 11**

**Nature de l'exercice.** Il s'agit d'un exercice de rédaction pratique : on demande une liste de vérifications à effectuer au montage ou sur banc, en *cinq lignes exactement*. Le chapitre ne fournit **aucune durée d'essai, aucun nombre de cycles et aucune tolérance d'assemblage chiffrée** : la réponse ne doit donc jamais inventer de telles valeurs. En revanche, toutes les cotes de la fiche 11 sont disponibles et servent de valeurs théoriques de contrôle.

**Valeurs théoriques calculables (fiche 11).** Données : $C = 400$ mm, $h = 50$ mm, $t = 1{,}2$ mm, $j = 0{,}8$ mm donc $a = 2t + j = 3{,}2$ mm, $m_i = 8$ mm, $L_c = 28$ mm, $r_c = 6$ mm, $n = 5$.

- $\sum a_i = 5 \times 3{,}2 = 16$ mm ; $\sum m_i = 5 \times 8 = 40$ mm ; $\sum p_i = 456$ mm ;
- $L_0 = L_c + \sum a_i + r_c = 28 + 16 + 6 = 50$ mm ;
- $L_1 = L_0 + C = 50 + 400 = 450$ mm ;
- $L_g = L_c + \sum p_i + r_c = 28 + 456 + 6 = 490$ mm, et $L_g - L_1 = 490 - 450 = 40$ mm $= \sum m_i$ (contrôle de cohérence) ;
- limite de service sur la règle : $C + \sum m_i = 400 + 40 = 440$ mm, qui vaut aussi $L_g - L_0 = 490 - 50 = 440$ mm ;
- taux : $\tau = C/L_1 = 400/450 = 88{,}9\,\%$, empilement $L_0/L_1 = 11{,}1\,\%$ ;
- repères de pas cumulés : $100$ ; $196$ ; $288$ ; $376$ ; $456$ mm.

**Réponse modèle (exactement cinq lignes).**

1. Mesurer la course entre les plans de référence des brides et vérifier que la butée de service intervient bien dans la fenêtre de réglage prévue autour de $C = 400$ mm, la peau ne devant jamais suivre la course mécanique à ne jamais atteindre.
2. Relever $L_0$ à la butée comprimée et contrôler $L_0 = L_c + \sum a_i + r_c = 28 + 16 + 6 = 50$ mm, puis $L_1 = L_0 + C = 450$ mm et $L_g - L_1 = \sum m_i = 40$ mm.
3. Vérifier sur la règle graduée que la limite de service est $C = 400$ mm et que la limite géométrique interdite en service est $C + \sum m_i = 440$ mm $= L_g - L_0$ ; l'index mobile doit afficher 0 à la butée comprimée et 400 en fin de course utile.
4. Observer les cinq plis en fin de course : flancs encore légèrement arqués grâce à la marge $m_i = 8$ mm (jamais droits), aucun pli inversé ni écrasé à la butée comprimée — en particulier P1 et P5 contre les collerettes — et diamètre extérieur contrôlé à l'état replié puis à l'état étendu.
5. Relever l'effort axial maximal en fin de course et vérifier qu'il reste constant d'un cycle à l'autre, puis inspecter crêtes, coutures et encre de la règle (fissure, décollement, couture desserrée) ; le taux $\tau = C/L_1 = 400/450 = 88{,}9\,\%$ se déduit des longueurs mesurées.

**Justification des cinq points.**

1. *La course est une plage, pas un point.* Le chapitre demande de toujours obtenir la course nominale à utiliser et la course mécanique à ne jamais atteindre : si la butée de service tombe trop tôt, on bloque la machine avant la fin de course ; si elle est trop tardive, on gaspille du textile et on augmente la saillie nécessaire. La valeur de la fenêtre de réglage doit être spécifiée sur le plan (le chapitre recommande un intervalle, jamais une cote unique sans tolérance) : l'extrait fourni n'en donne pas la valeur chiffrée, on reste donc qualitatif.
2. *Les longueurs sont les seules grandeurs réellement mesurables.* $L_0$ se lit à la butée comprimée, $L_1$ à la butée de service. La soustraction $L_g - L_1 = \sum m_i = 40$ mm est le contrôle arithmétique imposé par le chapitre : si elle échoue, une marge a été comptée deux fois ou oubliée, et il ne faut tracer aucun repère avant correction.
3. *La règle rend la limite visible.* L'index se règle une fois monté : 0 à la butée comprimée, 400 en fin de course. Un affichage de 396 signale que la marge d'extrémité a été consommée ; un affichage de 404 signifie un réglage de butée trop permissif qui fait fondre la réserve de traction. Le repère 440 $= C + \sum m_i = 400 + 40$ mm est la butée géométrique, interdite en service : le confondre avec 400 laisserait tirer les $\sum m_i = 40$ mm de réserve, c'est-à-dire redresser les flancs et mettre la peau en traction.
4. *Les flancs et le diamètre contrôlent la géométrie réelle.* La marge $m_i$ existe précisément pour garder les flancs légèrement arqués en fin de course ; des flancs droits signifient que la réserve est consommée. P1 et P5, contre les collerettes, sont les plus sollicités. Le diamètre extérieur, mesuré replié puis étendu, vérifie le jeu radial : un manchon trop serré écrase la saillie $h = 50$ mm et réduit le pas réel, un manchon trop lâche laisse le pli se déformer en selle.
5. *Effort et état après essai.* La stabilité de l'effort d'un cycle à l'autre révèle un blocage naissant ou une dérive d'empilement ; l'inspection des crêtes, des coutures et de l'encre de la règle détecte fissure, décollement ou couture desserrée. Enfin, $\tau$ n'est pas mesuré tel quel : il se calcule à partir de $C$ et $L_1$ relevés — d'où l'importance de bien distinguer $\tau = C/L_1 = 88{,}9\,\%$ du rapport inverse $L_0/L_1 = 11{,}1\,\%$ que certains ateliers appellent aussi « taux de compression ».

**Erreurs fréquentes (dont celles de la première version).**

- Présenter comme issues du chapitre des mesures qui n'y figurent pas : tolérance de $\pm 0{,}4$ mm par pli, fenêtre $400 \pm 2$ mm qui en découlerait, durée d'essai de dix allers-retours ou cent cycles. L'extrait ne permet pas de les établir ; on décrit la démarche, pas des chiffres inventés.
- Confondre le repère 440 mm ($C + \sum m_i = L_g - L_0$, limite géométrique, interdit en service) avec $C = 400$ mm (limite de service) ou avec $L_1 = 450$ mm.
- Donner « 450 mm » sans indice : sur l'axe c'est $L_1$, sur la table de coupe c'est $L_{dev} \approx 725$ mm ; les confondre coûterait 275 mm de textile.
- Prendre les bords visibles du textile comme plans de référence : un décalage d'origine de 14 mm ne change pas $C$ mais décale $L_0$, $L_1$ et tous les repères de la règle.
- Annoncer $\tau$ comme un critère de choix entre 4, 5 et 6 plis : il varie de moins d'un point (89,5 % ; 88,9 % ; 88,3 %), ce n'est pas lui qui décide.

**Critères d'une bonne réponse.**

- Exactement cinq points, rédigés à l'impératif, chacun rattaché à une grandeur mesurable ou observable.
- Uniquement des valeurs de la fiche 11 et du chapitre : 400, 50, 450, 490, 440, 40, 88,9 %, index 0 et 400, signaux 396 et 404, pas cumulés 100/196/288/376/456 — aucune durée, aucun nombre de cycles, aucune tolérance non fournie.
- Distinction explicite entre limite de service (0 à 400) et limite géométrique (440), et entre longueurs axiales et longueur développée.
- Au moins un contrôle de cohérence arithmétique ($L_g - L_1 = \sum m_i$) et un contrôle de la géométrie réelle (flancs arqués, diamètre extérieur).
- Ton pratique : ce que l'on mesure, où, à quel moment, et ce que signifie un écart.

## Chapitre 11 — Rembourrage de fin de course de glissière

### Exercice 1 — Tassement

## Exercice 1 — Tassement

### Rappel des notations du chapitre

- $t_0$ : épaisseur libre de la butée, mesurée sous la pression de référence $0{,}5\ \mathrm{kPa}$.
- $\delta$ : enfoncement consommé.
- $\varepsilon_c = \delta / t_0$ : tassement de structure (sans unité).
- $\varepsilon_d$ : tassement auquel commence la branche de densification, mesuré sur coupon.
- Marge de dimensionnement : $\varepsilon_c \le \varepsilon_d - 0{,}10$, soit $t_0 \ge \delta / (\varepsilon_d - 0{,}10)$.

---

### 1. Butée neuve : $t_0 = 25\ \mathrm{mm}$, $\delta = 8\ \mathrm{mm}$

**Étape 1 — Calculer $\varepsilon_c$ :**

$$
\varepsilon_c = \frac{\delta}{t_0} = \frac{8}{25} = 0{,}32
$$

Soit **32 % de tassement**. C'est le même chiffre que l'exemple d'atelier du chapitre.

**Étape 2 — Épaisseur restante :**

$$
\text{épaisseur restante} = t_0 - \delta = 25 - 8 = 17\ \mathrm{mm}
$$

Il reste **17 mm de matière** sous la face de contact.

**Étape 3 — Marge disponible avant densification ($\varepsilon_d = 0{,}65$) :**

Seuil admissible de tassement :

$$
\varepsilon_{\text{max}} = \varepsilon_d - 0{,}10 = 0{,}65 - 0{,}10 = 0{,}55
$$

Épaisseur minimale requise :

$$
t_{0,\min} = \frac{\delta}{\varepsilon_{\text{max}}} = \frac{8}{0{,}55} \approx 14{,}5\ \mathrm{mm}
$$

Marge en tassement :

$$
\Delta\varepsilon = \varepsilon_{\text{max}} - \varepsilon_c = 0{,}55 - 0{,}32 = 0{,}23
$$

Marge en épaisseur (par rapport au minimum) :

$$
\Delta t = t_0 - t_{0,\min} = 25 - 14{,}5 = 10{,}5\ \mathrm{mm}
$$

**Conclusion neuve :** $\varepsilon_c = 0{,}32 < 0{,}55$ : la condition $\varepsilon_c \le \varepsilon_d - 0{,}10$ est **largement satisfaite**. La butée de 25 mm travaille dans le plateau, loin de la densification.

---

### 2. Butée vieillie : $t_0 = 21\ \mathrm{mm}$, même $\delta = 8\ \mathrm{mm}$

**Étape 1 — Nouveau $\varepsilon_c$ :**

$$
\varepsilon_c = \frac{8}{21} \approx 0{,}381
$$

Soit environ **38 % de tassement** (contre 32 % neuf).

**Étape 2 — Épaisseur restante :**

$$
21 - 8 = 13\ \mathrm{mm}
$$

**Étape 3 — Marge :**

$$
\Delta\varepsilon = 0{,}55 - 0{,}381 \approx 0{,}169
$$

La condition reste encore respectée ($0{,}381 < 0{,}55$), mais la marge a **foncé de 0,23 à environ 0,17** : elle a perdu près d'un tiers.

**Étape 4 — Quand devient-ce critique ?**

Le seuil exact où l'on passe en densification prématurée est $\varepsilon_c = \varepsilon_d - 0{,}10 = 0{,}55$, soit :

$$
t_{0,\text{critique}} = \frac{8}{0{,}55} \approx 14{,}5\ \mathrm{mm}
$$

Si le vieillissement fait tomber $t_0$ en dessous de 14,5 mm, la butée **talonne** : densification précoce, raideur qui s'envole, choc métal contre métal — exactement ce que le chapitre redoute.

---

### 3. Conclusion : intérêt du passeport de patronage

1. **Deux butées « identiques » au dessin ne sont plus identiques après cycles** : la même consigne de $\delta$ produit un $\varepsilon_c$ différent selon l'état de $t_0$.
2. **Sans $t_0$ consigné, le $\varepsilon_c$ calculé n'a plus de sens** : deux opérateurs, deux mesures, deux interprétations — le chapitre insiste déjà sur la convention de pression de référence pour la même raison.
3. **Le passeport permet de recalculer la marge** $\varepsilon_d - 0{,}10 - \varepsilon_c$ après chaque série de cycles et de décider objectivement : continuer, recharger, ou remplacer la butée (pièce d'usure, démontable).
4. **Ordre de grandeur à retenir** : une perte de 4 mm sur $t_0$ (25 → 21 mm) fait passer $\varepsilon_c$ de 0,32 à 0,38 ; c'est modéré, mais cela montre la tendance — et le seuil dur est à $t_0 \approx 14{,}5\ \mathrm{mm}$ pour $\delta = 8\ \mathrm{mm}$.

**Réponses finales :**

- Neuve : $\varepsilon_c = 0{,}32$ ; restant $= 17\ \mathrm{mm}$ ; marge $= 0{,}23$ (ou $t_{0,\min} \approx 14{,}5\ \mathrm{mm}$, soit 10,5 mm d'épaisseur de sécurité).
- Vieillie : $\varepsilon_c \approx 0{,}38$ ; restant $= 13\ \mathrm{mm}$ ; marge $\approx 0{,}17$.
- Passeport : indispensable pour suivre $t_0$, recalculer $\varepsilon_c$ et anticiper le talonnage.

### Exercice 2 — Trois phases

## Exercice 2 — Trois phases (fiche 15)

Cet exercice est un **exercice de tracé** : on ne peut pas dessiner ici, mais on donne le cahier des charges complet de la planche, les cotes exactes tirées de la fiche 15, et les points de contrôle qui font qu'une copie est juste ou fausse.

---

### 1. Données à reprendre telles quelles (fiche 15)

| Élément | Valeur |
|---|---|
| Tige | $\varnothing\ 20\ \mathrm{mm}$ |
| Alésage de la peau | $\varnothing\ 26\ \mathrm{mm}$ |
| **Jeu radial** | $(26 - 20)/2 = 3\ \mathrm{mm}$ |
| Couronne $\varnothing$ extérieur | $76\ \mathrm{mm}$ |
| Largeur radiale | $25\ \mathrm{mm}$ |
| Circonférence moyenne | $\approx 160\ \mathrm{mm}$ |
| Semelle | $5\ \mathrm{mm}$ |
| Étages | 2 étages de 4 fuseaux, décalés de $45^\circ$ |
| Flèche $f$ | $10\ \mathrm{mm}$ (tolérance $\pm 1\ \mathrm{mm}$ sur gabarit) |
| Corde $b$ | $40\ \mathrm{mm}$ |
| **Épaisseur libre $t_0$** | $5 + 10 + 10 = 25\ \mathrm{mm}$ |
| Enfoncement visé $\delta$ | $8\ \mathrm{mm}$ |

Vérification de $t_0$ : semelle (5) + flèche étage 1 (10) + flèche étage 2 (10) $= 25\ \mathrm{mm}$. Cohérent.

Vérification du jeu radial : la tige $\varnothing\ 20$ passe dans l'alésage $\varnothing\ 26$ ; le jeu radial vaut bien $3\ \mathrm{mm}$ de chaque côté. Sur axe horizontal, la tige peut fléchir : **ce jeu doit rester intact en phase C**, la butée ne servant jamais de palier.

---

### 2. Convention de hachures (identique dans les trois vues)

Comme demandé dans la section « Figure à tracer » du chapitre :

- **Hachures serrées** : âme dense (côté semelle / âme mousse $35\ \mathrm{kg/m^3}$).
- **Hachures croisées** : ouate de plateau (étage de semelle, nappes 200 g/m²).
- **Pointillé léger** : nappe de contact (nappes 100 g/m² croisées à $90^\circ$).
- **Blanc réservé** : vides d'air / évents.
- Les trois vues s'alignent sur **la même ligne de semelle**.

---

### 3. Phase A — Repos

**État :** mobile à quelques millimètres de la butée, rien n'est en contact.

**À coter :**

- $t_0 = 25\ \mathrm{mm}$ (épaisseur libre totale, semelle + deux flèches).
- $f = 10\ \mathrm{mm}$ (flèche de chaque fuseau), $b = 40\ \mathrm{mm}$ (corde, brides sur la semelle).
- Jeu radial $= 3\ \mathrm{mm}$ (coter le diamètre tige 20 et l'alésage 26).
- Vides d'air : blancs réservés entre fuseaux et sous les évents (4 œillets $\varnothing\ 3\ \mathrm{mm}$ en périphérie de semelle).

**Flèches de sens :** flèche de montage (sens de l'axe du vérin), position des évents.

**Direction de coucher (à indiquer même au repos, par des flèches fantômes ou une légende) :**

- Les deux étages sont décalés de $45^\circ$ (quinconce).
- Les fuseaux se couchent **vers la périphérie** (vers $\varnothing\ 76\ \mathrm{mm}$), **jamais vers l'alésage** (vers $\varnothing\ 26\ \mathrm{mm}$).
- Sur une coupe longitudinale passant par l'axe : les fuseaux du plan de coupe montrent leurs flèches vers l'extérieur ; les fuseaux hors plan sont représentés en pointillé ou par la mention « décalés $45^\circ$ ».

---

### 4. Phase B — Contact ($\delta_1 \approx 1\ \mathrm{mm}$)

**État :** le mobile affleure ; première touche marquée par une **étoile**.

**Ce que l'on montre :**

- Enfoncement $\delta_1$ « de l'ordre du millimètre » : $\delta_1 \sim 1\ \mathrm{mm}$, donc $\varepsilon_{c,1} \approx 1/25 = 0{,}04$ (4 %) — encore loin de la densification.
- L'empreinte est **ponctuelle** : seuls les sommets des fuseaux (crêtes) et les reliefs de la peau de garde touchent. Le premier étage seul commence à travailler.
- Les flèches fines d'**amorçage du coucher** partent des sommets, orientées **vers la périphérie**, pour chaque étage.

**Erreur fréquente :** représenter l'empreinte déjà pleine largeur en phase B — c'est faux, le contact n'est encore que ponctuel.

---

### 5. Phase C — Compression ($\delta = 8\ \mathrm{mm}$)

**État :** mobile enfoncé de la course visée.

**À coter et écrire :**

- Enfoncement : $\delta = 8\ \mathrm{mm}$.
- Épaisseur restante : $t_0 - \delta = 25 - 8 = 17\ \mathrm{mm}$.
- À côté : $\varepsilon_c = \delta / t_0 = 8/25 = 0{,}32$.
- Jeu radial toujours **préservé** (3 mm intacts) : le dessin doit montrer la tige centrée, sans contact avec l'alésage.

**Ce que l'on montre :**

- Fuseaux **couchés** vers la périphérie (flèches de phase B devenues état réel).
- Empreinte **élargie** (le contact n'est plus ponctuel).
- Cloisons en chicane (même si la fiche 15 ne détaille pas le cloisonnement comme la 16, les nervures restent hors de la ligne de contact principale).
- En **trait interrompu fantôme** : la zone de densification que l'on cherche à ne pas atteindre (le dessin doit signaler que $\varepsilon_c = 0{,}32$ reste sous $\varepsilon_d - 0{,}10$).

**Vérification demandée — aucun fuseau vers l'alésage :**

- Sur coupe, les flèches de coucher des 4 fuseaux du plan de coupe pointent toutes vers $\varnothing\ 76\ \mathrm{mm}$.
- Les 4 fuseaux décalés de $45^\circ$ sont hors plan : ils ne peuvent pas converger vers l'axe dans cette coupe — le décalage en quinconce garantit qu'aucun ne se couche vers l'alésage dans le plan utile.
- Critique de conformité : **si une flèche de coucher croise le rayon vers l'alésage, la copie est fausse.**

---

### 6. Liste de contrôle de la planche

1. Trois vues alignées sur la même ligne de semelle (même origine verticale).
2. Mêmes hachures dans les trois phases (pas de convention qui change).
3. Cotes présentes : $t_0 = 25$, $\delta = 8$ (et $\delta_1 \sim 1$ en B), $f = 10$, $b = 40$, jeu radial $3$ (ou $\varnothing 20 / \varnothing 26$).
4. Écriture $\varepsilon_c = 0{,}32$ et épaisseur restante $17\ \mathrm{mm}$ en phase C.
5. Étoile de première touche en phase B, empreinte ponctuelle.
6. Toutes les flèches de coucher vers la périphérie ; **zéro** direction vers l'alésage.
7. Zone de densification en trait fantôme interrompu ; jeu radial préservé en phase C.
8. Mention des évents et du sens de montage en phase A.

**Réponse finale :** la planche juste est celle qui montre, sans ambiguïté, $t_0 = 25\ \mathrm{mm}$ au repos, un contact ponctuel vers $\delta_1 \sim 1\ \mathrm{mm}$, puis $\delta = 8\ \mathrm{mm}$ avec $\varepsilon_c = 0{,}32$, 17 mm restants, un jeu radial de 3 mm intact, et des fuseaux qui se couchent tous vers la périphérie.

### Exercice 3 — Points à vérifier par essai

## Exercice 3 — Points à vérifier par essai (fiche 16)

Rédaction de la liste de contrôle en **quatre rubriques**. Contrainte : **aucune promesse** (ni énergie absorbée, ni durée de vie, ni niveau sonore garanti) — uniquement des **observations**, des **moyens de mesure**, des **moments d'inspection** et des **seuils de décision**.

Les valeurs de la fiche 16 servent de références de calcul, pas d'engagements : $m = 3\ \mathrm{kg}$, $v = 0{,}4\ \mathrm{m/s}$, $E = 0{,}24\ \mathrm{J}$, $F_{\text{moy}} = 30\ \mathrm{N}$, crête visée $\sim 50\ \mathrm{N}$ ($\eta \approx 0{,}6$), empreinte $2{,}4 \times 10^{-3}\ \mathrm{m^2}$, $\delta = 8\ \mathrm{mm}$, $t_0 = 30\ \mathrm{mm}$, $\varepsilon_c \approx 0{,}27$.

---

### Rubrique 1 — Rebond

| Élément | Contenu |
|---|---|
| **Ce que l'on observe** | La vitesse de retour du chariot après contact ; d'où la fraction d'énergie restituée. |
| **Comment on le mesure** | Mesurer la vitesse de retour $v_r$ du chariot juste après la fin du contact (même méthode de mesure que la vitesse d'arrivée $v = 0{,}4\ \mathrm{m/s}$). Fraction d'énergie restituée : $f_r = (v_r / v)^2$ (même masse de part et d'autre). À défaut de capteur, comparer la hauteur ou la course de retour. |
| **Quand on l'inspecte** | Dès la première série d'essais, puis après chaque série de cycles (le rembourrage se tasse, la porosité effective évolue). |
| **Seuil déclenchant une reprise de patron** | Si $f_r$ est trop élevé (le chariot renvoyé dans la zone de travail) : **reprendre la porosité des évents** — les évents sont trop étanches ou insuffisants selon le cas, la restitution élastique domine sur l'hystérésis. Décision : ajuster les évents, puis **relancer l'essai** ; ne pas conclure sur l'absence de rebond tant que $f_r$ n'est pas mesuré. |

---

### Rubrique 2 — Bruit

| Élément | Contenu |
|---|---|
| **Ce que l'on observe** | Le bruit de l'effondrement ; en particulier un **claquement unique**, qui signale des plis **trop semblables** s'effondrant simultanément. |
| **Comment on l'écoute** | Écoute à l'oreille pendant l'essai, consignée (présence/absence de claquement unique, nombre de claquements, caractère continu ou saccadé). Comparer avec le même essai sur coupon si possible. Pas de promesse de niveau sonore : on note un **fait acoustique**, pas un dB garanti. |
| **Quand on l'inspecte** | Pendant chaque impact, puis immédiatement après la série ; l'oreille juge le **type** de bruit, pas son intensité normalisée. |
| **Seuil déclenchant une reprise de patron** | Un **claquement unique** au lieu d'un effondrement échelonné → les six plis (pas libres 5,5 / 5 / 4,5 mm) ne sont pas assez étages ou se sont tassés au même rythme → **reprendre le patron** : augmenter l'écart de pas entre étages, vérifier la décalage réel des hauteurs après garnissage. |

---

### Rubrique 3 — Déchirure

| Élément | Contenu |
|---|---|
| **Ce que l'on observe** | L'état des **quatre onglets d'angle** et des **fonds de pli** : déchirure, fil rompu, séparation de couture, ouverture de l'onglet. Les coins sont « les derniers à s'effondrer et les premiers à déchirer » (patron, fiche 16). |
| **Comment on le mesure** | Inspection visuelle (et au besoin à la main, sans forcer) : photographie ou croquis avant/après ; compter les onglets et fonds de pli atteints ; noter la longueur de déchirure si elle existe. |
| **Quand on l'inspecte** | **Après chaque série de cycles**, et en fin de vie de la pièce (pièce d'usure). Avant la série : état de référence des quatre onglets. |
| **Seuil déclenchant une reprise de patron** | Toute **déchirure d'un onglet** ou ouverture d'un **fond de pli** → reprise du patron : renforcer l'onglet, décaler l'excédent hors du fond de pli (jamais dedans), revérifier que le cœur des plis reste creux (« un pli garni ne se replie plus, il se casse »). Décision : réparer ou remplacer la butée, puis relancer l'essai. |

---

### Rubrique 4 — Déplacement du rembourrage

| Élément | Contenu |
|---|---|
| **Ce que l'on observe** | Migration de l'ouate : caisson qui se vide, autre qui se densifie ; **ouate tassée en partie basse** (sur axe vertical) ou sur un côté (talonnage unilatéral). La moyenne de $\varepsilon_c$ peut rester rassurante tout en masquant un défaut local. |
| **Comment on le mesure** | **Peser** chaque caisson avant et après la série (balance, masse surfacique × nombre de nappes) ; **repérer** visuellement les caissons (numéroter) ; comparer les masses caisson par caisson — c'est le contrôle « bien plus fiablement qu'au jugé de la main » (cloisonnement, chapitre 11). |
| **Quand on l'inspecte** | Avant la série (masses de référence) et **après chaque série de cycles**, en ouvrant la bride démontable. |
| **Seuil déclenchant une reprise de patron** | Masses de caissons **déséquilibrées** au-delà de la tolérance de remplissage (rappel : $\tau_r$ visé 0,50–0,75 ; l'écart caisson-à-caisson doit rester dans la tolérance de pose) ou **ouate nettement accumulée en partie basse** → reprise : revérifier le pas de cloisonnement (entre $t_0/2$ et $2t_0$, ici $30/2 = 15\ \mathrm{mm}$ à $60\ \mathrm{mm}$), le nombre de caissons sous l'empreinte (≥ 3), l'étanchéité des cloisons en chicane, et le gradient de densité (contact léger / plateau / âme dense). |

---

### Synthèse : format attendu

Chaque rubrique répond aux **quatre questions** dans l'ordre :

1. **Observer** quoi ?
2. **Mesurer / écouter** comment ?
3. **Inspecter** quand ?
4. **Quel seuil** déclenche une reprise de patron ?

Aucune rubrique ne dit « la butée absorbe X joules » ni « le bruit restera sous Y » : on dit **ce que l'on voit, ce que l'on pèse, ce que l'on décide**.

**Réponse finale :** les quatre rubriques (rebond → porosité des évents ; bruit → étagement des pas ; déchirure → onglets et fonds de pli ; déplacement → équilibre des masses de caissons) forment la liste de contrôle complète de la fiche 16, sans promesse, avec un critère de reprise de patron explicite pour chacune.

### Exercice 4 — Prompts

## Exercice 4 — Prompts (fiche 16)

On écrit **deux couples** de prompts (image + négatif) : l'un pour une **vue de trois quarts**, l'autre pour la **coupe seule**, puis on compare pour garder celle qui rend le **cloisonnement lisible**.

Le prompt négatif doit interdire explicitement ce qui ferait mentir le dessin :

- garnissage **au cœur des plis** (le cœur reste creux : « un pli garni ne se replie plus, il se casse »),
- **coins sans onglets** (les onglets d'angle sont les derniers à s'effondrer et les premiers à déchirer),
- **cloisons traversant l'empreinte** (piqûre qui crée un plot rigide),
- **cotes inventées**.

---

### Version A — Vue de trois quarts

**Prompt image (A) :**

> « Vue en trois quarts d'une butée textile rectangulaire à six plis effondrables pour axe linéaire, cadre 60 × 40 mm, six pas libres légèrement étagés 5,5 / 5 / 4,5 mm, trois cloisons verticales en chicane d'une face à l'autre formant quatre caissons de 15 × 40 mm, onglets d'angle visibles sur les quatre coins, cœur des plis creux, deux nappes d'ouate par paroi, platine de fixation en bout d'axe linéaire et bride démontable, hachures distinctes par densité, trait technique noir sur fond blanc, style planche de patronage. »

**Prompt négatif (A) :**

> « Pas de texte, pas de cotes inventées, pas de légende incrustée, pas de logo, pas de mains, pas de photoréalisme, pas de fond d'atelier, pas de garnissage remplissant le cœur des plis, pas de coins arrondis qui effacent les onglets, pas de cloisons traversant l'empreinte de contact, pas de plis régularisés à l'excès, pas de reflets métalliques, pas de perspective écrasée. »

---

### Version B — Coupe seule

**Prompt image (B) :**

> « Coupe longitudinale d'une butée textile rectangulaire à six plis effondrables pour axe linéaire, cadre 60 × 40 mm, épaisseur libre 30 mm, pas libre 5 mm, plis de hauteurs étagées 5,5 / 5 / 4,5 mm, quatre caissons cloisonnés en chicane vus en coupe, cœur des plis creux, onglets d'angle en coupe, platine de fixation et bride démontable, hachures distinctes par densité, cœur blanc pour les vides d'air, trait technique noir sur fond blanc, style planche de coupe. »

**Prompt négatif (B) :**

> « Pas de texte, pas de cotes inventées, pas de légende incrustée, pas de logo, pas de mains, pas de photoréalisme, pas de fond d'atelier, pas de garnissage au cœur des plis, pas de coins sans onglets, pas de cloisons traversant l'empreinte, pas de plis régularisés à l'excès, pas de reflets métalliques, pas de perspective écrasée. »

---

### Comparaison des deux versions

| Critère | Trois quarts (A) | Coupe seule (B) |
|---|---|---|
| Généralité de la pièce | Vue d'ensemble : platine, bride, volume | Vue réduite à la structure interne |
| **Lisibilité du cloisonnement** | Les cloisons sont vues de l'extérieur : on devine la chicane, on ne la **voit pas** pleinement ; le remplissage des caissons peut sembler continu | Les cloisons apparaissent **en coupe, alternées d'une face à l'autre** : la chicane et les quatre caissons de 15 × 40 mm sont lisibles d'un coup d'œil |
| Cœur des plis | Moins visible (masqué par la paroi) | Explicitement blanc / vide en coupe |
| Onglets d'angle | Visibles sur les coins | Visibles en coupe, mais moins « reconnaissables » que de face |
| Risque de mensonge | Confondre cloisons et nervures pleines, cacher la chicane | Aplatir la géométrie, faire croire à des plis tous identiques |

**Décision :** on **garde la coupe seule (version B)** pour la planche de contrôle du cloisonnement : c'est elle qui montre la chicane, le cœur creux et l'absence de piqûre sous l'empreinte. La vue trois quarts (A) reste utile comme **vue d'ensemble** (montage, bride, sens de l'axe), mais elle ne suffit pas à vérifier le cloisonnement.

**Réponse finale :** deux couples de prompts rédigés ci-dessus ; pour le cloisonnement lisible, retenir le couple **coupe seule (B)**, et n'utiliser la vue trois quarts (A) qu'en complément d'ensemble.

## Chapitre 12 — Le pivot glissant : deux libertés sur un même axe

### Exercice 1 — Exercice 1 — Développement et trajectoire

### Exercice 1 — Développement et trajectoire

**1. Dessin du cylindre déplié et graduations**
Le cylindre est déplié sur sa surface neutre, de rayon moyen $R_m = 21$ mm. 
- **Axe horizontal (circonférence développée)** : la largeur du rectangle correspond strictement à la circonférence $2\pi R_m \approx 132$ mm. On y reporte la double graduation demandée :
  - en millimètres : $0, 33, 66, 99, 132$ ;
  - en degrés : $0^\circ, 90^\circ, 180^\circ, 270^\circ, 360^\circ$.
- **Axe vertical (cote axiale)** : il représente le déplacement le long de l'axe $e$. Puisque l'exercice impose la convention « course mesurée depuis le repos », l'origine $s = 0$ est placée en bas du tracé, et la graduation monte jusqu'à $s = 60$ mm.
*(Note : on ne trace pas ici le recouvrement de 8 mm ni la zone d'ancrage de 12 mm, qui relèvent de la construction du patron complet avec plis, et non du simple développement géométrique du cylindre demandé dans cet exercice).*

**2. Placement du repère et trajectoire**
- Le repère $M$ est placé à l'origine du développé, soit aux coordonnées $(0, 0)$.
- La rotation de $\theta = 90^\circ$ correspond à un déplacement horizontal de $33$ mm.
- La course de $s = 60$ mm correspond à un déplacement vertical de $60$ mm.
- La trajectoire simultanée et linéaire reliant ces deux états est un segment de droite allant de $(0, 0)$ à $(33, 60)$.

**3. Coordonnées du point d'arrivée**
Dans la convention « course mesurée depuis le repos », le point d'arrivée a pour coordonnées :
$$ (x, y) = (33 \text{ mm}, 60 \text{ mm}) $$

**4. Longueur du tracé**
Sur le cylindre déplié, l'hélice devient un segment de droite dont la longueur $\ell$ se calcule par le théorème de Pythagore :
$$ \ell = \sqrt{33^2 + 60^2} = \sqrt{1089 + 3600} = \sqrt{4689} \approx 68,5 \text{ mm} $$
*(Le repère de l'exercice arrondit à $68$ mm).*

**5. Angle $\alpha$ du développé et résolution de l'apparente contradiction**
L'angle d'inclinaison $\alpha$ du tracé par rapport à la génératrice (l'axe vertical) est donné par :
$$ \alpha = \arctan\left(\frac{\text{arc}}{\text{course}}\right) = \arctan\left(\frac{33}{60}\right) \approx 28,8^\circ $$

**Pourquoi ce calcul diffère-t-il de la valeur de $14^\circ$ donnée dans le chapitre ?**
Il n'y a pas de contradiction, mais un changement de convention d'origine :
- **Dans le chapitre (convention « cote absolue »)** : la longueur du fil est mesurée depuis le collet fixe. La hauteur totale est $L_0 + s = 70 + 60 = 130$ mm. L'angle est alors $\alpha_{\text{chapitre}} = \arctan(33 / 130) \approx 14^\circ$.
- **Dans cet exercice (convention « course depuis le repos »)** : on ne s'intéresse qu'au déplacement relatif $\Delta s = 60$ mm depuis la position de repos. Le dénominateur est donc $60$ et non $130$, ce qui donne bien $28,8^\circ$.

**6. Vérification avec la convention « cote absolue »**
Si l'on avait choisi de tracer le développé en cote absolue $z$ depuis le collet fixe :
- Le point de départ serait à $z = L_0 = 70$ mm.
- Le point d'arrivée serait aux coordonnées $(33 \text{ mm}, 130 \text{ mm})$.
- La longueur depuis le collet fixe serait $\ell = \sqrt{33^2 + 130^2} \approx 134$ mm.
- L'angle serait $\alpha = \arctan(33/130) \approx 14^\circ$.

Les deux démarches sont parfaitement correctes, à la condition expresse que **l'origine choisie soit explicitement écrite sur le dessin**, car une amplitude sans origine est inutilisable.

### Exercice 2 — Amplitudes de la fiche 17

## Corrigé détaillé — Exercice 2

### 1. Les deux degrés de liberté

Rappel du chapitre : un degré de liberté est un paramètre cinématique indépendant nécessaire pour définir la configuration du système. Pour le pivot glissant, l'axe commun est $e$, orienté de bas en haut ; le guide est fixe, le mobile porte l'outil. La configuration relative est entièrement donnée par le couple $(\theta, s)$ :

- $\theta$ : **rotation autour de l'axe $e$**, comptée depuis une position de référence ;
- $s$ : **translation le long de l'axe $e$**, comptée depuis la même origine.

**Mobilité : 2.** Ces deux coordonnées généralisées sont **indépendantes** : il n'existe aucune relation imposée du type $s = k\theta$ (pas de filet, pas de came, pas de rainure hélicoïdale).

### 2. Amplitudes choisies (fiche 17)

$$\theta : 0 \to +90^\circ \qquad \text{et} \qquad s : 0 \to 60\ \mathrm{mm}.$$

Géométrie associée : $R_m = 21\ \mathrm{mm}$, $L_0 = 70\ \mathrm{mm}$, $L_{max} = 130\ \mathrm{mm}$, $e = 2{,}5\ \mathrm{mm}$, axe $\varnothing 40\ \mathrm{mm}$.

### 3. Les quatre coins du domaine

Le domaine n'est **pas une courbe mais un rectangle** dans le plan $(\theta, s)$. En notant les coins $(\theta\ ;\ s)$, avec $\theta$ en degrés et $s$ en millimètres :

$$\boxed{(0;0),\quad (0;60),\quad (90;0),\quad (90;60)}$$

Leur signification physique :

| Coin | Situation | Ce que voit la peau |
|---|---|---|
| $(0;0)$ | repos | manchon droit, plis fermés |
| $(0;60)$ | extension seule | génératrice pure, plis ouverts, aucun cisaillement |
| $(90;0)$ | visée seule | arc pur de 33 mm, hauteur inchangée |
| $(90;60)$ | diagonale | coin supérieur droit, les deux libertés à fond |

Les deux coins $(90;0)$ et $(0;60)$ sont souvent les plus usés, car ils sollicitent **une seule famille de plis à la fois**. Dimensionner pour la diagonale seule revient à oublier ces coins.

### 4. Ordre de montage recommandé et justification

**Réponse attendue :** on monte **la rotation puis la translation**.

**Justification en deux temps :**

1. **Pose finale identique :** pour le solide rigide, rotation autour de $e$ et translation le long de $e$ **commutent**, car elles partagent le même axe :

$$T(\theta, s) = R_\theta \circ D_s = D_s \circ R_\theta.$$

L'ordre ne change donc aucune grandeur géométrique mesurable à l'arrivée.

2. **Mais l'étoffe, elle, garde le chemin :** tourner puis coulisser présente les plis **dans le sens où ils ont été formés**, alors que coulisser puis tourner les sollicite dans l'autre sens. Frottement contre la bague, étirement du biais, sens de repli des anneaux dépendent de l'histoire, même si le point d'arrivée est identique. D'où la règle du chapitre : on conserve **deux dessins** — la pose finale et le chemin choisi.

### 5. Erreurs fréquentes

- Écrire les coins avec les axes inversés, par exemple $(0;0)$, $(60;0)$, $(0;90)$, $(60;90)$ : les coordonnées doivent être $(\theta ; s)$.
- Ne donner que la diagonale $(0;0) \to (90;60)$ en « domaine » : le domaine est l'intégralité du rectangle.
- Répondre « l'ordre n'a aucune importance » : c'est faux pour l'étoffe, même si la pose finale est la même. Il faut nuancer.
- Confondre le **montage** (ordre de mise en service) et la **mesure** (origine de la course) : ce sont deux conventions distinctes à écrire sur le patron.
- Oublier d'indiquer les unités (degrés pour $\theta$, millimètres pour $s$).

### Réponse finale récapitulative

Deux degrés de liberté indépendants $\theta$ (rotation autour de $e$) et $s$ (translation le long de $e$) ; amplitudes $0 \to +90^\circ$ et $0 \to 60\ \mathrm{mm}$ ; domaine rectangle à quatre coins $(0;0)$, $(0;60)$, $(90;0)$, $(90;60)$ ; montage **rotation puis translation**, pour présenter les plis dans leur sens de formation — la pose finale restant inchangée puisque $R_\theta$ et $D_s$ commutent autour d'un axe commun.

### Exercice 3 — Trois phrases pour distinguer les liaisons

## Corrigé détaillé — Exercice 3

### 1. Ce que l'énoncé exige, phrase par phrase

L'énoncé impose une **structure en trois phrases**, chacune portant un contenu précis et dans l'ordre imposé :

1. phrase 1 : le **nombre de degrés de liberté** ;
2. phrase 2 : la **relation entre course et angle** ;
3. phrase 3 : la **conséquence sur le patron**.

### 2. Réponse modèle

> **1.** Le pivot glissant possède **deux degrés de liberté indépendants**, la rotation $\theta$ autour de l'axe $e$ et la translation $s$ le long de cet axe, alors que la vis-écrou n'en possède qu'**un seul**.
>
> **2.** Dans le pivot glissant, $s$ et $\theta$ peuvent varier dans n'importe quel ordre et dans n'importe quelle proportion — il n'existe aucune relation imposée —, tandis que la vis-écrou impose une loi unique $s = \dfrac{p}{2\pi}\,\theta$, où $p$ est le pas constant du filet.
>
> **3.** Le patron du pivot glissant doit couvrir tout un **rectangle** et ses quatre coins $(0;0)$, $(0;60)$, $(90;0)$, $(90;60)$, alors que celui de la vis-écrou n'a à suivre qu'**une seule hélice à pas constant** : dimensionner sur la diagonale seule revient à sous-dimensionner les deux coins où une liberté est à zéro pendant que l'autre est à fond.

### 3. Vérification de la relation de la vis

Pour une vis de pas $p$, un tour complet ($\theta = 2\pi$) produit une avance $s = p$ :

$$s = \frac{p}{2\pi}\,\theta.$$

On retrouve la pente du tracé $\lambda = \mathrm{d}s/\mathrm{d}\theta = p/(2\pi)$ et donc $p = 2\pi\lambda$, ce qui est cohérent avec la définition $p_{inst} = 2\pi\lambda$ du chapitre.

Attention à **ne pas écrire** « le pivot glissant a un pas de 240 mm » : avec les chiffres de la fiche, $\lambda = \dfrac{60}{\pi/2} \approx 38{,}2\ \mathrm{mm/rad}$ et $p_{inst} = 2\pi\lambda \approx 240\ \mathrm{mm/tour}$, mais cette valeur n'est qu'une **pente de trajectoire choisie**, jamais une constante de fabrication. C'est précisément le premier piège du chapitre : *l'hélice du pivot glissant est une trace, pas un filet*.

### 4. Critères d'une bonne réponse

- exactement **trois phrases**, dans l'ordre imposé ;
- la phrase 1 cite explicitement « deux degrés de liberté » pour l'un et « un seul » pour l'autre ;
- la phrase 2 contient la formule $s = \dfrac{p}{2\pi}\theta$ avec $p$ et $2\pi$ corrects, et le mot d'indépendance (ou son équivalent : n'importe quel ordre, n'importe quelle proportion) ;
- la phrase 3 cite le **rectangle / les quatre coins** pour le pivot glissant et **l'hélice unique à pas constant** pour la vis ;
- aucune phrase ne présente l'hélice tracée sur la peau comme une loi cinématique ;
- la rédaction reste en français correct, sans référence extérieure.

### 5. Erreurs fréquentes

- Inverser les deux premières phrases (l'ordre est imposé par l'énoncé).
- Donner le nombre de degrés de liberté mais pas la formule, ou donner la formule avec $p/\theta$ au lieu de $p/(2\pi)$.
- Confondre $p$ (pas, en mm par tour) et $\lambda$ (pente, en mm par radian) : $p = 2\pi\lambda$.
- Affirmer que « le pivot glissant est une vis à pas variable » : la liaison n'a pas de pas du tout, elle a un domaine.
- Oublier la conséquence sur le patron, qui est la troisième exigence et souvent celle qui coûte des points.
- Ajouter une quatrième phrase : l'énoncé limite à trois, chaque phrase devant rester identifiable.

### Réponse finale (trois phrases)

**Le pivot glissant possède deux degrés de liberté indépendants ($\theta$ et $s$), la vis-écrou n'en possède qu'un. Dans le pivot glissant, course et angle peuvent varier dans n'importe quel ordre et proportion, alors que la vis impose $s = \dfrac{p}{2\pi}\theta$. Le patron du premier couvre un rectangle et ses quatre coins, celui de la seconde suit une seule hélice à pas constant.**

### Exercice 4 — Prompt d'image de la fiche 17

## Corrigé détaillé — Exercice 4

### 1. Ce que le prompt doit contenir (cahier des charges de l'énoncé)

L'énoncé impose **sept éléments obligatoires** et **une interdiction** :

1. le **cylindre** (l'axe et la peau qui l'enveloppe) ;
2. les **deux collets** (A fixe, B mobile) ;
3. les **deux flèches de mouvement** (rotation et translation) ;
4. le **repère de peau** $M$ ;
5. les **plis annulaires** ;
6. la **fente avec recouvrement** ;
7. **aucune suggestion de filetage ni de vis.**

On ne doit **aucune mesure inventée** : toutes les valeurs proviennent de la fiche 17.

### 2. Réponse modèle — prompt rédigé

> **« Coupe technique annotée, vue de face, d'un manchon de robot tournant-coulissant : manchon textile gris perle de 2,5 mm d'épaisseur, enroulé autour d'un axe métallique vertical de 40 mm de diamètre, axe en trait mixte. Collet inférieur fixe haché à la cote 0 mm ; collet supérieur mobile en trait plein à 130 mm, avec la position de repos à 70 mm en pointillé. Quatre plis annulaires partiellement ouverts, avec un jeu visible au creux des plis. Deux flèches bien distinctes : une flèche courbe autour du cylindre étiquetée « 90° », et une flèche droite verticale le long de l'axe étiquetée « 60 mm ». Point de repère noir nommé M placé sur la génératrice de face, au collet mobile. Fente longitudinale avec un recouvrement de 8 mm, doublée d'une bande de biais. Lumière d'atelier diffuse, fond neutre, style de coupe technique annotée avec cotes et légende numérotée. Aucune vis, aucun pas de filet visible, aucune hélice gravée dans la matière. »**

**Valeurs reprises telles quelles de la fiche 17 :** $e = 2{,}5\ \mathrm{mm}$, axe $\varnothing 40\ \mathrm{mm}$, collets à $0$, $70$ et $130\ \mathrm{mm}$, quatre plis, $\theta = 90^\circ$, $s = 60\ \mathrm{mm}$, recouvrement $8\ \mathrm{mm}$.

### 3. Pourquoi chaque élément est demandé

- **Le cylindre et l'axe en trait mixte** : rappellent que la liaison est un pivot glissant autour de $e$, pas une pièce pleine.
- **Deux collets distincts** (haché pour le fixe, trait plein pour le mobile, pointillé pour la fin de course) : c'est la convention de dessin du chapitre et c'est ce qui rend $L_0 = 70$ mm et $L_{max} = 130$ mm lisibles.
- **Deux flèches distinctes, courbe et droite** : elles matérialisent les deux libertés $\theta$ et $s$ **séparément**, ce qui est le message central du chapitre. Une seule flèche ferait croire à un degré de liberté unique.
- **Le repère $M$ sur la génératrice de face** : c'est lui qui, en se déplaçant, écrit l'histoire du mouvement ; sans lui, la vue est une photo statique.
- **Les plis annulaires ouverts** : ils montrent où passe la course (64 mm de matière supplémentaire demandés, couverts par la réserve des plis), et non l'étirement du matériau.
- **La fente et les 8 mm de recouvrement** : c'est ce qui distingue une peau d'un joint, et la raison pour laquelle on ne promet pas d'étanchéité (piège n° 7).
- **La mention explicite « aucune vis, aucun pas de filet visible »** : c'est la protection contre le premier piège du chapitre — l'hélice dessinée n'est pas un filetage.

### 4. Critères d'une bonne réponse

- les sept éléments obligatoires sont tous présents et **nommés** ;
- les deux flèches sont **visuellement différentes** (courbe/droite) et **étiquetées** avec leurs valeurs ;
- toutes les dimensions sont cohérentes avec la fiche 17 et **aucune mesure n'est inventée** ;
- le repère $M$ est placé sur le collet mobile, génératrice de face, conformément à la convention de la fiche ;
- aucune occurrence de « vis », « filet », « pas de vis », « écrou » autres que la mention d'interdiction ;
- style demandé : coupe technique annotée, lumière d'atelier diffuse ;
- aucune marque, aucun auteur, aucun outil nommé dans le prompt.

### 5. Erreurs fréquentes

- **Laisser deviner un filetage** : décrire « l'hélice qui remonte le cylindre » comme une rainure gravée, ou employer le mot « pas ». L'hélice du pivot glissant est une **trace**, pas un filet.
- **Une seule flèche**, ou deux flèches identiques : on perd la démonstration des deux libertés.
- **Oublier la fente** ou son recouvrement : la vue devient un manchon fermé, ce qui change le comportement (cisaillement interne plutôt que recouvrement).
- **Confondre les rayons** : l'axe fait $\varnothing 40$ mm ($R = 20$ mm), la peau se développe à $R_m = 21$ mm ; ces deux grandeurs ne se substituent pas.
- **Inventer des mesures** (autre épaisseur, autre diamètre, autre course) : toute valeur doit être lisible sur la fiche 17.
- **Écrire les collets au mauvais endroit** (par exemple le mobile à 70 mm « en fin de course ») : 70 mm est la cote de repos, 130 mm la cote de fin de course.
- **Négliger le repère $M$** : sans lui, on ne peut pas parler de trajectoire ni relier la figure au calcul $\ell \approx 134$ mm et $\alpha \approx 14^\circ$.

### Réponse finale

Un prompt satisfaisant décrit : un manchon textile gris perle de $2{,}5$ mm d'épaisseur autour d'un axe métallique vertical de $40$ mm de diamètre ; quatre plis annulaires partiellement ouverts ; un collet inférieur fixe haché et un collet supérieur mobile à $130$ mm ; une flèche courbe de $90^\circ$ et une flèche droite de $60$ mm ; un point de repère noir $M$ sur la génératrice de face ; une fente longitudinale avec recouvrement de $8$ mm ; lumière d'atelier diffuse ; style coupe technique annotée ; et la mention explicite **« aucune vis, aucun pas de filet visible »**.

## Chapitre 14 — La gaine torsadée : allongement par rotation

### Exercice 1 — Calcul de l'allongement axial et de la déformation apparente

**Objectif.** Appliquer la relation linéarisée du chapitre $\Delta L \approx r\theta$ puis en déduire la déformation apparente $\varepsilon = \Delta L/L_0$ le long d'une génératrice du mandrel, avant de confronter le résultat au calcul à longueur de ruban constante.

**Données.** $r = 22\ \text{mm}$ (rayon de la ligne neutre du ruban, et non rayon du mandrel nu), $\theta = 2{,}4\ \text{rad}$, $L_0 = 300\ \text{mm}$.

---

### Étape 1 — Vérification de l'unité de $\theta$

Le radian est sans dimension. On multiplie donc des millimètres par un nombre sans unité, ce qui donne bien des millimètres. Si l'angle avait été donné en degrés, il aurait fallu convertir : $2{,}4^\circ \approx 0{,}0419\ \text{rad}$, ce qui aurait conduit à un allongement de $0{,}92\ \text{mm}$, sans rapport avec l'ordre de grandeur attendu. Première mise en garde du chapitre respectée.

### Étape 2 — Estimation linéarisée de $\Delta L$

On applique directement la formule du chapitre :
$$\Delta L \approx r\,\theta = 22 \times 2{,}4 = 52{,}8\ \text{mm}.$$

**Contrôle par un second chemin.** Un angle de $2{,}4\ \text{rad}$ correspond à $2{,}4/(2\pi) \approx 0{,}382$ tour. La circonférence au rayon de ligne neutre vaut $2\pi r \approx 138{,}2\ \text{mm}$. La course circonférentielle convertie vaut $0{,}382 \times 138{,}2 \approx 52{,}8\ \text{mm}$. Les deux chemins donnent le même nombre : la cohérence est vérifiée.

### Étape 3 — Déformation apparente le long d'une génératrice

$$\varepsilon = \frac{\Delta L}{L_0} = \frac{52{,}8}{300} = 0{,}176, \quad \text{soit } 17{,}6\%.$$

On insiste : il s'agit d'une déformation *apparente* de la distance entre bagues, pas de l'allongement du ruban (qui reste quasi nul) ni de celui du tissu (qui travaille en cisaillement d'environ $\gamma \approx 0{,}16\ \text{rad}$).

### Étape 4 — Borne prudente à longueur de ruban constante

La relation $\Delta L \approx r\theta$ est une linéarisation locale valable autour de $\lambda_0 = 45^\circ$. Pour une rotation de $2{,}4\ \text{rad}$, l'angle d'hélice évolue et la linéarisation surestime la course. On refait le calcul en imposant $\mathrm d\ell = 0$ :

- Balayage angulaire initial : $\Phi_0 = L_0/r = 300/22 \approx 13{,}64\ \text{rad}$.
- Longueur du ruban (invariante) : $\ell^2 = L_0^2 + (r\Phi_0)^2 = 300^2 + 300^2 = 180\,000\ \text{mm}^2$, soit $\ell \approx 424{,}3\ \text{mm}$.
- Après rotation dévidante : $\Phi_1 = \Phi_0 - \theta = 13{,}64 - 2{,}4 = 11{,}24\ \text{rad}$.
- Nouvelle longueur entre bagues :
$$L_1 = \sqrt{\ell^2 - (r\Phi_1)^2} = \sqrt{180\,000 - (22 \times 11{,}24)^2} = \sqrt{180\,000 - 247{,}3^2} \approx 344{,}8\ \text{mm}.$$
- Allongement réel : $\Delta L = L_1 - L_0 \approx 44{,}8\ \text{mm}$.
- Déformation réelle : $\varepsilon \approx 44{,}8/300 \approx 0{,}149$, soit $14{,}9\%$.

L'écart relatif vaut $(52{,}8 - 44{,}8)/44{,}8 \approx 18\%$, conforme à la mise en garde du chapitre. On retient donc une **plage de travail** $\Delta L \in [44{,}8\ ;\ 52{,}8]\ \text{mm}$ et $\varepsilon \in [14{,}9\%\ ;\ 17{,}6\%]$, et on dimensionne le logement pour la borne haute sans la promettre.

---

**Résultat final.** Estimation linéarisée : $\Delta L \approx 52{,}8\ \text{mm}$ et $\varepsilon \approx 17{,}6\%$. Borne prudente à longueur de ruban constante : $\Delta L \approx 44{,}8\ \text{mm}$ et $\varepsilon \approx 14{,}9\%$. Sur un plan de fabrication, on n'inscrit jamais « course = 52,8 mm » ; on indique la plage et les conditions de mesure.

### Exercice 2 — Tracé du développé du cylindre avant et après torsion

**Objectif.** Construire à l'échelle 1 le patron développé de la gaine, puis superposer l'état tordu pour visualiser le décalage du bord supérieur et la variation de l'angle d'hélice.

---

### Étape 1 — Dimensions du rectangle développé

Le cylindre se développe en un rectangle de :
- largeur $W = 2\pi r = 2\pi \times 22 \approx 138{,}2\ \text{mm}$ (une circonférence au rayon de ligne neutre),
- hauteur $H = L_0 = 300\ \text{mm}$ (distance initiale entre bagues).

On annote l'axe horizontal « circonférence, $r = 22\ \text{mm}$ » et l'axe vertical « génératrice du mandrel ».

### Étape 2 — Tracé des coutures au repos

À $\lambda_0 = 45^\circ$, une couture est une droite de pente $1$ sur le développé. Le pas axial d'un tour complet vaut $p = 2\pi r\tan\lambda_0 = W \approx 138{,}2\ \text{mm}$. Pour trois rubans décalés de $120^\circ$, les départs au bord inférieur se font aux abscisses :
$$x_1 = 0,\quad x_2 = \frac{W}{3} \approx 46{,}1\ \text{mm},\quad x_3 = \frac{2W}{3} \approx 92{,}2\ \text{mm}.$$

Chaque droite monte de $138{,}2\ \text{mm}$ pour traverser une largeur $W$ : sur $300\ \text{mm}$ de hauteur, elle effectue $300/138{,}2 \approx 2{,}17$ tours. Le balayage angulaire total est $\Phi_0 = L_0/r \approx 13{,}64\ \text{rad}$ et la longueur de chaque couture vaut $\ell = L_0\sqrt{2} \approx 424\ \text{mm}$.

### Étape 3 — État tordu (superposition en tirets)

Pour $\theta = 2{,}4\ \text{rad}$ dans le sens dévidant :
- **Décalage horizontal du bord supérieur** : $r\theta = 52{,}8\ \text{mm}$, soit $52{,}8/138{,}2 \approx 0{,}382\,W$ vers la droite.
- **Nouvelle hauteur** (à $\ell$ constant) : $L_1 \approx 344{,}8\ \text{mm}$.
- **Nouveau balayage** : $\Phi_1 \approx 11{,}24\ \text{rad}$, soit $r\Phi_1 \approx 247{,}3\ \text{mm}$ de parcours horizontal.
- **Nouvelle pente des coutures** : $L_1/(r\Phi_1) \approx 344{,}8/247{,}3 \approx 1{,}40$, correspondant à un angle d'hélice $\lambda_1 = \arctan(1{,}40) \approx 54{,}4^\circ$.

Les droites tiretées sont tracées depuis les mêmes départs $x_1, x_2, x_3$ au bord inférieur, avec la nouvelle pente $1{,}40$. Comme la hauteur dépasse le cadre initial ($344{,}8 > 300$), on les prolonge au-delà du bord supérieur en portant la mention « poursuite hors cadre ».

### Étape 4 — Annotations obligatoires

Sur la figure doivent apparaître explicitement :
- $W = 2\pi r = 138{,}2\ \text{mm}$,
- $L_0 = 300\ \text{mm}$,
- $\lambda_0 = 45^\circ$ (traits pleins),
- $p = 138{,}2\ \text{mm}$ et $p/3 = 46{,}1\ \text{mm}$,
- $\ell \approx 424\ \text{mm}$,
- décalage supérieur $r\theta = 52{,}8\ \text{mm}$,
- $\lambda_1 \approx 54^\circ$ (tirets),
- flèche « $\theta+$ dans le sens dévidant ».

La légende se rédige ainsi : « *Figure — Développé du cylindre : trois coutures hélicoïdales à $45^\circ$ (traits pleins) et leur position après rotation de $2{,}4\ \text{rad}$ (tirets).* »

### Étape 5 — Geste final de contrôle

Découper la feuille, l'enrouler sur un tube de diamètre $40\ \text{mm}$ et vérifier que les trois traits se rejoignent sur la ligne de fermeture. Un écart d'un millimètre sur la largeur développée se répercute directement sur $r$ et donc sur la course. Vérifier également que la flèche de torsion, tracée sur le développé, reste lisible et dans le bon sens une fois le tube enroulé.

---

**Critères d'une bonne réponse.** Rectangle correctement dimensionné ($138{,}2 \times 300\ \text{mm}$) ; trois droites pleines à $45^\circ$ partant de $0$, $46{,}1$ et $92{,}2\ \text{mm}$ ; décalage supérieur de $52{,}8\ \text{mm}$ ; droites tiretées de pente $\approx 1{,}40$ ; toutes les cotes et angles annotés ; mention du caractère hors-cadre de la poursuite.

### Exercice 3 — Coupes transversale et axiale de la gaine (fiche 20)

**Objectif.** Représenter la gaine torsadée de la fiche 20 en coupe transversale et en coupe axiale, en faisant apparaître les trois rubans, le mandrel, les deux bagues et les sens de torsion.

---

### Étape 1 — Coupe transversale (plan perpendiculaire à l'axe)

Éléments à dessiner, du centre vers l'extérieur :

1. **Mandrel** : cercle de diamètre $40\ \text{mm}$ ($r_\text{mandrel} = 20\ \text{mm}$), hachuré en acier.
2. **Noyau souple** : couronne autour du mandrel, avec une densité de hachure plus marquée sous les rubans et plus légère entre eux (densité graduée du chapitre 3).
3. **Ligne neutre des rubans** : cercle pointillé de rayon $r = 22\ \text{mm}$.
4. **Trois rubans** : rectangles de $12\ \text{mm}$ (largeur) $\times\ 4\ \text{mm}$ (épaisseur), centrés sur la ligne neutre, disposés à $0^\circ$, $120^\circ$ et $240^\circ$. Les trois rubans ont le **même sens d'enroulement** (tous droits ou tous gauches) — point critique du chapitre.
5. **Film de faible frottement** : trait fin entre le noyau et les rubans, rapporté en bande étroite.

Cotations à porter : $\varnothing 40\ \text{mm}$, $r = 22\ \text{mm}$, $12 \times 4\ \text{mm}$, angles $120^\circ$.

### Étape 2 — Coupe axiale (plan contenant l'axe)

Éléments à dessiner, de gauche à droite :

1. **Bague motrice** (à gauche) : rectangle métallique avec siège hélicoïdal peu profond recevant l'extrémité des rubans.
2. **Mandrel central** : rectangle long, axe horizontal.
3. **Bague retenue** (à droite) : identique à la bague motrice.
4. **Trois rubans inclinés** : tracés comme des segments reliant la bague motrice à la bague retenue, avec un angle $\lambda_0 = 45^\circ$ par rapport à l'axe. Sur une coupe axiale, on voit au moins deux rubans (selon le plan de coupe) ; les autres sont figurés en traits mixtes.
5. **Flèches de commande** :
   - Une flèche courbe $\theta+$ sur la bague motrice gauche, dans le sens qui **dévide** les rubans.
   - Une flèche droite $\Delta L$ orientée vers la droite, du côté de la bague retenue, indiquant l'allongement.
   - Une flèche $\theta-$ en pointillé, opposée à $\theta+$, associée à un raccourcissement.

Cotations à porter : $L_0 = 300\ \text{mm}$ entre bagues, $\lambda_0 = 45^\circ$, $p = 138{,}2\ \text{mm}$ (pas d'un ruban).

### Étape 3 — Sens d'enroulement et convention de signe

Le chapitre impose une règle stricte : **tous les rubans doivent avoir le même sens d'enroulement**. Un ruban droit et un ruban gauche montés ensemble s'opposent et annulent la course. On inscrit sur le patron et sur le plan la flèche « $\theta+$ dans le sens dévidant » et on la reporte sur la bague motrice. Un monteur qui retourne la gaine obtient une rétraction au lieu d'un allongement : la flèche est le seul garde-fou.

### Étape 4 — Points faibles à signaler graphiquement

Sur la coupe axiale, on marque d'un repère :
- les **coutures d'extrémité** en tête de vis (zone d'arrachement),
- le **siège hélicoïdal** peu profond dans la bague,
- la zone de **concentration de contrainte** près des bagues (là où le ruban est immobilisé tandis que son voisin se redresse).

---

**Critères d'une bonne réponse.** Coupe transversale : mandrel $\varnothing 40$, trois rubans $12 \times 4$ à $120^\circ$ sur le cercle $r = 22$, noyau à densité graduée. Coupe axiale : deux bagues, rubans à $45^\circ$, flèche $\theta+$ sur la bague motrice dans le sens dévidant, flèche $\Delta L$ vers la bague retenue, mention du sens d'enroulement unique. Toute inversion de flèche ou mélange de sens d'enroulement est une erreur rédhibitoire.

### Exercice 4 — Prompt d'image (en anglais) pour la fiche 20

**Objectif.** Rédiger en anglais un prompt d'image qui fait apparaître explicitement la matière, la lumière et le cadrage, sans inventer de marque, d'artiste ni d'outil, et en restant fidèle à la géométrie de la fiche 20.

---

### Étape 1 — Identifier les éléments à nommer

D'après la fiche 20 et le chapitre, le prompt doit contenir :
- **Matières** : mandrel en acier brossé, rubans à âme de corde fine et enveloppe de toile coupée en biais, bagues usinées, noyau souple.
- **Géométrie** : trois rubans spiralés à $45^\circ$, décalés de $120^\circ$, fixés sur deux bagues d'extrémité ; état torsadé visible (allongement).
- **Lumière** : lumière douce et diffuse, de type fenêtre d'atelier, latérale.
- **Cadrage** : plan rapproché trois-quarts, peu de profondeur de champ, fond d'atelier neutre.
- **Interdits** : aucun texte, aucun logo, aucune marque, aucun nom d'artiste ou d'outil.

### Étape 2 — Prompt modèle (anglais)

> *Technical cutaway illustration of a twisted textile sheath mounted on a brushed steel mandrel, three spiral ribbons with a fine rubber core wrapped in bias-cut natural canvas at forty-five degrees, spaced one hundred and twenty degrees apart, stitched to two machined steel end collars with shallow helical seats, the driving collar rotated about one hundred and thirty-seven degrees so the sheath is visibly lengthened and the ribbons stand closer to fifty-four degrees, three-quarter close-up framing showing both collars partly in view, soft diffused window light from the left, matte materials with visible weave and stitching, neutral grey workshop background, shallow depth of field, no text, no logos, no watermark.*

### Étape 3 — Vérification explicite des trois exigences

- **Matière** : *brushed steel mandrel*, *fine rubber core*, *bias-cut natural canvas*, *machined steel end collars* — tous matériaux génériques, aucune marque citée.
- **Lumière** : *soft diffused window light from the left* — source identifiable, direction précisée, caractère doux mentionné.
- **Cadrage** : *three-quarter close-up framing*, *both collars partly in view*, *shallow depth of field*, *neutral grey workshop background* — angle, plan, profondeur de champ et fond sont tous précisés.

### Étape 4 — Critères d'une bonne réponse (génériques)

Une réponse correcte à cet exercice doit :
1. Être rédigée intégralement en anglais (le français est réservé à l'analyse).
2. Citer au moins trois matières différentes en termes génériques (acier, toile, caoutchouc/corde) sans marque.
3. Préciser la direction et la qualité de la lumière (latérale, douce, diffuse).
4. Définir le cadrage par au moins deux paramètres (angle, plan, profondeur de champ, fond).
5. Reprendre au moins deux données chiffrées du chapitre ($45^\circ$, $120^\circ$, $137^\circ$ de rotation, etc.) pour ancrer l'image dans la géométrie réelle.
6. Interdire explicitement *text*, *logos*, *watermarks* pour éviter que l'image générée n'ajoute des éléments étrangers.
7. Ne mentionner aucun nom d'artiste réel, aucune marque commerciale, aucun outil.

### Étape 5 — Erreurs fréquentes à éviter

- Oublier l'état tordu : une image au repos ne montre pas le principe de la fiche.
- Représenter quatre rubans ou deux rubans au lieu de trois (la fiche 20 en impose trois).
- Dessiner des rubans croisés droit/gauche : la fiche 20 exige un sens d'enroulement unique.
- Ajouter du texte ou des cotes dans l'image : le chapitre demande une figure lisible sans légende externe pour le tracé, mais l'image générée doit rester muette.

---

**Résultat final.** Le prompt ci-dessus satisfait les trois exigences (matière, lumière, cadrage) et reste strictement fidèle à la géométrie et aux matières de la fiche 20.

## Chapitre 16 — Rembourrage annulaire à cloisonnement hélicoïdal

### Exercice 1 — Dépliage et tracé

## Corrigé de l'exercice 1 — Dépliage et tracé

### Étape 1 : Développement du cylindre

La bague de la fiche 23 a pour dimensions :
- Diamètre intérieur : $d_{\text{int}} = 62$ mm
- Largeur axiale : $L = 48$ mm

La circonférence intérieure vaut :
$$C = \pi \times d_{\text{int}} = \pi \times 62 \approx 194{,}8 \text{ mm}$$

On trace un rectangle de dimensions $194{,}8 \times 48$ mm. Les bords gauche et droit représentent la même couture : ils se rejoignent lorsque la bague est refermée en cylindre.

### Étape 2 : Choix du pas et nombre de tours

Le pas de l'hélice est $p = 24$ mm. Sur la largeur $L = 48$ mm, le nombre de tours est :
$$n = \frac{L}{p} = \frac{48}{24} = 2 \text{ tours}$$

### Étape 3 : Tracé des trois cloisons

Les trois cloisons sont décalées de $120°$, soit un décalage horizontal de :
$$\frac{C}{3} = \frac{194{,}8}{3} \approx 64{,}9 \text{ mm}$$

**Première cloison :** elle part du point $(0\,;\,0)$ et atteint le bord droit à la hauteur $24$ mm (après un tour). Elle rentre au bord gauche à la même hauteur $24$ mm (raccord de lé) et ressort au bord droit à $48$ mm (deuxième tour). On obtient deux segments parallèles de pente :
$$\frac{p}{C} = \frac{24}{194{,}8} \approx 0{,}123$$

soit une inclinaison d'environ $7{,}0°$ par rapport à l'horizontale.

**Deuxième cloison :** même construction, décalée de $64{,}9$ mm vers la droite.

**Troisième cloison :** décalée de $2 \times 64{,}9 \approx 129{,}9$ mm vers la droite.

### Étape 4 : Identification des fuseaux

Selon la description initiale du chapitre, chaque losange formé par l'intersection de deux familles de diagonales constitue un fuseau. Avec trois cloisons décalées de $120°$, on obtient six fuseaux par tour, soit douze fuseaux sur deux tours.

**Remarque importante :** la note de patronage en fin de chapitre précise que trois hélices parallèles de même main ne se croisent pas géométriquement — elles restent à distance constante. Pour obtenir réellement des compartiments clos, il faudrait ajouter des septums transversaux ou utiliser des contre-hélices. Toutefois, l'exercice demande de suivre le tracé tel que décrit dans la section « Figure à tracer », qui considère les intersections comme des fuseaux.

### Étape 5 : Hachures selon les secteurs

On divise la circonférence en quatre secteurs de $90°$ :

1. **Secteur d'appui** ($0°$ à $90°$, soit $0$ à $48{,}7$ mm sur le rectangle) : hachure foncée. Les fuseaux dans cette zone reçoivent le feutre de polyester à $42$ kg/m³.

2. **Secteur latéral amont** ($90°$ à $180°$, soit $48{,}7$ à $97{,}4$ mm) : hachure moyenne. Mousse polyuréthane à $28$ kg/m³.

3. **Secteur de dégagement** ($180°$ à $270°$, soit $97{,}4$ à $146{,}1$ mm) : hachure claire. Fibres creuses siliconées à $15$ kg/m³.

4. **Secteur latéral aval** ($270°$ à $360°$, soit $146{,}1$ à $194{,}8$ mm) : hachure moyenne. Mousse polyuréthane à $28$ kg/m³.

**Numérotation :** on numérote les douze fuseaux de 1 à 12, en commençant par le secteur d'appui et en progressant dans le sens du coulissement.

### Résultat final

Le patron déplié montre un rectangle de $194{,}8 \times 48$ mm traversé par six segments parallèles de pente $0{,}123$, décalés horizontalement de $64{,}9$ mm. Les douze fuseaux sont répartis selon quatre zones de densité différente, matérialisées par des hachures distinctes.

### Exercice 2 — Calcul du pas pour un déplacement axial imposé

## Énoncé rappelé
Une machine fictive impose à la bague un déplacement axial de $40$ mm pour un tour complet de l'axe. On demande le pas de spirale adapté, puis le nombre de tours de la cloison sur une largeur $L = 60$ mm.

## Question 1 — Choix du pas

**Principe :** la cloison hélicoïdale est solidaire de la bague (fixe dans le manchon). Pour qu'elle « accompagne exactement » le déplacement axial sans forcer ni migrer, il faut que la trace de la cloison sur l'axe en mouvement corresponde géométriquement à l'hélice du mouvement combiné rotation + translation.

Si l'axe avance de $40$ mm en un tour complet, l'hélice du mouvement a pour pas $40$ mm. La cloison doit épouser cette hélice, donc adopter **le même pas** :
$$\boxed{p = 40 \text{ mm}}.$$

**Justification en termes de sollicitations :** un pas plus court ($p < 40$ mm) obligerait la cloison à « rattraper » le coulissement en cisaillant la matière dans le sens axial ; un pas plus long ($p > 40$ mm) laisserait la matière migrer vers l'aval. L'égalité $p = \Delta z_{\text{tour}}$ garantit que le compartiment suit le mouvement sans effort parasite.

## Question 2 — Nombre de tours sur $L = 60$ mm

Le nombre de tours est le rapport de la largeur par le pas :
$$n = \frac{L}{p} = \frac{60}{40} = 1{,}5 \text{ tour}.$$

$$\boxed{n = 1{,}5 \text{ tour}}.$$

**Conséquence pratique importante :** la cloison ne se referme pas sur elle-même. Après un tour complet ($360°$), elle a parcouru $40$ mm axialement ; après un demi-tour supplémentaire ($180°$), elle a encore parcouru $20$ mm, atteignant la cote $60$ mm. Son point de départ et son point d'arrivée se retrouvent donc à **$180°$ l'un de l'autre** sur la circonférence.

Il faut par conséquent prévoir :
- un raccord par couture au point de départ,
- un raccord par couture au point d'arrivée,
- ces deux raccords étant décalés de $180°$ (et non alignés), ce qui impose deux fonds de couloir distincts.

## Prolongement — Pas apparent et angle d'hélice

Avec trois cloisons décalées de $120°$ et $p = 40$ mm, le **pas apparent** devient :
$$\frac{p}{3} = \frac{40}{3} \approx 13{,}3 \text{ mm}.$$

L'angle d'hélice sur la face interne ($d_{\text{int}} = 62$ mm, $C \approx 194{,}8$ mm) vaut :
$$\alpha_{\text{int}} = \arctan\!\left(\frac{p}{C}\right) = \arctan\!\left(\frac{40}{194{,}8}\right) \approx 11{,}6°.$$

À cet angle, l'approximation du patron par une rondelle plate (valable à $7°$) commence à s'éloigner de l'hélicoïde vraie : un tissu légèrement extensible dans les deux sens devient préférable, ou bien une découpe en trapèzes assemblés.

## Vérification — Cas limites
- Si $L$ était un multiple entier de $p$ (par exemple $L = 80$ mm avec $p = 40$ mm), on aurait $n = 2$ tours exactement, et la cloison se refermerait parfaitement : pas de couture de raccord nécessaire.
- Si $L < p$ (par exemple $L = 30$ mm avec $p = 40$ mm), la cloison n'effectuerait même pas un tour complet : elle serait alors un simple segment oblique, peu efficace contre la migration.

### Exercice 3 — Attribution des densités de rembourrage selon les secteurs

## Rappel des données de la fiche 23

- Secteur d'appui ($0°$ à $90°$) : feutre de polyester aiguilleté, $\rho_1 = 42$ kg/m³, remplissage 90 %.
- Secteurs latéraux ($90°$–$180°$ et $270°$–$360°$) : mousse polyuréthane à cellules ouvertes, $\rho_2 = 28$ kg/m³, remplissage 80 %.
- Secteur de dégagement ($180°$ à $270°$) : fibres creuses siliconées, $\rho_3 = 15$ kg/m³, remplissage 50 % (poche d'air).

## Question 1 — Justification de la différence entre appui et dégagement

**Réponse modèle :**

> Le secteur d'appui subit la compression radiale maximale : l'axe y appuie fortement contre la face interne de la bague. Il faut donc un rembourrage dense ($42$ kg/m³) et fortement tassé (90 %) pour résister à l'écrasement, maintenir un jeu résiduel et empêcher le contact direct axe/manchon. À l'opposé, le secteur de dégagement n'est presque pas comprimé : y loger la même densité rendrait la bague inutilement rigide et gênerait la rotation. On y place au contraire une matière très légère ($15$ kg/m³) et peu tassée (50 %) qui joue le rôle de poche d'air — un volume de compression résiduel permettant à la bague de se déformer sans raidissement brutal, et qui sert aussi de rappel élastique.

**Pourquoi une densité unique serait insuffisante (argument à mentionner) :** les deux sollicitations (compression radiale et rappel élastique) ne sont pas uniformément réparties autour de la bague. Une densité unique serait un compromis perdant :
- trop dense partout → la bague devient dure, la rotation est freinée, le dégagement ne peut plus jouer son rôle de soufflet ;
- trop légère partout → le secteur d'appui s'écrase, le jeu radial disparaît, des plis morts apparaissent rapidement.

La sectorisation permet d'apporter **la juste rigidité au juste endroit**.

## Question 2 — Densité intermédiaire pour les secteurs latéraux

**Réponse modèle :**

> On propose $\rho_2 = 28$ kg/m³ pour les secteurs latéraux, soit une valeur comprise entre $15$ et $42$ kg/m³. Ces secteurs sont le siège du **cisaillement axial** dû au coulissement : les fibres y sont tirées longitudinalement. Il faut une densité suffisante pour que la matière ait assez de cohésion interne pour transmettre l'effort axial à la cloison hélicoïdale, sans quoi le rembourrage fuirait vers l'aval (syndrome de la chaussette lavée). Mais il faut aussi conserver une certaine souplesse pour ne pas transmettre un effort trop brutal à la cloison, qui risquerait de se cisailler ou de se décoller aux points de thermocollage. La valeur de $28$ kg/m³, associée à un remplissage de 80 %, réalise ce compromis : tenue mécanique correcte sous cisaillement, et souplesse suffisante pour accompagner la translation.

**Critères d'une bonne réponse (pour auto-évaluation) :**
1. La densité proposée est strictement comprise entre $15$ et $42$ kg/m³ (de l'ordre de $25$ à $32$ kg/m³ est raisonnable).
2. L'argument mentionne explicitement le **cisaillement axial** comme sollicitation dominante dans ces secteurs.
3. L'argument explique la double exigence : cohésion suffisante (contre la migration) **et** souplesse suffisante (contre la rupture de cloison).
4. Le taux de remplissage peut être discuté (80 % est cohérent : au-delà, on rigidifie ; en deçà, on favorise la migration).

## Remarque — Surépaisseur locale et densité

La fiche 23 mentionne une surépaisseur de feutre cousue à $45°$ du secteur d'appui, là où l'âme acier concentre la charge. Il faut bien distinguer cette **surépaisseur** (ajout local de matière, donc d'épaisseur) d'une quatrième densité : le matériau reste le feutre à $42$ kg/m³. Cette précision évite une erreur fréquente de lecture qui conduirait à annoncer quatre densités au lieu de trois.

### Exercice 4 — Prompt d'image

## Corrigé de l'exercice 4 — Prompt d'image

### Objectif

Rédiger un prompt en anglais pour générer une illustration technique fidèle à la géométrie décrite dans le chapitre 16 : une bague souple à cloisons hélicoïdales, dépliée à plat, avec les fuseaux colorés selon la densité de rembourrage.

### Structure du prompt

Le prompt doit contenir les éléments suivants :
1. **Type d'image** : dessin technique industriel, vue éclatée
2. **Objet principal** : bague annulaire dépliée en rectangle
3. **Cloisons** : trois hélices parallèles décalées de $120°$
4. **Fuseaux** : douze compartiments colorés selon trois niveaux de densité
5. **Axe composite** : coupe transversale montrant l'âme acier et la chemise polymère
6. **Dimensions** : cartouche avec les cotes principales
7. **Style** : traits fins, fond blanc, annotations techniques

### Prompt proposé

```
Technical drawing, exploded view, flat-unrolled annular soft ring shown as a rectangle 
194.8 × 48 mm, three parallel helical baffles offset 120 degrees drawn as six straight 
diagonal segments of slope 0.123, twelve elongated spindle-shaped compartments color-coded 
by foam density: dark grey for 42 kg/m³ (support sector 0-90°), medium grey for 28 kg/m³ 
(lateral sectors 90-180° and 270-360°), light grey for 15 kg/m³ (release sector 180-270°), 
plus one local reinforcement patch at 45° in the support sector. Below the unrolled ring: 
composite shaft cross-section showing steel core and polymer sleeve. Dimension callouts in 
legend box: inner diameter 62 mm, outer diameter 94 mm, axial width 48 mm, helix pitch 24 mm, 
three baffles. White background, fine-line industrial drafting style, blueprint annotations, 
vector-like clean rendering, no photorealism, technical precision.
```

### Justification des choix

- **Dimensions explicites** : le prompt mentionne $194{,}8 \times 48$ mm pour le rectangle déplié, cohérent avec $C = \pi \times 62 \approx 194{,}8$ mm et $L = 48$ mm.
- **Trois cloisons, pas six** : le prompt précise « three parallel helical baffles » pour éviter que le générateur n'ajoute des contre-hélices.
- **Pente calculée** : la valeur $0{,}123$ correspond à $p/C = 24/194{,}8$, ce qui guide le tracé des diagonales.
- **Trois densités** : le chapitre prescrit $42$, $28$ et $15$ kg/m³ (la surépaisseur locale est une épaisseur, non une quatrième densité).
- **Secteurs angulaires** : les plages $0°$-$90°$, $90°$-$180°$, etc., permettent au générateur de positionner correctement les couleurs.
- **Axe composite** : la mention « steel core and polymer sleeve » correspond à la fiche 23.
- **Style technique** : les termes « industrial drafting », « blueprint annotations », « vector-like » orientent vers un rendu de plan technique plutôt qu'une illustration artistique.

### Critères d'une bonne réponse

1. **Fidélité géométrique** : le prompt doit permettre de produire une image où les trois cloisons sont bien parallèles et décalées de $120°$, et où les douze fuseaux sont visibles.
2. **Cohérence des dimensions** : toutes les cotes mentionnées ($62$, $94$, $48$, $24$ mm) doivent correspondre aux valeurs de la fiche 23.
3. **Clarté des densités** : les trois niveaux de gris (ou couleurs) doivent être distincts et associés aux bonnes valeurs ($42$, $28$, $15$ kg/m³).
4. **Style approprié** : le résultat doit ressembler à un dessin technique industriel, pas à une photographie ou une illustration fantaisiste.
5. **Annotations lisibles** : le cartouche doit contenir les dimensions principales de manière lisible.

### Adaptation selon l'outil

Selon le générateur d'images utilisé, on peut :
- Ajouter des détails sur l'épaisseur des cloisons ($0{,}12$ mm, nylon ripstop)
- Préciser le type de hachure ou de texture pour chaque densité
- Demander une vue en coupe supplémentaire montrant l'épaisseur radiale de $16$ mm
- Ajouter des flèches indiquant le sens du coulissement et de la rotation

L'essentiel est que l'image produite reste un outil de travail fidèle à la géométrie du chapitre, et non une interprétation libre.

## Chapitre 17 — Patron du manchon à fente et recouvrement tournant

### Exercice 1 — Développer un manchon de rayon 25 mm sur 270° et tracer le rabat

## Corrigé détaillé

### Étape 1 — Calcul du rayon moyen

On applique la formule du chapitre :

$$r_m = r + j + \frac{t}{2}$$

Avec $r = 25\,\text{mm}$, $j = 1\,\text{mm}$, $t = 1{,}2\,\text{mm}$ :

$$r_m = 25 + 1 + \frac{1{,}2}{2} = 25 + 1 + 0{,}6 = 26{,}6\,\text{mm}$$

> **Pourquoi la fibre neutre ?** La face interne (au contact de l'arbre) est plus courte que la face externe. Développer au rayon nominal $r$ sous-estimerait la longueur réelle de peau. On se place donc à mi-épaisseur, augmentée du jeu radial.

---

### Étape 2 — Conversion de l'angle de couverture en radians

L'angle de couverture est $\alpha = 270°$ :

$$\alpha_{\text{rad}} = 270 \times \frac{\pi}{180} = \frac{3\pi}{2} \approx 4{,}7124\,\text{rad}$$

---

### Étape 3 — Arc couvert sur 270°

$$L_{\text{couvert}} = r_m \cdot \alpha = 26{,}6 \times 4{,}7124 \approx 125{,}3\,\text{mm}$$

---

### Étape 4 — Largeur du rabat au repos

L'angle de recouvrement au repos est $\Delta\theta_0 = 40°$ :

$$\Delta\theta_{0,\text{rad}} = 40 \times \frac{\pi}{180} \approx 0{,}6981\,\text{rad}$$

$$e_0 = r_m \cdot \Delta\theta_0 = 26{,}6 \times 0{,}6981 \approx 18{,}6\,\text{mm}$$

---

### Étape 5 — Largeur utile du patron

$$L_{\text{utile}} = L_{\text{couvert}} + e_0 = 125{,}3 + 18{,}6 = 143{,}9\,\text{mm}$$

> **Point de contrôle atteint** : $L_{\text{utile}} = 143{,}9\,\text{mm}$.

La hauteur utile est donnée par la fiche 24 : $h = 60\,\text{mm}$. Le **rectangle utile** mesure donc $143{,}9 \times 60\,\text{mm}$.

---

### Étape 6 — Rectangle de coupe (avec marges)

On ajoute les marges prescrites :

| Côté | Marge | Justification |
|---|---|---|
| Bord sous-jacent (gauche, $A$) | $+6\,\text{mm}$ | Pli de renfort interne |
| Bord libre (droit, $B$) | $+4\,\text{mm}$ | Pli de renfort externe aminci |
| Haut | $+8\,\text{mm}$ | Couture de collier |
| Bas | $+8\,\text{mm}$ | Couture de collier |

$$L_{\text{coupe}} = 143{,}9 + 6 + 4 = 153{,}9\,\text{mm}$$
$$h_{\text{coupe}} = 60 + 8 + 8 = 76\,\text{mm}$$

> **Point de contrôle atteint** : rectangle de coupe $153{,}9 \times 76\,\text{mm}$.

---

### Étape 7 — Tracé à l'échelle 1:1

1. Tracer le rectangle utile $143{,}9 \times 60\,\text{mm}$ en **trait fort**. Nommer $A$ le bord gauche (sous-jacent) et $B$ le bord droit (libre).
2. Tracer le rectangle de coupe $153{,}9 \times 76\,\text{mm}$ en **trait fin**, centré verticalement sur le rectangle utile (débord de 8 mm en haut et en bas, 6 mm à gauche, 4 mm à droite).
3. Hachurer à 45° la **zone de rabat** : bande de $18{,}6\,\text{mm}$ adjacente au bord $B$, sur toute la hauteur utile. Légender « $\Delta\theta_0 = 40°$ ».
4. Arrondir les deux coins du rabat (côté $B$) avec un **rayon de 3 mm**.
5. Indiquer la **fenêtre angulaire** : $360° - 270° = 90°$, soit en degrés sur le cartouche, soit par une annotation « fenêtre 90° » en regard du bord sous-jacent.

---

### Résumé des résultats

| Grandeur | Valeur |
|---|---|
| Rayon moyen $r_m$ | $26{,}6\,\text{mm}$ |
| Arc couvert (270°) | $125{,}3\,\text{mm}$ |
| Rabat au repos $e_0$ | $18{,}6\,\text{mm}$ |
| Largeur utile | $143{,}9\,\text{mm}$ |
| Hauteur utile | $60\,\text{mm}$ |
| Rectangle de coupe | $153{,}9 \times 76\,\text{mm}$ |
| Fenêtre | $90°$ |

### Exercice 2 — Longueur d'arc à 270° et comparaison à ΔL ≈ rθ

## Corrigé détaillé

### Étape 1 — Conversion de 270° en radians

$$\theta = 270° = 270 \times \frac{\pi}{180} = \frac{3\pi}{2} \approx 4{,}7124\,\text{rad}$$

---

### Étape 2 — Arc au rayon nominal $r = 25\,\text{mm}$

$$s_1 = r \cdot \theta = 25 \times 4{,}7124 = 117{,}81\,\text{mm} \approx 117{,}8\,\text{mm}$$

---

### Étape 3 — Arc au rayon moyen $r_m = 26{,}6\,\text{mm}$

$$s_2 = r_m \cdot \theta = 26{,}6 \times 4{,}7124 = 125{,}35\,\text{mm} \approx 125{,}3\,\text{mm}$$

---

### Étape 4 — Écart absolu et relatif

$$\Delta s = s_2 - s_1 = 125{,}3 - 117{,}8 = 7{,}5\,\text{mm}$$

$$\frac{\Delta s}{s_1} = \frac{7{,}5}{117{,}8} \approx 0{,}0637 = 6{,}4\,\%$$

> **Confrontation au recouvrement minimal** : le recouvrement minimal admissible à $-25°$ vaut $e_{\min} = 7{,}0\,\text{mm}$. L'écart de $7{,}5\,\text{mm}$ dû au seul choix du rayon de développement est **supérieur** à ce recouvrement minimal. Un patron développé au rayon nominal $r$ produirait donc un rabat trop court : le manchon s'ouvrirait en position extrême. C'est la raison pour laquelle le chapitre insiste sur le développement à la fibre neutre $r_m$.

---

### Étape 5 — Comparaison avec la corde

La corde sous-tendant l'arc de 270° au rayon $r$ vaut :

$$c = 2r \cdot \sin\!\left(\frac{\theta}{2}\right) = 2 \times 25 \times \sin(135°) = 50 \times \frac{\sqrt{2}}{2} \approx 35{,}4\,\text{mm}$$

> **Pourquoi la corde n'a-t-elle aucun sens ici ?** La peau du manchon épouse la surface cylindrique de l'arbre : elle ne traverse pas l'intérieur du cylindre en ligne droite, elle s'enroule sur la paroi. La corde correspondrait à une matière qui quitterait la surface pour couper au plus court, ce qui est physiquement impossible pour un textile plaqué sous tension circonférentielle. La corde n'intervient donc jamais dans le patronage d'un manchon ; elle n'a de sens que pour un câble tendu entre deux points d'un cercle.

---

### Étape 6 — Signification du signe « ≈ »

Le signe « ≈ » employé dans les formules du chapitre ne traduit **pas** une incertitude sur la géométrie du cercle : la relation $s = r\theta$ est **exacte** pour un cercle mathématique. Il recouvre en réalité quatre sources d'écart entre la formule et la pièce réelle :

1. **Épaisseur de la matière** : la fibre neutre n'est pas strictement à mi-épaisseur ; elle dépend du module en traction/compression du textile et se déplace légèrement lors de l'enroulement.
2. **Jeu radial $j$** : le jeu n'est pas parfaitement constant sur toute la circonférence ; il varie avec la gravité, le poids de la peau, les tolérances de l'arbre.
3. **Arrondis numériques** : $4{,}7124$ est un arrondi de $3\pi/2$ ; $r_m = 26{,}6$ est un arrondi au dixième.
4. **Comportement du textile** : un tissé enduit n'est pas une surface mathématique. Il se déforme en biais, ses fils s'écartent, son enduit s'étire légèrement. Le patron donne une géométrie nominale ; la matière introduit son propre écart.

> **Conclusion** : le « ≈ » signale que la formule géométrique est exacte mais que son application à un textile réel introduit des écarts d'origine technologique, et non mathématique. C'est pourquoi les cotes sont données au dixième de millimètre et vérifiées au banc (chapitre 23), et non revendiquées comme des valeurs absolues.

---

### Résumé des résultats

| Grandeur | Valeur |
|---|---|
| Angle en radians | $4{,}7124\,\text{rad}$ |
| Arc au rayon $r = 25\,\text{mm}$ | $117{,}8\,\text{mm}$ |
| Arc au rayon $r_m = 26{,}6\,\text{mm}$ | $125{,}3\,\text{mm}$ |
| Écart absolu | $7{,}5\,\text{mm}$ |
| Écart relatif | $+6{,}4\,\%$ |
| Corde à 270° (pour $r = 25$) | $35{,}4\,\text{mm}$ |

### Exercice 4 — Écrire le prompt négatif de la fiche 24

## Corrigé détaillé — Exemple de réponse modèle

> L'exercice est ouvert : plusieurs formulations sont recevables, pourvu qu'elles respectent les consignes (huit interdits minimum, une phrase de justification par interdit, couverture des six thèmes imposés, phrase de cartouche finale). Le corrigé ci-dessous propose une réponse modèle complète.

---

### Prompt négatif proposé

1. **Pas de tube fermé sans fente.**
   *Défaut prévenu :* un manchon fermé est une liaison impossible sous torsion relative ; le dessiner fermé masque la nature même de la solution (la fente comme liberté de glissement).

2. **Pas de rendu 3D en perspective ni de photoréalisme.**
   *Défaut prévenu :* la perspective déforme les proportions angulaires et empêche la lecture directe des cotes ; le patron doit rester une planche technique à l'échelle 1:1, lue à plat.

3. **Pas de main, de visage ni de personnage.**
   *Défaut prévenu :* la planche décrit une pièce, pas un opérateur ; une présence humaine détourne l'attention et introduit une échelle implicite contradictoire avec l'échelle réelle du patron.

4. **Pas de flèche de glissement double ou non légendée.**
   *Défaut prévenu :* le rabat a un sens unique, dicté par la règle de l'aval. Une double flèche laisserait croire à une symétrie qui n'existe pas et conduirait à un montage à contresens, donc à un becquetage systématique.

5. **Pas de couture, rivet, œillet ou agrafe traversant la bande balayée.**
   *Défaut prévenu :* tout point dur dans la garde de glissement (0–32 mm depuis le bord sous-jacent) raye la face opposée du rabat et amorce une déchirure en quelques cycles.

6. **Pas de rabat couché à contresens du glissement dominant.**
   *Défaut prévenu :* un rabat à contresens se soulève, becquette, et s'arrache ; c'est l'erreur de montage la plus fréquente et la plus destructrice.

7. **Pas d'échelle absente ni d'unités inventées.**
   *Défaut prévenu :* sans échelle explicite (1:1) et sans unités (mm, degrés), le lecteur ne peut ni imprimer le patron ni le reporter sur matière ; la planche devient un dessin décoratif.

8. **Pas de mention de performance garantie (durée de vie, étanchéité, nombre de cycles).**
   *Défaut prévenu :* les performances d'un manchon textile dépendent du couple exact de matières, du montage et du banc d'essai ; annoncer un chiffre sans mesure relève de la promesse, non du patronage.

9. **Pas de logo, de marque ni de lettrage décoratif.**
   *Défaut prévenu :* le cartouche ne doit contenir que les données techniques ($r_m$, $\alpha$, $\Delta\theta_0$, $\phi_{\max}$, échelle, unités) ; tout élément ornemental brouille la lecture et peut être confondu avec un repère de montage.

10. **Pas de cotes illisibles, superposées ou sans flèche de rappel.**
    *Défaut prévenu :* une cote mal placée est pire qu'une absence de cote, car elle induit une erreur de coupe silencieuse ; chaque cote doit être lisible, fléchée, et exprimée dans les unités du cartouche.

---

### Phrase de cartouche finale

> « Ce patron décrit une machine fictive (*PÉLICAN-3*, bras de démonstration de cet atlas). Ses cotes sont des valeurs nominales calculées à la fibre neutre ; elles ne garantissent aucune performance en service et doivent être vérifiées au banc, selon le protocole du chapitre 23, sur le couple exact de matières retenu. »

---

### Critères d'une bonne réponse

Une réponse complète à cet exercice doit satisfaire les critères suivants :

- **Nombre** : au moins huit interdits distincts (l'exemple en propose dix).
- **Couverture thématique** : les six thèmes imposés doivent être couverts — (a) fente absente, (b) perspective trompeuse, (c) sens de glissement ambigu, (d) couture dans la bande balayée, (e) absence d'échelle, (f) performance non mesurée.
- **Justification** : chaque interdit est assorti d'une phrase expliquant le défaut de lecture ou de fabrication qu'il prévient — et non d'une simple paraphrase de l'interdit.
- **Cohérence technique** : les interdits renvoient aux notions du chapitre (règle de l'aval, garde de glissement, fibre neutre, recouvrement minimal) sans inventer de référence extérieure.
- **Cartouche** : la phrase finale rappelle le statut fictif de la machine et renvoie explicitement au protocole de vérification du chapitre 23.
- **Langue** : français technique, sans marque, sans artiste réel, sans nom d'outil.

## Chapitre 18 — La vis et l'écrou : naissance de la peau spiralée

### Exercice 1 — Déplier un tour de vis de rayon 18 mm et mesurer la longueur de la spire

**Objectif.** Passer du cylindre enroulé au rectangle développé, puis en déduire la longueur réelle d'une spire.

**Étape 1 — Calculer la circonférence de référence $C$.**
Le rayon de référence est donné : $R = 18\,\text{mm}$. La circonférence du cylindre fictif sur lequel on développe vaut :
$$C = 2\pi R = 2\pi \times 18 = 36\pi \approx 113{,}10\,\text{mm}.$$ 
C'est la largeur du rectangle que l'on va tracer.

**Étape 2 — Identifier la hauteur du rectangle.**
La hauteur correspond à l'avance axiale d'un tour complet, c'est-à-dire au pas $p$. La fiche 25 impose :
$$p = 12\,\text{mm}.$$
⚠️ **Piège fréquent.** Un étudiant pressé reporte parfois la valeur $18\,\text{mm}$ (le rayon) comme hauteur du rectangle, parce qu'il confond « rayon » et « pas ». Le rectangle obtenu mesure alors $113{,}10 \times 18$ au lieu de $113{,}10 \times 12$, et la diagonale dépasse $114{,}5\,\text{mm}$. Avant tout traçage, vérifier que la hauteur est bien $p = 12\,\text{mm}$ et non $R = 18\,\text{mm}$.

**Étape 3 — Calculer la longueur de la spire $L_1$.**
Sur le développement, l'hélice d'un tour devient la diagonale du rectangle $C \times p$. Le théorème de Pythagore donne :
$$L_1 = \sqrt{C^2 + p^2} = \sqrt{113{,}10^2 + 12^2}.$$
Détail numérique :
- $C^2 = 113{,}10^2 \approx 12\,791{,}61$,
- $p^2 = 12^2 = 144$,
- $C^2 + p^2 \approx 12\,935{,}61$,
- $L_1 \approx \sqrt{12\,935{,}61} \approx 113{,}73\,\text{mm}$.

On retient donc :
$$\boxed{L_1 \approx 113{,}73\,\text{mm}}.$$

**Étape 4 — Vérification expérimentale au cordeau.**
- Tracer le rectangle $113{,}10 \times 12$ sur papier millimétré, avec un crayon bien taillé.
- Tendre un cordeau fin (ou un fil à coudre non élastique) entre les deux coins opposés.
- Reporter la longueur obtenue sur une règle graduée.

**Valeur attendue.** La mesure doit tomber entre $113{,}5\,\text{mm}$ et $114{,}0\,\text{mm}$, selon l'épaisseur du trait et la tension du cordeau. L'écart de $\pm 0{,}25\,\text{mm}$ par rapport à la valeur calculée est acceptable pour un tracé manuel.

**Interprétation physique.** La vis avance axialement de seulement $12\,\text{mm}$ par tour, mais la peau qui l'accompagne doit mesurer $113{,}73\,\text{mm}$. La matière est donc presque entièrement circonférentielle : l'angle d'hélice est faible ($\alpha \approx 6{,}06°$), ce qui explique pourquoi un petit déplacement axial mobilise beaucoup de longueur de bande. C'est cette disproportion qui rend la peau spiralée si douce à piloter.

### Exercice 2 — Calculer l'allongement d'une spire pour un demi-tour supplémentaire

**Objectif.** Comprendre que l'expression « ajouter un demi-tour » admet deux lectures physiques différentes, et identifier laquelle s'applique selon le montage.

---

**Première lecture : ajout d'un demi-tour de *chemin* à pas constant.**

On conserve le même cylindre ($R = 18\,\text{mm}$, $p = 12\,\text{mm}$) et on fait parcourir à la peau un tour et demi au lieu d'un tour. La longueur devient :
$$L' = 1{,}5 \, L_1 = 1{,}5 \times 113{,}73 \approx 170{,}60\,\text{mm}.$$
L'accroissement est :
$$\Delta L = L' - L_1 = 0{,}5 \, L_1 \approx 56{,}87\,\text{mm},$$
soit un allongement relatif de :
$$\frac{\Delta L}{L_1} = 0{,}5 = \mathbf{+\,50\,\%}.$$

**Interprétation.** Un textile de gaine ne supporte pas $50\,\%$ d'extension élastique. Cet « allongement » n'est donc pas une déformation à imposer à la matière : c'est une **longueur de peau à prévoir au patron**, sous forme d'une réserve de spire qui se déplie au besoin sans étirer le tissu. C'est le principe du montage *solidaire de l'écrou avec réserve de torsion*.

---

**Deuxième lecture : augmentation du pas à nombre de tours constant.**

On garde cette fois une seule spire, le même rayon $R = 18\,\text{mm}$, mais on impose à cette spire une avance axiale plus grande : $p$ passe de $12\,\text{mm}$ à $18\,\text{mm}$ (un demi-pas supplémentaire sur un seul tour). La longueur devient :
$$L'' = \sqrt{C^2 + p'^2} = \sqrt{113{,}10^2 + 18^2}.$$
Détail :
- $18^2 = 324$,
- $C^2 + p'^2 = 12\,791{,}61 + 324 = 13\,115{,}61$,
- $L'' \approx \sqrt{13\,115{,}61} \approx 114{,}52\,\text{mm}$.

L'accroissement n'est plus que :
$$\Delta L = L'' - L_1 = 114{,}52 - 113{,}73 = 0{,}79\,\text{mm},$$
soit un allongement relatif de :
$$\frac{0{,}79}{113{,}73} \approx 0{,}0069 = \mathbf{+\,0{,}69\,\%}.$$

**Interprétation.** La peau n'est pratiquement pas étirée : c'est seulement l'inclinaison de la diagonale qui change. Un millimètre de pas supplémentaire coûte $\sin\alpha \approx 0{,}106\,\text{mm}$ de longueur (formule différentielle $\mathrm{d}L = \sin\alpha \cdot \mathrm{d}p$ rappelée dans le chapitre).

---

**Quelle lecture s'applique à la fiche 25 ?**

La fiche 25 décrit une gaine **vissée sur la vis**, c'est-à-dire solidaire du filet. Le pas de la vis reste $p = 12\,\text{mm}$ en permanence, et la peau n'est pas appelée à s'étirer. La situation pertinente est donc la **deuxième lecture** : toute variation axiale (jeu, dilatation) se traduit par un changement d'inclinaison infinitésimal, absorbé sans tension.

La **première lecture** s'applique au montage avec *réserve de torsion* (fiche 26 et variantes), où la peau doit « payer » l'avance de l'écrou en dépliant des spires supplémentaires. Dans ce cas, on ne demande pas au textile de s'étirer de $50\,\%$ : on prévoit dès la coupe une réserve de $0{,}5\,L_1$ (soit $\approx 57\,\text{mm}$) sous forme d'une spire supplémentaire au repos.

**Règle de décision à retenir.**
- Si le demi-tour ajoute du **chemin autour de l'axe** → il faut de la *longueur* (réserve de spire).
- Si le demi-tour ajoute de l'**avance axiale sur un tour déjà là** → il faut seulement un peu d'*inclinaison* (déformation négligeable).

$$\boxed{\text{Fiche 25 (gaine vissée) : deuxième lecture, } +0{,}69\,\%.}$$

### Exercice 3 — Comparer les fiches 25 et 26 selon le nombre de spires et l'encombrement

**Objectif.** Construire un tableau comparatif lisible et en tirer une conclusion honnête sur le coût spatial de la course lente.

**Étape 1 — Extraire les valeurs des fiches.**

*Fiche 25* (gaine spiralée classique, pas unique de $12\,\text{mm}$) :
- course par tour : $12\,\text{mm}$,
- course totale : $72\,\text{mm}$,
- nombre de tours : $6$,
- encombrement axial : $\approx 72\,\text{mm}$,
- diamètre extérieur : $42{,}6\,\text{mm}$.

*Fiche 26* (peau à spires doubles différentielles, pas A = $12\,\text{mm}$, pas B = $13\,\text{mm}$) :
- course par tour : $13 - 12 = 1\,\text{mm}$,
- course totale : $12\,\text{mm}$,
- nombre de tours : $12$,
- encombrement axial : $12 \times 13 = 156\,\text{mm}$,
- diamètre extérieur : $47{,}6\,\text{mm}$.

**Étape 2 — Construire le tableau.**

| Grandeur | Fiche 25 | Fiche 26 | Rapport 26 / 25 |
|---|---|---|---|
| Course par tour | $12\,\text{mm}$ | $1\,\text{mm}$ | $\approx 1/12$ |
| Course totale | $72\,\text{mm}$ | $12\,\text{mm}$ | $\approx 1/6$ |
| Nombre de tours | $6$ | $12$ | $\times 2$ |
| Encombrement axial | $\approx 72\,\text{mm}$ | $\approx 156\,\text{mm}$ | $\approx 2{,}2$ |
| Diamètre extérieur | $42{,}6\,\text{mm}$ | $47{,}6\,\text{mm}$ | $+5\,\text{mm}$ |
| Rapport encombrement / course | $\approx 1$ | $\approx 13$ | $\times 13$ |

**Étape 3 — Vérifier la cohérence des ordres de grandeur.**

- Fiche 25 : $72\,\text{mm}$ de course dans $72\,\text{mm}$ d'espace, soit un rapport proche de $1$ (cas idéal d'une vis classique).
- Fiche 26 : $12\,\text{mm}$ de course dans $156\,\text{mm}$ d'espace, soit $156 / 12 = 13$. Le chapitre annonce explicitement ce rapport : « la course lente s'achète environ treize fois plus d'espace axial ».
- Le diamètre gagne $47{,}6 - 42{,}6 = 5{,}0\,\text{mm}$, ce qui correspond à l'épaisseur cumulée des deux bandes superposées ($2{,}3 + 0{,}4 + 2{,}3 = 5{,}0\,\text{mm}$) comparée à la peau unique de $2{,}5\,\text{mm}$.

**Étape 4 — Conclure par une phrase de synthèse.**

> La fiche 26 ne fait **pas** gagner de place : elle échange douze fois plus d'espace axial et $2{,}5\,\text{mm}$ de rayon supplémentaire contre une course dix fois plus lente. Ce compromis est justifié uniquement lorsque la languette de l'écrou doit se déplacer très peu par tour (réglage fin, rattrapage de jeu) ; il ne l'est pas si l'on cherche un gain de compacité.

**Critère d'une bonne réponse.** Le tableau doit contenir les six lignes ci-dessus avec les bonnes unités. La phrase de conclusion doit contredire explicitement l'intuition « course lente = gain de place » et citer au moins le rapport $\approx 13$ pour justifier l'arbitrage.

### Exercice 4 — Écrire en anglais le prompt d'image de la fiche 26

**Objectif.** Rédiger un prompt d'image technique en anglais, suffisamment précis pour qu'un outil de génération produise une illustration fidèle aux valeurs numériques de la fiche 26, sans promettre de résultat industriel ni invoquer de référence réelle.

**Étape 1 — Identifier les éléments à décrire.**

Le prompt doit contenir :
- le **type d'image** (dessin technique, pas une photo) ;
- le **sujet** (peau spiralée sur vis fictive différentielle) ;
- les **valeurs numériques de la fiche 26** : $R = 18\,\text{mm}$, pas A = $12\,\text{mm}$, pas B = $13\,\text{mm}$, battement = $1\,\text{mm/tour}$, angles $6{,}06°$ et $6{,}56°$ ;
- la **languette souple de l'écrou**, pièce fonctionnelle du montage ;
- le **patron développé** (trois diagonales parallèles, repères de pas) ;
- des **contraintes de style** (pas de brillance photoréaliste, pas de logo, pas de texte autre que les cotes).

**Étape 2 — Exclure toute référence réelle.**

Aucun nom de marque, aucun artiste, aucun outil d'IA, aucune institution. Le style doit être décrit par ses qualités visuelles (« graphite lines on warm paper ») et non par un auteur.

**Étape 3 — Rédiger le prompt en anglais technique.**

```text
Technical textile pattern illustration, exploded view of a helical skin on a
fictitious differential screw, radius 18 mm, two interlaced spiral bands on the
same cylinder: band A with 12 mm pitch, band B with 13 mm pitch, same winding
sense. Show the slow 1 mm per turn beat as a narrow highlighted crossing band,
and a small flexible tab attached to a sliding nut at that crossing. Include a
developed flat pattern below with three parallel diagonals and pitch marks,
angle labels 6.06 and 6.56 degrees, subtle padding cross-baffles, clean
engineering drawing style, graphite lines on warm paper, measured dimensions,
no photorealistic metal shine, no logos, no text beyond dimension labels.
```

**Étape 4 — Relire et vérifier la cohérence numérique.**

On contrôle ligne par ligne :
- « radius 18 mm » → conforme à la fiche ($R = 18\,\text{mm}$) ;
- « 12 mm pitch » et « 13 mm pitch » → conforme aux pas A et B ;
- « 1 mm per turn beat » → conforme à $p_B - p_A = 1\,\text{mm}$ ;
- « 6.06 and 6.56 degrees » → conforme aux angles $\alpha_A$ et $\alpha_B$ de la fiche ;
- aucune mention d'un pas de $24\,\text{mm}$ (erreur classique consistant à confondre vis différentielle et vis bifilaire à $180°$).

**Critères d'une bonne réponse.**
1. Le prompt est rédigé en anglais technique, sans phrase rédigée en français.
2. Toutes les valeurs numériques citées correspondent exactement à celles de la fiche 26.
3. Aucun nom de marque, d'artiste ou d'outil n'apparaît.
4. Le prompt interdit explicitement les éléments trompeurs (brillance métal, logos, cotes fantaisistes).
5. Une courte note de relecture accompagne le prompt pour rappeler qu'une image qui « fait joli » mais affiche un pas erroné (par exemple $24\,\text{mm}$ au lieu de $1\,\text{mm}$) ne documente rien : le dessin technique est ici une étape de vérification, pas une décoration.

**Exemple de phrase de relecture type.**
> Avant d'utiliser ce prompt, je vérifie que chaque chiffre qu'il contient figure bien dans la fiche. Une image qui dessinerait un pas de $24\,\text{mm}$ au lieu d'un battement de $1\,\text{mm}$ préparerait une mauvaise conversation avec le mécanicien : le dessin n'est pas une décoration du chapitre, c'est déjà une vérification.

## Chapitre 21 — Rembourrage qui encaisse la fin de course de l'écrou

### Exercice 1 — Calcul des tassements relatifs

**Données de l'énoncé**

- Épaisseur initiale du rembourrage : $e_0 = 18\ \text{mm}$
- Jeu de fin de course en translation : $j_t = 6\ \text{mm}$
- Jeu de fin de course en rotation : $j_r = 0{,}15\ \text{rad}$
- Angle d'hélice au rayon moyen : $\alpha_{\text{hélice}} = 7{,}2°$

---

**Étape 1 — Tassement axial relatif $\varepsilon_{c\_\text{axial}}$**

Par définition donnée dans le chapitre, le tassement axial relatif est le rapport entre le raccourcissement axial (ici le jeu de fin de course en translation, qui correspond à la course disponible avant arrêt complet) et l'épaisseur initiale du rembourrage :

$$\varepsilon_{c\_\text{axial}} = \frac{j_t}{e_0}$$

Application numérique :

$$\varepsilon_{c\_\text{axial}} = \frac{6\ \text{mm}}{18\ \text{mm}} = \frac{1}{3} \approx 0{,}333$$

Soit environ **33,3 % de compression axiale**. Les deux unités (mm) se simplifient : $\varepsilon_{c\_\text{axial}}$ est bien une grandeur sans dimension.

---

**Étape 2 — Conversion de l'angle d'hélice en radians**

Le chapitre indique que $\varepsilon_{c\_\text{angulaire}}$ est le rapport entre la rotation subie ($j_r$, déjà en radians) et l'angle d'hélice. Le numérateur et le dénominateur doivent être dans la même unité. On convertit donc $\alpha_{\text{hélice}}$ :

$$\alpha_{\text{hélice}}\ (\text{rad}) = 7{,}2 \times \frac{\pi}{180}$$

$$\alpha_{\text{hélice}} \approx 7{,}2 \times 0{,}017453 \approx 0{,}1257\ \text{rad}$$

---

**Étape 3 — Tassement angulaire relatif $\varepsilon_{c\_\text{angulaire}}$**

Par définition du chapitre :

$$\varepsilon_{c\_\text{angulaire}} = \frac{j_r}{\alpha_{\text{hélice}}}$$

Application numérique :

$$\varepsilon_{c\_\text{angulaire}} = \frac{0{,}15}{0{,}1257} \approx 1{,}19$$

Cela signifie que la surface d'impact subit une rotation environ **1,19 fois supérieure** à l'angle d'hélice initial.

---

**Résultats finaux**

$$\boxed{\varepsilon_{c\_\text{axial}} \approx 0{,}33 \quad (\text{soit } 33\,\%)}$$

$$\boxed{\varepsilon_{c\_\text{angulaire}} \approx 1{,}19}$$

---

**Vérification des ordres de grandeur**

- Le tassement axial de 33 % est cohérent avec l'exemple du chapitre (30 % pour $e_0 = 20\ \text{mm}$ et $j_t = 6\ \text{mm}$) : une épaisseur plus faible (18 mm au lieu de 20) donne logiquement un taux plus élevé.
- Le tassement angulaire de 1,19 est inférieur à celui de l'exemple du chapitre (1,72 pour un angle d'hélice de 5°). C'est cohérent : un angle d'hélice plus grand (7,2° au lieu de 5°) augmente le dénominateur, donc diminue le rapport, à $j_r$ identique.

**Erreurs fréquentes à éviter**

- Oublier la conversion en radians et calculer $0{,}15 / 7{,}2 \approx 0{,}021$, valeur sans signification physique (mélange degrés/radians).
- Inverser le rapport $\alpha_{\text{hélice}} / j_r$, ce qui donnerait une valeur inférieure à 1 alors que le chapitre précise que $\varepsilon_{c\_\text{angulaire}}$ représente le facteur multiplicatif de la rotation par rapport à l'angle d'hélice.

### Exercice 3 — Rédaction de points de vérification

## Corrigé de l'exercice 3 — Points de vérification par essai

### 1. Données du problème et calculs préliminaires

- Diamètre de l'écrou : $D_{\text{écrou}} = 100$ mm, donc rayon extérieur $R_{\text{ext}} = 50$ mm.
- Pas de la vis : $p = 20$ mm.
- Machine fictive : « Compresseur spiral ».

**Angle d'hélice au rayon extérieur** :

$$\alpha_{\text{ext}} = \arctan\!\left(\frac{p}{2\pi R_{\text{ext}}}\right) = \arctan\!\left(\frac{20}{2\pi \times 50}\right) = \arctan(0{,}0637) \approx 3{,}64° \approx 0{,}0635 \text{ rad}$$

**Remarque sur la comparaison avec la fiche 30** : la fiche 30 déclare un angle de $6{,}8°$ au rayon moyen de $30$ mm pour un pas de $12$ mm. Or, l'application de la formule $\alpha = \arctan(p / (2\pi R))$ avec $p = 12$ mm et $R = 30$ mm donne $\approx 3{,}64°$, et non $6{,}8°$. La valeur de $6{,}8°$ est une donnée de la fiche qui n'est pas cohérente avec la formule du chapitre. Pour l'exercice 3, nous nous en tenons au calcul direct : l'angle au rayon extérieur est $\approx 3{,}64°$.

Le rapport $p / R_{\text{ext}}$ est le même pour la fiche 30 ($12 / 40 = 0{,}30$ au rayon extérieur, ou $12 / 30 = 0{,}40$ au rayon moyen) et pour l'exercice 3 ($20 / 50 = 0{,}40$ au rayon extérieur). Si l'on compare au rayon moyen de la fiche 30 ($30$ mm), l'angle calculé serait le même ($\approx 3{,}64°$) en supposant un rayon moyen proportionnel. Nous ne pouvons donc pas conclure à une « composante translationnelle dominante » par simple comparaison à la valeur de $6{,}8°$ de la fiche, puisque cette valeur est elle-même incohérente avec la formule.

### 2. Cinq points de vérification par essai

Les points suivants sont formulés comme des observations à documenter, conformément à la méthode du chapitre (section « Points à vérifier par essai sans garantie de durée de vie »). Ils ne constituent pas des critères binaires de succès ou d'échec.

---

**Point 1 — Déformation résiduelle différentielle entre secteurs**

Après une série de dix impacts à vitesse nominale, mesurer l'épaisseur de la butée au repos dans chacun des secteurs angulaires. Observer si l'affaissement permanent est réparti de manière homogène ou s'il se concentre dans les secteurs qui reçoivent l'impact dans le sens de la rotation dominante. Noter la valeur de l'affaissement en millimètres pour chaque secteur, et cartographier la répartition circonférentielle de la déformation résiduelle.

*Ce qu'on cherche à comprendre* : le cloisonnement radial parvient-il à isoler les secteurs impactés, ou la déformation se propage-t-elle aux secteurs adjacents ? L'écrou arrivant en spiralant, certains secteurs sont-ils plus sollicités que d'autres selon le sens de rotation ?

---

**Point 2 — Migration différentielle des couches internes**

Après une série de trente impacts, palper la surface de la butée et, si possible, ouvrir un secteur témoin pour observer l'état des trois couches. Noter si la mousse superficielle, la mousse intermédiaire ou le feutre profond ont migré préférentiellement dans une direction (axiale, tangentielle, ou oblique). Documenter la localisation des vides et des accumulations de matière.

*Ce qu'on cherche à comprendre* : le gradient de densité (couches de densités croissantes de la surface vers la base) parvient-il à canaliser la déformation en profondeur, ou observe-t-on un mélange des couches sous l'effet du cisaillement tangentiel ? La composante rotatoire de l'impact (pas de $20$ mm, angle d'hélice $\approx 3{,}64°$) sollicite-t-elle davantage les interfaces entre couches qu'un impact purement axial ?

---

**Point 3 — Intégrité des nervures de cloisonnement après sollicitations cumulées**

Après des séries croissantes d'impacts ($12$, puis $25$, puis $40$, puis $60$, puis $100$ impacts), examiner visuellement les coutures de cloisonnement. Noter le nombre de coutures endommagées, leur position angulaire, et le type de dégradation (rupture de fil, déchirure de la toile, désolidarisation de la base). Documenter l'évolution du nombre de coutures endommagées en fonction du nombre cumulé d'impacts.

*Ce qu'on cherche à comprendre* : les nervures textiles résistent-elles au cisaillement tangentiel répété ? La dégradation est-elle progressive (quelques coutures à la fois) ou brutale (rupture en cascade) ? Le pas de $20$ mm, en imposant une composante translationnelle significative par tour, sollicite-t-il les nervures dans une direction oblique différente de celle d'un pas plus faible ?

---

**Point 4 — Échauffement localisé lors d'impacts rapprochés**

Pendant une série de dix impacts rapprochés (intervalles de moins de cinq secondes), mesurer la température de surface de la butée avant la série, immédiatement après, puis toutes les trente secondes pendant deux minutes. Noter l'élévation de température maximale, la localisation des points chauds (secteurs spécifiques, zones proches des nervures, centre ou périphérie), et la vitesse de retour à la température ambiante.

*Ce qu'on cherche à comprendre* : l'énergie cinétique combinée (translation à vitesse proportionnelle au pas de $20$ mm + rotation) est-elle dissipée de manière homogène dans le volume du rembourrage, ou se concentre-t-elle dans des zones restreintes ? Un échauffement localisé peut indiquer une sous-utilisation de certaines couches du gradient de densité, ou un frottement excessif entre l'écrou et la surface d'impact en coin de spirale.

---

**Point 5 — Usure asymétrique de la surface d'impact en coin de spirale**

Après une série de cinquante impacts, examiner la surface externe de la butée, en particulier la géométrie en dents de scie du coin de spirale. Observer si l'usure est homogène sur les huit secteurs, ou si elle prédomine sur les faces montantes (celles qui reçoivent l'écrou dans le sens de la rotation) par rapport aux faces descendantes. Noter la profondeur de l'abrasion, la présence éventuelle de traces de brûlure par friction, et l'évolution de la géométrie en dents de scie (arrondissement des arêtes, affaissement des pentes).

*Ce qu'on cherche à comprendre* : la surface en coin de spirale, qui oriente la réception de l'écrou, conserve-t-elle sa géométrie après des impacts répétés ? L'usure asymétrique modifie-t-elle l'angle effectif de réception, et donc la décomposition entre composante axiale et composante tangentielle de l'impact ? Cette observation informe sur la durée de vie fonctionnelle de la butée, au-delà de la simple intégrité structurelle.

---

### 3. Critères d'une bonne réponse

Une réponse complète à cet exercice doit :

- **Formuler les cinq points comme des observations à documenter**, et non comme des critères binaires (pas de « la butée est acceptable si… »).
- **Adapter les points au contexte spécifique** : écrou de $100$ mm, pas de $20$ mm, machine « Compresseur spiral ». Les points doivent refléter les particularités de cette géométrie (angle d'hélice, composantes translationnelle et rotatoire).
- **Couvrir les cinq aspects essentiels** mentionnés dans le chapitre : déformation résiduelle, intégrité des coutures, migration du rembourrage, usure de surface, comportement thermique.
- **Expliquer ce qu'on cherche à comprendre** pour chaque point, sans préjuger du résultat attendu.
- **Ne pas inventer de mesures** ni de valeurs numériques spécifiques aux essais (les valeurs calculées ci-dessus, comme l'angle d'hélice, sont des valeurs théoriques ; les résultats d'essais ne sont pas connus a priori).

### Exercice 4 — Prompt d'image pour la fiche 30

**Nature de l'exercice** : exercice ouvert de rédaction d'un prompt. On fournit un exemple de prompt abouti et les critères d'une bonne réponse.

---

**Réponse modèle — prompt rédigé en français**

« Rendu technique photoréaliste, précision quasi photographique. Une butée hélicoïdale de fin de course, installée sur une machine fictive de type translateur spiral dans un style steampunk industriel. La machine présente des engrenages en laiton poli, des tubulures en cuivre patiné, des rivets apparents et des cadrans analogiques. La butée, fixée en bout de vis par quatre œillets métalliques, est représentée **en coupe** afin de révéler sa structure interne : trois couches concentriques superposées de densités croissantes — une couche superficielle de mousse à cellules ouvertes claire et aérée, une couche intermédiaire de mousse réticulée plus dense, et une couche profonde de feutre de laine comprimé sombre et compacte. Huit nervures textiles verticales en toile de coton séparent les secteurs angulaires et sont visibles sur la tranche coupée. La surface d'impact supérieure n'est pas plane : elle forme un léger biseau en coin de spirale, incliné selon l'angle d'hélice de la vis. Éclairage en lumière rasante provenant de la gauche, créant des ombres portées nettes qui soulignent le relief des dents de la surface en coin de spirale et la texture des différentes couches. Atmosphère d'atelier de prototypage : établis en bois en arrière-plan flou, outils de mesure et bobines de fil disposés sur un plan de travail, poussière en suspension dans le faisceau de lumière, ambiance de travail minutieux et silencieux. Palette de couleurs dominée par les tons chauds du laiton, du cuivre et du bois, contrastant avec les gris et les écru des matériaux textiles. Profondeur de champ réduite, nette sur la butée et floue sur le contexte. »

---

**Critères d'une bonne réponse (grille d'auto-évaluation)**

1. **Respect des contraintes de l'énoncé** : le prompt mentionne explicitement la machine fictive de type translateur spiral, le style steampunk industriel, les engrenages en laiton, les tubulures en cuivre, la coupe montrant les trois couches et les nervures, l'éclairage rasant venant de la gauche, l'atelier de prototypage avec outils flous en arrière-plan, et le style photoréaliste avec précision sur les textures textiles.
2. **Ancrage dans les données de la fiche 30** : le prompt évoque les trois couches de densités différentes, les huit secteurs cloisonnés, les œillets de fixation, la surface en coin de spirale — sans inventer de caractéristiques absentes de la fiche.
3. **Structure progressive du prompt** : le prompt est organisé logiquement (sujet principal → détails structurels → éclairage → atmosphère → style), ce qui améliore l'interprétation par un modèle de génération d'image.
4. **Précision descriptive** : les matériaux sont nommés (laiton, cuivre, toile de coton, mousse, feutre), les couleurs évoquées, la profondeur de champ précisée — sans recours à des références externes, à des noms de logiciels, d'artistes réels ou d'outils d'IA.
5. **Cohérence technique** : la coupe est décrite de manière à être représentable (tranche visible montrant les couches empilées et les nervures verticales), et la surface en coin de spirale est mentionnée comme un biseau incliné, conformément au chapitre.
6. **Langue** : le prompt est rédigé en français, comme demandé.

---

**Variantes acceptables**

- Un prompt plus court qui couvre tous les éléments imposés sans fioritures est acceptable.
- Un prompt structuré par puces (sujet / structure / éclairage / atmosphère / style) est également acceptable, à condition que chaque contrainte de l'énoncé soit couverte.
- L'ajout d'éléments d'ambiance supplémentaires (vapeur, manomètres, carnet de croquis ouvert) est acceptable tant qu'il ne contredit pas la fiche 30 et ne fait pas référence à des œuvres, artistes ou outils réels.

## Chapitre 23 — Protocole d'essai : vérifier sans promettre

### Exercice 1 — Construire une grille de relevé avec cinq colonnes pour la fiche 33

**Objectif pédagogique** : s'entraîner à consigner un essai selon la discipline du chapitre — cinq colonnes dans un ordre fixe (Repère, Cote visée, Cote relevée, Écart signé, Correction), un écart toujours signé, une correction formulée comme un geste, et une ligne blanche pour l'imprévu.

**Méthode** :
1. Reprendre les trois fragments de la fiche 33 : 33-G (glissière), 33-P (pivot glissant), 33-H (hélicoïdale).
2. Choisir au moins un repère pertinent par fragment, en lien avec les essais décrits (h du pli 4, L₀, recouvrement r, δ₂, retard s, épaisseur e au repos).
3. Écrire l'écart signé avec son signe (+ ou −) : un écart non signé n'indique pas la direction de correction.
4. Formuler la correction comme un geste chiffré (« réduire de 1 mm », « déplacer de 2 mm ») et non comme une intention vague (« ajuster »).
5. Réserver la dernière ligne à un imprévu réel ou plausible, avec une correction qui est elle-même un relevé à reprendre, et non une réparation immédiate.

**Corrigé — exemple de grille complète (sept lignes)** :

| Repère | Cote visée | Cote relevée | Écart signé | Correction |
|---|---:|---:|---:|---|
| 33-G, pli 4 | h = 12,0 mm | h = 13,6 mm | +1,6 mm | Réduire le rayon du pli 4 de 1 mm ; vérifier la marge de couture |
| 33-G, longueur L₀ | L₀ = 48,0 mm | L₀ = 50,2 mm | +2,2 mm | Raccourcir le développement de 2 mm sur la zone centrale |
| 33-P, recouvrement | r = 8,0 mm | r = 6,4 mm | −1,6 mm | Augmenter la largeur d'écaille de 1,5 mm ; conserver le sens des flèches |
| 33-P, trait C/D | δ₂ = 0 mm | δ₂ = 1,8 mm | +1,8 mm | Déplacer la couture de jonction de 2 mm dans le sens opposé au glissement |
| 33-H, retard spirale | s = 0 mm | s = 2,5 mm | +2,5 mm | Reprendre le pas de développement sur les deux premiers tours |
| 33-H, repos | e = 3,0 mm | e = 2,7 mm | −0,3 mm | Remplacer la mousse du fragment par une densité plus ferme |
| Imprévu | — | léger grincement au retour du manchon ; huile appliquée sur le guide | — | Nettoyer le guide et reprendre la mesure à froid au prochain cycle |

**Points de vigilance** :
- La colonne « Écart signé » porte toujours un signe. Une valeur absolue seule (« 1,6 mm ») est refusée car elle ne dit pas dans quel sens corriger.
- La ligne « Imprévu » ne contient pas de cote chiffrée dans les colonnes centrales : l'imprévu sort du cadre mesurable, il se consigne en trace littérale.
- La correction de l'imprévu n'est pas « réparer le grincement » (intention), mais « nettoyer le guide et reprendre la mesure à froid » (geste + condition).
- On laisse volontairement une ligne blanche supplémentaire en bas de grille pour un second imprévu éventuel, conformément à la règle du chapitre.

### Exercice 2 — Mesurer sur une maquette de papier un allongement et le comparer au calcul

**Objectif pédagogique** : appliquer la formule d'allongement relatif $\varepsilon = \dfrac{L - L_0}{L_0}$ sur une manipulation réelle, comparer la mesure à une valeur calculée, et formuler une correction de patron sans conclure hâtivement.

**Démarche attendue** :
1. Tracer sur une bande de papier fort deux repères distants de $L_0 = 120\,\text{mm}$.
2. Plier la bande en soufflet, la déplier, puis remesurer la distance $L$ entre les deux repères.
3. Calculer $\varepsilon_{\text{mesuré}}$ en valeur décimale, puis l'exprimer en pourcentage.
4. Comparer à la valeur calculée de 4 % (issue d'un écart de développement de 4,8 mm sur la même base).
5. Proposer au moins une correction de patron, puis refaire une mesure avant de conclure.

**Exemple de mesure** : supposons qu'après manipulation on lise $L = 126\,\text{mm}$.

Calcul de l'allongement relatif mesuré :
$$\varepsilon_{\text{mesuré}} = \frac{L - L_0}{L_0} = \frac{126 - 120}{120} = \frac{6}{120} = 0{,}05$$
soit $\varepsilon_{\text{mesuré}} = 5\,\%$.

**Comparaison avec la valeur calculée** :
- Valeur calculée : $\varepsilon_{\text{calculé}} = 4\,\%$ (correspondant à un écart de développement de $4{,}8\,\text{mm}$ sur $120\,\text{mm}$, vérification : $4{,}8 / 120 = 0{,}04$).
- Écart entre les deux : $5\,\% - 4\,\% = +1$ point de pourcentage, soit un allongement supplémentaire de $120 \times 0{,}01 = 1{,}2\,\text{mm}$ non expliqué par le seul développement.

**Corrections envisageables** (une seule à retenir, puis à vérifier par une nouvelle mesure) :
1. Raccourcir le patronage de $4\,\text{mm}$ pour compenser l'excès global.
2. Arrondir légèrement le rayon de pli, si le papier marque un pli trop vif qui « ouvre » la longueur dépliée.
3. Réduire la marge de couture d'un millimètre, si la marge actuelle introduit un jeu non compté dans le développement.

**Exemple de réponse modèle** :
> « Sur une base $L_0 = 120\,\text{mm}$, j'ai relevé $L = 126\,\text{mm}$ après pliage-dépliage, soit $\varepsilon_{\text{mesuré}} = 5\,\%$. L'écart avec la valeur calculée de 4 % est de +1 point. Je retiens la correction n°1 (raccourcir le patronage de 4 mm), je la reporte sur la bande, et je refais la mesure avant de conclure. »

**Erreurs fréquentes à éviter** :
- Confondre un écart en millimètres et un écart en pourcentage : $6\,\text{mm}$ sur $120\,\text{mm}$ ne se corrige pas comme $6\,\text{mm}$ sur $200\,\text{mm}$.
- Conclure après une seule mesure : le chapitre insiste sur le fait qu'un premier cycle est une découverte, pas une preuve.
- Oublier de consigner la condition de manipulation (papier fort, nombre de pliages, humidité ambiante) : une mesure sans condition est une anecdote.

### Exercice 3 — Rédiger trois corrections de patron à partir d'une observation d'essai fictive

**Objectif pédagogique** : traduire trois observations d'essai en trois gestes de patron, chacun formulé avec un verbe d'action et une valeur chiffrée, sans promettre de résultat.

**Rappel de la règle du chapitre** : la colonne « Correction » d'une grille ne doit contenir ni un mot vague (« ajuster », « améliorer »), ni une promesse (« pour garantir la tenue »). Elle décrit un geste : raccourcir de X mm, déplacer de Y mm, remplacer, reprendre le pas.

**Observation fictive donnée** : « Après cinquante cycles sur la fiche 33, le pli n°4 de la glissière est plus ouvert de 1,6 mm, la lèvre basse du manchon a glissé de 1,8 mm vers l'arrière, et la spirale accuse un retard de 2,5 mm sur ses deux premiers tours. »

**Corrigé — trois corrections formulées** :

1. **Observation 1** (pli n°4 plus ouvert de 1,6 mm) :
   > « Réduire le rayon du pli n°4 de 1 mm et contrôler sa marge de couture. »
   Le geste porte sur le rayon local, car un pli solitaire qui s'ouvre davantage que les autres relève d'un écart local, non d'un développement global.

2. **Observation 2** (lèvre basse glissée de 1,8 mm vers l'arrière) :
   > « Déplacer la ligne de couture de jonction du manchon de 2 mm vers l'avant, dans le sens opposé au glissement observé. »
   Le déplacement compense la migration sans promettre sa disparition. La valeur (2 mm) est légèrement supérieure à l'écart (1,8 mm) pour couvrir l'imprécision de report.

3. **Observation 3** (retard de 2,5 mm sur les deux premiers tours) :
   > « Reprendre le pas de développement de la spirale sur les deux premiers tours en gagnant 1,2 mm par tour. »
   Le retard est réparti sur les deux premiers tours ($2 \times 1{,}2 = 2{,}4\,\text{mm}$, arrondi à l'écart observé de 2,5 mm au prochain relevé). On ne modifie pas le pas global, seulement la zone où le retard s'est manifesté.

**Exemple de réponse modèle complète** :
> « 1. Réduire le rayon du pli n°4 de 1 mm et contrôler sa marge de couture. 2. Déplacer la ligne de couture de jonction du manchon de 2 mm vers l'avant, dans le sens opposé au glissement. 3. Reprendre le pas de développement de la spirale sur les deux premiers tours en gagnant 1,2 mm par tour. Aucune de ces phrases ne promet une amélioration : chacune décrit un geste à vérifier par un nouvel essai. »

**Critères d'une bonne réponse** :
- Chaque correction commence par un verbe d'action à l'infinitif (réduire, déplacer, reprendre, remplacer, ajouter, retirer).
- Chaque correction contient au moins une valeur chiffrée en millimètres ou en nombre de tours.
- Aucune correction ne contient de promesse (« afin que », « pour garantir », « ce qui assurera »).
- La correction est localisée : elle ne modifie que la zone concernée par l'observation, et non l'ensemble du patron.

### Exercice 4 — Écrire le prompt d'image de la fiche 33 en anglais, sur un banc fictif sans marque

**Objectif pédagogique** : rédiger un prompt d'illustration technique qui décrit la fiche 33 sans introduire de marque, de logo, de texte lisible ni de revendication de performance. Le prompt doit être en anglais pour l'outil de génération, mais vérifié en français pour en exclure tout mot promettant un résultat.

**Démarche attendue** :
1. Citer les trois liaisons dans l'ordre de la fiche : glissière à plis annulaires (33-G), pivot glissant à écailles (33-P), hélicoïdale à spirale (33-H).
2. Préciser le style : planche d'atlas technique, vue isométrique, fond neutre.
3. Interdire explicitement : logos, noms de marque, texte lisible, revendications de performance.
4. Ajouter des éléments pédagogiques du chapitre : repères, marges de couture visibles, fragments de patron papier, mètre ruban.
5. Relire en français pour supprimer tout mot de type `perfect`, `guaranteed`, `lifetime`, `certified`, `ultimate`.

**Corrigé — exemple de prompt acceptable** :

```
Isometric technical atlas plate of a fictional unbranded test bench showing three linked textile skins: a linear bellows sleeve with six annular folds on a horizontal sliding rod, a rotating-sliding sleeve with overlapping scales and direction arrows, and a spiral skin wrapped around a short hand-driven lead screw. Neutral grey workshop background, no logos, no brand names, no readable text, numbered callouts 1-2-3, visible seam allowances, paper pattern fragments, a measuring tape, soft daylight, muted fabric colors, clean pedagogical linework, high detail --ar 4:3
```

**Vérification en français** (à faire avant envoi) :
- « fictional unbranded » → banc fictif sans marque : conforme.
- « no logos, no brand names, no readable text » → interdictions explicites : conforme.
- Aucun mot de performance (`perfect`, `guaranteed`, `lifetime`, `certified`, `durable`, `waterproof`) n'apparaît : conforme.
- Les trois liaisons sont bien décrites (bellows / overlapping scales / spiral skin) : conforme à la fiche 33.
- Le style « technical atlas plate » et la vue « isometric » sont spécifiés : conforme.

**Exemple de réponse modèle** (commentaire accompagnant le prompt) :
> « Le prompt ci-dessus décrit la fiche 33 comme une planche d'atlas pédagogique, sans marque et sans promesse. Il ne revendique ni rendement, ni durée de vie, ni étanchéité, conformément à la section "Ce que le livre ne garantit pas" du chapitre 23. Toute modification doit conserver ces exclusions. »

**Critères d'une bonne réponse** :
- Le prompt est en anglais et contient les trois liaisons de la fiche 33.
- Il mentionne explicitement l'absence de marque, de logo et de texte lisible.
- Il exclut tout vocabulaire de promesse ou de performance.
- Il inclut au moins deux éléments de contexte pédagogique du chapitre (repères, marges, patron papier, instrument de mesure).
- Il est accompagné d'une relecture en français confirmant l'absence de mots interdits.

## Chapitre 24 — Atlas des trente-quatre peaux et passeport de patronage

### Exercice 4 — Le Prompt Négatif Final

## Exercice 4 — Le Prompt Négatif Final (corrigé détaillé)

### Objectif pédagogique
Rédiger un prompt négatif global, structuré et exhaustif, destiné à garantir l'originalité visuelle de la collection « Charnière » lors de la génération d'images ou de la conception assistée. L'exercice fournit lui-même la structure de base ; le corrigé doit la développer en catégories justifiées et proposer un usage pratique.

### Exemple de réponse modèle

#### Prompt négatif global (version développée)

> « Aucune marque commerciale, aucun logo, aucun nom de fabricant réel. Aucun costume de super-héros, aucun personnage identifiable issu d'une œuvre de fiction (cinéma, littérature, bande dessinée, jeu vidéo, série). Aucune esthétique *steampunk*, *cyberpunk*, *dieselpunk* ou tout autre sous-genre cliché de la science-fiction. Aucune armure médiévale historique ou reconstituée, aucune cotte de mailles, aucune plate gothique. Aucun design de robot franchisé, aucun mécha issu d'une franchise protégée. Aucun véhicule, vaisseau ou engin de science-fiction reconnaissable ou protégé par le droit d'auteur. Aucune référence à un artiste, designer ou styliste nommément identifiable. Aucune texture ou motif textile breveté ou signature visuelle d'une maison de couture. Aucune icône religieuse, aucun symbole national, aucun drapeau. Exclusivité absolue de la géométrie textile, du patronage technique, des matériaux bruts et des machines fictives anonymes de la collection Charnière. »

#### Structure en catégories (pour justifier la construction)

| Catégorie | Ce qu'elle exclut | Pourquoi |
|---|---|---|
| **Marques et logos** | Noms commerciaux, identités visuelles protégées | Évite toute contamination commerciale et tout risque de contrefaçon. |
| **Œuvres de fiction** | Personnages, costumes, véhicules de franchises | Garantit que l'image ne sera pas lue comme un fan art ou une référence dérivée. |
| **Sous-genres esthétiques** | *Steampunk*, *cyberpunk*, *dieselpunk* | Ces esthétiques portent des codes visuels très marqués (laiton, rivets, néons) qui « contaminent » immédiatement la lecture de l'image. |
| **Armures historiques** | Médiéval, gothique, samouraï | Évite l'association automatique avec le costume de reconstitution ou le jeu de rôle. |
| **Artistes et designers** | Styles reconnaissables de créateurs identifiés | Empêche le pastiche involontaire et préserve la voix originale de la collection. |
| **Symboles culturels** | Drapeaux, icônes religieuses, emblèmes | Maintient l'universalité technique et apolitique de l'atlas. |

#### Usage pratique dans un flux de conception
1. **Coller le prompt négatif** dans le champ dédié du générateur, avant chaque requête.
2. **Combiner avec un prompt positif** centré sur la géométrie : « soufflet à plis annulaires, développement à plat, patronage technique, enduction néoprène, machine fictive anonyme, style technique épuré, sans contexte narratif ».
3. **Vérifier systématiquement** l'image produite : si un élément identifiable (logo, silhouette de franchise) apparaît, renforcer le prompt négatif sur la catégorie concernée.
4. **Conserver une trace** des prompts utilisés dans un carnet de fabrication, pour assurer la traçabilité de l'originalité.

### Critères d'une bonne réponse
1. **Exhaustivité** : couvrir au minimum les six catégories du tableau ci-dessus.
2. **Absence de référence réelle** : le prompt lui-même ne doit contenir aucun nom propre de marque, d'artiste, de franchise.
3. **Justification** : expliquer *pourquoi* chaque catégorie est exclue, en lien avec la « pureté » de la collection Charnière.
4. **Opérabilité** : le prompt doit être directement copiable dans un outil de génération, sans reformulation.

### Erreurs fréquentes
- **Ajouter des noms réels** (marques, artistes, franchises) dans le prompt négatif lui-même : cela peut, dans certains systèmes, *activer* la référence au lieu de l'exclure. Préférer des formulations génériques (« aucun design de robot franchisé » plutôt que « pas de [nom précis] »).
- **Confondre négatif et positif** : le prompt négatif exclut ; il ne décrit pas ce qu'on veut. Ne jamais y glisser de description esthétique positive.
- **Oublier les symboles culturels** : un drapeau ou une icône religieuse peut contaminer la lecture technique de l'image, même s'il n'est pas esthétique en soi.
- **Prétendre couvrir des éléments que l'exercice ne demande pas** : l'exercice se limite à l'exclusion des références préexistantes ; il ne demande pas un prompt positif complet.

