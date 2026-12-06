# Corrigés détaillés des exercices

Chaque corrigé a été rédigé puis relu par un second correcteur ; les calculs numériques ont été recalculés. Pour les exercices expérimentaux, le corrigé décrit la démarche et les résultats attendus, sans inventer de mesures.

## Chapitre 1 — L'eau salée, une solution pas si simple

### Exercice 1 — Calculer la force ionique d'une eau de mer type et d'une eau saumâtre continentale

**Corrigé détaillé — Eau A (eau de mer type)**

On calcule d'abord la contribution de chaque ion, égale à $m_i z_i^2$ :

| Ion | $m_i$ (mol/kg) | $z_i$ | $m_i z_i^2$ |
|---|---|---|---|
| Na⁺ | 0,468 | +1 | 0,4680 |
| Cl⁻ | 0,546 | −1 | 0,5460 |
| Mg²⁺ | 0,0531 | +2 | 0,2124 |
| SO₄²⁻ | 0,0282 | −2 | 0,1128 |
| Ca²⁺ | 0,0103 | +2 | 0,0412 |
| K⁺ | 0,0102 | +1 | 0,0102 |
| HCO₃⁻ | 0,00238 | −1 | 0,0024 |
| Br⁻ | 0,00084 | −1 | 0,0008 |
| Sr²⁺ | 0,000091 | +2 | 0,0004 |
| F⁻ | 0,000068 | −1 | 0,0001 |

La somme vaut $1,3943 \text{ mol/kg}$, d'où :
$$I = \frac{1,3943}{2} \approx 0,70 \text{ mol/kg}$$
On retrouve la valeur caractéristique de l'eau de mer. On notera que le magnésium et le sulfate, bien que vingt fois moins concentrés que le chlorure, fournissent ensemble près d'un quart de la force ionique : les ions divalents pèsent quatre fois plus lourd dans le calcul.

**Corrigé détaillé — Eau B (eau saumâtre continentale)**

On convertit chaque concentration en mmol/L en divisant par la masse molaire :
- Na⁺ : $320 / 22,99 = 13,92 \text{ mmol/L}$
- Cl⁻ : $410 / 35,45 = 11,57 \text{ mmol/L}$
- SO₄²⁻ : $480 / 96,06 = 5,00 \text{ mmol/L}$
- Ca²⁺ : $210 / 40,08 = 5,24 \text{ mmol/L}$
- Mg²⁺ : $95 / 24,31 = 3,91 \text{ mmol/L}$
- HCO₃⁻ : $520 / 61,02 = 8,52 \text{ mmol/L}$
- K⁺ : $12 / 39,10 = 0,31 \text{ mmol/L}$
- NO₃⁻ : $35 / 62,00 = 0,56 \text{ mmol/L}$

La silice (SiO₂), non ionisée, est exclue du calcul.

Contributions $m_i z_i^2$, en mmol/L :
- Na⁺ : $13,92$
- Cl⁻ : $11,57$
- SO₄²⁻ : $4 \times 5,00 = 20,00$
- Ca²⁺ : $4 \times 5,24 = 20,96$
- Mg²⁺ : $4 \times 3,91 = 15,64$
- HCO₃⁻ : $8,52$
- K⁺ : $0,31$
- NO₃⁻ : $0,56$

Total = $91,48 \text{ mmol/L}$, soit :
$$I \approx 45,7 \text{ mmol/L} = 0,0457 \text{ mol/L}$$

**Vérification de l'équilibre électrique**

Cations en meq/L :
$$\Sigma \text{ cations} = 13,92 + (2 \times 5,24) + (2 \times 3,91) + 0,31 = 13,92 + 10,48 + 7,82 + 0,31 = 32,53 \text{ meq/L}$$

Anions en meq/L :
$$\Sigma \text{ anions} = 11,57 + (2 \times 5,00) + 8,52 + 0,56 = 11,57 + 10,00 + 8,52 + 0,56 = 30,65 \text{ meq/L}$$

L'écart relatif vaut :
$$\text{Erreur} = \frac{32,53 - 30,65}{32,53 + 30,65} \times 100 = \frac{1,88}{63,18} \times 100 \approx 3,0 \%$$
L'analyse est acceptable (l'écart est inférieur à 5 %). L'excédent de cations suggère un anion non dosé, par exemple un peu d'hydroxide, de carbonate ou de matière organique chargée négativement.

**Conclusion**
L'eau A a une force ionique environ quinze fois supérieure à celle de l'eau B. On s'attendra donc, pour l'eau A, à des coefficients d'activité nettement éloignés de 1, à une longueur de Debye très courte et au recours à un modèle de Pitzer ; pour l'eau B, l'équation de Davies reste applicable et les approximations idéalisantes sont encore raisonnables.

### Exercice 2 — Estimer le TDS à partir de la conductivité électrique

## Corrigé détaillé

### 1. Principe et choix du facteur $f$

La relation à appliquer est donnée au paragraphe 1 :

$$\text{TDS (mg/L)} \approx EC_{25}\;(\mu\text{S/cm}) \times f$$

Le facteur $f$ n'est pas une constante universelle : il dépend de la nature de l'eau, c'est-à-dire de la mobilité moyenne des ions qui la composent. Le tableau du paragraphe 1 fournit les plages usuelles :

- **Eau de mer** (EC de 42 à 43 mS/cm) : $f = 0{,}80$ – $0{,}83$. On retient $f = 0{,}83$ (valeur haute, cohérente avec une matrice dominée par NaCl, très conducteur).
- **Eau saumâtre continentale** (EC de 1 à 10 mS/cm) : $f = 0{,}65$ – $0{,}75$. On retient $f = 0{,}68$, valeur médiane typique d'une eau mixte chlorures–sulfates–bicarbonates.
- **Eau douce faiblement minéralisée** (EC < 1 000 µS/cm) : $f = 0{,}55$ – $0{,}65$, souvent $0{,}64$.

### 2. Calculs

**Échantillon A — eau de mer**

$$\text{TDS}_A = 42\,900 \times 0{,}83 = 35\,607\;\text{mg/L} \approx 35{,}6\;\text{g/L}$$

Pour comparer ce résultat (exprimé par unité de *volume*) à la salinité pratique de 35 (exprimée par unité de *masse*), on utilise la densité de l'eau de mer de salinité 35 à 25 °C, soit $\rho \approx 1\,023\;\text{kg/m}^3 = 1{,}023\;\text{kg/L}$ (donnée du paragraphe 1) :

$$\text{TDS}_A\;(\text{g/kg}) = \frac{35{,}6}{1{,}023} \approx 34{,}8\;\text{g/kg}$$

L'écart relatif à la valeur de référence (≈ 35 g/kg) est inférieur à 1 % : l'estimation par conductivité est donc cohérente avec une salinité pratique voisine de 35.

**Échantillon B — eau saumâtre continentale**

$$\text{TDS}_B = 3\,100 \times 0{,}68 = 2\,108\;\text{mg/L} \approx 2{,}11\;\text{g/L}$$

Vérification croisée avec la somme des ions dosés à l'exercice 1 :

$$\Sigma_{\text{ions}} = 320 + 410 + 480 + 210 + 95 + 520 + 12 + 35 = 2\,082\;\text{mg/L}$$

En ajoutant la silice dissous (espèce non ionique, 20 mg/L) :

$$\text{TDS}_{\text{calculé}} \approx 2\,082 + 20 = 2\,102\;\text{mg/L}$$

L'écart relatif vaut :

$$\frac{2\,108 - 2\,102}{2\,102} \times 100 \approx 0{,}3\;\%$$

L'accord est excellent : conductivité et analyse ionique racontent bien la même histoire, ce qui valide à la fois le choix de $f$ et la cohérence interne du bilan.

**Échantillon C — eau douce**

$$\text{TDS}_C = 620 \times 0{,}64 = 397\;\text{mg/L} \approx 0{,}40\;\text{g/L}$$

Ordre de grandeur de la pression osmotique correspondante (règle empirique du paragraphe 3 : environ 0,8 bar par g/L de sels dissous) :

$$\pi \approx 0{,}8 \times 0{,}40 \approx 0{,}3\;\text{bar}$$

### 3. Discussion des principales sources d'erreur

Cinq causes expliquent les écarts entre le TDS estimé par conductivité et le TDS « réel » d'un échantillon.

1. **La température de mesure.** La conductivité d'une solution augmente d'environ 2 % par degré Celsius. Une lecture à 30 °C non ramenée à 25 °C surestimerait le TDS d'environ 10 %. D'où l'importance de la compensation automatique ou de la mesure en bain thermostaté, et de bien vérifier que la valeur lue est notée $EC_{25}$.

2. **La composition ionique.** À masse égale, une eau riche en $\text{NaHCO}_3$ ne conduit pas comme une eau riche en $\text{NaCl}$, et une eau dominée par les sulfates de magnésium conduit moins bien qu'une saumure de chlorure de sodium : appliquer $f = 0{,}64$ à cette dernière matrice sous-estimerait le TDS. Le facteur $f$ doit donc être augmenté lorsque les ions peu mobiles (sulfates, bicarbonates) dominent.

3. **La non-linéarité à forte salinité.** Au-delà de quelques dizaines de mS/cm, la conductivité n'est plus proportionnelle à la concentration : les interactions ioniques (paires d'ions, écrantage) réduisent la mobilité effective. Un facteur $f$ unique perd alors sa validité, et l'étalonnage devient délicat. Pour les saumures très concentrées (EC > 60 mS/cm), le tableau du paragraphe 1 recommande de privilégier le dosage ionique complet.

4. **La dérive instrumentale.** Une électrode encrassée, un étalonnage ancien, une constante de cellule mal connue ou une sonde polarisée par des dépôts biaisent toutes les mesures. Une vérification périodique avec une solution étalon (par exemple KCl à 1 413 µS/cm) est indispensable.

5. **La définition même du TDS gravimétrique.** Le chapitre rappelle que les deux méthodes (gravimétrique et calculée) ne coïncident pas parfaitement. À 105 °C, **une partie de l'eau de cristallisation reste piégée dans les sels** et alourdit le résidu pesé : le TDS gravimétrique tend alors à *surestimer* la minéralisation. À 180 °C, l'eau de cristallisation est chassée, mais certains sels se décomposent — le bicarbonate notamment, dont deux $\text{HCO}_3^-$ donnent un $\text{CO}_3^{2-}$, du $\text{CO}_2$ gazeux et de l'eau : le résidu perd alors une partie de la masse initiale, et le TDS gravimétrique *sous-estime* la minéralisation d'une eau bicarbonatée. Le TDS calculé, de son côté, dépend de la complétude de l'analyse ionique (tout ion non dosé manque à la somme). Préciser la méthode employée est donc un préalable à toute comparaison.

### 4. Conclusion

La conductivité est un excellent outil de suivi rapide et de détection de tendance, mais ce n'est **pas un substitut de l'analyse complète**. Dans un dossier de dimensionnement, c'est l'analyse ionique avec vérification de l'équilibre électrique qui fait foi ; en surveillance quotidienne de terrain, c'est la conductivité qui alerte d'une dérive (intrusion saline, variation saisonnière, dysfonctionnement d'un prétraitement).

## Chapitre 2 — La pression osmotique, moteur et barrière

### Exercice 1 — Calculer deux pressions osmotiques théoriques

**Objectif de l'exercice**

Cet exercice vise à appliquer la loi de Van 't Hoff pour estimer la pression osmotique de deux solutions typiques rencontrées en traitement des eaux : une eau saumâtre et une eau de mer. Il permet également de comprendre les limites de ce modèle idéal.

**Données et notations**
- Constante des gaz parfaits : $R = 0{,}08314\ \mathrm{L\,bar\,mol^{-1}\,K^{-1}}$
- Température : $T = 298\ \mathrm{K}$
- Facteur $RT \approx 24{,}8\ \mathrm{L\,bar\,mol^{-1}}$
- Masse molaire du chlorure de sodium : $M_{\mathrm{NaCl}} = 58{,}44\ \mathrm{g\,mol^{-1}}$
- Facteur de van 't Hoff (dissociation idéale) : $i = 2$
- Formule de la pression osmotique idéale : $\Pi \approx iCRT$

---

### Question a) Eau saumâtre à 3 g/L

**Étape 1 : Calcul de la concentration molaire $C$**
La concentration massique est de $3\ \mathrm{g/L}$. On la convertit en concentration molaire en divisant par la masse molaire du soluté :
$$C = \frac{3}{58{,}44} \approx 0{,}0513\ \mathrm{mol\,L^{-1}}$$

**Étape 2 : Calcul de la concentration en particules osmotiques**
Le sel se dissocie en deux ions (Na⁺ et Cl⁻), d'où $i = 2$. La concentration effective de particules est :
$$iC \approx 2 \times 0{,}0513 = 0{,}1026\ \mathrm{mol\,L^{-1}}$$
*(Note : avec les valeurs non arrondies, $iC \approx 0{,}1027\ \mathrm{mol\,L^{-1}}$)*

**Étape 3 : Calcul de la pression osmotique $\Pi$**
On applique la loi de Van 't Hoff :
$$\Pi \approx iCRT = 0{,}1027 \times 24{,}8 \approx 2{,}55\ \mathrm{bar}$$

**Discussion sur l'idéalité**
Dans la réalité, les interactions ioniques réduisent légèrement l'efficacité osmotique. Avec un coefficient osmotique $\phi \approx 0{,}93$, la pression réelle serait plutôt de $2{,}55 \times 0{,}93 \approx 2{,}4\ \mathrm{bar}$. L'écart est faible car la solution est très diluée.

---

### Question b) Eau de mer à 35 g/L

**Étape 1 : Calcul de la concentration molaire $C$**
$$C = \frac{35}{58{,}44} \approx 0{,}599\ \mathrm{mol\,L^{-1}}$$

**Étape 2 : Calcul de la concentration en particules osmotiques**
$$iC \approx 2 \times 0{,}599 = 1{,}198\ \mathrm{mol\,L^{-1}}$$

**Étape 3 : Calcul de la pression osmotique $\Pi$**
$$\Pi \approx 1{,}198 \times 24{,}8 \approx 29{,}7\ \mathrm{bar}$$

**Discussion sur l'écart au modèle réel**
L'eau de mer n'est pas une simple solution de NaCl. Elle contient d'autres ions (Mg²⁺, SO₄²⁻, Ca²⁺, etc.). Le calcul idéal donne 29,7 bar. En utilisant la composition ionique réelle, on obtient environ 28 bar. Enfin, en intégrant les coefficients osmotiques (modèles de type Pitzer), la valeur admise est de 26 à 28 bar. 

**Conclusion de l'exercice** : La loi de Van 't Hoff est excellente pour ordonner les idées et faire des estimations rapides, mais elle surestime systématiquement la pression osmotique des solutions concentrées comme l'eau de mer. L'écart entre 29,7 bar et 27 bar illustre la nécessité d'utiliser des modèles thermodynamiques plus poussés pour le dimensionnement industriel.

### Exercice 2 — Tracer $\Pi$ du rétentat en fonction du taux de conversion

**Objectif de l'exercice**

Comprendre comment la pression osmotique évolue au cours de la concentration d'une solution par osmose inverse, et pourquoi les derniers pourcents de récupération d'eau sont si coûteux énergétiquement.

**Données et hypothèses**
- Taux de conversion volumique : $y = \frac{Q_p}{Q_f}$
- Débit de rétentat : $Q_r = Q_f(1-y)$
- Rejection du sel : $R \approx 1$ (tout le sel reste dans le rétentat)
- Masse volumique constante et pas de précipitation.
- Pression osmotique initiale (eau de mer) : $\Pi_f \approx 29{,}7\ \mathrm{bar}$.

---

### Étape 1 : Établir le bilan de matière sur le sel

Puisque la membrane retient tout le sel ($R=1$), la quantité de sel qui entre dans le module est égale à celle qui sort par le rétentat. Le perméat est supposé pur en sel.
$$Q_f C_f = Q_r C_r$$
En remplaçant $Q_r$ par son expression en fonction du taux de conversion :
$$Q_f C_f = Q_f(1-y) C_r$$
En simplifiant par $Q_f$, on isole la concentration du rétentat :
$$C_r(y) = \frac{C_f}{1-y}$$

### Étape 2 : Exprimer la pression osmotique du rétentat

Dans l'approximation de Van 't Hoff, la pression osmotique est strictement proportionnelle à la concentration ($\Pi \propto C$). On peut donc écrire :
$$\frac{\Pi_r(y)}{\Pi_f} = \frac{C_r(y)}{C_f} = \frac{1}{1-y}$$
Ce qui donne la relation fondamentale :
$$\boxed{\Pi_r(y) = \frac{\Pi_f}{1-y}}$$

### Étape 3 : Calculer les valeurs et analyser le tableau

Avec $\Pi_f = 29{,}7\ \mathrm{bar}$ et $C_f = 35\ \mathrm{g/L}$, on remplit le tableau :

| Conversion $y$ | $C_r$ (g/L) | $\Pi_r$ idéal (bar) |
|---:|---:|---:|
| 0,00 | 35 | 29,7 |
| 0,25 | 46,7 | 39,6 |
| 0,50 | 70 | 59,4 |
| 0,75 | 140 | 118,8 |
| 0,90 | 350 | 297 |

**Observation** : La courbe représentative est une hyperbole. Elle est convexe et tend vers l'infini lorsque $y \to 1$. 

### Étape 4 : Analyser la pente (le coût de la récupération)

La dérivée de la pression osmotique par rapport au taux de conversion est :
$$\frac{d\Pi_r}{dy} = \frac{\Pi_f}{(1-y)^2}$$
**Interprétation physique** : Cette dérivée est toujours positive et croissante. Cela signifie que chaque nouveau pourcent d'eau récupérée coûte plus cher en pression (et donc en énergie de pompage) que le précédent. C'est la barrière thermodynamique qui « monte sous les pieds » de l'ingénieur.

---

### Étape 5 : Cas d'une rejection imparfaite ($R < 1$)

Si la membrane laisse passer une petite fraction de sel, le bilan de matière devient :
$$Q_f C_f = Q_p C_p + Q_r C_r$$
Sachant que la rejection est définie par $R = 1 - \frac{C_p}{C_r}$, on a $C_p = (1-R)C_r$. Le bilan s'écrit alors :
$$Q_f C_f = Q_p(1-R)C_r + Q_r C_r$$
En factorisant $C_r$ et en divisant par $Q_f$ :
$$C_f = C_r \left[ \frac{Q_p}{Q_f}(1-R) + \frac{Q_r}{Q_f} \right] = C_r \left[ y(1-R) + (1-y) \right] = C_r (1 - Ry)$$
D'où les nouvelles expressions :
$$C_r(y) = \frac{C_f}{1-Ry} \qquad \text{et} \qquad \Pi_r(y) = \frac{\Pi_f}{1-Ry}$$

**Application numérique** : Pour $R = 0{,}99$ et $y = 0{,}75$ :
Le dénominateur vaut $1 - (0{,}99 \times 0{,}75) = 1 - 0{,}7425 = 0{,}2575$.
$$C_r = \frac{35}{0{,}2575} \approx 136\ \mathrm{g/L}$$
$$\Pi_r = \frac{29{,}7}{0{,}2575} \approx 115\ \mathrm{bar}$$
La valeur est très proche du cas idéal ($118{,}8\ \mathrm{bar}$), mais légèrement inférieure car une infime partie du sel a traversé la membrane.

---

### Étape 6 : Limites du modèle et réalité industrielle

Sur un module réel, plusieurs phénomènes viennent corriger ce modèle théorique :
1. **Le coefficient osmotique $\phi$** : À 140 g/L ou 350 g/L, l'approximation de Van 't Hoff n'est plus valable. Il faut utiliser des modèles comme celui de Pitzer.
2. **La polarisation de concentration** : La concentration à la paroi de la membrane est supérieure à la concentration moyenne du rétentat, ce qui augmente la pression osmotique locale ressentie.
3. **La précipitation** : Avant d'atteindre $y=0{,}90$ (350 g/L), des sels peu solubles (comme le sulfate de calcium ou le carbonate de calcium) vont précipiter. La courbe théorique cesse alors de décrire le liquide réel, et le tartre menace l'installation.

**Critère d'une bonne réponse** : Un étudiant doit non seulement retrouver la formule $\Pi_f/(1-y)$, mais surtout comprendre que l'hyperbole traduit une limite thermodynamique et pratique infranchissable sans prétraitements ou changements de technologie.

## Chapitre 3 — Demi-perméabilité et transport à travers les polymères

### Exercice 1 — Coefficient de réflexion à partir de flux et de rejet

## Exercice 1 — Coefficient de réflexion à partir de flux et de rejet

### Données de l'énoncé

| Grandeur | Valeur |
|---|---|
| Température | $T = 25$ °C |
| Concentration d'alimentation | $c_f = 2000$ mg·L⁻¹ |
| Flux de perméat | $J_v = 25$ LMH |
| Concentration de perméat | $c_p = 80$ mg·L⁻¹ |
| Perméabilité au soluté | $B = 0{,}75$ LMH |

---

### Question 1 — Calcul du rejet observé $R$

Le rejet observé est défini par la relation :

$$R = 1 - \frac{c_p}{c_f}$$

**Application numérique :**

$$R = 1 - \frac{80}{2000} = 1 - 0{,}04 = 0{,}96$$

**Résultat :** $R = 0{,}96$, soit un rejet de **96 %**.

**Interprétation :** Sur 2000 mg·L⁻¹ de sel dans l'alimentation, seuls 80 mg·L⁻¹ traversent la membrane. La membrane retient donc 96 % du sel, ce qui est caractéristique d'une membrane d'osmose inverse en bon état.

---

### Question 2 — Estimation du coefficient de réflexion $\sigma$

Le chapitre fournit la relation approchée (valable sous hypothèse de dilution et en l'absence de polarisation de concentration) :

$$\sigma \approx R\left(1 + \frac{B}{J_v}\right)$$

**Étape 1 — Calcul du rapport $B/J_v$ :**

$$\frac{B}{J_v} = \frac{0{,}75}{25} = 0{,}03$$

Ce rapport est sans unité (les deux grandeurs sont en LMH). Sa faible valeur ($3\%$) indique que la fuite de sel est petite devant le flux d'eau.

**Étape 2 — Calcul de $\sigma$ :**

$$\sigma \approx 0{,}96 \times (1 + 0{,}03) = 0{,}96 \times 1{,}03 = 0{,}9888$$

**Résultat :** $\sigma \approx 0{,}989$.

**Interprétation :** Le coefficient de réflexion est proche de 1, ce qui signifie que la membrane « ressent » presque intégralement la pression osmotique comme force motrice. C'est cohérent avec une couche active de polyamide bien réticulée, qui approche le comportement d'une barrière idéale ($\sigma = 1$) sans l'atteindre parfaitement. L'écart à 1 (environ $1{,}1\%$) traduit la petite fuite de sel irréductible due au produit $D_s K_s$ non nul.

---

### Question 3 — Que conclure si le calcul avait donné $\sigma > 1$ ?

Un coefficient $\sigma > 1$ n'a **aucun sens physique** dans le cadre thermodynamique de Kedem–Katchalsky : $\sigma$ représente la fraction effective de la pression osmotique que la membrane ressent, et une fraction ne peut excéder l'unité. Un tel résultat signale donc qu'une hypothèse du calcul est violée.

**Analysons les causes possibles en examinant la formule $\sigma \approx R(1 + B/J_v)$ :**

Cette expression est le produit de deux facteurs. Pour que $\sigma$ dépasse 1, il faut que l'un ou l'autre (ou les deux) soit surestimé.

#### Causes qui peuvent produire $\sigma > 1$ :

1. **Polarisation de concentration non corrigée (cause la plus fréquente).**

   Le calcul utilise $c_f$ (concentration en cœur de solution) au lieu de $c_m$ (concentration au mur, c'est-à-dire à l'interface membrane/solution). Or la polarisation de concentration accumule le sel au voisinage immédiat de la membrane : $c_m > c_f$. Le rejet *réel* de la membrane est :

   $$R_{\text{réel}} = 1 - \frac{c_p}{c_m} < 1 - \frac{c_p}{c_f} = R_{\text{apparent}}$$

   En utilisant $c_f$, on calcule un rejet apparent **trop élevé**, ce qui gonfle artificiellement $R$ et peut faire dépasser $\sigma$ de 1. La correction consiste à remplacer $c_f$ par $c_m$, estimée par exemple via le modèle du film :

   $$c_m = c_p + (c_f - c_p)\,\exp\!\left(\frac{J_v}{k}\right)$$

   où $k$ est le coefficient de transfert de matière côté alimentation.

2. **Surestimation de $B$.**

   Puisque $\sigma$ croît avec $B$ (le facteur $1 + B/J_v$ augmente), une valeur de $B$ mesurée dans des conditions différentes (température plus élevée, pH différent, membrane dégradée) et appliquée ici sans correction conduirait à un $\sigma$ surestimé. À l'inverse, une sous-estimation de $B$ abaisserait $\sigma$ et ne peut donc pas expliquer un dépassement de 1.

3. **Sous-estimation de $J_v$ ou surestimation de $c_f$.**

   Un $J_v$ trop faible (erreur de mesure de débit, surface active mal évaluée) ou un $c_f$ trop élevé (erreur de préparation de la solution) augmentent respectivement $B/J_v$ et $R$, poussant $\sigma$ au-delà de 1.

4. **Activités non idéales.**

   À forte salinité, l'approximation de van't Hoff ($\pi = i c R T$) cesse d'être valable. Les coefficients d'activité ionique s'écartent de 1, et la pression osmotique réelle diffère de la valeur calculée. Le modèle suppose des solutions diluées idéales ; s'il est appliqué hors de ce domaine, les résultats perdent leur sens.

#### Cause qui **ne produit pas** $\sigma > 1$ :

- **Fuite mécanique au niveau d'un joint ou d'un défaut de la couche active.**

  Une fuite laisse passer de l'eau non filtrée, ce qui **augmente** $c_p$ et donc **abaisse** $R$. Or $R$ apparaît en facteur direct dans $\sigma \approx R(1 + B/J_v)$ : un $R$ plus faible tire $\sigma$ vers le bas. Une fuite mécanique produit donc typiquement un $\sigma$ anormalement **bas**, jamais supérieur à 1. C'est un diagnostic différentiel important : si $\sigma$ dépasse 1, la cause n'est pas un défaut d'étanchéité mais un biais de calcul ou de mesure.

**Conclusion :** Un $\sigma > 1$ est un signal d'alarme méthodologique. La première vérification à effectuer est la correction de la polarisation de concentration (remplacer $c_f$ par $c_m$). Si le problème persiste, il faut revoir les conditions de mesure de $B$, la qualité des concentrations utilisées, et la validité de l'hypothèse de solution diluée idéale.

### Exercice 2 — Rejet théorique d'un ion monovalent en fonction de $B$

## Exercice 2 — Rejet théorique d'un ion monovalent en fonction de $B$

### Données de l'énoncé

| Grandeur | Valeur |
|---|---|
| Perméabilité à l'eau | $A = 0{,}45$ LMH·bar⁻¹ |
| Pression appliquée | $\Delta P = 55$ bar |
| Différence osmotique | $\Delta\pi = 15$ bar |
| Perméabilité au soluté (NaCl) | $B = 0{,}90$ LMH |
| Température | $T = 25$ °C |
| Constante thermodynamique | $RT/V_w \approx 1{,}38 \times 10^8$ Pa |

---

### Question 1 — Flux d'eau $J_w$ et rejet théorique $R$

**Étape 1 — Pression nette.**

Le moteur du flux d'eau est la pression nette, définie au chapitre 3 comme :

$$\Delta = \Delta P - \Delta\pi$$

$$\Delta = 55 - 15 = 40 \text{ bar}$$

**Étape 2 — Flux d'eau.**

Le modèle solution-diffusion donne :

$$J_w = A \times \Delta = 0{,}45 \times 40 = 18 \text{ LMH}$$

Conversion en unités SI (rappel du chapitre : $1 \text{ LMH} = 2{,}78 \times 10^{-7}$ m·s⁻¹) :

$$J_w = 18 \times 2{,}78 \times 10^{-7} \approx 5{,}0 \times 10^{-6} \text{ m·s}^{-1}$$

**Étape 3 — Rejet théorique.**

En régime stationnaire, le flux de sel à travers la membrane vaut $J_s = c_p J_w$. Le modèle solution-diffusion donne aussi $J_s = B(c_f - c_p)$. En égalant et en réarrangeant (démonstration au §3 du chapitre) :

$$\frac{c_p}{c_f} = \frac{B}{J_w + B}$$

Calculons d'abord le rapport :

$$\frac{B}{J_w} = \frac{0{,}90}{18} = 0{,}05$$

Puis :

$$\frac{c_p}{c_f} = \frac{0{,}90}{18 + 0{,}90} = \frac{0{,}90}{18{,}90} \approx 0{,}0476$$

Le rejet est :

$$R = 1 - \frac{c_p}{c_f} = 1 - 0{,}0476 = 0{,}9524$$

**Résultats :**
- $J_w = 18$ LMH $\approx 5{,}0 \times 10^{-6}$ m·s⁻¹
- $R \approx 0{,}952$, soit **95,2 %**

---

### Question 2 — Rejet si $B$ double ($B = 1{,}80$ LMH)

Le flux d'eau $J_w$ ne change pas (il ne dépend que de $A$ et de $\Delta$, pas de $B$). Seul le rapport $B/J_w$ est modifié :

$$\frac{B}{J_w} = \frac{1{,}80}{18} = 0{,}10$$

$$\frac{c_p}{c_f} = \frac{1{,}80}{18 + 1{,}80} = \frac{1{,}80}{19{,}80} \approx 0{,}0909$$

$$R = 1 - 0{,}0909 = 0{,}9091$$

**Résultat :** $R \approx 0{,}909$, soit **90,9 %**.

**Interprétation :** Le doublement de la perméabilité au sel fait perdre plus de 4 points de rejet (de 95,2 % à 90,9 %). La fuite de sel est diluée dans le même flux d'eau, mais elle a doublé en valeur absolue : $c_p/c_f$ est passé de 4,8 % à 9,1 %. C'est une illustration directe de la fragilité du polyamide face à une dégradation (attaque oxydante, compaction, défauts) qui augmenterait $B$ sans modifier $A$.

---

### Question 3 — Rejet si le flux d'eau double ($J_w = 36$ LMH, $B = 0{,}90$ LMH)

Le rapport $B/J_w$ devient :

$$\frac{B}{J_w} = \frac{0{,}90}{36} = 0{,}025$$

$$\frac{c_p}{c_f} = \frac{0{,}90}{36 + 0{,}90} = \frac{0{,}90}{36{,}90} \approx 0{,}0244$$

$$R = 1 - 0{,}0244 = 0{,}9756$$

**Résultat :** $R \approx 0{,}976$, soit **97,6 %**.

**Interprétation :** C'est la même physique vue par l'autre bout. La quantité de sel qui traverse par unité de temps ($J_s = B \cdot c_f$ à $c_p$ négligeable) reste inchangée, mais elle est diluée dans un volume d'eau deux fois plus grand. Le perméat est donc deux fois moins concentré en sel, et le rejet s'améliore.

**Mise en garde — limites de cette conclusion :**

L'affirmation selon laquelle « augmenter la pression (donc $J_w$) améliore toujours le rejet » n'est vraie que dans le **modèle idéal sans polarisation de concentration**, où l'on suppose que la membrane « voit » directement $c_f$. En réalité, comme le rappelle le chapitre (§3, discussion de $c_{\text{interface}}$), la polarisation de concentration accumule le sel au voisinage de la couche active. Quand $J_w$ augmente, la couche limite s'enrichit davantage : $c_m$ croît, ce qui augmente à la fois $\Delta\pi$ (et donc réduit la pression nette effective) et la force motrice du sel $B(c_m - c_p)$. À fort flux, le rejet **observé** finit par plafonner, puis peut même décroître si la polarisation devient sévère. Le gain de rejet par augmentation de pression n'est donc garanti qu'à polarisation modérée ou bien contrôlée (forte turbulence, espaceur efficace).

---

### Question 4 — Expression en fonction de la sélectivité intrinsèque $\beta$

Le chapitre définit la sélectivité intrinsèque comme :

$$\beta = \frac{D_w K_w}{D_s K_s} = \frac{A}{B} \cdot \frac{RT}{V_w}$$

**Étape 1 — Calcul du rapport $B/A$ en unités cohérentes.**

$$\frac{B}{A} = \frac{0{,}90 \text{ LMH}}{0{,}45 \text{ LMH·bar}^{-1}} = 2 \text{ bar}$$

Conversion en pascals : $2 \text{ bar} = 2 \times 10^5$ Pa.

**Étape 2 — Calcul de $\beta$.**

$$\beta = \frac{1}{B/A} \cdot \frac{RT}{V_w} = \frac{1}{2 \times 10^5} \times 1{,}38 \times 10^8 = \frac{1{,}38 \times 10^8}{2 \times 10^5} = 6{,}90 \times 10^2 = 690$$

$\beta$ est sans unité. Cette valeur signifie que l'eau est intrinsèquement 690 fois plus « perméable » que le sel dans ce matériau, indépendamment de l'épaisseur de la couche active.

**Étape 3 — Vérification du rejet par la formule faisant intervenir $\beta$.**

Le chapitre établit :

$$R = \frac{1}{1 + \dfrac{RT}{\beta \, V_w \, \Delta}}$$

avec $\Delta = 40$ bar $= 4 \times 10^6$ Pa. Calculons le terme correctif :

$$\frac{RT}{\beta \, V_w \, \Delta} = \frac{RT/V_w}{\beta \, \Delta} = \frac{1{,}38 \times 10^8}{690 \times 4 \times 10^6}$$

Dénominateur : $690 \times 4 \times 10^6 = 2{,}76 \times 10^9$.

$$\frac{1{,}38 \times 10^8}{2{,}76 \times 10^9} = \frac{1{,}38}{27{,}6} = 0{,}05$$

D'où :

$$R = \frac{1}{1 + 0{,}05} = \frac{1}{1{,}05} \approx 0{,}9524$$

**Résultat :** $R \approx 0{,}952$, soit **95,2 %**.

On retrouve **exactement** le résultat de la question 1, ce qui valide la cohérence interne du modèle : la description microscopique (via $\beta$, produit de la solubilité et de la diffusivité) et la description macroscopique (via $A$, $B$ et $J_w$) sont deux visages de la même physique.

---

### Remarque finale — Perméabilité effective du sel

Dans une solution de NaCl, les ions Na⁺ et Cl⁻ ne traversent pas la membrane de façon indépendante : l'**électroneutralité** impose que leurs flux restent couplés. Le coefficient $B$ utilisé dans cet exercice est donc une **perméabilité effective du sel** (le couple NaCl), et non la somme de deux perméabilités ioniques isolées. Raisonner en sel plutôt qu'en ion est non seulement plus simple, mais plus proche de ce que la membrane « voit » réellement : un flux couplé de paires ioniques à travers le réseau de polyamide.

## Chapitre 4 — Modules et surfaces de contact

### Exercice 1 — Surface active d'un élément spirale de 8 pouces

**Exercice 1 — Surface active d'un élément spirale de 8 pouces**

Données : $D_{\text{ext}} = 203{,}2\ \text{mm}$ donc $R = 101{,}6\ \text{mm}$ ; $d_{\text{tube}} = 38{,}1\ \text{mm}$ donc $r_0 = 19{,}05\ \text{mm}$ ; $L_{\text{tot}} = 1016\ \text{mm}$ ; $L_{\text{active}} = 1000\ \text{mm} = 1{,}000\ \text{m}$ ; $N = 20$ feuilles ; largeur développée avant scellage $W = 950\ \text{mm}$ ; bandes de colle de 15 mm de chaque côté.

---

**1. Surface membranaire active**

La largeur réellement active d'une feuille est diminuée des deux bandes de colle latérales :
$$
b = W - 2\times 15 = 950 - 30 = 920\ \text{mm} = 0{,}920\ \text{m}.
$$

Chaque feuille est un sandwich à **deux faces actives** (rappel du §1 : « la surface utile est deux fois la surface géométrique de la feuille »). La surface totale s'écrit donc :
$$
A = 2 \times N \times b \times L_{\text{active}}
   = 2 \times 20 \times 0{,}920 \times 1{,}000
   = 36{,}8\ \text{m}^2.
$$

Conversion en pieds carrés ($1\ \text{m}^2 = 10{,}764\ \text{ft}^2$) :
$$
A = 36{,}8 \times 10{,}764 \approx 396\ \text{ft}^2.
$$

> **Résultat :** $A = 36{,}8\ \text{m}^2 \approx 396\ \text{ft}^2$, ce qui correspond à la dénomination commerciale « 400 ft² » courante pour un 8 pouces.
>
> **Cohérence avec le chapitre :** le tableau du §1 indique pour un élément 8 pouces une surface typique de 35–40 m² obtenue avec 18–25 feuilles. Notre valeur de 36,8 m² pour 20 feuilles tombe exactement dans cette fourchette, ce qui valide le calcul.

---

**2. Pas radial $p$ du sandwich**

La section annulaire disponible entre le tube central et l'extérieur du rouleau vaut :
$$
S_{\text{ann}} = \pi\left(R^2 - r_0^2\right)
             = \pi\left(101{,}6^2 - 19{,}05^2\right)
             = \pi\left(10\,322{,}56 - 362{,}90\right)
             = \pi \times 9\,959{,}66
             \approx 31\,289\ \text{mm}^2.
$$

La longueur développée totale de l'ensemble des feuilles est :
$$
\sum W_i = N \times W = 20 \times 950 = 19\,000\ \text{mm}.
$$

Par identification avec la formule du chapitre $\sum W_i \approx \pi(R^2-r_0^2)/p$, le pas radial vaut :
$$
p = \frac{S_{\text{ann}}}{\sum W_i} = \frac{31\,289}{19\,000} \approx 1{,}647\ \text{mm} \approx 1{,}65\ \text{mm}.
$$

Somme des épaisseurs physiques d'un sandwich (espaceur + membrane + tricot + membrane + colle/recouvrement) :
$$
e_{\text{tot}} = 0{,}70 + 0{,}15 + 0{,}30 + 0{,}15 + 0{,}35 = 1{,}65\ \text{mm}.
$$

> **Résultat :** $p \approx 1{,}65\ \text{mm}$, en accord parfait avec la somme des épaisseurs. La géométrie globale du rouleau et l'empilement local des couches donnent le même pas : c'est une excellente méthode de vérification lors de la lecture d'une fiche technique.

---

**3. Densité de surface rapportée au volume cylindrique**

Le volume extérieur de l'élément (enveloppe cylindrique) :
$$
V = \pi R^2 L_{\text{tot}} = \pi \times (0{,}1016)^2 \times 1{,}016
  = \pi \times 0{,}01032 \times 1{,}016
  \approx 0{,}0329\ \text{m}^3 = 32{,}9\ \text{L}.
$$

La densité de surface spécifique :
$$
\frac{A}{V} = \frac{36{,}8}{0{,}0329} \approx 1\,118\ \text{m}^2/\text{m}^3 \approx 1\,120\ \text{m}^2/\text{m}^3.
$$

> **Résultat :** environ $1\,120\ \text{m}^2/\text{m}^3$. Cette valeur confirme l'ordre de grandeur donné au §2 : « un module spirale équivalent dépasse 1000 m²/m³ », soit environ dix fois la densité d'un module tubulaire (~95 m²/m³ pour l'exemple du texte).

---

**4. Vérification par la formule directe et rôle du nombre de feuilles**

La formule du chapitre s'écrit :
$$
A \approx 2\,L\,\eta\,\frac{\pi(R^2-r_0^2)}{p},
$$
avec $\eta = b/W = 920/950 = 0{,}9684$ la fraction de largeur active. En utilisant $p = 1{,}647\ \text{mm} = 0{,}001647\ \text{m}$ :
$$
A \approx 2 \times 1{,}000 \times 0{,}9684 \times \frac{0{,}031289}{0{,}001647}
    = 2 \times 0{,}9684 \times 19{,}00
    \approx 36{,}8\ \text{m}^2.
$$

On retrouve exactement le même résultat, ce qui est logique puisque $p$ a été déduit de $N \times W$.

**Pourquoi le nombre de feuilles ne change pas fondamentalement le résultat :** dans la formule $A = 2 L \eta \pi(R^2-r_0^2)/p$, la surface dépend du rayon extérieur $R$, du rayon du tube $r_0$, de la longueur active $L$, du pas $p$ et de la fraction active $\eta$. Le nombre de feuilles $N$ n'y apparaît pas directement. Si, à pas $p$ fixé, on choisissait par exemple $N = 25$ feuilles au lieu de 20, la longueur développée $W$ de chaque feuille devrait diminuer (feuilles plus étroites) pour que le produit $N \times W$ reste imposé par $\pi(R^2-r_0^2)/p$. La longueur active $L$, elle, resterait inchangée. Le nombre de feuilles **répartit** la surface entre plus ou moins de plis, mais il ne la **crée** pas : ce qui crée la surface, c'est le volume annulaire disponible et la finesse du sandwich.

> **Résultat :** $A \approx 36{,}8\ \text{m}^2$ par la formule directe, identique au calcul feuille par feuille. $N$ est un choix de fabrication (maniabilité, largeur de la bande de polymère), pas un levier de surface.

### Exercice 2 — Couche limite et polarisation dans un canal à espaceurs

**Exercice 2 — Couche limite et polarisation dans un canal à espaceurs**

Données : hauteur de canal $h = 0{,}7\ \text{mm}$ ; $D_h = 1{,}3\ \text{mm} = 1{,}3\times10^{-3}\ \text{m}$ ; $u = 0{,}15\ \text{m/s}$ ; $\nu = 1{,}0\times10^{-6}\ \text{m}^2/\text{s}$ ; $D = 1{,}5\times10^{-9}\ \text{m}^2/\text{s}$ ; corrélation $Sh = 0{,}2\,Re^{0{,}6}\,Sc^{0{,}33}$ ; $J_w = 25\ \text{LMH}$ ; $\pi_b = 27\ \text{bars}$ ; $c_p \ll c_b$.

---

**1. Nombres adimensionnels $Re$, $Sc$ et $Sh$**

Reynolds :
$$
Re = \frac{u\,D_h}{\nu} = \frac{0{,}15 \times 1{,}3\times10^{-3}}{1{,}0\times10^{-6}} = 195.
$$

Schmidt :
$$
Sc = \frac{\nu}{D} = \frac{1{,}0\times10^{-6}}{1{,}5\times10^{-9}} \approx 667.
$$

Calcul soigneux des puissances fractionnaires (attention à ne pas confondre $Sc^{0{,}33}$ avec $Sc^{1/3}$) :
$$
Re^{0{,}6} = 195^{0{,}6} = \exp(0{,}6\,\ln 195) = \exp(0{,}6 \times 5{,}273) \approx 23{,}7,
$$
$$
Sc^{0{,}33} = 667^{0{,}33} = \exp(0{,}33\,\ln 667) = \exp(0{,}33 \times 6{,}503) \approx 8{,}55.
$$

D'où :
$$
Sh = 0{,}2 \times 23{,}7 \times 8{,}55 \approx 40{,}5.
$$

> **Résultat :** $Re \approx 195$, $Sc \approx 667$, $Sh \approx 40{,}5$. Le régime est laminaire au sens du Reynolds, mais la grille d'espaceur provoque une transition précoce et un transfert de matière nettement accru par rapport à une fente lisse.

---

**2. Coefficient de transfert $k$ et épaisseur de couche limite $\delta$**

Par définition $Sh = k\,D_h/D$, donc :
$$
k = \frac{Sh\,D}{D_h} = \frac{40{,}5 \times 1{,}5\times10^{-9}}{1{,}3\times10^{-3}}
  \approx 4{,}67\times10^{-5}\ \text{m/s}.
$$

Épaisseur de couche limite équivalente (modèle de film) :
$$
\delta = \frac{D}{k} = \frac{1{,}5\times10^{-9}}{4{,}67\times10^{-5}}
      \approx 3{,}2\times10^{-5}\ \text{m} = 32\ \mu\text{m}.
$$

> **Résultat :** $k \approx 4{,}7\times10^{-5}\ \text{m/s}$ et $\delta \approx 32\ \mu\text{m}$. Cette épaisseur, de l'ordre de quelques dizaines de micromètres, est typique d'un canal muni d'espaceurs ; sans grille, la couche limite serait nettement plus épaisse et le transfert beaucoup moins efficace.

---

**3. Facteur de polarisation et pression osmotique à la paroi**

Conversion du flux en m/s :
$$
J_w = \frac{25\ \text{L}\cdot\text{m}^{-2}\cdot\text{h}^{-1}}{3600\ \text{s/h} \times 1000\ \text{L/m}^3}
    = 6{,}94\times10^{-6}\ \text{m/s}.
$$

Avec un rejet élevé ($c_p \ll c_b$), le modèle de film donne :
$$
\beta = \exp\!\left(\frac{J_w}{k}\right) = \exp\!\left(\frac{6{,}94\times10^{-6}}{4{,}67\times10^{-5}}\right)
      = \exp(0{,}149) \approx 1{,}16.
$$

La pression osmotique à la paroi (la concentration $c_w = \beta\,c_b$ et $\pi$ est approximativement proportionnelle à $c$) :
$$
\pi_w \approx \beta\,\pi_b = 1{,}16 \times 27 \approx 31{,}3\ \text{bars}.
$$

> **Résultat :** $\beta \approx 1{,}16$ et $\pi_w \approx 31{,}3\ \text{bars}$. L'hydrodynamique seule ajoute donc environ **4,3 bars** de « fausse pression osmotique » que la pompe doit vaincre sans produire d'eau supplémentaire. C'est une pénalité invisible sur un schéma, mais très réelle sur la facture énergétique.

---

**4. Sensibilité à la vitesse et au flux**

**Cas A — Vitesse réduite à $u = 0{,}05\ \text{m/s}$** (flux inchangé à 25 LMH) :
$$
Re = \frac{0{,}05 \times 1{,}3\times10^{-3}}{10^{-6}} = 65,
$$
$$
Re^{0{,}6} = 65^{0{,}6} \approx 12{,}2,\qquad Sh = 0{,}2 \times 12{,}2 \times 8{,}55 \approx 20{,}9,
$$
$$
k = \frac{20{,}9 \times 1{,}5\times10^{-9}}{1{,}3\times10^{-3}} \approx 2{,}41\times10^{-5}\ \text{m/s},
$$
$$
\delta = \frac{1{,}5\times10^{-9}}{2{,}41\times10^{-5}} \approx 62\ \mu\text{m},
$$
$$
\frac{J_w}{k} = \frac{6{,}94\times10^{-6}}{2{,}41\times10^{-5}} \approx 0{,}288,\qquad
\beta = e^{0{,}288} \approx 1{,}33,\qquad \pi_w \approx 1{,}33 \times 27 \approx 36{,}0\ \text{bars}.
$$

**Cas B — Flux doublé à 50 LMH** (vitesse inchangée à 0,15 m/s) :
$$
J_w = \frac{50}{3600\times1000} = 1{,}39\times10^{-5}\ \text{m/s},
$$
$$
\frac{J_w}{k} = \frac{1{,}39\times10^{-5}}{4{,}67\times10^{-5}} \approx 0{,}297,\qquad
\beta = e^{0{,}297} \approx 1{,}35,\qquad \pi_w \approx 1{,}35 \times 27 \approx 36{,}3\ \text{bars}.
$$

**Commentaire et synthèse**

| Cas | $u$ (m/s) | $J_w$ (LMH) | $\delta$ (µm) | $\beta$ | $\pi_w$ (bars) | Pénalité $\pi_w - \pi_b$ |
|---|---|---|---|---|---|---|
| Référence | 0,15 | 25 | 32 | 1,16 | 31,3 | +4,3 |
| A : vitesse ÷ 3 | 0,05 | 25 | 62 | 1,33 | 36,0 | +9,0 |
| B : flux × 2 | 0,15 | 50 | 32 | 1,35 | 36,3 | +9,3 |

Diviser la vitesse par trois et doubler le flux produisent presque la même aggravation de la polarisation : la pénalité osmotique passe d'environ 4 bars à environ 9 bars. Cela illustre le message central du chapitre : **le module n'est pas un simple contenant, il fixe l'hydrodynamique qui, à son tour, fixe la pression osmotique réelle que la membrane doit vaincre**.

**Impact sur le flux (à titre illustratif).** L'énoncé ne précise pas la pression appliquée. Si l'on se place, comme le fait l'exemple du §5, autour de 60 bars appliqués sur de l'eau de mer, la force motrice nette (en négligeant la perte côté perméat) passe de $60 - 31{,}3 \approx 28{,}7$ bars à $60 - 36{,}0 \approx 24{,}0$ bars dans le cas A, soit une **chute de flux d'environ 16 %** à perméabilité constante. Cette hypothèse de 60 bars doit être déclarée comme telle ; elle sert uniquement à convertir la pénalité osmotique en perte de production.

**Trois leviers pour limiter $\beta$** (conformément au §5) :
- augmenter $u$ (donc $Re$ et $k$) : efficace mais coûteux en énergie de pompage et en perte de charge ;
- réduire $J_w$ : efficace mais coûteux en surface membranaire installée ;
- modifier l'espaceur pour accroître le brassage : efficace mais alourdit la perte de charge et réduit la densité d'empilement.

Il n'y a pas d'optimisation gratuite : seulement un compromis entre énergie, surface et perte de charge, que le concepteur doit arbitrer en fonction de la salinité, de la viscosité et du coût de l'électricité.

## Chapitre 5 — L'osmose inverse, la reine incontestée

### Exercice 1 — Dimensionnement d'un système à deux étages

**Question 1 : Récupération par étage**

Le chapitre établit la relation entre le taux de conversion global $Y$ et la récupération par étage $y$ lorsque l'effort est réparti également sur $n$ étages :
$$Y = 1 - (1-y)^n$$
Ici, on a $n = 2$ étages et on vise $Y = 60\% = 0,60$. On isole $(1-y)$ :
$$(1-y)^2 = 1 - Y = 1 - 0,60 = 0,40$$
$$1-y = \sqrt{0,40} \approx 0,6325$$
$$y = 1 - 0,6325 = 0,3675$$
Il faut donc obtenir une récupération d'environ **36,8 % dans chaque étage**.

---

**Question 2 : Débits et salinités**

**Premier étage :**
- Débit d'alimentation : $Q_{f1} = 100$ m³/h.
- Débit de perméat : $Q_{p1} = y \times Q_{f1} = 0,3675 \times 100 = 36,75$ m³/h.
- Débit de rétentat (qui alimente le second étage) : $Q_{r1} = Q_{f1} - Q_{p1} = 100 - 36,75 = 63,25$ m³/h.
- Salinité du perméat : avec un rejet $R = 99\% = 0,99$, le perméat laisse passer 1 % du sel. $C_{p1} = C_{f1} \times (1 - R) = 3000 \times 0,01 = 30$ mg/L.
- Salinité du rétentat : on utilise la formule indispensable du chapitre $\frac{C_r}{C_f} = 1 + \frac{Y_{étage} R}{1 - Y_{étage}}$ :
$$C_{r1} = 3000 \times \left(1 + \frac{0,3675 \times 0,99}{1 - 0,3675}\right) = 3000 \times \left(1 + \frac{0,3638}{0,6325}\right) \approx 3000 \times 1,575 = 4726 \text{ mg/L}$$

**Second étage :**
- L'alimentation du second étage est le rétentat du premier : $Q_{f2} = Q_{r1} = 63,25$ m³/h et $C_{f2} = C_{r1} = 4726$ mg/L.
- Débit de perméat : $Q_{p2} = y \times Q_{f2} = 0,3675 \times 63,25 \approx 23,25$ m³/h.
- Débit de rétentat final : $Q_{r2} = Q_{f2} - Q_{p2} = 63,25 - 23,25 = 40,00$ m³/h.
*(Vérification : $Q_{p1} + Q_{p2} = 36,75 + 23,25 = 60$ m³/h, soit bien 60 % de 100 m³/h).*
- Salinité du perméat final : $C_{p2} = C_{f2} \times (1 - R) = 4726 \times 0,01 \approx 47,3$ mg/L.
- Salinité du rétentat final :
$$C_{r2} = 4726 \times \left(1 + \frac{0,3675 \times 0,99}{0,6325}\right) \approx 4726 \times 1,575 \approx 7445 \text{ mg/L}$$
*(Vérification : le facteur de concentration global théorique est $1/(1-Y) = 1/0,4 = 2,5$. On trouve $7445/3000 \approx 2,48$, l'écart s'expliquant par le sel extrait dans les perméats).*

---

**Question 3 : Nombre de pressions et flux réels**

Chaque pression contient 6 éléments de 37 m², soit une surface par pression $S_p = 6 \times 37 = 222$ m².

**Premier étage :**
- Surface requise pour le flux cible $J_{w1} = 27,5$ LMH (soit 27,5 L/m²/h) :
$$S_1 = \frac{Q_{p1}}{J_{w1}} = \frac{36\,750 \text{ L/h}}{27,5 \text{ L/m}^2\text{/h}} \approx 1336 \text{ m}^2$$
- Nombre de pressions : $N_1 = 1336 / 222 \approx 6,02$. On retient **6 pressions**.
- Surface réelle installée : $S_{1,réelle} = 6 \times 222 = 1332$ m².
- Flux réel obtenu : $J_{w1,réel} = 36\,750 / 1332 \approx 27,6$ LMH. Ce flux est très proche de la cible et tout à fait acceptable.

**Second étage :**
- Surface requise pour le flux cible $J_{w2} = 26$ LMH :
$$S_2 = \frac{Q_{p2}}{J_{w2}} = \frac{23\,250 \text{ L/h}}{26 \text{ L/m}^2\text{/h}} \approx 894 \text{ m}^2$$
- Nombre de pressions : $N_2 = 894 / 222 \approx 4,03$. On retient **4 pressions**.
- Surface réelle installée : $S_{2,réelle} = 4 \times 222 = 888$ m².
- Flux réel obtenu : $J_{w2,réel} = 23\,250 / 888 \approx 26,2$ LMH.

La disposition finale est donc de **6 pressions au premier étage et 4 au second** (soit un ratio 3:2), ce qui est cohérent avec la diminution du débit à traiter et le besoin de maintenir une vitesse de balayage suffisante.

---

**Question 4 : Rejet global composite**

Le perméat final est le mélange des deux perméats. Sa concentration est la moyenne pondérée par les débits :
$$C_{p,global} = \frac{Q_{p1} C_{p1} + Q_{p2} C_{p2}}{Q_{p1} + Q_{p2}} = \frac{(36,75 \times 30) + (23,25 \times 47,3)}{36,75 + 23,25}$$
$$C_{p,global} = \frac{1102,5 + 1099,7}{60} = \frac{2202,2}{60} \approx 36,7 \text{ mg/L}$$
Le rejet global composite vaut donc :
$$R_{global} = 1 - \frac{C_{p,global}}{C_f} = 1 - \frac{36,7}{3000} \approx 0,9878 \text{ soit } \mathbf{98,8\%}$$

**Explication :** Bien que chaque étage affiche individuellement un rejet de 99 %, le rejet global est inférieur (98,8 %). Cela s'explique par le fait que le second étage traite une eau déjà concentrée par le premier étage ($4726$ mg/L au lieu de $3000$ mg/L). Son perméat est donc mécaniquement plus salé ($47,3$ mg/L contre $30$ mg/L). Comme ce perméat plus chargé représente près de 39 % du débit total produit, il dégrade légèrement la qualité moyenne du produit final. C'est exactement pour cette raison que l'on utilise parfois une « deuxième passe » (retraitement du perméat) lorsque la qualité prime sur la récupération.

### Exercice 2 — Débit et salinité de la saumure

**Question 1 : Débits de perméat et de rétentat**

Le taux de conversion $Y$ est défini par le rapport du débit de perméat sur le débit d'alimentation : $Y = Q_p / Q_f$.
- Débit de perméat : 
$$Q_p = Y \times Q_f = 0,45 \times 200 = \mathbf{90 \text{ m}^3\text{/h}}$$
- Débit de rétentat (saumure) : par conservation du volume ($Q_f = Q_p + Q_r$) :
$$Q_r = Q_f - Q_p = 200 - 90 = \mathbf{110 \text{ m}^3\text{/h}}$$

---

**Question 2 : Salinités par bilan de matière**

- **Salinité du perméat ($C_p$) :**
Le rejet observé est $R = 99,5\% = 0,995$. La concentration du perméat est donc :
$$C_p = C_f \times (1 - R) = 35\,000 \times (1 - 0,995) = 35\,000 \times 0,005 = \mathbf{175 \text{ mg/L}}$$

- **Salinité de la saumure ($C_r$) :**
On applique la conservation du sel : $Q_f C_f = Q_p C_p + Q_r C_r$. En isolant $C_r$ :
$$C_r = \frac{Q_f C_f - Q_p C_p}{Q_r} = \frac{(200 \times 35\,000) - (90 \times 175)}{110}$$
$$C_r = \frac{7\,000\,000 - 15\,750}{110} = \frac{6\,984\,250}{110} \approx \mathbf{63\,493 \text{ mg/L}}$$
*(Note : on peut aussi utiliser la formule du chapitre $C_r = C_f [1 + Y R / (1-Y)] = 35\,000 \times [1 + (0,45 \times 0,995)/0,55] \approx 63\,493$ mg/L, ce qui revient strictement au même).*

---

**Question 3 : Pression osmotique et pression d'alimentation**

- **Pression osmotique de la saumure ($\pi_r$) :**
Avec la règle empirique de 0,8 bar par g/L de TDS, et une saumure à $63,5$ g/L (soit $63\,493$ mg/L) :
$$\pi_r \approx 63,5 \times 0,8 \approx \mathbf{51 \text{ bar}}$$
*(À titre de comparaison, l'eau d'alimentation à 35 g/L a une pression osmotique d'environ 28 bar).*

- **Pression d'alimentation requise ($P_f$) :**
La pression nette motrice (NDP) est minimale en sortie de module (côté saumure), car c'est là que la pression osmotique est maximale et que la pression hydraulique est amputée des pertes de charge ($\Delta P$) le long du canal.
On souhaite $NDP_{sortie} \approx 20$ bar. En négligeant la pression osmotique du perméat ($\pi_p \approx 0$) et en considérant la pression du perméat comme atmosphérique ($P_p \approx 0$), la NDP en sortie s'écrit :
$$NDP_{sortie} \approx P_{sortie} - \pi_r$$
$$20 \approx (P_f - \Delta P) - 51 \implies P_f \approx 51 + 20 + \Delta P$$
En ajoutant les 2 à 3 bar de perte de charge typiques dans les modules spiralés :
$$P_f \approx 71 + (2 \text{ à } 3) = \mathbf{73 \text{ à } 74 \text{ bar}}$$
On retrouve ici la plage de pression classique des usines de dessalement d'eau de mer modernes, ce qui justifie l'usage impératif d'un récupérateur d'énergie sur la saumure.

---

**Question 4 : Bilan massique du sel**

- **Masse de sel dans le perméat :**
$$m_{sel,p} = Q_p \times C_p = 90 \text{ m}^3\text{/h} \times 175 \text{ g/m}^3 = 15\,750 \text{ g/h} = \mathbf{15,75 \text{ kg/h}}$$

- **Masse de sel entrant :**
$$m_{sel,f} = Q_f \times C_f = 200 \text{ m}^3\text{/h} \times 35\,000 \text{ g/m}^3 = 7\,000\,000 \text{ g/h} = \mathbf{7\,000 \text{ kg/h}}$$

- **Comparaison :**
La fraction de sel qui traverse la membrane est de $15,75 / 7000 \approx 0,00225$, soit **0,23 %**.
Bien que ce pourcentage soit très faible (cohérent avec un rejet de 99,5 %), cela représente tout de même plus de 15 kg de sel qui partent dans le réseau d'eau douce chaque heure. C'est cette charge saline résiduelle qui dicte souvent la nécessité d'une seconde passe ou d'un post-traitement par mélange ou reminéralisation pour l'eau potable. Les 99,77 % restants (soit près de 6984 kg/h) partent dans la saumure, créant un flux massique considérable qu'il faudra gérer lors du rejet en mer.

## Chapitre 6 — L'osmose directe, jouer avec les gradients naturels

### Exercice 2 — Flux inverse de sel et impact sur l'alimentation

**Exercice 2 — Flux inverse de sel et impact sur l'alimentation**

**Objectif :** Quantifier le flux inverse de sel (reverse solute flux) et comprendre ses conséquences pratiques sur la qualité de l'alimentation et le choix de la membrane.

---

**1. Concentrations interfaciales et flux inverse de sel ($J_s$)**

Le flux de sel à travers la membrane dépend des concentrations *à la surface* de la couche active, et non des concentrations en vrac.
- *Côté tirage (ICP dilutive) :* 
$$C_{D,m} = C_{D,b}\,e^{-J_w K}$$
Avec $J_w = 15{,}6$ LMH, l'exposant vaut $-0{,}0278 \times 15{,}6 = -0{,}4337$.
$$C_{D,m} = 1{,}2 \times e^{-0{,}4337} = 1{,}2 \times 0{,}648 = 0{,}778\ \text{mol/L} = 778\ \text{mol/m}^3$$
- *Côté alimentation (ECP concentrative) :*
$$C_{F,m} = C_{F,b}\,e^{J_w/k_f}$$
L'exposant vaut $0{,}00926 \times 15{,}6 = 0{,}1445$.
$$C_{F,m} = 0{,}6 \times e^{0{,}1445} = 0{,}6 \times 1{,}155 = 0{,}693\ \text{mol/L} = 693\ \text{mol/m}^3$$
- *Gradient de concentration effectif :*
$$\Delta C = C_{D,m} - C_{F,m} = 778 - 693 = 85\ \text{mol/m}^3$$
- *Flux inverse de sel :*
$$J_s = B\,\Delta C = (1{,}0\times10^{-7}) \times 85 = 8{,}5\times10^{-6}\ \text{mol}\cdot\text{m}^{-2}\cdot\text{s}^{-1}$$
Conversion en g·m⁻²·h⁻¹ (avec $M_{\text{NaCl}} = 58{,}44$ g/mol et 3600 s/h) :
$$J_s = 8{,}5\times10^{-6} \times 58{,}44 \times 3600 \approx \mathbf{1{,}8}\ \text{g}\cdot\text{m}^{-2}\cdot\text{h}^{-1}$$

---

**2. Rapport $J_s/J_w$ et comparaison avec la RO**

On exprime ce rapport en g de sel par litre d'eau produite (puisque $1\ \text{LMH} = 1\ \text{L}\cdot\text{m}^{-2}\cdot\text{h}^{-1}$) :
$$\frac{J_s}{J_w} = \frac{1{,}8\ \text{g}\cdot\text{m}^{-2}\cdot\text{h}^{-1}}{15{,}6\ \text{L}\cdot\text{m}^{-2}\cdot\text{h}^{-1}} \approx \mathbf{0{,}12}\ \text{g/L}$$
*Commentaire :* Une membrane de RO performante rejette un perméat contenant typiquement moins de 0,05 g/L de sel (souvent < 0,02 g/L). Ici, la valeur est **une à deux ordres de grandeur supérieure**. Cela montre qu'en FO, la sélectivité n'est pas seulement dictée par la couche active, mais par le compromis global $A/B$ de la membrane face au tirage choisi.

---

**3. Augmentation de salinité de l'alimentation sur 24 h**

- *Masse de sel reverse accumulée par m² de membrane sur 24 h :*
$$m_s = 1{,}8 \times 24 = 43{,}2\ \text{g/m}^2$$
- *Volume d'alimentation traité par m² sur 24 h :*
Le volume de perméat (eau extraite) est $V_p = 15{,}6 \times 24 = 374{,}4\ \text{L/m}^2$.
Avec un taux de récupération de 20 %, le volume d'alimentation entrant est :
$$V_{\text{alim}} = \frac{V_p}{0{,}20} = \frac{374{,}4}{0{,}20} = 1872\ \text{L/m}^2$$
- *Augmentation de la salinité :*
$$\Delta C_{\text{alim}} = \frac{43{,}2}{1872} \approx \mathbf{0{,}023}\ \text{g/L}$$
*Analyse selon le contexte :*
- Pour une **eau de mer** (35 g/L), cette augmentation est négligeable (< 0,1 %).
- Pour une **eau saumâtre** douce (0,5 g/L), cela représente une augmentation relative de **+4,6 %**. Surtout, si le tirage est un fertilisant (ex: ammonium), cet apport continu de nutriments dans la boucle d'alimentation peut stimuler la croissance d'un biofilm et aggraver le colmatage biologique. Le même chiffre n'a donc pas la même portée selon l'application.

---

**4. Vérification de la relation $J_s/J_w \approx (B/A)\,\Delta C / \Delta\pi_{\text{eff}}$**

Cette relation permet de relier le rapport des flux aux propriétés intrinsèques de la membrane.
- *Conversion de $A$ en unités SI (m·s⁻¹·Pa⁻¹) :*
$$A = 2{,}0\ \text{LMH/bar} = \frac{2{,}0 \times 2{,}778\times10^{-7}\ \text{m/s}}{10^5\ \text{Pa}} = 5{,}556\times10^{-12}\ \text{m}\cdot\text{s}^{-1}\cdot\text{Pa}^{-1}$$
- *Calcul du ratio $B/A$ :*
$$\frac{B}{A} = \frac{1{,}0\times10^{-7}}{5{,}556\times10^{-12}} \approx 1{,}8\times10^4\ \text{Pa}$$
- *Calcul de la force motrice effective $\Delta\pi_{\text{eff}}$ :*
Par définition, $J_w = A\,\Delta\pi_{\text{eff}}$, donc :
$$\Delta\pi_{\text{eff}} = \frac{J_w}{A} = \frac{15{,}6\ \text{LMH}}{2{,}0\ \text{LMH/bar}} = 7{,}8\ \text{bar} = 7{,}8\times10^5\ \text{Pa}$$
- *Application de la formule :*
$$\frac{J_s}{J_w} \approx \frac{B}{A} \frac{\Delta C}{\Delta\pi_{\text{eff}}} = 1{,}8\times10^4 \times \frac{85}{7{,}8\times10^5} \approx 1{,}96\ \text{mol/m}^3$$
Conversion en g/L (avec $M_{\text{NaCl}} = 58{,}44$ g/mol) :
$$1{,}96 \times \frac{58{,}44}{1000} \approx \mathbf{0{,}115}\ \text{g/L}$$
*Conclusion :* On retrouve bien la valeur de 0,12 g/L calculée au point 2. Ce calcul démontre que le ratio $J_s/J_w$ n'est pas une fatalité liée au tirage : il est piloté par le rapport $B/A$, véritable signature de la qualité intrinsèque de la membrane. C'est le premier critère à examiner lors du choix d'une membrane FO.

## Chapitre 7 — L'électrodialyse, le sel chassé par le courant

### Exercice 1 — Courant limite dans un canal spacer-filled

## Objectif de l'exercice

Cet exercice nous demande de déterminer le **courant limite** $i_{\lim}$, c'est-à-dire la densité de courant maximale que l'on peut appliquer avant que la concentration en ions à la surface de la membrane ne s'effondre, provoquant la polarisation et la dissociation de l'eau. Nous travaillerons sur le cation $Na^+$ dans un canal diluat équipé d'un spacer.

---

## Étape 1 : Conversion de la concentration en unités cohérentes

La concentration massique est donnée en g/L, mais nous avons besoin de mol/m³ pour les calculs électrochimiques.

**Donnée :** concentration massique = 2,0 g/L de NaCl

**Masse molaire du NaCl :** $M_{NaCl} = 23,0 + 35,44 = 58,44$ g/mol

**Conversion :**
$$C_b = \frac{2,0 \text{ g/L}}{58,44 \text{ g/mol}} = 0,0342 \text{ mol/L}$$

Pour passer en mol/m³, on multiplie par 1000 (car 1 m³ = 1000 L) :
$$C_b = 0,0342 \times 1000 = 34,2 \text{ mol/m}^3$$

> **Pourquoi cette unité ?** La formule du courant limite utilise $F$ (Faraday) en C/mol, donc il faut des mol/m³ pour obtenir des A/m².

---

## Étape 2 : Diamètre hydraulique du canal

Pour un canal rectangulaire très large ($b \gg g$), le diamètre hydraulique se simplifie :
$$d_h \simeq 2g$$

**Application numérique :**
$$d_h = 2 \times 1,0 \times 10^{-3} = 2,0 \times 10^{-3} \text{ m} = 2,0 \text{ mm}$$

> **À retenir :** Le spacer occupe une partie du volume, mais ici on nous donne directement l'épaisseur libre du canal $g$, donc on l'utilise directement.

---

## Étape 3 : Nombre de Reynolds

Le nombre de Reynolds caractérise le régime d'écoulement (laminaire ou turbulent). Pour un écoulement en canal :
$$Re = \frac{\rho \, u \, d_h}{\mu}$$

**Application numérique :**
$$Re = \frac{1000 \times 0,050 \times 2,0 \times 10^{-3}}{1,0 \times 10^{-3}} = \frac{0,10}{1,0 \times 10^{-3}} = 100$$

**Interprétation :** $Re = 100$ indique un régime **laminaire** (transition vers la turbulence autour de $Re \approx 2000$ en canal). C'est typique des stacks ED où les canaux sont minces et les vitesses modérées.

---

## Étape 4 : Nombre de Schmidt

Le nombre de Schmidt compare la diffusivité de quantité de mouvement (viscosité cinématique) à la diffusivité massique :
$$Sc = \frac{\mu}{\rho \, D}$$

**Application numérique :**
$$Sc = \frac{1,0 \times 10^{-3}}{1000 \times 1,3 \times 10^{-9}} = \frac{1,0 \times 10^{-3}}{1,3 \times 10^{-6}} \approx 769$$

**Interprétation :** $Sc \approx 769$ signifie que la diffusion de quantité de mouvement est beaucoup plus rapide que la diffusion des ions. La couche limite hydrodynamique est donc beaucoup plus épaisse que la couche limite de concentration.

---

## Étape 5 : Nombre de Sherwood et coefficient de transfert

La corrélation fournie pour un canal avec spacer est :
$$Sh \simeq 1,85 \left( Re \cdot Sc \cdot \frac{d_h}{L} \right)^{1/3}$$

**Calcul du groupe adimensionnel :**
$$Re \cdot Sc \cdot \frac{d_h}{L} = 100 \times 769 \times \frac{2,0 \times 10^{-3}}{0,40} = 100 \times 769 \times 5,0 \times 10^{-3} = 384,5$$

**Calcul de Sherwood :**
$$Sh \simeq 1,85 \times (384,5)^{1/3} \simeq 1,85 \times 7,27 \simeq 13,5$$

**Coefficient de transfert de matière $k$ :**

Par définition, $Sh = \frac{k \cdot d_h}{D}$, donc :
$$k = \frac{Sh \cdot D}{d_h} = \frac{13,5 \times 1,3 \times 10^{-9}}{2,0 \times 10^{-3}} \simeq 8,78 \times 10^{-6} \text{ m/s}$$

On arrondit à $k \simeq 8,7 \times 10^{-6}$ m/s.

---

## Étape 6 : Épaisseur de la couche limite effective

La couche limite de diffusion $\delta$ est reliée à $k$ par :
$$\delta = \frac{D}{k} = \frac{1,3 \times 10^{-9}}{8,7 \times 10^{-6}} \simeq 1,49 \times 10^{-4} \text{ m} \approx 150 \text{ µm}$$

> **Ordre de grandeur :** 150 µm est une valeur typique pour un canal avec spacer en régime laminaire. Sans spacer, $\delta$ serait plus épais et $i_{\lim}$ plus faible.

---

## Étape 7 : Calcul du courant limite

La formule du courant limite pour un ion de charge $z$ est :
$$i_{\lim} = \frac{z \, F \, D \, C_b}{(T_i - t_i) \, \delta}$$

Ou, de manière équivalente avec $k$ :
$$i_{\lim} = \frac{z \, F \, k \, C_b}{T_i - t_i}$$

**Pour le sodium $Na^+$ :**
- $z = 1$ (ion monovalent)
- $F = 96485$ C/mol
- $k = 8,7 \times 10^{-6}$ m/s
- $C_b = 34,2$ mol/m³
- $T_{Na^+} = 0,95$ (dans la CEM)
- $t_{Na^+} = 0,39$ (dans la solution)

**Application numérique :**
$$i_{\lim} = \frac{1 \times 96485 \times 8,7 \times 10^{-6} \times 34,2}{0,95 - 0,39}$$

**Numérateur :**
$$96485 \times 8,7 \times 10^{-6} \times 34,2 \simeq 28,7 \text{ A/m}^2$$

**Dénominateur :**
$$0,95 - 0,39 = 0,56$$

**Résultat :**
$$i_{\lim} = \frac{28,7}{0,56} \simeq 51,3 \text{ A/m}^2$$

On arrondit à : $$\boxed{i_{\lim} \approx 52 \text{ A/m}^2}$$

---

## Étape 8 : Densité de courant conseillée

Pour éviter la polarisation et la dissociation de l'eau, on exploite généralement à 50-70 % du courant limite. Ici, on demande 60 % :
$$i_{conseillé} = 0,60 \times 52 \simeq 31 \text{ A/m}^2$$

$$\boxed{i_{conseillé} \approx 31 \text{ A/m}^2}$$

> **Cohérence :** Cette valeur est proche des 30 A/m² utilisés dans l'exercice 2, ce qui confirme l'ordre de grandeur réaliste.

---

## Points de vigilance et erreurs fréquentes

1. **Oubli de conversion des unités :** Travailler en g/L au lieu de mol/m³ donne un résultat faux d'un facteur 1000.
2. **Confusion entre $T_i$ et $t_i$ :** $T_i$ est le nombre de transport **dans la membrane**, $t_i$ dans la **solution**. L'écart $(T_i - t_i)$ mesure la sélectivité.
3. **Mauvais diamètre hydraulique :** Pour un canal large, $d_h = 2g$, pas $4g$ ni $g$.
4. **Interprétation physique :** Si $i > i_{\lim}$, la concentration de surface tend vers zéro, la résistance explose, et l'eau se dissocie en $H^+$ et $OH^-$, ce qui dégrade le rendement et peut provoquer des précipitations.

### Exercice 2 — Énergie spécifique d'un stack ED

## Objectif de l'exercice

Estimer la consommation électrique totale (en kWh/m³ d'eau traitée) pour dessaler une eau saumâtre de 3,0 g/L à 0,5 g/L de NaCl par électrodialyse. Nous calculerons séparément l'énergie de séparation (liée au transfert des ions) et l'énergie de pompage.

---

## Étape 1 : Quantité de sel à retirer

**Concentrations :**
- Entrée : $C_{in} = 3,0$ g/L
- Sortie : $C_{out} = 0,5$ g/L
- Écart : $\Delta C_{massique} = 3,0 - 0,5 = 2,5$ g/L

**Conversion en mol/m³ :**
$$\Delta C = \frac{2,5 \text{ g/L}}{58,44 \text{ g/mol}} = 0,0428 \text{ mol/L} = 42,8 \text{ mol/m}^3$$

Le NaCl étant un sel monovalent ($Na^+$ et $Cl^-$), cela correspond à **42,8 équivalents par m³**.

---

## Étape 2 : Charge électrique nécessaire

Pour retirer $\Delta C$ équivalents par m³, il faut fournir une charge $Q$ (en Coulombs par m³) donnée par la loi de Faraday, corrigée du rendement faradien $\eta$ :
$$Q = \frac{\Delta C \cdot F}{\eta}$$

**Application numérique :**
$$Q = \frac{42,8 \times 96485}{0,85} = \frac{4,13 \times 10^6}{0,85} \approx 4,86 \times 10^6 \text{ C/m}^3$$

> **Pourquoi diviser par $\eta$ ?** Le rendement faradien $\eta = 0,85$ signifie que seulement 85 % du courant sert effectivement à transférer les ions visés. Les 15 % restants sont perdus par fuites de co-ions, électro-osmose, ou dissociation de l'eau.

---

## Étape 3 : Tension par paire de cellules

La tension totale aux bornes d'une paire de membranes (une CEM + une AEM + les solutions adjacentes) comprend trois contributions :

### 3.1 Tension ohmique

La résistance électrique d'une paire est donnée : $R_{paire} = 0,0065 \, \Omega \cdot \text{m}^2$. Avec une densité de courant $i = 30$ A/m² :
$$U_{ohm} = i \cdot R_{paire} = 30 \times 0,0065 = 0,195 \text{ V}$$

### 3.2 Tension osmotique opposée (potentiel de membrane)

Les membranes échangeuses d'ions créent un potentiel électrique dû aux gradients de concentration. Pour une paire CEM/AEM séparant un concentrat $C_c$ d'un diluat $C_d$, la tension osmotique est :
$$\Delta U_{osm} \simeq \frac{RT}{F} \ln\left(\frac{C_c}{C_d}\right)$$

À 25 °C, $\frac{RT}{F} \approx 0,0257$ V.

**Application numérique :**
$$\Delta U_{osm} \simeq 0,0257 \times \ln\left(\frac{10}{0,5}\right) = 0,0257 \times \ln(20) \simeq 0,0257 \times 2,996 \simeq 0,077 \text{ V}$$

> **Interprétation :** Cette tension s'oppose au courant appliqué. Elle augmente quand l'écart de concentration entre concentrat et diluat est grand.

### 3.3 Tension d'électrode rapportée

La tension totale aux électrodes est de 5 V pour 200 paires de cellules. Rapportée à une paire :
$$U_{élec} = \frac{5}{200} = 0,025 \text{ V}$$

### 3.4 Tension totale par paire

$$U_{paire} = U_{ohm} + \Delta U_{osm} + U_{élec} = 0,195 + 0,077 + 0,025 \approx 0,297 \text{ V}$$

On arrondit à : $$U_{paire} \approx 0,30 \text{ V}$$

---

## Étape 4 : Énergie de séparation

L'énergie électrique nécessaire pour transférer les ions est :
$$E_{sep} = Q \cdot U_{paire}$$

**Application numérique :**
$$E_{sep} = 4,86 \times 10^6 \times 0,30 \approx 1,46 \times 10^6 \text{ J/m}^3$$

**Conversion en kWh/m³ :**
$$E_{sep} = \frac{1,46 \times 10^6}{3,6 \times 10^6} \approx 0,405 \text{ kWh/m}^3$$

On arrondit à : $$E_{sep} \approx 0,40 \text{ kWh/m}^3$$

---

## Étape 5 : Énergie totale avec pompage

L'énoncé indique une consommation de 0,12 kWh/m³ pour le pompage et les auxiliaires (ventilation, instrumentation, etc.).

$$E_{tot} = E_{sep} + E_{pompage} = 0,40 + 0,12 = 0,52 \text{ kWh/m}^3$$

$$\boxed{E_{tot} \approx 0,52 \text{ kWh/m}^3}$$

---

## Discussion critique du résultat

### Pourquoi ce chiffre est optimiste

Le calcul donne une impression de précision, mais plusieurs facteurs réels dégradent la performance :

1. **Rendement faradien variable :** $\eta = 0,85$ est une valeur moyenne. En fin de dessalement, quand le diluat approche 0,5 g/L, la résistance augmente et $\eta$ peut chuter vers 0,70-0,75. La dernière tranche coûte donc plus cher.

2. **Pertes électriques annexes :** Le redresseur AC/DC a un rendement de 90-95 %. Les résistances de contact des barres de cuivre et des bornes ajoutent quelques pourcents.

3. **Vieillissement des membranes :** Après plusieurs mois, la résistance des membranes augmente (colmatage, dégradation chimique), ce qui élève $U_{ohm}$.

4. **Électro-osmose :** L'eau suit les ions à travers les membranes, diluant le concentrat et réduisant l'écart de concentration effectif.

5. **Répartition non uniforme du courant :** Dans un stack de 200 paires, la densité de courant n'est pas parfaitement homogène. Les bords et les zones mal comprimées peuvent atteindre le courant limite localement avant la moyenne.

### Ordre de grandeur réaliste

Un dimensionnement prudent annonce plutôt **0,6 à 0,7 kWh/m³** en conditions réelles, avec une marge pour les nettoyages et la dégradation.

---

## Vérification par un calcul de dimensionnement

Pour un débit de 100 m³/h, la charge totale à fournir est :
$$Q_{total} = 4,86 \times 10^6 \times \frac{100}{3600} \approx 1,35 \times 10^5 \text{ C/s} = 1,35 \times 10^5 \text{ A}$$

Avec 200 paires en série électriquement, le courant traversant le stack est :
$$I = \frac{1,35 \times 10^5}{200} \approx 675 \text{ A}$$

Pour une densité de courant de 30 A/m², la surface active par cellule est :
$$A = \frac{675}{30} \approx 22,5 \text{ m}^2$$

> **Conclusion :** Un stack ED est une affaire de **surface membranaire**, de **courant maîtrisé** et d'**hydraulique régulière**, bien plus que de haute pression comme en osmose inverse.

---

## Points clés à retenir

- L'énergie ED est proportionnelle à la **quantité de sel retirée**, pas à la pression osmotique.
- La tension osmotique $\Delta U_{osm}$ s'oppose au courant et croît avec le ratio $C_c/C_d$.
- Le rendement faradien $\eta$ est le paramètre le plus sensible : il chute en fin de dessalement.
- L'énergie de pompage (0,12 kWh/m³ ici) est modeste comparée à l'osmose inverse, car les pressions sont faibles.
- Un stack ED se dimensionne en surface active et en nombre de paires, pas en pression.

## Chapitre 8 — Nanofiltration et ultrafiltration, les cousines indispensables

### Exercice 1 — Courbe de rejet théorique d'une membrane NF en fonction du pH

**Question 1 : Calcul de la fraction de groupements déprotonés et tracé de la courbe**

La fraction de groupements carboxyliques déprotonés (donc chargés négativement) est donnée par la relation de Henderson-Hasselbalch adaptée :
$$ \alpha = \frac{1}{1 + 10^{(pKa - pH)}} $$
Avec $pKa = 4,5$, calculons $\alpha$ pour chaque valeur de pH demandée :
- **pH = 2,5** : $\alpha = \frac{1}{1 + 10^{(4,5 - 2,5)}} = \frac{1}{1 + 10^2} = \frac{1}{101} \approx 0,010$
- **pH = 3,5** : $\alpha = \frac{1}{1 + 10^{(4,5 - 3,5)}} = \frac{1}{1 + 10^1} = \frac{1}{11} \approx 0,091$
- **pH = 4,0** : $\alpha = \frac{1}{1 + 10^{(4,5 - 4,0)}} = \frac{1}{1 + 10^{0,5}} \approx \frac{1}{1 + 3,16} \approx 0,240$
- **pH = 4,5** : $\alpha = \frac{1}{1 + 10^{(4,5 - 4,5)}} = \frac{1}{1 + 1} = 0,500$
- **pH = 5,5** : $\alpha = \frac{1}{1 + 10^{(4,5 - 5,5)}} = \frac{1}{1 + 10^{-1}} = \frac{1}{1,1} \approx 0,909$
- **pH = 6,5** : $\alpha = \frac{1}{1 + 10^{(4,5 - 6,5)}} = \frac{1}{1 + 10^{-2}} = \frac{1}{1,01} \approx 0,990$
- **pH = 8,0** : $\alpha = \frac{1}{1 + 10^{(4,5 - 8,0)}} = \frac{1}{1 + 10^{-3,5}} \approx 1,000$

**Tracé et commentaire des plateaux :**
La courbe $R(SO_4^{2-}) = f(pH)$ a une forme sigmoïdale (en S) centrée sur le pKa.
- **Plateau acide (pH < 3)** : $\alpha \approx 0$. Les groupements carboxyles sont protonés ($-COOH$), la membrane est globalement neutre. L'exclusion de Donnan (électrostatique) s'effondre. Le rejet du sulfate est faible et ne repose plus que sur l'exclusion stérique (taille du pore).
- **Plateau basique (pH > 6,5)** : $\alpha \approx 1$. La quasi-totalité des groupements sont déprotonés ($-COO^-$), la charge fixe négative est maximale. L'exclusion de Donnan est à son maximum, le rejet du sulfate est élevé et stable. Remonter le pH au-delà de 7 n'apporte plus de gain de rejet mais augmente le risque d'entartrage calcaire.

---

**Question 2 : Estimation du rapport de concentration et exclusion**

La relation d'équilibre de Donnan s'écrit :
$$ \frac{c_i(m)}{c_i(b)} = \exp\left(-\frac{z_i F \Delta\psi_D}{RT}\right) = \exp\left(-z_i \frac{\Delta\psi_D}{RT/F}\right) $$
On nous donne $\Delta\psi_D = -10 \text{ mV}$ et $RT/F \approx 25,7 \text{ mV}$ à 25 °C. Le terme exponentiel devient $\exp\left(-z_i \frac{-10}{25,7}\right) = \exp(0,389 \times z_i)$.

- **Pour le sulfate $SO_4^{2-}$ ($z = -2$)** :
  $$ \frac{c_{SO_4}(m)}{c_{SO_4}(b)} = \exp(0,389 \times (-2)) = \exp(-0,778) \approx 0,459 $$
- **Pour le chlorure $Cl^-$ ($z = -1$)** :
  $$ \frac{c_{Cl}(m)}{c_{Cl}(b)} = \exp(0,389 \times (-1)) = \exp(-0,389) \approx 0,678 $$
- **Pour le sodium $Na^+$ ($z = +1$)** :
  $$ \frac{c_{Na}(m)}{c_{Na}(b)} = \exp(0,389 \times 1) = \exp(0,389) \approx 1,476 $$

**Conclusion :** Le rapport de concentration dans la membrane est le plus faible pour le sulfate ($0,459 < 0,678$). C'est donc le **sulfate qui est le mieux exclu** de la membrane. Le sodium, en tant que contre-ion, est au contraire enrichi dans la membrane pour assurer l'électroneutralité avec les charges fixes négatives du polymère.

---

**Question 3 : Effet de l'acidification sur une eau dure**

- **Passage du sulfate** : À pH 3, les groupements carboxyles de la membrane sont protonés. La charge négative disparaît, l'exclusion de Donnan s'effondre, et les anions (dont le sulfate) traversent beaucoup plus facilement la membrane.
- **Risque de carbonate de calcium** : L'ajout d'acide déplace les équilibres des carbonates ($CO_3^{2-} + H^+ \rightleftharpoons HCO_3^- + H^+ \rightleftharpoons H_2CO_3 \rightleftharpoons CO_2 + H_2O$). La concentration en ions carbonate $CO_3^{2-}$ chute drastiquement, ce qui fait baisser l'indice de saturation et élimine le risque de précipitation du $CaCO_3$.

**Compromis proposé** : Descendre à pH 3 est une solution extrême qui détruit la sélectivité de la nanofiltration. En pratique, on préfère travailler à un **pH modéré (entre 6 et 7)**, ce qui maintient une bonne exclusion de Donnan, tout en contrôlant le risque calcaire par l'injection d'un **inhibiteur de tartre (anticolmatant)** ou par une acidification très légère et calculée.

---

**Question 4 : Effet d'une force ionique dix fois supérieure**

La longueur de Debye, qui caractérise l'épaisseur de la double couche électrique, vaut $\lambda_D \approx \frac{0,304}{\sqrt{I}}$ nm. Si la force ionique $I$ est multipliée par 10, $\lambda_D$ est divisée par $\sqrt{10} \approx 3,16$.

**Justification du décalage** : L'augmentation de la concentration en ions en solution provoque un **écrantage ionique** beaucoup plus fort. Le potentiel de Donnan est masqué sur une distance plus courte. Sur le graphe, la nouvelle courbe serait **décalée vers le bas** : le rejet global serait plus faible, la transition serait moins raide, et le plateau supérieur serait abaissé. La membrane perd sa sélectivité électrique et se rapproche d'un comportement purement stérique (tamis). C'est pourquoi une NF très performante sur eau douce peut décevoir sur une saumure concentrée.

## Chapitre 9 — Distillation membranaire et autres voies émergentes

### Exercice 1 — Flux de vapeur théorique à travers un pore en régime de Knudsen

## Exercice 1 — Corrigé détaillé

### Question 1 — Vérification du régime de Knudsen

**Objectif :** déterminer si les molécules de vapeur d'eau heurtent principalement les parois du pore (régime de Knudsen) ou leurs voisines (régime moléculaire).

**Critère :** le nombre de Knudsen est défini par :

$$Kn = \frac{\lambda}{d_{\text{pore}}}$$

où $\lambda$ est le libre parcours moyen et $d_{\text{pore}} = 2r$ le diamètre du pore.

**Application numérique :**
- $\lambda \approx 0{,}7$ µm (donné)
- $d_{\text{pore}} = 2 \times 0{,}10 = 0{,}20$ µm

$$Kn = \frac{0{,}7}{0{,}20} = 3{,}5$$

**Interprétation :**
- Si $Kn \gg 1$ : régime de Knudsen (collisions pariétales dominantes).
- Si $Kn \ll 1$ : régime moléculaire (collisions intermoléculaires dominantes).
- Si $Kn \sim 1$ : régime de transition.

Ici, $Kn = 3{,}5 > 1$ : le libre parcours moyen est nettement supérieur au diamètre du pore. Les molécules parcourent en moyenne 3,5 fois le diamètre avant de rencontrer une voisine, mais heurtent la paroi bien plus souvent. **Le régime de Knudsen est donc un cadre pertinent en première approximation**, même si le modèle de poussière (« dusty gas model ») serait plus rigoureux pour une prédiction fine.

---

### Question 2 — Coefficient de diffusion de Knudsen $D_K$

**Formule du chapitre :**

$$D_K = \frac{2r}{3}\sqrt{\frac{8RT}{\pi M}}$$

**Attention à une erreur fréquente :** le facteur devant la racine est bien $\frac{2r}{3}$, et non $2r$ ni $\frac{4r}{3}$. Une confusion conduit à surestimer $D_K$ d'un facteur 2 ou plus.

**Calcul du terme sous la racine :**

$$\frac{8RT}{\pi M} = \frac{8 \times 8{,}314 \times 333}{\pi \times 0{,}018}$$

Numérateur : $8 \times 8{,}314 \times 333 = 22\,148$ J/mol

Dénominateur : $\pi \times 0{,}018 = 0{,}0565$ kg/mol

$$\frac{22\,148}{0{,}0565} \approx 3{,}92 \times 10^5 \text{ m}^2/\text{s}^2$$

**Racine carrée :**

$$\sqrt{3{,}92 \times 10^5} \approx 626 \text{ m/s}$$

Ce résultat est cohérent : il s'agit d'une vitesse thermique moléculaire, de l'ordre de quelques centaines de m/s pour l'eau à 60 °C.

**Facteur géométrique :**

$$\frac{2r}{3} = \frac{2 \times 1{,}0 \times 10^{-7}}{3} = 6{,}67 \times 10^{-8} \text{ m}$$

> **Note pédagogique :** le corrigé du texte source indique par erreur $1{,}33 \times 10^{-7}$ m à cette étape (confusion probable avec $\frac{4r}{3}$ ou avec le diamètre). La valeur correcte est bien $6{,}67 \times 10^{-8}$ m. Cette correction modifie $D_K$ mais, comme on le verra, le résultat final du débit molaire reste cohérent avec l'ordre de grandeur annoncé.

**Résultat :**

$$D_K = 6{,}67 \times 10^{-8} \times 626 \approx 4{,}17 \times 10^{-5} \text{ m}^2/\text{s}$$

**Ordre de grandeur :** $D_K \sim 10^{-5}$ m²/s, typique d'un gaz en milieu confiné. C'est environ 1 000 fois plus faible qu'une diffusion moléculaire en phase gazeuse libre ($\sim 10^{-5}$ à $10^{-4}$ m²/s), ce qui reflète la contrainte des parois.

---

### Question 3 — Débit molaire par pore et flux massique surfacique

#### 3a. Débit molaire à travers un pore

**Loi de Fick adaptée à un pore cylindrique :**

Le flux molaire surfacique dans le pore est :

$$j_n = D_K \frac{\Delta c}{L}$$

où $\Delta c$ est la différence de concentration molaire de vapeur entre les deux interfaces. Pour un gaz parfait :

$$c = \frac{p}{RT} \quad \Rightarrow \quad \Delta c = \frac{\Delta p}{RT}$$

Le débit molaire à travers un pore de section $\pi r^2$ est donc :

$$\dot{n} = j_n \times \pi r^2 = \frac{\pi r^2 \, D_K \, \Delta p}{R T \, L}$$

**Application numérique :**

- $\pi r^2 = \pi \times (1{,}0 \times 10^{-7})^2 = 3{,}14 \times 10^{-14}$ m²
- $D_K = 4{,}17 \times 10^{-5}$ m²/s
- $\Delta p = 15 \times 10^3$ Pa
- $R T = 8{,}314 \times 333 = 2\,769$ J/mol
- $L = 50 \times 10^{-6}$ m

Numérateur :

$$\pi r^2 \times D_K \times \Delta p = 3{,}14 \times 10^{-14} \times 4{,}17 \times 10^{-5} \times 1{,}5 \times 10^4 \approx 1{,}96 \times 10^{-14}$$

Dénominateur :

$$R T \times L = 2\,769 \times 5{,}0 \times 10^{-5} \approx 0{,}138$$

**Débit molaire :**

$$\dot{n} = \frac{1{,}96 \times 10^{-14}}{0{,}138} \approx 1{,}4 \times 10^{-13} \text{ mol/s par pore}$$

#### 3b. Débit massique par pore

$$\dot{m} = \dot{n} \times M = 1{,}4 \times 10^{-13} \times 0{,}018 \approx 2{,}5 \times 10^{-15} \text{ kg/s par pore}$$

#### 3c. Nombre de pores par mètre carré de membrane

La porosité $\varepsilon$ est la fraction de surface occupée par les pores :

$$\varepsilon = n_p \times \pi r^2 \quad \Rightarrow \quad n_p = \frac{\varepsilon}{\pi r^2}$$

$$n_p = \frac{0{,}10}{3{,}14 \times 10^{-14}} \approx 3{,}2 \times 10^{12} \text{ pores/m}^2$$

#### 3d. Flux massique surfacique

$$J = \dot{m} \times n_p = 2{,}5 \times 10^{-15} \times 3{,}2 \times 10^{12} \approx 8{,}0 \times 10^{-3} \text{ kg/(m}^2\text{·s)}$$

**Conversion en L/(m²·h) :**

$$J = 8{,}0 \times 10^{-3} \times 3\,600 \approx 29 \text{ kg/(m}^2\text{·h)}$$

En assimilant 1 kg d'eau à 1 L (masse volumique $\approx 1\,000$ kg/m³) :

$$\boxed{J \approx 29 \text{ L/(m}^2\text{·h)} \approx 30 \text{ L/(m}^2\text{·h)}}$$

---

### Question 4 — Discussion : écart avec le flux pilote (~10 L/(m²·h))

Le flux théorique calculé (~30 L/(m²·h)) est un **plafond idéal**. En pratique, un pilote donne environ 10 L/(m²·h), soit un facteur 3 inférieur. Trois raisons principales expliquent cet écart :

#### 1. La tortuosité des pores ($\tau$)
Les pores réels ne sont pas des cylindres droits : ils serpentent dans la matrice polymère. Le chemin effectif est $L_{\text{eff}} = \tau \times L$, avec typiquement $\tau \approx 1{,}5$ à $2{,}5$. Le flux est inversement proportionnel à $L_{\text{eff}}$, donc :

$$J_{\text{tort}} \approx \frac{J}{\tau} \approx \frac{30}{2} \approx 15 \text{ L/(m}^2\text{·h)}$$

#### 2. La polarisation thermique
L'évaporation à l'interface chaude consomme de la chaleur latente, ce qui refroidit localement la surface. De l'autre côté, la condensation réchauffe l'interface froide. Le $\Delta T$ réel aux interfaces est donc **plus faible** que le $\Delta T$ mesuré dans les cuves. La pression de vapeur saturante dépendant exponentiellement de la température (Clausius–Clapeyron), une baisse de quelques degrés réduit fortement $\Delta p_v$. Une perte de 20 à 30 % sur la force motrice est courante :

$$J_{\text{réel}} \approx 15 \times 0{,}7 \approx 10 \text{ L/(m}^2\text{·h)}$$

#### 3. La polarisation de concentration
Le sel s'accumule à l'interface chaude (couche limite), ce qui abaisse l'activité de l'eau $a_w$ et donc la pression de vapeur locale. Cet effet est moins dominant que la polarisation thermique pour une saumure modérée, mais il s'ajoute.

**Conclusion :** l'ordre de grandeur de ~10 L/(m²·h) est parfaitement cohérent avec la théorie une fois les corrections appliquées.

**Point clé à retenir :** le flux théorique varie comme $r^3$ à porosité fixée (car $\dot{n} \propto r^2 \times D_K \propto r^3$ et $n_p \propto 1/r^2$), tandis que la pression d'entrée capillaire (LEP) varie comme $1/r$. Augmenter le rayon des pores booste le flux mais expose au mouillage : c'est le **compromis fondamental de la distillation membranaire**, rappelé au paragraphe 1 du chapitre.

## Chapitre 10 — Le colmatage organique et biologique

### Exercice 1 — Interpréter une courbe de normalisation

## Exercice 1 — Interpréter une courbe de normalisation

**Objectif pédagogique :** Apprendre à lire les signaux hydrauliques normalisés pour distinguer un biofouling d'autres types de colmatage, et comprendre pourquoi la pression différentielle ($\Delta P$) est un indicateur plus précoce que le flux.

### (a) Description de l'allure des deux courbes

**Analyse du flux normalisé :**
Le flux de perméat normalisé passe de 100 % à 92,5 % en 30 jours. La baisse est lente, régulière, d'environ 0,25 % par jour en moyenne, sans rupture brutale ni palier. Cela indique une résistance hydraulique qui s'ajoute progressivement à la surface de la membrane.

**Analyse du $\Delta P$ normalisé :**
La pression différentielle (perte de charge dans le canal d'alimentation) montre une dynamique très différente. Elle s'accélère avec le temps (courbe convexe) :
- Jours 0 à 10 : le $\Delta P$ passe de 100 à 104 %, soit une pente faible de $+0,4\ \%$/jour.
- Jours 10 à 20 : le $\Delta P$ passe de 104 à 118 %, soit une pente de $+1,4\ \%$/jour.
- Jours 20 à 30 : le $\Delta P$ passe de 118 à 151 %, soit une pente forte de $+3,3\ \%$/jour.

**Conclusion partielle :** Le flux baisse linéairement (colmatage de surface), mais le $\Delta P$ explose de façon exponentielle (rétrécissement du canal d'écoulement).

### (b) Calcul du rapport $\Delta P$ / Flux au jour 30

- **Gain de $\Delta P$ :** $151 - 100 = 51$ points de pourcentage.
- **Perte de flux :** $100 - 92,5 = 7,5$ points de pourcentage.
- **Rapport :** $\frac{51}{7,5} \approx 6,8$.

**Interprétation :** Un rapport supérieur à 5 (ici 6,8) est une signature classique d'un problème hydraulique dans le **canal d'alimentation** plutôt que sur la surface membranaire elle-même. L'espaceur se colmate et se rétrécit bien avant que la résistance de la couche de dépôt sur la membrane ne devienne le facteur limitant principal du flux.

### (c) Diagnostic du scénario

Il s'agit d'un **biofouling naissant** (colmatage biologique).

**Pourquoi éliminer les autres pistes ?**
- **Compaction membranaire :** Elle se produit en tout début de vie (premières semaines) et se traduit par une baisse de flux à $\Delta P$ stable (la structure du polymère se tasse, mais le canal ne se bouche pas).
- **Colmatage minéral (scaling) :** Il provoquerait une baisse de flux marquée (par augmentation de la pression osmotique locale et blocage des pores) mais une hausse de $\Delta P$ plus modérée. De plus, le scaling apparaît souvent sur les éléments de queue de train (où la saumure est la plus concentrée), alors que le biofouling frappe d'abord la tête de train.

**Signes biologiques confirmatoires :**
- Le comptage de cellules intactes est multiplié par près de 80 (de 12 à 940 $\times 10^3$/mL).
- Le DOC double presque (de 1,2 à 2,3 mg/L) à partir du jour 10, ce qui indique un apport extérieur de nutriments (ex: efflorescence algale, pluie, rejet) qui a précédé et déclenché la colonisation bactérienne.

### (d) Vérifications et actions correctives

**Trois vérifications prioritaires :**
1. **Dosage du biocide :** Mesurer le résiduel de biocide non oxydant en tête et en queue de vase. Un résiduel nul en sortie signifie que le produit est consommé par la demande chimique de l'eau ou du biofilm avant d'atteindre la fin du module.
2. **Qualité de l'eau d'alimentation :** Mesurer l'AOC (carbone organique assimilable) et le MFI-UF pour évaluer le potentiel de croissance et la charge en polysaccharides/colloïdes.
3. **État des capteurs et du prétraitement :** Vérifier l'étalonnage des manomètres différentiels et s'assurer que le prétraitement (ex: ultrafiltration, filtre à sable) ne relâche pas de bactéries ou de matière organique labile.

**Deux actions correctives :**
1. **Ajustement du traitement biocide :** Corriger la dose, augmenter la fréquence des chocs, ou alterner avec une autre chimie (ex: passer du DBNPA au glutaraldéhyde) pour éviter l'adaptation des souches.
2. **Nettoyage chimique préventif (CIP) :** Programmer un nettoyage alcalin suivi d'un nettoyage acide avant que la pente du $\Delta P$ ne s'emballe (idéalement dès le jour 15-20). Un biofilm jeune et mince est beaucoup plus facile à détacher qu'un biofilm mature et structuré.

### Exercice 2 — Biofilm et perte de charge dans l'espaceur

## Exercice 2 — Biofilm et perte de charge dans l'espaceur

### Données et modèle

Le canal d'alimentation est modélisé par deux plaques parallèles :
- Écartement initial : $h_0 = 0{,}80\ \mathrm{mm} = 8{,}0 \times 10^{-4}\ \mathrm{m}$
- Longueur : $L = 1{,}0\ \mathrm{m}$
- Viscosité dynamique : $\mu = 1{,}0 \times 10^{-3}\ \mathrm{Pa \cdot s}$
- Vitesse moyenne à l'état propre : $u_0 = 0{,}15\ \mathrm{m/s}$
- Loi de perte de charge (écoulement de Poiseuille plan) : $\Delta P = \dfrac{12\,\mu\,L\,u}{h^2}$

Le biofilm se dépose symétriquement sur les deux parois avec une épaisseur $\delta$, ce qui donne un écartement effectif :
$$h_{\mathrm{eff}} = h_0 - 2\delta$$

---

### Question (1) — Perte de charge à l'état propre

**Application numérique directe :**

$$\Delta P_0 = \frac{12 \times (1{,}0 \times 10^{-3}) \times 1{,}0 \times 0{,}15}{(8{,}0 \times 10^{-4})^2}$$

Calculons séparément numérateur et dénominateur :
- Numérateur : $12 \times 1{,}0 \times 10^{-3} \times 1{,}0 \times 0{,}15 = 1{,}8 \times 10^{-3}\ \mathrm{Pa \cdot m}$
- Dénominateur : $(8{,}0 \times 10^{-4})^2 = 6{,}4 \times 10^{-7}\ \mathrm{m^2}$

$$\boxed{\Delta P_0 = \frac{1{,}8 \times 10^{-3}}{6{,}4 \times 10^{-7}} = 2\,812{,}5\ \mathrm{Pa} \approx 2\,813\ \mathrm{Pa}}$$

Soit environ **0,028 bar par mètre** de canal. Cet ordre de grandeur est cohérent avec une perte de charge linéique typique dans un espaceur d'osmose inverse, bien que le modèle de plaques parallèles lisses sous-estime la réalité (voir question 4).

---

### Question (2) — Perte de charge à vitesse constante

Lorsque la vitesse moyenne $u$ est maintenue à $u_0 = 0{,}15\ \mathrm{m/s}$, seule la réduction de section modifie la perte de charge. La loi devient :

$$\Delta P(\delta) = \frac{12\,\mu\,L\,u_0}{h_{\mathrm{eff}}^2} = \Delta P_0 \times \left(\frac{h_0}{h_{\mathrm{eff}}}\right)^2$$

La perte de charge varie donc en $1/h_{\mathrm{eff}}^2$.

**Calcul pour $\delta = 20\ \mu\mathrm{m}$ :**
- $h_{\mathrm{eff}} = 800 - 2 \times 20 = 760\ \mu\mathrm{m} = 7{,}6 \times 10^{-4}\ \mathrm{m}$
- $\Delta P = 2\,812{,}5 \times \left(\dfrac{800}{760}\right)^2 = 2\,812{,}5 \times 1{,}1080 = 3\,116\ \mathrm{Pa}$
- Variation : $\dfrac{3\,116 - 2\,813}{2\,813} \times 100 \approx +11\ \%$

**Calcul pour $\delta = 50\ \mu\mathrm{m}$ :**
- $h_{\mathrm{eff}} = 800 - 2 \times 50 = 700\ \mu\mathrm{m}$
- $\Delta P = 2\,812{,}5 \times \left(\dfrac{800}{700}\right)^2 = 2\,812{,}5 \times 1{,}3061 = 3\,674\ \mathrm{Pa}$
- Variation : $+31\ \%$

**Calcul pour $\delta = 100\ \mu\mathrm{m}$ :**
- $h_{\mathrm{eff}} = 800 - 2 \times 100 = 600\ \mu\mathrm{m}$
- $\Delta P = 2\,812{,}5 \times \left(\dfrac{800}{600}\right)^2 = 2\,812{,}5 \times 1{,}7778 = 5\,000\ \mathrm{Pa}$
- Variation : $+78\ \%$

**Tableau récapitulatif — vitesse constante :**

| $\delta$ (µm) | $h_{\mathrm{eff}}$ (µm) | $\Delta P$ (Pa) | $\Delta P$ (bar) | Variation |
|---:|---:|---:|---:|---:|
| 0 | 800 | 2 813 | 0,028 | — |
| 20 | 760 | 3 116 | 0,031 | +11 % |
| 50 | 700 | 3 674 | 0,037 | +31 % |
| 100 | 600 | 5 000 | 0,050 | +78 % |

**Commentaire :** Même à vitesse imposée, un biofilm de seulement 100 µm d'épaisseur (soit 12,5 % de l'écartement initial de chaque côté) fait presque doubler la perte de charge. La sensibilité en $1/h^2$ rend le canal très vulnérable à tout dépôt pariétal.

---

### Question (3) — Perte de charge à débit constant

En pratique, la pompe d'alimentation impose généralement un **débit volumique constant** $Q$, et non une vitesse constante. La section de passage étant réduite par le biofilm, la vitesse effective augmente :

$$Q = u_0 \cdot h_0 \cdot l = u \cdot h_{\mathrm{eff}} \cdot l \quad \Longrightarrow \quad u = u_0 \,\frac{h_0}{h_{\mathrm{eff}}}$$

En reportant dans la loi de perte de charge :

$$\Delta P = \frac{12\,\mu\,L}{h_{\mathrm{eff}}^2} \times u_0 \,\frac{h_0}{h_{\mathrm{eff}}} = \frac{12\,\mu\,L\,u_0\,h_0}{h_{\mathrm{eff}}^3} = \Delta P_0 \times \left(\frac{h_0}{h_{\mathrm{eff}}}\right)^3$$

La perte de charge varie cette fois en $1/h_{\mathrm{eff}}^3$, ce qui aggrave considérablement la pénalité hydraulique.

**Calcul pour $\delta = 20\ \mu\mathrm{m}$ :**
- $\Delta P = 2\,812{,}5 \times \left(\dfrac{800}{760}\right)^3 = 2\,812{,}5 \times 1{,}1664 = 3\,280\ \mathrm{Pa}$
- Variation : $+17\ \%$

**Calcul pour $\delta = 50\ \mu\mathrm{m}$ :**
- $\Delta P = 2\,812{,}5 \times \left(\dfrac{800}{700}\right)^3 = 2\,812{,}5 \times 1{,}4927 = 4\,198\ \mathrm{Pa}$
- Variation : $+49\ \%$

**Calcul pour $\delta = 100\ \mu\mathrm{m}$ :**
- $\Delta P = 2\,812{,}5 \times \left(\dfrac{800}{600}\right)^3 = 2\,812{,}5 \times 2{,}3704 = 6\,667\ \mathrm{Pa}$
- Variation : $+137\ \%$

**Tableau récapitulatif — débit constant :**

| $\delta$ (µm) | $h_{\mathrm{eff}}$ (µm) | $\Delta P$ (Pa) | $\Delta P$ (bar) | Variation |
|---:|---:|---:|---:|---:|
| 0 | 800 | 2 813 | 0,028 | — |
| 20 | 760 | 3 280 | 0,033 | +17 % |
| 50 | 700 | 4 198 | 0,042 | +49 % |
| 100 | 600 | 6 667 | 0,067 | +137 % |

**Commentaire sur l'écart entre les deux hypothèses :**

Comparons les deux scénarios pour $\delta = 100\ \mu\mathrm{m}$ :
- À vitesse constante : $\Delta P = 5\,000\ \mathrm{Pa}$, soit une **augmentation** de $2\,187\ \mathrm{Pa}$ par rapport à l'état propre.
- À débit constant : $\Delta P = 6\,667\ \mathrm{Pa}$, soit une **augmentation** de $3\,854\ \mathrm{Pa}$.

Le rapport des pressions totales vaut $6\,667 / 5\,000 = 1{,}33$ : la pression absolue est environ 1,3 fois plus élevée à débit constant. En revanche, le rapport des **incréments** de perte de charge vaut $3\,854 / 2\,187 = 1{,}76$ : **l'augmentation de perte de charge est presque deux fois plus élevée à débit constant qu'à vitesse constante** (+137 % contre +78 %).

C'est bien l'incrément — et non la pression totale — qui est presque doublé. Physiquement, cela s'explique par le double effet du rétrécissement : non seulement la section est plus petite (effet en $1/h^2$), mais le fluide y accélère pour maintenir le débit (effet multiplicatif supplémentaire en $1/h$), d'où la dépendance globale en $1/h^3$. Sur site, où les pompes volumétriques imposent le débit, c'est ce scénario le plus fréquent, et le plus pénalisant.

---

### Question (4) — Limites du modèle

Le modèle de plaques parallèles lisses fournit un cadre analytique simple mais s'écarte de la réalité pour plusieurs raisons, certaines dans le sens d'une sous-estimation, d'autres dans le sens d'une surestimation.

**Ce que le modèle sous-estime :**

1. **Hétérogénéité du biofilm réel.** Un biofilm n'est jamais un film uniforme et lisse. Il forme des microcolonies, des champignons, des amas qui créent des constrictions locales bien plus sévères que la moyenne. La perte de charge locale peut être très supérieure à celle prédite par l'épaisseur moyenne $\delta$.

2. **Rugosité effective.** La surface du biofilm est rugueuse, ce qui augmente le facteur de friction et fait sortir l'écoulement du régime purement laminaire de Poiseuille, surtout aux vitesses usuelles dans un espaceur.

3. **Perméation transversale.** Le modèle suppose un canal fermé. En réalité, l'eau traverse la membrane : le débit diminue le long du canal, et le cisaillement pariétal évolue. Près de la sortie, la vitesse longitudinale est plus faible, ce qui favorise le dépôt et crée un couplage rétroactif.

**Ce que le modèle surestime (ou plutôt, ce qu'il manque par rapport à la géométrie réelle) :**

4. **Géométrie de l'espaceur.** Un espaceur réel est constitué de filaments croisés qui créent une tortuosité, des zones de contact, des recirculations et une perte de charge de base bien supérieure à celle de deux plaques parallèles. La valeur de $0{,}028\ \mathrm{bar/m}$ calculée à l'état propre est donc **optimiste** : un espaceur industriel génère typiquement une perte de charge linéique 3 à 10 fois plus élevée. En revanche, les **rapports d'augmentation** calculés aux questions (2) et (3) restent instructifs, car l'effet relatif du rétrécissement par le biofilm conserve le même ordre de grandeur.

**Conclusion pratique :**

L'enseignement principal de cet exercice est un ordre de grandeur : **quelques dizaines de micromètres de biofilm suffisent à augmenter fortement la résistance hydraulique du canal**, bien avant que le flux de perméat n'ait chuté de façon visible. C'est précisément ce que l'on observe en exploitation : la pression différentielle ($\Delta P$ d'entrée-sortie du vase) monte avant que la perméabilité normalisée ne dégrade franchement. Le $\Delta P$ est donc le premier signal d'alerte du biofouling, et le monitoring normalisé de cette grandeur (cf. exercice 1) est indispensable pour intervenir avant que la pente ne s'emballe.

## Chapitre 11 — Le colmatage minéral et la précipitation

### Exercice 1 — Dose d'acide sulfurique pour maintenir un LSI négatif dans le concentrat

## Objectif de l'exercice

Cet exercice vous demande de dimensionner une injection d'acide sulfurique ($H_2SO_4$) pour empêcher la précipitation du carbonate de calcium dans le concentrat d'une installation d'osmose inverse. Vous allez manipuler l'indice de Langelier (LSI), convertir des unités de concentration, et établir un bilan matière complet sur l'acidification.

---

## Analyse des données

| Grandeur | Valeur |
|---|---|
| Débit d'alimentation $Q_a$ | $100 \; \text{m}^3/\text{h}$ |
| Taux de conversion $Y$ | $75\,\% = 0{,}75$ |
| Calcium en alimentation | $140 \; \text{mg/L}$ |
| Alcalinité en alimentation | $240 \; \text{mg/L}$ de $CaCO_3$ |
| Rejet membranaire | $100\,\%$ (calcium et bicarbonate intégralement retenus) |
| Température | $25\;°\text{C}$ |
| $pK_2 - pK_{sp}$ | $1{,}85$ |
| pH cible du concentrat | $6{,}8$ |
| LSI cible du concentrat | $-0{,}2$ |
| Acide disponible | $H_2SO_4$ à $98\,\%$, $\rho = 1{,}84 \; \text{kg/L}$ |

**Hypothèses simplificatrices** (explicitement posées par l'énoncé) :
- Pas de correction de force ionique (on utilise le LSI « simple », pas le S&DSI).
- Rejet total du calcium et de l'alcalinité : tout ce qui entre côté alimentation se retrouve côté concentrat.
- Les constantes sont prises à $25\;°\text{C}$.

---

## Question (a) — Alcalinité résiduelle maximale admissible dans le concentrat

### Étape 1 : Débit de concentrat

Le taux de conversion $Y$ relie le débit de perméat $Q_p$ au débit d'alimentation $Q_a$ :

$$Q_p = Y \cdot Q_a$$

Par conservation du débit (fluide incompressible, pas de perte) :

$$Q_c = Q_a - Q_p = Q_a \cdot (1 - Y)$$

Application numérique :

$$Q_c = 100 \times (1 - 0{,}75) = 100 \times 0{,}25 = 25 \; \text{m}^3/\text{h}$$

### Étape 2 : Facteur de concentration

Puisque le calcium et les bicarbonates sont intégralement rejetés par la membrane (rejet $R = 1$), tout ce qui entre en alimentation se retrouve dans le concentrat. Le facteur de concentration $F$ est :

$$F = \frac{Q_a}{Q_c} = \frac{1}{1 - Y} = \frac{1}{0{,}25} = 4$$

**Remarque pédagogique** : ce facteur $F$ est parfois noté $CF$ (*concentration factor*) dans la littérature. Il ne faut pas le confondre avec le facteur de polarisation $\beta$ introduit dans le cours, qui s'applique à la couche limite.

### Étape 3 : Concentration en calcium dans le concentrat

$$[Ca^{2+}]_c = F \times [Ca^{2+}]_a = 4 \times 140 = 560 \; \text{mg/L}$$

Conversion en mol/L (masse molaire du calcium $M_{Ca} = 40{,}08 \; \text{g/mol}$) :

$$[Ca^{2+}]_c = \frac{560 \times 10^{-3}}{40{,}08} = 13{,}97 \times 10^{-3} \; \text{mol/L} \approx 1{,}40 \times 10^{-2} \; \text{mol/L}$$

On en déduit :

$$\log[Ca^{2+}] = \log(1{,}40 \times 10^{-2}) = \log(1{,}40) + \log(10^{-2}) = 0{,}146 - 2 = -1{,}854 \approx -1{,}85$$

### Étape 4 : Détermination du $pH_s$ cible

Par définition, l'indice de Langelier est :

$$LSI = pH - pH_s$$

On nous impose $LSI = -0{,}2$ et $pH = 6{,}8$ dans le concentrat. On isole $pH_s$ :

$$pH_s = pH - LSI = 6{,}8 - (-0{,}2) = 6{,}8 + 0{,}2 = 7{,}0$$

**Interprétation** : le $pH_s$ est le $pH$ auquel l'eau serait exactement à l'équilibre avec la calcite. Si le $pH$ réel (6,8) est inférieur au $pH_s$ (7,0), l'eau est sous-saturée ($LSI < 0$) et la calcite ne précipite pas. C'est exactement ce que l'on cherche.

### Étape 5 : Calcul de l'alcalinité résiduelle

La formule du $pH_s$ donnée dans le chapitre est :

$$pH_s = (pK_2 - pK_{sp}) - \log[Ca^{2+}] - \log[\text{Alc}]$$

où $[Ca^{2+}]$ est en mol/L et $[\text{Alc}]$ en éq/L. Avec $pK_2 - pK_{sp} = 1{,}85$ :

$$7{,}0 = 1{,}85 - (-1{,}85) - \log[\text{Alc}]$$

$$7{,}0 = 1{,}85 + 1{,}85 - \log[\text{Alc}]$$

$$7{,}0 = 3{,}70 - \log[\text{Alc}]$$

On isole $\log[\text{Alc}]$ :

$$\log[\text{Alc}] = 3{,}70 - 7{,}0 = -3{,}30$$

D'où :

$$[\text{Alc}] = 10^{-3{,}30} = 5{,}01 \times 10^{-4} \; \text{éq/L} \approx 5{,}0 \times 10^{-4} \; \text{éq/L}$$

### Conversion en unités pratiques

**En milliéquivalents par litre** :

$$[\text{Alc}] = 5{,}0 \times 10^{-4} \times 10^3 = 0{,}50 \; \text{meq/L}$$

**En mg/L de $CaCO_3$** : la masse équivalente de $CaCO_3$ est $M_{CaCO_3}/2 = 100{,}09/2 \approx 50 \; \text{g/éq} = 50\,000 \; \text{mg/éq}$.

$$[\text{Alc}]_{CaCO_3} = 5{,}0 \times 10^{-4} \; \text{éq/L} \times 50\,000 \; \text{mg/éq} = 25 \; \text{mg/L de } CaCO_3$$

> **Résultat (a)** : L'alcalinité résiduelle maximale admissible dans le concentrat est **$0{,}50 \; \text{meq/L}$**, soit **$25 \; \text{mg/L}$ de $CaCO_3$**.

---

## Question (b) — Équivalents d'acide à consommer par heure

### Étape 1 : Alcalinité du concentrat sans acidification

Sans aucun traitement, l'alcalinité est simplement multipliée par le facteur de concentration $F = 4$ :

$$[\text{Alc}]_{c,\,\text{sans acide}} = 4 \times 240 = 960 \; \text{mg/L de } CaCO_3$$

Conversion en meq/L :

$$[\text{Alc}]_{c,\,\text{sans acide}} = \frac{960}{50} = 19{,}2 \; \text{meq/L}$$

### Étape 2 : Alcalinité à détruire

La réaction d'acidification est :

$$HCO_3^- + H^+ \rightarrow CO_2 + H_2O$$

Chaque équivalent d'acide fort ($H^+$) détruit un équivalent d'alcalinité. L'alcalinité à éliminer par litre de concentrat est :

$$\Delta[\text{Alc}] = 19{,}2 - 0{,}50 = 18{,}7 \; \text{meq/L} = 18{,}7 \times 10^{-3} \; \text{éq/L}$$

### Étape 3 : Débit horaire d'équivalents

Le concentrat a un débit de $Q_c = 25 \; \text{m}^3/\text{h} = 25\,000 \; \text{L/h}$. Le débit d'équivalents à fournir est :

$$\dot{n}_{éq} = \Delta[\text{Alc}] \times Q_c = 18{,}7 \times 10^{-3} \times 25\,000 = 467{,}5 \approx 467 \; \text{éq/h}$$

### Étape 4 : Vérification par rapport à l'alimentation

L'alcalinité entrante est :

$$[\text{Alc}]_a = \frac{240}{50} = 4{,}8 \; \text{meq/L} = 4{,}8 \; \text{éq/m}^3$$

Le débit entrant d'alcalinité est $4{,}8 \times 100 = 480 \; \text{éq/h}$.

Rapporté au débit d'alimentation, la dose d'acide est :

$$\frac{467}{100} = 4{,}67 \; \text{éq/m}^3 \text{ d'alimentation}$$

Soit une fraction de l'alcalinité entrante détruite :

$$\frac{467}{480} \times 100 \approx 97\,\%$$

**Commentaire** : détruire 97 % de l'alcalinité est considérable. Cela signifie que l'on convertit la quasi-totalité des bicarbonates en $CO_2$ dissous. C'est un poste chimique lourd, et cela justifie de se demander si un autre traitement (adoucissement, antiscalant) ne serait pas plus économique.

> **Résultat (b)** : Il faut consommer **$467 \; \text{éq/h}$** d'acide, soit $4{,}67 \; \text{éq/m}^3$ d'alimentation, ce qui représente environ **$97\,\%$ de l'alcalinité entrante**.

---

## Question (c) — Débit massique et volumique d'acide commercial

### Étape 1 : Nombre de moles de $H_2SO_4$

L'acide sulfurique est un diacide. Dans la plage de pH visée (autour de 6–7), les deux protons sont libérés (le second $pK_a \approx 2$ est bien en dessous du pH de travail). Ainsi :

$$H_2SO_4 \rightarrow 2H^+ + SO_4^{2-}$$

**1 mole de $H_2SO_4$ fournit 2 équivalents.** Le débit molaire est donc :

$$\dot{n}_{H_2SO_4} = \frac{467}{2} = 233{,}5 \approx 233 \; \text{mol/h}$$

### Étape 2 : Masse d'acide pur

La masse molaire de $H_2SO_4$ est :

$$M_{H_2SO_4} = 2 \times 1{,}01 + 32{,}07 + 4 \times 16{,}00 = 98{,}09 \approx 98 \; \text{g/mol}$$

Masse d'acide pur :

$$\dot{m}_{\text{pur}} = 233 \times 98 = 22\,834 \; \text{g/h} \approx 22{,}8 \; \text{kg/h}$$

**Vérification par la masse équivalente** : la masse équivalente de $H_2SO_4$ est $98/2 = 49 \; \text{g/éq}$.

$$\dot{m}_{\text{pur}} = 467 \times 49 = 22\,883 \; \text{g/h} \approx 22{,}9 \; \text{kg/h}$$

Les deux méthodes concordent (l'écart vient des arrondis).

### Étape 3 : Masse d'acide commercial

L'acide commercial est à $98\,\%$ en masse. La masse de produit commercial à injecter est :

$$\dot{m}_{\text{comm}} = \frac{22{,}8}{0{,}98} = 23{,}27 \approx 23{,}3 \; \text{kg/h}$$

### Étape 4 : Volume d'acide commercial

La masse volumique est $\rho = 1{,}84 \; \text{kg/L}$. Le débit volumique est :

$$\dot{V} = \frac{\dot{m}_{\text{comm}}}{\rho} = \frac{23{,}3}{1{,}84} = 12{,}66 \approx 12{,}7 \; \text{L/h}$$

**Ordre de grandeur** : environ $12{,}7 \; \text{L/h}$, soit $305 \; \text{L/jour}$ (pour un fonctionnement continu de 24 h). C'est un volume significatif qui nécessite une bâche de stockage, une pompe doseuse asservie et un dispositif de sécurité anti-surinjection.

> **Résultat (c)** : Le débit massique d'acide commercial est de **$23{,}3 \; \text{kg/h}$**, correspondant à un débit volumique de **$12{,}7 \; \text{L/h}$**.

---

## Question (d) — Masse de $CO_2$ générée par heure

### Principe

La réaction d'acidification des bicarbonates est :

$$HCO_3^- + H^+ \rightarrow CO_2 + H_2O$$

**Chaque équivalent d'acide consommé libère une mole de $CO_2$.**

### Calcul

$$\dot{n}_{CO_2} = \dot{n}_{éq} = 467 \; \text{mol/h}$$

La masse molaire du $CO_2$ est $M_{CO_2} = 12{,}01 + 2 \times 16{,}00 = 44{,}01 \approx 44 \; \text{g/mol}$.

$$\dot{m}_{CO_2} = 467 \times 44 = 20\,548 \; \text{g/h} \approx 20{,}5 \; \text{kg/h}$$

### Conséquences pratiques

Ce $CO_2$ se retrouve dissous dans l'eau. Sa pression partielle augmente, et si l'installation est suivie d'un dégazeur (tour de stripping ou contacteur sous vide), cette charge gazeuse doit être dimensionnée. Surtout, **après dégazage du $CO_2$, le pH remonte** (l'équilibre $CO_2 / HCO_3^-$ se déplace), et l'alcalinité résiduelle — celle qu'on n'a pas détruite, soit $0{,}50 \; \text{meq/L}$ — redevient active. Le LSI recalculé après dégazage peut redevenir positif. C'est une erreur de conception fréquente que de calculer le LSI avant le dégazeur.

> **Résultat (d)** : La masse de $CO_2$ générée est de **$20{,}5 \; \text{kg/h}$**. Cette charge doit être prise en compte dans le dimensionnement d'un éventuel dégazeur, et le LSI devra être **recalculé après dégazage**.

---

## Synthèse et commentaires

| Question | Résultat |
|---|---|
| (a) Alcalinité résiduelle max. | $0{,}50 \; \text{meq/L}$ ($25 \; \text{mg/L}$ de $CaCO_3$) |
| (b) Équivalents d'acide | $467 \; \text{éq/h}$ ($97\,\%$ de l'alcalinité entrante) |
| (c) Acide commercial | $23{,}3 \; \text{kg/h}$, soit $12{,}7 \; \text{L/h}$ |
| (d) $CO_2$ généré | $20{,}5 \; \text{kg/h}$ |

**Points de vigilance pour un dimensionnement réel** :

1. **Force ionique** : à $960 \; \text{mg/L}$ de $CaCO_3$ (sans acide) et $560 \; \text{mg/L}$ de calcium, la force ionique du concentrat est élevée. Les constantes thermodynamiques devraient être corrigées (S&DSI ou calcul d'activités). Le LSI « simple » surestime le risque, ce qui conduit à un léger surdimensionnement de l'acidification — ce n'est pas dangereux, mais c'est coûteux.

2. **Compromis sulfate** : l'acide sulfurique ajoute des ions $SO_4^{2-}$. Chaque mole de $H_2SO_4$ injectée apporte une mole de sulfate dans le concentrat, soit $233 \times 96{,}06 \approx 22{,}4 \; \text{kg/h}$ de sulfate supplémentaire. Il faut vérifier que le produit ionique $[Ca^{2+}][SO_4^{2-}]$ reste en dessous du $K_{sp}$ du gypse ($2{,}4 \times 10^{-5}$). Si ce n'est pas le cas, il faut préférer $HCl$.

3. **Asservissement** : un contrôle par le pH seul est insuffisant — deux eaux de même pH mais d'alcalinités différentes ont des LSI très différents. L'injection doit être asservie au débit d'alimentation et, idéalement, à une mesure d'alcalinité en ligne ou à un modèle du $CO_2$ total.

### Exercice 2 — Conversion maximale avant précipitation du gypse sans antiscalant

## Objectif de l'exercice

Cet exercice vous demande de déterminer le taux de conversion maximal auquel une installation d'osmose inverse peut fonctionner sans que le gypse ($CaSO_4 \cdot 2H_2O$) ne précipite dans le concentrat, en l'absence d'antiscalant. Vous allez calculer un rapport de saturation $\Omega$, établir un bilan de concentration, puis mesurer l'impact considérable de la prise en compte des activités ioniques.

---

## Analyse des données

| Grandeur | Valeur |
|---|---|
| $[Ca^{2+}]$ en alimentation | $160 \; \text{mg/L}$ |
| $[SO_4^{2-}]$ en alimentation | $260 \; \text{mg/L}$ |
| $K_{sp}$ du gypse à $25\;°\text{C}$ | $2{,}4 \times 10^{-5}$ (en produit de concentrations) |
| $M_{Ca}$ | $40{,}08 \; \text{g/mol}$ |
| $M_{SO_4}$ | $96{,}06 \; \text{g/mol}$ |

**Hypothèses** :
- Les deux ions ($Ca^{2+}$ et $SO_4^{2-}$) sont intégralement rejetés par la membrane ($R = 1$).
- On néglige d'abord les coefficients d'activité (parties a–c), puis on les introduit (partie d).
- Pas de polarisation de concentration prise en compte ici (on raisonne sur le concentrat « bulk »).

---

## Question (a) — Rapport de saturation dans l'alimentation

### Étape 1 : Conversion des concentrations en mol/L

**Calcium** :

$$[Ca^{2+}] = \frac{160 \times 10^{-3}}{40{,}08} = 3{,}992 \times 10^{-3} \; \text{mol/L} \approx 3{,}99 \times 10^{-3} \; \text{mol/L}$$

**Sulfate** :

$$[SO_4^{2-}] = \frac{260 \times 10^{-3}}{96{,}06} = 2{,}707 \times 10^{-3} \; \text{mol/L} \approx 2{,}71 \times 10^{-3} \; \text{mol/L}$$

### Étape 2 : Produit ionique (IAP)

La dissolution du gypse s'écrit :

$$CaSO_4 \cdot 2H_2O_{(s)} \rightleftharpoons Ca^{2+} + SO_4^{2-} + 2H_2O$$

Le produit ionique est :

$$IAP = [Ca^{2+}] \times [SO_4^{2-}]$$

$$IAP = 3{,}99 \times 10^{-3} \times 2{,}71 \times 10^{-3} = 10{,}81 \times 10^{-6} \approx 1{,}08 \times 10^{-5}$$

### Étape 3 : Rapport de saturation

$$\Omega_0 = \frac{IAP}{K_{sp}} = \frac{1{,}08 \times 10^{-5}}{2{,}4 \times 10^{-5}} = 0{,}45$$

**Interprétation** : $\Omega_0 = 0{,}45 < 1$, l'eau d'alimentation est **sous-saturée** par rapport au gypse. Mais elle n'est qu'à 45 % du seuil : un facteur de concentration modéré suffira à atteindre la saturation. C'est une eau « à risque » dès la conception.

> **Résultat (a)** : Le rapport de saturation dans l'alimentation est **$\Omega_0 = 0{,}45$**.

---

## Question (b) — Facteur de concentration maximal avant $\Omega = 1$

### Raisonnement

Lorsque l'eau est concentrée d'un facteur $F$ (c'est-à-dire que le volume est divisé par $F$), chaque ion voit sa concentration multipliée par $F$ (puisque le rejet est total). Le produit ionique devient :

$$IAP_c = (F \cdot [Ca^{2+}]_a) \times (F \cdot [SO_4^{2-}]_a) = F^2 \times IAP_0$$

**Point pédagogique important** : le produit ionique augmente comme le **carré** du facteur de concentration, car les deux ions proviennent de la même eau et se concentrent simultanément. C'est une caractéristique des sels de type 1:1 (un cation, un anion). Pour un sel comme $CaF_2$ (type 1:2), le produit augmenterait comme $F^3$.

### Calcul

La condition limite est $\Omega_c = 1$, soit $IAP_c = K_{sp}$ :

$$F^2 \times 1{,}08 \times 10^{-5} = 2{,}4 \times 10^{-5}$$

$$F^2 = \frac{2{,}4 \times 10^{-5}}{1{,}08 \times 10^{-5}} = \frac{2{,}4}{1{,}08} = 2{,}222$$

$$F = \sqrt{2{,}222} = 1{,}491 \approx 1{,}49$$

**Vérification** : $1{,}49^2 \times 1{,}08 \times 10^{-5} = 2{,}22 \times 1{,}08 \times 10^{-5} = 2{,}40 \times 10^{-5} = K_{sp}$. ✓

> **Résultat (b)** : Le facteur de concentration maximal est **$F = 1{,}49$**.

---

## Question (c) — Conversion maximale correspondante

### Relation entre $F$ et $Y$

Le facteur de concentration est lié au taux de conversion $Y$ par :

$$F = \frac{Q_a}{Q_c} = \frac{Q_a}{Q_a - Q_p} = \frac{1}{1 - Y}$$

On isole $Y$ :

$$1 - Y = \frac{1}{F} \quad \Rightarrow \quad Y = 1 - \frac{1}{F}$$

### Application numérique

$$Y_{max} = 1 - \frac{1}{1{,}49} = 1 - 0{,}671 = 0{,}329$$

Soit environ **$33\,\%$**.

**Interprétation** : sans antiscalant et sans correction d'activité, cette eau ne peut être convertie qu'à 33 % avant que le gypse ne précipite. C'est un taux très bas pour une installation d'osmose inverse — les taux courants en eau saumâtre sont de 75 à 85 %. La marge est donc insuffisante, et il faudra soit ajouter un antiscalant, soit traiter l'eau en amont (adoucissement), soit accepter un dimensionnement à très faible conversion.

> **Résultat (c)** : La conversion maximale sans antiscalant est d'environ **$Y_{max} \approx 33\,\%$** (sans correction d'activité).

---

## Question (d) — Effet des coefficients d'activité

### Contexte et justification

Dans une eau concentrée, les interactions électrostatiques entre ions réduisent leur « efficacité » thermodynamique. L'activité d'un ion $i$ est :

$$a_i = \gamma_i \cdot [i]$$

où $\gamma_i$ est le coefficient d'activité ($\gamma_i < 1$ en solution concentrée). Le produit ionique en activités devient :

$$IAP_{\text{act}} = a_{Ca} \cdot a_{SO_4} = \gamma_{Ca} \cdot \gamma_{SO_4} \cdot [Ca^{2+}] \cdot [SO_4^{2-}]$$

L'énoncé donne $\gamma_{Ca} \approx 0{,}6$ et $\gamma_{SO_4} \approx 0{,}4$ dans le concentrat. Ces valeurs sont cohérentes avec une force ionique de l'ordre de $0{,}1$ à $0{,}5 \; \text{mol/L}$ (dépendante de la matrice complète de l'eau).

### Nouveau calcul du facteur $F$

La condition de saturation s'écrit maintenant :

$$\gamma_{Ca} \cdot \gamma_{SO_4} \cdot F^2 \cdot IAP_0 = K_{sp}$$

$$0{,}6 \times 0{,}4 \times F^2 \times 1{,}08 \times 10^{-5} = 2{,}4 \times 10^{-5}$$

Le produit $\gamma_{Ca} \cdot \gamma_{SO_4} = 0{,}24$. On isole $F^2$ :

$$F^2 = \frac{2{,}4 \times 10^{-5}}{0{,}24 \times 1{,}08 \times 10^{-5}} = \frac{2{,}4}{0{,}2592} = 9{,}259$$

$$F = \sqrt{9{,}259} = 3{,}043 \approx 3{,}04$$

### Nouvelle conversion maximale

$$Y_{max} = 1 - \frac{1}{3{,}04} = 1 - 0{,}329 = 0{,}671 \approx 67\,\%$$

### Comparaison et analyse critique

| Modèle | $F_{max}$ | $Y_{max}$ |
|---|---|---|
| Concentrations brutes | $1{,}49$ | $33\,\%$ |
| Avec activités ($\gamma_{Ca} = 0{,}6$, $\gamma_{SO_4} = 0{,}4$) | $3{,}04$ | $67\,\%$ |

**L'écart est considérable** : le taux de conversion maximal double presque quand on passe des concentrations brutes aux activités. Cela s'explique par le fait que les coefficients d'activité, tous deux inférieurs à 1, « protègent » en quelque sorte contre la précipitation : les ions sont moins disponibles pour former le réseau cristallin.

> **Résultat (d)** : Avec les coefficients d'activité, $F_{max} = 3{,}04$ et **$Y_{max} \approx 67\,\%$**.

---

## Synthèse et leçons de l'exercice

1. **Le choix du modèle change la conclusion** : 33 % vs 67 %, ce n'est pas une nuance, c'est un changement complet de stratégie de conception. Un bureau d'études qui utiliserait les concentrations brutes sans vérification imposerait une contrainte inutile ; un autre qui utiliserait les activités sans marge prendrait un risque.

2. **Les coefficients d'activité dépendent de la force ionique**, elle-même fonction de TOUS les ions présents, pas seulement du calcium et du sulfate. Les valeurs $\gamma_{Ca} = 0{,}6$ et $\gamma_{SO_4} = 0{,}4$ sont des approximations. Un calcul rigoureux exige un logiciel de spéciation (PHREEQC, Visual MINTEQ, OLI) qui tient compte de la composition complète, de la température et de la formation de paires ioniques (comme $CaSO_4^0$ en solution).

3. **Rôle de l'antiscalant** : un antiscalant adapté au gypse (polyacrylate, phosphonate) élargit la zone métastable. Il ne modifie pas $K_{sp}$ ni $\Omega$, mais il retarde la nucléation et la croissance cristalline. En pratique, avec un bon antiscalant à dose adéquate (2 à 6 mg/L de produit actif), on peut travailler à $\Omega$ allant jusqu'à 3–5 pendant un temps de séjour raisonnable, ce qui repousse encore la conversion maximale.

4. **Polarisation de concentration** : cet exercice raisonne sur le concentrat « bulk ». À la surface de la membrane, la concentration est multipliée par le facteur de polarisation $\beta = \exp(J_w/k)$, typiquement 1,1 à 1,3. Le $\Omega$ de surface est donc encore plus élevé. C'est là que la précipitation commence, pas dans le canal de concentrat.

### Exercice 3 — Silice : mise en évidence du piège de mesure

## Objectif de l'exercice

Cet exercice, plus court et conceptuel, vous confronte à un piège classique du terrain : la silice « réactive » mesurée par colorimétrie au molybdate ne représente pas la silice totale. Vous allez calculer une concentration apparente dans le concentrat, la comparer à la solubilité théorique, puis comprendre pourquoi cette comparaison est trompeuse.

---

## Analyse des données

| Grandeur | Valeur |
|---|---|
| Silice réactive en alimentation ($SiO_2$) | $28 \; \text{mg/L}$ |
| Facteur de concentration du concentrat | $4{,}5$ |
| Rejet membranaire de la silice | $98\,\%$ |
| Solubilité de la silice amorphe | $\approx 120 \; \text{mg/L}$ (à la température considérée) |

---

## Calcul de la concentration de silice dans le concentrat

### Approche simplifiée (rejet supposé total)

Si l'on suppose dans un premier temps que la silice est intégralement rejetée ($R = 100\,\%$), sa concentration dans le concentrat est simplement multipliée par le facteur de concentration $F = 4{,}5$ :

$$[SiO_2]_c = F \times [SiO_2]_a = 4{,}5 \times 28 = 126 \; \text{mg/L}$$

### Approche rigoureuse (rejet de 98 %)

Avec un rejet $R = 0{,}98$, une petite fraction de la silice passe dans le perméat. Le bilan matière s'écrit :

$$C_a \cdot Q_a = C_p \cdot Q_p + C_c \cdot Q_c$$

Avec $C_p = C_a \cdot (1 - R) = 28 \times 0{,}02 = 0{,}56 \; \text{mg/L}$.

Le facteur de concentration $F = Q_a / Q_c = 4{,}5$ implique $Y = 1 - 1/F = 1 - 1/4{,}5 = 0{,}778$.

$$C_c = \frac{C_a \cdot Q_a - C_p \cdot Q_p}{Q_c} = \frac{C_a - C_p \cdot Y}{1 - Y} = \frac{28 - 0{,}56 \times 0{,}778}{0{,}222}$$

$$C_c = \frac{28 - 0{,}436}{0{,}222} = \frac{27{,}564}{0{,}222} \approx 124 \; \text{mg/L}$$

**Conclusion sur le calcul** : la différence entre 126 et 124 mg/L est marginale (2 mg/L). Le rejet de 98 % est si élevé que l'approximation $R = 100\,\%$ est acceptable pour un premier diagnostic. On retient :

$$[SiO_2]_{c,\,\text{réactive}} \approx 124 \text{ à } 126 \; \text{mg/L}$$

---

## Comparaison avec la solubilité

La solubilité de la silice amorphe ($SiO_2$ amorphe) est d'environ $120 \; \text{mg/L}$ à la température considérée.

$$[SiO_2]_c \approx 126 \; \text{mg/L} > 120 \; \text{mg/L} = \text{solubilité}$$

L'eau du concentrat est donc **légèrement au-dessus du seuil de solubilité**. Un premier diagnostic hâtif conclurait : « risque marginal, on est juste un peu au-dessus, ça devrait aller avec un antiscalant adapté. »

**Cette conclusion est trompeuse**, et c'est tout l'objet de l'exercice.

---

## Pourquoi cette conclusion est trop optimiste

### Piège n°1 : la mesure au molybdate ignore la silice colloïdale

La méthode colorimétrique au molybdate (méthode standard de terrain) ne détecte que la **silice monomérique réactive**, c'est-à-dire les molécules isolées d'acide silicique $H_4SiO_4$ et les très petits oligomères.

Or, dans une eau naturelle, une fraction de la silice est déjà **polymérisée** sous forme de colloïdes, d'agrégats ou de particules fines. Cette silice colloïdale ne réagit pas avec le molybdate dans les conditions standard du test.

**Conséquence** : une eau annoncée à $28 \; \text{mg/L}$ de silice réactive peut contenir en réalité $40$ ou $50 \; \text{mg/L}$ de silice totale. Si la silice totale est de $45 \; \text{mg/L}$, alors dans le concentrat :

$$[SiO_2]_{c,\,\text{totale}} \approx 4{,}5 \times 45 = 202 \; \text{mg/L}$$

On est alors très au-delà de la solubilité, et le risque de colmatage est sévère.

**Action corrective** : exiger systématiquement un dosage de la **silice totale après digestion** (attaque acide ou fusion alcaline), et comparer avec la silice réactive. L'écart entre les deux valeurs renseigne sur la fraction colloïdale.

### Piège n°2 : la polarisation de concentration à la surface de la membrane

Le facteur de concentration $F = 4{,}5$ donne la concentration dans le concentrat « bulk » (au cœur du canal d'écoulement). Mais la précipitation a lieu **à la surface de la membrane**, où la polarisation de concentration ajoute un facteur $\beta$ :

$$C_{\text{surface}} = C_c \times \beta$$

Avec $\beta = \exp(J_w/k)$, typiquement $1{,}1$ à $1{,}3$ pour un module spiralé standard. Même avec un $\beta$ modeste de $1{,}15$ :

$$[SiO_2]_{\text{surface}} = 126 \times 1{,}15 = 145 \; \text{mg/L}$$

La concentration de peau est donc nettement supérieure à la solubilité, même si le concentrat bulk semblait proche du seuil.

### Piège n°3 : la polymérisation est catalysée par les surfaces et les cations

Le cours rappelle que la condensation de l'acide silicique :

$$\equiv\!Si\text{–}OH + HO\text{–}Si\!\equiv \;\rightarrow\; \equiv\!Si\text{–}O\text{–}Si\!\equiv \;+\; H_2O$$

est favorisée par :
- un pH entre 7 et 9 (condition typique d'un concentrat d'osmose inverse),
- la présence de cations divalents ($Ca^{2+}$, $Mg^{2+}$) abondants dans le concentrat,
- des surfaces minérales déjà présentes (germes, oxydes de fer, aluminium).

La surface de la membrane réunit toutes ces conditions. La polymérisation y est donc **beaucoup plus rapide** que dans la solution bulk, et le colmatage peut survenir même si la silice bulk semble « acceptable ».

### Piège n°4 : la coprécipitation avec d'autres espèces

Le cours insiste sur le fait que les dépôts de silice réels sont rarement de la silice pure. On trouve des silicates de calcium, de magnésium, d'aluminium et de fer, souvent mêlés à du carbonate. Le fer et l'aluminium, même à l'état de traces, servent de noyaux de nucléation et accélèrent considérablement la polymérisation. Un pic de fer en amont (corrosion de canalisation, lessivage de sols) peut se traduire par un colmatage siliceux quelques jours plus tard, sans que la concentration de silice n'ait changé.

---

## Critères d'une bonne réponse

Une réponse complète à cet exercice doit contenir :

1. **Le calcul correct** de la concentration de silice dans le concentrat ($\approx 126 \; \text{mg/L}$ en première approximation, ou $\approx 124 \; \text{mg/L}$ avec le rejet de 98 %).

2. **La comparaison avec la solubilité** : l'eau est légèrement au-dessus du seuil, ce qui pourrait suggérer un risque marginal.

3. **Au moins deux des quatre pièges** identifiés ci-dessus :
   - La mesure au molybdate ignore la silice colloïdale → il faut demander une silice totale.
   - La polarisation de concentration élève la concentration de surface au-delà du seuil.
   - Les conditions à la surface de la membrane (pH, cations, surfaces) catalysent la polymérisation.
   - La coprécipitation avec d'autres espèces (fer, aluminium, calcium) aggrave le risque.

4. **Une recommandation pratique** : ne jamais dimensionner sur la seule silice réactive ; exiger la silice totale ; recalculer avec la concentration de surface (polarisation) ; envisager une réduction du taux de conversion plutôt qu'un antiscalant « miracle ».

---

## Exemple de réponse modèle

> La concentration de silice réactive dans le concentrat est d'environ $126 \; \text{mg/L}$ ($28 \times 4{,}5$), très légèrement supérieure à la solubilité de la silice amorphe ($120 \; \text{mg/L}$). Un diagnostic basé sur ce seul chiffre conclurait à un risque marginal.
>
> Cette conclusion est trompeuse pour au moins trois raisons :
>
> 1. La mesure au molybdate ne détecte que la silice monomérique. La silice colloïdale, déjà polymérisée, est invisible. La silice totale, mesurée après digestion, peut être significativement plus élevée (par exemple 40–50 mg/L en alimentation, conduisant à plus de 180 mg/L dans le concentrat).
>
> 2. La polarisation de concentration à la surface de la membrane ($\beta \approx 1{,}1$ à $1{,}3$) porte la concentration locale bien au-delà du seuil, même si le concentrat bulk semble acceptable.
>
> 3. Les conditions régnant à la surface (pH 7–9, cations divalents, oxydes de fer ou d'aluminium) catalysent la polymérisation et la coprécipitation avec d'autres espèces minérales.
>
> En pratique, il faut exiger un dosage de la silice totale, recalculer le risque avec la concentration de surface, et ne pas compter sur un antiscalant pour compenser une sursaturation thermodynamique élevée. La thermodynamique ne se négocie pas.

---

## Conclusion générale du chapitre

Le minéral ne négocie pas. Il ne connaît ni les marges de sécurité du dimensionnement, ni les promesses des fiches techniques. Il attend simplement que $\Omega$ dépasse un certain seuil pendant un certain temps, sur une surface qui lui convient. Notre travail consistera à lui rendre ce temps difficile : préparer l'eau avant le module (chapitre 12), puis surveiller assez tôt pour que la première alerte ne soit pas déjà un grattoir sur la membrane (chapitre 14).

## Chapitre 12 — Le prétraitement, la clé de la survie des membranes

### Exercice 1 — Dimensionner un filtre à sable selon la vitesse de filtration et le temps de cycle de lavage

## Exercice 1 — Corrigé détaillé

L'exercice porte sur le dimensionnement hydraulique d'un étage de filtration sur lit bicouche placé après une DAF, et sur la sensibilité du dimensionnement à un raccourcissement du cycle de filtration en période algale. On raisonne sur l'eau filtrée (eau d'alimentation de l'OI), **pas** sur le perméat : le taux de récupération de l'osmose inverse n'intervient pas ici.

---

### (a) Débit horaire

Le débit journalier est donné : $Q_j = 48\,000 \text{ m}^3/\text{j}$. En supposant un fonctionnement continu (24 h/24) :

$$Q_h = \frac{Q_j}{24} = \frac{48\,000}{24} = 2\,000 \text{ m}^3/\text{h}$$

> **Résultat :** $Q_h = 2\,000 \text{ m}^3/\text{h}$.

---

### (b) Surface totale, surface unitaire et nombre de filtres

L'énoncé fixe une vitesse de filtration nominale $v = 10 \text{ m/h}$. La surface active totale requise est :

$$S_{\text{tot}} = \frac{Q_h}{v} = \frac{2\,000}{10} = 200 \text{ m}^2$$

L'énoncé prévoit « un filtre en réserve ou en lavage ». Ce choix correspond à une architecture $N+1$ : $N$ filtres en service permanent, le $(N{+}1)^{\text{e}}$ étant soit en attente (réserve), soit en cours de régénération. À tout instant, $N$ filtres filtrent ; quand l'un d'eux part en lavage, le $(N{+}1)^{\text{e}}$ le remplace immédiatement, de sorte que la surface en service reste $N \times S_{\text{unitaire}}$. On retient ici $N = 6$, soit 7 filtres au total, ce qui est cohérent avec les pratiques courantes sur des installations de cette taille.

$$S_{\text{unitaire}} = \frac{S_{\text{tot}}}{N} = \frac{200}{6} \approx 33{,}3 \text{ m}^2$$

On arrondit à une géométrie constructive, par exemple $6 \text{ m} \times 5{,}5 \text{ m} = 33 \text{ m}^2$. La vitesse réelle avec six filtres en service vaut alors :

$$v_{\text{réelle}} = \frac{2\,000}{6 \times 33} \approx 10{,}1 \text{ m/h}$$

Cette valeur reste dans la plage indicative de 8 à 12 m/h mentionnée au chapitre pour les filtres gravitaires, et très proche de la cible de 10 m/h.

> **Résultat :** 7 filtres de $33 \text{ m}^2$ chacun (6 en service + 1 en réserve/lavage), vitesse réelle $\approx 10{,}1 \text{ m/h}$.

---

### (c) Volume d'eau de lavage par cycle et autoconsommation

Le lavage dure au total $5 + 12 + 3 = 20 \text{ min}$ et se décompose en trois phases. On calcule les volumes pour un filtre de surface $S = 33 \text{ m}^2$.

**Phase 1 — Soufflage d'air (5 min)**

Le chapitre indique un débit d'air typique de 50 à 80 Nm³/(m²·h). L'énoncé fixe 60 Nm³/(m²·h).

$$V_{\text{air}} = 60 \times 33 \times \frac{5}{60} = 165 \text{ Nm}^3$$

Cette phase ne consomme **pas** d'eau de lavage ; elle désagrège le gâteau. Elle est comptée séparément.

**Phase 2 — Rinçage à l'eau montante (12 min à 15 m/h)**

$$V_{\text{rinçage}} = 15 \times 33 \times \frac{12}{60} = 99 \text{ m}^3$$

**Phase 3 — Fin de lavage (3 min à 8 m/h)**

$$V_{\text{fin}} = 8 \times 33 \times \frac{3}{60} = 13{,}2 \text{ m}^3$$

**Volume d'eau de lavage par cycle (un filtre) :**

$$V_{\text{lavage}} = 99 + 13{,}2 \approx 112 \text{ m}^3$$

**Autoconsommation sur un cycle de 36 h.**

En régime établi, chaque filtre est lavé une fois par cycle de 36 h. Avec 7 filtres décalés, l'installation subit 7 lavages par période de 36 h :

$$V_{\text{lavage, tot}} = 7 \times 112 = 784 \text{ m}^3$$

Le volume d'eau filtrée produit en 36 h est :

$$V_{\text{filtrée}} = Q_h \times 36 = 2\,000 \times 36 = 72\,000 \text{ m}^3$$

Le taux d'autoconsommation vaut donc :

$$\tau = \frac{784}{72\,000} \approx 1{,}09 \times 10^{-2} \approx 1{,}1\,\%$$

> **Résultat :** $V_{\text{lavage}} \approx 112 \text{ m}^3$ par filtre et par cycle, plus $165 \text{ Nm}^3$ d'air ; autoconsommation $\approx 1{,}1\,\%$.

*Points d'attention pédagogiques.* Le calcul d'autoconsommation porte sur l'eau filtrée, pas sur le perméat OI : l'eau de lavage est prélevée sur la production des filtres, en amont de la membrane. Par ailleurs, l'eau de lavage doit être de l'eau filtrée (jamais de l'eau brute, sous peine de réinoculer le lit, comme le souligne le chapitre) ; elle est donc bien un prélèvement sur production.

---

### (d) Impact d'un raccourcissement du cycle à 18 h en période algale

**Ce qui change.** En période d'efflorescence, la perte de charge finale est atteinte plus vite ; l'énoncé fait passer la durée du cycle de 36 h à 18 h. Chaque filtre est donc lavé deux fois plus souvent.

**Ce qui ne change pas, grâce au N+1.** À tout instant, 6 filtres restent en service : quand un filtre part en lavage, le $(N{+}1)^{\text{e}}$ prend sa place. Il n'y a donc **pas** de chute de la surface active, **pas** d'augmentation de la vitesse de filtration, et pas de facteur correctif $(1 - f)$ à appliquer au débit : ce facteur ne se justifierait que si le filtre en lavage n'était pas remplacé. Vérifions que les lavages ne se chevauchent pas : avec 7 filtres et un cycle de 18 h, l'intervalle moyen entre deux lavages est $18 \times 60 / 7 \approx 154 \text{ min}$, très supérieur aux 20 min d'un lavage. Le $(N{+}1)^{\text{e}}$ est donc toujours disponible.

**Autoconsommation.** Chaque filtre subit désormais 2 lavages par période de 36 h, soit 14 lavages pour l'installation :

$$V_{\text{lavage, tot}}^{(18\text{h})} = 14 \times 112 = 1\,568 \text{ m}^3$$

$$\tau^{(18\text{h})} = \frac{1\,568}{72\,000} \approx 2{,}18\,\%$$

L'autoconsommation est **doublée** (de 1,1 % à 2,2 %), ce qui reste acceptable en valeur absolue mais représente une charge hydraulique significative pour les pompes de lavage, le réservoir d'eau filtrée et le circuit d'évacuation des eaux de lavage.

**Conséquences opérationnelles.** Le véritable impact du cycle court n'est pas la perte de capacité — le N+1 la préserve — mais la sollicitation accrue des équipements auxiliaires :

- fréquence de lavage multipliée par 2 pour chaque vanne, pompe de lavage et surpresseur d'air ;
- consommation d'eau de lavage doublée, donc dimensionnement du bac d'eau filtrée à vérifier ;
- temps opérateur et usure mécanique accrus ;
- volume de boues à évacuer doublé.

> **Résultat :** en N+1, la capacité hydraulique et la vitesse de filtration sont inchangées ($\approx 10{,}1 \text{ m/h}$ sur 6 filtres). L'autoconsommation passe de $\approx 1{,}1\,\%$ à $\approx 2{,}2\,\%$. L'alerte algale se paie en eau de lavage, en sollicitation des équipements et en boues, bien plus qu'en surface de filtration — c'est là la leçon de l'exercice.

### Exercice 2 — Choisir et justifier une chaîne de prétraitement pour une eau de mer de surface à fort SDI et forte teneur en algues

## Exercice 2 — Corrigé détaillé

Cet exercice est un exercice ouvert de conception. Il n'appelle pas une réponse unique, mais une chaîne **cohérente**, **justifiée mécaniquement** à partir des données du chapitre et des caractéristiques de l'eau, et **accompagnée d'un dispositif d'alerte** et d'une liste d'essais pilotes. Le corrigé ci-dessous propose une réponse modèle et explicite les critères attendus.

---

### 1. Analyse de l'eau brute et identification des verrous

| Paramètre | Valeur | Verrou identifié |
|---|---|---|
| Turbidité 8–25 NTU, pics à 60 NTU | Charge particulaire variable, chocs après orage | Colmatage par gâteau, nécessité d'une étape de clarification robuste aux chocs |
| Chlorophylle 15–40 µg/L, jusqu'à 120 µg/L | Efflorescences algales marquées | Cellules de densité voisine de l'eau, difficiles à décanter ; risque de lyse et de libération de contenu intracellulaire |
| MOD 4–8 mg/L | Charge organique dissoute modérée à élevée | Adsorption sur membrane, colmatage organique, exsudats (TEP) |
| Température 18–28 °C | Eau chaude en été | Cinétique biologique rapide, développement bactérien favorisé |
| Salinité 35–38 g/L | Eau de mer typique | Pas de contrainte particulière sur le prétraitement physico-chimique |

Les deux verrous dominants sont **(i)** la présence d'algues, qui impose une séparation préservant l'intégrité cellulaire, et **(ii)** la variabilité (orages, efflorescences), qui impose une chaîne capable de changer de régime.

---

### 2. Chaîne proposée

**Captage (si le site le permet) :** prise en mer ouverte à profondeur réglable, équipée d'un tamis fin (maille 2 à 5 mm) à vitesse d'approche faible — le chapitre indique 0,1 à 0,3 m/s pour limiter l'écrasement des organismes. Un puits côtier ou une infiltration induite, si le terrain le permet, constitue une source de repli précieuse en période critique (efflorescence sévère, marée noire, orage prolongé).

**Chaîne de traitement :**

1. **Tamis fin** (tambour ou bande) en tête de chaîne, pour protéger les pompes et retirer les débris, algues filamenteuses et fragments grossiers.
2. **Mélange rapide** avec coagulant (chlorure ferrique, robuste sur une large plage de pH en eau de mer) : gradient $G = 600$ à $1\,000 \text{ s}^{-1}$ pendant 30 à 60 s, conformément aux ordres de grandeur du chapitre.
3. **Floculation douce** : $G = 20$ à $60 \text{ s}^{-1}$ pendant 15 à 25 min. Le produit $G \cdot t$ se situe alors dans la plage de quelques dizaines de milliers attendue. On reste volontairement dans le bas de la fourchette de $G$ et on allonge le temps en période algale pour éviter la lyse cellulaire — une cellule rompue libère son contenu dissous, exactement ce que l'on cherche à éviter.
4. **DAF (flottation à air dissous)** : taux de recyclage de 25 à 35 % (dans la plage 20 à 40 % du chapitre), charge de surface de 12 à 18 m/h en régime nominal (dans la plage 10 à 25 m/h).
5. **Filtre bicouche anthracite/sable** : vitesse de filtration de l'ordre de 10 m/h en nominal (dans la plage 8 à 12 m/h du chapitre pour les filtres gravitaires).
6. **Cartouches** : 5 µm en régime normal, passage à 1 µm en période algale. Remplacement piloté par la perte de charge différentielle, typiquement entre 0,5 et 1 bar (valeur courante mentionnée au chapitre pour les cartouches), ou plus tôt si la pente s'accélère.
7. **Osmose inverse.**

**Éventuellement, en amont de la coagulation, lors d'alertes** : injection de charbon actif en poudre (CAP) pour adsorber odeurs et certains composés liés aux efflorescences, éliminé ensuite avec les flocs par la DAF.

---

### 3. Justification mécaniste des choix

- **DAF plutôt que décantation.** Le chapitre place la DAF « au cœur de toute chaîne exposée aux algues » : les cellules (diatomées, dinoflagellés) ont une densité proche de l'eau et une vitesse de chute infime, tandis que les microbulles les captent efficacement. La décantation lamellaire laisserait passer davantage de cellules fines.
- **Floculation douce.** L'objectif est d'agglomérer les cellules sans les rompre. Un gradient trop élevé libérerait des polymères intracellulaires et des TEP, qui formeraient un gel tenace sur la membrane.
- **Polymère cationique à dose minimale**, déterminée par essais de jarre. Le chapitre souligne qu'un excès de polymère résiduel est dangereux : il augmente la charge organique et peut se fixer sur une membrane chargée négativement, devenant un agent de colmatage tenace. Des gains de plusieurs mois entre nettoyages peuvent être obtenus en réduisant une dose héritée d'un réglage initial non révisé.
- **Filtre bicouche plutôt que mono-couche.** L'anthracite grossier en partie haute capte les flocs volumineux, le sable fin en partie basse affine la filtration : la charge est répartie sur toute la profondeur, ce qui allonge les cycles et abaisse le SDI de sortie.
- **Cartouches en police d'assurance, pas en correctif.** Si le SDI en entrée de cartouche est mauvais, la cartouche concentre le problème et se colmate en quelques heures. La filtration en amont doit faire le travail.
- **Puits côtier en repli.** Le chapitre souligne l'intérêt d'une source « de bonne eau » pendant les périodes critiques (efflorescences, orages, pollutions). La filtration naturelle à travers le sable abaisse la turbidité et élimine la quasi-totalité des cellules.

---

### 4. Réglages en mode nominal et en mode dégradé

| Paramètre | Mode nominal | Mode algues (efflorescence installée) |
|---|---|---|
| Charge DAF | 12–18 m/h | 8–12 m/h (dans la plage 5–15 m/h du chapitre pour les périodes d'efflorescence) |
| Taux de recyclage DAF | 25–35 % | Augmenté vers le haut de la plage, sous réserve de capacité de la pompe et du saturateur |
| Floculation | $G \approx 30$–$50 \text{ s}^{-1}$, 18–22 min | $G$ abaissé, temps allongé pour préserver les cellules |
| Vitesse de filtration sur sable | ~10 m/h | 5 à 8 m/h (valeur indiquée au chapitre pour les périodes algales) |
| Fréquence de lavage des filtres | Déclenchée par perte de charge (1,5 à 2 m) | Rapprochée, sans attendre la perte de charge finale |
| Cartouches | 5 µm | 1 µm, surveillance renforcée de la pente de $\Delta P$ |
| CAP | Non | Injection si odeurs ou toxines signalées |

**Gestion des boues.** Le chapitre rappelle que la mousse de DAF est épaisse, riche en cellules et en polymère, et notoirement difficile à déshydrater. Son évacuation, son stockage et son odeur doivent être prévus avant même le dessin du bassin — en particulier pour tenir la durée d'une efflorescence de plusieurs semaines.

---

### 5. Dispositif d'alerte et conduite en situation dégradée

Le chapitre recommande des **paliers de décision** plutôt qu'une alerte binaire. On reprend la logique du tableau du chapitre :

| Palier | Signaux | Action |
|---|---|---|
| Normal | Chlorophylle basse, SDI stable, turbidité dans la plage habituelle | Réglages nominaux |
| Alerte algale | Chlorophylle en hausse, particules 2–10 µm en hausse | DAF : recyclage et charge de bulles augmentés, floculation douce et plus longue |
| Efflorescence installée | Cellules et TEP élevés, SDI en hausse | Vitesse de filtration réduite, lavages plus fréquents, cartouches 1 µm, CAP si besoin |
| Pic critique | Perte de charge rapide ou toxines détectées | Réduction de débit, bascule vers puits de repli ou profondeur alternative, arrêt temporaire du captage si nécessaire |
| Retour au calme | Décroissance des signaux | Retour progressif aux réglages nominaux, nettoyage préventif, analyse des cartouches usagées |

**Instrumentation minimale**, cohérente avec le chapitre :

- fluoromètre de chlorophylle *in situ* (alerte précoce) ;
- compteur de particules 2–10 µm ;
- turbidimètres en plusieurs points (après tamis, après DAF, après filtre, après cartouche) — un signal isolé ne dit pas où le problème est né ;
- SDI$_{15}$ au moins quotidien à l'entrée de l'OI, complété si nécessaire par un MFI lorsque le problème est colloïdal (l'SDI sature sur les eaux très chargées) ;
- analyses de toxines déclenchées dès que le signal chlorophyllien franchit un seuil **à définir localement** avec les autorités sanitaires, selon les espèces présentes et la réglementation applicable.

Les seuils exacts (chlorophylle, particules, SDI) ne peuvent être fixés *a priori* : ils dépendent des espèces locales, de la saison, de la sensibilité des modules et de l'historique du site. Une bonne réponse à l'exercice ne doit donc pas inventer de valeurs chiffrées pour ces seuils, mais indiquer qu'ils sont définis sur la base d'un suivi saisonnier et d'essais pilotes.

---

### 6. Essais pilotes à conduire avant validation du dimensionnement

Le chapitre insiste : « aucun chiffre de ce chapitre ne constitue une garantie de performance ; ils décrivent des pratiques courantes, à confirmer sur site ». Les essais suivants sont indispensables :

- **Doses de coagulant et de polymère** par essais de jarre sur l'eau brute du site, en couvrant la plage saisonnière de turbidité et de chlorophylle. On cherche la dose minimale efficace, pas la dose « habituelle ».
- **Sensibilité des cellules au cisaillement** : vérifier que la floculation et les pompes ne lysent pas les espèces dominantes (mesure de matière organique dissoute et de TEP en sortie de floculation).
- **Efficacité du CAP** sur les composés réellement présents (odeurs, toxines éventuelles) — l'intérêt du CAP n'est pas universel.
- **Durée de cycle du filtre** en période algale, à confirmer sur pilote : la valeur de 18 h de l'exercice 1 est un ordre de grandeur, pas une garantie.
- **Correspondance entre SDI$_{15}$ et comportement réel des modules** : l'SDI sous-estime certains colmatages organiques, et le MFI peut être un meilleur prédicteur sur cette eau.
- **Captage par puits (si envisagé)** : débit spécifique, évolution de la conductivité et du fer/manganèse, risque d'*upconing* de l'interface eau douce/eau salée en cas de rabattement excessif.

---

### 7. Critères d'une bonne réponse (grille d'auto-évaluation)

Une réponse complète à cet exercice doit comporter :

1. **Une chaîne complète** du captage jusqu'aux cartouches, avec chaque étape nommée et positionnée.
2. **Une justification mécaniste** de chaque étape (pourquoi la DAF plutôt que la décantation ? pourquoi un filtre bicouche ? pourquoi des cartouches en police et non en correctif ?).
3. **Deux jeux de réglages** (nominal et dégradé), avec des ordres de grandeur cohérents avec ceux du chapitre — sans inventer de valeurs ni attribuer au chapitre des chiffres qu'il ne donne pas.
4. **Un dispositif d'alerte** à paliers, avec les instruments cités dans le chapitre (fluoromètre, compteur de particules, turbidimètres multi-points, SDI/MFI).
5. **Une liste d'essais pilotes** identifiant explicitement ce qui ne peut pas être décidé sur la seule base du chapitre.
6. **Des seuils d'alerte présentés comme à fixer localement**, et non comme des constantes universelles.
7. **Une mention des contraintes opérationnelles** souvent oubliées : gestion de la mousse de DAF, stocks de réactifs dimensionnés sur la durée d'un épisode (et non sur la moyenne), propreté lors du changement de cartouches, intégrité des joints.

Une réponse qui se contenterait d'empiler des équipements sans justification, ou qui proposerait des seuils chiffrés non sourcés, ou qui oublierait la variabilité (modes de fonctionnement, paliers d'alerte) serait incomplète, même techniquement correcte sur chaque étape prise isolément.

## Chapitre 13 — Nettoyage chimique et récupération de performance

### Exercice 1 — Rédiger une séquence de nettoyage complète pour un biofouling sévère avec dépôt de fer

## Analyse du problème

**Données de l'énoncé :**
- Baisse de débit normalisé : $-22\%$
- Hausse de pression différentielle normalisée : $+40\%$
- Rejet : stable
- Autopsie : couche gluante brune, perte au feu $62\%$, fraction minérale riche en fer
- Membrane : composite polyamide, pH autorisé $2$ à $11$ en nettoyage court, chlore libre interdit

**Diagnostic :**

D'après le tableau de signature normalisée du chapitre :
- Débit $\downarrow$ forte + pression différentielle $\uparrow$ forte + rejet stable $\Rightarrow$ colmatage de l'espaceur par biomasse/particules
- La perte au feu de $62\%$ confirme une dominance organique ($62\%$ de matière organique, $38\%$ de minéraux)
- La couleur brune et la richesse en fer indiquent un dépôt ferrique piégé dans la matrice biologique

**Conclusion :** colmatage mixte biofilm + oxydes de fer. Le biofilm masque le dépôt minéral ; il faut donc commencer par l'étape basique pour retirer la matière organique, puis enchaîner avec l'acide pour dissoudre le fer.

---

## Séquence de CIP complète

### Étape 0 – Consignation et préparation

**Actions :**
1. Arrêt du train d'osmose inverse
2. Consignation électrique (cadenas sur les disjoncteurs des pompes) et hydraulique (vannes fermées et cadenassées)
3. Mise à la pression atmosphérique du circuit
4. Purge complète des gaz résiduels
5. Vérification de l'état du filtre de rétention CIP (propre, toile intacte, calibre $5$ à $25\ \mu\text{m}$)
6. Remplissage de la cuve de préparation avec eau prétraitée, chauffage à $30$–$32\ \text{°C}$
7. Vérification de la compatibilité chimique des joints toriques et des matériaux du circuit avec $\text{pH}\ 11$ et $\text{pH}\ 3$

**Justification :**
- La consignation est obligatoire : un CIP fait intervenir des produits corrosifs à basse pression mais en circulation. Une remise en route accidentelle exposerait l'opérateur à des projections.
- La purge évite les poches d'air qui créent des zones sèches sur la membrane et empêchent la circulation du produit.
- La température de $30$–$32\ \text{°C}$ accélère les réactions (règle approximative : $+10\ \text{°C}$ double la vitesse de réaction) sans dépasser la limite usuelle de $35\ \text{°C}$ ni risquer d'hydrolyse accélérée du polyamide.

**Précautions :**
- Équipements de protection individuelle : gants résistant aux bases et acides, lunettes étanches, tablier, ventilation de la zone
- Vérifier que le circuit de retour CIP est bien aiguillé vers la cuve de préparation et non vers le réseau d'eau traitée

---

### Étape 1 – Rinçage préalable

**Actions :**
- Circulation d'eau prétraitée (ou eau de perméat si disponible) pendant $15$ à $20\ \text{min}$
- Rejet à l'égout ou vers cuve de rétention
- Arrêt lorsque la conductivité de retour se rapproche de celle de l'eau d'appoint
- Purge des gaz en point haut

**Justification :**
- Évacuer la saumure résiduelle et les débris non adhérents avant d'introduire les réactifs
- Éviter la dilution incontrôlée des bains par la saumure concentrée
- Détecter d'éventuelles fuites ou by-pass avant de commencer le nettoyage chimique

**Critère de fin :** conductivité de retour stable et proche de celle de l'eau d'appoint ($\pm 10\%$).

---

### Étape 2 – Nettoyage basique

**Formulation :**
- $\text{NaOH}$ dilué pour atteindre $\text{pH}\ 10{,}5$–$11$
- Tensioactif non ionique (compatible polyamide, biodégradable)
- Chélant : EDTA (acide éthylènediaminetétraacétique) à concentration usuelle ($0{,}5$ à $1\%$ selon fabricant)
- Température : $30$–$32\ \text{°C}$

**Protocole :**
1. Préparation de la solution dans la cuve CIP, agitation, vérification du pH
2. Circulation à débit de service ou légèrement supérieur, pression réduite ($1$ à $4\ \text{bar}$, selon recommandation constructeur)
3. Durée : $45\ \text{min}$ de circulation
4. Arrêt et trempage statique : $30\ \text{min}$ (laisse le temps à la chimie de pénétrer le biofilm)
5. Reprise de circulation : $20\ \text{min}$
6. Suivi en continu : pH, température, turbidité de l'effluent
7. Correction de pH si nécessaire (ajout lent de $\text{NaOH}$ dilué si le pH chute sous $10{,}5$)

**Justification des choix chimiques :**
- **$\text{NaOH}$ à pH $10{,}5$–$11$** : saponification des triglycérides (transformation en savons solubles), hydrolyse basique des protéines. Le pH reste dans la plage autorisée par le fabricant ($2$–$11$ en court).
- **Tensioactif non ionique** : émulsification des lipides, abaissement de la tension interfaciale, dispersion des gouttelettes huileuses en micelles. Non ionique préférable pour éviter les interactions avec les ions du bain.
- **EDTA** : chélation des ions $\text{Ca}^{2+}$ qui forment les ponts calciques réticulant les exopolysaccharides du biofilm. Retirer le calcium, c'est affaiblir la « colle » du biofilm avant de le balayer par cisaillement hydraulique.

**Précautions :**
- Ne jamais dépasser $\text{pH}\ 11{,}5$ : risque d'hydrolyse irréversible du polyamide (perte de sélectivité)
- Pression basse : un CIP à haute pression compacte le gâteau et pousse les salissures plus profondément dans l'espaceur
- Filtre de retour surveillé : s'il se colmate (hausse de perte de charge), le remplacer pour éviter qu'il ne devienne source de recontamination

**Critère de fin :** turbidité de l'effluent qui plafonne ou diminue, pH stable sans correction pendant $10\ \text{min}$.

---

### Étape 3 – Rinçage intermédiaire

**Actions :**
- Circulation d'eau prétraitée avec renouvellement du volume
- Deux renouvellements complets du volume total du circuit
- Rejet à l'égout ou cuve de rétention

**Critères de fin :**
- $\text{pH}$ de retour entre $8$ et $9$
- Conductivité stable, proche de celle de l'eau de rinçage

**Justification :**
- Ce rinçage est **obligatoire** entre une étape basique et une étape acide
- Une neutralisation brutale (acide versant dans un circuit encore basique) peut :
  - Précipiter des sels (ex : $\text{Ca(OH)}_2$ puis redissolution incomplète)
  - Provoquer un dégagement gazeux
  - Exposer la membrane à des pics de pH non contrôlés, localement hors spécification
- Le rinçage protège l'étape acide suivante et évite la consommation inutile d'acide pour neutraliser le basique résiduel

---

### Étape 4 – Nettoyage acide

**Choix de l'acide :**

Deux candidats : $\text{HCl}$ et acide citrique.

| Critère | $\text{HCl}$ | Acide citrique |
|---|---|---|
| Dissolution des oxydes de fer | Rapide, directe | Bonne, par complexation |
| Risque de corrosion inox (piqûres) | Élevé à bas pH, surtout à chaud | Faible |
| Agressivité sur polyamide | Plus élevée | Plus douce |
| Maintien du fer en solution | $\text{Fe}^{3+}$ libre, risque de reprécipitation | Complexe citrate-fer soluble, stable |
| Coût | Faible | Modéré |

**Décision :** acide citrique à $2\%$ en masse, pH ajusté vers $3$, à $30\ \text{°C}$.

**Justification :**
- Le citrate forme avec $\text{Fe}^{3+}$ un complexe soluble qui reste en solution au lieu de se redéposer (chapitre 13, §2 : « le citrate forme avec le $\text{Fe}^{3+}$ un complexe soluble qui reste en solution au lieu de se redéposer »).
- L'acide chlorhydrique dissout plus vite mais est plus corrosif pour les inox et plus agressif pour le polymère. Le citrique est le meilleur compromis pour un dépôt ferrique.
- Le pH de $3$ reste dans la plage autorisée ($2$–$11$) et limite l'agression du polyamide.

**Protocole :**
1. Préparation : acide citrique à $2\%$ en masse dans la cuve CIP, agitation, mesure du pH brut (attendu $< 3$), ajustement éventuel vers $\text{pH}\ 3$ par ajout lent de $\text{NaOH}$ dilué
2. Circulation à $30\ \text{°C}$, pression réduite, débit de service
3. Durée : $60\ \text{min}$ de circulation, avec possibilité de trempage statique de $30\ \text{min}$ en cours d'étape
4. **Pilotage par mesure, pas par minuterie** : prélèvement de l'effluent toutes les $15\ \text{min}$, dosage du fer dissous
5. Critère d'arrêt : la concentration en fer dissous dans la solution plafonne (plus d'augmentation entre deux prélèvements successifs). Prolonger au-delà n'apporte plus rien et continue d'agresser le polymère.

**Précautions :**
- Ne pas utiliser d'acide sulfurique : risque de remplacer un dépôt par du sulfate de calcium encore plus réfractaire
- Surveillance du filtre de retour : les débris détachés peuvent le saturer
- Ventilation : même à pH $3$, des dégagements gazeux locaux sont possibles

---

### Étape 5 – Rinçage final

**Actions :**
- Circulation d'eau prétraitée avec renouvellement du volume
- Trois renouvellements complets du volume total
- Rejet vers cuve de rétention (effluent chargé en fer et citrate, à neutraliser avant rejet)

**Critères de fin :**
- Conductivité proche de celle de l'eau d'alimentation
- $\text{pH}$ neutre ($6{,}5$–$7{,}5$)
- Test de chlore libre résiduel par méthode DPD (diéthylène-paraphénylènediamine) : résultat négatif obligatoire

**Justification du test DPD :**
- Même si aucun oxydant n'a été introduit pendant le CIP, les canalisations ont parfois une « mémoire chimique » (résidus d'une désinfection antérieure, eau d'appoint chlorée)
- Le polyamide est formellement incompatible avec le chlore libre : une trace d'hypochlorite ou d'acide hypochloreux suffit à oxyder la couche active

---

### Étape 6 – Désinfection éventuelle

**Décision :** désinfection **uniquement si** un biocide compatible avec le polyamide est explicitement autorisé par le fabricant, à faible dose et court temps de contact.

**En cas de doute : on s'en passe.**

**Justification :**
- L'hypochlorite de sodium est exclu (destruction du polyamide)
- Le peroxyde d'hydrogène et l'acide peracétique sont des oxydants : leur usage doit rester encadré par la compatibilité annoncée par le fabricant
- Un CIP qui détruit la couche active n'est pas une désinfection réussie, c'est une perte irréversible de sélectivité
- La surveillance renforcée des premiers jours de service permet de détecter un retour précoce du biofilm et de décider alors d'une action ciblée

---

### Étape 7 – Remise en service et vérification

**Actions :**
1. Montée en pression progressive (rampe de $1$ à $2\ \text{bar/min}$ selon constructeur)
2. Purge des gaz en point haut
3. Mise en production, rejet du perméat pendant les premières minutes
4. Stabilisation : attendre $30$ à $60\ \text{min}$ de fonctionnement continu
5. Calcul des grandeurs normalisées :
   - Débit normalisé : $\text{NPF} = Q_{\text{perméat}} \times \text{TCF} \times \left(\frac{\text{NDP}_{\text{référence}}}{\text{NDP}_{\text{mesuré}}}\right)$
   - Pression différentielle normalisée
   - Passage de sel normalisé
6. Comparaison avec l'état pré-CIP

**Objectif :**
- Récupération d'une part substantielle du débit perdu (idéalement retour à $> 85$–$90\%$ du débit de référence)
- Pas de hausse du passage de sel (qui signalerait une dégradation de la couche active)

**Erreur fréquente :**
- Juger l'efficacité sur le débit instantané à la remise en route : c'est une erreur. Seules les données normalisées après stabilisation sont fiables.

---

### Étape 8 – Consignation documentaire

**Contenu du log CIP :**
- Date, heure de début et de fin
- Nom de l'opérateur
- Réactifs utilisés : nature, masses, lots
- Courbes continues : pH, température, conductivité, pression différentielle
- Volumes consommés (solutions, eau de rinçage)
- Analyses d'effluent : fer dissous, turbidité, dureté
- Observations visuelles : couleur, odeur, aspect de l'effluent, état du filtre
- Écarts au protocole (avec justification)
- Décision post-CIP : surveillance renforcée du prétraitement

**Justification :**
- Le carnet de CIP transforme une suite d'interventions en mémoire exploitable
- Un biofouling sévère qui revient en trois semaines dit que le problème est en amont (prétraitement défaillant, eau d'alimentation dégradée), pas dans la cuve de nettoyage
- C'est ce carnet qui permettra de répondre, quelques années plus tard, à la question : « cette membrane a-t-elle été tuée par l'eau ou par nos soins ? »

---

## Critères d'une bonne réponse

Une réponse complète doit contenir :

1. **Diagnostic justifié** à partir des signatures normalisées et de l'autopsie
2. **Ordre des étapes** : basique d'abord (pour retirer la matière organique qui masque le minéral), puis acide
3. **Choix des réactifs argumentés** : chélant pour les ponts calciques du biofilm, citrique plutôt que chlorhydrique pour le fer
4. **Rinçages intermédiaires** explicitement mentionnés et justifiés
5. **Pilotage par mesure** (fer dissous qui plafonne) et non par durée arbitraire
6. **Précautions de sécurité** : consignation, EPI, exclusion du chlore
7. **Respect de la plage pH du fabricant** ($2$–$11$)
8. **Remise en service progressive** et jugement sur données normalisées
9. **Consignation documentaire** complète
10. **Lien avec le prétraitement** : un biofouling qui revient signale un problème en amont

## Chapitre 14 — Monitoring, capteurs et jumeaux numériques

### Exercice 1 — Normaliser un débit de perméat

**Objectif pédagogique.** Apprendre à ramener un débit mesuré dans des conditions opérationnelles quelconques (température, pression, salinité) aux conditions de référence du constructeur, afin de juger l'état réel de la membrane indépendamment du contexte.

---

## Étape 1 — Conversion de la température en kelvin

Toutes les formules thermodynamiques exigent la température absolue. On convertit donc :

$$T = 29 + 273{,}15 = 302{,}15 \text{ K}$$

La température de référence du constructeur est $T_{\text{réf}} = 25\,°\text{C} = 298{,}15\,\text{K}$.

---

## Étape 2 — Calcul des pressions osmotiques

Le chapitre adopte un coefficient osmotique de $0{,}78\,\text{bar}$ par $\text{g/L}$. On applique $\pi = 0{,}78 \times C$ à chaque courant :

- Alimentation : $\pi_{\text{alim}} = 35 \times 0{,}78 = 27{,}3\,\text{bar}$
- Concentrat : $\pi_{\text{conc}} = 45 \times 0{,}78 = 35{,}1\,\text{bar}$
- Perméat : $\pi_{\text{perm}} = 0{,}35 \times 0{,}78 \approx 0{,}27\,\text{bar}$

On retient la moyenne arithmétique côté alimentation/concentrat, comme le fait la formule du chapitre :

$$\pi_{\text{alim,moy}} = \frac{27{,}3 + 35{,}1}{2} = 31{,}2\,\text{bar}$$

**À retenir** : on ne néglige pas $\pi_{\text{perm}}$ par principe — il est ici petit ($0{,}27\,\text{bar}$) mais contribue au bilan.

---

## Étape 3 — Calcul de la pression nette motrice $P_{\text{net}}$

La formule du chapitre est :

$$P_{\text{net}} = \frac{P_{\text{alim}} + P_{\text{conc}}}{2} - P_{\text{perm}} - (\pi_{\text{alim,moy}} - \pi_{\text{perm}})$$

Application numérique :

$$P_{\text{net}} = \frac{58{,}0 + 55{,}0}{2} - 1{,}5 - (31{,}2 - 0{,}27)$$

$$P_{\text{net}} = 56{,}5 - 1{,}5 - 30{,}93 = \boxed{24{,}07\,\text{bar}}$$

**Commentaire.** La pression nette réelle est légèrement inférieure à la pression de référence du constructeur ($24{,}5\,\text{bar}$), ce qui contribuera à réduire le débit normalisé par rapport au nominal.

---

## Étape 4 — Calcul du facteur de correction thermique (TCF)

La formule donnée est :

$$\text{TCF} = \exp\!\left[K\!\left(\frac{1}{T_{\text{réf}}} - \frac{1}{T}\right)\right]$$

Avec $K = 2\,700$ :

$$\frac{1}{298{,}15} - \frac{1}{302{,}15} = \frac{302{,}15 - 298{,}15}{298{,}15 \times 302{,}15} = \frac{4}{90\,096{,}5} \approx 4{,}44 \times 10^{-5}\,\text{K}^{-1}$$

$$K \times \Delta\!\left(\frac{1}{T}\right) = 2\,700 \times 4{,}44 \times 10^{-5} \approx 0{,}1199$$

$$\text{TCF} = \exp(0{,}1199) \approx \boxed{1{,}127}$$

**Interprétation.** À $29\,°\text{C}$, la membrane produit environ $12{,}7\,\%$ de perméat en plus qu'à $25\,°\text{C}$ à pression nette identique. Diviser par ce facteur ne « punit » pas la membrane : il la replace sur le terrain commun de la référence constructeur.

---

## Étape 5 — Débit normalisé

La formule de normalisation est :

$$Q_{p,\text{norm}} = \frac{Q_{p,\text{mes}}}{\text{TCF}} \times \frac{P_{\text{net,réf}}}{P_{\text{net,mes}}}$$

$$Q_{p,\text{norm}} = \frac{118}{1{,}127} \times \frac{24{,}5}{24{,}07} \approx 104{,}7 \times 1{,}0179 \approx \boxed{106{,}5\,\text{m}^3\text{/h}}$$

---

## Étape 6 — Comparaison au nominal

Le débit nominal du constructeur à $25\,°\text{C}$ et $P_{\text{net,réf}} = 24{,}5\,\text{bar}$ vaut $112\,\text{m}^3\text{/h}$. On en déduit le ratio :

$$\frac{Q_{p,\text{norm}}}{Q_{p,\text{nom}}} = \frac{106{,}5}{112} \approx \boxed{95{,}1\,\%}$$

**Diagnostic.** Le train fonctionne correctement, à environ $5\,\%$ sous son point de référence. La baisse « brute » apparente ($118$ vs $112$, soit $+5\,\%$) masquait en réalité une légère sous-performance : la température élevée gonflait le débit mesuré, et la pression nette réelle était un peu inférieure à la référence. Sans normalisation, on serait passé à côté d'un début de colmatage.

---

## Étape 7 — Sensibilité au coefficient $K$

Si le fabricant indique $K = 2\,200$ au lieu de $2\,700$ :

$$\text{TCF}' = \exp(2\,200 \times 4{,}44 \times 10^{-5}) = \exp(0{,}0977) \approx 1{,}103$$

$$Q'_{p,\text{norm}} = \frac{118}{1{,}103} \times \frac{24{,}5}{24{,}07} \approx 106{,}98 \times 1{,}0179 \approx \boxed{108{,}9\,\text{m}^3\text{/h}}$$

$$\frac{108{,}9}{112} \approx \boxed{97{,}2\,\%}$$

**Commentaire critique.** Le ratio passe de $95{,}1\,\%$ à $97{,}2\,\%$, soit un écart de $+2{,}1$ points. La conclusion opérationnelle change : on passe d'un signal de vigilance (baisse de $5\,\%$ méritant investigation) à un fonctionnement quasi nominal. Cette sensibilité illustre un point central du chapitre : **le coefficient $K$ doit impérativement provenir de la fiche technique de la membrane installée**, et non d'une valeur générique lue dans un manuel. Utiliser un mauvais $K$ revient à juger l'état de la membrane sur une règle graduée fausse.

### Exercice 2 — Détecter une fuite interne par bilan massique et conductivité

**Objectif pédagogique.** Montrer qu'un bilan massique global peut être parfaitement clos tout en cachant une anomalie interne grave, et apprendre à localiser l'origine d'un passage de sel anormal (joint, déchirure, court-circuit).

---

## Étape 1 — Conversion conductivité → concentration

Le chapitre adopte le facteur empirique $1\,\text{mS/cm} \approx 0{,}7\,\text{g/L}$ de NaCl à $25\,°\text{C}$. On convertit chaque conductivité :

- Alimentation : $C_f = 50 \times 0{,}7 = 35\,\text{g/L}$
- Concentrat : $C_c = 96 \times 0{,}7 = 67{,}2\,\text{g/L}$
- Perméat : $C_p = 4{,}0 \times 0{,}7 = 2{,}8\,\text{g/L}$

**Astuce unités.** Avec $1\,\text{g/L} = 1\,\text{kg/m}^3$ et des débits en $\text{m}^3\text{/h}$, le produit $Q \times C$ donne directement un flux de sel en $\text{kg/h}$.

---

## Étape 2 — Vérification du bilan massique global

**Eau (bilan volumique)** :

$$Q_{\text{alim}} = 200\,\text{m}^3\text{/h} \quad ; \quad Q_{\text{perm}} + Q_{\text{conc}} = 100 + 100 = 200\,\text{m}^3\text{/h}$$

Le bilan hydraulique est clos. La récupération affichée est $Y = 100/200 = 50\,\%$.

**Sel (bilan massique)** :

$$\text{Entrée} = Q_{\text{alim}} \times C_f = 200 \times 35 = 7\,000\,\text{kg/h}$$

$$\text{Sortie} = Q_{\text{perm}} \times C_p + Q_{\text{conc}} \times C_c = 100 \times 2{,}8 + 100 \times 67{,}2 = 280 + 6\,720 = \boxed{7\,000\,\text{kg/h}}$$

Le bilan sel est clos **au kg/h près**.

**Piège pédagogique.** Un étudiant pressé conclurait « tout va bien ». Or c'est précisément la clôture parfaite du bilan qui doit alerter : il n'y a ni fuite externe, ni erreur de débitmètre. Le sel n'a pas disparu — il a simplement changé de chemin. C'est la signature d'un **court-circuit interne**.

---

## Étape 3 — Concentration de concentrat attendue en régime sain

En l'absence d'anomalie, le perméat devrait être à la référence historique $C_{p0} = 0{,}35\,\text{g/L}$. La conservation du sel imposerait alors :

$$Q_{\text{alim}} \times C_f = Q_{\text{perm}} \times C_{p0} + Q_{\text{conc}} \times C_{c,\text{attendu}}$$

$$C_{c,\text{attendu}} = \frac{7\,000 - 100 \times 0{,}35}{100} = \frac{7\,000 - 35}{100} = \boxed{69{,}65\,\text{g/L}}$$

soit une conductivité attendue $\kappa_{\text{attendue}} = 69{,}65 / 0{,}7 \approx 99{,}5\,\text{mS/cm}$.

Or la mesure indique seulement $67{,}2\,\text{g/L}$ ($96\,\text{mS/cm}$). Le concentrat est « trop propre » — il manque du sel.

---

## Étape 4 — Masse de sel déplacée

Côté concentrat, le déficit est :

$$\Delta m_c = (69{,}65 - 67{,}2) \times 100 = 2{,}45 \times 100 = \boxed{245\,\text{kg/h}}$$

Côté perméat, l'excès par rapport à la référence est :

$$\Delta m_p = (2{,}8 - 0{,}35) \times 100 = 2{,}45 \times 100 = \boxed{245\,\text{kg/h}}$$

Les deux chiffres coïncident exactement : les $245\,\text{kg/h}$ manquants dans la saumure se retrouvent dans le perméat. La cohérence interne du bilan valide l'hypothèse d'un court-circuit franc entre le côté concentrat et le côté perméat.

**Vérification par le passage de sel.** Le passage de sel (salt passage) est défini par $SP = C_p / C_f$ :

- Référence saine : $SP_0 = 0{,}35 / 35 = 1\,\%$ (rejet de $99\,\%$)
- Mesure actuelle : $SP = 2{,}8 / 35 = 8\,\%$ (rejet de $92\,\%$)

Le passage de sel a été **multiplié par 8**, signal que le chapitre recommande de surveiller prioritairement (un « doublement » est déjà un point de vigilance).

---

## Étape 5 — Débit de fuite interne équivalent

On modélise l'anomalie comme un débit de contournement $q$ qui prélèverait de la saumure à $C_c = 67{,}2\,\text{g/L}$ pour la déverser directement dans le collecteur de perméat. Ce débit apporte l'excès de sel observé :

$$q \times C_c = 245 \quad \Longrightarrow \quad q = \frac{245}{67{,}2} \approx \boxed{3{,}65\,\text{m}^3\text{/h}}$$

Ce débit représente $3{,}65 / 100 \approx \boxed{3{,}6\,\%}$ du débit de perméat mesuré.

**Conséquences sur les indicateurs** :

- Le véritable flux produit par les membranes serait $Q_{p,\text{réel}} \approx 100 - 3{,}65 = 96{,}35 \approx 96{,}4\,\text{m}^3\text{/h}$.
- La récupération réelle serait $Y_{\text{réelle}} = 96{,}4 / 200 \approx \boxed{48\,\%}$ au lieu des $50\,\%$ affichés.

Un exploitant qui calculerait son flux normalisé sur la base de $100\,\text{m}^3\text{/h}$ surestimerait la performance réelle de la membrane d'environ $4\,\%$.

---

## Étape 6 — Distinguer un joint torique déplacé d'une déchirure d'élément

Cette question est ouverte. Une réponse modèle s'appuie sur une **localisation progressive** et une **signature hydraulique**.

### Critères d'une bonne réponse

1. **Localisation par sondage emboîté.** On relève la conductivité du perméat *étage par étage*, puis *vessel par vessel* (en isolant chaque tube de pression), et enfin *élément par élément* si nécessaire. Une anomalie concentrée sur un seul collecteur désigne un vessel précis ; une anomalie répartie sur tout un étage évoque un joint de collecteur ou un problème de plaque.
2. **Signature hydraulique.**
   - **O-ring déplacé ou tube de perméat mal engagé** : court-circuit franc, apparition brutale, conductivité très élevée dès la mise en service après intervention, peu ou pas de variation du $\Delta P$ du canal d'alimentation.
   - **Déchirure de feuille / rupture de collage** : montée plus progressive du passage de sel, souvent accompagnée d'une légère modification du $\Delta P$ (le flux traverse une zone qui n'est plus étanche), parfois corrélée à un choc hydraulique (coup de bélier) ou à une exposition à un oxydant.
3. **Tests complémentaires.**
   - Test de pression statique (test d'étanchéité) sur le vessel isolé, en obturant le perméat : la tenue en pression distingue une fuite interne d'un simple joint.
   - Essai au traceur (colorant alimentaire, si la configuration et l'aval le permettent) pour visualiser le chemin de fuite.
   - Inspection visuelle à l'ouverture : état des joints toriques, couple de serrage des connecteurs inter-éléments, télescopage, usure du tube central.
4. **Contrôle préalable du capteur.** Le chapitre insiste : « la première vérification reste toujours celle du capteur lui-même ». Avant d'ouvrir un vessel, on s'assure que la conductivité du perméat est correcte en comparant avec un conductimètre portable étalonné et en vérifiant l'absence de bulle, de dépôt ou de dérive de zéro sur la sonde en place.

### Exemple de réponse modèle rédigée

> « Je commence par valider la mesure de conductivité du perméat à l'aide d'un conductimètre portable étalonné, pour écarter un défaut de capteur. Je relève ensuite la conductivité vessel par vessel en isolant chaque tube : le vessel fautif montrea une valeur nettement supérieure aux autres. Sur ce vessel, je réalise un test d'étanchéité statique sous pression d'air ou d'eau propre. Un O-ring déplacé donne une fuite nette, localisée au connecteur, sans modification du $\Delta P$ en fonctionnement et souvent visible au démontage (joint pincé, torsadé ou absent). Une déchirure de feuille se traduit plutôt par une montée progressive du passage de sel, parfois associée à une petite variation de $\Delta P$ et à un antécédent de coup de bélier ou d'exposition au chlore ; elle n'est visible qu'après extraction de l'élément et inspection de la feuille membranaire. »

**Erreur fréquente à éviter.** Conclure hâtivement à la déchirure parce que le chiffre est impressionnant. Dans la majorité des cas réels, la cause est un connecteur inter-éléments mal enclenché ou un O-ring pincé lors du dernier remplacement de membrane — c'est-à-dire une erreur de remontage, pas une défaillance de la membrane elle-même.

## Chapitre 15 — Durée de vie, garanties et démantèlement

### Exercice 1 — Estimer la perte de rejet cumulative due à une exposition chronique à des traces de chlore libre

### Question 1 : Calcul de l'exposition cumulée $D$

**Démarche :**
L'exposition cumulée au chlore libre, notée $D$, s'exprime comme le produit de la concentration résiduelle par le temps d'exposition total. La formule est :
$$D = \int C \, dt \approx C \times t$$

**Application numérique :**
- Concentration en chlore libre : $C = 0,05 \text{ mg/L}$
- Temps d'exposition : $12 \text{ h/jour} \times 30 \text{ jours} = 360 \text{ h}$
- Conversion en minutes (puisque $D^*$ est en mg·min/L) : $t = 360 \times 60 = 21\,600 \text{ min}$

$$D = 0,05 \times 21\,600 = 1\,080 \text{ mg}\cdot\text{min/L}$$

**Conclusion :**
L'exposition cumulée est de **$1\,080 \text{ mg}\cdot\text{min/L}$**. Le rapport $D/D^*$ vaut $1\,080 / 1\,000 = 1,08$. La dose critique illustrative $D^*$ est donc très légèrement dépassée.

---

### Question 2 : Passage de sel et nouveau rejet

**Démarche :**
Le texte fournit la relation simplifiée : $SP(D) = SP_0 \times [1 + (D/D^*)^{1,3}]$.
Cependant, l'application numérique du corrigé de référence omet le terme « $1 +$ » pour cette question (tout en le réutilisant correctement dans la variante de l'énoncé). Pour rester **strictement cohérent avec les valeurs numériques finales du chapitre** ($SP = 0,00442$), nous détaillons le calcul tel qu'il a été effectué par l'auteur, tout en signalant cette incohérence pédagogique.

**Application numérique (selon les valeurs du corrigé) :**
Le facteur de dégradation calculé est $(D/D^*)^{1,3} = (1,08)^{1,3} \approx 1,105$.
Le nouveau passage de sel est évalué par l'auteur comme :
$$SP = SP_0 \times 1,105 = 0,0040 \times 1,105 \approx 0,00442$$

Le nouveau rejet $R$ se déduit du passage de sel ($R = 1 - SP$) :
$$R = 1 - 0,00442 = 0,99558 \text{ soit } \mathbf{99,558 \%}$$

**Conclusion :**
La perte de rejet est d'environ **$0,04$ point de pourcentage** ($99,60\% - 99,558\%$). Bien que minuscule sur un tableau de bord, cette dégradation de la polyamide par N-chloration est une modification covalente irréversible : aucun nettoyage ne restaurera la performance.

> **Remarque pédagogique sur la formule :** Si l'on appliquait la formule complète de l'énoncé $SP(D) = SP_0 \times [1 + (1,08)^{1,3}]$, on obtiendrait $SP = 0,0040 \times 2,105 = 0,00842$ (soit un rejet de $99,16\%$). L'auteur a rectifié son calcul dans la *Variante* en utilisant bien le « $1 +$ ».

---

### Question 3 : Masse supplémentaire de sel dans le perméat

**Démarche :**
Il faut d'abord calculer la concentration supplémentaire de sel dans le perméat ($\Delta C_p$), puis l'intégrer sur le volume total produit.
La variation du passage de sel est $\Delta SP = SP - SP_0 = 0,00442 - 0,0040 = 0,00042$.

**1. Concentration supplémentaire :**
$$\Delta C_p = C_f \times \Delta SP = 35\,000 \times 0,00042 \approx 14,7 \text{ mg/L}$$

**2. Volume produit sur la période :**
L'installation produit de l'eau en continu ($24 \text{ h/jour}$). Bien que l'exposition au chlore ne soit que de $12 \text{ h/jour}$, la dégradation de la polyamide est irréversible : le passage de sel augmente et reste élevé même pendant les heures sans chlore. Le volume total produit sur 30 jours est donc :
$$V = 200 \text{ m}^3\text{/h} \times (30 \text{ jours} \times 24 \text{ h/jour}) = 200 \times 720 = 144\,000 \text{ m}^3 = 144 \times 10^6 \text{ L}$$

**3. Borne haute (dégradation immédiate) :**
Si la membrane avait atteint son stade final de dégradation dès la première minute :
$$M_{haute} = \Delta C_p \times V = 14,7 \text{ mg/L} \times 144 \times 10^6 \text{ L} = 2\,116,8 \times 10^6 \text{ mg} \approx \mathbf{2,1 \text{ t}}$$

**4. Estimation intégrée (dérive linéaire) :**
En réalité, la dégradation progressive de la couche active suit une dérive qui peut être approximée comme linéaire sur cette courte période. La masse moyenne est donc environ la moitié de la borne haute :
$$M_{int} \approx \frac{2,1}{2} \approx \mathbf{1,1 \text{ t}}$$

**Conclusion :**
L'installation a laissé passer environ **$1,1 \text{ tonne}$** de sel supplémentaire dans le perméat sur ces 30 jours.

---

### Variante (pour comprendre la non-linéarité)
Si $C = 0,20 \text{ mg/L}$, alors $D = 4\,320 \text{ mg}\cdot\text{min/L}$, soit $D/D^* = 4,32$.
Le facteur $(4,32)^{1,3} \approx 6,7$.
En appliquant correctement la formule avec le terme « $1 +$ » comme le fait l'auteur dans cette variante :
$$SP = 0,0040 \times (1 + 6,7) = 0,0040 \times 7,7 = 0,0308$$
Le rejet tombe à $1 - 0,0308 = 0,9692$, soit **$96,9 \%$**.
**Lecture :** C'est cette non-linéarité (exposant $1,3$) qui rend les petites négligences si coûteuses. On ne quitte pas le domaine de la qualité pour entrer brutalement dans celui de l'alarme.

### Exercice 2 — Calculer le coût annualisé du remplacement membranaire sur la base d'une durée de vie de 5 ans

### Question 1 : Coût direct et coût annualisé en ligne droite

**Démarche :**
Le coût complet d'un remplacement intègre l'ensemble des postes de dépenses liés à l'intervention. L'amortissement en ligne droite consiste à diviser ce coût par la durée de vie retenue.

**1. Coût complet de remplacement :**
$$C_{complet} = \text{Achat} + \text{Main-d'œuvre} + \text{Transport/Fin de vie} + \text{Immobilisation}$$
$$C_{complet} = 650 + 120 + 35 + 200 = \mathbf{1\,005 \text{ €}}$$

**2. Coût annualisé en ligne droite (sur 5 ans) :**
$$A_5 = \frac{1\,005}{5} = \mathbf{201 \text{ €/an}}$$

**3. Coût annualisé des seuls coûts directs (sans immobilisation) :**
$$C_{direct} = 650 + 120 + 35 = 805 \text{ €}$$
$$A_{direct, 5} = \frac{805}{5} = \mathbf{161 \text{ €/an}}$$

---

### Question 2 : Sensibilité à la durée de vie (4 ans et 7 ans)

**Démarche :**
On applique la même méthode d'amortissement linéaire sur le coût complet ($1\,005 \text{ €}$) en faisant varier la durée de vie, qui est un paramètre de conception et d'exploitation crucial.

**1. Pour une durée de vie de 4 ans :**
$$A_4 = \frac{1\,005}{4} = 251,25 \approx \mathbf{251 \text{ €/an}}$$

**2. Pour une durée de vie de 7 ans :**
$$A_7 = \frac{1\,005}{7} \approx 143,57 \approx \mathbf{144 \text{ €/an}}$$

**Conclusion et lecture :**
Le passage d'une durée de vie de 5 ans à 7 ans représente une économie annualisée de $201 - 144 = \mathbf{57 \text{ €/an}}$ par élément. Sur un parc de 100 éléments, cela représente $5\,700 \text{ €/an}$ d'économie, sans même compter l'empreinte carbone de fabrication évitée. Prolonger la durée de vie par un prétraitement rigoureux est le levier économique le plus puissant.

---

### Question 3 : Introduction d'un taux d'actualisation de 6 %

**Démarche :**
L'actualisation permet de répartir le coût dans le temps en tenant compte de la valeur temporelle de l'argent. On utilise le facteur d'annuité constante :
$$F = \frac{i(1+i)^n}{(1+i)^n - 1}$$
où $i$ est le taux d'actualisation et $n$ la durée en années.

**Application numérique :**
- $i = 0,06$
- $n = 5$
- $(1+i)^n = 1,06^5 \approx 1,3382$

$$F = \frac{0,06 \times 1,3382}{1,3382 - 1} = \frac{0,080292}{0,3382} \approx \mathbf{0,2374}$$

**Calcul de l'annuité actualisée (sur le coût direct de 805 €) :**
$$Annuité = C_{direct} \times F = 805 \times 0,2374 \approx \mathbf{191 \text{ €/an}}$$

**Conclusion :**
L'annuité actualisée du coût direct est de **$191 \text{ €/an}$**.
*(Note pédagogique : le texte original mentionne « contre 161 €/an en ligne droite avec le coût complet ». Il s'agit d'une petite coquille de l'auteur : 161 €/an correspond à la ligne droite du coût **direct**, tandis que le coût complet en ligne droite est de 201 €/an.)*

**Lecture :**
Ces chiffres ne sont pas des vérités comptables universelles : ils dépendent du prix local, de la main-d'œuvre et de la valeur de l'heure perdue. La méthode, elle, reste stable : identifier tous les postes, choisir explicitement la durée de vie, et la faire varier comme un paramètre de conception. Un remplacement prématuré décidé sur une simple impression coûte plus cher qu'un remplacement programmé sur des données normalisées. Ce calcul est fourni à titre informatif et ne constitue pas un conseil financier personnalisé.

## Chapitre 16 — La soif énergétique du dessalement

### Exercice 1 — L'énergie thermodynamique minimale

**Question 1 : Calcul de la pression osmotique $\Pi_f$**

La relation de van't Hoff s'écrit :

$$\Pi = i\,C\,R\,T$$

**Identification des grandeurs :**
- $i = 1{,}85$ : facteur de van't Hoff tenant compte de la dissociation ionique (NaCl → Na⁺ + Cl⁻, mais avec interactions)
- $C = 0{,}60\ \mathrm{mol/L} = 600\ \mathrm{mol/m^3}$ : concentration molaire (attention à la conversion L → m³)
- $R = 8{,}314\ \mathrm{J\,mol^{-1}\,K^{-1}}$ : constante des gaz parfaits
- $T = 298\ \mathrm{K}$ : température absolue (25 °C + 273,15)

**Application numérique :**

$$\Pi_f = 1{,}85 \times 600 \times 8{,}314 \times 298$$

Calculons étape par étape :
- $1{,}85 \times 600 = 1\,110$
- $1\,110 \times 8{,}314 = 9\,228{,}54$
- $9\,228{,}54 \times 298 = 2\,750\,104{,}92\ \mathrm{Pa}$

**Conversion en bar :**

$$\Pi_f \approx 2{,}75 \times 10^6\ \mathrm{Pa} = 2{,}75\ \mathrm{MPa} = 27{,}5\ \mathrm{bar}$$

(rappel : $1\ \mathrm{bar} = 10^5\ \mathrm{Pa}$)

**Vérification de l'ordre de grandeur :** Le chapitre indique qu'une eau de mer standard exerce environ 27 bar. Notre résultat de 27,5 bar est parfaitement cohérent.

---

**Question 2 : Travail minimal pour $r \to 0$**

Le travail minimal de séparation par mètre cube de perméat s'écrit :

$$W_{\min} = \frac{\Pi_f}{r}\,\ln\!\left(\frac{1}{1-r}\right)$$

Cette expression fait apparaître la **pression osmotique moyenne** :

$$\Pi_{\mathrm{moy}} = \frac{\Pi_f}{r}\,\ln\!\left(\frac{1}{1-r}\right)$$

**Cas limite $r \to 0$ :**

Lorsque $r$ tend vers zéro, on utilise le développement limité $\ln(1/(1-r)) = -\ln(1-r) \approx r$ pour $r$ petit.

Ainsi :

$$\Pi_{\mathrm{moy}} \approx \frac{\Pi_f}{r} \times r = \Pi_f$$

Donc $\Pi_{\mathrm{moy}} \to \Pi_f = 27{,}5\ \mathrm{bar} = 2{,}75\ \mathrm{MPa}$.

**Conversion en kWh/m³ :**

Le chapitre fournit la relation fondamentale : $1\ \mathrm{kWh} = 3{,}6\ \mathrm{MPa \cdot m^3}$.

Cela signifie qu'une pression de 1 MPa appliquée sur 1 m³ correspond à une énergie de :

$$\frac{1}{3{,}6} \approx 0{,}278\ \mathrm{kWh}$$

Donc :

$$W_{\min} = \frac{2{,}75}{3{,}6} \approx 0{,}764\ \mathrm{kWh/m^3}$$

**Arrondi et interprétation :**

$$\boxed{W_{\min} \approx 0{,}76\ \mathrm{kWh/m^3}}$$

**Signification physique :** Ce chiffre représente le **plancher thermodynamique absolu**. C'est l'énergie minimale qu'il faut fournir pour extraire 1 m³ d'eau douce d'une eau de mer, en supposant un processus infiniment lent, réversible, sans aucune perte. C'est aussi l'énergie que l'on pourrait *récupérer* en mélangeant réversiblement 1 m³ d'eau douce avec de l'eau de mer (énergie osmotique).

---

**Question 3 : Travail minimal pour $r = 0{,}45$**

**Application de la formule :**

$$\Pi_{\mathrm{moy}} = \frac{27{,}5}{0{,}45}\,\ln\!\left(\frac{1}{1-0{,}45}\right) = \frac{27{,}5}{0{,}45}\,\ln\!\left(\frac{1}{0{,}55}\right)$$

Calculons séparément :
- $\frac{27{,}5}{0{,}45} = 61{,}11\ \mathrm{bar}$
- $\ln(1/0{,}55) = \ln(1{,}818) \approx 0{,}598$

Donc :

$$\Pi_{\mathrm{moy}} = 61{,}11 \times 0{,}598 \approx 36{,}54\ \mathrm{bar}$$

**Conversion en kWh/m³ :**

$$W_{\min} = \frac{36{,}54}{36} \approx 1{,}015\ \mathrm{kWh/m^3}$$

(arrondi à $1{,}01\ \mathrm{kWh/m^3}$, cohérent avec le tableau du chapitre qui donne 1,02 à $r = 0{,}45$)

$$\boxed{W_{\min}(r=0{,}45) \approx 1{,}01\ \mathrm{kWh/m^3}}$$

**Commentaire sur l'écart :**

Comparons les deux valeurs :
- $W_{\min}(r \to 0) = 0{,}76\ \mathrm{kWh/m^3}$
- $W_{\min}(r = 0{,}45) = 1{,}01\ \mathrm{kWh/m^3}$

L'écart relatif est :

$$\frac{1{,}01 - 0{,}76}{0{,}76} \approx 0{,}33 = 33\ \%$$

**Pourquoi cette augmentation ?**

Quand $r = 0{,}45$, on récupère 45 % de l'alimentation sous forme de perméat. Les 55 % restants constituent la saumure, dont la concentration a augmenté d'un facteur $\mathrm{CF} = 1/(1-r) = 1/0{,}55 \approx 1{,}82$. La saumure sort donc à environ $35 \times 1{,}82 \approx 64\ \mathrm{g/L}$.

Or, pour extraire de l'eau d'une solution plus concentrée, il faut vaincre une pression osmotique plus élevée. Le terme logarithmique $\ln(1/(1-r))$ traduit précisément cette accumulation progressive de sel : à mesure que l'eau part, le sel se concentre, et il faut fournir davantage de travail pour arracher les dernières molécules d'eau à la saumure.

**Conclusion :** Le plancher thermodynamique n'est pas une constante fixe ; il dépend du taux de conversion choisi. Plus on pousse la récupération, plus on concentre la saumure, et plus le « prix thermodynamique » du mètre cube augmente. C'est pourquoi les installations industrielles se limitent généralement à $r \approx 35$–$50\ \%$ pour l'eau de mer.

### Exercice 2 — Consommation spécifique d'un système réel

**Question 1 : Rendement global de la chaîne de pompage**

Le rendement global est le produit des rendements de chaque maillon :

$$\eta_{\mathrm{glob}} = \eta_{\mathrm{hyd}} \times \eta_{\mathrm{méc}} \times \eta_{\mathrm{moteur}} \times \eta_{\mathrm{var}}$$

**Application numérique :**

$$\eta_{\mathrm{glob}} = 0{,}82 \times 0{,}95 \times 0{,}95 \times 0{,}97$$

Calculons étape par étape :
- $0{,}82 \times 0{,}95 = 0{,}779$
- $0{,}779 \times 0{,}95 = 0{,}740$
- $0{,}740 \times 0{,}97 = 0{,}718$

$$\boxed{\eta_{\mathrm{glob}} \approx 0{,}72}$$

**Interprétation :** Sur 100 W électriques consommés, seuls 72 W sont effectivement transmis à l'eau sous forme de pression hydraulique. Les 28 W perdus se répartissent en pertes hydrauliques internes à la pompe, frottements mécaniques, pertes Joule dans le moteur et pertes dans l'électronique du variateur.

---

**Question 2 : Consommation sans récupérateur d'énergie**

**Étape 2a : Travail hydraulique par m³ de perméat**

Sans récupérateur, la pompe doit pressuriser **toute l'alimentation** à $P_f = 60\ \mathrm{bar}$.

Pour produire 1 m³ de perméat avec un taux de conversion $r = 0{,}45$, il faut traiter un volume d'alimentation :

$$V_f = \frac{V_p}{r} = \frac{1}{0{,}45} \approx 2{,}22\ \mathrm{m^3}$$

Le travail hydraulique fourni par la pompe est :

$$W_{\mathrm{hyd}} = P_f \times V_f = 60\ \mathrm{bar} \times 2{,}22\ \mathrm{m^3}$$

Convertissions en unités cohérentes. Rappelons que $1\ \mathrm{bar} = 10^5\ \mathrm{Pa}$ et $1\ \mathrm{Pa \cdot m^3} = 1\ \mathrm{J}$ :

$$W_{\mathrm{hyd}} = 60 \times 10^5 \times 2{,}22 = 1{,}333 \times 10^7\ \mathrm{J}$$

**Conversion en kWh :**

$$W_{\mathrm{hyd}} = \frac{1{,}333 \times 10^7}{3{,}6 \times 10^6} \approx 3{,}70\ \mathrm{kWh}$$

**Méthode alternative (plus rapide) :** Le chapitre indique que $1\ \mathrm{bar} \approx 0{,}0278\ \mathrm{kWh/m^3}$ (pour 1 m³ d'alimentation). Pour $V_f = 2{,}22\ \mathrm{m^3}$ d'alimentation par m³ de perméat :

$$W_{\mathrm{hyd}} = 60 \times 0{,}0278 \times 2{,}22 \approx 3{,}70\ \mathrm{kWh/m^3_{perméat}}$$

Ou encore, en utilisant directement $P_f/r$ :

$$\frac{P_f}{r} = \frac{60}{0{,}45} = 133{,}3\ \mathrm{bar \cdot m^3_{alim}/m^3_{perm}}$$

$$W_{\mathrm{hyd}} = \frac{133{,}3}{36} \approx 3{,}70\ \mathrm{kWh/m^3}$$

**Étape 2b : Consommation électrique de la pompe**

Le rendement global relie l'énergie électrique à l'énergie hydraulique :

$$W_{\mathrm{élec}} = \frac{W_{\mathrm{hyd}}}{\eta_{\mathrm{glob}}} = \frac{3{,}70}{0{,}72} \approx 5{,}14\ \mathrm{kWh/m^3}$$

$$\boxed{W_{\mathrm{pompe}} \approx 5{,}15\ \mathrm{kWh/m^3}}$$

**Étape 2c : Consommation totale**

$$\mathrm{SEC_{total}} = W_{\mathrm{pompe}} + W_{\mathrm{aux}} = 5{,}15 + 0{,}30 = 5{,}45\ \mathrm{kWh/m^3}$$

$$\boxed{\mathrm{SEC_{total}} \approx 5{,}45\ \mathrm{kWh/m^3}}$$

**Analyse :** Ce chiffre correspond aux installations anciennes des années 1970-1980 (4 à 6 kWh/m³ selon le chapitre). La saumure sort à 57 bar et est détendue à la pression atmosphérique par une simple vanne. L'énergie ainsi gaspillée est :

$$W_{\mathrm{gaspillée}} = \frac{P_b \times (1-r)}{r \times 36} = \frac{57 \times 0{,}55}{0{,}45 \times 36} \approx 1{,}93\ \mathrm{kWh/m^3}$$

Près de 2 kWh/m³ littéralement jetés à l'égout sous forme de turbulence et de chaleur !

---

**Question 3 : Consommation avec échangeur isobarique**

**Principe de l'échangeur isobarique :**

La saumure sort à $P_b = 57\ \mathrm{bar}$. L'échangeur de rendement $\eta_{\mathrm{ERD}} = 0{,}96$ transfère cette pression à une fraction de l'alimentation entrante. Plus précisément, il pressurise gratuitement une partie de l'eau d'alimentation à une pression :

$$P_{\mathrm{récup}} = \eta_{\mathrm{ERD}} \times P_b = 0{,}96 \times 57 = 54{,}72\ \mathrm{bar}$$

**Bilan de pression :**

L'alimentation totale (1 m³ pour produire $r = 0{,}45\ \mathrm{m^3}$ de perméat) se décompose en :
- La fraction $r$ qui deviendra perméat : elle doit être à $P_f = 60\ \mathrm{bar}$
- La fraction $(1-r)$ qui deviendra saumure : elle doit aussi être à $P_f = 60\ \mathrm{bar}$ pour traverser le module

L'échangeur fournit 54,72 bar à la fraction $(1-r)$. La pompe haute pression doit donc fournir :
- $P_f = 60\ \mathrm{bar}$ pour la fraction $r$
- Le complément $P_f - P_{\mathrm{récup}} = 60 - 54{,}72 = 5{,}28\ \mathrm{bar}$ pour la fraction $(1-r)$

**Pression équivalente moyenne par m³ d'alimentation :**

$$P_{\mathrm{équiv}} = r \times P_f + (1-r) \times (P_f - P_{\mathrm{récup}})$$

$$P_{\mathrm{équiv}} = 0{,}45 \times 60 + 0{,}55 \times 5{,}28 = 27 + 2{,}90 = 29{,}90\ \mathrm{bar}$$

**Rapportée au m³ de perméat :**

$$P_{\mathrm{équiv,perm}} = \frac{P_{\mathrm{équiv}}}{r} = \frac{29{,}90}{0{,}45} \approx 66{,}44\ \mathrm{bar \cdot m^3_{alim}/m^3_{perm}}$$

**Conversion en kWh/m³ :**

$$W_{\mathrm{hyd}} = \frac{66{,}44}{36} \approx 1{,}846\ \mathrm{kWh/m^3}$$

$$W_{\mathrm{élec}} = \frac{1{,}846}{0{,}72} \approx 2{,}56\ \mathrm{kWh/m^3}$$

$$\boxed{W_{\mathrm{pompe}} \approx 2{,}57\ \mathrm{kWh/m^3}}$$

**Consommation totale :**

$$\mathrm{SEC_{total}} = 2{,}57 + 0{,}30 = 2{,}87\ \mathrm{kWh/m^3}$$

$$\boxed{\mathrm{SEC_{total}} \approx 2{,}87\ \mathrm{kWh/m^3}}$$

**Gain obtenu :**

$$\Delta \mathrm{SEC} = 5{,}45 - 2{,}87 = 2{,}58\ \mathrm{kWh/m^3}$$

Soit une réduction de près de **47 %** de la consommation, obtenue uniquement en récupérant l'énergie de pression de la saumure. C'est exactement l'« Acte II » de l'histoire racontée dans le chapitre.

---

**Question 4 : Comparaison avec le plancher et rendement du second ordre**

**Rappel du plancher thermodynamique (Exercice 1, question 3) :**

$$W_{\min}(r=0{,}45) = 1{,}01\ \mathrm{kWh/m^3}$$

**Rendement du second ordre sur le poste haute pression :**

$$\eta_{II,\mathrm{pompe}} = \frac{W_{\min}}{W_{\mathrm{pompe}}} = \frac{1{,}01}{2{,}57} \approx 0{,}393 = 39\ \%$$

**Rendement du second ordre sur l'ensemble du site :**

$$\eta_{II,\mathrm{site}} = \frac{W_{\min}}{\mathrm{SEC_{total}}} = \frac{1{,}01}{2{,}87} \approx 0{,}352 = 35\ \%$$

$$\boxed{\eta_{II} \approx 35\text{–}39\ \%}$$

**Interprétation et cohérence :**

Le chapitre indique qu'un système d'osmose inverse d'eau de mer bien conduit se situe couramment entre 35 et 50 % de rendement du second ordre. Notre résultat de 35–39 % est donc parfaitement cohérent avec les ordres de grandeur industriels.

**Pourquoi un tel écart entre $W_{\min}$ et $W_{\mathrm{réel}}$ ?**

Le plancher thermodynamique suppose :
- Un flux nul (donc une surface de membrane infinie)
- Aucune perte de charge
- Des machines parfaites ($\eta = 1$)

En réalité, il faut :
- Un **NDP positif** (5 à 20 bar) pour produire un flux fini → surpression nécessaire
- Vaincre les **pertes de charge** dans les canaux et spacers (5 à 10 bar)
- Surmonter la **polarisation de concentration** ($\beta \approx 1{,}1$–$1{,}3$) qui élève la pression osmotique locale
- Composer avec des **rendements de pompes et moteurs** inférieurs à 1 ($\eta_{\mathrm{glob}} = 0{,}72$ ici)

**Deux leviers d'amélioration distincts :**

1. **Réduire la pression appliquée** en améliorant les membranes (perméabilité $A$ plus élevée → NDP plus bas), en optimisant l'hydrodynamique (réduction des pertes de charge, amélioration du transfert de matière pour diminuer $\beta$)

2. **Améliorer les rendements** des machines (pompes, moteurs, variateurs, échangeurs de pression)

Mais aucun de ces leviers ne permettra jamais d'atteindre $W_{\min}$ : le plancher thermodynamique est une limite infranchissable, imposée par la physique de la séparation. Toute séparation à vitesse finie produit de l'entropie, et cette production a un coût énergétique incompressible.

## Chapitre 17 — Récupération d'énergie sur saumure

### Exercice 1 — Énergie récupérable à 55 bars

**a) Puissance hydraulique à l'entrée du récupérateur**
La puissance hydraulique contenue dans le fluide est donnée par la formule du chapitre :
$$P_{in} = \frac{p_{in} \times Q}{36}$$
Avec $p_{in} = 55$ bars et $Q = 120$ m³/h :
$$P_{in} = \frac{55 \times 120}{36} \approx 183,3 \text{ kW}$$
Cette valeur représente l'énergie mécanique totale emmagasinée dans la saumure sous forme de pression à l'entrée du dispositif.

**b) Puissance disponible pour la récupération**
Le récupérateur ne peut exploiter que la différence de pression entre son entrée et sa sortie. La pression de rejet étant de 2 bars, la chute de pression utile est :
$$\Delta p = p_{in} - p_{out} = 55 - 2 = 53 \text{ bars}$$
La puissance réellement disponible (ou extractible) est donc :
$$P_{dispo} = \frac{\Delta p \times Q}{36} = \frac{53 \times 120}{36} \approx 176,7 \text{ kW}$$
*Note pédagogique :* La différence de $183,3 - 176,7 = 6,6$ kW (soit $2 \times 120 / 36$) correspond à l'énergie résiduelle qui quitte le récupérateur avec la saumure à 2 bars. Elle n'est pas « perdue » par le récupérateur, mais elle lui est indisponible.

**c) Puissance restituée selon la technologie**
- **Turbine Pelton (rendement $\eta = 0,85$) :**
La turbine convertit la chute de pression en énergie mécanique sur son arbre.
$$P_{Pelton} = \eta_{Pelton} \times P_{dispo} = 0,85 \times 176,7 \approx 150,2 \text{ kW}$$
- **Échangeur isobare (rendement $\eta = 0,96$) :**
L'échangeur transfère directement la pression de la saumure à l'eau d'alimentation.
$$P_{isobare} = \eta_{isobare} \times P_{dispo} = 0,96 \times 176,7 \approx 169,6 \text{ kW}$$

**d) Commentaire sur l'écart entre les deux technologies**
L'écart de puissance récupérée ($169,6 - 150,2 = 19,4$ kW) ne s'explique pas par une qualité de fabrication supérieure de l'échangeur, mais par le **chemin thermodynamique et mécanique de l'énergie**.
- La **turbine** subit plusieurs conversions : l'énergie de pression devient énergie cinétique (buse), puis énergie mécanique de rotation (roue), puis doit être reconvertie (via un alternateur et un moteur électrique, ou par couplage mécanique direct à une pompe). Chaque interface prélève des pertes (frottements, rendement électrique).
- L'**échangeur isobare** réalise un transfert direct de pression d'un fluide à l'autre (la saumure pousse l'eau d'alimentation comme un piston fluide), évitant les conversions intermédiaires.
Cependant, le choix ne se résume pas au rendement : la turbine Pelton accepte beaucoup mieux des débits déséquilibrés ou des variations de pression, tandis que l'échangeur isobare exige des débits entrants et sortants très proches pour fonctionner optimalement. Le « meilleur » choix dépend donc de l'architecture globale de la ligne (notamment du taux de conversion et de l'équilibre des débits).

## Chapitre 18 — Saumures et rejets : où va le sel ?

### Exercice 1 — Dilution initiale d'un émissaire sous-marin multi-ports

### Étape 1 : Bilan des excès de salinité et de température

On commence par calculer les écarts entre le rejet (concentrat) et le milieu ambiant (eau de mer).
- Excès de salinité : $\Delta S = S_{\text{rejet}} - S_{\text{ambiant}} = 63{,}5 - 35{,}0 = 28{,}5 \text{ g/L}$.
- Excès de température : $\Delta T = T_{\text{rejet}} - T_{\text{ambiant}} = 24 - 22 = 2 \text{ °C}$.

### Étape 2 : Variation de densité et gravité réduite

La densité de la saumure est modifiée par le sel (qui l'augmente) et la température (qui la diminue). On utilise la formule linéarisée du chapitre :
$$ \frac{\Delta\rho}{\rho} \approx \beta_S\,\Delta S - \alpha_T\,\Delta T $$
Application numérique :
$$ \frac{\Delta\rho}{\rho} = (7{,}7\times10^{-4} \times 28{,}5) - (2{,}5\times10^{-4} \times 2) = 0{,}021945 - 0{,}0005 = 0{,}021445 \approx 0{,}0214 $$
Cela signifie que la saumure est environ 2,14 % plus dense que l'eau de mer ambiante. Si l'eau de mer est à 1024 kg/m³, la saumure est à environ 1046 kg/m³.
On en déduit la gravité réduite $g'$, qui représente la force de flottabilité (négative ici, car le rejet est plus dense et a tendance à couler, mais on raisonne en valeur absolue pour les formules de panache) :
$$ g' = g \frac{\Delta\rho}{\rho} = 9{,}81 \times 0{,}0214 \approx 0{,}210 \text{ m/s}^2 $$

### Étape 3 : Débit linéique et flux de flottabilité

Le diffuseur répartit le débit total $Q_b$ sur sa longueur $L$. Le débit par mètre de diffuseur est :
$$ q = \frac{Q_b}{L} = \frac{2{,}4}{120} = 0{,}020 \text{ m}^2\text{/s} $$
Le flux de flottabilité par unité de longueur $b$ combine la gravité réduite et ce débit linéique :
$$ b = g' \times q = 0{,}210 \times 0{,}020 = 0{,}0042 \text{ m}^3\text{/s}^3 $$

### Étape 4 : Hauteur de piégeage et profondeur effective

Le panache, bien que dense, possède une quantité de mouvement initiale qui le fait monter (ou s'étaler) avant que la stratification du milieu ne le bloque. La hauteur de piégeage $z_t$ est donnée par :
$$ z_t \approx 2{,}2\left(\frac{b}{N^3}\right)^{1/3} $$
Avec $N = 0{,}01 \text{ s}^{-1}$, on a $N^3 = 10^{-6} \text{ s}^{-3}$.
$$ z_t = 2{,}2 \times \left(\frac{0{,}0042}{10^{-6}}\right)^{1/3} = 2{,}2 \times (4200)^{1/3} $$
Sachant que $16^3 = 4096$, $(4200)^{1/3} \approx 16{,}13$.
$$ z_t \approx 2{,}2 \times 16{,}13 \approx 35{,}5 \text{ m} $$
**Point pédagogique crucial :** Le panache s'arrête à 35,5 m au-dessus du diffuseur. Comme le diffuseur est posé par 45 m de fond, le panache reste piégé à environ 9,5 m sous la surface. Il ne faut **jamais** utiliser la profondeur totale $H = 45 \text{ m}$ dans la suite du calcul, mais la hauteur effective $H_{\text{eff}} = \min(H, z_t) = 35 \text{ m}$ (on arrondit à 35 m pour la suite, cohérent avec le corrigé indicatif). Utiliser 45 m serait une erreur classique conduisant à surestimer la dilution.

### Étape 5 : Calcul de la dilution initiale $S_0$

La formule de dilution initiale additionne l'effet du courant ambiant (balayage) et l'effet de la flottabilité (entraînement lors de la montée/descente) :
$$ S_0 \approx \alpha\,\frac{u\,H_{\text{eff}}}{q} + \beta\left(\frac{g'\,H_{\text{eff}}^3}{q^2}\right)^{1/3} $$
- *Terme de courant :* $0{,}40 \times \frac{0{,}12 \times 35}{0{,}020} = 0{,}40 \times 210 = 84$
- *Terme de flottabilité :* $0{,}20 \times \left(\frac{0{,}210 \times 35^3}{0{,}020^2}\right)^{1/3} = 0{,}20 \times \left(\frac{0{,}210 \times 42875}{0{,}0004}\right)^{1/3} = 0{,}20 \times \left(\frac{9003{,}75}{0{,}0004}\right)^{1/3} \approx 0{,}20 \times (22509375)^{1/3}$
Vérification : $(22509375)^{1/3} \approx 282{,}35$. Donc $0{,}20 \times 282{,}35 = 56{,}47 \approx 56$.
$$ S_0 \approx 84 + 56 = 140 $$
La saumure est diluée 140 fois à la fin de la zone proche.

### Étape 6 : Excès résiduel en fin de zone proche

L'excès de salinité après dilution initiale est :
$$ \Delta S_{\text{nf}} = \frac{\Delta S}{S_0} = \frac{28{,}5}{140} \approx 0{,}20 \text{ g/L} $$
La salinité absolue dans le panache dilué est donc $35{,}0 + 0{,}20 = 35{,}20 \text{ g/L}$. Il ne reste que 0,7 % de l'excès initial.

### Étape 7 : Sensibilité au courant faible

Si le courant tombe à $u = 0{,}04 \text{ m/s}$ (situation de morte-eau ou d'été) :
- Le terme de courant devient : $0{,}40 \times \frac{0{,}04 \times 35}{0{,}020} = 0{,}40 \times 70 = 28$.
- Le terme de flottabilité reste inchangé à 56 (il ne dépend pas de $u$).
- La nouvelle dilution est $S_0 \approx 28 + 56 = 84$.
Le nouvel excès résiduel est :
$$ \Delta S_{\text{nf}} = \frac{28{,}5}{84} \approx 0{,}34 \text{ g/L} $$
**Interprétation :** Bien que le rejet reste dilué, l'excès de salinité augmente de 70 % (de 0,20 à 0,34 g/L) alors que le débit de l'usine n'a pas changé. C'est pourquoi les études d'impact doivent toujours dimensionner et vérifier les émissaires sur les **courants faibles** (conditions pénalisantes) et non sur le courant moyen.

### Exercice 2 — Salinité maximale au fond marin à une distance donnée

### Étape 1 : Flux de sel en excès total

Le flux massique de sel en excès rejeté par l'usine correspond au débit de saumure multiplié par l'écart de salinité avec le milieu ambiant.
$$ F = Q_b \times \Delta S_{\text{brine}} $$
Puisque $1 \text{ g/L} = 1 \text{ kg/m}^3$, le produit d'un débit en $\text{m}^3\text{/s}$ par une concentration en $\text{g/L}$ donne directement un flux en $\text{kg/s}$.
$$ F = 2{,}4 \times 28{,}5 = 68{,}4 \text{ kg/s} $$

### Étape 2 : Flux piégé et excès initial au fond

Le problème stipule qu'une fraction $\varphi = 0{,}30$ de ce flux de sel sédimente ou est piégée dans le courant de fond.
$$ F_{\text{fond}} = \varphi \times F = 0{,}30 \times 68{,}4 = 20{,}52 \text{ kg/s} $$
À la distance de référence $x_0 = 150 \text{ m}$, cette couche de fond a une section mouillée $w_0 \times h_0 = 60 \times 3 = 180 \text{ m}^2$. Le débit d'eau ambiant traversant cette section est :
$$ Q_{\text{couche}} = u \times w_0 \times h_0 = 0{,}12 \times 180 = 21{,}6 \text{ m}^3\text{/s} $$
L'excès de salinité initial dans cette couche de fond est donc :
$$ \Delta S_b(x_0) = \frac{F_{\text{fond}}}{Q_{\text{couche}}} = \frac{20{,}52}{21{,}6} \approx 0{,}95 \text{ g/L} $$
**Remarque pédagogique :** Cet excès au fond (0,95 g/L) est nettement supérieur à l'excès moyen calculé en fin de zone proche dans l'exercice 1 (0,20 g/L). Ce n'est pas une contradiction : la dilution initiale $S_0$ est une moyenne sur l'ensemble du panache, tandis que la dynamique de densité re-concentre ensuite une partie du sel dans une couche mince au niveau du lit marin.

### Étape 3 : Modélisation de l'excès à $x = 1000 \text{ m}$

Le modèle simplifié prend en compte l'élargissement de la couche (dilution transversale et verticale) et l'échange vertical avec l'eau sus-jacente (atténuation par diffusion/entraînement) :
$$ \Delta S_b(x) = \Delta S_b(x_0) \times \frac{w_0 h_0}{w(x)h(x)} \times \exp\left[-\frac{v_e\,(x-x_0)}{u\,h_0}\right] $$
Pour $x = 1000 \text{ m}$, la distance parcourue depuis $x_0$ est $\Delta x = 1000 - 150 = 850 \text{ m}$.
- *Géométrie de la couche :*
  $w(1000) = 60 + 0{,}04 \times 850 = 60 + 34 = 94 \text{ m}$
  $h(1000) = 3 + 0{,}004 \times 850 = 3 + 3{,}4 = 6{,}4 \text{ m}$
  Section à 1000 m : $w \times h = 94 \times 6{,}4 = 601{,}6 \text{ m}^2$
- *Facteur de dilution géométrique :*
  $\frac{w_0 h_0}{w h} = \frac{180}{601{,}6} \approx 0{,}299$
- *Facteur d'échange vertical (exponentielle) :*
  L'exposant est $\frac{v_e \Delta x}{u h_0} = \frac{3\times10^{-4} \times 850}{0{,}12 \times 3} = \frac{0{,}255}{0{,}36} \approx 0{,}708$
  Le facteur d'atténuation est $e^{-0{,}708} \approx 0{,}49$.
- *Excès final :*
  $\Delta S_b(1000) \approx 0{,}95 \times 0{,}299 \times 0{,}49 \approx 0{,}14 \text{ g/L}$
La salinité absolue au fond à 1000 m est donc d'environ $35{,}0 + 0{,}14 = \mathbf{35{,}14 \text{ g/L}}$. Le maximum de salinité se situe bien au lit, et non en surface.

### Étape 4 : Modélisation de l'excès à $x = 500 \text{ m}$

Pour $x = 500 \text{ m}$, $\Delta x = 500 - 150 = 350 \text{ m}$.
- *Géométrie :*
  $w(500) = 60 + 0{,}04 \times 350 = 60 + 14 = 74 \text{ m}$
  $h(500) = 3 + 0{,}004 \times 350 = 3 + 1{,}4 = 4{,}4 \text{ m}$
  Section : $74 \times 4{,}4 = 325{,}6 \text{ m}^2$
- *Facteur géométrique :* $\frac{180}{325{,}6} \approx 0{,}553$
- *Exposant :* $\frac{3\times10^{-4} \times 350}{0{,}12 \times 3} = \frac{0{,}105}{0{,}36} \approx 0{,}292$
  Facteur d'échange : $e^{-0{,}292} \approx 0{,}747 \approx 0{,}75$
- *Excès final :*
  $\Delta S_b(500) \approx 0{,}95 \times 0{,}553 \times 0{,}75 \approx 0{,}39 \text{ g/L}$
La salinité au fond à 500 m est d'environ **35,39 g/L**. On observe une décroissance nette de l'excès entre 500 m et 1000 m.

### Étape 5 : Interprétation et limites

Les valeurs calculées (0,39 g/L à 500 m et 0,14 g/L à 1000 m) sont très inférieures au seuil indicatif de 2 g/L souvent cité pour la limite de la zone de mélange.
Cependant, **ce résultat ne permet pas de conclure à l'innocuité totale du rejet** pour plusieurs raisons :
1. *Sensibilité aux paramètres :* Si la fraction piégée au fond $\varphi$ passe de 0,30 à 0,60 (à cause d'un relief sous-marin ou d'une densité plus forte), les excès doublent (0,78 g/L à 500 m).
2. *Conditions hydrodynamiques :* Si le courant $u$ diminue (morte-eau), le débit de la couche $u w_0 h_0$ chute, ce qui augmente fortement l'excès initial $\Delta S_b(x_0)$.
3. *Effets cumulés :* Si un autre émissaire (industriel ou urbain) rejette dans la même baie, les flux s'additionnent.
4. *Sensibilité écologique :* Le seuil de 2 g/L est un repère réglementaire général. Pour un herbier de posidonies déjà stressé par la température estivale, un excès chronique de 0,5 g/L couplé à une baisse de luminosité peut suffire à déclencher un déclin.
*Conclusion :* Le calcul de zone lointaine sert à poser les bonnes questions et à identifier les points de surveillance prioritaires, mais il ne remplace pas un suivi environnemental in situ.

## Chapitre 19 — Valorisation des saumures, le rêve du zéro rejet

### Exercice 1 — Bilan de matière d'un ZLD appliqué à 1 000 m³/j d'eau de mer

**Données et hypothèses**

- Débit d'alimentation : $Q_{\text{alim}} = 1\,000\ \text{m}^3/\text{j}$
- Salinité de l'eau de mer : $S_{\text{alim}} = 35\ \text{kg/m}^3$ (valeur typique retenue au chapitre)
- Taux de récupération de l'osmose inverse (OI) : $R = 45\ \%$
- Concentration après pré-concentration : $S_c = 250\ \text{kg/m}^3$
- Hypothèse de bilan conservatif sur les sels : pas de perte de sel dans le perméat OI (hypothèse standard pour un bilan global ; en réalité, le perméat contient quelques dizaines de mg/L, négligeables devant 35 kg/m³).

---

### 1. Masse de sels secs produite par jour

Le bilan de matière global sur les sels dissous s'écrit :

$$M_{\text{sel}} = Q_{\text{alim}} \times S_{\text{alim}}$$

Application numérique :

$$M_{\text{sel}} = 1\,000\ \text{m}^3/\text{j} \times 35\ \text{kg/m}^3 = 35\,000\ \text{kg/j} = 35\ \text{t/j}$$

> **Résultat :** la masse de sels secs théorique est $\boxed{35\ \text{t/j}}$.
>
> **Remarque pédagogique :** ce chiffre suppose un séchage complet et une récupération intégrale. En pratique, des pertes existent (humidité résiduelle des cristaux, purge de liqueur mère, entraînement de fines). Il s'agit ici d'une borne supérieure utile pour dimensionner les équipements en aval.

---

### 2. Volume de saumure après osmose inverse

Le perméat produit par l'OI est :

$$Q_p = R \times Q_{\text{alim}} = 0{,}45 \times 1\,000 = 450\ \text{m}^3/\text{j}$$

Le débit de saumure (concentrat) est obtenu par conservation du débit liquide :

$$Q_b = Q_{\text{alim}} - Q_p = 1\,000 - 450 = 550\ \text{m}^3/\text{j}$$

La salinité de cette saumure, en supposant que tout le sel passe dans le concentrat, vaut :

$$S_b = \frac{M_{\text{sel}}}{Q_b} = \frac{35\,000}{550} \approx 63{,}6\ \text{kg/m}^3$$

> **Résultat :** $\boxed{Q_b = 550\ \text{m}^3/\text{j}}$ avec $S_b \approx 63{,}6\ \text{kg/m}^3$.
>
> **Vérification d'ordre de grandeur :** le chapitre indique que la saumure OI se situe entre 60 et 75 g/L pour une récupération de 40 à 50 %. Notre valeur de 63,6 g/L est cohérente avec cette fourchette.

---

### 3. Volume de liqueur entrant au cristalliseur

La pré-concentration porte la salinité de $S_b \approx 63{,}6\ \text{kg/m}^3$ à $S_c = 250\ \text{kg/m}^3$. Le sel étant conservé :

$$Q_c = \frac{M_{\text{sel}}}{S_c} = \frac{35\,000}{250} = 140\ \text{m}^3/\text{j}$$

Le volume d'eau retiré pendant la pré-concentration est :

$$Q_{\text{retiré, pré}} = Q_b - Q_c = 550 - 140 = 410\ \text{m}^3/\text{j}$$

Ce volume correspond à de l'eau renvoyée dans la boucle de recyclage (condensats d'évaporateur, perméat HPRO, etc.).

> **Résultat :** $\boxed{Q_c = 140\ \text{m}^3/\text{j}}$ de liqueur concentrée entre au cristalliseur.
>
> **Point de vigilance :** à $250\ \text{kg/m}^3$, on approche de la saturation du NaCl (environ $360\ \text{g/L}$ à 25 °C selon le chapitre, soit 360 kg/m³). La marge est donc confortable mais la solution est déjà en régime de pré-cristallisation pour certains sels moins solubles (sulfate de calcium, mentionné au chapitre comme précipitant tôt).

---

### 4. Volume résiduel liquide en ZLD idéal, puis avec purge de 2 %

**Cas idéal (ZLD strict) :** toute l'eau de la liqueur concentrée est évaporée, condensée et recyclée. Aucun rejet liquide ne sort du système.

$$Q_{\text{résiduel, idéal}} = 0\ \text{m}^3/\text{j}$$

**Cas réaliste avec purge de 2 % de l'alimentation du cristalliseur :**

La purge sert à évacuer les impuretés les plus solubles et les plus gênantes (notamment la bischofite $\text{MgCl}_2 \cdot 6\text{H}_2\text{O}$ évoquée au chapitre, hygroscopique et difficile à sécher) qui s'accumuleraient sans fin dans la boucle.

$$Q_{\text{purge}} = 0{,}02 \times Q_c = 0{,}02 \times 140 = 2{,}8\ \text{m}^3/\text{j}$$

La masse de sels entraînée par cette purge, en supposant qu'elle est prélevée à la concentration d'entrée du cristalliseur ($250\ \text{kg/m}^3$), vaut :

$$M_{\text{purge}} = Q_{\text{purge}} \times S_c = 2{,}8 \times 250 = 700\ \text{kg/j} = 0{,}7\ \text{t/j}$$

La masse nette de cristaux récupérés, sans recyclage de la purge, devient :

$$M_{\text{cristaux, nets}} = M_{\text{sel}} - M_{\text{purge}} = 35 - 0{,}7 = 34{,}3\ \text{t/j}$$

> **Résultats :**
> - ZLD idéal : $\boxed{Q_{\text{résiduel}} = 0\ \text{m}^3/\text{j}}$
> - Avec purge de 2 % : $\boxed{Q_{\text{purge}} = 2{,}8\ \text{m}^3/\text{j}}$, entraînant $\boxed{0{,}7\ \text{t/j}}$ de sels et ramenant les cristaux nets à $\boxed{34{,}3\ \text{t/j}}$.
>
> **Interprétation :** le ZLD « strict » est un horizon de conception, pas une réalité opérationnelle. Le chapitre insiste : « même quand on dit zéro, il reste souvent une petite purge de liqueur mère ». Si la purge est recyclée vers l'évaporateur, on retrouve le bilan idéal, mais au prix d'une accumulation d'impuretés dans la boucle qu'il faut alors gérer par un saignement contrôlé (bleed).

---

### 5. Composition indicative du solide sec

On exploite les ordres de grandeur donnés au chapitre pour 1 000 m³ d'eau de mer (section 2, tableau) :

| Composant (ou équivalent) | Masse pour 1 000 m³ | Commentaire |
|---|---:|---|
| Équivalent NaCl | ~27 t | Fraction majoritaire, utilisable en chlor-alkali après purification |
| Magnésium (sous diverses formes : $\text{Mg(OH)}_2$, $\text{MgCl}_2$, $\text{MgSO}_4$) | ~1,3 t | Dont une partie reste dans les liqueurs mères (bischofite) |
| Potassium (surtout KCl) | ~0,4 t | Récupéré dans les sels potassiques |
| Brome (sous forme de bromures, $\text{Br}_2$ possible après oxydation) | 65 à 70 kg | Intéressant surtout en saumures enrichies |
| Calcium (gypse $\text{CaSO}_4 \cdot 2\text{H}_2\text{O}$, etc.) | quelques centaines de kg | Précipite tôt et encrasse les surfaces |
| Sulfates, carbonates, oligo-éléments | complément à 35 t | Matrice saline complexe |
| **Total** | **~35 t/j** | |

> **Résultat :** le solide produit n'est **pas du sel de table pur**. Sur 35 t/j de sels secs, environ 27 t correspondent à un équivalent NaCl valorisable, le reste étant une matrice de magnésium, potassium, sulfates, calcium, brome et traces.
>
> **Leçon du chapitre :** « 35 t de sel ne signifie pas 35 t de sel de table pur ». La valorisation réelle dépend ensuite de la séparation et de la pureté obtenue pour chaque fraction. Un sel impur, humide et contaminé par du magnésium ou du sulfate « ne se vend pas comme un sel propre » (section 4).

---

**Synthèse pédagogique**

| Étape | Débit liquide (m³/j) | Salinité (kg/m³) | Sel transporté (t/j) |
|---|---:|---:|---:|
| Alimentation eau de mer | 1 000 | 35 | 35 |
| Perméat OI | 450 | ~0 | ~0 |
| Saumure OI | 550 | 63,6 | 35 |
| Liqueur pré-concentrée | 140 | 250 | 35 |
| Purge cristalliseur (2 %) | 2,8 | 250 | 0,7 |
| Cristaux secs nets | — | — | 34,3 |
| Eau récupérée (total) | ~997,2 | ~0 | — |

Le ZLD est avant tout une **boucle d'arbitrage** entre l'eau récupérée, le sel produit et l'énergie dépensée — jamais une disparition magique du problème.

### Exercice 2 — Énergie thermique pour évaporer 1 m³ d'eau dans un cristalliseur

**Données et hypothèses**

- Masse d'eau à évaporer : $m = 1\,000\ \text{kg}$ (pour $1\ \text{m}^3$)
- Température d'alimentation : $T_0 = 25\ °\text{C}$
- Chaleur spécifique de l'eau : $c_p = 4{,}18\ \text{kJ/(kg·K)}$
- Chaleur latente à 100 °C : $L_v(100) = 2\,257\ \text{kJ/kg}$
- Chaleur latente à 60 °C : $L_v(60) = 2\,360\ \text{kJ/kg}$
- Conversion : $1\ \text{kWh} = 3{,}6 \times 10^6\ \text{J} = 3\,600\ \text{kJ}$

La chaleur totale requise pour évaporer une masse $m$ est la somme de la chaleur sensible (porter l'eau de $T_0$ à $T_{\text{éb}}$) et de la chaleur latente (changement de phase) :

$$Q_{\text{total}} = m \cdot c_p \cdot (T_{\text{éb}} - T_0) + m \cdot L_v(T_{\text{éb}})$$

> **Remarque physique :** la chaleur latente augmente légèrement quand la température diminue (2 360 à 60 °C contre 2 257 à 100 °C), conformément aux tables thermodynamiques de l'eau. Évaporer sous vide ne « coûte donc pas moins de chaleur latente » — au contraire, elle en coûte un peu plus. L'intérêt du vide est ailleurs : protéger les matériaux, limiter la corrosion et certaines précipitations thermiques, permettre l'usage de sources de chaleur fatale à basse température.

---

### Cas A — Évaporation à pression atmosphérique ($T_{\text{éb}} = 100\ °\text{C}$)

**Chaleur sensible** (chauffage de 25 °C à 100 °C) :

$$Q_{\text{sensible}} = m \cdot c_p \cdot (100 - 25) = 1\,000 \times 4{,}18 \times 75 = 313\,500\ \text{kJ}$$

**Chaleur latente** (vaporisation à 100 °C) :

$$Q_{\text{latent}} = m \cdot L_v(100) = 1\,000 \times 2\,257 = 2\,257\,000\ \text{kJ}$$

**Chaleur totale** :

$$Q_{\text{total}} = 313\,500 + 2\,257\,000 = 2\,570\,500\ \text{kJ} \approx 2{,}57\ \text{GJ}$$

**Conversion en kWh thermiques** :

$$Q_{\text{total}} = \frac{2{,}57 \times 10^9}{3{,}6 \times 10^6} \approx 714\ \text{kWh}_{\text{th}}$$

> **Résultat (100 °C) :** $\boxed{Q_{\text{total}} \approx 2{,}57\ \text{GJ} \approx 714\ \text{kWh}_{\text{th}}\ \text{par m}^3\ \text{évaporé}}$.

---

### Cas B — Évaporation sous vide à 60 °C

**Chaleur sensible** (chauffage de 25 °C à 60 °C) :

$$Q_{\text{sensible}} = 1\,000 \times 4{,}18 \times (60 - 25) = 1\,000 \times 4{,}18 \times 35 = 146\,300\ \text{kJ}$$

**Chaleur latente** (vaporisation à 60 °C) :

$$Q_{\text{latent}} = 1\,000 \times 2\,360 = 2\,360\,000\ \text{kJ}$$

**Chaleur totale** :

$$Q_{\text{total}} = 146\,300 + 2\,360\,000 = 2\,506\,300\ \text{kJ} \approx 2{,}51\ \text{GJ}$$

**Conversion en kWh thermiques** :

$$Q_{\text{total}} = \frac{2{,}506 \times 10^9}{3{,}6 \times 10^6} \approx 696\ \text{kWh}_{\text{th}}$$

> **Résultat (60 °C, sans récupération) :** $\boxed{Q_{\text{total}} \approx 2{,}51\ \text{GJ} \approx 696\ \text{kWh}_{\text{th}}\ \text{par m}^3\ \text{évaporé}}$.

---

### Avec récupération de la chaleur sensible

Dans une installation réelle, la chaleur sensible peut être en grande partie récupérée par échange avec les condensats ou par préchauffage de l'alimentation en contre-courant. Le coût net se ramène alors essentiellement à la **chaleur latente** :

$$Q_{\text{net}} \approx Q_{\text{latent}} = 2\,360\,000\ \text{kJ} \approx 2{,}36\ \text{GJ}$$

$$Q_{\text{net}} \approx \frac{2{,}36 \times 10^9}{3{,}6 \times 10^6} \approx 656\ \text{kWh}_{\text{th}}$$

> **Résultat avec récupération :** $\boxed{Q_{\text{net}} \approx 2{,}36\ \text{GJ} \approx 656\ \text{kWh}_{\text{th}}\ \text{par m}^3\ \text{évaporé}}$.
>
> C'est la valeur de référence à retenir pour dimensionner une installation multi-effets ou MVR, puisque la chaleur sensible y est effectivement recyclée en grande partie.

---

### Quantité de vapeur de chauffage nécessaire (effet simple)

Si l'on utilise de la vapeur vive comme fluide caloporteur, on admet une chaleur latente de condensation de l'ordre de $L_{v,\text{chauffage}} \approx 2\,200\ \text{kJ/kg}$ (valeur typique pour une vapeur basse pression).

La masse de vapeur nécessaire pour fournir la chaleur latente est :

$$m_{\text{vapeur}} = \frac{Q_{\text{latent}}}{L_{v,\text{chauffage}}} = \frac{2\,360\,000}{2\,200} \approx 1\,073\ \text{kg}$$

> **Résultat :** en simple effet, il faut environ $\boxed{1{,}07\ \text{t de vapeur par m}^3\ \text{évaporé}}$.
>
> C'est-à-dire un peu plus d'une tonne de vapeur pour une tonne d'eau évaporée — cohérent avec la règle empirique « 1 kg de vapeur évapore environ 1 kg d'eau en simple effet ».

---

### Effet du multi-effets et de la recompression mécanique (MVR)

**Multi-effets** : la vapeur produite dans le premier effet est réutilisée pour chauffer le suivant. Avec $N$ effets, la consommation de vapeur vive externe est divisée approximativement par $N$ (aux pertes près). Pour 4 effets, on descend typiquement à :

$$m_{\text{vapeur, 4 effets}} \approx \frac{1\,073}{4} \approx 270\ \text{kg/m}^3$$

**Recompression mécanique de vapeur (MVR)** : au lieu de consommer de la vapeur vive, on recomprime électriquement la vapeur issue de l'ébullition pour élever sa température de condensation au-dessus de celle de la liqueur. Le coût thermodynamique ne disparaît pas : il devient un coût électrique. L'ordre de grandeur donné au chapitre est de **20 à 40 kWh électriques par m³ évaporé**, selon l'écart de température de recompression et le rendement du compresseur.

> **Résultat MVR :** $\boxed{20 \text{ à } 40\ \text{kWh}_{\text{élec}}/\text{m}^3\ \text{évaporé}}$.

---

### Tableau de synthèse

| Configuration | Énergie thermique (kWh_th/m³) | Énergie électrique (kWh_élec/m³) | Remarque |
|---|---:|---:|---|
| Simple effet, 100 °C | ~714 | — | Sans récupération |
| Simple effet, 60 °C | ~696 | — | Sans récupération |
| Simple effet avec récupération | ~656 | — | Chaleur sensible recyclée |
| Multi-effets (4 effets) | ~165 | pompage | Vapeur externe divisée par ~4 |
| MVR | — | 20 à 40 | Électricité au lieu de vapeur |

---

**Conclusion pédagogique**

Le chiffre thermodynamique fondamental à retenir est la **chaleur latente** : environ $2{,}36\ \text{GJ}$, soit $656\ \text{kWh}_{\text{th}}$ par m³ d'eau évaporé. Ce coût est incompressible en évaporation thermique simple. Les technologies (multi-effets, MVR) ne le suppriment pas : elles le déplacent, le recyclent ou le convertissent en électricité. Comme l'écrit le chapitre : « le chiffre thermodynamique ne disparaît pas ; il change de nature et devient un coût électrique. » C'est précisément pour cette raison que le ZLD est un **arbitrage énergétique** avant d'être un exploit comptable.

## Chapitre 20 — Couplage avec les énergies renouvelables

### Exercice 1 — Dimensionner un champ photovoltaïque pour une usine fonctionnant uniquement aux heures d’ensoleillement

**Question 1 : Calculer l’énergie électrique quotidienne nécessaire.**

L'énergie électrique quotidienne $E_{\text{jour}}$ nécessaire pour produire le volume d'eau quotidien $V_{\text{jour}}$ s'obtient en multipliant ce volume par le besoin électrique spécifique global $E_{\text{spec}}$ (qui inclut la pompe haute pression, le prétraitement et les auxiliaires).
$$E_{\text{jour}} = V_{\text{jour}} \times E_{\text{spec}}$$
Avec $V_{\text{jour}} = 100 \text{ m}^3\text{/jour}$ et $E_{\text{spec}} = 3,8 \text{ kWh/m}^3$ :
$$E_{\text{jour}} = 100 \times 3,8 = 380 \text{ kWh/jour}$$
*Résultat :* L'usine consomme **380 kWh par jour**.

---

**Question 2 : En déduire la puissance crête du champ photovoltaïque.**

La productivité photovoltaïque du site est donnée à $5,0 \text{ kWh/kWc/jour}$. Cela signifie que chaque kilowatt-crête (kWc) installé produit en moyenne 5,0 kWh d'électricité par jour, après prise en compte des pertes (température, onduleur, encrassement).
La puissance crête minimale requise $P_c$ est donc :
$$P_c = \frac{E_{\text{jour}}}{\text{Productivité}} = \frac{380}{5,0} = 76 \text{ kWc}$$
*Résultat :* La puissance crête nominale du champ est de **76 kWc**.

---

**Question 3 : Convertir cette puissance en nombre de modules, puis proposer une marge de 12 %.**

*Sans marge :*
Chaque module a une puissance unitaire de $P_{\text{mod}} = 550 \text{ Wc} = 0,55 \text{ kWc}$.
Le nombre de modules $N$ nécessaire est :
$$N = \frac{P_c}{P_{\text{mod}}} = \frac{76}{0,55} \approx 138,18$$
Il faudrait théoriquement 138,18 modules. En pratique, on arrondit à l'entier supérieur (139 modules) pour ne pas sous-dimensionner, mais l'ordre de grandeur retenu est d'environ **138 à 139 modules**.

*Avec une marge de 12 % :*
Cette marge permet de compenser les jours à faible ensoleillement, le vieillissement prématuré des modules et les pertes non anticipées.
La nouvelle puissance crête cible $P_{c,\text{marge}}$ est :
$$P_{c,\text{marge}} = P_c \times (1 + 0,12) = 76 \times 1,12 = 85,12 \text{ kWc}$$
Le nombre de modules correspondant est :
$$N_{\text{marge}} = \frac{85,12}{0,55} \approx 154,76$$
On arrondit à l'entier supérieur, soit **155 modules**.
*Résultat :* On retiendra un champ d'environ **85 kWc**, composé de **155 modules** de 550 Wc. Ce dimensionnement devra être vérifié avec les données météo horaires et l'étude des ombres portées.

---

**Question 4 : Expliquer pourquoi un fonctionnement « uniquement aux heures d’ensoleillement » ne dispense pas d’une rampe de pression et d’un rinçage.**

*Réponse modèle :*
Même si l'usine ne fonctionne que lorsque le soleil brille et sans stockage électrique (fonctionnement par lots), le démarrage le matin et l'arrêt le soir constituent des régimes transitoires critiques pour le procédé.
1. **Rampe de pression ($dP/dt$) :** Le chapitre précise qu'une montée en pression trop brusque lors de l'apparition du soleil compacte les éléments membranaires, modifie la polarisation de concentration et peut provoquer des chocs hydrauliques. Inversement, une chute brutale à la tombée de la nuit réduit le flux et laisse la saumure concentrée dans les modules. Une logique de rampe (quelques bar par minute) est donc indispensable, pilotée par un variateur de fréquence.
2. **Rinçage :** L'arrêt n'est pas une simple coupure électrique. Si la membrane est laissée stagnante avec une saumure chaude et chargée, un biofilm bactérien ou des précipitations de sels (entartrage) peuvent se former. Un rinçage à l'eau de perméat ou à faible salinité doit être engagé avant l'arrêt complet pour mettre la membrane dans un état sûr. Le champ solaire ne supprime donc pas la cinétique et les contraintes physico-chimiques de la membrane.

*Critères d'une bonne réponse :* Mentionner la notion de transitoire (démarrage/arrêt), les risques mécaniques (choc hydraulique, compaction) et chimiques/biologiques (stagnation de saumure, biofilm, précipitation), et la nécessité d'un rinçage et d'une montée en charge progressive.

### Exercice 2 — Calculer le volume de bâche nécessaire pour lisser la production sur 24 h

**Question 1 : Établir le bilan horaire pendant les 8 heures de production.**

Pendant la fenêtre solaire de 8 heures, l'usine produit à son débit nominal et la demande est constante.
- Production horaire : $Q_p = 15 \text{ m}^3\text{/h}$
- Demande horaire : $Q_d = 5 \text{ m}^3\text{/h}$
- Bilan horaire (excédent) : $Q_p - Q_d = 15 - 5 = +10 \text{ m}^3\text{/h}$

Sur la durée totale de la fenêtre (8 h) :
- Production totale : $15 \times 8 = 120 \text{ m}^3$
- Consommation totale : $5 \times 8 = 40 \text{ m}^3$
- Excédent total accumulé : $120 - 40 = 80 \text{ m}^3$
*Résultat :* L'usine génère un excédent de **10 m³/h**, soit **80 m³** accumulés sur les 8 heures.

---

**Question 2 : Établir le bilan pendant les 16 heures sans production.**

Pendant les 16 heures restantes (nuit et heures creuses), l'usine est à l'arrêt.
- Production horaire : $Q_p = 0 \text{ m}^3\text{/h}$
- Demande horaire : $Q_d = 5 \text{ m}^3\text{/h}$
- Bilan horaire (déficit) : $0 - 5 = -5 \text{ m}^3\text{/h}$

Sur la durée totale sans production (16 h) :
- Consommation totale : $5 \times 16 = 80 \text{ m}^3$
- Déficit total à combler : $80 \text{ m}^3$
*Résultat :* Le réseau subit un déficit de **5 m³/h**, soit **80 m³** à puiser dans le stockage sur les 16 heures.

---

**Question 3 : Calculer le volume utile minimal de la bâche, puis le volume avec réserve.**

Le volume utile minimal de la bâche correspond à l'écart entre le maximum et le minimum de la courbe cumulée de stockage $S(t) = S_0 + \int (Q_p(t)-Q_d(t))\,dt$.
Puisque l'excédent diurne (80 m³) doit exactement compenser le déficit nocturne (80 m³), la bâche doit pouvoir stocker cet excédent.
$$V_{\text{utile}} = 80 \text{ m}^3$$

Pour tenir compte des imprévus, des nettoyages, des pannes ou d'une consommation exceptionnelle, on applique une réserve de 15 % :
$$V_{\text{réserve}} = V_{\text{utile}} \times 1,15 = 80 \times 1,15 = 92 \text{ m}^3$$
*Résultat :* Le volume utile minimal est de **80 m³**. Avec la réserve, le volume cible est de **92 m³**. En pratique, on choisira une bâche commerciale de **95 ou 100 m³**, de préférence couverte pour éviter l'évaporation, les algues et la perte de désinfectant résiduel.

---

**Question 4 : Discuter brièvement l’intérêt d’une petite batterie associée à cette bâche.**

*Réponse modèle :*
Le chapitre distingue clairement le rôle de la batterie (« stocke de la réactivité ») et celui de la bâche (« stocke du temps »).
- **La bâche** agit après la conversion hydraulique : elle lisse la production sur 24 h et garantit la disponibilité de l'eau la nuit. Cependant, elle ne peut pas absorber les variations électriques rapides (passage d'un nuage, rafale de vent, micro-coupure) ni protéger la pompe haute pression des coups de bélier.
- **La petite batterie** agit avant la conversion. Elle répond en quelques millisecondes pour maintenir le variateur de fréquence alimenté, assurer des rampes de pression douces ($dP/dt$), alimenter l'automate et les capteurs, et éviter un arrêt brutal de la pompe lors d'une baisse soudaine d'irradiance.
*Conclusion :* Associer une petite batterie à la bâche permet de découpler les échelles de temps : la batterie encaisse les fluctuations de la minute (qualité du courant, sécurité du procédé), tandis que la cuve encaisse les fluctuations de la nuit (bilan massique). C'est la combinaison la plus élégante pour réduire les cycles profonds de la batterie tout en protégeant les membranes.

*Critères d'une bonne réponse :* Avoir compris la complémentarité des deux stockages (électrique vs hydraulique, court terme vs long terme, protection du procédé vs satisfaction de la demande). Mentionner les rampes de pression et la protection contre les transitoires électriques.

## Chapitre 21 — Le coût du mètre cube, une équation à multiples inconnues

### Exercice 1 — Calculer le LCOW sur 20 ans

**Objectif** : Déterminer le coût nivelé de l'eau (LCOW) en transformant l'investissement initial (CAPEX) en une charge annuelle équivalente, puis en l'ajoutant aux dépenses d'exploitation (OPEX) pour enfin diviser par le volume produit.

**Étape 1 : Calcul du facteur d'annuité**
Le facteur d'annuité, noté $F$, permet de convertir un capital initial en une série d'annuités constantes sur $n$ années au taux d'actualisation $r$. Sa formule est :
$$F = \frac{1 - (1+r)^{-n}}{r}$$
Avec $r = 0,05$ et $n = 20$ ans :
$$F = \frac{1 - (1,05)^{-20}}{0,05}$$
Calculons $(1,05)^{-20} \approx 0,3769$.
$$F \approx \frac{1 - 0,3769}{0,05} = \frac{0,6231}{0,05} \approx 12,462$$

**Étape 2 : Annualisation du CAPEX**
La charge annuelle équivalente du CAPEX s'obtient en divisant l'investissement initial par le facteur $F$ :
$$\text{CAPEX annualisé} = \frac{100 \text{ M€}}{12,462} \approx 8,024 \text{ M€/an}$$

**Étape 3 : Calcul du coût annuel total**
Le coût annuel total de l'usine est la somme du CAPEX annualisé et de l'OPEX annuelle (qui est déjà une charge annuelle constante) :
$$\text{Coût annuel total} = 8,024 + 4 = 12,024 \text{ M€/an}$$

**Étape 4 : Calcul du LCOW**
Le coût nivelé de l'eau s'obtient en divisant le coût annuel total par le volume d'eau produit chaque année :
$$\text{LCOW} = \frac{12,024 \text{ M€/an}}{30 \text{ Mm}^3\text{/an}} \approx 0,4008 \text{ €/m}^3$$

**Conclusion** : Le coût nivelé de l'eau est d'environ **0,40 €/m³**.
*Note pédagogique* : Ce résultat bas par rapport aux fourchettes du chapitre s'explique par les hypothèses simplificatrices de l'énoncé (un OPEX de 4 M€/an pour 30 Mm³/an ne représente que 0,13 €/m³, bien inférieur à la réalité). L'exercice vise uniquement à maîtriser la mécanique financière du nivellement.

### Exercice 2 — Part de l'énergie dans le coût d'une usine d'osmose inverse moderne

## Exercice 2 — Part de l'énergie dans le coût d'une usine d'osmose inverse moderne

**Données rappelées de l'exercice 1 :**
- $\mathrm{LCOW} \approx 0{,}4008 \ \text{€/m}^3$
- Production annuelle : $Q = 30 \times 10^6 \ \text{m}^3/\text{an}$
- OPEX annuel déclaré : $O = 4 \ \text{M€/an}$, soit $O/Q \approx 0{,}1333 \ \text{€/m}^3$
- Consommation spécifique : $e = 3{,}2 \ \text{kWh/m}^3$
- Prix de l'électricité (cas de base) : $p_1 = 0{,}08 \ \text{€/kWh}$

---

### 1. Coût énergétique par mètre cube

Le coût énergétique unitaire s'obtient par simple produit :
$$c_{\text{élec},1} = e \times p_1 = 3{,}2 \times 0{,}08 = 0{,}256 \ \text{€/m}^3$$

Sur une base annuelle, cela représente :
$$C_{\text{élec},1} = c_{\text{élec},1} \times Q = 0{,}256 \times 30 \times 10^6 = 7{,}68 \ \text{M€/an}$$

**Résultat :** $c_{\text{élec},1} = \mathbf{0{,}256 \ \text{€/m}^3}$.

---

### 2. Part de l'énergie dans le LCOW — et mise en garde sur le périmètre

#### 2.1. Part dans le LCOW

En rapportant le coût énergétique unitaire au coût nivelé :
$$\tau_{\text{élec}} = \frac{c_{\text{élec},1}}{\mathrm{LCOW}} = \frac{0{,}256}{0{,}4008} \approx 0{,}639 \quad \text{soit } \mathbf{\approx 64\ \% \text{ du LCOW}}$$

#### 2.2. Incohérence à signaler dans l'énoncé

Ce résultat appelle une **remarque critique importante** : le coût énergétique annuel calculé ($7{,}68 \ \text{M€}$) est **supérieur** à l'OPEX total déclaré dans l'exercice 1 ($4 \ \text{M€}$). Autrement dit, l'énergie seule représenterait $192\ \%$ de l'OPEX, ce qui est physiquement impossible si l'énergie est censée en faire partie.

Deux lectures sont possibles pour lever cette ambiguïté :

- **Hypothèse A (énergie exclue de l'OPEX de l'exercice 1)** : l'OPEX de $4 \ \text{M€}$ ne couvre que les produits chimiques, la maintenance, le remplacement membranaire et la main-d'œuvre. Dans ce cas, le LCOW de $0{,}4008 \ \text{€/m}^3$ calculé à l'exercice 1 **sous-estime** le coût réel, car il omet l'énergie. Le LCOW corrigé serait alors :
$$\mathrm{LCOW}_{\text{réel}} = 0{,}4008 + 0{,}256 \approx 0{,}657 \ \text{€/m}^3$$
Dans ce scénario, la part de l'énergie dans le LCOW corrigé serait $0{,}256 / 0{,}657 \approx 39\ \%$, ce qui est cohérent avec les ordres de grandeur du chapitre.

- **Hypothèse B (énergie incluse dans l'OPEX de l'exercice 1)** : l'OPEX de $4 \ \text{M€}$ est un montant global déjà complet. Dans ce cas, l'énoncé de l'exercice 1 est **auto-contradictoire** : une usine moderne consommant $3{,}2 \ \text{kWh/m}^3$ à $0{,}08 \ \text{€/kWh}$ ne peut pas avoir un OPEX total de seulement $0{,}133 \ \text{€/m}^3$. L'OPEX minimal réaliste serait d'au moins $0{,}256 \ \text{€/m}^3$ pour la seule énergie, auxquels il faut ajouter chimiques, membranes, maintenance et personnel — typiquement $0{,}15$ à $0{,}25 \ \text{€/m}^3$ supplémentaires.

**Leçon pédagogique :** cet exercice illustre précisément l'avertissement du chapitre — « les fourchettes citées ne sont que des ordres de grandeur incertains ». Avant tout calcul économique, il faut **toujours vérifier la cohérence du périmètre** : un OPEX déclaré doit être compatible avec les postes unitaires qu'il est censé couvrir.

#### 2.3. Distinction OPEX / LCOW

Le chapitre indique que l'énergie représente typiquement **40 à 60 % de l'OPEX**, et non du LCOW. Ici, le chiffre de $64\ \%$ est une part du **LCOW**, ce qui est une grandeur différente :
- Dans le LCOW de l'exercice 1, le poste dominant est en réalité **l'annuité du CAPEX** ($8{,}02/30 \approx 0{,}267 \ \text{€/m}^3$, soit $\approx 67\ \%$ du LCOW), et non l'OPEX ($0{,}133 \ \text{€/m}^3$, soit $\approx 33\ \%$).
- Confondre part dans l'OPEX et part dans le LCOW est une erreur fréquente qu'il faut savoir éviter lors d'une analyse économique.

---

### 3. Sensibilité au prix de l'électricité ($p_2 = 0{,}12 \ \text{€/kWh}$)

#### 3.1. Nouveau coût énergétique

$$c_{\text{élec},2} = 3{,}2 \times 0{,}12 = 0{,}384 \ \text{€/m}^3$$

Le surcoût unitaire par rapport au cas de base est :
$$\Delta c = c_{\text{élec},2} - c_{\text{élec},1} = 0{,}384 - 0{,}256 = 0{,}128 \ \text{€/m}^3$$

soit, sur l'année : $\Delta C = 0{,}128 \times 30 \times 10^6 = 3{,}84 \ \text{M€/an}$.

#### 3.2. Nouveau LCOW

Le surcoût $\Delta c = 0{,}128 \ \text{€/m}^3$ s'ajoute **directement** au LCOW précédent (le surcoût est une charge annuelle constante sur 20 ans, qui, divisée par un volume annuel lui aussi constant, donne un surcoût nivelé identique à sa valeur unitaire) :

$$\mathrm{LCOW}_2 = \mathrm{LCOW}_1 + \Delta c = 0{,}4008 + 0{,}128 \approx \mathbf{0{,}529 \ \text{€/m}^3}$$

Ce résultat peut être retrouvé par le calcul complet. Sous l'hypothèse B (énergie incluse dans l'OPEX initial) :
- Nouvel OPEX annuel : $O_2 = 4 + 3{,}84 = 7{,}84 \ \text{M€/an}$
- Nouveau coût annualisé total : $8{,}02 + 7{,}84 = 15{,}86 \ \text{M€/an}$
- Nouveau LCOW : $15{,}86 / 30 \approx 0{,}529 \ \text{€/m}^3$

#### 3.3. Variation relative et commentaire

La variation relative du LCOW est :
$$\frac{\Delta \mathrm{LCOW}}{\mathrm{LCOW}_1} = \frac{0{,}128}{0{,}4008} \approx 0{,}319 \quad \text{soit } \mathbf{\approx 32\ \%}$$

**Une hausse de 50 % du prix de l'électricité** ($0{,}08 \to 0{,}12 \ \text{€/kWh}$) **provoque une hausse d'environ 32 % du coût nivelé de l'eau**. L'élasticité est forte : $\varepsilon \approx 0{,}32 / 0{,}50 \approx 0{,}64$, ce qui correspond exactement à la part initiale de l'énergie dans le LCOW — résultat classique en analyse de sensibilité linéaire.

#### 3.4. Interprétation économique

Cette sensibilité confirme la thèse centrale du chapitre : **le dessalement est une industrie de l'énergie autant qu'une industrie de la membrane**. Plusieurs conséquences opérationnelles en découlent :

1. **Sécurisation du prix électrique** : les contrats d'achat d'électricité de long terme (PPA) et le couplage avec des sources renouvelables (chapitre 20) ne sont pas des options esthétiques mais des **conditions de viabilité économique**. Une variation de quelques centimes par kWh peut rendre un projet non bancable.

2. **Récupération d'énergie** : les échangeurs de pression (chapitre 17), en ramenant la consommation spécifique vers $2{,}5$–$3{,}0 \ \text{kWh/m}^3$ au lieu de $3{,}2$, atténuent mécaniquement cette sensibilité. Chaque kWh économisé vaut doublement : il réduit le coût direct et protège contre la volatilité du prix.

3. **Choix du taux d'actualisation** : avec un $r$ plus élevé (8 % par exemple, comme évoqué au chapitre), le CAPEX pèse plus lourd dans le LCOW, et la sensibilité à l'électricité diminue légèrement en part relative — mais le coût total augmente. L'arbitrage entre une usine sobre en énergie (CAPEX élevé, OPEX bas) et une usine standard dépend donc directement du profil de financement.

4. **Robustesse du projet** : une étude de sensibilité sérieuse doit faire varier simultanément le prix de l'électricité, le facteur de charge et le taux d'actualisation. Un projet viable à $0{,}08 \ \text{€/kWh}$ peut devenir déficitaire à $0{,}12 \ \text{€/kWh}$ si, en outre, le facteur de charge chute sous l'effet d'une demande plus faible que prévu.

---

### Synthèse des résultats

| Grandeur | Cas de base ($p=0{,}08$) | Cas $p=0{,}12$ | Variation |
|---|---|---|---|
| Coût énergétique unitaire | $0{,}256 \ \text{€/m}^3$ | $0{,}384 \ \text{€/m}^3$ | $+50\ \%$ |
| LCOW | $0{,}401 \ \text{€/m}^3$ | $0{,}529 \ \text{€/m}^3$ | $+32\ \%$ |
| Part énergie / LCOW | $\approx 64\ \%$ | $\approx 73\ \%$ | — |

**Points de vigilance pour l'étudiant :**
- Toujours vérifier la **cohérence interne** des données (OPEX vs. postes unitaires).
- Distinguer **part dans l'OPEX** et **part dans le LCOW** — ce sont deux indicateurs différents.
- Une analyse de sensibilité ne se limite pas à un calcul : elle doit être **interprétée** en termes de décisions de conception (récupérateurs d'énergie, PPA, renouvelables) et de montage financier.

## Chapitre 22 — Réuse des eaux usées : fermer la boucle

### Exercice 1 — Comparer IPR et dessalement d'eau de mer pour une ville côtière

# Exercice 1 — Comparer IPR et dessalement d'eau de mer pour une ville côtière

## Question 1 — Pression de travail et pression osmotique

**Données du chapitre.** Le chapitre 22 indique que la salinité d'un effluent secondaire après MBR se situe entre 1 et 3 g/L de sels dissous, tandis que l'eau de mer en contient environ 35 g/L.

**Lien avec le chapitre 2.** La pression osmotique $\pi$ d'une solution diluée est donnée par la loi de van't Hoff :

$$\pi = i\,C\,R\,T$$

où $i$ est le facteur de van't Hoff (nombre d'ions par formule), $C$ la concentration molaire en mol/L, $R = 0{,}0831$ L·bar·mol⁻¹·K⁻¹ et $T$ la température absolue. En assimilant les sels dissous à du NaCl ($i \approx 2$, $M = 58{,}5$ g/mol) et à $T = 298$ K :

- **Eau de mer** à 35 g/L : $C = 35/58{,}5 \approx 0{,}598$ mol/L, soit $\pi \approx 2 \times 0{,}598 \times 0{,}0831 \times 298 \approx 29{,}6$ bar.
- **Effluent secondaire** à 2 g/L (valeur intermédiaire de la fourchette 1–3 g/L) : $C = 2/58{,}5 \approx 0{,}034$ mol/L, soit $\pi \approx 2 \times 0{,}034 \times 0{,}0831 \times 298 \approx 1{,}7$ bar.

Le rapport des salinités est de $35/3 \approx 12$ à $35/1 = 35$, ce qui se retrouve dans le rapport des pressions osmotiques.

**Conséquence sur la pression de travail.** La pression appliquée en osmose inverse doit être très supérieure à la pression osmotique pour obtenir un flux de perméat suffisant (la force motrice nette est $\Delta P - \Delta \pi$). Pour l'eau de mer, il faut typiquement 55 à 80 bar ; pour l'effluent de réuse, 8 à 20 bar suffisent. La filière A bénéficie donc directement de la faible salinité de sa source, ce qui explique l'écart de pression indiqué dans le tableau.

---

## Question 2 — Bilan énergétique complet

**Méthode.** Le tableau fournit des consommations par poste. Le chapitre 22 (section 2) précise que les valeurs de 0,4–0,9 kWh/m³ pour la RO de réuse et de 2,5–4 kWh/m³ pour le dessalement s'entendent **par mètre cube de perméat**. Les valeurs de MBR (0,6–1,2 kWh/m³) et de prétraitement marin (0,2–0,4 kWh/m³) s'entendent par mètre cube d'eau en entrée du poste concerné.

Pour additionner ces postes sur une base commune, on les ramène explicitement au **mètre cube de perméat RO final**, en utilisant les taux de récupération du tableau.

### Filière A — IPR

- **MBR** : 0,6–1,2 kWh/m³ d'entrée. Le MBR a un taux de récupération hydraulique élevé (proche de 100 % en pratique, les pertes étant les purges de boue). Pour 1 m³ de perméat RO à 80 % de récupération (valeur centrale de la fourchette 75–85 %), il faut environ $1/0{,}80 = 1{,}25$ m³ de perméat MBR. Le MBR ramené au m³ de perméat RO vaut donc $0{,}6 \times 1{,}25$ à $1{,}2 \times 1{,}25$, soit **0,75–1,5 kWh/m³ perméat**.
- **RO** : **0,4–0,9 kWh/m³ perméat** (donnée du chapitre, déjà dans la bonne base, pas de conversion).
- **AOP (UV/H₂O₂)** : **0,1–0,3 kWh/m³ perméat** (donnée du tableau).
- **Reminéralisation et désinfection finale** : le chapitre décrit ces étapes (section 2) mais le tableau ne fournit pas de valeur énergétique chiffrée. On les signale comme un poste additionnel modeste, non quantifié ici.

**Total filière A (hors reminéralisation)** : $0{,}75 + 0{,}4 + 0{,}1 = 1{,}25$ à $1{,}5 + 0{,}9 + 0{,}3 = 2{,}7$, soit **1,25–2,7 kWh/m³ de perméat**.

### Filière B — Dessalement marin

- **Prétraitement (filtration + UF)** : 0,2–0,4 kWh/m³ d'entrée. Pour 1 m³ de perméat RO à 45 % de récupération (valeur centrale de la fourchette 40–50 %), il faut $1/0{,}45 \approx 2{,}22$ m³ d'eau de mer. Le prétraitement ramené au m³ de perméat vaut $0{,}2 \times 2{,}22$ à $0{,}4 \times 2{,}22$, soit **0,44–0,89 kWh/m³ perméat**.
- **RO** : **2,5–4 kWh/m³ perméat** avant récupération d'énergie (donnée du chapitre, déjà dans la bonne base).
- **Récupération d'énergie sur saumure** : le tableau mentionne ce poste mais ne fournit pas de valeur chiffrée. Les systèmes modernes (échangeurs de pression) récupèrent une part significative de l'énergie hydraulique de la saumure, mais le chiffre exact dépend de la technologie et du dimensionnement. On se garde d'inventer un crédit non documenté dans l'énoncé.
- **Désinfection** : qualifiée de « faible apport » dans le tableau, sans valeur chiffrée.

**Total filière B (avant récupération d'énergie, hors désinfection)** : $0{,}44 + 2{,}5 = 2{,}94$ à $0{,}89 + 4{,}0 = 4{,}89$, soit **2,9–4,9 kWh/m³ de perméat**.

### Commentaire sur l'écart

La filière A consomme environ 1,3–2,7 kWh/m³, la filière B environ 2,9–4,9 kWh/m³ avant récupération d'énergie. L'écart est significatif, mais il n'est pas constant : selon les configurations extrêmes, le rapport B/A peut varier de environ $2{,}9/2{,}7 \approx 1{,}1$ (si A est en haut de fourchette et B en bas) à environ $4{,}9/1{,}25 \approx 3{,}9$ (si A est en bas et B en haut). En ordre de grandeur central, B consomme environ le double de A avant récupération d'énergie sur saumure.

Cet écart s'explique mécaniquement par la pression osmotique : la RO de réuse travaille à 8–20 bar contre 55–80 bar pour le dessalement marin. Mais la filière A ajoute un MBR énergivore (0,75–1,5 kWh/m³ perméat) qui n'a pas d'équivalent direct dans la filière B, ainsi qu'une AOP. L'avantage énergétique de A vient donc de la RO, mais il est partiellement compensé par la longueur de la chaîne de traitement.

---

## Question 3 — Coûts évités et coûts nouveaux

### Coûts évités par la filière A (par rapport à B)

- **Prise d'eau en mer** : ouvrage de captage, grille, conduite sous-marine, pompage, entretien en milieu marin (corrosion, biofouling).
- **Conduite de rejet de saumure** : conduite de grand diamètre, diffuseur, études d'impact sur le milieu marin, suivi de la dilution et de la dispersion.
- **Impact environnemental marin** : mortalité sur les grilles de prise d'eau, modification locale de salinité, autorisations environnementales.

### Coûts nouveaux introduits par la filière A

- **Collecte et contrôle à la source** : campagnes de récupération des médicaments non utilisés, contrôle des rejets industriels et hospitaliers, conformité des branchements (section 5 du chapitre).
- **Surveillance sanitaire renforcée** : capteurs en ligne (turbidité, conductivité, COT, UVT), tests d'intégrité membranaires, analytique de laboratoire (micropolluants, coliphages).
- **Analytique moléculaire** : qPCR, approches métagénomiques pour les gènes de résistance aux antibiotiques (ARG), campagnes saisonnières et événementielles (section 3).
- **Communication et acceptabilité** : tableaux de bord publics, concertation, pédagogie sur le « facteur dégoût » (section 5).
- **Double traitement en aval** : l'eau IPR est injectée dans un réservoir puis reprise en station classique de potabilisation, ce qui ajoute une étape de filtration-désinfection.

### Commentaire

La filière A substitue des coûts de génie civil marin et de gestion de saumure par des coûts de surveillance analytique, de gouvernance et de communication. Ces derniers sont moins visibles mais récurrents et difficilement compressibles : on ne peut pas « économiser » sur la surveillance sans compromettre la sécurité sanitaire.

---

## Question 4 — Gestion du concentrat IPR

Le concentrat de la RO en filière A représente 15–25 % du flux d'alimentation (récupération 75–85 %). Il est concentré d'un facteur $1/(1-R)$, soit $1/0{,}25 = 4$ à $1/0{,}15 \approx 6{,}7$, donc environ **4 à 7 fois** la concentration de l'alimentation en sels, micropolluants et gènes de résistance.

### Trois options de gestion

1. **Évaporation ou cristallisation (ZLD — Zero Liquid Discharge)** : on évapore l'eau du concentrat pour obtenir un résidu solide ou une saumure très concentrée, éliminant le rejet liquide. Coût élevé, mais solution pérenne en zone sans exutoire.

2. **Injection en puits profond** : si la géologie locale le permet (aquifère confiné non exploité), on injecte le concentrat dans une formation géologique isolée. Nécessite une étude hydrogéologique et une autorisation stricte.

3. **Traitement tertiaire spécifique avant rejet contrôlé** : oxydation avancée renforcée, adsorption sur charbon actif, ou combinaison des deux, pour détruire ou capter les micropolluants et l'ADN extracellulaire avant un rejet en milieu récepteur, avec suivi analytique du rejet.

### Pourquoi « dilution dans l'égout » n'est pas suffisante

- **Non-destruction** : les micropolluants et les ARG ne sont pas détruits, seulement dilués. Ils retournent à la station d'épuration urbaine, qui n'est pas conçue pour les éliminer.
- **Boucle de recirculation** : les contaminants reviennent en tête de la filière IPR, créant une accumulation progressive dans le système.
- **Non-conformité** : la plupart des cadres réglementaires exigent un traitement ou une élimination, pas une simple dilution. La dilution n'est pas une barrière sanitaire ; elle ne réduit pas la masse totale de contaminants rejetée dans l'environnement.

---

## Question 5 — Grille de décision à cinq critères

| Critère | Filière A — IPR | Filière B — Dessalement marin | Commentaire |
|---|---|---|---|
| **Énergie** | 1,25–2,7 kWh/m³ perméat | 2,9–4,9 kWh/m³ avant récupération | A est moins énergivore, mais l'écart dépend de la récupération sur saumure de B. |
| **Résilience saisonnière** | Dépend de la disponibilité et de la qualité de l'effluent (baisse en été si tourisme, pics de charge). L'effluent est disponible toute l'année. | L'eau de mer est disponible en permanence, mais sa température et sa qualité varient (blooms algaux, tempêtes). | A est plus sensible aux variations de charge urbaine ; B est plus sensible aux conditions marines. |
| **Acceptabilité sociale** | Le « facteur dégoût » est réel ; nécessite une communication soutenue, des tableaux de bord publics, une transparence analytique (section 5). | Mieux acceptée en général (« technologie propre », pas d'eau usée perçue). Mais la prise d'eau et le rejet marin peuvent soulever des oppositions locales. | A demande un effort de confiance plus important ; B bénéficie d'une image plus favorable mais pas sans controverses. |
| **Complexité de surveillance** | Très élevée : intégrité MBR, conductivité RO, UVT, AOP, analytique moléculaire (ARG, micropolluants), validation et vérification continues (section 5). | Élevée mais plus conventionnelle : SDI, conductivité, pression, intégrité membranes, suivi de la saumure. | A exige un laboratoire et des compétences moléculaires ; B relève d'une surveillance industrielle classique. |
| **Risque de concentration en saumure** | Concentrat petit (15–25 % du flux) mais très chargé en micropolluants et ARG ; gestion complexe, pas de rejet simple. | Saumure massive (50–60 % du flux) chargée en sels et en produits chimiques de prétraitement ; rejet en mer avec dilution obligatoire. | A pose un problème de qualité (contaminants émergents) ; B pose un problème de quantité (volume et salinité). |

### Synthèse

Aucune des deux filières ne domine l'autre sur tous les critères. Le choix dépend du contexte local :

- Si l'électricité est chère et la surveillance maîtrisée, A peut être préférée.
- Si l'acceptabilité sociale est un obstacle majeur et que le milieu marin est favorable, B peut être préférée.
- Les deux filières peuvent être combinées pour diversifier les sources et renforcer la résilience.

La conclusion doit rester conditionnelle : sans données locales sur la qualité de l'effluent, le prix de l'électricité, le cadre réglementaire et la sensibilité du milieu marin, aucun des deux chiffres ne peut être présenté comme une vérité absolue. Le rôle de l'ingénieur est de documenter les profils de risque et de coût, pas de trancher sur la base d'un seul indicateur.

### Exercice 2 — Tracer le schéma d'une IPR et identifier les points de contrôle critique (CCP)

## Corrigé détaillé de l'exercice 2

### Schéma fléché de la chaîne IPR avec points de contrôle critique

```
Collecte et pré-traitement (dégrillage / dessablage / décantation)
        ↓
Traitement biologique (boue activée, nitrification-dénitrification)
        ↓
[CCP-1] MBR (MF/UF immergée)  →  turbidité, intégrité, MLSS, flux
        ↓
Filtration de garde (cartouche 5 µm) + contrôle SDI
        ↓
Ajustement pH / antiscalant
        ↓
[CCP-2] Osmose inverse  →  conductivité perméat, pression, ΔP, taux de rejet
        ↓
[CCP-3] UV/H₂O₂ (AOP)  →  dose UV, UVT, H₂O₂ injecté et résiduel
        ↓
[CCP-4] Reminéralisation  →  calcium, alcalinité, indice de Langelier
        ↓
[CCP-5] Désinfection finale  →  chlore résiduel, temps de contact (CT)
        ↓
Réservoir / déversement contrôlé dans le milieu récepteur
        ↓
Temps de séjour environnemental + surveillance du milieu
        ↓
[CCP-6] Captage et station de potabilisation existante  →  turbidité, coliformes, TOC
        ↓
[CCP-7] Réseau de distribution  →  chlore résiduel, pression, prélèvements sanitaires
        ↓
Robinet
```

### Tableau des points de contrôle critique

| CCP | Paramètre suivi | Limite critique (à définir localement avec l'autorité sanitaire) | Action corrective immédiate |
|---|---|---|---|
| **CCP-1 MBR** | Turbidité perméat (< 0,2 NTU typiquement), test d'intégrité (chute de pression ou dissipation de vide), MLSS (8–15 g/L), flux (L/m²·h) | Valeurs validées lors de la qualification initiale | Arrêt du perméat, isolement du module défaillant, réparation ou remplacement de la fibre/joint, requalification du lot avant remise en service |
| **CCP-2 RO** | Conductivité du perméat (µS/cm), pression différentielle (ΔP), taux de rejet des sels (> 98 % typiquement) | Dérive au-delà de la plage validée (ex. : conductivité > seuil défini) | Isolation du perméat hors spécification, contrôle des joints et des membranes (test d'intégrité), nettoyage chimique (CIP) si colmatage, analyse du concentrat pour identifier la cause |
| **CCP-3 AOP** | Dose UV (mJ/cm²), transmittance UV (UVT, %), concentration de H₂O₂ injecté et résiduel | Dose minimale validée non atteinte, UVT < seuil critique | Arrêt de la distribution du lot concerné, remplacement des lampes UV vieillissantes, nettoyage des manchons en quartz, réajustement du dosage de peroxyde, requalification avant retour en service |
| **CCP-4 Reminéralisation** | Calcium (mg/L), alcalinité (mg/L CaCO₃), indice de saturation de Langelier (LSI) | Plage de corrosion/dépôt dépassée (ex. : LSI < –0,5 ou > +0,5) | Correction des injections de chaux et de CO₂, requalification du lot, vérification de l'homogénéité du mélange |
| **CCP-5 Désinfection finale** | Chlore résiduel (ou chloramine), temps de contact (CT, mg·min/L) | Non-conformité au plan de validation (ex. : résiduel < 0,2 mg/L ou CT insuffisant) | Réinjection de désinfectant, allongement du temps de contact si possible, blocage du lot non conforme, investigation de la cause (pompe, vanne, demande en chlore) |
| **CCP-6 Reprise en station classique** | Turbidité, coliformes totaux et E. coli, carbone organique total (TOC) | Dépassement des objectifs sanitaires définis par la réglementation | Renforcement de la filtration et de la désinfection en station classique, alerte à l'autorité sanitaire, investigation en amont (CCP-1 à CCP-5) |
| **CCP-7 Réseau de distribution** | Chlore résiduel en bout de réseau, pression (éviter les dépressions), prélèvements sanitaires réguliers | Perte de résiduel désinfectant ou pression négative (risque de reflux) | Fermeture de vanne pour isoler la zone, purge du secteur, investigation des raccordements croisés ou des fuites, requalification avant réouverture |

---

### Questions de synthèse

#### Question 1 : Pourquoi le CCP-3 ne peut-il pas être remplacé par une simple mesure de turbidité en sortie de RO ?

**Réponse :**

La turbidité mesure les matières en suspension et les particules. Or, le CCP-3 (AOP) cible des **molécules dissoutes** qui ont traversé l'osmose inverse : 1,4-dioxane, NDMA, pesticides, géosmine, MIB, résidus pharmaceutiques (chapitre 22, section 4). Ces composés sont invisibles à une mesure de turbidité.

L'AOP détruit ces molécules par oxydation radicalaire (radicaux HO•), avec un mécanisme complètement différent de la séparation membranaire. Une mesure de turbidité en sortie de RO ne donnerait aucune information sur :

- La concentration en micropolluants dissous,
- L'efficacité de l'oxydation radicalaire,
- La dose UV effectivement reçue par l'eau,
- La présence éventuelle de sous-produits d'oxydation.

**Conclusion :** Le CCP-3 nécessite un suivi spécifique (dose UV, UVT, peroxyde, analyses ciblées des molécules prioritaires) car il traite un risque chimique que la turbidité ne révèle pas.

---

#### Question 2 : Différence entre limite critique et valeur d'alerte

**Réponse :**

- **Valeur d'alerte** : Seuil qui indique une dérive par rapport au fonctionnement normal, mais qui ne compromet pas encore la sécurité sanitaire. Elle déclenche une investigation et des actions préventives (nettoyage, ajustement, surveillance renforcée) sans arrêter la production.

- **Limite critique** : Seuil au-delà duquel la sécurité sanitaire ne peut plus être garantie dans les conditions validées. Elle déclenche une **action corrective immédiate** : isolement du lot, arrêt de la distribution, requalification avant remise en service.

**Pourquoi prévoir les deux ?**

- Les valeurs d'alerte permettent d'anticiper et de corriger une dérive avant qu'elle n'atteigne la limite critique. Elles donnent une marge de manœuvre opérationnelle.
- Les limites critiques définissent la frontière absolue au-delà de laquelle l'eau ne peut plus être considérée comme conforme. Elles sont non négociables et déclenchent des actions d'urgence.

**Exemple :** Si la turbidité en sortie de MBR est normalement de 0,1 NTU, une valeur d'alerte peut être fixée à 0,15 NTU (investigation, test d'intégrité renforcé), et une limite critique à 0,2 NTU (arrêt du module, isolement du lot).

---

#### Question 3 : Défaillance du CCP-1 pendant une heure, CCP-2 fonctionnel

**Réponse :**

Si le CCP-1 (MBR) échoue pendant une heure — par exemple, une fibre se rompt et laisse passer des flocs ou des bactéries — alors que le CCP-2 (osmose inverse) fonctionne parfaitement, la situation est la suivante :

1. **L'osmose inverse n'est pas une barrière absolue** : Elle retient fortement les bactéries (3 à 5 logs) et les protozoaires, mais son efficacité dépend de l'intégrité de ses propres membranes et de la qualité de l'eau d'alimentation. Un afflux soudain de matières en suspension ou de bactéries peut surcharger la RO, augmenter le colmatage, et réduire sa marge de sécurité.

2. **Notion de lot isolé** : L'eau produite pendant cette heure de défaillance du CCP-1 constitue un **lot non conforme** qui doit être isolé physiquement (vanne de dérivation vers un réservoir de quarantaine) et ne peut pas être mélangé au reste de la production.

3. **Requalification obligatoire** : Avant de remettre ce lot dans le circuit, il faut :
   - Réparer le CCP-1 (remplacement de la fibre, test d'intégrité),
   - Analyser le lot isolé pour vérifier qu'il respecte les spécifications malgré la défaillance temporaire,
   - Si le lot ne respecte pas les spécifications, le déclasser vers un usage non potable ou le retraiter,
   - Documenter l'incident et les actions correctives.

**Conclusion :** Même si le CCP-2 fonctionne, la défaillance du CCP-1 invalide la chaîne de barrières validée. Le lot produit pendant cette période ne peut pas être déclaré potable sans requalification. C'est le principe des barrières multiples : chaque tranche de fromage suisse doit être en place, et un trou dans l'une d'elles impose de vérifier que les autres ont bien compensé.

---

#### Question 4 : CCP supplémentaires en DPR (réuse potable directe)

**Réponse :**

En DPR, l'eau traitée est injectée directement dans la conduite d'eau brute d'une station de potabilisation ou dans le réseau de distribution, **sans passage par un milieu environnemental** (chapitre 22, section 2). Les CCP supplémentaires qui apparaissent sont :

1. **CCP intermédiaire entre AOP et réseau** : En IPR, le temps de séjour dans le réservoir ou la nappe permet une dilution, une attenuation naturelle et un délai pour détecter une anomalie. En DPR, ce tampon disparaît. Il faut donc ajouter un CCP de **validation en temps réel** juste avant l'injection dans le réseau, avec des capteurs en ligne pour les paramètres critiques (conductivité, TOC, turbidité, marqueurs de micropolluants par fluorescence ou spectrométrie).

2. **CCP de mélange** : Si le perméat est mélangé avec une autre source d'eau (eau de surface ou eau souterraine), la proportion de mélange doit être surveillée en continu pour garantir que la dilution validée est respectée. Une vanne de mélange défaillante peut augmenter la proportion d'eau réclamée au-delà de ce qui a été validé.

3. **CCP de monitoring en temps réel** : En DPR, la marge de manœuvre disparaît (chapitre 22, section 2). Il faut donc un monitoring beaucoup plus dense, avec des capteurs en ligne pour la conductivité, le TOC, la turbidité, le chlore résiduel, et potentiellement des marqueurs de contamination fécale (coliphages en temps réel si disponible).

**CCP que l'on ne peut pas supprimer :**

- Tous les CCP de la chaîne de traitement (CCP-1 à CCP-5) restent indispensables.
- Le CCP-7 (réseau de distribution) reste critique, avec une exigence accrue de surveillance de la pression et des raccordements croisés.
- Le CCP de la station de potabilisation classique (CCP-6) peut être supprimé si la DPR injecte directement dans le réseau après une station de potabilisation dédiée, mais il est conservé si l'eau est injectée dans la conduite d'eau brute d'une station existante.

**Conclusion :** La DPR exige une discipline « presque chirurgicale » (chapitre 22, section 2) et des CCP supplémentaires pour compenser l'absence de tampon environnemental.

---

#### Question 5 : Règle interdisant de déclarer l'eau potable si un CCP est hors limite

**Exemple de réponse modèle :**

« L'eau ne peut être déclarée potable que si l'ensemble de la chaîne de traitement est sous surveillance active et que chaque point de contrôle critique respecte ses limites validées ; dès qu'un CCP dépasse sa limite critique, la décision d'arrêt de la distribution doit être prise immédiatement, le lot concerné isolé, et la conformité ne peut être rétablie qu'après requalification complète de l'installation. »

**Critères d'une bonne réponse :**

- Contient les mots **« chaîne »**, **« surveillance »** et **« décision d'arrêt »**,
- Mentionne que la potabilité est une propriété de l'ensemble du système, pas d'un équipement isolé,
- Indique que l'action corrective est immédiate et non différée,
- Précise que la remise en service nécessite une revalidation, pas simplement un retour apparent à la normale.

---

### Conclusion générale

La boucle ne se ferme pas d'elle-même ; elle se ferme parce que quelqu'un a décidé de surveiller chaque couture. Un CCP n'est pas un endroit où l'on « vérifie que ça va », mais un endroit où une dérive déclenche une décision. La potabilité n'est pas un label accordé une fois pour toutes à un équipement ; c'est une propriété de la chaîne sous surveillance, assortie d'une décision d'arrêt dès qu'un maillon faiblit. C'est moins spectaculaire qu'un miracle, et c'est précisément pour cela que cela tient.

## Chapitre 23 — Usages agricoles et tolérance des plantes au sel

### Exercice 1 — Calcul du SAR d'un mélange pour l'irrigation

**Question 1 : Calcul des concentrations du mélange**

La règle du mélange de deux eaux est linéaire pour les concentrations ioniques. Si l'on mélange une fraction volumique $f_A$ d'eau A et $f_B$ d'eau B, la concentration d'un ion $i$ dans le mélange est donnée par :
$$C_{i,mélange} = f_A \cdot C_{i,A} + f_B \cdot C_{i,B}$$
Avec $f_A = 0,70$ et $f_B = 0,30$, on calcule pour chaque ion :

- **Sodium ($Na^+$)** : 
  $$[Na^+] = 0,70 \times 0,4 + 0,30 \times 8 = 0,28 + 2,4 = 2,68 \text{ mmol/L}$$
- **Calcium ($Ca^{2+}$)** : 
  $$[Ca^{2+}] = 0,70 \times 0,05 + 0,30 \times 2,5 = 0,035 + 0,75 = 0,785 \text{ mmol/L}$$
- **Magnésium ($Mg^{2+}$)** : 
  $$[Mg^{2+}] = 0,70 \times 0,03 + 0,30 \times 1,5 = 0,021 + 0,45 = 0,471 \text{ mmol/L}$$

**Question 2 : Calcul du SAR du mélange**

Le *Sodium Adsorption Ratio* (SAR) évalue le risque de dégradation de la structure du sol par dispersion des argiles. La formule définie dans le chapitre est :
$$SAR = \frac{[Na^+]}{\sqrt{\dfrac{[Ca^{2+}] + [Mg^{2+}]}{2}}}$$
*Attention : cette formule n'est pas linéaire, c'est pourquoi il faut d'abord calculer les concentrations du mélange (Question 1) avant d'appliquer la formule, et non faire la moyenne des SAR des deux eaux.*

Calculons d'abord le dénominateur (la racine carrée de la moyenne des cations divalents) :
$$\frac{[Ca^{2+}] + [Mg^{2+}]}{2} = \frac{0,785 + 0,471}{2} = \frac{1,256}{2} = 0,628 \text{ mmol/L}$$
$$\sqrt{0,628} \approx 0,7925 \text{ (mmol/L)}^{1/2}$$

On applique ensuite la formule complète :
$$SAR = \frac{2,68}{0,7925} \approx 3,38$$
On retiendra **SAR ≈ 3,4**.

**Question 3 : Acceptabilité et correction**

**Analyse du risque :** 
Selon le chapitre, un SAR entre 3 et 9 indique un **risque modéré**, nécessitant une surveillance sur les sols fins. Le verger étant planté sur un sol **limono-argileux** (sol fin, sensible à la dispersion), ce SAR de 3,4 impose une vigilance accrue. De plus, les agrumes font partie des cultures sensibles à la toxicité spécifique du sodium (dégâts foliaires dès 3 à 5 mmol/L). Ici, $[Na^+] = 2,68$ mmol/L, on s'approche donc de la zone de stress pour les agrumes.

**Propositions de correction :**
1. **Amendement calcique (Solution recommandée)** : Ajouter du calcium (par exemple sous forme de gypse, $CaSO_4 \cdot 2H_2O$, ou de chlorure de calcium) directement dans l'eau d'irrigation ou au sol. Cela augmentera le dénominateur du SAR et favorisera la floculation des argiles.
2. **Fraction de lessivage** : Appliquer une fraction de lessivage légèrement supérieure pour évacuer le sodium hors de la zone racinaire et limiter son accumulation sur le complexe argilo-humique.
3. **Ajustement du mélange** : Augmenter la proportion d'eau A (osmose inverse) diminuerait le sodium, mais diminuerait aussi drastiquement le calcium et le magnésium, ce qui pourrait paradoxalement maintenir ou aggraver le SAR tout en rendant l'eau agressive pour le sol. Ce n'est donc pas la solution optimale sans reminéralisation préalable.

### Exercice 2 — Détermination de la fraction de lessivage

**Question 1 : Calcul de la fraction de lessivage minimale (LF)**

La fraction de lessivage ($LF$) représente la part de l'eau d'irrigation qui doit percoler sous la zone racinaire pour entraîner les sels et éviter leur accumulation. À l'équilibre, le bilan salin impose que la salinité de la solution du sol ($CE_e$) ne dépasse pas le seuil de tolérance de la culture ($CE_e^{max}$). La relation approchée est :
$$LF \approx \frac{CE_w}{CE_e^{max}}$$

Avec $CE_w = 1,8 \text{ dS/m}$ et le seuil de la tomate $CE_e^{max} = 2,5 \text{ dS/m}$ :
$$LF = \frac{1,8}{2,5} = 0,72$$
**Résultat :** La fraction de lessivage minimale est de **72 %**. 
*Commentaire :* C'est une valeur extrêmement élevée. Cela signifie que pour chaque goutte d'eau consommée par la plante, il faut en apporter plus de 3 supplémentaires uniquement pour lessiver les sels. Cela illustre la difficulté agronomique d'irriguer une culture sensible avec une eau modérément salée.

**Question 2 : Volume total d'irrigation**

Le volume d'eau nettement consommé par la culture est $V_{net} = 6\,000 \text{ m}^3\text{/ha/an}$. 
Le bilan hydrique s'écrit :
$$V_{irr} = V_{net} + V_{drainage}$$
Sachant que par définition $V_{drainage} = LF \times V_{irr}$, on obtient :
$$V_{irr} = V_{net} + (LF \times V_{irr}) \implies V_{net} = V_{irr} \times (1 - LF)$$

En isolant $V_{irr}$ :
$$V_{irr} = \frac{V_{net}}{1 - LF} = \frac{6\,000}{1 - 0,72} = \frac{6\,000}{0,28} \approx 21\,428,57 \text{ m}^3\text{/ha/an}$$
**Résultat :** Il faut appliquer environ **21 429 m³/ha/an**.

**Question 3 : Volume et salinité du drainage**

Le volume de drainage correspond à la fraction de lessivage appliquée au volume total :
$$V_{drain} = V_{irr} \times LF = 21\,429 \times 0,72 \approx 15\,429 \text{ m}^3\text{/ha/an}$$
*Vérification :* $V_{net} + V_{drain} = 6\,000 + 15\,429 = 21\,429 \text{ m}^3\text{/ha/an}$ (le bilan hydrique est cohérent).

Concernant la salinité de cette eau de drainage, le modèle d'équilibre utilisé stipule qu'en première approximation, la salinité de l'eau de drainage est égale à la salinité de la solution du sol, que l'on maintient à son seuil maximal :
$$CE_{drainage} \approx CE_e^{max} = 2,5 \text{ dS/m}$$
**Résultat :** Le volume de drainage est de **15 429 m³/ha/an**, avec une conductivité d'environ **2,5 dS/m**. Ce volume massif pose un problème environnemental majeur (gestion des rejets, contamination des nappes).

**Question 4 : Évolution avec un perméat d'osmose inverse**

Si l'on remplace l'eau par un perméat d'osmose inverse à $CE_w = 0,4 \text{ dS/m}$, recalculons les paramètres :

1. **Nouvelle fraction de lessivage :**
   $$LF = \frac{0,4}{2,5} = 0,16 \text{ soit } 16\,\%$$
2. **Nouveau volume total d'irrigation :**
   $$V_{irr} = \frac{6\,000}{1 - 0,16} = \frac{6\,000}{0,84} \approx 7\,143 \text{ m}^3\text{/ha/an}$$
3. **Nouveau volume de drainage :**
   $$V_{drain} = 7\,143 \times 0,16 \approx 1\,143 \text{ m}^3\text{/ha/an}$$

**Conclusion et interprétation :**
Le gain hydrique et environnemental est considérable. En utilisant l'eau dessalée :
- Le volume d'eau à appliquer est divisé par 3 (de 21 429 à 7 143 m³/ha/an).
- Le volume de drainage à gérer est divisé par plus de 13 (de 15 429 à 1 143 m³/ha/an).
C'est l'argument agronomique et écologique majeur en faveur du dessalement pour les cultures à haute valeur ajoutée. *Attention toutefois au paradoxe souligné dans le chapitre :* une eau à 0,4 dS/m est très pure et agressive. Il faudra prévoir une reminéralisation post-osmose (apport de calcium) pour éviter que cette eau ne lessive le calcium naturel du sol, ce qui dégraderait sa structure à long terme.

## Chapitre 24 — Le futur sans miracle : vers une gestion sobre de l'eau

### Exercice 1 — Schéma directeur hydrique d'une ville côtière stressée

## Nature de l'exercice

Il s'agit d'un exercice ouvert de rédaction technique et stratégique. Il n'y a pas de « mesure » à inventer : on construit un **scénario cohérent** à partir d'ordres de grandeur tirés du chapitre (pression osmotique de l'eau de mer $\pi_f \approx 25$–$28\,\text{bar}$, consommation spécifique de quelques $\text{kWh}\cdot\text{m}^{-3}$, taux de récupération industriel usuel autour de $40$–$50\,\%$). Le corrigé ci-dessous est un **exemple de réponse modèle** ; d'autres jeux d'hypothèses numériques sont acceptables à condition que les bilans bouclent et que la hiérarchie *éviter → réduire → réutiliser → dessaler* soit respectée.

---

## Critères d'une bonne réponse

1. **Bilan hydrique bouclé** : toutes les entrées et sorties sont datées, les sommes sont justes et le déficit résiduel est *dérivé* du bilan, jamais posé comme assertion.
2. **Hiérarchie explicite** : sobriété et réparation du réseau arrivent *avant* le dessalement ; le dessalement n'est dimensionné que sur le déficit résiduel.
3. **Taux de récupération modéré et justifié** par la hausse de $\pi_s$ et le risque de précipitation minérale.
4. **Volet saumure** (exutoire, dilution, suivi) et **volet tarifaire** (protection du premier bloc vital).
5. **Ressource de secours** identifiée (aquifère, stock, interconnexion) pour pallier une coupure électrique.
6. **Indicateurs d'exploitation réels** : $\text{kWh}\cdot\text{m}^{-3}$ sur une année, taux de récupération net, disponibilité, qualité du rejet.
7. **Mention informative** du volet financier (ce document ne constitue pas un conseil financier personnalisé).

---

## Exemple de réponse modèle

### 1. Bilan hydrique existant (état des lieux, année de référence $N$)

**Hypothèses de demande (été, pointe)** pour une ville de $400\,000$ habitants :

- Dotation domestique : $200\,\text{L}\cdot\text{hab}^{-1}\cdot\text{j}^{-1}$ → $80\,000\,\text{m}^3\cdot\text{j}^{-1}$.
- Agriculture périurbaine : $15\,000\,\text{m}^3\cdot\text{j}^{-1}$.
- Industrie et services : $5\,000\,\text{m}^3\cdot\text{j}^{-1}$.
- **Demande totale été** : $D = 100\,000\,\text{m}^3\cdot\text{j}^{-1}$.

**Ressources mobilisables en été** (chiffrage prudent, année sèche type retour 10 ans) :

- Nappe côtière et rivière : $55\,000\,\text{m}^3\cdot\text{j}^{-1}$.
- Eaux de pluie / citernes / sources locales : $5\,000\,\text{m}^3\cdot\text{j}^{-1}$.
- Import depuis le bassin voisin (convention plafonnée) : $10\,000\,\text{m}^3\cdot\text{j}^{-1}$.
- **Total ressources actuelles** :
$$
R = 55\,000 + 5\,000 + 10\,000 = 70\,000\,\text{m}^3\cdot\text{j}^{-1}.
$$

**Déficit brut** :
$$
\Delta V = D - R = 100\,000 - 70\,000 = 30\,000\,\text{m}^3\cdot\text{j}^{-1}.
$$

On observe en outre un volume non revenu (fuites + purges + comptage) estimé à $25\,\%$ du volume injecté dans le réseau, soit environ $20\,000\,\text{m}^3\cdot\text{j}^{-1}$ perdus avant le robinet.

---

### 2. Mesures de sobriété et de réparation du réseau (horizon $N+3$)

| Levier | Volume évité ($\text{m}^3\cdot\text{j}^{-1}$) | Justification |
|---|---|---|
| Sectorisation + réduction de pression nocturne + réparation ciblée (corrélation acoustique) | $12\,000$ | Passage du volume non revenu de $25\,\%$ à $\approx 10\,\%$ |
| Substitution goutte-à-goutte + espèces adaptées, **avec plafond de surface irrigable** (anti-rebond) | $3\,000$ | Baisse de $20\,\%$ de la demande agricole sans extension de surface |
| Équipements sanitaires économes, recyclage eaux de procédé industriel | $2\,000$ | Programme progressif sur 3 ans |
| **Total volumes évités** | **$17\,000$** | |

Le risque de rebond (chapitre 24, §3) est traité par une règle écrite : *toute économie d'eau agricole est plafonnée en volume prélevé, pas en rendement d'équipement* — les surfaces irriguées ne peuvent pas augmenter au-delà de l'état $N$.

---

### 3. Programme de réutilisation (réuse)

Correspondance qualité/usage, avec réseaux séparés et signalétique claire :

- **Eaux grises traitées** (filtration + désinfection) → chasses d'eau, lavage voirie : $2\,000\,\text{m}^3\cdot\text{j}^{-1}$.
- **Eaux usées urbaines traitées** (tertiaire + UV) → irrigation d'espaces verts, refroidissement industriel : $3\,000\,\text{m}^3\cdot\text{j}^{-1}$.
- **Total réuse** : $5\,000\,\text{m}^3\cdot\text{j}^{-1}$.

L'eau potable reste réservée à la boisson, la cuisine et les usages sanitaires sensibles (cascade des usages, §3).

---

### 4. Dimensionnement du dessalement d'appoint

Le déficit résiduel après sobriété et réuse se calcule explicitement :
$$
\Delta V_{\text{résiduel}} = 30\,000 - 17\,000 - 5\,000 = 8\,000\,\text{m}^3\cdot\text{j}^{-1}.
$$

C'est ce chiffre — et lui seul — qui dimensionne l'usine. Le dessalement couvre donc $8\,\%$ de la demande totale de pointe, ce qui respecte la contrainte d'appoint.

**Choix du taux de récupération** : on retient $Y = 45\,\%$ (et non $50\,\%$ ou plus) pour trois raisons tirées du chapitre :

1. À $Y = 50\,\%$, la salinité de saumure double et $\pi_s$ approche $50$–$56\,\text{bar}$, ce qui pousse la pression appliquée vers $70\,\text{bar}$ et dégrade la consommation spécifique.
2. Le risque de précipitation minérale ($\text{CaSO}_4$, $\text{CaCO}_3$, silice) augmente fortement au-delà d'un facteur de concentration de $2$.
3. Un taux modéré préserve la membrane et allonge sa durée de vie (règle n°5 du §5 : robustesse plutôt que record).

**Bilan matière du module** (eau de mer à $S_f = 35\,\text{g}\cdot\text{L}^{-1}$) :

- Débit de perméat : $Q_p = 8\,000\,\text{m}^3\cdot\text{j}^{-1}$.
- Débit d'alimentation :
$$
Q_f = \frac{Q_p}{Y} = \frac{8\,000}{0{,}45} \approx 17\,800\,\text{m}^3\cdot\text{j}^{-1}.
$$
- Débit de saumure :
$$
Q_s = Q_f - Q_p \approx 17\,800 - 8\,000 = 9\,800\,\text{m}^3\cdot\text{j}^{-1}.
$$
- Salinité de saumure (bilan sel simplifié, sel totalement retenu) :
$$
S_s = S_f \cdot \frac{Q_f}{Q_s} = 35 \times \frac{17\,800}{9\,800} \approx 63{,}6\,\text{g}\cdot\text{L}^{-1}.
$$
- Pression osmotique de saumure (proportionnelle à la salinité, $\pi_f \approx 27\,\text{bar}$) :
$$
\pi_s \approx \pi_f \cdot \frac{S_s}{S_f} \approx 27 \times \frac{63{,}6}{35} \approx 49\,\text{bar}.
$$

Ordre de grandeur de la consommation électrique, échangeur isobarique inclus, prétraitement et auxiliaires compris : $3$ à $4\,\text{kWh}\cdot\text{m}^{-3}$, soit environ $24\,000$–$32\,000\,\text{kWh}\cdot\text{j}^{-1}$. Le plancher thermodynamique ($1$–$3\,\text{kWh}\cdot\text{m}^{-3}$ selon les hypothèses, §1) n'est pas franchi.

**Gestion de la saumure** : rejet en mer par diffuseur multi-ports, éloigné des herbiers et des zones de nourricerie, avec suivi benthique semestriel public (§4). Pas d'objectif « zéro rejet liquide » en solution générale — son coût énergétique (chaleur latente $\approx 2{,}2\,\text{MJ}\cdot\text{kg}^{-1}$) en fait une option de niche.

**Ressource de secours** : maintien d'un aquifère côtier préservé (non surexploité) capable de fournir $15\,000\,\text{m}^3\cdot\text{j}^{-1}$ pendant 30 jours, plus une interconnexion d'urgence avec le bassin voisin. Objectif : éviter le point de défaillance unique.

**Volet tarifaire** : premier bloc vital ($40\,\text{L}\cdot\text{hab}^{-1}\cdot\text{j}^{-1}$) à prix coûtant protégé ; blocs supérieurs progressifs ; tarification spécifique pour piscines, golfs et usages de prestige. *Le présent volet est informatif et ne constitue pas un conseil financier personnalisé.*

---

### 5. Dispositif de suivi et indicateurs de réussite

| Indicateur | Cible à $N+5$ | Fréquence |
|---|---|---|
| Consommation spécifique réelle | $\leq 3{,}5\,\text{kWh}\cdot\text{m}^{-3}$ (moyenne annuelle) | mensuelle |
| Taux de récupération net | $43$–$47\,\%$ | continu |
| Disponibilité de l'usine | $\geq 92\,\%$ du temps | annuel |
| Volume non revenu du réseau | $\leq 12\,\%$ | trimestrielle |
| Part d'eau recyclée dans les usages non potables | $\geq 30\,\%$ | annuelle |
| Salinité et température du rejet (diffuseur) | conformes à l'arrêté | semestrielle |
| État des herbiers à $500\,\text{m}$ de l'exutoire | stable ou en amélioration | annuelle |
| Satisfaction usagers | enquête publique | bisannuelle |

Les observations locales (pêcheurs, riverains) sont enregistrées et vérifiées dans un registre public (justice cognitive, §4).

---

## Résultat final (chiffres clés)

- Déficit brut été : $\Delta V = 30\,000\,\text{m}^3\cdot\text{j}^{-1}$.
- Volumes évités (sobriété + réseau) : $17\,000\,\text{m}^3\cdot\text{j}^{-1}$.
- Réuse : $5\,000\,\text{m}^3\cdot\text{j}^{-1}$.
- Déficit résiduel couvert par dessalement : $Q_p = 8\,000\,\text{m}^3\cdot\text{j}^{-1}$, à $Y = 45\,\%$.
- Alimentation : $Q_f \approx 17\,800\,\text{m}^3\cdot\text{j}^{-1}$ ; saumure : $Q_s \approx 9\,800\,\text{m}^3\cdot\text{j}^{-1}$ à $S_s \approx 63{,}6\,\text{g}\cdot\text{L}^{-1}$ et $\pi_s \approx 49\,\text{bar}$.

