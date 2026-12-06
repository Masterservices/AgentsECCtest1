# Corrigés détaillés des exercices

Chaque corrigé a été rédigé puis relu par un second correcteur ; les calculs numériques ont été recalculés. Pour les exercices expérimentaux, le corrigé décrit la démarche et les résultats attendus, sans inventer de mesures.

## Chapitre 2 — Bruit, résolution et incertitude de mesure

### Exercice 1 — Bruit thermique d'une résistance

**Étape 1 : Densité spectrale de bruit en tension**

La densité spectrale d'amplitude de bruit thermique (bruit de Johnson-Nyquist) pour une résistance $R$ à la température $T$ est donnée par la formule :
$$ e_n = \sqrt{4k_B T R} $$
avec :
- $k_B = 1{,}380\,649\times10^{-23}\,\mathrm{J\,K^{-1}}$ (constante de Boltzmann)
- $T = 300\,\mathrm{K}$
- $R = 10\,\mathrm{k}\Omega = 10^4\,\Omega$

Application numérique :
$$ e_n = \sqrt{4 \times 1{,}380\,649\times10^{-23} \times 300 \times 10^4} $$
$$ e_n = \sqrt{1{,}6568 \times 10^{-16}} \approx 1{,}287 \times 10^{-8}\,\mathrm{V}/\sqrt{\mathrm{Hz}} $$
Soit **$e_n \approx 12{,}9\,\mathrm{nV}/\sqrt{\mathrm{Hz}}$**.

*(Note : on parle ici de densité d'amplitude, exprimée en $\mathrm{V}/\sqrt{\mathrm{Hz}}$, et non de densité de puissance en $\mathrm{V}^2/\mathrm{Hz}$.)*

**Étape 2 : Tension efficace de bruit dans une bande rectangulaire de $10\,\mathrm{kHz}$**

Si la bande passante est un filtre rectangulaire parfait de largeur $\Delta f = 10\,\mathrm{kHz} = 10^4\,\mathrm{Hz}$, la tension efficace s'obtient en multipliant la densité d'amplitude par la racine carrée de la bande :
$$ v_{n,\mathrm{rms}} = e_n \sqrt{\Delta f} $$
Application numérique :
$$ v_{n,\mathrm{rms}} = 12{,}87\,\mathrm{nV}/\sqrt{\mathrm{Hz}} \times \sqrt{10^4\,\mathrm{Hz}} $$
$$ v_{n,\mathrm{rms}} = 12{,}87 \times 10^{-9} \times 100 = 1{,}287 \times 10^{-6}\,\mathrm{V} $$
Soit **$v_{n,\mathrm{rms}} \approx 1{,}29\,\mathrm{\mu V}$** efficaces.

**Étape 3 : Prise en compte d'un filtre RC du premier ordre**

Un filtre réel n'a pas une coupure abrupte. Pour un filtre RC passe-bas du premier ordre de fréquence de coupure à -3 dB $f_c = 10\,\mathrm{kHz}$, la bande passante équivalente de bruit (ENBW - *Equivalent Noise Bandwidth*) est supérieure à $f_c$ car le filtre laisse passer un peu de bruit au-delà de $f_c$. D'après le cours, pour un filtre RC du premier ordre :
$$ \mathrm{ENBW} = \frac{\pi}{2} f_c \approx 1{,}57 f_c $$
Application numérique :
$$ \mathrm{ENBW} = 1{,}57 \times 10\,\mathrm{kHz} = 15{,}7\,\mathrm{kHz} = 1{,}57 \times 10^4\,\mathrm{Hz} $$
La tension efficace de bruit devient alors :
$$ v_{n,\mathrm{rms, RC}} = e_n \sqrt{\mathrm{ENBW}} = 12{,}87\,\mathrm{nV}/\sqrt{\mathrm{Hz}} \times \sqrt{1{,}57 \times 10^4\,\mathrm{Hz}} $$
$$ v_{n,\mathrm{rms, RC}} \approx 12{,}87 \times 10^{-9} \times 125{,}3 \approx 1{,}61 \times 10^{-6}\,\mathrm{V} $$
Soit **$v_{n,\mathrm{rms, RC}} \approx 1{,}61\,\mathrm{\mu V}$** efficaces.

**Conclusion et interprétation :**
L'utilisation d'un simple filtre RC au lieu d'un filtre idéal de même fréquence de coupure augmente le bruit total d'un facteur $\sqrt{\pi/2} \approx 1{,}25$, soit environ $+1{,}96\,\mathrm{dB}$. C'est une illustration concrète de la règle énoncée dans le chapitre : « la bande d'un filtre n'est pas sa fréquence de coupure ». Il faut toujours utiliser l'ENBW pour les bilans de bruit.

## Chapitre 3 — Étalonnage, dérive et métrologie embarquée

### Exercice 1 — Exercice 3.1 — Ajustage d'un polynôme de degré 3 sur une table de thermocouple

## Question 1 — Ajustement par moindres carrés du polynôme de degré 3

**Objectif.** On cherche les coefficients $a_0, a_1, a_2, a_3$ minimisant la somme des carrés des résidus $\sum_i \big(T_i - (a_0 + a_1 E_i + a_2 E_i^2 + a_3 E_i^3)\big)^2$.

### 1.1 Écriture du système normal

La condition de minimum s'écrit $\mathbf{V}^T\mathbf{V}\,\mathbf{a} = \mathbf{V}^T\mathbf{y}$, où $\mathbf{V}$ est la matrice de Vandermonde construite sur les $n=7$ valeurs de $E$ :

$$\mathbf{V} = \begin{bmatrix} 1 & 0 & 0 & 0 \\ 1 & 2 & 4 & 8 \\ 1 & 4 & 16 & 64 \\ 1 & 6 & 36 & 216 \\ 1 & 8 & 64 & 512 \\ 1 & 10 & 100 & 1000 \\ 1 & 12 & 144 & 1728 \end{bmatrix}, \qquad \mathbf{y} = \begin{bmatrix} 0{,}4 \\ 195{,}0 \\ 383{,}2 \\ 562{,}9 \\ 739{,}1 \\ 909{,}5 \\ 1078{,}7 \end{bmatrix}$$

Calculons les sommes nécessaires (un étudiant qui bloque doit impérativement poser ces sommes avant d'ouvrir un logiciel) :

| Somme | Valeur |
|---|---|
| $\sum 1$ | $7$ |
| $\sum E_i$ | $0+2+4+6+8+10+12 = 42$ |
| $\sum E_i^2$ | $0+4+16+36+64+100+144 = 364$ |
| $\sum E_i^3$ | $0+8+64+216+512+1000+1728 = 3\,528$ |
| $\sum E_i^4$ | $36\,400$ |
| $\sum E_i^5$ | $390\,432$ |
| $\sum E_i^6$ | $4\,298\,944$ |
| $\sum T_i$ | $3\,868{,}8$ |
| $\sum E_i T_i$ | $33\,252{,}4$ |
| $\sum E_i^2 T_i$ | $320\,760{,}8$ |
| $\sum E_i^3 T_i$ | $3\,299\,584{,}0$ |

Le système normal $\mathbf{V}^T\mathbf{V}\,\mathbf{a} = \mathbf{V}^T\mathbf{y}$ s'écrit donc :

$$\begin{pmatrix} 7 & 42 & 364 & 3\,528 \\ 42 & 364 & 3\,528 & 36\,400 \\ 364 & 3\,528 & 36\,400 & 390\,432 \\ 3\,528 & 36\,400 & 390\,432 & 4\,298\,944 \end{pmatrix} \begin{pmatrix} a_0 \\ a_1 \\ a_2 \\ a_3 \end{pmatrix} = \begin{pmatrix} 3\,868{,}8 \\ 33\,252{,}4 \\ 320\,760{,}8 \\ 3\,299\,584{,}0 \end{pmatrix}$$

### 1.2 Résolution par élimination de Gauss

**Étape 1** — pivot sur la première ligne. On divise $L_1$ par 7 puis on élimine la première colonne des lignes 2 à 4. Après calculs soigneux :

$$L_2 \leftarrow L_2 - 6 L_1 : \quad [0,\ 112,\ 1\,344,\ 15\,232 \mid 10\,039{,}6]$$
$$L_3 \leftarrow L_3 - 52 L_1 : \quad [0,\ 1\,344,\ 17\,472,\ 206\,976 \mid 119\,583{,}2]$$
$$L_4 \leftarrow L_4 - 504 L_1 : \quad [0,\ 15\,232,\ 206\,976,\ 2\,520\,832 \mid 1\,349\,708{,}8]$$

**Étape 2** — pivot sur $L_2$. On divise par 112, puis on élimine :

$$L_3 \leftarrow L_3 - 12 L_2 : \quad [0,\ 0,\ 1\,344,\ 24\,192 \mid -892{,}0]$$
$$L_4 \leftarrow L_4 - 136 L_2 : \quad [0,\ 0,\ 24\,192,\ 449\,280 \mid -15\,676{,}8]$$

**Étape 3** — pivot sur $L_3$. On divise par 1\,344, puis on élimine :

$$L_4 \leftarrow L_4 - 18 L_3 : \quad [0,\ 0,\ 0,\ 13\,824 \mid 379{,}2]$$

### 1.3 Remontée et coefficients

$$a_3 = \frac{379{,}2}{13\,824} = \frac{79}{2\,880} \approx 0{,}02743$$

$$a_2 = \frac{-892{,}0 - 24\,192\,a_3}{1\,344} = \frac{-892 - 18 \times 379{,}2/13\,824 \times 1\,344}{1\,344} = -\frac{3\,889}{3\,360} \approx -1{,}1574$$

$$a_1 = \frac{10\,039{,}6 - 1\,344\,a_2 - 15\,232\,a_3}{112} = \frac{251\,491}{2\,520} \approx 99{,}798$$

$$a_0 = \frac{3\,868{,}8 - 42\,a_1 - 364\,a_2 - 3\,528\,a_3}{7} = \frac{109}{420} \approx 0{,}260$$

> **Résultat.** La loi d'étalonnage ajustée est :
> $$\boxed{T(E) \approx 0{,}260 + 99{,}798\,E - 1{,}1574\,E^2 + 0{,}02743\,E^3}$$
> avec $T$ en °C et $E$ en mV. Les valeurs sont conformes au repère ($a_0 \simeq 0$, $a_1 \simeq 100$, $a_2 \simeq -1{,}2$, $a_3 \simeq 0{,}03$).

---

## Question 2 — Résidus, écart-type résiduel, erreur maximale

On évalue $\hat T_i = a_0 + a_1 E_i + a_2 E_i^2 + a_3 E_i^3$ pour chaque point, puis $\varepsilon_i = T_i - \hat T_i$ :

| $E$ (mV) | $T_i$ mesurée (°C) | $\hat T_i$ (°C) | $\varepsilon_i$ (°C) | $\varepsilon_i^2$ |
|---|---|---|---|---|
| 0 | 0,4 | 0,260 | $+0{,}140$ | 0,0197 |
| 2 | 195,0 | 195,445 | $-0{,}445$ | 0,1982 |
| 4 | 383,2 | 382,688 | $+0{,}512$ | 0,2620 |
| 6 | 562,9 | 563,305 | $-0{,}405$ | 0,1639 |
| 8 | 739,1 | 738,612 | $+0{,}488$ | 0,2382 |
| 10 | 909,5 | 909,926 | $-0{,}426$ | 0,1816 |
| 12 | 1078,7 | 1078,564 | $+0{,}136$ | 0,0184 |
| **Somme** | | | $\approx 0$ | $\sum \varepsilon_i^2 \approx 1{,}082$ |

La somme des résidus est nulle (à l'arrondi près), ce qui est une propriété générale des moindres carrés avec un terme constant : c'est un **contrôle de calcul utile**.

### Écart-type résiduel

Avec $n=7$ points et $p=4$ paramètres :

$$s = \sqrt{\frac{\sum_{i=1}^n \varepsilon_i^2}{n - p}} = \sqrt{\frac{1{,}082}{7 - 4}} = \sqrt{\frac{1{,}082}{3}} \approx \sqrt{0{,}361}$$

$$\boxed{s \approx 0{,}60\ \text{°C}}$$

Cet écart-type, de l'ordre de quelques dixièmes de degré, est cohérent avec le bruit volontairement introduit dans la table de l'énoncé.

### Erreur absolue maximale

$$\max_i |\varepsilon_i| \approx 0{,}51\ \text{°C} \quad \text{(atteinte à } E = 4\ \text{mV)}$$

---

## Question 3 — Ajustement linéaire (degré 1) et analyse des résidus

On cherche cette fois $T = a_0 + a_1 E$. Le système normal $2\times 2$ s'écrit :

$$\begin{pmatrix} 7 & 42 \\ 42 & 364 \end{pmatrix} \begin{pmatrix} a_0 \\ a_1 \end{pmatrix} = \begin{pmatrix} 3\,868{,}8 \\ 33\,252{,}4 \end{pmatrix}$$

Résolution : $L_2 - 6 L_1$ donne $112\,a_1 = 10\,039{,}6$, soit

$$a_1 = \frac{10\,039{,}6}{112} \approx 89{,}639\ \text{°C/mV}$$
$$a_0 = \frac{3\,868{,}8 - 42 \times 89{,}639}{7} \approx 14{,}85\ \text{°C}$$

$$\boxed{T_{\text{lin}}(E) \approx 14{,}85 + 89{,}639\,E}$$

### Résidus de l'ajustement linéaire

| $E$ (mV) | $T_i$ (°C) | $\hat T_i$ (°C) | $\varepsilon_i$ (°C) |
|---|---|---|---|
| 0 | 0,4 | 14,85 | $-14{,}45$ |
| 2 | 195,0 | 194,13 | $+0{,}87$ |
| 4 | 383,2 | 373,41 | $+9{,}79$ |
| 6 | 562,9 | 552,69 | $+10{,}21$ |
| 8 | 739,1 | 731,96 | $+7{,}14$ |
| 10 | 909,5 | 911,24 | $-1{,}74$ |
| 12 | 1078,7 | 1090,52 | $-11{,}82$ |

$$s_{\text{lin}} = \sqrt{\frac{\sum \varepsilon_i^2}{7-2}} = \sqrt{\frac{603{,}5}{5}} \approx 11{,}0\ \text{°C}$$

$$\max |\varepsilon_i| \approx 14{,}5\ \text{°C}$$

### Structure des résidus — diagnostic

Les résidus ne sont **pas du tout aléatoires**. Leur séquence de signes est :

$$-,\ +,\ +,\ +,\ +,\ -,\ -$$

Ils dessinent une **courbure systématique en forme de cloche** (ou « banane ») : fortement négatifs aux extrémités, fortement positifs au centre. Cette signature est exactement celle décrite au § 3.2 du chapitre : *« une courbure systématique signale un ordre trop faible »*. Le modèle linéaire est **structurellement insuffisant** — ce n'est pas la mesure qui est en cause, c'est le modèle. Il faut augmenter le degré du polynôme (d'où l'intérêt du degré 3 de la question 1, qui divise l'écart-type résiduel par un facteur $\approx 18$).

---

## Question 4 — Centrage et réduction de la variable

On pose $t = (E - 6)/4$. Les valeurs de $E \in \{0, 2, 4, 6, 8, 10, 12\}$ deviennent :

$$t \in \{-1{,}5\ ;\ -1\ ;\ -0{,}5\ ;\ 0\ ;\ +0{,}5\ ;\ +1\ ;\ +1{,}5\}$$

### 4.1 Nouvelle matrice $\mathbf{V}_t^T\mathbf{V}_t$

Calculons les sommes sur $t$ :

| Somme | Valeur |
|---|---|
| $\sum 1$ | $7$ |
| $\sum t_i$ | $0$ (par construction du centrage) |
| $\sum t_i^2$ | $2{,}25 + 1 + 0{,}25 + 0 + 0{,}25 + 1 + 2{,}25 = 7$ |
| $\sum t_i^3$ | $0$ (par symétrie impaire) |
| $\sum t_i^4$ | $5{,}0625 + 1 + 0{,}0625 + 0 + 0{,}0625 + 1 + 5{,}0625 = 12{,}25$ |
| $\sum t_i^5$ | $0$ (symétrie) |
| $\sum t_i^6$ | $23{,}8125$ |

La matrice normale devient :

$$\mathbf{V}_t^T\mathbf{V}_t = \begin{pmatrix} 7 & 0 & 7 & 0 \\ 0 & 7 & 0 & 12{,}25 \\ 7 & 0 & 12{,}25 & 0 \\ 0 & 12{,}25 & 0 & 23{,}8125 \end{pmatrix}$$

### 4.2 Commentaires sur le conditionnement

**Deux gains majeurs** apparaissent par rapport à la matrice brute de la question 1 :

1. **Amplitude des coefficients.** Dans $\mathbf{V}^T\mathbf{V}$ initiale, les éléments allaient de 7 à $4\,298\,944$ (rapport $\approx 6\times 10^5$). Ici, ils vont de 7 à $23{,}8$ (rapport $\approx 3{,}4$). Le **nombre de condition** de la matrice chute de plusieurs ordres de grandeur : l'inversion numérique devient stable, même en simple précision.

2. **Découplage pair/impair.** Grâce à la symétrie du plan d'expérience autour de $t=0$, toutes les sommes de puissances impaires sont nulles. La matrice se décompose en **deux blocs $2\times 2$ indépendants** : l'un pour $(a_0, a_2)$, l'autre pour $(a_1, a_3)$. Les coefficients pairs et impairs ne sont plus corrélés entre eux, ce qui facilite l'interprétation et la propagation d'incertitude.

> **À retenir (§ 3.2).** Le chapitre recommande explicitement de *« centrer et réduire la variable »* avant tout ajustement polynomial. C'est une étape **numériquement indispensable** dès que le degré dépasse 2 ou que la variable n'est pas déjà d'ordre unité.

La loi ajustée dans la variable $t$ donne **exactement les mêmes prédictions et les mêmes résidus** que dans la variable $E$ ; seuls les coefficients changent (et leur stabilité numérique s'améliore).

---

## Question 5 — Prédiction à $E = 16$ mV : le piège de l'extrapolation

### 5.1 Valeur prédite

Avec le polynôme de degré 3 obtenu à la question 1 :

$$T(16) = 0{,}260 + 99{,}798 \times 16 - 1{,}1574 \times 256 + 0{,}02743 \times 4096$$
$$T(16) \approx 0{,}260 + 1\,596{,}77 - 296{,}29 + 112{,}35 \approx 1\,413\ \text{°C}$$

### 5.2 Pourquoi ce résultat ne mérite aucune confiance

Le chapitre 3 (§ 3.2) est formel : *« un polynôme n'a de sens que dans la plage où il a été ajusté. L'extrapolation est le domaine où l'erreur croît le plus vite, précisément là où l'on n'a aucune donnée pour la mesurer. »*

Trois raisons concrètes interdisent de présenter $1\,413$ °C comme une mesure fiable :

1. **Sortie du domaine d'apprentissage.** Tous les points d'étalonnage sont dans $[0\,;\,12]$ mV. À $E=16$ mV, on extrapole sur une distance égale au tiers de la plage totale, sans aucune donnée de validation.

2. **Explosion de l'incertitude de prédiction.** L'incertitude sur la valeur prédite en un point $\mathbf{v}_0 = (1, E_0, E_0^2, E_0^3)^T$ vaut :
$$u_{\text{pred}}^2(E_0) \propto \mathbf{v}_0^T (\mathbf{V}^T\mathbf{V})^{-1} \mathbf{v}_0$$
Cette quantité est **minimale au centre** de la plage et **croît très vite** dès que $E_0$ s'éloigne des données. À $E=16$ mV, le terme $E_0^3 = 4096$ domine et amplifie les moindres incertitudes sur $a_3$.

3. **Comportement asymptotique d'un polynôme.** Un polynôme de degré 3 est dominé, loin de son centre, par son terme de plus haut degré. Selon le signe de $a_3$, il diverge vers $+\infty$ ou $-\infty$. Rien ne garantit que la vraie courbe du thermocouple suive cette tendance cubique au-delà de 12 mV — en réalité, la courbe normalisée d'un thermocouple type K s'infléchit différemment.

> **Conclusion.** Le résultat $T(16) \approx 1\,413$ °C est un **artefact du modèle**, pas une mesure. Un certificat d'étalonnage honnête doit mentionner la **plage de validité** $[0\,;\,12]$ mV et refuser toute extrapolation. Si l'on a besoin de couvrir 16 mV, il faut **refaire l'étalonnage** avec des points de référence atteignant cette valeur — conformément à l'avertissement du chapitre : *« faire figurer la plage de validité directement à côté des coefficients dans le code source »*.

## Chapitre 4 — Capteurs inertiels : gyroscopes et accéléromètres

### Exercice 1 — Dérive de position en 60 s

**Exercice 1 — Dérive de position en 60 s**

---

### Question 1 — Erreur d'attitude après 60 s

On convertit d'abord le biais gyroscope en unités SI. Un biais de $20\ ^\circ/\mathrm{h}$ vaut :

$$b_g = 20 \times \frac{\pi/180}{3600} = 20 \times 4{,}848\times10^{-6} \approx 9{,}70\times10^{-5}\ \mathrm{rad/s}.$$

Comme le biais est supposé constant, l'erreur d'angle s'obtient par intégration simple :

$$\delta\theta(t) = b_g \, t.$$

À $t = 60\ \mathrm{s}$ :

$$\delta\theta(60) = 9{,}70\times10^{-5} \times 60 = 5{,}82\times10^{-3}\ \mathrm{rad} \approx 0{,}333^\circ.$$

**Vérification rapide** : $20\ ^\circ/\mathrm{h} \times (1/60)\ \mathrm{h} = 0{,}333^\circ$. Le résultat est cohérent.

---

### Question 2 — Erreur de position horizontale (formule imposée)

L'énoncé demande d'appliquer la formule approchée :

$$e_p \approx \frac{1}{6}\,g\,b_g\,t^3.$$

Application numérique :

$$e_p \approx \frac{1}{6} \times 9{,}81 \times 9{,}70\times10^{-5} \times 60^3.$$

Or $60^3 = 216\,000$, donc :

$$e_p \approx \frac{1}{6} \times 9{,}81 \times 9{,}70\times10^{-5} \times 2{,}16\times10^5 \approx 34{,}2\ \mathrm{m}.$$

> **⚠️ Mise en garde physique importante**
> 
> L'énoncé impose cette formule, mais il faut comprendre **pourquoi elle est ici mécaniquement inapplicable au pied de la lettre**. La formule $e_p = \tfrac{1}{6}\,g\,b_g\,t^3$ décrit l'erreur horizontale produite par un biais sur un axe de **tangage ou de roulis** : une rotation erronée autour d'un axe horizontal fait « fuiter » la gravité dans le plan horizontal sous la forme d'une fausse accélération $g\,\delta\theta(t) = g\,b_g\,t$, que l'on intègre deux fois pour obtenir le terme cubique.
> 
> Or l'énoncé place le biais sur l'axe de **lacet** (rotation autour de $z$, vertical). Une telle rotation **ne modifie pas la projection du vecteur gravité** : $\mathbf g$ reste aligné avec l'axe $z$ du véhicule, et aucune fausse accélération horizontale n'apparaît. Pour un engin **immobile et à niveau**, un biais de lacet pur ne crée donc **aucune erreur de position horizontale** — il ne crée qu'une erreur d'orientation du cap (l'engin « croit » tourner alors qu'il est immobile).
> 
> La formule n'aurait de sens que si :
> - le biais portait sur un axe horizontal (tangage ou roulis), ou
> - le véhicule était en mouvement (le biais de lacet fait alors tourner le vecteur vitesse estimée, ce qui crée une erreur de position différente, proportionnelle à la vitesse et non à $g$).
> 
> Le calcul demandé est donc **un exercice d'application numérique** de la formule, mais l'interprétation physique correcte, pour un drone immobile avec un biais de lacet seul, est : $e_p = 0$.

---

### Question 3 — Centrale de navigation à $0{,}05\ ^\circ/\mathrm{h}$

Le rapport des biais est :

$$\frac{b_g^{\text{drone}}}{b_g^{\text{nav}}} = \frac{20}{0{,}05} = 400.$$

Comme $e_p$ est proportionnel à $b_g$ dans la formule, l'erreur est divisée par 400 :

$$e_p^{\text{nav}} = \frac{34{,}2}{400} \approx 0{,}0855\ \mathrm{m} \approx 8{,}6\ \mathrm{cm}.$$

**Commentaire.** Le gain de près de **deux ordres de grandeur** sur l'erreur traduit directement le saut de classe de performance : passer d'une IMU « grand public / drone » à une IMU de classe navigation transforme une dérive de plusieurs dizaines de mètres en une dérive de quelques centimètres sur une minute. C'est exactement ce qui distingue une centrale qui a besoin d'un GNSS permanent d'une centrale capable de navigation autonome pendant plusieurs minutes. 

La même mise en garde physique s'applique : pour un biais de lacet pur et un engin immobile, l'erreur de position réelle est nulle dans les deux cas ; c'est sur les axes de tangage/roulis (ou en mouvement) que l'écart de grade révèle toute son importance.

---

### Résumé des résultats

| Grandeur | Drone ($20\ ^\circ/\mathrm{h}$) | Navigation ($0{,}05\ ^\circ/\mathrm{h}$) |
|---|---|---|
| Biais $b_g$ (rad/s) | $9{,}70\times10^{-5}$ | $2{,}42\times10^{-7}$ |
| Erreur d'attitude à 60 s | $0{,}333^\circ$ | $8{,}3\times10^{-4\circ}$ |
| $e_p$ par la formule imposée | $34{,}2\ \mathrm{m}$ | $8{,}6\ \mathrm{cm}$ |
| $e_p$ réel (lacet pur, immobile) | $0$ | $0$ |

### Exercice 2 — Intégration d'un accéléromètre bruité

## Exercice 2 — Intégration d'un accéléromètre bruité

**Données :** $f_s = 100\,\mathrm{Hz}$, densité spectrale de bruit $N = 100\,\mu g/\sqrt{\mathrm{Hz}}$, accéléromètre initialement au repos. Le bruit discret par échantillon a pour écart-type $\sigma = N\sqrt{f_s}$.

---

### 1. Script d'intégration sur 60 s

On convertit d'abord $N$ en $\mathrm{m/s^2}/\sqrt{\mathrm{Hz}}$ :

$$N = 100 \times 10^{-6} \times 9{,}81 = 9{,}81 \times 10^{-4}\,\mathrm{m/s^2}/\sqrt{\mathrm{Hz}}.$$

L'écart-type par échantillon est :

$$\sigma = N\sqrt{f_s} = 9{,}81 \times 10^{-4} \times \sqrt{100} = 9{,}81 \times 10^{-3}\,\mathrm{m/s^2} \approx 1\,\mathrm{mg}.$$

**Script Python minimal (intégration par sommes cumulées, méthode des rectangles) :**

```python
import numpy as np
import matplotlib.pyplot as plt

rng = np.random.default_rng(42)
fs = 100.0               # Hz
T  = 60.0                # s
n  = int(fs * T)
t  = np.arange(n) / fs

N_density = 100e-6 * 9.81             # m/s^2 / sqrt(Hz)
sigma     = N_density * np.sqrt(fs)   # écart-type par échantillon

# Accélération : bruit blanc uniquement (capteur au repos, a_true = 0)
a = rng.normal(0.0, sigma, n)

# Intégration : v = somme(a)/fs, p = somme(v)/fs
v = np.cumsum(a) / fs
p = np.cumsum(v) / fs

plt.figure(figsize=(8, 3.5))
plt.plot(t, p, lw=0.8)
plt.xlabel("Temps (s)"); plt.ylabel("Position (m)")
plt.title("Une réalisation : dérive de position par double intégration du bruit")
plt.grid(True); plt.tight_layout()
plt.show()
```

Chaque exécution donne une trajectoire différente, mais toutes présentent une dérive qui s'amplifie avec le temps.

---

### 2. Croissance en $t^{3/2}$ de l'écart-type de $p$

**Analyse théorique.** La vitesse est la somme de $k = f_s t$ variables aléatoires indépendantes centrées, divisée par $f_s$ :

$$v(t) = \frac{1}{f_s}\sum_{i=1}^{f_s t} a_i \quad\Longrightarrow\quad \mathrm{Var}[v(t)] = \frac{f_s t\,\sigma^2}{f_s^2} = \frac{\sigma^2 t}{f_s} = N^2 t.$$

Donc $\sigma_v(t) = N\sqrt{t}$ : la vitesse dérive comme une marche aléatoire, en $\sqrt{t}$ (c'est la VRW, *Velocity Random Walk*).

La position est l'intégrale de la vitesse, qui est elle-même un processus à accroissements corrélés (somme cumulative). Le calcul exact de la variance d'une somme cumulative de marche aléatoire donne, en approximation continue (mouvement brownien $W$) :

$$p(t) = \int_0^t v(\tau)\,d\tau = N\int_0^t W(\tau)\,d\tau.$$

La variance de cette intégrale est connue :

$$\mathrm{Var}[p(t)] = N^2 \int_0^t \int_0^t \min(u,v)\,du\,dv = \frac{N^2\,t^3}{3}.$$

D'où :

$$\boxed{\sigma_p(t) = \frac{N}{\sqrt{3}}\,t^{3/2}.}$$

La croissance est bien en **$t^{3/2}$**, et non en $t^2$ (qui serait le cas d'un biais constant). C'est la signature d'un bruit blanc intégré deux fois.

**Vérification numérique sur plusieurs réalisations :**

```python
M = 500                      # nombre de réalisations
P = np.zeros((M, n))
for k in range(M):
    a = rng.normal(0.0, sigma, n)
    v = np.cumsum(a) / fs
    P[k] = np.cumsum(v) / fs

std_p = P.std(axis=0)

# Tracé : simulation vs théorie N/sqrt(3) * t^(3/2)
theory = (N_density / np.sqrt(3)) * t**1.5

plt.loglog(t[1:], std_p[1:], label="Simulation (500 runs)")
plt.loglog(t[1:], theory[1:], "--", label=r"$N t^{3/2}/\sqrt{3}$")
plt.xlabel("Temps (s)"); plt.ylabel(r"$\sigma_p$ (m)")
plt.legend(); plt.grid(True, which="both", ls=":")
plt.title("Écart-type de la position : pente 3/2 en log-log")
plt.tight_layout(); plt.show()
```

En échelle log-log, la pente de la courbe vaut bien $3/2 = 1{,}5$. À $t = 60\,\mathrm{s}$, la valeur théorique est :

$$\sigma_p(60) = \frac{9{,}81\times10^{-4}}{\sqrt{3}} \times 60^{3/2} \approx 2{,}6 \times 10^{-1}\,\mathrm{m} \approx 26\,\mathrm{cm}.$$

**Conclusion :** en l'absence de biais, le bruit blanc ne diverge « que » comme $t^{3/2}$. C'est gênant mais pas catastrophique sur une minute.

---

### 3. Ajout d'un biais constant de $1\,\mathrm{mg}$

On ajoute à l'accélération un biais $b_a = 1\,\mathrm{mg} = 9{,}81 \times 10^{-3}\,\mathrm{m/s^2}$ :

```python
b_a = 1e-3 * 9.81            # 1 mg en m/s^2
a   = rng.normal(0.0, sigma, n) + b_a
v   = np.cumsum(a) / fs
p   = np.cumsum(v) / fs
```

**Théorie.** La composante déterministe due au biais s'intègre deux fois :

$$v_{\text{biais}}(t) = b_a\,t, \qquad p_{\text{biais}}(t) = \frac{1}{2}\,b_a\,t^2.$$

À $t = 60\,\mathrm{s}$ :

$$p_{\text{biais}}(60) = \frac{1}{2} \times 9{,}81\times10^{-3} \times 60^2 \approx 17{,}7\,\mathrm{m}.$$

**Comparaison des deux contributions à $t = 60\,\mathrm{s}$ :**

| Source | Formule | Valeur |
|---|---|---|
| Bruit blanc (écart-type) | $\dfrac{N}{\sqrt{3}} t^{3/2}$ | $\approx 0{,}26\,\mathrm{m}$ |
| Biais de $1\,\mathrm{mg}$ | $\dfrac{1}{2} b_a t^2$ | $\approx 17{,}7\,\mathrm{m}$ |

Le biais domine très largement — d'un facteur $\approx 70$ — dès la première minute. Sur un log-log de $\sigma_p(t)$, la pente passe de $3/2$ à $2$ aux temps longs, ce qui est la signature expérimentale classique d'un biais non compensé.

**Leçon pratique.** Sur une centrale grand public, un biais accélérométrique de quelques mg est typique : il interdit toute navigation inertielle pure au-delà de quelques secondes, même si le bruit est excellent. La calibration (mesure au repos prolongée, multi-positions, compensation thermique) est indispensable avant toute intégration longue.

### Exercice 3 — Lire une fiche technique

## Exercice 3 — Lire une fiche technique

**Extrait fourni :**

> Gyroscope : stabilité de biais $0{,}5\,^\circ/\mathrm{h}$ ($1\sigma$, moyennage sur $100\,\mathrm{s}$, $25\,^\circ\mathrm{C}$) — ARW $0{,}08\,^\circ/\sqrt{h}$ — gamme $\pm 300\,^\circ/\mathrm{s}$. Accéléromètres : biais $2\,\mathrm{mg}$, bruit $60\,\mu g/\sqrt{\mathrm{Hz}}$, gamme $\pm 8\,g$. Température : $-40$ à $85\,^\circ\mathrm{C}$.

---

### 1. Classement de l'IMU

On compare chaque paramètre aux plages du tableau du §4.6 :

| Paramètre | Valeur | Plage « Intermédiaire / tactique d'entrée » | Plage « Tactique » |
|---|---|---|---|
| Biais gyro | $0{,}5\,^\circ/\mathrm{h}$ | 1 – 10 | **0,1 – 1** ✓ |
| ARW gyro | $0{,}08\,^\circ/\sqrt{h}$ | 0,1 – 0,5 | **0,03 – 0,1** ✓ |
| Biais accéléro | $2\,\mathrm{mg}$ | **1 – 10** ✓ | 0,1 – 1 |
| Bruit accéléro | $60\,\mu g/\sqrt{\mathrm{Hz}}$ | **30 – 100** ✓ | 10 – 30 |

**Analyse.** Les gyroscopes se situent clairement dans la classe **tactique** (biais $0{,}5\,^\circ/\mathrm{h}$ et ARW $0{,}08\,^\circ/\sqrt{h}$ tous deux dans la plage 0,1–1 et 0,03–0,1). Les accéléromètres, en revanche, sont dans la classe **intermédiaire / tactique d'entrée** (biais $2\,\mathrm{mg}$ et bruit $60\,\mu g/\sqrt{\mathrm{Hz}}$).

**Conclusion.** Il s'agit d'une IMU **hybride**, globalement classable comme **tactique d'entrée de gamme** (ou intermédiaire haut de gamme). C'est une architecture courante : on soigne les gyroscopes, qui dominent la dérive de position à moyen terme via le terme cubique $\frac{1}{6}g\,b_g\,t^3$, et on accepte des accéléromètres un peu moins bons, dont la contribution quadratique $\frac{1}{2}b_a t^2$ reste modeste sur les durées visées (typiquement la minute). Usage typique : robot mobile, AHRS d'UAV, véhicule agricole, guidage court sans GNSS.

*Piège à éviter :* ne pas se fier à l'étiquette unique souvent mise en avant par le fabricant. Lire tous les paramètres, et les conditions de mesure.

---

### 2. Importance de la mention « à $25\,^\circ\mathrm{C}$ »

La stabilité de biais $0{,}5\,^\circ/\mathrm{h}$ est donnée **à température ambiante fixe**, après stabilisation thermique. Cela signifie :

- La valeur correspond au minimum de la courbe de variance d'Allan, mesurée en environnement contrôlé.
- Elle **ne reflète pas** le comportement du capteur sur la plage annoncée ($-40$ à $85\,^\circ\mathrm{C}$), qui couvre $125\,^\circ\mathrm{C}$ d'amplitude.
- En pratique, le biais d'un gyroscope MEMS dépend fortement de la température (module d'Young du silicium, contraintes du boîtier, électronique). Une dérive de $0{,}01\,^\circ/\mathrm{s}/^\circ\mathrm{C}$, tout à fait plausible, correspond à $36\,^\circ/\mathrm{h}$ par degré — soit **72 fois** la valeur affichée pour un simple degré d'écart.

**Conséquence opérationnelle :** la valeur à $25\,^\circ\mathrm{C}$ est celle que l'on peut espérer en laboratoire ou en environnement thermorégulé. Dès que la température varie (démarrage à froid, extérieur, dissipation électronique interne), le biais réel peut être très supérieur.

---

### 3. Information manquante pour estimer la dérive sur toute la plage

Pour prédire le comportement sur $[-40\,^\circ\mathrm{C};\,+85\,^\circ\mathrm{C}]$, il manque au minimum :

1. **Le coefficient thermique du biais gyroscope**, noté $\partial b_g / \partial T$ en $^\circ/\mathrm{h}/^\circ\mathrm{C}$ (ou en $^\circ/\mathrm{s}/^\circ\mathrm{C}$). Idem pour le biais accéléromètre ($\mathrm{mg}/^\circ\mathrm{C}$).
2. **Le coefficient thermique du facteur d'échelle** (en $\mathrm{ppm}/^\circ\mathrm{C}$), qui dégrade la précision dès que le signal mesuré est non nul.
3. Idéalement, la **courbe de biais en fonction de la température** (ou les coefficients du polynôme de compensation fourni), car la dépendance n'est pas toujours linéaire — surtout près des extrêmes et lors des transitoires thermiques.
4. La **valeur maximale** (et non seulement typique) du biais sur toute la plage, qui est la seule utilisable pour un dimensionnement robuste.
5. L'**hystérésis thermique** (le biais au retour à $25\,^\circ\mathrm{C}$ après un cycle chaud/froid), souvent aussi importante que la dérive elle-même.

**En pratique :** sans ces informations, on ne peut pas dimensionner un filtre de Kalman (qui a besoin d'un modèle stochastique réaliste du biais en fonction de $T$), ni garantir une performance en environnement non contrôlé. Une bonne fiche technique ajoute une section « *over temperature* » avec biais max, dérive max et facteur d'échelle max sur la plage complète — c'est cette section, et non la valeur à $25\,^\circ\mathrm{C}$, qui pilote le choix pour un système embarqué.

## Chapitre 5 — Encodeurs et mesure de position angulaire

### Exercice 1 — Résolution après interpolation

**Données de l'énoncé**

- Nombre de périodes par tour : $N = 4096$
- Facteur d'interpolation annoncé : $\times 256$

**Rappel du cours**

D'après la section 5.1, le nombre de coups par tour dépend du décodage et de l'interpolation. La résolution angulaire quantifiée vaut :

$$
\Delta\theta = \frac{2\pi}{C} = \frac{360°}{C}
$$

où $C$ est le nombre total de coups par tour.

---

**1. Décodage quadrature $\times 4$ suivi de l'interpolation**

Dans ce cas, on applique d'abord le décodage quadrature (comptage des quatre fronts $A$ et $B$ par période), puis l'interpolation subdivise chaque coup en $256$ sous-divisions.

Le nombre de coups par tour est :

$$
C = N \times 4 \times 256 = 4096 \times 4 \times 256
$$

Calculons étape par étape :

$$
4096 \times 4 = 16\,384
$$

$$
16\,384 \times 256 = 4\,194\,304
$$

On reconnaît une puissance de deux :

$$
C = 2^{12} \times 2^2 \times 2^8 = 2^{22} = 4\,194\,304 \text{ coups par tour}
$$

La résolution angulaire vaut alors :

$$
\Delta\theta = \frac{360°}{2^{22}} = \frac{360°}{4\,194\,304}
$$

Effectuons la division :

$$
\Delta\theta \approx 8{,}589\,934\,6 \times 10^{-5}° \approx 8{,}59 \times 10^{-5}°
$$

Pour exprimer cette résolution en secondes d'arc, rappelons que $1° = 3600''$ :

$$
\Delta\theta \approx 8{,}59 \times 10^{-5} \times 3600'' \approx 0{,}309'' \approx 0{,}31''
$$

**Résultat :** $\Delta\theta \approx 8{,}59 \times 10^{-5}° \approx 0{,}31''$

---

**2. Le facteur $\times 256$ inclut déjà le décodage quadrature**

Certains constructeurs annoncent un facteur d'interpolation qui intègre déjà le comptage quadrature. Dans ce cas, le nombre de coups par tour est simplement :

$$
C = N \times 256 = 4096 \times 256
$$

Calculons :

$$
4096 \times 256 = 1\,048\,576
$$

On reconnaît :

$$
C = 2^{12} \times 2^8 = 2^{20} = 1\,048\,576 \text{ coups par tour}
$$

La résolution angulaire vaut :

$$
\Delta\theta = \frac{360°}{2^{20}} = \frac{360°}{1\,048\,576}
$$

Effectuons la division :

$$
\Delta\theta \approx 3{,}433\,227\,5 \times 10^{-4}° \approx 3{,}43 \times 10^{-4}°
$$

En secondes d'arc :

$$
\Delta\theta \approx 3{,}43 \times 10^{-4} \times 3600'' \approx 1{,}236'' \approx 1{,}24''
$$

**Résultat :** $\Delta\theta \approx 3{,}43 \times 10^{-4}° \approx 1{,}24''$

---

**Comparaison et conclusion**

Les deux interprétations donnent des résolutions très différentes :

| Interprétation | Coups par tour | Résolution |
|---|---:|---:|
| Quadrature $\times 4$ puis interpolation $\times 256$ | $2^{22} = 4\,194\,304$ | $\approx 0{,}31''$ |
| Interpolation $\times 256$ incluant la quadrature | $2^{20} = 1\,048\,576$ | $\approx 1{,}24''$ |

Le rapport entre les deux résolutions est exactement $4$, ce qui correspond au facteur de décodage quadrature.

**Leçon à retenir :** Comme le souligne le chapitre, il ne faut jamais se fier uniquement à l'étiquette commerciale « interpolation $\times 256$ ». Il faut toujours demander ou vérifier le **nombre de coups par tour effectivement délivrés** par l'encodeur. La différence d'un facteur quatre peut être critique dans une application de positionnement de précision.

## Chapitre 6 — Télémétrie : ultrasons, laser, radar

### Exercice 1 — Résolution d'un radar FMCW

**Exercice 6.1 — Résolution d'un radar FMCW**

**Données et formules de référence (issues du chapitre 6) :**
- Célérité de la lumière dans le vide (et approximativement dans l'air) : $c \approx 3\times10^8\ \mathrm{m\,s^{-1}}$.
- Résolution en distance : $\Delta d = \frac{c}{2B}$.
- Pente de la rampe de fréquence : $S = \frac{B}{T_c}$.
- Délai aller-retour : $\tau = \frac{2d}{c}$.
- Fréquence de battement (en négligeant l'effet Doppler) : $f_b \simeq S\tau = \frac{2Sd}{c}$, ce qui donne $d = \frac{c\,f_b}{2S}$.

---

### 1. Résolution en distance $\Delta d$

On applique directement la formule de la résolution en distance avec $B = 500\ \mathrm{MHz} = 5\times10^8\ \mathrm{Hz}$ :

$$
\Delta d = \frac{c}{2B} = \frac{3\times10^8}{2 \times 5\times10^8} = \frac{3}{10} = 0,30\ \mathrm{m}.
$$

**Résultat :** La résolution en distance est de **$0,30\ \mathrm{m}$** (soit $30\ \mathrm{cm}$). Cela signifie que deux cibles séparées de moins de $30\ \mathrm{cm}$ en distance ne pourront pas être distinguées par le radar avec cette bande passante.

---

### 2. Pente $S$ et distance de la cible

**Calcul de la pente $S$ :**
La durée de la rampe est $T_c = 50\ \mu\mathrm{s} = 50\times10^{-6}\ \mathrm{s}$.

$$
S = \frac{B}{T_c} = \frac{5\times10^8}{50\times10^{-6}} = 10^{13}\ \mathrm{Hz\,s^{-1}}.
$$

**Calcul de la distance $d$ :**
On nous donne $f_b = 15\ \mathrm{kHz} = 15\times10^3\ \mathrm{Hz}$. En isolant $d$ dans la relation $f_b = S\tau = S\frac{2d}{c}$, on obtient :

$$
d = \frac{c\,f_b}{2S} = \frac{3\times10^8 \times 15\times10^3}{2 \times 10^{13}} = \frac{45\times10^{11}}{2\times10^{13}} = \frac{45}{200} = 0,225\ \mathrm{m}.
$$

*Méthode alternative (via le délai $\tau$) :*
$$
\tau = \frac{f_b}{S} = \frac{15\times10^3}{10^{13}} = 1,5\times10^{-9}\ \mathrm{s} = 1,5\ \mathrm{ns}.
$$
$$
d = \frac{c\,\tau}{2} = \frac{3\times10^8 \times 1,5\times10^{-9}}{2} = 0,225\ \mathrm{m}.
$$

**Résultat :** La pente est de **$10^{13}\ \mathrm{Hz\,s^{-1}}$** et la cible se situe à **$0,225\ \mathrm{m}$** (soit $22,5\ \mathrm{cm}$).

---

### 3. Nouveau calcul avec $B = 4\ \mathrm{GHz}$

On conserve la même durée de rampe $T_c = 50\ \mu\mathrm{s}$, mais la bande passante augmente : $B = 4\ \mathrm{GHz} = 4\times10^9\ \mathrm{Hz}$.

**Nouvelle résolution en distance :**
$$
\Delta d = \frac{c}{2B} = \frac{3\times10^8}{2 \times 4\times10^9} = \frac{3}{80} = 0,0375\ \mathrm{m}.
$$
La résolution passe à **$3,75\ \mathrm{cm}$**. Augmenter la bande passante affine considérablement la capacité à séparer des cibles proches.

**Nouvelle pente $S$ :**
$$
S = \frac{B}{T_c} = \frac{4\times10^9}{50\times10^{-6}} = 8\times10^{13}\ \mathrm{Hz\,s^{-1}}.
$$

**Battement pour une cible à $d = 30\ \mathrm{m}$ :**
Le délai aller-retour vaut :
$$
\tau = \frac{2d}{c} = \frac{2 \times 30}{3\times10^8} = \frac{60}{3\times10^8} = 2\times10^{-7}\ \mathrm{s} = 200\ \mathrm{ns}.
$$
La fréquence de battement correspondante est :
$$
f_b = S\tau = 8\times10^{13} \times 2\times10^{-7} = 16\times10^6\ \mathrm{Hz} = 16\ \mathrm{MHz}.
$$

**Résultat :** La résolution est de **$3,75\ \mathrm{cm}$** et le battement produit par une cible à $30\ \mathrm{m}$ est de **$16\ \mathrm{MHz}$**.

---

### 4. Fréquence d'échantillonnage minimale pour $d_{\max} = 100\ \mathrm{m}$

On cherche la fréquence de battement maximale $f_{b,\max}$ correspondant à la portée maximale $d_{\max} = 100\ \mathrm{m}$, avec la pente $S = 8\times10^{13}\ \mathrm{Hz\,s^{-1}}$ calculée précédemment.

**Délai maximal :**
$$
\tau_{\max} = \frac{2d_{\max}}{c} = \frac{2 \times 100}{3\times10^8} \approx 6,67\times10^{-7}\ \mathrm{s} \approx 667\ \mathrm{ns}.
$$

**Fréquence de battement maximale :**
$$
f_{b,\max} = S\,\tau_{\max} = 8\times10^{13} \times \frac{200}{3\times10^8} = \frac{1600}{3}\times10^5 \approx 53,33\times10^6\ \mathrm{Hz} \approx 53,3\ \mathrm{MHz}.
$$

**Application du théorème de Nyquist-Shannon :**
Pour numériser ce signal sans repliement spectral, la fréquence d'échantillonnage $f_e$ doit être strictement supérieure au double de la fréquence maximale contenue dans le signal :
$$
f_e > 2 \times f_{b,\max} \approx 2 \times 53,33\ \mathrm{MHz} \approx 106,7\ \mathrm{MHz}.
$$

**Résultat et considérations pratiques :**
Théoriquement, il faut prévoir une fréquence d'échantillonnage d'au moins **$107\ \mathrm{MHz}$** (souvent notée $f_e \gtrsim 106\ \mathrm{MHz}$). 
Cependant, en pratique, on prévoit une marge (par exemple **$120$ à $150\ \mathrm{MHz}$**) pour deux raisons fondamentales :
1. **L'effet Doppler ($f_D$)** : si la cible se déplace, la fréquence de battement est décalée ($f_b \simeq S\tau \pm f_D$). Une cible s'approchant rapidement augmentera la fréquence maximale observée.
2. **Les filtres anti-repliement** : les filtres analogiques passe-bas n'ont pas une coupure infiniment raide. Il faut une bande de transition pour atténuer les fréquences supérieures à $f_e/2$ avant la numérisation.

## Chapitre 9 — Le problème de l'estimation : pourquoi filtrer ?

### Exercice 1 — Estimateur des moindres carrés pour une droite bruitée

### Question 1
La somme des carrés des résidus mesure l'écart quadratique total entre les observations $z_i$ et le modèle linéaire $a t_i + b$. Puisque les bruits $v_i$ sont gaussiens, centrés et indépendants, minimiser cette somme revient à maximiser la vraisemblance des données.
On écrit simplement :
$$ S(a,b) = \sum_{i=1}^N (z_i - a t_i - b)^2 $$

### Question 2
Pour trouver le minimum de $S(a,b)$, on annule ses dérivées partielles par rapport à $a$ et $b$ (les équations normales) :
$$ \frac{\partial S}{\partial a} = -2 \sum_{i=1}^N t_i (z_i - a t_i - b) = 0 \implies \sum_{i=1}^N t_i z_i = a \sum_{i=1}^N t_i^2 + b \sum_{i=1}^N t_i $$
$$ \frac{\partial S}{\partial b} = -2 \sum_{i=1}^N (z_i - a t_i - b) = 0 \implies \sum_{i=1}^N z_i = a \sum_{i=1}^N t_i + b N $$

Ce système linéaire de deux équations à deux inconnues s'écrit sous forme matricielle :
$$ \begin{pmatrix} \sum t_i^2 & \sum t_i \\ \sum t_i & N \end{pmatrix} \begin{pmatrix} a \\ b \end{pmatrix} = \begin{pmatrix} \sum t_i z_i \\ \sum z_i \end{pmatrix} $$

En résolvant ce système, on obtient les expressions explicites des estimateurs $\hat{a}$ et $\hat{b}$ :
$$ \hat{a} = \frac{N \sum t_i z_i - (\sum t_i)(\sum z_i)}{N \sum t_i^2 - (\sum t_i)^2} $$
$$ \hat{b} = \frac{(\sum z_i)(\sum t_i^2) - (\sum t_i)(\sum t_i z_i)}{N \sum t_i^2 - (\sum t_i)^2} $$
*Note pédagogique : on peut aussi écrire ces formules en centrant les variables, ce qui est souvent plus stable numériquement : $\hat{a} = \frac{\sum (t_i - \bar{t})(z_i - \bar{z})}{\sum (t_i - \bar{t})^2}$ et $\hat{b} = \bar{z} - \hat{a}\bar{t}$, où $\bar{t}$ et $\bar{z}$ sont les moyennes empiriques.*

### Question 3
Écrivons le modèle sous forme matricielle compacte : $Z = X\theta + V$, avec :
$$ Z = \begin{pmatrix} z_1 \\ \vdots \\ z_N \end{pmatrix}, \quad X = \begin{pmatrix} t_1 & 1 \\ \vdots & \vdots \\ t_N & 1 \end{pmatrix}, \quad \theta = \begin{pmatrix} a \\ b \end{pmatrix}, \quad V = \begin{pmatrix} v_1 \\ \vdots \\ v_N \end{pmatrix} $$
L'estimateur des moindres carrés s'écrit $\hat{\theta} = (X^\top X)^{-1} X^\top Z$.
En remplaçant $Z$ par son expression $X\theta + V$, on obtient :
$$ \hat{\theta} = (X^\top X)^{-1} X^\top (X\theta + V) = \theta + (X^\top X)^{-1} X^\top V $$
L'erreur d'estimation est $\hat{\theta} - \theta = (X^\top X)^{-1} X^\top V$. La matrice de covariance de $\hat{\theta}$ est donc :
$$ \mathrm{Cov}(\hat{\theta}) = \mathbb{E}\left[(\hat{\theta} - \theta)(\hat{\theta} - \theta)^\top\right] = (X^\top X)^{-1} X^\top \mathbb{E}[V V^\top] X (X^\top X)^{-1} $$
Puisque les bruits sont indépendants et de même variance $\sigma^2$, on a $\mathbb{E}[V V^\top] = \sigma^2 I_N$. Ainsi :
$$ \mathrm{Cov}(\hat{\theta}) = \sigma^2 (X^\top X)^{-1} X^\top X (X^\top X)^{-1} = \sigma^2 (X^\top X)^{-1} $$

**Discussion sur la dispersion des instants $t_i$ :**
La matrice $X^\top X$ vaut $\begin{pmatrix} \sum t_i^2 & \sum t_i \\ \sum t_i & N \end{pmatrix}$. Son inverse donne la variance de la pente $\hat{a}$ sur le premier terme diagonal :
$$ \mathrm{Var}(\hat{a}) = \sigma^2 \frac{N}{N \sum t_i^2 - (\sum t_i)^2} = \frac{\sigma^2}{\sum t_i^2 - N\bar{t}^2} = \frac{\sigma^2}{\sum_{i=1}^N (t_i - \bar{t})^2} $$
Cette formule est fondamentale : la variance de l'estimateur de la pente est inversement proportionnelle à la dispersion des instants de mesure autour de leur moyenne. Pour estimer une pente avec précision, il ne faut pas seulement multiplier les mesures, il faut les répartir sur l'intervalle de temps le plus large possible. Un échantillonnage resserré autour d'un instant central rendra l'estimation de la dynamique très incertaine.

### Question 4
**Calcul des sommes :**
Avec $N=5$, $t = [0, 1, 2, 3, 4]$ et $z = [0.9,\; 2.1,\; 2.9,\; 4.2,\; 4.8]$ :
- $\sum t_i = 0 + 1 + 2 + 3 + 4 = 10$
- $\sum t_i^2 = 0^2 + 1^2 + 2^2 + 3^2 + 4^2 = 30$
- $\sum z_i = 0.9 + 2.1 + 2.9 + 4.2 + 4.8 = 14.9$
- $\sum t_i z_i = 0(0.9) + 1(2.1) + 2(2.9) + 3(4.2) + 4(4.8) = 0 + 2.1 + 5.8 + 12.6 + 19.2 = 39.7$

Le dénominateur commun est $N \sum t_i^2 - (\sum t_i)^2 = 5 \times 30 - 10^2 = 150 - 100 = 50$.

**Estimation de $\hat{a}$ et $\hat{b}$ :**
$$ \hat{a} = \frac{5 \times 39.7 - 10 \times 14.9}{50} = \frac{198.5 - 149}{50} = \frac{49.5}{50} = 0.99 $$
$$ \hat{b} = \frac{14.9 \times 30 - 10 \times 39.7}{50} = \frac{447 - 397}{50} = \frac{50}{50} = 1.00 $$
On retrouve bien les valeurs de contrôle attendues.

**Calcul des résidus $e_i = z_i - (\hat{a} t_i + \hat{b})$ :**
- $e_1 = 0.9 - (0.99 \times 0 + 1.00) = -0.10$
- $e_2 = 2.1 - (0.99 \times 1 + 1.00) = 2.1 - 1.99 = 0.11$
- $e_3 = 2.9 - (0.99 \times 2 + 1.00) = 2.9 - 2.98 = -0.08$
- $e_4 = 4.2 - (0.99 \times 3 + 1.00) = 4.2 - 3.97 = 0.23$
- $e_5 = 4.8 - (0.99 \times 4 + 1.00) = 4.8 - 4.96 = -0.16$
*(Vérification : la somme des résidus est bien nulle : $-0.10 + 0.11 - 0.08 + 0.23 - 0.16 = 0$.)*

**Estimation de la variance du bruit $\sigma^2$ :**
La somme des carrés des résidus est :
$$ \sum e_i^2 = (-0.10)^2 + (0.11)^2 + (-0.08)^2 + (0.23)^2 + (-0.16)^2 = 0.0100 + 0.0121 + 0.0064 + 0.0529 + 0.0256 = 0.1070 $$
L'estimateur sans biais de la variance du bruit utilise $N-2$ degrés de liberté (car on a estimé 2 paramètres, $a$ et $b$) :
$$ \hat{\sigma}^2 = \frac{1}{N-2} \sum_{i=1}^N e_i^2 = \frac{0.1070}{3} \approx 0.03567 $$

**Écart-type sur la pente $\hat{a}$ :**
D'après la question 3, la variance théorique de $\hat{a}$ est $\mathrm{Var}(\hat{a}) = \frac{\sigma^2}{\sum (t_i - \bar{t})^2}$.
Ici, $\bar{t} = 2$, donc $\sum (t_i - \bar{t})^2 = (-2)^2 + (-1)^2 + 0^2 + 1^2 + 2^2 = 10$.
En remplaçant $\sigma^2$ par son estimation $\hat{\sigma}^2$ :
$$ \widehat{\mathrm{Var}}(\hat{a}) = \frac{0.03567}{10} = 0.003567 $$
L'écart-type sur la pente est donc :
$$ \sigma_{\hat{a}} = \sqrt{0.003567} \approx 0.0597 $$
*Conclusion : on peut affirmer que la pente estimée vaut $0.99 \pm 0.06$ (avec un écart-type d'environ 0.06), ce qui montre que l'estimation est relativement précise malgré le bruit.*

## Chapitre 10 — Filtre de Kalman et extensions non linéaires

### Exercice 1 — Filtre de Kalman 1D pour un capteur de position bruité

### Exercice 10.1 — Filtre de Kalman 1D pour un capteur de position bruité

**1. Équations récursives et gain de Kalman**

Dans ce modèle unidimensionnel, les matrices se réduisent à des scalaires : $F=1$, $H=1$, $B=0$. Les cinq équations du filtre de Kalman s'écrivent :

- **Prédiction :**
  $$\hat{x}_{k|k-1} = \hat{x}_{k-1|k-1}$$
  $$P_{k|k-1} = P_{k-1|k-1} + q$$

- **Innovation et sa covariance :**
  $$y_k = z_k - \hat{x}_{k|k-1}$$
  $$S_k = P_{k|k-1} + r$$

- **Gain de Kalman :**
  $$K_k = P_{k|k-1} S_k^{-1} = \frac{P_{k|k-1}}{P_{k|k-1} + r}$$

- **Correction (mise à jour) :**
  $$\hat{x}_{k|k} = \hat{x}_{k|k-1} + K_k y_k$$
  $$P_{k|k} = (1 - K_k) P_{k|k-1}$$

**2. Covariance stationnaire et convergence**

En régime permanent, la covariance postérieure converge vers une valeur constante $P$ telle que $P_{k|k} = P_{k-1|k-1} = P$. 
La covariance prédite est alors $P^- = P + q$.
En injectant dans l'équation de mise à jour :
$$P = (1 - K) P^- = \left(1 - \frac{P^-}{P^- + r}\right) P^- = \frac{r}{P^- + r} P^- = \frac{r(P+q)}{P+q+r}$$
En multipliant les deux côtés par $(P+q+r)$, on obtient :
$$P(P+q+r) = r(P+q) \implies P^2 + qP + rP = rP + rq \implies P^2 + qP - qr = 0$$
Le discriminant de cette équation quadratique est $\Delta = q^2 + 4qr$. La seule solution physiquement acceptable (positive) est :
$$P = \frac{-q + \sqrt{q^2 + 4qr}}{2}$$
Avec $q=0,01$ et $r=1$ :
$$P = \frac{-0,01 + \sqrt{0,0001 + 0,04}}{2} = \frac{-0,01 + \sqrt{0,0401}}{2} \approx \frac{-0,01 + 0,20025}{2} \approx 0,0951$$
Le gain stationnaire associé est :
$$K = \frac{P+q}{P+q+r} = \frac{0,0951 + 0,01}{0,0951 + 0,01 + 1} \approx 0,0951$$
*(Note : on observe que $K = P/r$ dans ce cas précis, ce qui est cohérent avec $P = rK$.)*

**Vérification de la convergence depuis $P_0 = 5$ :**
- $k=1$ : $P^- = 5,01$, $K_1 = 5,01/6,01 \approx 0,834$, $P_1 = (1-0,834) \times 5,01 \approx 0,834$.
- $k=2$ : $P^- = 0,844$, $K_2 \approx 0,458$, $P_2 \approx 0,458$.
- $k=3$ : $P^- = 0,468$, $K_3 \approx 0,319$, $P_3 \approx 0,319$.
La suite décroît rapidement et se stabilise autour de $0,0951$ en une dizaine d'itérations.

**3. Implémentation et tracés attendus**

*Démarche attendue :*
1. Générer la vérité terrain $x_k$ sur 200 pas : $x_0=0$, $x_k = x_{k-1} + w_k$ avec $w_k \sim \mathcal{N}(0, 0,01)$.
2. Générer les mesures $z_k = x_k + v_k$ avec $v_k \sim \mathcal{N}(0, 1)$.
3. Initialiser le filtre (par exemple $\hat{x}_0 = z_0$ et $P_0 = 5$) et itérer les équations.

*Observations sur le graphique :*
- **$x_k$ (vérité)** évolue lentement (marche aléatoire de faible variance).
- **$z_k$ (mesures)** apparaît comme un nuage de points très dispersé autour de $x_k$ (bruit fort, $\sigma=1$).
- **$\hat{x}_k$ (estimation)** est une courbe lisse qui suit fidèlement la tendance de $x_k$ en filtrant le bruit haute fréquence.
- **Bande de confiance $\hat{x}_k \pm \sqrt{P_{k|k}}$** : elle part de $\pm \sqrt{5} \approx \pm 2,24$ et se resserre rapidement pour converger vers $\pm \sqrt{0,0951} \approx \pm 0,308$. Cette bande englobe la vérité terrain la plupart du temps, confirmant la cohérence statistique de l'estimateur.

**4. Cas d'un capteur presque parfait ($r=10^{-6}$)**

*Conditionnement de $S$ :*
$S_k = P_{k|k-1} + 10^{-6}$. Lorsque $P^-$ devient petit, $S_k \approx 10^{-6}$. La division par $S_k$ expose le filtre aux erreurs d'arrondi en virgule flottante (précision machine $\sim 10^{-16}$).

*Perte de positivité (équivalent de la symétrie en 1D) :*
Avec la formule naive $P^+ = (1-K)P^-$, le gain $K = P^-/(P^-+r)$ est extrêmement proche de $1$. En arithmétique flottante, $1-K$ peut être évalué à une valeur légèrement négative (par exemple $-10^{-17}$), ce qui rend $P^+$ négatif. Une variance négative est une aberration qui fera diverger ou planter le filtre aux itérations suivantes.

*Forme de Joseph :*
$$P^+ = (1-K)^2 P^- + K^2 r$$
Même si l'erreur d'arrondi fait que le $K$ calculé n'est pas exactement le gain optimal, cette forme est une somme de termes positifs. Elle garantit $P^+ \ge 0$ par construction. Si $K \approx 1$, on obtient $P^+ \approx 0 \cdot P^- + 1 \cdot r = r = 10^{-6} > 0$. La stabilité numérique est ainsi préservée.

**5. Rejet de mesure aberrante (porte de Mahalanobis)**

*La statistique :*
La distance de Mahalanobis en 1D est $d_k^2 = \frac{y_k^2}{S_k}$.
Sous l'hypothèse que le modèle est correct et les bruits gaussiens, l'innovation normalisée $y_k / \sqrt{S_k}$ suit une loi normale centrée réduite $\mathcal{N}(0,1)$. Par conséquent, $d_k^2$ suit une loi du khi-deux à 1 degré de liberté : $\chi^2(1)$.

*Choix de $\gamma$ :*
- Pour un seuil de confiance à 95 % (risque de 5 % de rejeter une mesure valide), $\gamma \approx 3,84$.
- Pour un seuil à 99 %, $\gamma \approx 6,63$.
- Pour un seuil à 99,9 %, $\gamma \approx 10,83$.

*Discussion :*
En pratique, on choisit souvent $\gamma$ entre $6$ et $10$ pour éviter les faux rejets trop fréquents qui dégraderaient l'estimation en ignorant des mesures valides mais situées dans les queues de la distribution gaussienne.
Si $d_k^2 > \gamma$, la mesure est considérée comme aberrante (*outlier*) : on saute l'étape de correction ($\hat{x}_{k|k} = \hat{x}_{k|k-1}$ et $P_{k|k} = P_{k|k-1}$).
Cela protège le filtre d'un biais soudain ou d'une variance explosive due à un capteur défaillant. Cependant, si le système subit une vraie manœuvre brutale non modélisée par $Q$, l'innovation sera grande et la mesure sera rejetée à tort. Le filtre restera alors aveugle à la nouvelle réalité. C'est pourquoi l'ajout d'une logique d'adaptation de $Q$ ou d'un compteur de rejets consécutifs (pour forcer la réinitialisation du filtre ou augmenter $Q$ dynamiquement) est souvent nécessaire en complément de cette porte de validation.

## Chapitre 11 — Localisation et SLAM : où suis-je, et où sont les autres ?

### Exercice 1 — Simuler une odométrie différentielle et observer la dérive angulaire

## Objectif de l'exercice

Cet exercice illustre la fragilité de l'odométrie différentielle face aux erreurs de calibration. On cherche à montrer qu'une erreur **différentielle** (asymétrique entre les deux roues) produit une dérive angulaire bien plus grave qu'une erreur **commune** (identique sur les deux roues), qui ne fait que changer l'échelle de la trajectoire.

---

## 1. Données et équations de référence

On reprend les notations de la section 11.1 :

- Rayon nominal : $r = 0{,}10\ \mathrm{m}$
- Empattement : $L = 0{,}50\ \mathrm{m}$
- Commande : $v = 0{,}40\ \mathrm{m/s}$, $\omega = 0{,}30\ \mathrm{rad/s}$
- Durée : $T = 60\ \mathrm{s}$
- Pas d'intégration : on choisit $\Delta t$ petit (par exemple $0{,}01\ \mathrm{s}$) pour que l'approximation du « milieu de tour » soit fidèle.

Les vitesses linéaires des roues sont :
$$
v_R = v + \frac{\omega L}{2} = 0{,}40 + \frac{0{,}30 \times 0{,}50}{2} = 0{,}475\ \mathrm{m/s},
$$
$$
v_L = v - \frac{\omega L}{2} = 0{,}40 - 0{,}075 = 0{,}325\ \mathrm{m/s}.
$$

À chaque pas, le modèle d'intégration du chapitre s'écrit :
$$
\begin{aligned}
x_{k+1} &= x_k + v\Delta t \cos\!\left(\theta_k+\frac{\Delta\theta}{2}\right), \\
y_{k+1} &= y_k + v\Delta t \sin\!\left(\theta_k+\frac{\Delta\theta}{2}\right), \\
\theta_{k+1} &= \theta_k + \Delta\theta,
\end{aligned}
$$
avec $\Delta\theta = \omega\Delta t$.

---

## 2. Trajectoire réelle (référence)

Puisque $v$ et $\omega$ sont constants, la trajectoire est un cercle de rayon :
$$
R = \frac{v}{\omega} = \frac{0{,}40}{0{,}30} = \frac{4}{3} \approx 1{,}333\ \mathrm{m}.
$$

À $t=60\ \mathrm{s}$ :
$$
\theta(60) = \omega T = 0{,}30 \times 60 = 18\ \mathrm{rad}.
$$

En partant de $(0,0,0)$ et en intégrant le mouvement circulaire :
$$
x(60) = R\sin(18) \approx 1{,}333 \times (-0{,}7510) \approx -1{,}001\ \mathrm{m},
$$
$$
y(60) = R\bigl(1 - \cos(18)\bigr) \approx 1{,}333 \times (1 - 0{,}6603) \approx 0{,}453\ \mathrm{m}.
$$

Le robot a effectué $18/(2\pi) \approx 2{,}86$ tours ; il se trouve à environ $1{,}00\ \mathrm{m}$ à gauche de son point de départ et $0{,}45\ \mathrm{m}$ devant, avec un cap final $\theta = 18\ \mathrm{rad}$.

---

## 3. Cas A — Erreur différentielle : $+0{,}5\%$ à droite, $-0{,}5\%$ à gauche

### 3.1 Modélisation de l'erreur de calibration

L'erreur de calibration signifie que l'algorithme **utilise** des rayons erronés pour convertir les mesures d'encodeurs en vitesses. Les roues réelles ont bien le rayon $r=0{,}10\ \mathrm{m}$, mais l'algorithme croit que :
$$
r_R^{\mathrm{algo}} = r(1+0{,}005) = 0{,}1005\ \mathrm{m},\qquad
r_L^{\mathrm{algo}} = r(1-0{,}005) = 0{,}0995\ \mathrm{m}.
$$

Les encodeurs mesurent les vitesses angulaires réelles des roues :
$$
\omega_R = \frac{v_R}{r} = \frac{0{,}475}{0{,}10} = 4{,}75\ \mathrm{rad/s},\qquad
\omega_L = \frac{v_L}{r} = \frac{0{,}325}{0{,}10} = 3{,}25\ \mathrm{rad/s}.
$$

L'algorithme calcule les vitesses estimées en appliquant ses mauvais rayons :
$$
v_R^{\mathrm{est}} = r_R^{\mathrm{algo}}\,\omega_R = 0{,}1005 \times 4{,}75 = 0{,}47738\ \mathrm{m/s},
$$
$$
v_L^{\mathrm{est}} = r_L^{\mathrm{algo}}\,\omega_L = 0{,}0995 \times 3{,}25 = 0{,}32338\ \mathrm{m/s}.
$$

### 3.2 Vitesses et vitesse angulaire estimées

$$
v^{\mathrm{est}} = \frac{v_R^{\mathrm{est}} + v_L^{\mathrm{est}}}{2}
= \frac{0{,}47738 + 0{,}32338}{2} \approx 0{,}40038\ \mathrm{m/s},
$$
$$
\omega^{\mathrm{est}} = \frac{v_R^{\mathrm{est}} - v_L^{\mathrm{est}}}{L}
= \frac{0{,}47738 - 0{,}32338}{0{,}50} = \frac{0{,}15400}{0{,}50} = 0{,}3080\ \mathrm{rad/s}.
$$

Les erreurs systématiques sont :
$$
\delta v = v^{\mathrm{est}} - v \approx +0{,}0004\ \mathrm{m/s}\quad\text{(quasi nulle)},
$$
$$
\delta\omega = \omega^{\mathrm{est}} - \omega = +0{,}008\ \mathrm{rad/s}.
$$

### 3.3 Vérification analytique (formule du chapitre)

La formule proposée dans l'énoncé donne directement :
$$
\delta\omega \approx \frac{(+0{,}005)\,v_R - (-0{,}005)\,v_L}{L}
= \frac{0{,}005\,(v_R + v_L)}{L}
= \frac{0{,}005 \times 0{,}800}{0{,}50}
= 0{,}008\ \mathrm{rad/s}.
$$

On retrouve exactement la valeur calculée. L'erreur angulaire accumulée après $60\ \mathrm{s}$ vaut donc :
$$
\boxed{\delta\theta(60) = \delta\omega \times 60 = 0{,}008 \times 60 = 0{,}48\ \mathrm{rad} \approx 27{,}5°.}
$$

### 3.4 Position estimée à $t=60\ \mathrm{s}$

L'algorithme intègre un cercle de rayon $R^{\mathrm{est}} = v^{\mathrm{est}}/\omega^{\mathrm{est}} \approx 0{,}40038/0{,}308 \approx 1{,}300\ \mathrm{m}$ et d'angle final $\theta^{\mathrm{est}}(60) = 0{,}308 \times 60 = 18{,}48\ \mathrm{rad}$ :
$$
x^{\mathrm{est}}(60) \approx 1{,}300 \times \sin(18{,}48) \approx 1{,}300 \times (-0{,}361) \approx -0{,}470\ \mathrm{m},
$$
$$
y^{\mathrm{est}}(60) \approx 1{,}300 \times (1 - \cos(18{,}48)) \approx 1{,}300 \times 0{,}068 \approx 0{,}088\ \mathrm{m}.
$$

### 3.5 Écarts finaux

$$
\Delta x = x^{\mathrm{est}} - x \approx -0{,}470 - (-1{,}001) \approx +0{,}53\ \mathrm{m},
$$
$$
\Delta y = y^{\mathrm{est}} - y \approx 0{,}088 - 0{,}453 \approx -0{,}37\ \mathrm{m},
$$
$$
\Delta\theta \approx +0{,}48\ \mathrm{rad} \approx 27{,}5°.
$$

Distance d'erreur finale :
$$
\boxed{\sqrt{\Delta x^2 + \Delta y^2} \approx 0{,}64\ \mathrm{m}.}
$$

**Ce qu'on observe sur le graphe** : les deux trajectoires partent tangentes, mais l'estimée s'écarte progressivement en spiralant vers l'intérieur (rayon plus petit et rotation plus rapide). Après près de trois tours, l'écart de position dépasse largement la moitié d'un mètre.

---

## 4. Cas B — Erreur commune : $+0{,}5\%$ sur les deux roues

### 4.1 Calcul

Cette fois, $r_R^{\mathrm{algo}} = r_L^{\mathrm{algo}} = r(1+0{,}005) = 0{,}1005\ \mathrm{m}$ :
$$
v_R^{\mathrm{est}} = 0{,}1005 \times 4{,}75 = 0{,}47738\ \mathrm{m/s},\qquad
v_L^{\mathrm{est}} = 0{,}1005 \times 3{,}25 = 0{,}32663\ \mathrm{m/s}.
$$
$$
v^{\mathrm{est}} = \frac{0{,}47738 + 0{,}32663}{2} \approx 0{,}4020\ \mathrm{m/s},\qquad
\omega^{\mathrm{est}} = \frac{0{,}47738 - 0{,}32663}{0{,}50} \approx 0{,}3015\ \mathrm{rad/s}.
$$

Les erreurs systématiques sont :
$$
\delta v = +0{,}002\ \mathrm{m/s}\quad(+0{,}5\%),
$$
$$
\delta\omega = +0{,}0015\ \mathrm{rad/s}.
$$

### 4.2 Dérive angulaire

$$
\boxed{\delta\theta(60) = 0{,}0015 \times 60 = 0{,}09\ \mathrm{rad} \approx 5{,}2°.}
$$

Comparée aux $27{,}5°$ du cas A, la dérive angulaire est **cinq fois plus petite** pour la même amplitude d'erreur sur les rayons.

### 4.3 Position estimée

Le rayon du cercle estimé vaut $R^{\mathrm{est}} = 0{,}4020/0{,}3015 \approx 1{,}333\ \mathrm{m}$, soit exactement le même rayon que la trajectoire réelle — c'est prévisible, car le rapport $v/\omega$ est invariant par multiplication commune des deux vitesses de roue. L'angle final vaut $\theta^{\mathrm{est}}(60) \approx 18{,}09\ \mathrm{rad}$, d'où :
$$
x^{\mathrm{est}}(60) \approx -0{,}92\ \mathrm{m},\qquad y^{\mathrm{est}}(60) \approx 0{,}37\ \mathrm{m}.
$$

Distance d'erreur finale :
$$
\boxed{\sqrt{\Delta x^2 + \Delta y^2} \approx 0{,}12\ \mathrm{m}.}
$$

---

## 5. Conclusion — erreur d'échelle vs erreur différentielle

| | Cas A (différentiel $\pm 0{,}5\%$) | Cas B (commun $+0{,}5\%$) |
|---|---|---|
| $\delta v$ | $\approx 0$ | $+0{,}002\ \mathrm{m/s}$ |
| $\delta\omega$ | $+0{,}008\ \mathrm{rad/s}$ | $+0{,}0015\ \mathrm{rad/s}$ |
| $\delta\theta(60)$ | $0{,}48\ \mathrm{rad}$ ($27{,}5°$) | $0{,}09\ \mathrm{rad}$ ($5{,}2°$) |
| Erreur de position | $\approx 0{,}64\ \mathrm{m}$ | $\approx 0{,}12\ \mathrm{m}$ |

**Deux enseignements à retenir :**

1. **Une erreur commune** sur les deux rayons produit une erreur d'échelle sur la distance parcourue, mais le rapport $v/\omega$ — donc le rayon de courbure et le cap — reste presque correct. La trajectoire estimée est une version légèrement agrandie ou rétrécie de la trajectoire réelle.

2. **Une erreur différentielle** entre roues droite et gauche se répercute directement sur $\omega$ via la division par $L$. Comme $\omega$ est intégré, la dérive angulaire croît linéairement avec le temps ; en se propageant dans les termes $\cos(\theta)$ et $\sin(\theta)$, elle fait tourner toute la trajectoire estimée et produit un écart de position qui, lui, peut croître de manière quasi linéaire sur plusieurs tours.

C'est exactement ce que souligne le chapitre : *l'empattement importe autant que le rayon*, et l'odométrie différentielle est **beaucoup plus sensible à une asymétrie gauche/droite** qu'à une erreur d'échelle globale. Sur une boucle fermée, la dérive angulaire devient l'ennemi principal : elle transforme un écart de fermeture de quelques centimètres en divergence de plusieurs dizaines de centimètres.

---

## 6. Erreurs fréquentes à éviter

- **Confondre l'erreur sur le rayon physique et l'erreur de calibration.** Ici, les roues sont bonnes ; c'est le paramètre $r$ utilisé par l'algorithme qui est faux. Inverser les rôles change le signe de $\delta\omega$.
- **Oublier le terme $\theta_k + \Delta\theta/2$** dans l'intégration : sur une courbe prononcée (ici près de trois tours), l'approximation naïve $x_{k+1} = x_k + v\Delta t\cos\theta_k$ accumule une erreur supplémentaire qui parasite l'observation de la dérive de calibration.
- **Utiliser un pas $\Delta t$ trop grand** (par exemple $1\ \mathrm{s}$) : l'erreur numérique d'intégration peut alors devenir du même ordre que l'erreur de calibration, et fausser la comparaison analytique.
- **Ne pas vérifier l'ordre de grandeur** : $\delta\omega \sim 10^{-2}\ \mathrm{rad/s}$ pour une erreur relative de $5\times 10^{-3}$ est typique. Un résultat de $1\ \mathrm{rad/s}$ signalerait une faute de facteur $L$ ou de conversion pourcentage/décimal.

## Chapitre 12 — Redondance, vote et détection de pannes capteur

### Exercice 1 — Vote médian, intrusion de dérive et estimation de pente

**Contexte et données de l'exercice**
On considère trois capteurs mesurant une grandeur physique de référence $x = 20,00$.
- Le capteur A présente un biais positif constant : $y_A = 20,06$.
- Le capteur B présente un biais négatif constant : $y_B = 19,98$.
- Le capteur C subit une dérive linéaire modélisée par $y_C(k) = 19,90 + 0,01 \times k$, où $k$ est l'indice de l'échantillon.

---

### Question 1 : Médianes, dispersion et erreurs
Pour chaque valeur de $k$, on trie les trois mesures et on applique l'opérateur `med3`. La dispersion est définie par $\Delta = \max(y_i) - \min(y_i)$. L'erreur absolue est $|\text{med3} - x|$.

- **$k = 0$** : $y_C = 19,90$. Tri : $19,90 \ ; \ 19,98 \ ; \ 20,06$.
  Médiane = $19,98$. $\Delta = 20,06 - 19,90 = 0,16$. Erreur = $0,02$.
- **$k = 8$** : $y_C = 19,98$. Tri : $19,98 \ ; \ 19,98 \ ; \ 20,06$.
  Médiane = $19,98$. $\Delta = 20,06 - 19,98 = 0,08$. Erreur = $0,02$.
- **$k = 12$** : $y_C = 20,02$. Tri : $19,98 \ ; \ 20,02 \ ; \ 20,06$.
  Médiane = $20,02$. $\Delta = 20,06 - 19,98 = 0,08$. Erreur = $0,02$.
- **$k = 16$** : $y_C = 20,06$. Tri : $19,98 \ ; \ 20,06 \ ; \ 20,06$.
  Médiane = $20,06$. $\Delta = 20,06 - 19,98 = 0,08$. Erreur = $0,06$.
- **$k = 20$** : $y_C = 20,10$. Tri : $19,98 \ ; \ 20,06 \ ; \ 20,10$.
  Médiane = $20,06$. $\Delta = 20,10 - 19,98 = 0,12$. Erreur = $0,06$.

---

### Question 2 : Intervalle d'intrusion et paradoxe de la dispersion
Le capteur C s'insinue dans le vote médian lorsqu'il devient la valeur centrale, c'est-à-dire lorsqu'il se situe strictement entre les mesures des capteurs A et B :
$$y_B < y_C(k) < y_A \implies 19,98 < 19,90 + 0,01\,k < 20,06$$
$$0,08 < 0,01\,k < 0,16 \implies 8 < k < 16$$
L'intervalle d'intrusion est donc $k \in \ ]8 \ ; \ 16[$.

**Analyse critique (paradoxe de $\Delta$)** :
Avant l'intrusion ($k=0$), la dispersion est maximale ($\Delta = 0,16$) et le capteur C est clairement identifié comme aberrant. Pendant l'intrusion ($k=8$ à $k=16$), la dispersion $\Delta$ chute à $0,08$, ce qui peut faussement rassurer un superviseur basé uniquement sur un seuil de dispersion. Le vote médian élimine la valeur aberrante tant que celle-ci reste à l'extérieur de l'intervalle formé par les autres capteurs. Dès qu'elle y pénètre, elle est adoptée silencieusement.

De plus, il est exagéré d'affirmer que le vote fournissait une estimation parfaitement saine avant l'intrusion : à $k=0$ comme à $k=12$, l'erreur absolue du vote vaut $0,02$ (car le vote adopte le biais de B puis celui de C). Le vote médian protège contre les fautes franches, mais ne garantit pas l'exactitude si les capteurs dits sains sont eux-mêmes biaisés.

---

### Question 3 : Estimation de la pente par moindres carrés
Sur la fenêtre temporelle $j \in \{1, 2, \dots, 12\}$, on cherche à estimer la pente de dérive du capteur C.
L'estimateur des moindres carrés pour la pente $\hat{a}$ d'une série $(j, y_j)$ s'écrit correctement :
$$\hat{a} = \frac{\sum_{j=1}^{N} (j - \bar{j})(y_j - \bar{y})}{\sum_{j=1}^{N} (j - \bar{j})^2}$$
où $\bar{j} = \frac{N+1}{2}$. Pour $N=12$, $\bar{j} = 6,5$.

Calculons la variation réelle sur cet intervalle :
$$y_C(12) - y_C(1) = 20,02 - 19,91 = 0,11$$
La variation totale est de $0,11$ (et non $0,12$ comme une lecture rapide pourrait le laisser croire par confusion avec l'indice de fin). Puisque la dérive est parfaitement linéaire ($y_C(j) = 19,90 + 0,01\,j$), l'estimateur des moindres carrés redonne exactement la pente théorique :
$$\hat{a} = \frac{0,01 \sum_{j=1}^{12} (j - 6,5)^2}{\sum_{j=1}^{12} (j - 6,5)^2} = 0,01 \text{ par échantillon.}$$

---

### Question 4 : Intégration dans une architecture DIA
Cet exercice illustre plusieurs limites fondamentales rappelées dans le chapitre :

1. **Le vote fournit une valeur, pas un diagnostic.** On ne substitue pas un mécanisme de résidus à un mécanisme de vote, on les superpose. Un test de dispersion $\Delta$ seul est insuffisant car il s'effondre lors de l'intrusion. Il faut maintenir des résidus analytiques ou temporels (comme la pente $\hat{a}$ estimée ci-dessus) pour détecter la dérive avant qu'elle ne contamine la médiane.
2. **Budget temporel.** La détection de cette dérive lente doit s'inscrire dans le budget global du système : $t_{\text{détection}} + t_{\text{confirmation}} + t_{\text{isolation}} + t_{\text{bascule}} + t_{\text{action}} < t_{\text{danger}}$. Une dérive de $0,01$ par échantillon laisse heureusement le temps d'accumuler de l'évidence (par exemple via un test CUSUM ou l'estimation de pente) avant que l'erreur ne devienne critique.
3. **Mode dégradé.** Une fois le capteur C isolé, son exclusion (Niveau 2) impose de recalculer la matrice de covariance de la fusion, sous peine de conserver un filtre optimiste. Si l'exclusion mène à un mode dégradé (Niveau 4), celui-ci doit être spécifié à l'avance avec ses conditions d'entrée, ses actions et son délai minimal de maintien.

## Chapitre 13 — De la boucle ouverte à la boucle fermée

### Exercice 1 — Comparer en simulation la réponse à un échelon en boucle ouverte et fermée

## Exercice 1 — Corrigé détaillé

**Données.** Procédé nominal $P(s)=\dfrac{1}{s+1}$, procédé dérivé $P'(s)=\dfrac{1{,}2}{s+1}$, consigne échelon $r(t)=1$ pour $t\ge 0$, soit $R(s)=\dfrac{1}{s}$. Retour unitaire $H=1$ lorsqu'on ferme la boucle.

---

### Question 1 — Boucle ouverte avec le procédé nominal

En boucle ouverte, $u(t)=r(t)$, donc $U(s)=R(s)=1/s$. La sortie vaut

$$Y(s)=P(s)\,U(s)=\frac{1}{s+1}\cdot\frac{1}{s}=\frac{1}{s(s+1)}.$$

**Décomposition en éléments simples.** On écrit

$$\frac{1}{s(s+1)}=\frac{A}{s}+\frac{B}{s+1}.$$

En multipliant par $s$ puis en posant $s=0$ : $A=1$. En multipliant par $(s+1)$ puis $s=-1$ : $B=-1$. Donc

$$Y(s)=\frac{1}{s}-\frac{1}{s+1}.$$

**Retour temporel** (tables usuelles, $\mathcal{L}^{-1}\{1/s\}=1$ et $\mathcal{L}^{-1}\{1/(s+1)\}=e^{-t}$) :

$$\boxed{y(t)=1-e^{-t},\qquad t\ge 0.}$$

**Allure de la réponse.** Courbe exponentielle partant de $y(0)=0$, avec une tangente initiale de pente $1$, qui se sature asymptotiquement. La constante de temps du procédé vaut $T=1\,\text{s}$ : à $t=T$, $y=1-e^{-1}\approx 0{,}632$ ; à $t=3T$, $y\approx 0{,}950$ ; à $t=5T$, $y\approx 0{,}993$.

**Valeur finale.** Par le théorème de la valeur finale (applicable car le pôle de $sY(s)$ est en $s=-1$, donc à partie réelle strictement négative) :

$$y(\infty)=\lim_{s\to 0}s\,Y(s)=\lim_{s\to 0}\frac{1}{s+1}=1.$$

On retrouve le résultat attendu : le gain statique de $P$ vaut $P(0)=1$, et comme $u(\infty)=1$, on a bien $y(\infty)=P(0)\cdot u(\infty)=1$. La consigne est atteinte — *mais uniquement parce que le modèle est exact*.

---

### Question 2 — Dérive de gain de 20 % en boucle ouverte

Le procédé réel est désormais $P'(s)=\dfrac{1{,}2}{s+1}$. La commande, elle, n'a pas changé : $u(t)=r(t)=1$, donc $U(s)=1/s$.

$$Y'(s)=\frac{1{,}2}{s+1}\cdot\frac{1}{s}=1{,}2\left(\frac{1}{s}-\frac{1}{s+1}\right)\quad\Longrightarrow\quad y'(t)=1{,}2\,(1-e^{-t}).$$

Valeur finale :

$$\boxed{y'(\infty)=1{,}2.}$$

**Erreur relative par rapport à la consigne** ($r=1$) :

$$\varepsilon_\text{rel}=\frac{y'(\infty)-r}{r}=\frac{1{,}2-1}{1}=0{,}20=\mathbf{20\,\%}.$$

**Commentaire.** L'erreur de modèle (20 % sur le gain statique du procédé) se retrouve *intégralement* sur la sortie. C'est exactement ce que prédit la relation du chapitre :

$$\frac{\Delta y}{y}=\frac{\Delta P}{P}+\frac{\Delta \alpha}{\alpha}.$$

Ici $\alpha=1$ (pas d'erreur de commande), donc $\Delta y/y=\Delta P/P=20\,\%$. En boucle ouverte, la sensibilité vaut **un** : rien n'atténue la dérive du procédé.

---

### Question 3 — Fermeture de la boucle avec correcteur proportionnel

On referme la boucle : $C(s)=K$, $H=1$. Le procédé est le nominal $P(s)=1/(s+1)$. Le gain de boucle vaut

$$L(s)=C(s)P(s)=\frac{K}{s+1}.$$

**Fonction de transfert en boucle fermée** (formule $T=L/(1+L)$) :

$$T(s)=\frac{\dfrac{K}{s+1}}{1+\dfrac{K}{s+1}}=\frac{K}{s+1+K}=\frac{K}{1+K}\cdot\frac{1}{1+s\,\dfrac{1}{1+K}}.$$

On lit directement la forme canonique du premier ordre :

- **Gain statique en BF** : $T(0)=\dfrac{K}{1+K}$.
- **Erreur statique** sur un échelon unitaire : $e(\infty)=r-y(\infty)=1-\dfrac{K}{1+K}=\dfrac{1}{1+K}$.
- **Constante de temps en BF** : $\tau_\text{cl}=\dfrac{1}{1+K}$.
- **Pôle en BF** : $s=-\dfrac{1+K}{1}=-\,(1+K)$, déplacé vers la gauche par rapport au pôle en BO ($s=-1$) : la boucle est plus rapide.

**Application numérique.**

| $K$ | $y(\infty)$ | $e(\infty)$ | $\tau_\text{cl}$ (s) | Pôle BF (rad/s) |
|-----|------------|-------------|---------------------|------------------|
| 4   | $4/5=0{,}80$ | $1/5=0{,}20$ | $1/5=0{,}20$ | $-5$ |
| 9   | $9/10=0{,}90$ | $1/10=0{,}10$ | $1/10=0{,}10$ | $-10$ |

**Commentaire.** Augmenter $K$ réduit simultanément l'erreur statique et la constante de temps (la boucle est plus précise *et* plus rapide). Mais $y(\infty)$ reste strictement inférieur à 1 : avec un correcteur purement proportionnel, l'erreur statique n'est jamais nulle — il faudrait $K\to\infty$, ce qui est irréaliste. Pour annuler $e(\infty)$, il faut introduire une **action intégrale** (chapitre 15).

---

### Question 4 — Effet d'une perturbation à l'entrée du procédé

On se place avec le procédé dérivé $P'(s)=\dfrac{1{,}2}{s+1}$ et $C=K=4$. Une perturbation $d_u(t)=0{,}3$ (échelon) est injectée à l'entrée du procédé à $t=5\,\text{s}$. En régime permanent après la perturbation, le transitoire initial est éteint et on peut raisonner en statique ($s=0$).

#### 4.a — En boucle ouverte

La commande reste $u=r=1$. La sortie du procédé vaut $y=P'\,(u+d_u)$, donc en régime permanent

$$y_\text{BO}(\infty)=P'(0)\cdot(u+d_u)=1{,}2\times(1+0{,}3)=1{,}2\times 1{,}3=1{,}56.$$

Sans perturbation, on avait $y_\text{BO,sans\,d}(\infty)=1{,}2$ (question 2). L'écart permanent induit par la perturbation vaut donc

$$\boxed{\Delta y_\text{BO}=1{,}56-1{,}2=0{,}36.}$$

Cohérent avec la formule : l'effet de $d_u$ sur $y$ en BO vaut $P'(0)\cdot d_u=1{,}2\times 0{,}3=0{,}36$.

#### 4.b — En boucle fermée

Avec retour unitaire et $C=K=4$, le gain de boucle en régime permanent vaut

$$L(0)=K\cdot P'(0)=4\times 1{,}2=4{,}8,\qquad 1+L(0)=5{,}8.$$

D'après le chapitre (section 13.3), une perturbation à l'entrée du procédé est transmise à la sortie par la fonction $P'S=P'/(1+L)$ :

$$\Delta y_\text{BF}=\frac{P'(0)}{1+L(0)}\cdot d_u=\frac{1{,}2}{5{,}8}\times 0{,}3=\frac{0{,}36}{5{,}8}\approx 0{,}062.$$

$$\boxed{\Delta y_\text{BF}\approx 0{,}062.}$$

**Facteur d'atténuation.** Le retour divise l'effet de la perturbation par $1+L(0)=5{,}8$ :

$$\frac{\Delta y_\text{BO}}{\Delta y_\text{BF}}=1+L(0)=5{,}8.$$

**Commentaire.**
- Le retour réduit l'effet de la perturbation d'un facteur proche de 6. Avec $K=9$, ce facteur passerait à $1+9\times 1{,}2=11{,}8$.
- *Point de vigilance.* Une lecture rapide pourrait utiliser $1+K=5$ comme facteur d'atténuation ; c'est une approximation qui revient à supposer $P'(0)=1$. La formule correcte fait intervenir le **gain de boucle** $L(0)=K\,P'(0)$, et non le seul gain du correcteur. C'est une illustration concrète de l'avertissement du chapitre : une boucle fermée n'est performante que parce que $L$ est grand, pas simplement parce que $K$ l'est.
- En régime permanent, la sortie BF avec perturbation vaut $y_\text{BF}(\infty)=T(0)\cdot 1+\Delta y_\text{BF}=\dfrac{4{,}8}{5{,}8}+0{,}062\approx 0{,}828+0{,}062=0{,}890$, à comparer à $1{,}56$ en BO : l'écart à la consigne passe de $0{,}56$ à $0{,}11$, soit une division par 5 environ.

### Exercice 2 — Fonction de transfert en boucle fermée d'un procédé du premier ordre

## Exercice 2 — Corrigé détaillé

**Données.** Procédé du premier ordre $P(s)=\dfrac{K_p}{\tau s+1}$, capteur parfait $H(s)=1$. On étudie deux correcteurs : proportionnel $C(s)=K_c$, puis proportionnel–intégral $C(s)=K_c+\dfrac{K_i}{s}$.

---

### Question 1 — Correcteur proportionnel $C=K_c$

**Gain de boucle** :

$$L(s)=C(s)P(s)=\frac{K_p\,K_c}{\tau s+1}.$$

**Fonction de transfert en boucle fermée** (règle $G/(1+GH)$ avec $G=L$, $H=1$) :

$$T(s)=\frac{L}{1+L}=\frac{\dfrac{K_pK_c}{\tau s+1}}{1+\dfrac{K_pK_c}{\tau s+1}}=\frac{K_pK_c}{\tau s+1+K_pK_c}.$$

On met sous forme canonique en factorisant $(1+K_pK_c)$ au dénominateur :

$$\boxed{T(s)=\frac{\dfrac{K_pK_c}{1+K_pK_c}}{1+s\,\dfrac{\tau}{1+K_pK_c}}.}$$

On lit alors directement :

- **Gain continu** (statique en BF) :

$$T(0)=\frac{K_pK_c}{1+K_pK_c}<1.$$

- **Pôle en boucle fermée** : racine du dénominateur $\tau s+1+K_pK_c=0$, soit

$$\boxed{s_\text{cl}=-\,\frac{1+K_pK_c}{\tau}.}$$

Le pôle en boucle ouverte était $s_\text{ol}=-1/\tau$. Le retour l'a déplacé vers la gauche d'un facteur $(1+K_pK_c)$ : la boucle fermée est **plus rapide** d'autant.

- **Constante de temps en BF** : $\tau_\text{cl}=\dfrac{\tau}{1+K_pK_c}$.
- **Erreur statique** sur un échelon unitaire : $e(\infty)=1-T(0)=\dfrac{1}{1+K_pK_c}=\dfrac{1}{1+L(0)}$. L'erreur n'est jamais nulle avec un simple gain.

---

### Question 2 — Correcteur proportionnel–intégral (PI)

On pose

$$C(s)=K_c+\frac{K_i}{s}=\frac{K_c\,s+K_i}{s}.$$

**Gain de boucle** :

$$L(s)=C(s)P(s)=\frac{K_p\,(K_c s+K_i)}{s\,(\tau s+1)}.$$

**Fonction de transfert en boucle fermée** :

$$T(s)=\frac{L}{1+L}=\frac{\dfrac{K_p(K_c s+K_i)}{s(\tau s+1)}}{1+\dfrac{K_p(K_c s+K_i)}{s(\tau s+1)}}=\frac{K_p(K_c s+K_i)}{s(\tau s+1)+K_p(K_c s+K_i)}.$$

On développe le dénominateur :

$$s(\tau s+1)+K_p(K_c s+K_i)=\tau s^2+s+K_pK_c\,s+K_pK_i=\tau s^2+(1+K_pK_c)s+K_pK_i.$$

D'où

$$\boxed{T(s)=\frac{K_p\,K_c\,s+K_p\,K_i}{\tau s^2+(1+K_pK_c)s+K_pK_i}.}$$

**Polynôme caractéristique.** Pour l'écrire sous la forme $s^2+a_1 s+a_0$, on divise par $\tau$ :

$$s^2+\frac{1+K_pK_c}{\tau}\,s+\frac{K_pK_i}{\tau}=0.$$

Par identification :

$$\boxed{a_1=\frac{1+K_pK_c}{\tau},\qquad a_0=\frac{K_pK_i}{\tau}.}$$

**Identification à la forme canonique du second ordre** $s^2+2\zeta\omega_n s+\omega_n^2$ :

$$\omega_n=\sqrt{a_0}=\sqrt{\frac{K_pK_i}{\tau}},\qquad 2\zeta\omega_n=a_1\quad\Longrightarrow\quad \zeta=\frac{a_1}{2\omega_n}=\frac{1+K_pK_c}{2\sqrt{\tau\,K_pK_i}}.$$

---

### Question 3 — Gain continu et rejet de perturbation

**Gain continu de $T$.** On évalue $T(s)$ en $s=0$ :

$$T(0)=\frac{K_p\cdot 0+K_pK_i}{\tau\cdot 0+(1+K_pK_c)\cdot 0+K_pK_i}=\frac{K_pK_i}{K_pK_i}=1.$$

$$\boxed{T(0)=1.}$$

**Pourquoi ?** Le correcteur PI contient un terme intégral $K_i/s$ dont le gain statique est infini : $L(0)\to\infty$, donc $T(0)=L(0)/(1+L(0))\to 1$. L'erreur statique est rigoureusement nulle en poursuite d'un échelon de consigne.

**Perturbation à l'entrée du procédé.** Une perturbation $d_u$ ajoutée à l'entrée de $P$ se transmet à la sortie par la fonction $P/(1+L)=P\,S$ (section 13.3). Calculons-la :

$$\frac{P}{1+L}=\frac{\dfrac{K_p}{\tau s+1}}{1+\dfrac{K_p(K_c s+K_i)}{s(\tau s+1)}}=\frac{K_p\,s}{\tau s^2+(1+K_pK_c)s+K_pK_i}.$$

**Remarque clé.** Le numérateur contient un facteur $s$ : c'est la signature du zéro apporté par l'intégrateur dans la fonction de sensibilité. Pour un échelon de perturbation $d_u(t)=D$ ($d_u(s)=D/s$), la réponse en sortie vaut

$$y_d(s)=\frac{K_p\,s}{\tau s^2+(1+K_pK_c)s+K_pK_i}\cdot\frac{D}{s}=\frac{K_p\,D}{\tau s^2+(1+K_pK_c)s+K_pK_i}.$$

Par le **théorème de la valeur finale** (applicable si les pôles en BF sont à partie réelle strictement négative, ce qui est le cas pour $K_p,K_i,\tau>0$) :

$$y_d(\infty)=\lim_{s\to 0}s\cdot y_d(s)=\lim_{s\to 0}\frac{s\,K_p\,D}{\tau s^2+(1+K_pK_c)s+K_pK_i}=0.$$

$$\boxed{\text{Un échelon de perturbation à l'entrée est rejeté sans erreur permanente.}}$$

**Interprétation physique.** L'intégrateur « apprend » la valeur de la perturbation : tant que $y\neq r$, l'erreur accumulée fait croître la commande jusqu'à ce que l'effet de la perturbation soit exactement compensé. C'est la propriété de *mémoire* mise en avant dans le chapitre : le système fournit exactement le couple, le débit ou la puissance thermique nécessaire, sans que la consigne soit modifiée.

---

### Question 4 — Effet d'un $K_i$ trop grand

Reprenons l'expression de l'amortissement obtenue à la question 2 :

$$\zeta=\frac{1+K_pK_c}{2\sqrt{\tau\,K_pK_i}}.$$

À $K_c$ fixé, quand $K_i$ augmente :
- $\omega_n=\sqrt{K_pK_i/\tau}$ augmente : la boucle est **plus rapide**.
- $\zeta$ diminue comme $1/\sqrt{K_i}$ : l'amortissement **se dégrade**.

**Conséquences sur la réponse à un échelon.**

| Régime | Condition | Allure |
|--------|-----------|--------|
| Sur-amorti | $\zeta>1$ ($K_i$ faible) | Montée lente, sans dépassement |
| Critique | $\zeta=1$ | Montée la plus rapide sans oscillation |
| Sous-amorti | $0<\zeta<1$ ($K_i$ élevé) | Dépassement, oscillations amorties |
| Très faiblement amorti | $\zeta\ll 1$ | Oscillations longues, mal amorties |

**Conclusion.** Un $K_i$ trop grand accélère la réponse mais introduit du dépassement et des oscillations. À la limite, si d'autres dynamiques non modélisées (retards, pôles rapides) existent, la réduction de marge de phase peut conduire à l'instabilité. C'est la « vraie tension » de la commande évoquée au chapitre 13.3 : **augmenter le gain de boucle améliore le rejet et la précision, mais dégrade la robustesse et l'amortissement**. Le réglage d'un PI est toujours un compromis entre rapidité, précision et marge de stabilité — compromis que le chapitre 14 formalisera à travers les marges de gain et de phase.

### Exercice 3 — Effet d'un retard pur sur la stabilité en boucle fermée

## Exercice 3 — Corrigé détaillé

**Rappels du chapitre.** Le retard pur $e^{-s\tau}$ a pour module $1$ à toute fréquence ($|e^{-j\omega\tau}|=1$) et pour phase $-\omega\tau$, qui décroît linéairement avec $\omega$. Le retour négatif bascule en retour positif quand la phase de $L(j\omega)$ atteint $-\pi$. La limite de stabilité (oscillations entretenues) est atteinte quand, simultanément :

$$\arg L(j\omega_c)=-\pi\qquad\text{et}\qquad |L(j\omega_c)|=1.$$

---

### Question 1 — Intégrateur pur avec retard, $L(s)=\dfrac{K\,e^{-s\tau}}{s}$

**Phase.** On évalue en $s=j\omega$ :

$$L(j\omega)=\frac{K\,e^{-j\omega\tau}}{j\omega}.$$

L'argument d'un quotient est la différence des arguments :

$$\arg L(j\omega)=\underbrace{\arg K}_{0}-\underbrace{\arg(j\omega)}_{\pi/2}-\underbrace{\arg(e^{j\omega\tau})}_{\text{mais au dénominateur, donc }0}\,+\arg(e^{-j\omega\tau}).$$

Plus simplement :

$$\arg L(j\omega)=\arg(K)+\arg(e^{-j\omega\tau})+\arg\!\left(\frac{1}{j\omega}\right)=0+(-\omega\tau)+\left(-\frac{\pi}{2}\right).$$

$$\boxed{\arg L(j\omega)=-\frac{\pi}{2}-\omega\tau.}$$

**Pulsation critique.** Le retour négatif devient positif lorsque $\arg L=-\pi$ :

$$-\frac{\pi}{2}-\omega_c\tau=-\pi\quad\Longrightarrow\quad \omega_c\tau=\frac{\pi}{2}\quad\Longrightarrow\quad \boxed{\omega_c=\frac{\pi}{2\tau}.}$$

**Gain critique.** À cette pulsation, le module vaut

$$|L(j\omega_c)|=\frac{K}{\omega_c}\cdot|e^{-j\omega_c\tau}|=\frac{K}{\omega_c}.$$

La limite d'instabilité $|L(j\omega_c)|=1$ donne

$$\boxed{K_\text{crit}=\omega_c=\frac{\pi}{2\tau}.}$$

**Application numérique ($\tau=0{,}1\,\text{s}$)** :

$$\omega_c=\frac{\pi}{2\times 0{,}1}=\frac{\pi}{0{,}2}=5\pi\approx 15{,}71\,\text{rad/s},$$

$$\boxed{K_\text{crit}=\frac{\pi}{0{,}2}\approx 15{,}7\,\text{s}^{-1}.}$$

**Vérification d'unité.** $K$ multiplie $1/s$ dans $L(s)$, donc $[K]=[s^{-1}]$. $\pi/(2\tau)$ est bien en $\text{s}^{-1}$. ✓

---

### Question 2 — Premier ordre avec retard, $L(s)=\dfrac{K\,e^{-s\tau}}{1+sT}$

**Phase.** Avec $s=j\omega$ :

$$L(j\omega)=\frac{K\,e^{-j\omega\tau}}{1+j\omega T}.$$

$$\arg L(j\omega)=0+(-\omega\tau)-\arctan(\omega T)=-\arctan(\omega T)-\omega\tau.$$

**Condition de phase $-\pi$** :

$$-\arctan(\omega_c T)-\omega_c\tau=-\pi\quad\Longrightarrow\quad \boxed{\arctan(\omega_c T)+\omega_c\tau=\pi.}$$

**Module.** $|1+j\omega T|=\sqrt{1+(\omega T)^2}$, donc

$$|L(j\omega)|=\frac{K}{\sqrt{1+(\omega T)^2}}.$$

La condition $|L(j\omega_c)|=1$ donne

$$\boxed{K_\text{crit}=\sqrt{1+(\omega_c T)^2}.}$$

**Application numérique ($T=1\,\text{s}$, $\tau=0{,}2\,\text{s}$).** L'équation de phase s'écrit

$$\arctan(\omega_c)+0{,}2\,\omega_c=\pi.$$

C'est une équation transcendante : on la résout numériquement par dichotomie ou itérations.

| $\omega_c$ (rad/s) | $\arctan(\omega_c)$ (rad) | $0{,}2\,\omega_c$ (rad) | Somme |
|---------------------|--------------------------|------------------------|-------|
| 8,0 | 1,4464 | 1,60 | 3,046 |
| 8,4 | 1,4523 | 1,68 | 3,132 |
| 8,44 | 1,4528 | 1,688 | 3,141 ≈ $\pi$ ✓ |
| 8,5 | 1,4535 | 1,70 | 3,154 |

$$\boxed{\omega_c\approx 8{,}4\,\text{rad/s}.}$$

**Gain critique** :

$$K_\text{crit}=\sqrt{1+(8{,}4)^2}=\sqrt{1+70{,}56}=\sqrt{71{,}56}\approx 8{,}46.$$

$$\boxed{K_\text{crit}\approx 8{,}5.}$$

**Comparaison avec le cas 1.** Le gain critique est nettement plus faible ($\approx 8{,}5$ contre $\approx 15{,}7$ si le retard était seul sur un intégrateur). Le pôle du premier ordre *ajoute* du déphasage ($-\arctan(\omega T)$) et abaisse donc la pulsation à laquelle la phase atteint $-\pi$.

---

### Question 3 — Comparaison avec le cas sans retard ($\tau=0$)

**Cas $\tau=0$, $L(s)=K/(1+sT)$.** La phase vaut $\arg L(j\omega)=-\arctan(\omega T)$. Or $\arctan(x)\in[0,\pi/2[$ pour $x\in[0,+\infty[$. Donc

$$\arg L(j\omega)\in\,]-\pi/2,\,0].$$

La phase **n'atteint jamais $-\pi$** : il n'existe aucune pulsation où le retour négatif bascule en retour positif. Le gain critique est **infini** :

$$\boxed{K_\text{crit}=+\infty\quad(\tau=0).}$$

Le procédé du premier ordre en boucle fermée proportionnelle est stable pour tout gain fini.

**Interprétation physique.** Sans retard, la sortie réagit instantanément (même si elle est filtrée) à la commande : l'information revient toujours « dans le bon sens » au comparateur. Le retour négatif reste négatif à toute fréquence. Dès qu'on introduit un retard, même petit, l'information met un temps $\tau$ à revenir, et à haute fréquence ce délai correspond à une fraction croissante de la période : la correction arrive *trop tard*, dans la mauvaise direction, et le retour devient positif. C'est le mécanisme fondamental de l'instabilité en boucle fermée — que le chapitre 14 quantifiera sous le nom de **marge de phase**.

**Ordre de grandeur.** Avec $\tau=0{,}2\,\text{s}$, le gain maximal autorisé chute de $+\infty$ à $\approx 8{,}5$ : la boucle devient à la fois moins performante (gain limité) et plus lente (pulsation de coupure réduite à $\omega_c\approx 8{,}4\,\text{rad/s}$). Ce n'est pas un choix de prudence : c'est une **nécessité mathématique** imposée par le retard.

---

### Question 4 — Réponse pour $K>K_\text{crit}$ et remède

**Allure de la réponse à un échelon pour $K$ légèrement supérieur à $K_\text{crit}$.**

À $K=K_\text{crit}$, le système est à la frontière de stabilité : les pôles en BF sont sur l'axe imaginaire pur, à $\pm j\omega_c$. La réponse à un échelon est une oscillation sinusoïdale **entretenue** (amplitude constante), de pulsation $\omega_c$.

Pour $K$ légèrement supérieur à $K_\text{crit}$, les pôles franchissent l'axe imaginaire et passent dans le demi-plan droit. Leur partie réelle est petite et positive. La réponse prend la forme

$$y(t)\sim y_\text{moyen}+A\,e^{\sigma t}\cos(\omega_c t+\varphi),\qquad \sigma>0\text{ petit}.$$

**Allure observée.** Oscillations de pulsation proche de $\omega_c$, dont l'amplitude **croît exponentiellement** au cours du temps. La divergence est lente si $K$ dépasse peu $K_\text{crit}$ (faible $\sigma$), rapide sinon. En pratique, la saturation de l'actionneur finit par écrêter les oscillations et transformer la divergence en un **cycle limite** de grande amplitude — ce qui, du point de vue de la consigne, est tout aussi inutilisable.

**Tracé qualitatif.**
- $t=0$ : échelon de consigne.
- Montée initiale, puis dépassement.
- Oscillations symétriques autour de la valeur cible, d'amplitude croissante.
- En quelques périodes, l'amplitude devient comparable à la consigne, puis la sature.

**Remède tiré de la section 13.4 : le prédicteur de Smith.**

Le prédicteur de Smith exploite l'idée suivante : si l'on dispose d'un **modèle** du procédé, noté $\hat P(s)=\hat P_0(s)\,e^{-s\hat\tau}$, on peut simuler en parallèle la sortie « sans retard » $\hat y_0(t)$ et la sortie « avec retard » $\hat y(t)$. On renvoie dans la boucle, non pas la mesure retardée $y$, mais une estimation de ce que serait $y$ sans retard, corrigée de l'écart entre la mesure et la prédiction retardée. Le retard est ainsi **déplacé hors de la boucle de régulation**, et le correcteur peut être dimensionné comme si $\tau=0$.

**Condition d'efficacité.** Le prédicteur de Smith n'est performant que si le modèle est **fidèle** : $\hat P_0\approx P_0$ et surtout $\hat\tau\approx\tau$. Un écart sur le retard se traduit par une phase résiduelle mal compensée, qui dégrade le rejet et peut faire réapparaître l'instabilité. C'est le prix de la méthode : l'élégance du prédicteur est conditionnée par la qualité de l'identification.

**Autres remèdes possibles**, également évoqués au chapitre 13.4 :
- **Réduire le gain** $K$ en dessous de $K_\text{crit}$, au prix d'une boucle plus lente.
- **Réduire le retard lui-même** (capteur plus rapide, bus de communication à latence réduite, calcul plus court) : c'est la solution la plus robuste, car elle s'attaque à la cause plutôt qu'au symptôme.
- **Action anticipatrice** (*feedforward*) si la perturbation ou la consigne future est mesurable : elle soulage la boucle fermée sans alourdir son retard.

## Chapitre 14 — Stabilité, marges et réponse temporelle

### Exercice 1 — Lieu des racines d'un second ordre

**1. Équation caractéristique et pôles fermés**

La fonction de transfert en boucle ouverte est $G_0(s) = \frac{K}{s(s+4)}$. Avec un retour unitaire, l'équation caractéristique de la boucle fermée s'écrit $1 + G_0(s) = 0$, soit :
$$1 + \frac{K}{s(s+4)} = 0 \implies s^2 + 4s + K = 0$$
Il s'agit d'une équation du second degré. Le discriminant est $\Delta = 4^2 - 4(1)(K) = 16 - 4K$.
Les pôles fermés sont les racines de cette équation :
$$s = \frac{-4 \pm \sqrt{16 - 4K}}{2} = -2 \pm \sqrt{4 - K}$$
On distingue trois cas selon la valeur du gain $K \geq 0$ :
- Si $0 \leq K < 4$ : $\Delta > 0$, les deux pôles sont réels et distincts.
- Si $K = 4$ : $\Delta = 0$, on a un pôle double réel en $s = -2$.
- Si $K > 4$ : $\Delta < 0$, les pôles sont complexes conjugués : $s = -2 \pm j\sqrt{K - 4}$.

**2. Description du lieu des racines**

- **Points de départ ($K=0$)** : Le lieu démarre aux pôles de la boucle ouverte, soit $s = 0$ et $s = -4$.
- **Point de rupture** : Sur l'axe réel, les deux branches se rapprochent et se rejoignent lorsque $K$ augmente. Le point de rupture correspond au maximum de $K$ sur l'axe réel. En isolant $K$ dans l'équation caractéristique, on a $K = -s(s+4) = -s^2 - 4s$. La condition de point de rupture est $dK/ds = 0$, soit $-2s - 4 = 0 \implies s = -2$. Le gain associé est $K = -(-2)^2 - 4(-2) = 4$.
- **Asymptotes et partie complexe** : Le système possède $n=2$ pôles et $m=0$ zéro fini. Il y a donc $n-m = 2$ branches qui partent à l'infini. D'après la formule du chapitre, les angles des asymptotes sont donnés par $(2q+1)180^\circ / (n-m)$. Pour $q=0$ et $q=1$, on trouve $90^\circ$ et $270^\circ$ (soit $\pm 90^\circ$).
  Le centroïde (point d'intersection des asymptotes avec l'axe réel) est :
  $$\sigma_a = \frac{\sum p_i - \sum z_i}{n-m} = \frac{0 + (-4)}{2} = -2$$
  *Remarque pédagogique : le corrigé succinct de l'énoncé mentionne par erreur « l'unique asymptote est à 180° ». L'application stricte des règles du chapitre 14.2 montre qu'il s'agit bien de deux asymptotes verticales à $\pm 90^\circ$, ce qui est parfaitement cohérent avec la description de la droite verticale $\Re(s) = -2$.*
  Pour $K > 4$, les pôles quittent l'axe réel en $s = -2$ et suivent exactement cette droite verticale vers le haut et le bas du plan complexe.

**3. Calculs pour $K = 8$**

Pour $K = 8$, l'équation caractéristique est $s^2 + 4s + 8 = 0$.
Identifions cette équation à la forme canonique du second ordre $s^2 + 2\zeta\omega_n s + \omega_n^2 = 0$ :
- **Pulsation naturelle** : $\omega_n^2 = 8 \implies \omega_n = \sqrt{8} = 2\sqrt{2} \approx 2{,}83 \text{ rad/s}$.
- **Coefficient d'amortissement** : $2\zeta\omega_n = 4 \implies \zeta = \frac{4}{2\omega_n} = \frac{4}{2\sqrt{8}} = \frac{1}{\sqrt{2}} \approx 0{,}707$.
  On retrouve bien la relation générale $\zeta = \frac{4}{2\sqrt{K}} = \frac{2}{\sqrt{K}}$, qui confirme que l'amortissement décroît lorsque le gain augmente.
- **Dépassement attendu** : La formule du chapitre pour le dépassement relatif est $M_p = e^{-\pi\zeta / \sqrt{1-\zeta^2}}$.
  Avec $\zeta = 1/\sqrt{2}$, on a $\zeta^2 = 0{,}5$ et $\sqrt{1-\zeta^2} = \sqrt{0{,}5} = 1/\sqrt{2}$.
  Le rapport $\frac{\zeta}{\sqrt{1-\zeta^2}}$ vaut donc exactement $1$.
  $$M_p = e^{-\pi \times 1} = e^{-\pi} \approx 0{,}0432$$
  Le dépassement attendu est donc de **$4{,}3\,\%$**.

## Chapitre 15 — Le régulateur PID : $u=K_p e+K_i\int e\,dt+K_d\dot e$

### Exercice 1 — Ziegler-Nichols en boucle fermée sur un procédé simulé

## Corrigé de l'exercice 1

**Données du procédé** : $G(s)=\dfrac{2\,e^{-0{,}4s}}{(2s+1)(0{,}5s+1)}$, actionneur non saturé, $T_s=0{,}02\,\text{s}$.

---

### (a) Identification de $K_u$ et $P_u$ avec un P pur

**Démarche**. En boucle fermée avec un régulateur $C(s)=K_p$, la fonction de transfert en boucle ouverte est $L(s)=K_p G(s)$. L'oscillation entretenue apparaît lorsque le lieu de Nyquist passe par le point critique $-1$, c'est-à-dire :

$$\arg\,G(j\omega_u)=-\pi,\qquad K_u=\frac{1}{|G(j\omega_u)|}$$

**Calcul de la pulsation ultime**. La phase de $G(j\omega)$ s'écrit :

$$\phi(\omega)=-0{,}4\,\omega-\arctan(2\omega)-\arctan(0{,}5\omega)$$

On cherche $\omega_u$ tel que $\phi(\omega_u)=-\pi$. Par recherche itérative (dichotomie ou pas de $0{,}01\,\text{rad/s}$) :

| $\omega$ (rad/s) | $-0{,}4\omega$ | $-\arctan(2\omega)$ | $-\arctan(0{,}5\omega)$ | $\phi$ (rad) |
|---|---|---|---|---|
| $2{,}00$ | $-0{,}800$ | $-1{,}326$ | $-0{,}785$ | $-2{,}911$ |
| $2{,}30$ | $-0{,}920$ | $-1{,}356$ | $-0{,}855$ | $-3{,}131$ |
| $2{,}32$ | $-0{,}928$ | $-1{,}357$ | $-0{,}859$ | $-3{,}144$ |

L'interpolation donne :

$$\boxed{\omega_u\approx2{,}316\,\text{rad/s},\qquad P_u=\frac{2\pi}{\omega_u}\approx2{,}71\,\text{s}}$$

**Calcul du gain ultime**. Le module vaut :

$$|G(j\omega_u)|=\frac{2}{\sqrt{1+4\omega_u^2}\,\sqrt{1+0{,}25\omega_u^2}}=\frac{2}{\sqrt{1+4\times2{,}316^2}\,\sqrt{1+0{,}25\times2{,}316^2}}$$

$$=\frac{2}{\sqrt{22{,}46}\times\sqrt{2{,}341}}=\frac{2}{4{,}739\times1{,}530}=\frac{2}{7{,}251}\approx0{,}2758$$

$$\boxed{K_u=\frac{1}{|G(j\omega_u)|}\approx3{,}62}$$

**En pratique, sur simulateur**. On augmente $K_p$ par pas de $0{,}1$ à partir de $K_p=1$ en appliquant un petit échelon de consigne. On observe l'amortissement des oscillations. Entre $K_p=3{,}6$ et $3{,}7$, l'oscillation devient entretenue ; on affine alors par pas de $0{,}01$. La période $P_u$ se mesure sur au moins cinq cycles pour réduire l'erreur de lecture.

---

### (b) Réglages Ziegler-Nichols en boucle fermée (forme standard ISA)

Les formules du tableau de la section 15.5 (boucle fermée) donnent :

| Régulateur | $K_p$ | $T_i$ | $T_d$ |
|---|---|---|---|
| P | $0{,}5\,K_u=0{,}5\times3{,}62=\mathbf{1{,}81}$ | — | — |
| PI | $0{,}45\,K_u=0{,}45\times3{,}62=\mathbf{1{,}63}$ | $P_u/1{,}2=2{,}71/1{,}2=\mathbf{2{,}26\,\text{s}}$ | — |
| PID | $0{,}6\,K_u=0{,}6\times3{,}62=\mathbf{2{,}17}$ | $P_u/2=2{,}71/2=\mathbf{1{,}36\,\text{s}}$ | $P_u/8=2{,}71/8=\mathbf{0{,}339\,\text{s}}$ |

Sous forme standard ISA : $u(t)=K_p\bigl[e+\frac{1}{T_i}\int e\,dt+T_d\dot e\bigr]$.

**Conversion en forme parallèle** (utile pour l'implémentation) :
- P : $K_p=1{,}81$
- PI : $K_p=1{,}63$, $K_i=K_p/T_i=0{,}721\,\text{s}^{-1}$
- PID : $K_p=2{,}17$, $K_i=1{,}60\,\text{s}^{-1}$, $K_d=K_p T_d=0{,}736\,\text{s}$

---

### (c) Mesures de performance : démarche et valeurs attendues

**Protocole**.
1. Appliquer $r(t)=1$ pour $t\geq0$ (consigne unité).
2. À $t=30\,\text{s}$, ajouter une perturbation de charge $d=0{,}3$ en entrée du procédé (somme sur $u$).
3. Relever $y(t)$ sur $[0,60]\,\text{s}$, calculer $e(t)=r(t)-y(t)$.
4. Mesurer : dépassement $D\,(\%)$, temps d'établissement $t_{s\,2\%}$, critère $\text{IAE}=\int_0^{60}|e(t)|\,dt$.

**Valeurs théoriques prévisibles**. Les réglages ZN en boucle fermée visent une décroissance en quart d'amplitude. Pour un procédé d'ordre 3 avec retard comme celui-ci, on s'attend typiquement à :

- **P** : pas de dépassement si $K_p<3{,}62$ (donc $K_p=1{,}81$ est stable avec une bonne marge), mais **erreur statique** $e_\infty=\frac{1}{1+K_p G(0)}=\frac{1}{1+1{,}81\times2}=\frac{1}{4{,}62}\approx0{,}216$, soit $21{,}6\,\%$. Temps d'établissement long, IAE dominé par l'erreur permanente.
- **PI** : l'action intégrale annule $e_\infty$ sur consigne et rejette la perturbation à $t=30\,\text{s}$. Dépassement attendu de l'ordre de $25$ à $35\,\%$ ; temps d'établissement de l'ordre de $4$ à $6\,\text{s}$.
- **PID** : la dérivée amortit. Dépassement typiquement $15$ à $25\,\%$, temps d'établissement plus court (environ $3$ à $5\,\text{s}$), IAE le plus faible des trois. La perturbation à $t=30\,\text{s}$ est mieux rejetée grâce à l'avance de phase.

**Erreurs fréquentes**.
- Mesurer le dépassement sur la mauvaise consigne (confusion entre réponse à $t=0$ et réponse à la perturbation).
- Oublier de réinitialiser l'IAE à zéro avant la perturbation pour comparer les deux régimes séparément.
- Calculer l'IAE avec un pas trop gros : préférer une intégration trapézoïdale à $T_s=0{,}02\,\text{s}$.

---

### (d) Identification par la méthode du relay

**Montage**. On remplace le régulateur par un relais à deux positions : $u=+h$ si $e>\varepsilon$, $u=-h$ si $e<-\varepsilon$, avec $h=1$ et $\varepsilon=0{,}05$. Le procédé entre en oscillation entretenue limitée. On mesure l'amplitude $a$ de la sortie $y$ et la période $P_u$.

**Prédiction théorique de l'amplitude**. Le relay idéal excite le procédé avec un signal carré d'amplitude $h=1$, dont la fondamentale a pour amplitude $4h/\pi=4/\pi\approx1{,}273$. À la pulsation $\omega_u\approx2{,}316\,\text{rad/s}$, l'amplitude de sortie vaut approximativement :

$$a\approx\frac{4h}{\pi}\,|G(j\omega_u)|=\frac{4}{\pi}\times0{,}2758\approx0{,}351$$

**Estimation de $K_u$** avec hystérésis (formule de la section 15.5) :

$$K_u\simeq\frac{4h}{\pi\sqrt{a^2-\varepsilon^2}}=\frac{4}{\pi\sqrt{0{,}351^2-0{,}05^2}}=\frac{4}{\pi\sqrt{0{,}1232-0{,}0025}}=\frac{4}{\pi\times0{,}3474}\approx\boxed{3{,}66}$$

**Comparaison**. L'écart relatif avec la valeur de (a) est :

$$\frac{3{,}66-3{,}62}{3{,}62}\approx1{,}1\,\%$$

**Commentaire**. L'écart est très faible. Il provient de deux sources : (i) l'approximation de la fonction de décrivant (le relay n'est pas un opérateur linéaire) ; (ii) le léger décalage de fréquence induit par l'hystérésis, qui force l'oscillation à une pulsation où $\arg G=-\pi+\arcsin(\varepsilon/a)\approx-\pi+0{,}143\,\text{rad}$. En pratique, cet écart de 1 % est négligeable devant les incertitudes du procédé. La méthode du relay est donc confirmée comme un substitut **sûr** (l'amplitude $a\approx0{,}35$ reste faible) et **fidèle** à la sensibilité ultime.

---

### (e) Conclusion sur l'agressivité des réglages

Les réglages ZN boucle fermée, avec $K_p=2{,}17$ pour le PID, placent le gain à $60\,\%$ du gain ultime $K_u=3{,}62$, ce qui laisse une marge de gain d'environ $1/0{,}6\approx1{,}67$ ($\sim4{,}4\,\text{dB}$). La marge de phase, compte tenu du retard $\theta=0{,}4\,\text{s}$ et du terme dérivé $T_d=0{,}339\,\text{s}$, est de l'ordre de $30°$ à $40°$, ce qui est **limite pour un procédé industriel sensible**.

Le dépassement visé par ZN (décroissance quart d'amplitude, soit environ $25$–$50\,\%$) est **trop agressif** dans les cas où la consigne est grande, où l'actionneur sature, ou où la mesure est bruitée. Pour ce procédé, on recommande de : (i) réduire $K_p$ de 30 % ($K_p\approx1{,}5$), (ii) allonger $T_i$ à $2\,\theta\times1{,}5$, (iii) conserver $T_d$ mais filtrer avec $N=10$. Les réglages obtenus ici doivent donc être considérés comme un **point de départ**, à affiner selon les critères de dépassement et de rejet de perturbation.

### Exercice 2 — Anti-windup par back-calculation

## Corrigé de l'exercice 2

**Données**. Procédé $G(s)=\dfrac{2\,e^{-0{,}4s}}{(2s+1)(0{,}5s+1)}$, actionneur borné $u\in[0,\,3]$. Régulateur PID standard : $K_p=1{,}8$, $T_i=4\,\text{s}$, $T_d=0{,}6\,\text{s}$, $T_f=T_d/N=0{,}06\,\text{s}$. On en déduit $K_i=K_p/T_i=0{,}45\,\text{s}^{-1}$ et $K_d=K_p T_d=1{,}08\,\text{s}$.

---

### (a) Équations continues complètes

On choisit la **dérivée sur mesure** (section 15.3) pour éviter le *derivative kick* lors d'un échelon de consigne, et la **back-calculation** (section 15.4) pour l'anti-windup. L'écart est $e=r-y$.

**État de l'intégrale avec rappel** :
$$\dot I=K_i\,e+\frac{1}{T_t}\bigl(u_{\text{sat}}-u\bigr)$$

**Filtre de la mesure** (dérivée filtrée) :
$$\dot x_f=\frac{y-x_f}{T_f}$$

**Commande calculée** (forme position) :
$$u=K_p\,e+I-K_d\,\frac{y-x_f}{T_f}$$

**Saturation** :
$$u_{\text{sat}}=\begin{cases}0 & \text{si } u<0\\ u & \text{si } 0\leq u\leq3\\ 3 & \text{si } u>3\end{cases}$$

La commande réellement appliquée au procédé est $u_{\text{sat}}$. Le terme $u_{\text{sat}}-u$ est non nul uniquement en saturation ; il repousse alors l'intégrale $I$ vers la valeur qui rendrait $u=u_{\text{sat}}$, d'où le nom de *recalcul en arrière*.

---

### (b) Simulation sans anti-windup ($T_t\to\infty$)

**Scénario**. Échelon de consigne $r=2{,}5$ à $t=0$. Gain statique du procédé : $G(0)=2$. En régime établi linéaire, $y_\infty=G(0)\,u_\infty=2\,u_\infty$. Pour atteindre $y=2{,}5$, il faudrait $u_\infty=1{,}25$, ce qui est dans la plage $[0,3]$ : **la cible est réalisable**.

**Pourquoi il y a tout de même windup**. Pendant la montée, l'erreur $e=2{,}5-y$ est grande et positive ; la commande $u$ calculée par le PID dépasse rapidement $3$ et sature. L'intégrale $I$ continue de croître tant que $e>0$. Lorsque $y$ approche $2{,}5$, $e$ devient petit, mais $I$ a accumulé un **capital** qu'il faudra résorber par une erreur négative prolongée.

**Ordre de grandeur théorique**. Supposons que la commande sature à $u_{\text{sat}}=3$ pendant environ $4\,\text{s}$ avec une erreur moyenne $\bar e\approx1{,}5$. L'intégrale accumule :

$$\Delta I\approx K_i\,\bar e\,\Delta t=0{,}45\times1{,}5\times4=2{,}7$$

Il faudra ensuite plusieurs secondes d'erreur négative pour ramener $I$ à sa valeur d'équilibre ($\approx1{,}25$, valeur nécessaire pour tenir $y=2{,}5$). Pendant ce temps, $u$ reste saturée haut puis tarde à redescendre.

**Résultat attendu (à observer en simulation)**.
- **Dépassement** : très important, typiquement $60$ à $100\,\%$ au-dessus de la consigne (soit un pic à $y\approx4$ à $4{,}5$, si l'actionneur le permet — ici borné à $3$, donc $y_{\max}\leq G(0)\times3=6$, mais la dynamique est limitée par les pôles).
- **Temps de retour dans la bande à 2 %** ($y\in[2{,}45,\,2{,}55]$) : de l'ordre de $20$ à $30\,\text{s}$, largement supérieur à la durée de la simulation ($20\,\text{s}$). La boucle peut même ne pas être revenue dans la bande à $t=20\,\text{s}$.
- **Oscillations** : possibles, selon que l'intégrale met plusieurs cycles à se décharger.

**Erreurs fréquentes**. Confondre le dépassement relatif à la consigne ($D=(y_{\max}-2{,}5)/2{,}5$) et le dépassement absolu. Oublier que $y$ est limitée par la dynamique du procédé, pas uniquement par $u_{\text{sat}}$.

---

### (c) Essais avec trois valeurs de $T_t$

Les trois valeurs proposées dans la section 15.4 :

| Choix | Formule | Valeur | Interprétation |
|---|---|---|---|
| (1) | $T_t=T_i$ | $4\,\text{s}$ | Rappeler modéré, désaturation lente |
| (2) | $T_t=\sqrt{T_i T_d}$ | $\sqrt{4\times0{,}6}=\sqrt{2{,}4}\approx1{,}55\,\text{s}$ | Compromis d'Åström-Hägglund |
| (3) | $T_t=T_i/2$ | $2\,\text{s}$ | Rappeler plus vif, récupération rapide |

**Tableau comparatif attendu (structure)**. Les valeurs exactes dépendent de la simulation ; voici la structure du tableau à remplir après essai :

| $T_t$ | Dépassement (%) | $t_{s\,2\%}$ (s) | Durée de saturation (s) | IAE |
|---|---|---|---|---|
| $\infty$ (sans AW) | $\sim80$–$100$ | $>20$ | $\sim10$–$15$ | très grand |
| $4\,\text{s}$ | $\sim30$–$40$ | $\sim10$–$14$ | $\sim5$ | grand |
| $1{,}55\,\text{s}$ | $\sim15$–$25$ | $\sim7$–$10$ | $\sim3$–$4$ | modéré |
| $2\,\text{s}$ | $\sim20$–$30$ | $\sim8$–$11$ | $\sim4$ | modéré |

**Hiérarchie prévisible**. Le choix (2) $T_t=\sqrt{T_i T_d}\approx1{,}55\,\text{s}$ donne généralement le meilleur compromis : l'intégrale est rappelée assez vite pour limiter le dépassement, sans que le terme $(u_{\text{sat}}-u)/T_t$ n'amplifie exagérément le bruit de mesure. Le choix (3) est proche, légèrement plus vif. Le choix (1) sous-corrige : il reste trop de dépassement résiduel.

---

### (d) Choix justifié et transfert manuel → automatique

**Choix recommandé** : $T_t=\sqrt{T_i T_d}\approx1{,}55\,\text{s}$. Justification : (i) compromis théorique établi par Åström et Hägglund pour les PID avec dérivée, (ii) désaturation en $\sim3$ constantes de temps de rappel, soit $\sim5\,\text{s}$, compatible avec la dynamique du procédé, (iii) pas d'amplification excessive du bruit puisque $T_t\gg T_s=0{,}02\,\text{s}$.

**Transfert sans choc (bumpless transfer)**. À $t=t_0$, on passe du mode manuel (où l'opérateur tenait $u_{\text{manuel}}=1{,}2$) au mode automatique. Selon la section 15.6, on initialise l'intégrale pour que $u[t_0]=u_{\text{manuel}}$ :

$$I[t_0]=u_{\text{manuel}}-K_p\,e[t_0]+K_d\,\dot y_f[t_0]$$

À l'instant du transfert, la mesure est $y[t_0]$ (supposons $y[t_0]\approx1{,}2\times G(0)=2{,}4$ en régime manuel établi) et la consigne est $r=2{,}5$, donc $e[t_0]=0{,}1$. En régime établi, $\dot y_f[t_0]\approx0$. On obtient :

$$I[t_0]=1{,}2-1{,}8\times0{,}1+0=1{,}2-0{,}18=1{,}02$$

Vérification : $u[t_0]=K_p e[t_0]+I[t_0]-K_d\dot y_f[t_0]=0{,}18+1{,}02-0=1{,}20=u_{\text{manuel}}$. ✓

La commande repart donc **sans saut**, et l'intégrale évolue ensuite librement pour amener la sortie à la consigne $2{,}5$. C'est le transfert *bumpless*.

---

### (e) Cas pathologique : $T_t$ réduit à $T_s$

Si l'on prend $T_t=T_s=0{,}02\,\text{s}$, l'équation de l'intégrale devient :

$$\dot I=K_i\,e+\frac{1}{0{,}02}\bigl(u_{\text{sat}}-u\bigr)=K_i\,e+50\,(u_{\text{sat}}-u)$$

**Interprétation physique**. Le terme de rappel devient extrêmement raide ($\times50$). Dès la moindre différence entre $u$ et $u_{\text{sat}}$, l'intégrale est violemment tirée vers la valeur de saturation. Conséquences :

1. **En régime saturé**, $I$ est presque instantanément forcé à la valeur $I\approx u_{\text{sat}}-K_p e+K_d\dot y_f$, ce qui revient à un **suivi parfait de la saturation** — comportement voisin du *clamping*.
2. **Dès que la saturation cesse**, le moindre bruit sur $y$ (donc sur $u$) crée des à-coups dans $I$, car le gain $1/T_t=50$ amplifie le bruit de mesure. L'intégrale devient *nerveuse* et la commande oscille autour de la frontière de saturation.
3. **En discrétisation**, le terme $(u_{\text{sat}}-u)/T_t\times T_s=(u_{\text{sat}}-u)$ donne une mise à jour de l'intégrale égale à la pleine différence, ce qui peut provoquer un cycle limite : l'intégrale oscille entre deux valeurs successives.

**Conclusion** : $T_t\ll T_i$ transforme la back-calculation en une commutation brutale, ce qui détruit l'avantage de continuité du mécanisme. Il faut garder $T_t$ de l'ordre de $T_i$ ou $\sqrt{T_i T_d}$, jamais en dessous de quelques dizaines de $T_s$.

## Chapitre 16 — Au-delà du PID : commandes avancées

### Exercice 1 — Placement de pôles sur un second ordre

## Exercice 16.1 — Placement de pôles sur un second ordre

On considère le système linéaire invariant :

$$
\dot{x} = A x + B u, \qquad A = \begin{bmatrix}0 & 1\\0 & -0{,}5\end{bmatrix}, \quad B = \begin{bmatrix}0\\2\end{bmatrix}
$$

L'objectif est de concevoir un retour d'état $u = -Kx$ avec $K = \begin{bmatrix}k_1 & k_2\end{bmatrix}$, en plaçant les pôles de boucle fermée à des valeurs prescrites.

---

### 1. Vérification de la commandabilité

**Rappel du cours (§ 16.1).** Un système est commandable si et seulement si la matrice de commandabilité

$$
\mathcal{C} = \begin{bmatrix} B & AB & \cdots & A^{n-1}B \end{bmatrix}
$$

est de rang $n$. Ici $n = 2$, il suffit donc de former $\mathcal{C} = \begin{bmatrix} B & AB \end{bmatrix}$ et de vérifier que son déterminant est non nul.

**Calcul de $AB$.** On effectue le produit matriciel :

$$
AB = \begin{bmatrix}0 & 1\\0 & -0{,}5\end{bmatrix}\begin{bmatrix}0\\2\end{bmatrix} = \begin{bmatrix}0 \times 0 + 1 \times 2 \\ 0 \times 0 + (-0{,}5) \times 2\end{bmatrix} = \begin{bmatrix}2\\-1\end{bmatrix}
$$

**Formation de $\mathcal{C}$.**

$$
\mathcal{C} = \begin{bmatrix} B & AB \end{bmatrix} = \begin{bmatrix}0 & 2\\2 & -1\end{bmatrix}
$$

**Calcul du déterminant.**

$$
\det(\mathcal{C}) = 0 \times (-1) - 2 \times 2 = -4 \neq 0
$$

**Conclusion.** Le rang de $\mathcal{C}$ vaut $2 = n$ : le système est **commandable**. Les deux états (position et vitesse) peuvent être influencés par l'entrée $u$ — directement pour la vitesse via $B$, et indirectement pour la position via $AB$ (la vitesse agit sur la position une étape plus tard). On peut donc placer les pôles de boucle fermée n'importe où dans le plan complexe.

> **Remarque pédagogique.** Vérifier la commandabilité *avant* de calculer un gain évite, comme l'écrit le chapitre, « des heures de débogage devant un résultat qui ne veut pas converger ». Ici, la condition est satisfaite, on peut poursuivre sereinement.

---

### 2. Calcul du gain $K$ pour des pôles en $-2 \pm 2j$

**Étape 2.1 — Matrice de boucle fermée.**

Avec $u = -Kx = -\begin{bmatrix}k_1 & k_2\end{bmatrix}x$, la dynamique en boucle fermée est $\dot{x} = (A - BK)x$. Calculons $BK$ :

$$
BK = \begin{bmatrix}0\\2\end{bmatrix}\begin{bmatrix}k_1 & k_2\end{bmatrix} = \begin{bmatrix}0 & 0\\2k_1 & 2k_2\end{bmatrix}
$$

Donc :

$$
A - BK = \begin{bmatrix}0 & 1\\0 & -0{,}5\end{bmatrix} - \begin{bmatrix}0 & 0\\2k_1 & 2k_2\end{bmatrix} = \begin{bmatrix}0 & 1\\-2k_1 & -0{,}5 - 2k_2\end{bmatrix}
$$

**Étape 2.2 — Polynôme caractéristique de boucle fermée.**

$$
\det(sI - (A - BK)) = \det\begin{bmatrix}s & -1\\2k_1 & s + 0{,}5 + 2k_2\end{bmatrix}
$$

En développant :

$$
= s(s + 0{,}5 + 2k_2) - (-1)(2k_1) = s^2 + (0{,}5 + 2k_2)\,s + 2k_1
$$

**Étape 2.3 — Polynôme désiré.**

Les pôles souhaités sont $\lambda_1 = -2 + 2j$ et $\lambda_2 = -2 - 2j$. Le polynôme caractéristique cible est :

$$
p(s) = (s - \lambda_1)(s - \lambda_2) = (s + 2 - 2j)(s + 2 + 2j)
$$

On reconnaît une identité remarquable $(a - b)(a + b) = a^2 - b^2$ avec $a = s+2$ et $b = 2j$ :

$$
p(s) = (s+2)^2 - (2j)^2 = s^2 + 4s + 4 - (-4) = s^2 + 4s + 8
$$

**Étape 2.4 — Identification des coefficients.**

On égale le polynôme obtenu et le polynôme désiré :

$$
s^2 + (0{,}5 + 2k_2)\,s + 2k_1 = s^2 + 4s + 8
$$

Par identification des coefficients de même degré :

- Terme constant : $2k_1 = 8 \implies \boxed{k_1 = 4}$
- Terme en $s$ : $0{,}5 + 2k_2 = 4 \implies 2k_2 = 3{,}5 \implies \boxed{k_2 = 1{,}75}$

**Résultat.** Le gain de retour d'état recherché est :

$$
\boxed{K = \begin{bmatrix}4 & 1{,}75\end{bmatrix}}
$$

**Vérification.** On remonte la matrice $A - BK$ :

$$
A - BK = \begin{bmatrix}0 & 1\\-8 & -4\end{bmatrix}
$$

Son polynôme caractéristique est bien $s^2 + 4s + 8$, dont les racines sont $\frac{-4 \pm \sqrt{16 - 32}}{2} = \frac{-4 \pm 4j}{2} = -2 \pm 2j$. ✓

---

### 3. Pulsation propre, amortissement, et effet de pôles rapides

**Identification avec la forme canonique du second ordre.**

Le chapitre rappelle la forme canonique $s^2 + 2\zeta\omega_n\,s + \omega_n^2$. En identifiant avec $s^2 + 4s + 8$ :

$$
\omega_n^2 = 8 \implies \boxed{\omega_n = \sqrt{8} = 2\sqrt{2} \approx 2{,}83 \text{ rad/s}}
$$

$$
2\zeta\omega_n = 4 \implies \zeta = \frac{4}{2\omega_n} = \frac{4}{2 \times 2\sqrt{2}} = \frac{4}{4\sqrt{2}} = \frac{1}{\sqrt{2}} \implies \boxed{\zeta = \frac{1}{\sqrt{2}} \approx 0{,}707}
$$

**Interprétation physique.** Comme l'explique le § 16.1, le retour d'état joue ici le rôle d'un *ressort et d'un amortisseur synthétiques* : $k_1$ fixe la raideur (rappel vers la consigne), $k_2$ fixe l'amortissement (dissipation de l'énergie cinétique). Un amortissement de $0{,}707$ correspond au compromis classique de Butterworth : pas d'oscillation prolongée, pas de réponse trop lente, dépassement d'environ $4{,}3\,\%$.

**Que se passerait-il avec des pôles à $-20 \pm 20j$ ?**

Le polynôme désiré deviendrait :

$$
p_{\text{rapide}}(s) = (s + 20 - 20j)(s + 20 + 20j) = (s+20)^2 + 400 = s^2 + 40s + 800
$$

Par identification :

- $2k_1 = 800 \implies k_1 = 400$ (au lieu de $4$, soit un facteur **100**)
- $0{,}5 + 2k_2 = 40 \implies k_2 = 19{,}75$ (au lieu de $1{,}75$, soit un facteur $\approx 11$)

Le nouveau gain serait $K_{\text{rapide}} = \begin{bmatrix}400 & 19{,}75\end{bmatrix}$.

**Conséquences pratiques** (en écho direct à l'avertissement du chapitre : « Placer tous les pôles à $-100$ parce que *plus vite c'est mieux* est une excellente façon de détruire une machine ») :

1. **Effort de commande démesuré.** La commande $u = -400\,x_1 - 19{,}75\,x_2$ exige des amplitudes considérables dès que l'état s'écarte un tant soit peu de l'origine. Un actionneur réel sature immédiatement.
2. **Amplification du bruit de mesure.** Le gain élevé multiplie le bruit capteur par 100 sur la voie position : la commande « tremble » en permanence, ce qui use l'actionneur et dégrade la précision réelle.
3. **Excitation de dynamiques non modélisées.** Les modes rapides (flexibilité, jeux, retards de commutation, résonances structurelles) que le modèle d'ordre 2 ignorait sont violemment sollicités et peuvent devenir instables.
4. **Réduction des marges de stabilité.** Un petit retard de calcul ou une petite dynamique négligée suffit alors à faire basculer la boucle.

> **Leçon à retenir.** Le placement de pôles est un *art de compromis* : des pôles rapides améliorent le temps de réponse théorique, mais au prix d'un effort de commande, d'une sensibilité au bruit et d'une exigence sur la bande passante de l'actionneur qui finissent par dégrader les performances réelles. Le chapitre recommande de procéder « par couches » et de toujours vérifier la commande maximale demandée lors d'un transitoire réaliste.

## Chapitre 17 — Retour d'état et observateurs

### Exercice 1 — Observabilité et synthèse de Luenberger

### Question 1 : Matrice d'observabilité

Pour un système linéaire d'ordre $n=2$, la matrice d'observabilité est définie par :
$$
\mathcal{O} = \begin{bmatrix} C \\ CA \end{bmatrix}
$$

Calculons d'abord le produit $CA$ :
$$
CA = \begin{bmatrix}1&0\end{bmatrix} \begin{bmatrix}0&1\\-2&-3\end{bmatrix} = \begin{bmatrix}0&1\end{bmatrix}
$$

On forme alors la matrice $\mathcal{O}$ :
$$
\mathcal{O} = \begin{bmatrix} 1 & 0 \\ 0 & 1 \end{bmatrix}
$$

Son déterminant est $\det(\mathcal{O}) = 1 \neq 0$. La matrice est de rang plein ($\operatorname{rang}\mathcal{O} = 2 = n$). 
**Conclusion :** Le système est complètement observable. L'état initial peut être reconstruit de manière unique à partir de la mesure de $y$ et de ses dérivées.

---

### Question 2 : Synthèse de l'observateur de Luenberger

L'erreur d'estimation $e = x - \hat{x}$ évolue selon la dynamique $\dot{e} = (A-LC)e$. Il faut choisir le gain $L = \begin{bmatrix}\ell_1\\\ell_2\end{bmatrix}$ pour que les valeurs propres de $(A-LC)$ soient $-6$ et $-7$.

Calculons la matrice $A-LC$ :
$$
A-LC = \begin{bmatrix}0&1\\-2&-3\end{bmatrix} - \begin{bmatrix}\ell_1\\\ell_2\end{bmatrix}\begin{bmatrix}1&0\end{bmatrix} = \begin{bmatrix}0&1\\-2&-3\end{bmatrix} - \begin{bmatrix}\ell_1&0\\\ell_2&0\end{bmatrix} = \begin{bmatrix}-\ell_1&1\\-2-\ell_2&-3\end{bmatrix}
$$

Le polynôme caractéristique de cette matrice est :
$$
\det(sI - (A-LC)) = \det\begin{bmatrix}s+\ell_1&-1\\2+\ell_2&s+3\end{bmatrix} = (s+\ell_1)(s+3) + (2+\ell_2)
$$
$$
= s^2 + (3+\ell_1)s + (3\ell_1 + \ell_2 + 2)
$$

Le polynôme caractéristique souhaité, ayant pour racines $-6$ et $-7$, est :
$$
P_{des}(s) = (s+6)(s+7) = s^2 + 13s + 42
$$

Par identification des coefficients, on obtient le système d'équations suivant :
1. $3 + \ell_1 = 13 \implies \ell_1 = 10$
2. $3\ell_1 + \ell_2 + 2 = 42 \implies 3(10) + \ell_2 + 2 = 42 \implies 32 + \ell_2 = 42 \implies \ell_2 = 10$

**Résultat :** Le gain de l'observateur est $L = \begin{bmatrix}10\\10\end{bmatrix}$.

---

### Question 3 : Vérification

Reprenons le calcul du déterminant avec les valeurs trouvées $\ell_1 = 10$ et $\ell_2 = 10$ :
$$
A-LC = \begin{bmatrix}-10&1\\-12&-3\end{bmatrix}
$$
$$
\det(sI - (A-LC)) = \det\begin{bmatrix}s+10&-1\\12&s+3\end{bmatrix} = (s+10)(s+3) - (-1)(12)
$$
$$
= s^2 + 13s + 30 + 12 = s^2 + 13s + 42 = (s+6)(s+7)
$$

Les racines sont bien $s_1 = -6$ et $s_2 = -7$. Le placement de pôles est correct et l'erreur d'estimation convergera exponentiellement vers zéro avec ces dynamiques.

---

### Question 4 : Perte d'observabilité et mode invisible

Si l'on remplace $C$ par $C' = \begin{bmatrix}1&1\end{bmatrix}$, la nouvelle matrice d'observabilité est :
$$
C'A = \begin{bmatrix}1&1\end{bmatrix} \begin{bmatrix}0&1\\-2&-3\end{bmatrix} = \begin{bmatrix}-2&-2\end{bmatrix}
$$
$$
\mathcal{O}' = \begin{bmatrix} 1 & 1 \\ -2 & -2 \end{bmatrix}
$$

On constate que la deuxième ligne est $-2$ fois la première. Le déterminant est nul ($\det(\mathcal{O}') = -2 - (-2) = 0$) et $\operatorname{rang}\mathcal{O}' = 1 < 2$. **Le système n'est plus observable.**

Pour identifier le mode invisible, cherchons les valeurs et vecteurs propres de $A$. Le polynôme caractéristique de $A$ est :
$$
\det(sI-A) = s(s+3) + 2 = s^2 + 3s + 2 = (s+1)(s+2)
$$
Les valeurs propres sont $\lambda_1 = -1$ et $\lambda_2 = -2$.

- Pour $\lambda_1 = -1$ :
$$
(A - \lambda_1 I)v_1 = \begin{bmatrix}1&1\\-2&-2\end{bmatrix}\begin{bmatrix}v_{11}\\v_{12}\end{bmatrix} = \begin{bmatrix}0\\0\end{bmatrix} \implies v_1 = \begin{bmatrix}1\\-1\end{bmatrix}
$$
Testons l'observabilité de ce mode avec la nouvelle sortie : $C'v_1 = \begin{bmatrix}1&1\end{bmatrix}\begin{bmatrix}1\\-1\end{bmatrix} = 1 - 1 = 0$.

- Pour $\lambda_2 = -2$ :
$$
(A - \lambda_2 I)v_2 = \begin{bmatrix}2&1\\-2&-1\end{bmatrix}\begin{bmatrix}v_{21}\\v_{22}\end{bmatrix} = \begin{bmatrix}0\\0\end{bmatrix} \implies v_2 = \begin{bmatrix}1\\-2\end{bmatrix}
$$
Testons ce mode : $C'v_2 = \begin{bmatrix}1&1\end{bmatrix}\begin{bmatrix}1\\-2\end{bmatrix} = 1 - 2 = -1 \neq 0$.

**Conclusion :** Le vecteur propre invisible est $v_1 = \begin{bmatrix}1\\-1\end{bmatrix}$ (ou tout multiple colinéaire), et la valeur propre associée est $\lambda_1 = -1$. 

*Interprétation :* Comme expliqué au paragraphe 17.1 du cours, ce mode propre évolue librement sans laisser la moindre trace sur la sortie $y = x_1 + x_2$. Si l'état initial possède une composante selon $v_1$, celle-ci décroîtra exponentiellement (car $\lambda_1 = -1 < 0$, le système reste donc *détectable*), mais l'observateur sera incapable de la reconstruire ou de corriger une erreur initiale sur cette direction précise.

## Chapitre 18 — Actionneurs électriques : du courant au couple

### Exercice 1 — Caractéristique couple-vitesse d’un moteur CC sous tension fixe

## Corrigé détaillé

**1. Courant en régime établi en fonction de la vitesse**

En régime établi, les grandeurs ne varient plus, donc la dérivée du courant est nulle ($\dot i = 0$). L'équation électrique du moteur $u = Ri + L\dot i + k_e\omega$ se simplifie en :
$$U = Ri + k_e\omega$$
En isolant le courant $i$, on obtient :
$$i(\omega) = \frac{U - k_e\omega}{R}$$
*Application numérique :* $i(\omega) = \frac{24 - 0,05\omega}{1,2} = 20 - 0,04167\omega$ (en ampères, pour $\omega$ en rad/s).

**2. Couple électromagnétique et couple utile**

Le couple électromagnétique produit par le moteur est donné par $\tau_m = k_t i$. En remplaçant $i$ par l'expression précédente :
$$\tau_m(\omega) = k_t \left( \frac{U - k_e\omega}{R} \right) = \frac{k_t U}{R} - \frac{k_t k_e}{R}\omega$$
*Application numérique :* $\tau_m(\omega) = \frac{0,05 \times 24}{1,2} - \frac{0,05 \times 0,05}{1,2}\omega = 1 - 0,002083\omega$ (en N·m).

Le couple utile disponible sur l'arbre doit retrancher le couple de frottement visqueux $b\omega$ :
$$\tau_{\text{utile}}(\omega) = \tau_m(\omega) - b\omega = \frac{k_t U}{R} - \left(\frac{k_t k_e}{R} + b\right)\omega$$
*Application numérique :* $\tau_{\text{utile}}(\omega) = 1 - 0,002083\omega - 0,002\omega = 1 - 0,004083\omega$ (en N·m).

**3. Droite couple-vitesse, couple de calage et vitesse à vide**

La caractéristique est une droite décroissante de la forme $\tau_{\text{utile}} = A - B\omega$.
- **Couple de calage** (à l'arrêt, $\omega = 0$) : 
$$\tau_c = 1 - 0 = 1 \text{ N·m}$$
- **Vitesse à vide** (le moteur ne fournit aucun couple utile, $\tau_{\text{utile}} = 0$) :
$$0 = 1 - 0,004083\omega_0 \implies \omega_0 = \frac{1}{0,004083} \approx 244,9 \text{ rad/s}$$
Pour convertir en tours par minute (tr/min), on multiplie par $\frac{60}{2\pi}$ :
$$N_0 = 244,9 \times \frac{60}{2\pi} \approx 2340 \text{ tr/min}$$

**4. Cas sans frottement visqueux ($b = 0$)**

Si l'on néglige $b$, le couple utile se confond avec le couple électromagnétique :
$$\tau_{\text{utile}}(\omega) = \tau_m(\omega) = 1 - 0,002083\omega$$
Le couple de calage reste inchangé à **1 N·m** (car à $\omega=0$, le frottement est nul de toute façon).
La vitesse à vide devient :
$$\omega_0' = \frac{1}{0,002083} = 480 \text{ rad/s}$$
Soit environ **4 584 tr/min**. Le frottement visqueux réduit donc fortement la vitesse à vide théorique.

**5. Effet de la limitation de courant du variateur**

Le variateur limite le courant à $I_{\max} = 8 \text{ A}$. Le couple électromagnétique maximal possible est donc :
$$\tau_{m,\max} = k_t I_{\max} = 0,05 \times 8 = 0,4 \text{ N·m}$$
Sur la caractéristique couple-vitesse, cela se traduit par un **écrêtement horizontal** (un plateau) à $0,4 \text{ N·m}$ pour les basses vitesses. Le couple utile maximal dans cette zone écrêtée est $\tau_{\text{utile}} = 0,4 - 0,002\omega$. 
Le moteur ne peut plus fournir son couple de calage théorique de 1 N·m : la limitation électronique protège le variateur et le moteur, mais restreint la capacité d'accélération et le couple maximal disponible au démarrage.

### Exercice 2 — Temps de réponse électrique et mécanique d’un petit servomoteur

## Corrigé détaillé

**1. Constante de temps électrique**

La constante de temps électrique $\tau_e$ caractérise la rapidité avec laquelle le courant s'établit dans la bobine. Elle est définie par :
$$\tau_e = \frac{L}{R}$$
*Application numérique :* Avec $L = 1,2 \text{ mH} = 1,2 \times 10^{-3} \text{ H}$ et $R = 6 \ \Omega$ :
$$\tau_e = \frac{1,2 \times 10^{-3}}{6} = 0,2 \times 10^{-3} \text{ s} = 0,2 \text{ ms}$$

**2. Constante de temps mécanique approchée**

La constante de temps mécanique $\tau_m$ caractérise la rapidité de la réponse en vitesse. Son expression approchée (en négligeant l'inductance devant la dynamique mécanique) est :
$$\tau_m \approx \frac{JR}{k_t k_e + bR}$$
Calculons d'abord le dénominateur :
- $k_t k_e = 0,02 \times 0,02 = 0,0004 \text{ (N·m/A)·(V/(rad/s))}$
- $bR = (3 \times 10^{-6}) \times 6 = 18 \times 10^{-6} = 0,000018 \text{ N·m·s/rad·}\Omega$
- Dénominateur = $0,0004 + 0,000018 = 0,000418$

Calculons le numérateur :
- $JR = (8 \times 10^{-6}) \times 6 = 48 \times 10^{-6} \text{ kg·m}^2\cdot\Omega$

*Application numérique :*
$$\tau_m = \frac{48 \times 10^{-6}}{0,000418} \approx 0,1148 \text{ s} \approx 115 \text{ ms}$$

**3. Comparaison et structure de commande**

Le rapport entre les deux constantes de temps est :
$$\frac{\tau_m}{\tau_e} = \frac{115 \text{ ms}}{0,2 \text{ ms}} = 575$$
**Conclusion :** La dynamique électrique est près de 600 fois plus rapide que la dynamique mécanique. Cette séparation claire des échelles de temps justifie l'utilisation d'une **commande en cascade** : on peut concevoir une boucle de courant interne très rapide (qui rend le moteur équivalent à une source de couple idéale) et une boucle de vitesse externe plus lente, sans que les deux dynamiques ne se perturbent mutuellement.

**4. Couple de calage et vitesse à vide**

- **Couple de calage** ($\omega = 0$) : Le courant est limité uniquement par la résistance $R$.
$$\tau_c = k_t \frac{U}{R} = 0,02 \times \frac{12}{6} = 0,04 \text{ N·m}$$
- **Vitesse à vide** ($\tau_{\text{utile}} = 0$) : En utilisant la formule exacte incluant $b$ :
$$\omega_0 = \frac{k_t U}{k_t k_e + bR} = \frac{0,02 \times 12}{0,000418} = \frac{0,24}{0,000418} \approx 574 \text{ rad/s}$$
*(Note : Si on avait négligé $b$, on aurait trouvé $\omega_0 \approx U/k_e = 12/0,02 = 600 \text{ rad/s}$. Le frottement, bien que faible, fait chuter la vitesse à vide de près de 5 %.)*

**5. Inertie ramenée avec réducteur**

L'inertie totale vue par le moteur (inertie équivalente) est la somme de l'inertie du rotor et de l'inertie de la charge divisée par le carré du rapport de réduction $n$ :
$$J_{\text{équivalent}} = J_m + \frac{J_{\text{charge}}}{n^2}$$
*Application numérique :* Avec $n = 50$ et $J_{\text{charge}} = 2 \times 10^{-4} \text{ kg·m}^2$ :
$$J_{\text{équivalent}} = 8 \times 10^{-6} + \frac{2 \times 10^{-4}}{50^2} = 8 \times 10^{-6} + \frac{2 \times 10^{-4}}{2500} = 8 \times 10^{-6} + 0,08 \times 10^{-6} = 8,08 \times 10^{-6} \text{ kg·m}^2$$
**Conclusion :** L'inertie de la charge ramenée au moteur est de $0,08 \times 10^{-6} \text{ kg·m}^2$, ce qui ne représente qu'une augmentation de **1 %** par rapport à l'inertie propre du rotor. La charge ne modifie donc pas fortement $\tau_m$ dans ce cas précis. Le réducteur a parfaitement joué son rôle d'adaptation d'inertie.

### Exercice 3 — Dimensionnement d’un moteur pas-à-pas pour un positionnement discret

## Corrigé détaillé

**1. Résolution en pas entiers et apport du micro-pas**

Un moteur de $1,8^\circ$ effectue $360 / 1,8 = 200$ pas par tour. Avec une vis de pas $p = 5 \text{ mm}$, le déplacement par pas entier est :
$$\Delta x_{\text{pas}} = \frac{p}{200} = \frac{5 \text{ mm}}{200} = 0,025 \text{ mm} = 25 \ \mu\text{m}$$
La résolution visée ($25 \ \mu\text{m}$) est donc **tout juste atteinte** en pas entiers.

Avec un micro-pas 1/8, chaque pas est divisé en 8 incréments. La résolution de commande devient :
$$\Delta x_{\mu\text{pas}} = \frac{25}{8} = 3,125 \ \mu\text{m}$$
*Attention :* Cette valeur est une résolution de commande (le nombre de positions cibles envoyées au driver). La précision réelle de positionnement dépendra du cogging, des jeux mécaniques de la vis et des erreurs de courant. Le micro-pas n'est pas une garantie de précision absolue, mais il améliore grandement la douceur du mouvement.

**2. Estimation du couple moteur nécessaire**

Pour un profil de vitesse triangulaire (accélération constante sur la première moitié du temps, décélération sur la seconde), la distance parcourue est $s = \frac{1}{2} a (T/2)^2 \times 2 = \frac{a T^2}{4}$. L'accélération requise est donc :
$$a = \frac{4s}{T^2} = \frac{4 \times 0,04}{2^2} = 0,04 \text{ m/s}^2$$
La force d'inertie nécessaire pour accélérer la masse $m$ est :
$$F_i = m a = 0,8 \times 0,04 = 0,032 \text{ N}$$
La force totale à vaincre (frottement + inertie) est :
$$F_{\text{tot}} = F_f + F_i = 12 + 0,032 = 12,032 \text{ N}$$
*(On constate que l'inertie est totalement négligeable devant le frottement sec dans cette application lente).*

Le couple moteur requis pour entraîner la vis, en tenant compte de son rendement $\eta$, est :
$$\tau_{\text{req}} = \frac{F_{\text{tot}} \cdot p}{2\pi \eta} = \frac{12,032 \times 0,005}{2\pi \times 0,8} \approx 0,012 \text{ N·m}$$
En appliqu le facteur de sécurité de 2 demandé :
$$\tau_{\text{design}} = 2 \times 0,012 = 0,024 \text{ N·m}$$

**3. Comparaison avec les couples du moteur et vérifications**

Le couple requis ($0,024 \text{ N·m}$) est très inférieur au couple de maintien annoncé ($0,45 \text{ N·m}$). 
Cependant, **le couple de maintien est mesuré à l'arrêt ($\omega = 0$)**. Or, le moteur doit tourner à une vitesse non nulle. À cause de l'inductance des bobines qui empêche le courant de s'établir rapidement et de la force contre-électromotrice, le couple disponible (couple de sortie ou *pull-out*) chute drastiquement avec la vitesse.
**Ce qu'il faut vérifier :** Il est impératif de consulter la courbe de *pull-out* du constructeur pour l'alimentation sous $24 \text{ V}$ et s'assurer que le couple disponible à la vitesse maximale de fonctionnement (calculée à la question suivante) reste supérieur à $0,024 \text{ N·m}$. Il faudra également prévoir une rampe d'accélération pour ne pas dépasser le couple d'appel (*pull-in*) au démarrage.

**4. Vitesse maximale et fréquence de pas**

Dans un profil triangulaire, la vitesse maximale est atteinte à mi-parcours ($t = T/2$) :
$$v_{\max} = a \times \frac{T}{2} = 0,04 \times 1 = 0,04 \text{ m/s}$$
La vitesse de rotation maximale de la vis (et donc du moteur en entraînement direct) est :
$$N_{\max} = \frac{v_{\max}}{p} = \frac{0,04 \text{ m/s}}{0,005 \text{ m/tr}} = 8 \text{ tr/s}$$
Conversion en tours par minute : $8 \times 60 = \mathbf{480 \text{ tr/min}}$.

Fréquence d'excitation correspondante :
- En pas entiers : $f_{\text{pas}} = 8 \text{ tr/s} \times 200 \text{ pas/tr} = 1600 \text{ pas/s}$ (soit **1,6 kHz**).
- En micro-pas 1/8 : $f_{\mu\text{pas}} = 1600 \times 8 = 12800 \text{ pas/s}$ (soit **12,8 kHz**).

**5. Le micro-pas supprime-t-il le risque de perte de pas ?**

**Non.** Le micro-pas permet de lisser le courant, ce qui réduit les vibrations, le bruit et l'excitation des résonances mécaniques (fréquence naturelle du rotor). Il améliore donc la probabilité de ne pas décrocher en rendant le mouvement plus fluide. 
Cependant, si un obstacle imprévu bloque la platine, ou si le couple résistant dépasse le couple magnétique disponible, le rotor sautera des micro-pas exactement comme il sauterait des pas entiers. En boucle ouverte, le driver envoie les impulsions sans vérifier la position réelle : **l'erreur n'est ni détectée ni signalée**. Seule l'ajout d'un capteur de position (encodeur) et la fermeture de la boucle (architecture « servo pas-à-pas ») permettent de garantir l'absence de perte de pas et de corriger l'erreur le cas échéant.

## Chapitre 19 — Variateurs, réducteurs et électronique de puissance

### Exercice 1 — Rapport maximisant l'accélération

### Question 1 — Expression de l'accélération

D'après la section 19.5 du cours, le réducteur remplit deux fonctions vis-à-vis de la charge : il multiplie le couple moteur par $\eta N$ et ramène l'inertie du moteur côté charge sous la forme $N^2 J_m$.

L'équation fondamentale de la dynamique côté charge s'écrit donc :
$$ (J_L + N^2 J_m) \alpha_L = \eta N T_m - T_L $$

En isolant l'accélération, on obtient l'expression demandée :
$$ \alpha_L(N) = \frac{\eta N T_m - T_L}{J_L + N^2 J_m} $$

### Question 2 — Rapport optimal et comparaison

Pour trouver le rapport $N^\star$ qui maximise l'accélération, on annule la dérivée $d\alpha_L/dN$. Le cours établit la formule suivante :
$$ N^\star = \frac{T_L + \sqrt{T_L^2 + (\eta T_m)^2 \dfrac{J_L}{J_m}}}{\eta T_m} $$

**Calcul des termes intermédiaires :**
- Couple moteur effectif : $\eta T_m = 0{,}94 \times 8 = 7{,}52 \text{ N·m}$
- Rapport d'inertie : $\dfrac{J_L}{J_m} = \dfrac{0{,}12}{3 \times 10^{-4}} = 400$
- Racine du rapport d'inertie : $\sqrt{\dfrac{J_L}{J_m}} = \sqrt{400} = 20$

**Application numérique :**
$$ N^\star = \frac{2 + \sqrt{2^2 + (7{,}52)^2 \times 400}}{7{,}52} = \frac{2 + \sqrt{4 + 56{,}5504 \times 400}}{7{,}52} $$
$$ N^\star = \frac{2 + \sqrt{4 + 22620{,}16}}{7{,}52} = \frac{2 + \sqrt{22624{,}16}}{7{,}52} \approx \frac{2 + 150{,}413}{7{,}52} \approx 20{,}27 $$

**Comparaison :**
La valeur $\sqrt{J_L/J_m} = 20$ correspond au rapport optimal théorique si le couple résistant $T_L$ était nul (cas de la pure adaptation d'impédance inertielle). Ici, la présence du couple résistant $T_L = 2 \text{ N·m}$ décale légèrement l'optimum vers une valeur plus élevée ($20{,}27 > 20$). Comme le souligne le cours, lorsqu'il y a un couple résistant, « davantage de couple devient plus utile que davantage de légèreté apparente », ce qui pousse à augmenter légèrement le rapport de réduction pour vaincre ce couple.

### Question 3 — Évaluation et analyse

Évaluons $\alpha_L(N)$ pour les trois valeurs de $N$ demandées.

**Pour $N = 10$ (système sous-réduit) :**
$$ \alpha_L(10) = \frac{7{,}52 \times 10 - 2}{0{,}12 + 10^2 \times 3 \times 10^{-4}} = \frac{75{,}2 - 2}{0{,}12 + 0{,}03} = \frac{73{,}2}{0{,}15} = 488 \text{ rad/s}^2 $$

**Pour $N = N^\star \approx 20{,}27$ (optimum) :**
$$ \alpha_L(20{,}27) = \frac{7{,}52 \times 20{,}27 - 2}{0{,}12 + (20{,}27)^2 \times 3 \times 10^{-4}} \approx \frac{152{,}43 - 2}{0{,}12 + 0{,}123} \approx \frac{150{,}43}{0{,}243} \approx 618{,}4 \text{ rad/s}^2 $$
*(Note : en utilisant la valeur exacte non arrondie de $N^\star$, le résultat précis est bien de $618{,}4 \text{ rad/s}^2$.)*

**Pour $N = 40$ (système sur-réduit) :**
$$ \alpha_L(40) = \frac{7{,}52 \times 40 - 2}{0{,}12 + 40^2 \times 3 \times 10^{-4}} = \frac{300{,}8 - 2}{0{,}12 + 0{,}48} = \frac{298{,}8}{0{,}60} = 498 \text{ rad/s}^2 $$

**Que constate-t-on ?**
1. Le maximum d'accélération est logiquement obtenu pour le rapport optimal $N^\star$ ($\approx 618 \text{ rad/s}^2$).
2. La courbe $\alpha_L(N)$ est relativement « plate » autour de son optimum mais asymétrique. 
3. Pour $N=10$, l'inertie ramenée du moteur est très faible ($0{,}03 \text{ kg·m}^2$), mais le couple disponible côté charge ($73{,}2 \text{ N·m}$ nets) limite la capacité d'accélération.
4. Pour $N=40$, le couple réfléchi est très important ($>298 \text{ N·m}$ nets), mais l'inertie du moteur ramenée à la charge ($N^2 J_m = 0{,}48 \text{ kg·m}^2$) devient largement prépondérante devant l'inertie de la charge elle-même ($0{,}12 \text{ kg·m}^2$). Le moteur doit alors dépenser la majeure partie de son couple pour accélérer sa propre inertie « démultipliée », ce qui plombe l'accélération globale.

Cet exercice illustre parfaitement le compromis fondamental de l'adaptation d'impédance mécanique : « plus c'est réduit, mieux c'est » est faux, car la pénalité inertielle en $N^2$ finit toujours par l'emporter sur le gain de couple linéaire en $N$.

## Chapitre 20 — Actionneurs hydrauliques et pneumatiques

### Exercice 1 — Raideur hydraulique d'un vérin

**Données :** $D = 80\ \text{mm} = 0{,}080\ \text{m}$, $d = 40\ \text{mm} = 0{,}040\ \text{m}$, $L = 600\ \text{mm} = 0{,}600\ \text{m}$, $\beta = 1600\ \text{MPa} = 1{,}6 \times 10^9\ \text{Pa}$. Volumes morts négligés.

---

### 1. Surfaces actives $S_1$ et $S_2$

**Côté piston (chambre pleine)** : la pression s'exerce sur toute la section circulaire du piston.

$$S_1 = \frac{\pi D^2}{4} = \frac{\pi \times (0{,}080)^2}{4} = \frac{\pi \times 6{,}4 \times 10^{-3}}{4} = \pi \times 1{,}6 \times 10^{-3}$$

$$\boxed{S_1 = 5{,}027 \times 10^{-3}\ \text{m}^2 \quad \text{soit } 50{,}27\ \text{cm}^2}$$

**Côté tige (chambre annulaire)** : la tige traverse la chambre et réduit la surface sur laquelle le fluide pousse. On soustrait la section de la tige.

$$S_2 = \frac{\pi (D^2 - d^2)}{4} = \frac{\pi \times \big((0{,}080)^2 - (0{,}040)^2\big)}{4} = \frac{\pi \times (6{,}4 - 1{,}6) \times 10^{-3}}{4} = \frac{\pi \times 4{,}8 \times 10^{-3}}{4}$$

$$\boxed{S_2 = 3{,}770 \times 10^{-3}\ \text{m}^2 \quad \text{soit } 37{,}70\ \text{cm}^2}$$

**Vérification du rapport** : $S_2/S_1 = 3{,}770 / 5{,}027 = 0{,}75$. La tige (diamètre moitié du piston) retranche exactement un quart de la surface. Cette asymétrie est typique et aura une conséquence directe sur la position du minimum de raideur.

---

### 2. Volumes $V_1(x)$ et $V_2(x)$

On définit $x$ comme la position du piston mesurée depuis le fond de la chambre piston ($x = 0$ : piston tout rentré ; $x = L$ : piston tout sorti). Les volumes morts sont négligés.

**Chambre piston** : le volume est un cylindre de section $S_1$ et de longueur $x$.

$$\boxed{V_1(x) = S_1 \cdot x}$$

**Chambre tige** : quand le piston est à la position $x$, la longueur restante de la chambre côté tige est $(L - x)$. Le volume actif est la section annulaire $S_2$ multipliée par cette longueur.

$$\boxed{V_2(x) = S_2 \cdot (L - x)}$$

**Remarque** : on voit que lorsque $x \to 0$, $V_1 \to 0$ (et $V_2 \to S_2 L$) ; lorsque $x \to L$, $V_2 \to 0$ (et $V_1 \to S_1 L$). Sans volumes morts, l'un des volumes s'annule en fin de course, ce qui fera tendre la raideur vers l'infini — un artefact du modèle idéalisé.

---

### 3. Raideur hydraulique pour trois positions

La formule générale de la raideur hydraulique d'un vérin double effet est (cf. § 20.3) :

$$k_h(x) = \beta \cdot \frac{S_1^2}{V_1(x)} + \beta \cdot \frac{S_2^2}{V_2(x)}$$

En remplaçant $V_1 = S_1 x$ et $V_2 = S_2(L - x)$, les surfaces se simplifient :

$$k_h(x) = \beta \left( \frac{S_1^2}{S_1 \cdot x} + \frac{S_2^2}{S_2 \cdot (L - x)} \right) = \boxed{\beta \left( \frac{S_1}{x} + \frac{S_2}{L - x} \right)}$$

Cette forme simplifiée est très pratique : la raideur dépend uniquement des surfaces et des distances du piston aux deux fonds de chambre.

On calcule pour chaque position avec $\beta = 1{,}6 \times 10^9\ \text{Pa}$ :

**Pour $x = 0{,}10\ \text{m}$** (piston proche du fond piston) :

$$\frac{S_1}{x} = \frac{5{,}027 \times 10^{-3}}{0{,}10} = 5{,}027 \times 10^{-2}\ \text{m}$$

$$\frac{S_2}{L - x} = \frac{3{,}770 \times 10^{-3}}{0{,}60 - 0{,}10} = \frac{3{,}770 \times 10^{-3}}{0{,}50} = 7{,}540 \times 10^{-3}\ \text{m}$$

$$k_h(0{,}10) = 1{,}6 \times 10^9 \times (5{,}027 \times 10^{-2} + 7{,}540 \times 10^{-3}) = 1{,}6 \times 10^9 \times 5{,}781 \times 10^{-2}$$

$$\boxed{k_h(0{,}10\ \text{m}) \approx 9{,}25 \times 10^7\ \text{N/m} = 92{,}5\ \text{MN/m}}$$

Le terme dominant est $S_1/x$ : le petit volume côté piston rend cette chambre très raide.

**Pour $x = 0{,}30\ \text{m}$** (milieu de course) :

$$\frac{S_1}{x} = \frac{5{,}027 \times 10^{-3}}{0{,}30} = 1{,}676 \times 10^{-2}\ \text{m}$$

$$\frac{S_2}{L - x} = \frac{3{,}770 \times 10^{-3}}{0{,}30} = 1{,}257 \times 10^{-2}\ \text{m}$$

$$k_h(0{,}30) = 1{,}6 \times 10^9 \times (1{,}676 \times 10^{-2} + 1{,}257 \times 10^{-2}) = 1{,}6 \times 10^9 \times 2{,}932 \times 10^{-2}$$

$$\boxed{k_h(0{,}30\ \text{m}) \approx 4{,}69 \times 10^7\ \text{N/m} = 46{,}9\ \text{MN/m}}$$

**Pour $x = 0{,}50\ \text{m}$** (piston proche du fond tige) :

$$\frac{S_1}{x} = \frac{5{,}027 \times 10^{-3}}{0{,}50} = 1{,}005 \times 10^{-2}\ \text{m}$$

$$\frac{S_2}{L - x} = \frac{3{,}770 \times 10^{-3}}{0{,}10} = 3{,}770 \times 10^{-2}\ \text{m}$$

$$k_h(0{,}50) = 1{,}6 \times 10^9 \times (1{,}005 \times 10^{-2} + 3{,}770 \times 10^{-2}) = 1{,}6 \times 10^9 \times 4{,}775 \times 10^{-2}$$

$$\boxed{k_h(0{,}50\ \text{m}) \approx 7{,}64 \times 10^7\ \text{N/m} = 76{,}4\ \text{MN/m}}$$

Le terme dominant est maintenant $S_2/(L-x)$ : le petit volume côté tige impose sa raideur.

**Tableau récapitulatif :**

| Position $x$ | Terme $S_1/x$ (m) | Terme $S_2/(L-x)$ (m) | $k_h$ (MN/m) |
|---|---|---|---|
| 0,10 m | 0,05027 | 0,00754 | 92,5 |
| 0,30 m | 0,01676 | 0,01257 | 46,9 |
| 0,50 m | 0,01005 | 0,03770 | 76,4 |

---

### 4. Tracé de $k_h(x)$, minimum et maximum

**Recherche analytique du minimum.** On cherche $x^*$ tel que $\frac{dk_h}{dx} = 0$ :

$$\frac{dk_h}{dx} = \beta \left( -\frac{S_1}{x^2} + \frac{S_2}{(L - x)^2} \right) = 0$$

$$\frac{S_2}{(L - x)^2} = \frac{S_1}{x^2} \quad \Longrightarrow \quad \frac{(L - x)^2}{x^2} = \frac{S_2}{S_1}$$

$$\frac{L - x}{x} = \sqrt{\frac{S_2}{S_1}} = \sqrt{\frac{3{,}770}{5{,}027}} = \sqrt{0{,}75} = \frac{\sqrt{3}}{2} \approx 0{,}8660$$

On isole $x$ :

$$\frac{L}{x} - 1 = 0{,}8660 \quad \Longrightarrow \quad \frac{L}{x} = 1{,}8660$$

$$\boxed{x^* = \frac{L}{1{,}8660} = \frac{0{,}600}{1{,}8660} \approx 0{,}322\ \text{m} = 322\ \text{mm}}$$

Le point de raideur minimale n'est **pas au milieu de course** ($300\ \text{mm}$) mais est décalé de $22\ \text{mm}$ vers la chambre piston. C'est une conséquence directe de l'asymétrie des surfaces : la chambre tige, plus petite, se raidit plus vite quand son volume diminue, ce qui repousse le minimum vers la chambre piston.

**Valeur du minimum.** On peut utiliser la forme compacte (en injectant $x^*$ dans $k_h$) :

$$k_{h,\min} = \frac{\beta}{L} \left( \sqrt{S_1} + \sqrt{S_2} \right)^2$$

Vérifions : $\sqrt{S_1} = \sqrt{5{,}027 \times 10^{-3}} = 7{,}090 \times 10^{-2}\ \text{m}$ ; $\sqrt{S_2} = \sqrt{3{,}770 \times 10^{-3}} = 6{,}140 \times 10^{-2}\ \text{m}$.

$$(\sqrt{S_1} + \sqrt{S_2})^2 = (7{,}090 \times 10^{-2} + 6{,}140 \times 10^{-2})^2 = (1{,}323 \times 10^{-1})^2 = 1{,}750 \times 10^{-2}\ \text{m}^2$$

$$\boxed{k_{h,\min} = \frac{1{,}6 \times 10^9}{0{,}600} \times 1{,}750 \times 10^{-2} \approx 4{,}67 \times 10^7\ \text{N/m} = 46{,}7\ \text{MN/m}}$$

(Cohérent avec les $46{,}9\ \text{MN/m}$ calculés à $x = 0{,}30\ \text{m}$, très proche de $x^* = 0{,}322\ \text{m}$.)

**Maximum.** Sur l'intervalle ouvert $]0\,;\,L[$, quand $x \to 0^+$, le terme $S_1/x \to +\infty$ ; quand $x \to L^-$, le terme $S_2/(L-x) \to +\infty$. La raideur tend donc vers l'infini aux deux extrémités. **Ce comportement asymptotique est un artefact du modèle sans volumes morts.** En pratique, les volumes de tuyauterie, d'orifices et de raccords (quelques cm³) plafonnent la raideur à une valeur finie $k_{h,\max} \approx \beta S^2 / V_{\text{mort}}$.

**Allure de la courbe.** $k_h(x)$ présente une forme en « U » dissymétrique, avec une branche gauche (côté piston) plus raide que la branche droite (côté tige), et un minimum décalé à $x^* \approx 322\ \text{mm}$.

---

### 5. Effet de 2 % d'air dissous

Avec 2 % d'air en volume, le module de compressibilité effectif chute de $\beta = 1600\ \text{MPa}$ à $\beta_{\text{eff}} = 80\ \text{MPa}$.

La raideur hydraulique étant **proportionnelle à $\beta$** (voir la formule $k_h = \beta(S_1/x + S_2/(L-x))$), le rapport de division est directement :

$$\boxed{\frac{k_{h,\text{sans air}}}{k_{h,\text{avec air}}} = \frac{\beta}{\beta_{\text{eff}}} = \frac{1600}{80} = 20}$$

**La raideur est divisée par 20.** Par exemple, à $x = 0{,}30\ \text{m}$, on passe de $46{,}9\ \text{MN/m}$ à :

$$k_h^{\text{air}}(0{,}30) = \frac{46{,}9}{20} \approx 2{,}35\ \text{MN/m}$$

**Conséquence dynamique.** La fréquence propre hydraulique $\omega_n = \sqrt{k_h / m}$ est proportionnelle à $\sqrt{k_h}$, donc à $\sqrt{\beta}$. Le rapport de division de la fréquence propre est :

$$\frac{\omega_{n,\text{sans air}}}{\omega_{n,\text{avec air}}} = \sqrt{20} \approx 4{,}47$$

**La fréquence propre est divisée par environ 4,5.** Un vérin qui pouvait répondre à 50 Hz se retrouve limité à ~11 Hz. C'est exactement ce qu'on observe en TP lorsqu'un circuit est mal purgé : le vérin devient « mou », oscille lentement, et aucun réglage du correcteur PID ne parvient à restaurer la précision. D'où l'importance critique de la purge et de la conception du réservoir (qui doit permettre aux bulles de remonter en surface).

**Ordre de grandeur pour l'ingénieur** : même 1 % d'air peut diviser $\beta$ par 10, et donc la raideur par 10 et la fréquence propre par ~3. Un circuit hydraulique de précision exige un fluide propre et dégazé.

## Chapitre 21 — Actionneurs souples et matériaux intelligents

### Exercice 1 — Course d'un vérin à parois plissantes

**Exercice 1 — Course d'un vérin à parois plissantes**

**1. Force axiale exercée par la pression**

L'aire projetée sur laquelle s'applique la pression est donnée par la formule du cours : $A_{\mathrm{eff}} = \pi R^2$.
Avec $R = 10\,\mathrm{mm} = 0{,}010\,\mathrm{m}$, on obtient :
$$A_{\mathrm{eff}} = \pi \times (0{,}010)^2 \approx 3{,}14 \times 10^{-4}\,\mathrm{m^2}$$
La force axiale $F$ générée par la pression $p = 120\,\mathrm{kPa} = 120 \times 10^3\,\mathrm{Pa}$ est :
$$F = p A_{\mathrm{eff}} = 120 \times 10^3 \times 3{,}14 \times 10^{-4} \approx 37{,}7\,\mathrm{N}$$

**2. Raideur équivalente du soufflet**

Le texte précise qu'un soufflet se modélise comme $N$ ressorts en série, chacun de raideur $k_p$. La raideur équivalente $k_{\mathrm{eq}}$ de $N$ ressorts en série est :
$$k_{\mathrm{eq}} = \frac{k_p}{N}$$
Avec $N = 6$ et $k_p = 3{,}8 \times 10^3\,\mathrm{N/m}$ :
$$k_{\mathrm{eq}} = \frac{3800}{6} \approx 633\,\mathrm{N/m}$$

**3. Course élastique et comparaison avec la course géométrique**

La course élastique prédite $\Delta L_{\mathrm{élast}}$ sous l'effet de la force $F$ est donnée par la loi de Hooke :
$$\Delta L_{\mathrm{élast}} = \frac{F}{k_{\mathrm{eq}}} = \frac{37{,}7}{633} \approx 0{,}0595\,\mathrm{m} = 59{,}5\,\mathrm{mm}$$

La course géométrique maximale $\Delta L_{\mathrm{géom}}$ correspond à l'extension maximale de chaque pli. Le pas initial est $q_0 = 12\,\mathrm{mm}$ et le pas maximal est $q_{\max} = 22\,\mathrm{mm}$. L'extension maximale par pli est donc $q_{\max} - q_0 = 10\,\mathrm{mm}$. Pour $N = 6$ plis :
$$\Delta L_{\mathrm{géom}} = N (q_{\max} - q_0) = 6 \times 10 = 60\,\mathrm{mm}$$

**Conclusion :** La course élastique prédite ($59{,}5\,\mathrm{mm}$) est extrêmement proche de la course géométrique maximale ($60\,\mathrm{mm}$). Le soufflet travaille donc presque en butée mécanique. En pratique, la raideur d'un pli n'est pas constante : elle augmente fortement en fin d'extension (raidissement géométrique et matériel). Le modèle linéaire surestime donc la course réelle. Une marge de conception est indispensable pour éviter d'endommager les plis par poinçonnement ou fatigue excessive.

### Exercice 2 — Force d'un muscle SMA

**Exercice 2 — Force d'un muscle SMA**

**1. Force développée par un fil**

La section droite du fil de diamètre $d = 0{,}5\,\mathrm{mm} = 0{,}5 \times 10^{-3}\,\mathrm{m}$ est :
$$A = \pi \left(\frac{d}{2}\right)^2 = \pi \times (0{,}25 \times 10^{-3})^2 \approx 1{,}96 \times 10^{-7}\,\mathrm{m^2}$$
La force de contraction $F_1$ s'obtient en multipliant la contrainte de transformation $\sigma_{\mathrm{trans}}$ par la section :
$$F_1 = \sigma_{\mathrm{trans}} A = 180 \times 10^6 \times 1{,}96 \times 10^{-7} \approx 35{,}3\,\mathrm{N}$$

**2. Force d'un faisceau de 12 fils**

En supposant une répartition idéale et uniforme de la charge et de la température, la force totale est la somme des forces individuelles :
$$F_{12} = 12 \times F_1 = 12 \times 35{,}3 \approx 424\,\mathrm{N}$$

**3. Travail mécanique et énergie sensible**

La course récupérée par le faisceau (identique à celle d'un fil) est :
$$\Delta L = \varepsilon L = 0{,}04 \times 0{,}10 = 0{,}004\,\mathrm{m} = 4\,\mathrm{mm}$$
Le travail mécanique fourni sur un cycle est :
$$W = F_{12} \Delta L = 424 \times 0{,}004 \approx 1{,}7\,\mathrm{J}$$

Calculons maintenant l'énergie thermique nécessaire. Le volume total des 12 fils est :
$$V_{12} = 12 \times A \times L = 12 \times 1{,}96 \times 10^{-7} \times 0{,}10 \approx 2{,}35 \times 10^{-7}\,\mathrm{m^3}$$
La masse totale est :
$$m = \rho V_{12} = 6450 \times 2{,}35 \times 10^{-7} \approx 1{,}52 \times 10^{-3}\,\mathrm{kg}$$
L'énergie sensible (chaleur nécessaire pour élever la température de $\Delta T = 60\,\mathrm{K}$) est :
$$Q_{\mathrm{sens}} = m c \Delta T = 1{,}52 \times 10^{-3} \times 500 \times 60 \approx 45{,}6\,\mathrm{J}$$

**Comparaison et effet de la chaleur latente :**
Le travail mécanique ($1{,}7\,\mathrm{J}$) est très inférieur à l'énergie sensible dépensée ($45{,}6\,\mathrm{J}$), ce qui donne un rendement thermomécanique apparent d'environ $3{,}7\,\%$. 
De plus, il faut ajouter la chaleur latente de transformation $m L_t$ (énergie nécessaire au changement de phase martensite-austénite), ainsi que les pertes thermiques vers l'environnement. L'énergie totale à fournir est donc bien supérieure à $45{,}6\,\mathrm{J}$, ce qui réduit encore le rendement global. Ce résultat illustre parfaitement la remarque du chapitre : le NiTi offre une grande compacité et une forte densité de déplacement, mais son efficacité énergétique reste très modeste.

### Exercice 3 — Comparaison de bandes passantes pour une préhension

**Exercice 3 — Comparaison de bandes passantes pour une préhension**

**Analyse fréquentielle des actionneurs**

Pour un système du premier ordre de constante de temps $\tau$, la fonction de transfert en boucle ouverte a pour module une fréquence de coupure à $-3\,\mathrm{dB}$ donnée par $f_c = \frac{1}{2\pi\tau}$, et son déphasage à une fréquence $f$ est $\varphi = -\arctan(2\pi f \tau)$.
La pince doit réagir à un glissement détecté à $5\,\mathrm{Hz}$, et on évalue le déphasage à $f = 2\,\mathrm{Hz}$ pour comparer les dynamiques.

**1. Muscle pneumatique (PAM)**
- Constante de temps : $\tau_{\mathrm{PAM}} = 0{,}12\,\mathrm{s}$
- Fréquence de coupure : $f_c = \frac{1}{2\pi \times 0{,}12} \approx 1{,}33\,\mathrm{Hz}$
- Déphasage à $2\,\mathrm{Hz}$ : $\varphi = -\arctan(2\pi \times 2 \times 0{,}12) = -\arctan(1{,}51) \approx -56^\circ$

**2. Fil à mémoire de forme (SMA)**
- Constante de temps : $\tau_{\mathrm{SMA}} = 2{,}0\,\mathrm{s}$
- Fréquence de coupure : $f_c = \frac{1}{2\pi \times 2{,}0} \approx 0{,}08\,\mathrm{Hz}$
- Déphasage à $2\,\mathrm{Hz}$ : $\varphi = -\arctan(2\pi \times 2 \times 2{,}0) = -\arctan(25{,}1) \approx -88^\circ$

**3. Élastomère diélectrique (DEA)**
- Constante de temps : $\tau_{\mathrm{DEA}} = 0{,}008\,\mathrm{s}$
- Fréquence de coupure : $f_c = \frac{1}{2\pi \times 0{,}008} \approx 19{,}9\,\mathrm{Hz}$
- Déphasage à $2\,\mathrm{Hz}$ : $\varphi = -\arctan(2\pi \times 2 \times 0{,}008) = -\arctan(0{,}10) \approx -6^\circ$

**Conclusion sur la capacité de réaction anti-glissement**

Pour corriger un glissement à $5\,\mathrm{Hz}$, l'actionneur doit posséder une bande passante bien supérieure à cette fréquence et un déphasage minimal pour ne pas déstabiliser la boucle de commande.
- **Le DEA** est le seul candidat viable pour cette tâche rapide : sa fréquence de coupure ($\sim 20\,\mathrm{Hz}$) est largement au-dessus de $5\,\mathrm{Hz}$, et son déphasage reste très faible. Il peut assurer le réflexe anti-glissement.
- **Le PAM** est trop lent ($f_c \approx 1{,}3\,\mathrm{Hz}$). À $2\,\mathrm{Hz}$, son amplitude est déjà atténuée et son déphasage important ($-56^\circ$). Il est inadapté à la correction rapide, mais reste excellent pour la fermeture lente et le maintien de la prise (force importante, douceur).
- **Le SMA** est quasi-inexistant dans la bande utile ($f_c \approx 0{,}08\,\mathrm{Hz}$, déphasage de $-88^\circ$). Il ne peut pas participer à une boucle de réflexe. Son usage doit être réservé à de l'anticipation (pré-chauffe, pré-positionnement) ou à des verrouillages lents.

**Ouverture architecturale :** Une solution hybride est souvent retenue en robotique souple. On utilise un actionneur lent mais puissant (PAM ou SMA) pour la préhension globale, et on ajoute une élasticité série (SEA) ou un DEA localisé pour fournir une mesure de force immédiate et absorber le choc initial ou corriger le micro-glissement. La commande vient alors exploiter la complémentarité des échelles de temps.

## Chapitre 22 — Sûreté de fonctionnement : quand la boucle ne suffit plus

### Exercice 1 — Probabilité de défaillance d'une architecture 1oo2

**Données extraites de l'énoncé**

- Taux de défaillance dangereuse non détectée par canal : $\lambda_{DU} = 2{,}0 \times 10^{-6}\ \mathrm{h}^{-1}$.
- Intervalle entre tests de preuve (test supposé parfait) : $T = 8\,760\ \mathrm{h}$, soit une année civile.
- Mode de fonctionnement : **faible demande** → on utilise le $PFD_{avg}$.
- Deux cas : architecture 1oo2 avec $\beta = 0$ puis avec $\beta = 0{,}02$.

**Étape 1 — Quantité intermédiaire commune**

Tous les calculs font intervenir le produit $\lambda_{DU}\,T$ :

$$\lambda_{DU}\,T = 2{,}0\times 10^{-6} \times 8\,760 = 1{,}752 \times 10^{-2}$$

Cette valeur, sans dimension, est bien inférieure à 1, ce qui justifie l'usage des formules approchées du chapitre.

---

**Étape 2 — Référence : architecture 1oo1 (canal unique)**

Formule du chapitre 22 :

$$PFD_{avg,\,1oo1} \approx \frac{\lambda_{DU}\,T}{2}$$

Application :

$$PFD_{avg,\,1oo1} \approx \frac{1{,}752 \times 10^{-2}}{2} = 8{,}76 \times 10^{-3}$$

**Situer par rapport aux SIL** (bornes inférieure incluse, supérieure exclue) :

- SIL 1 : $10^{-2} \le PFD_{avg} < 10^{-1}$
- SIL 2 : $10^{-3} \le PFD_{avg} < 10^{-2}$

$8{,}76 \times 10^{-3}$ appartient à l'intervalle $[10^{-3},\,10^{-2}[$, donc **niveau SIL 2**.

---

**Étape 3 — Architecture 1oo2 avec canaux indépendants ($\beta = 0$)**

Formule approchée du chapitre :

$$PFD_{avg,\,1oo2} \approx \frac{(\lambda_{DU}\,T)^2}{3}$$

Application :

$$(\lambda_{DU}\,T)^2 = (1{,}752 \times 10^{-2})^2 = 3{,}0695 \times 10^{-4}$$

$$PFD_{avg,\,1oo2} \approx \frac{3{,}0695 \times 10^{-4}}{3} \approx 1{,}02 \times 10^{-4}$$

**Situer par rapport aux SIL** :

- SIL 3 : $10^{-4} \le PFD_{avg} < 10^{-3}$

$1{,}02 \times 10^{-4} \in [10^{-4},\,10^{-3}[$, donc **niveau SIL 3**.

Le gain par rapport au 1oo1 est d'environ un facteur 86, proche de deux ordres de grandeur : la redondance apporte bien un saut de SIL.

---

**Étape 4 — Architecture 1oo2 en prenant en compte la cause commune ($\beta = 0{,}02$)**

Formule complète du chapitre :

$$PFD_{avg,\,1oo2} \approx \frac{\big[(1-\beta)\,\lambda_{DU}\,T\big]^2}{3} + \frac{\beta\,\lambda_{DU}\,T}{2}$$

*Terme indépendant* (défaillances non corrélées) :

$$(1-\beta)\,\lambda_{DU}\,T = 0{,}98 \times 1{,}752 \times 10^{-2} = 1{,}717 \times 10^{-2}$$

$$\frac{(1{,}717 \times 10^{-2})^2}{3} = \frac{2{,}948 \times 10^{-4}}{3} \approx 9{,}83 \times 10^{-5}$$

*Terme de cause commune* (même cause frappant les deux canaux) :

$$\frac{\beta\,\lambda_{DU}\,T}{2} = \frac{0{,}02 \times 1{,}752 \times 10^{-2}}{2} = \frac{3{,}504 \times 10^{-4}}{2} \approx 1{,}75 \times 10^{-4}$$

*Total* :

$$PFD_{avg,\,1oo2} \approx 9{,}83 \times 10^{-5} + 1{,}75 \times 10^{-4} \approx 2{,}73 \times 10^{-4}$$

**Situer par rapport aux SIL** : $2{,}73 \times 10^{-4} \in [10^{-4},\,10^{-3}[$, donc on reste dans le **SIL 3**, mais en partie basse de l'intervalle de marge.

---

**Étape 5 — Lecture physique du résultat**

| Architecture | $PFD_{avg}$ | SIL | Commentaire |
|---|---:|:---:|---|
| 1oo1 | $8{,}76 \times 10^{-3}$ | SIL 2 | Référence |
| 1oo2, $\beta=0$ | $1{,}02 \times 10^{-4}$ | SIL 3 | Redondance pure, gain ≈ 86 |
| 1oo2, $\beta=0{,}02$ | $2{,}73 \times 10^{-4}$ | SIL 3 | Le terme de cause commune ($1{,}75 \times 10^{-4}$) représente **≈ 64 %** du total |

Deux conclusions pédagogiques importantes :

1. **Le facteur $\beta$, même petit, domine le calcul.** Avec $\beta = 0{,}02$, la cause commune contribue plus que les défaillances indépendantes. Améliorer encore le $\lambda_{DU}$ individuel (meilleur capteur) n'aurait qu'un effet marginal tant que les causes partagées (alimentation commune, environnement thermique, logiciel commun, convertisseur unique…) ne sont pas réduites.
2. **Le saut de SIL n'est acquis que sous hypothèse de séparation réelle.** Pour gagner encore (viser un SIL 3 « robuste »), il faut diversifier : technologies différentes, alimentations séparées, horloges indépendantes, équipes de développement distinctes pour les canaux critiques.

### Exercice 2 — Concevoir une fonction STO sur un variateur (objectif PL d)

**Objectif** : concevoir une fonction *Safe Torque Off* (STO) sur un variateur triphasé alimentant un moteur à aimants permanents, en visant le niveau de performance **PL d** (ISO 13849). Rappel du chapitre : STO supprime l'alimentation des éléments qui produisent le couple moteur, **mais ne coupe pas nécessairement l'électronique de puissance, ne décharge pas le bus DC et n'immobilise pas la charge**. Ces limites doivent être prises en compte dès la conception.

---

### 1. Entrées de sécurité

- **Deux entrées distinctes**, par exemple deux fils 24 V à contact **normalement fermé**, pilotés par un relais de sécurité ou un automate de sécurité en amont.
- Chaque entrée est **surveillée individuellement** :
  - détection de **circuit ouvert** (fil coupé),
  - détection de **court-circuit** entre les deux canaux ou vers la masse,
  - détection de **désaccord persistant** entre les deux canaux au-delà d'un temps de tolérance $t_{disc}$ défini (quelques dizaines de ms).
- Les deux entrées sont **galvaniquement séparées** de la commande ordinaire et alimentées par une source dédiée (pas l'alimentation de commande du variateur), afin de réduire le $\beta$ de cause commune.
- Le circuit d'entrée est **fail-safe** : perte d'alimentation, rupture de fil ou défaut → état STO automatiquement demandé.

---

### 2. Logique de traitement

- Une **logique de sécurité dédiée**, physiquement séparée du calculateur de régulation (canal matériel distinct ou microcontrôleur de sécurité avec horloge propre).
- **Vote 1oo2** sur les entrées : toute demande d'arrêt sur l'un des deux canaux entraîne l'activation de STO.
- **Comparateur croisé** entre les deux canaux : en cas de désaccord supérieur à $t_{disc}$, le système passe en STO et signale un défaut (diagnostic).
- **Watchdog à fenêtre temporelle** sur le processeur de sécurité : le processeur doit réarmer le watchdog dans une fenêtre définie ; un réarmement trop tôt, trop tard ou absent déclenche STO.
- La logique de sécurité **ne dépend pas** du logiciel de régulation : un plantage de la boucle de vitesse, une corruption de gains ou un mode erroné ne doivent pas empêcher STO.
- Toute la partie logique suit les exigences PL d : catégorie 3 typique, $MTTF_d$ élevé des composants, $DC_{avg}$ moyenne à haute, mesures contre les défaillances de cause commune (séparation, diversité, environnement).

---

### 3. Sorties : inhibition du couple

- La sortie de la logique de sécurité **inhibe directement les signaux de commande de gâchette** (gate) des transistors de puissance (IGBT ou MOSFET de l'onduleur).
- Cette inhibition est **matérielle** (ligne de gate bloquée à l'état bas par un driver dédié) et non seulement logicielle : même un firmware corrompu ne peut pas restaurer les impulsions.
- Conséquence immédiate : **plus de courant moteur contrôlé, donc plus de couple électromagnétique produit**. Le moteur à aimants permanents évolue alors librement, freiné uniquement par ses frottements et par la charge.
- Une **sortie de feedback** (relais ou collecteur ouvert) renvoie l'état STO vers le système de commande supérieur, pour surveillance et journalisation.

---

### 4. Surveillances et diagnostics

La couverture de diagnostic $DC$ contribue directement au PL d. On prévoit au minimum :

- **Surveillance des entrées** : court-circuit, coupure, désaccord, tension hors plage.
- **Surveillance des sorties** : test périodique de la chaîne de coupure (par exemple forçage test bref d'un transistor hors des périodes de fonctionnement, avec vérification du courant résultant).
- **Surveillance du feedback** : cohérence entre l'état STO demandé et l'état renvoyé par la sortie de feedback.
- **Surveillance de l'alimentation de sécurité** : détection de chute en dessous d'un seuil.
- **Surveillance d'horloge et de watchdog** : détection de dérive ou d'absence de réarmement.
- **Journalisation inaltérable** des déclenchements, des défauts et des tentatives de réarmement.

---

### 5. Comportement en cas de défaut

Règle fondamentale du chapitre : **« on verra bien » n'est pas une stratégie de sûreté**. Chaque faute identifiée conduit à un comportement défini :

| Défaut détecté | Action |
|---|---|
| Ouverture d'une entrée de sécurité | Passage en STO immédiat, défaut signalé |
| Court-circuit d'une entrée | Passage en STO, réarmement interdit avant réparation |
| Désaccord entre canaux $> t_{disc}$ | STO + défaut de diagnostic |
| Perte d'alimentation de sécurité | STO par principe fail-safe |
| Watchdog non réarmé | STO |
| Feedback incohérent avec l'état commandé | STO, défaut signalé, maintenance requise |
| Bit mémoire basculé (contrôle CRC périodique) | STO par précaution |
| Modification non autorisée de paramètre de sécurité | Refus + verrouillage + journalisation |

---

### 6. Réarmement

- **Rearmement manuel et surveillé**, jamais automatique : l'opérateur doit intervenir volontairement, depuis un bouton placé **hors de la zone dangereuse**.
- La logique exige que la cause du déclenchement ait disparu **avant** que le réarmement soit accepté.
- Le réarmement ne provoque **pas** un redémarrage automatique du procédé : une commande de marche distincte et explicite reste nécessaire.
- Toute tentative de réarmement alors qu'une entrée est encore active (court-circuit permanent, bouton bloqué) est refusée et signalée.

---

### 7. Budget de temps de réponse

Le temps total $t_{resp}$ de la fonction STO est la somme, prise en **pire cas** :

$$t_{resp} = t_{detect} + t_{logique} + t_{commut} + t_{couple}$$

- $t_{detect}$ : temps de détection du défaut ou de la demande sur l'entrée (filtrage + désaccord), typiquement 5 à 20 ms.
- $t_{logique}$ : traitement par la logique de sécurité, typiquement 1 à 5 ms.
- $t_{commut}$ : extinction effective des impulsions de gate et décroissance du courant de grille, typiquement < 1 ms.
- $t_{couple}$ : temps nécessaire au courant moteur pour s'annuler (dépend de l'inductance et de la force contre-électromotrice), typiquement quelques ms.

**Ordre de grandeur attendu** pour un variateur industriel : $t_{resp}$ de l'ordre de 10 à 50 ms.

Ce budget est **comparé au temps dont dispose la machine avant qu'un dommage ne survienne** (inertie, vitesse, distance de la zone dangereuse). Si $t_{resp}$ dépasse ce temps tolérable, il faut revoir l'architecture (ajout de SS1, SBC, frein mécanique, ou réduction de l'inertie).

---

### 8. Limites explicites de STO (rappel du chapitre)

- STO **n'isole pas galvaniquement** : les bornes du moteur peuvent rester sous tension et le bus DC reste chargé.
- STO **n'immobilise pas** : une charge entraînante (gravité, ressort, inertie externe) peut faire tourner le moteur.
- Si le danger l'exige, STO doit être **combiné** avec : **SS1** (arrêt contrôlé puis STO), **SBC** (commande surveillée d'un frein), **SOS** (surveillance de position après arrêt), ou un contacteur de coupure galvanique.

---

### 9. Validation et essais de preuve

La validation doit inclure des **injections de fautes**, conformes au chapitre 22 :

- entrée ouverte, entrée court-circuitée, désaccord provoqué ;
- transistor de puissance bloqué en conduction (gate figé à l'état haut) ;
- feedback figé à une valeur fausse ;
- perte de l'alimentation de sécurité ;
- bit mémoire basculé artificiellement ;
- tentative de modification non autorisée d'un paramètre de sécurité ;
- tentative de réarmement automatique (doit échouer).

Chaque essai doit démontrer que le variateur entre bien en STO dans le budget de temps imparti et que l'état est maintenu jusqu'à un réarmement manuel légitime. Les résultats sont documentés et conservés pour la durée de vie du système.

## Chapitre 23 — Niveaux d'autonomie et supervision humaine

### Exercice 1 — Classer cinq systèmes réels

### Consigne
Classer chaque système sur l'échelle de la section 23.1 et justifier en quatre points : **qui perçoit**, **qui décide**, **qui agit**, **quel est le domaine de validité**.

Rappel du tableau 23.1 (pour ne pas confondre les niveaux) :

| Niveau | Désignation | Perçoit | Décide | Agit | Ce que l'humain conserve |
|---|---|---|---|---|---|
| 0 | Manuel | Humain | Humain | Humain | Tout |
| 1 | Assistance | Machine + humain | Humain | Humain | La décision et l'action |
| 2 | Exécution déléguée | Machine | Humain (consigne) | Machine | La consigne et la surveillance continue |
| 3 | Délégation conditionnelle | Machine | Machine | Machine | La disponibilité à reprendre |
| 4 | Délégation étendue | Machine | Machine | Machine | La supervision à distance, la reprise rare |
| 5 | Délégation complète | Machine | Machine | Machine | La définition du domaine et de la finalité |

Le passage du niveau 2 au niveau 3 est le vrai Rubicon : au niveau 2, l'opérateur regarde *faire* ; au niveau 3, il regarde *celui qui regarde*. Un niveau sans domaine n'est pas une spécification : l'autonomie est toujours locale (ODD).

---

#### 1. Aspirateur robot qui nettoie un appartement et revient à sa base

**Niveau retenu : 3** (le niveau 4 est discutable, voir la remarque sur la frontière).

- **Qui perçoit ?** La machine seule (capteurs de proximité, détection de chute, état de charge).
- **Qui décide ?** La machine : parcours, contournement d'obstacle, retour à la base, gestion des imprévus courants.
- **Qui agit ?** La machine (moteurs, aspiration).
- **Domaine de validité :** intérieur d'un logement, sol dégagé, pas d'obstacle bloquant hors capacité. En cas de blocage ou d'objet non gérable, l'humain reprend **localement** par dégagement manuel.

*Justification du niveau 3 :* le tableau 23.1 associe explicitement le niveau 3 à la **« disponibilité à reprendre »**. Une reprise par dégagement manuel local, quand la machine se bloque, correspond exactement à cette formulation : la machine conduit la situation, l'humain reste disponible pour reprendre manuellement. Il n'y a ni supervision à distance permanente ni reprise rare au sens du niveau 4.

*Remarque sur la frontière 3/4 :* on pourrait plaider le niveau 4 si l'on insiste sur l'absence de surveillance continue et la rareté des reprises. Dans ce cas, la justification doit être menée **avec les termes du tableau** (« supervision à distance, reprise rare »), et non avec la nature du dégagement manuel. Dire « il se met en sécurité seul donc niveau 4 » ou « il appelle à l'aide donc niveau 4 » n'est pas la frontière utilisée par le chapitre : la frontière porte sur la façon dont l'humain reste dans la boucle (disponible vs. à distance, reprise fréquente vs. rare), pas sur la capacité de la machine à s'arrêter ou à signaler.

**Résultat final :** **niveau 3** (disponibilité à reprendre, dégagement manuel local). Niveau 4 seulement sous hypothèse explicite d'une non-surveillance continue et de reprises rares.

---

#### 2. Voiture avec régulateur de vitesse adaptatif, sous surveillance du conducteur

**Niveau retenu : 1 ou 2** (le niveau 2 est le plus naturel ; le niveau 1 si l'aide reste purement indicative).

- **Qui perçoit ?** La machine perçoit la distance au véhicule précédent ; le conducteur perçoit aussi la situation.
- **Qui décide ?** Le conducteur : il donne la consigne (vitesse de croisière, écart souhaité) et garde la décision sur le débrayage, le changement de voie, l'arrêt.
- **Qui agit ?** La machine agit sur l'accélérateur/freinage dans le cadre de la consigne ; le conducteur agit sur les commandes principales.
- **Domaine de validité :** conditions d'usage du régulateur (voie adaptée, visibilité, trafic dans les limites du système) ; hors de ce domaine, le conducteur reprend en continu.

*Justification :* c'est le niveau 2 « Exécution déléguée » : machine perçoit, humain donne la consigne, machine agit, l'humain garde la consigne et la surveillance continue. **Ne pas confondre avec le niveau 3** : le conducteur ne se contente pas d'être « disponible à reprendre », il surveille en continu et garde la main sur la décision. Si l'on juge que l'aide ne fait que suggérer sans tenir la commande, on descend au niveau 1 (assistance).

**Résultat final :** **niveau 2** (hypothèse standard d'exécution déléguée sous surveillance continue) ; **niveau 1** si assistance non déléguée.

---

#### 3. Bras collaboratif qui serre des vis sur une pièce présentée par un opérateur, avec arrêt sur contact

**Niveau retenu : 1 ou 2** — la réponse dépend de la nature exacte de l'arrêt sur contact. Il faut **discuter les deux cas** ; on ne peut pas trancher d'avance en traitant l'arrêt sur contact comme une simple barrière de sûreté qui suffirait à classer le système.

- **Qui perçoit ?** La machine (force/capteur de contact, position) ; l'opérateur perçoit aussi la pièce et le processus.
- **Qui décide ?**
  - *Cas A — arrêt sur contact = assistance :* l'opérateur décide de la position, de la poursuite, de la reprise ; l'arrêt sur contact n'est qu'une aide qui freine ou stoppe, sans que la commande du vissage soit déléguée.
  - *Cas B — arrêt sur contact = commande déléguée :* le vissage (trajectoire, couple, séquence) est délégué à la machine ; l'opérateur donne la consigne (pièce en place, démarrage) et surveille ; l'arrêt sur contact fait partie de la commande déléguée et de sa sûreté.
- **Qui agit ?** La machine dans les deux cas pour le mouvement ; l'opérateur présente la pièce et peut reprendre la main.
- **Domaine de validité :** inclut la **posture de l'opérateur** et la zone de collaboration (le domaine n'est pas seulement « la vis », mais la configuration humain-machine).

*Justification :*
- Cas A → **niveau 1** : assistance, humain garde décision et action principales.
- Cas B → **niveau 2** : exécution déléguée, humain garde consigne et surveillance continue.
- Ce n'est pas le niveau 3 tant que l'humain n'est pas simplement en « disponibilité à reprendre » : il présente la pièce et reste en surveillance active du geste.

**Résultat final :** **niveau 1** si l'arrêt sur contact est une assistance ; **niveau 2** si le vissage est une exécution déléguée. Dans les deux cas, le domaine inclut la posture de l'opérateur.

---

#### 4. Drone de livraison dans une zone délimitée, gérant la perte de liaison et se posant seul

**Niveau retenu : 4**

- **Qui perçoit ?** La machine (navigation, état de liaison, carte de la zone).
- **Qui décide ?** La machine : itinéraire, gestion de la perte de liaison, décision de se poser.
- **Qui agit ?** La machine (mouvement, posé).
- **Domaine de validité :** la **zone délimitée** explicitement ; en cas de perte de liaison, la machine gère jusqu'à une **condition à risque minimal** (posé sûr) sans attendre un nouvel ordre.

*Justification :* c'est la « délégation étendue » : la machine perçoit, décide et agit ; l'humain conserve la supervision à distance et la reprise rare. Le domaine est strictement la zone délimitée ; hors zone, le niveau s'efface (l'autonomie est toujours locale). La gestion de la perte de liaison jusqu'à l'arrêt/posé à risque minimal est cohérente avec le niveau 4, et non avec un niveau 5 qui supposerait que la finalité elle-même (où livrer, pourquoi) soit déléguée.

**Résultat final :** **niveau 4**.

---

#### 5. Centre de tri : convoyeurs, lecteurs et bras coordonnent seuls le flux, opérateur en salle de contrôle

**Niveau retenu : 4**, avec supervision multi-machines ; **pas** le niveau 5.

- **Qui perçoit ?** Les machines (capteurs de flux, lecteurs, états des bras).
- **Qui décide ?** Les machines coordonnent seuls le flux (aiguillage, cadence, enchaînement).
- **Qui agit ?** Les machines (convoyeurs, bras).
- **Domaine de validité :** la zone de tri et les flux prévus ; l'opérateur en salle de contrôle supervise plusieurs machines à la fois et arbitre.

*Justification du niveau 4 :* l'humain est en supervision à distance (salle de contrôle) et son intervention est rare (reprise sur exception, arbitrage des files d'attente). Dès qu'un opérateur supervise plusieurs machines, il ne conduit plus, il arbitre : son budget attentionnel devient la ressource critique — c'est le *span of control*, sans nombre universel, qui dépend de la dynamique des machines, de la qualité des alarmes et du temps disponible avant dommage. Le chapitre impose alors trois niveaux de zoom (vue parc, vue cellule, vue machine) et une discipline d'alarmes : une alarme qui ne demande pas d'action n'est pas une alarme.

*Pourquoi pas le niveau 5 :* la délégation complète supposerait que la finalité et les exceptions soient aussi déléguées. Or l'opérateur arbitre les files d'attente : il garde la définition de ce qui compte (priorités, objectifs) et la décision sur les exceptions — ce n'est pas une délégation complète.

**Résultat final :** **niveau 4** (supervision multi-machines, reprise rare) ; le niveau 5 n'est pas atteint tant que l'opérateur arbitre les priorités.

## Chapitre 24 — Coût, maintenance, usure et cycle de vie

### Exercice 1 — Comparer le TCO sur dix ans de deux architectures de mesure

## Exercice 24.1 — Corrigé détaillé

### Données et hypothèses de travail

- Durée de fonctionnement annuelle : $T_{an}=6\,000\ \text{h/an}$
- Durée totale d'analyse : $10\ \text{ans}$, soit $T_{total}=60\,000\ \text{h}$
- Coût de l'énergie : $c_E=0{,}20\ \text{€/kWh}$
- Taux d'actualisation : $r=4\ \% = 0{,}04$
- Coût d'immobilisation (scénario 1) : $c_{imm}=80\ \text{€/h}$
- Coût d'immobilisation (scénario 3) : $c_{imm}=300\ \text{€/h}$

Le nombre moyen de défaillances sur la durée totale est approximé par :
$$N = \frac{T_{total}}{MTBF}$$

Chaque défaillance coûte $C_{def}=MTTR\times c_{imm}$ et survient, en moyenne, toutes les $MTBF/ T_{an}$ années.

---

### 1. TCO actualisé sur dix ans

#### 1.1 Coût de l'énergie (flux annuel constant)

$$C_{E,A}=P_A\cdot T_{an}\cdot c_E = 3\ \text{W}\times 6\,000\ \text{h}\times 0{,}20\ \text{€/kWh} = 0{,}003\ \text{kW}\times 6\,000\times 0{,}20 = 3{,}60\ \text{€/an}$$

$$C_{E,B}=1\ \text{W}\times 6\,000\ \text{h}\times 0{,}20 = 1{,}20\ \text{€/an}$$

> **Ordre de grandeur :** l'énergie est marginale ici. Ce n'est pas un poste discriminant.

#### 1.2 Nombre et dates des défaillances

- **A :** $N_A=60\,000/30\,000=2$ défaillances, espacées de $30\,000/6\,000=5$ ans → à $t=5$ et $t=10$.
- **B :** $N_B=60\,000/12\,000=5$ défaillances, espacées de $12\,000/6\,000=2$ ans → à $t=2,\,4,\,6,\,8,\,10$.

#### 1.3 Coût unitaire d'une défaillance (scénario $c_{imm}=80\ \text{€/h}$)

$$C_{def,A}=MTTR_A\times c_{imm}=4\times 80=320\ \text{€}$$
$$C_{def,B}=MTTR_B\times c_{imm}=12\times 80=960\ \text{€}$$

#### 1.4 Facteur d'actualisation

Pour un flux survenant à l'année $n$ :
$$a(n)=\frac{1}{(1+r)^n}=\frac{1}{1{,}04^n}$$

Pour un flux annuel récurrent (années 1 à 10), la somme des facteurs vaut :
$$S_{10}=\sum_{n=1}^{10}\frac{1}{1{,}04^n}=\frac{1-(1{,}04)^{-10}}{0{,}04}=\frac{1-0{,}67556}{0{,}04}\approx 8{,}111$$

Valeurs ponctuelles utiles :

| $n$ | $1{,}04^n$ | $a(n)$ |
|---:|---:|---:|
| 2 | 1,0816 | 0,92456 |
| 4 | 1,16986 | 0,85480 |
| 5 | 1,21665 | 0,82193 |
| 6 | 1,26532 | 0,79031 |
| 7 | 1,31593 | 0,75992 |
| 8 | 1,36857 | 0,73069 |
| 10 | 1,48024 | 0,67556 |

#### 1.5 TCO de l'architecture A

| Poste | Formule | Valeur actualisée |
|---|---|---:|
| Acquisition + intégration ($t=0$) | $1\,200+800$ | $2\,000{,}00\ \text{€}$ |
| Énergie (10 ans) | $3{,}60\times S_{10}$ | $29{,}20\ \text{€}$ |
| Calibration (10 ans) | $150\times S_{10}$ | $1\,216{,}65\ \text{€}$ |
| Défaillances ($t=5,\,10$) | $320\times(a(5)+a(10))$ | $320\times(0{,}82193+0{,}67556)=479{,}20\ \text{€}$ |
| Requalification ($t=7$) | $2\,500\times a(7)$ | $2\,500\times 0{,}75992=1\,899{,}80\ \text{€}$ |
| Valeur de revente ($t=10$) | $-120\times a(10)$ | $-81{,}07\ \text{€}$ |
| **Total $TCO_A$** | | **$5\,543{,}78\ \text{€}$** |

#### 1.6 TCO de l'architecture B

| Poste | Formule | Valeur actualisée |
|---|---|---:|
| Acquisition + intégration ($t=0$) | $350+400$ | $750{,}00\ \text{€}$ |
| Énergie (10 ans) | $1{,}20\times S_{10}$ | $9{,}73\ \text{€}$ |
| Calibration (10 ans) | $600\times S_{10}$ | $4\,866{,}60\ \text{€}$ |
| Défaillances ($t=2,4,6,8,10$) | $960\times\sum a(n)$ | voir détail |
| Requalification ($t=5$) | $900\times a(5)$ | $900\times 0{,}82193=739{,}74\ \text{€}$ |
| Valeur de revente ($t=10$) | $-20\times a(10)$ | $-13{,}51\ \text{€}$ |

Détail des défaillances B :
$$\sum a(n)=0{,}92456+0{,}85480+0{,}79031+0{,}73069+0{,}67556=3{,}97593$$
$$C_{def,B,\,act}=960\times 3{,}97593=3\,816{,}89\ \text{€}$$

$$TCO_B=750+9{,}73+4\,866{,}60+3\,816{,}89+739{,}74-13{,}51=\mathbf{10\,169{,}45\ \text{€}}$$

#### 1.7 Conclusion de la question 1

$$\boxed{TCO_A\approx 5\,544\ \text{€}\quad ;\quad TCO_B\approx 10\,169\ \text{€}}$$

L'architecture A (laser), bien que **2,5 fois plus chère à l'achat**, coûte **près de deux fois moins** sur dix ans. Les postes dominants diffèrent : chez A, ce sont la requalification de l'année 7 et la calibration cumulée ; chez B, c'est la calibration annuelle élevée et surtout les défaillances, cinq fois plus fréquentes et trois fois plus longues.

---

### 2. Année de croisement des coûts cumulés

On raisonne en **euros courants non actualisés** pour identifier l'année charnière (l'actualisation ne modifie pas sensiblement le résultat, comme on le vérifiera).

| Fin d'année | $TCO_A$ cumulé | $TCO_B$ cumulé | $A-B$ |
|---:|---:|---:|---:|
| 0 | 2 000,00 | 750,00 | +1 250,00 |
| 1 | 2 153,60 | 1 351,20 | +802,40 |
| 2 (avant défaillance B) | 2 307,20 | 1 952,40 | +354,80 |
| 2 (après défaillance B à $t=2$) | 2 307,20 | 2 912,40 | **−605,20** |
| 3 | 2 460,80 | 3 513,60 | −1 052,80 |

Le différentiel change de signe au moment de la **première défaillance de B**, survenant à $12\,000\ \text{h}$, soit à la fin de la **2ᵉ année** d'exploitation.

$$\boxed{\text{L'architecture A devient moins chère que B à partir de la fin de l'année 2.}}$$

> Vérification avec actualisation à 4 % : à la fin de l'année 2 (après défaillance), $TCO_A\approx 2\,290\ \text{€}$ et $TCO_B\approx 2\,772\ \text{€}$. Le croisement reste situé à $t\approx 2$ ans.

---

### 3. Scénario avec coût d'immobilisation de 300 €/h

#### 3.1 Nouveaux coûts unitaires de défaillance

$$C_{def,A}'=4\times 300=1\,200\ \text{€}\quad ;\quad C_{def,B}'=12\times 300=3\,600\ \text{€}$$

#### 3.2 Défaillances actualisées

**Architecture A** ($t=5$ et $t=10$) :
$$C_{def,A,\,act}'=1\,200\times(a(5)+a(10))=1\,200\times(0{,}82193+0{,}67556)=1\,796{,}99\ \text{€}$$

**Architecture B** ($t=2,\,4,\,6,\,8,\,10$) :
$$C_{def,B,\,act}'=3\,600\times 3{,}97593=14\,313{,}34\ \text{€}$$

#### 3.3 TCO révisés

$$TCO_A'=2\,000+29{,}20+1\,216{,}65+1\,796{,}99+1\,899{,}80-81{,}07=\mathbf{6\,861{,}57\ \text{€}}$$

$$TCO_B'=750+9{,}73+4\,866{,}60+14\,313{,}34+739{,}74-13{,}51=\mathbf{20\,665{,}90\ \text{€}}$$

#### 3.4 Conclusion de la question 3

$$\frac{TCO_B'}{TCO_A'}\approx \frac{20\,666}{6\,862}\approx 3{,}0$$

**La conclusion est non seulement conservée, mais renforcée** : lorsque le coût d'immobilisation augmente, l'architecture B est encore plus pénalisée car son MTTR est trois fois plus long et ses défaillances sont plus fréquentes. Le rapport de TCO passe d'environ 1,8 à 3,0. Le choix de A devient encore plus évident.

---

### 4. Paragraphe de recommandation (réponse modèle)

> **Recommandation — Architecture A (télémètre laser).**
>
> *Sur le plan financier*, le TCO actualisé sur dix ans de l'architecture A ($\approx 5\,5\ \text{k€}$) est près de deux fois inférieur à celui de l'architecture B ($\approx 10\,2\ \text{k€}$), malgré un investissement initial supérieur de $1\,250\ \text{€}$. Le croisement des coûts cumulés intervient dès la fin de la deuxième année d'exploitation ; au-delà, chaque année supplémentaire creuse l'écart. Dans un scénario où le coût d'immobilisation est porté à $300\ \text{€/h}$, l'avantage de A devient écrasant (rapport 3:1), ce qui en fait un choix robuste face à une augmentation plausible des coûts indirects de panne.
>
> *Sur le plan technique*, les raisons de cette inversion sont structurelles. L'architecture B compense son prix d'achat modéré par quatre postes défavorables : une calibration quatre fois plus coûteuse, des défaillances $2{,}5$ fois plus fréquentes (MTBF de $12\,000\ \text{h}$ contre $30\,000\ \text{h}$), un temps de réparation trois fois plus long, et donc une indisponibilité globale beaucoup plus élevée ($A_B=12\,000/(12\,000+12)\approx 99{,}90\ \%$ contre $A_A\approx 99{,}99\ \%$). Ces écarts se traduisent aussi par un coût d'incertitude non chiffré ici : interruptions de la boucle de commande, pertes de production, mobilisation des équipes de maintenance.
>
> *Décision* : retenir l'architecture A, en veillant à anticiper la requalification majeure de l'année 7 ($2\,5\ \text{k€}$) et à documenter l'interface fonctionnelle du télémètre (protocole, format de trame, profil de calibration) afin de ne pas créer, en année 8 ou 9, une nouvelle dépendance d'obsolescence.

**Critères d'une bonne réponse** pour cette question de rédaction :

- Citer les deux TCO avec leurs ordres de grandeur et l'année de croisement.
- Distinguer explicitement l'argument financier (TCO, retour sur investissement) de l'argument technique (MTBF, MTTR, disponibilité, criticité).
- Mentionner au moins un risque non chiffré (incertitude de mesure, obsolescence, dépendance fournisseur) pour montrer que le TCO ne dit pas tout.
- Proposer une action concrète (planification de la requalification, documentation de l'interface, second source) plutôt qu'une conclusion purement déclarative.
- Éviter les affirmations non étayées (« A est meilleur ») sans référence aux résultats calculés.

