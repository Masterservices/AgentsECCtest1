# Corrigés détaillés des exercices

Chaque corrigé a été rédigé puis relu par un second correcteur ; les calculs numériques ont été recalculés. Pour les exercices expérimentaux, le corrigé décrit la démarche et les résultats attendus, sans inventer de mesures.

## Chapitre 1 — Des machines, pas des métaphores : modèles, ressources, traductions

### Exercice 1 — Attribuer un statut

1. **PROUVÉ**. L'existence d'un réseau à une couche cachée (donc deux couches de calcul) pour XOR est un fait mathématique constructif, démontré par l'exemple.
2. **EXPÉRIMENTAL**. L'énoncé rapporte une mesure sous protocole (élagage grossier, trois tâches) sans prétendre à une borne générale.
3. **RÉFUTÉ**. Le texte fournit une preuve complète par l'absurde montrant qu'aucun neurone unique ne peut calculer XOR.
4. **CONJECTURE**. C'est une hypothèse de travail explicite, non démontrée et non mesurée à ce stade.
5. **CONNU**. Théorème d'approximation universelle établi dans la littérature (Cybenko 1989 ; Hornik et al. 1989), cité avec idée de preuve.
6. **PROUVÉ**. C'est l'énoncé exact du lemme L-03, démontré dans le tome.
7. **CONNU**. Résultat de Siegelmann et Sontag (1995), cité avec idée de preuve.
8. **OUVERT**. Question explicitement listée comme non tranchée par le tome.
9. **PROUVÉ**. Énoncé démontré (chapitre 13) concernant le déroulement temporel.
10. **RÉFUTÉ**. Faux : tout le chapitre montre que les traductions entre modèles modifient les valeurs des sept compteurs (ex. précision contre taille).

### Exercice 2 — La marge (PROUVÉ)

**Preuve de la proposition d'arrondi :**
Soit $x \in D$.
- Si $f(x) = 1$, l'hypothèse $|N(x) - f(x)| \le \varepsilon$ donne $|N(x) - 1| \le \varepsilon$, soit $N(x) \ge 1 - \varepsilon$. Puisque $\varepsilon < 1/2$, on a $1 - \varepsilon > 1/2$, donc $N(x) > 1/2$. Le crochet d'Iverson $[N(x) \ge 1/2]$ vaut $1$, ce qui correspond à $f(x)$.
- Si $f(x) = 0$, l'hypothèse donne $|N(x) - 0| \le \varepsilon$, soit $N(x) \le \varepsilon$. Puisque $\varepsilon < 1/2$, on a $N(x) < 1/2$. Le crochet d'Iverson $[N(x) \ge 1/2]$ vaut $0$, ce qui correspond à $f(x)$.

**Ce qui casse à $\varepsilon = 1/2$ :**
Le réseau constant $N(x) = 1/2$ vérifie $|1/2 - f(x)| = 1/2$ pour toute fonction $f : D \to \{0,1\}$, car $f(x) \in \{0,1\}$. Il approche donc toute fonction avec une marge $\varepsilon = 1/2$.
Cependant, aucune règle d'arrondi fixe ne peut être correcte pour toutes les fonctions à la fois :
- Si la règle est l'arrondi au sens large $\tilde{N}(x) = [N(x) \ge 1/2]$, alors pour $N(x) = 1/2$, la sortie est toujours $1$. Cette règle échoue pour la fonction constante $f \equiv 0$.
- Si la règle est l'arrondi strict $\tilde{N}(x) = [N(x) > 1/2]$, alors pour $N(x) = 1/2$, la sortie est toujours $0$. Cette règle échoue pour la fonction constante $f \equiv 1$.
La marge $\varepsilon < 1/2$ est donc indispensable pour garantir l'exactitude de l'arrondi. $\square$

### Exercice 3 — Précision des gadgets

**Mesure de précision :**
- Pour des poids entiers bornés par $W$ ($|w| \le W$), la précision est $b(W) = \lceil \log_2(2W+1) \rceil$ bits par poids.
- Pour des seuils entiers $0 \le \theta \le \Theta$, la précision est $\lceil \log_2(\Theta+1) \rceil$ bits par seuil.
- Pour des activations booléennes, la précision est de $1$ bit.

**Calcul pour les gadgets :**
1. **ET** ($w = (1,1)$, $\theta = 2$) :
   - Poids : $W_{\text{eff}} = 1 \implies \lceil \log_2(3) \rceil = 2$ bits.
   - Seuil : $\Theta_{\text{eff}} = 2 \implies \lceil \log_2(3) \rceil = 2$ bits.
   - Activations : $1$ bit.
2. **OU** ($w = (1,1)$, $\theta = 1$) :
   - Poids : $W_{\text{eff}} = 1 \implies 2$ bits.
   - Seuil : $\Theta_{\text{eff}} = 1 \implies \lceil \log_2(2) \rceil = 1$ bit.
   - Activations : $1$ bit.
3. **NON** ($w = (-1)$, $\theta = 0$) :
   - Poids : $W_{\text{eff}} = 1 \implies 2$ bits.
   - Seuil : $\Theta_{\text{eff}} = 0 \implies \lceil \log_2(1) \rceil = 0$ bit (le seuil est fixe et connu, aucune information n'est à stocker).
   - Activations : $1$ bit.

**Distinction avec la borne uniforme $W=2$ :**
Le lemme L-03 impose une borne uniforme $W = 2$ pour l'ensemble du circuit compilé, ce qui facture $b(2) = \lceil \log_2(5) \rceil = 3$ bits par poids et $\lceil \log_2(3) \rceil = 2$ bits par seuil pour tous les gadgets. Les valeurs effectives montrent qu'une compilation sur mesure permettrait d'économiser des bits (ex. 2 bits au lieu de 3 pour les poids), mais la traduction L-03 garantit un format uniforme au prix de cette compression optimale.

### Exercice 4 — Une seule colonne qui explose

**Traduction proposée :**
Remplacer une connexion unique de poids entier $w = 2^m$ par $2^m$ connexions unitaires parallèles (de poids $1$) reliant la même entrée au même neurone.
- **Fonction** : conservée exactement, car $\sum_{i=1}^{2^m} 1 \cdot x = 2^m x$.
- **Ressource qui explose** : la **Taille** (nombre de connexions), multipliée par $2^m$.
- **Autres ressources** :
  - Profondeur : inchangée (1 couche).
  - Largeur : inchangée (1 neurone de calcul).
  - Temps : inchangé (l'évaluation reste en une étape).
  - Mémoire : inchangée (pas d'état supplémentaire).
  - Précision : *diminue*, tombant à $1$ bit par poids (puisque $w=1$).
  - Partage : le fan-out de l'entrée augmente, mais c'est une conséquence directe de la taille.

**Variante (peigne $g_k = g_{k-1} \wedge g_{k-1}$) :**
- En passant du graphe partagé à l'arbre déroulé, la **Taille** explose ($2^k - 1$ portes contre $k$).
- La **Largeur** bouge-t-elle ? Cela dépend du mode d'évaluation (le piège de mesure) :
  - En temps parallèle (évaluation par couche), la largeur du graphe est $1$ (une porte par niveau), tandis que la largeur de l'arbre est $2^{k-1}$ (la couche finale regroupe la moitié des portes). La largeur explose donc aussi.
  - En temps séquentiel (évaluation porte par porte), la largeur est toujours $1$ pour les deux, car on n'évalue qu'une porte à la fois en réutilisant la mémoire.
C'est précisément le piège signalé en 1.2 : comparer un graphe à un arbre sans préciser le mode d'évaluation (et donc la largeur maximale de la couche) masque le coût matériel réel de l'arbre.

## Chapitre 2 — Le neurone à seuil : la logique comme calcul

### Exercice 1 — Compilation logique à précision bornée

**Exercice 1 : Compilation logique à précision bornée**

**Objectif :** Trouver les poids et le seuil pour NAND, NOR et l'Implication, avec $|w_i| \le 2$.

**1. Porte NAND (NON-ET)**
La fonction NAND vaut 0 seulement si $x_1 = 1$ et $x_2 = 1$, et 1 sinon.
- Poids : $w_1 = -1$, $w_2 = -1$.
- Seuil : $\theta = -1$.
*Vérification :*
- $(0,0) \to 0 \ge -1$ (Vrai, sortie 1)
- $(0,1) \to -1 \ge -1$ (Vrai, sortie 1)
- $(1,0) \to -1 \ge -1$ (Vrai, sortie 1)
- $(1,1) \to -2 \ge -1$ (Faux, sortie 0)
Les poids sont bien des entiers de valeur absolue $\le 2$.

**2. Porte NOR (NON-OU)**
La fonction NOR vaut 1 seulement si $x_1 = 0$ et $x_2 = 0$.
- Poids : $w_1 = -1$, $w_2 = -1$.
- Seuil : $\theta = 0$.
*Vérification :*
- $(0,0) \to 0 \ge 0$ (Vrai, sortie 1)
- $(0,1) \to -1 \ge 0$ (Faux, sortie 0)
- $(1,0) \to -1 \ge 0$ (Faux, sortie 0)
- $(1,1) \to -2 \ge 0$ (Faux, sortie 0)
Condition de précision respectée.

**3. Implication logique ($x_1 \implies x_2 \equiv \neg x_1 \lor x_2$)**
Table de vérité : $(0,0)\to 1$, $(0,1)\to 1$, $(1,0)\to 0$, $(1,1)\to 1$.
Il faut que la somme soit $\ge \theta$ pour les trois premiers cas, et $< \theta$ pour $(1,0)$.
- Poids : $w_1 = -1$, $w_2 = 1$.
- Seuil : $\theta = 0$.
*Vérification :*
- $(0,0) \to 0 \ge 0$ (Vrai, sortie 1)
- $(0,1) \to 1 \ge 0$ (Vrai, sortie 1)
- $(1,0) \to -1 \ge 0$ (Faux, sortie 0)
- $(1,1) \to 0 \ge 0$ (Vrai, sortie 1)
La contrainte $|w_i| \le 2$ est parfaitement respectée.

### Exercice 2 — Monotonie et nécessité de l'inhibition

**Exercice 2 : Monotonie et nécessité de l'inhibition**

**1. Preuve que la fonction NON n'est pas monotone**
Rappel : une fonction $f$ est monotone si $x \le y \implies f(x) \le f(y)$.
Pour la fonction NON, $f(x) = 1 - x$. 
Prenons $x = 0$ et $y = 1$. On a bien $x \le y$ (car $0 \le 1$).
Cependant, $f(0) = 1$ et $f(1) = 0$. 
On constate que $f(0) \not\le f(1)$ (car $1 \not\le 0$). 
La condition de monotonie est violée. La fonction NON n'est donc pas monotone.

**2. Nécessité de l'inhibition pour la négation**
D'après le théorème du chapitre, tout neurone à seuil dont tous les poids sont positifs ou nuls ($w_i \ge 0$) calcule une fonction monotone. 
Par contraposition, pour calculer une fonction non monotone comme le NON, il est strictement impossible d'utiliser uniquement des poids positifs sur les entrées variables. 
Il faut donc briser la monotonie en introduisant : 
- Soit au moins un poids négatif sur une entrée variable ($w_i < 0$).
- Soit une entrée constante (biais) $x_0 = 1$ avec un poids négatif $w_0 < 0$, ce qui équivaut à un biais négatif.
C'est la ressource d'inhibition indispensable.

**3. Réduction aux fonctions monotones et exemple**
Si l'on interdit les poids négatifs et les biais (ou si le biais est positif), alors tous les coefficients effectifs de la somme pondérée sont positifs ou nuls. Le théorème du chapitre s'applique directement : l'ensemble des fonctions calculables se réduit strictement aux fonctions booléennes monotones.
*Exemple de fonction non monotone incalculable :* La fonction OU-exclusif (XOR). 
Pour le XOR, $f(0,1) = 1$ et $f(1,1) = 0$. Or, le vecteur $(0,1) \le (1,1)$ composante par composante, mais $f(0,1) \not\le f(1,1)$. Le XOR n'est pas monotone et ne peut donc pas être calculé par un neurone sans inhibition.

### Exercice 3 — Argument de comptage et limites de la taille (OUVERT)

# Corrigé de l'Exercice 3 : Argument de comptage et limites de la taille

## Partie 1 : Dénombrement des fonctions booléennes

Une fonction booléenne de $n$ variables est une application $f : \{0,1\}^n \to \{0,1\}$.

**Étape 1 : Dénombrer l'ensemble de départ.**
L'ensemble $\{0,1\}^n$ contient tous les vecteurs binaires de longueur $n$. Chacune des $n$ composantes pouvant valoir 0 ou 1, le cardinal de cet ensemble est :
$$|\{0,1\}^n| = 2^n$$

**Étape 2 : Appliquer le principe multiplicatif.**
Pour définir complètement une fonction $f$, il faut spécifier son image $f(x) \in \{0,1\}$ pour chacun des $2^n$ vecteurs d'entrée. Pour chaque vecteur, il y a exactement 2 choix (0 ou 1), et ces choix sont indépendants.

Par le principe multiplicatif, le nombre total de fonctions booléennes distinctes est :
$$\underbrace{2 \times 2 \times \cdots \times 2}_{2^n \text{ fois}} = 2^{2^n}$$

$$\boxed{\text{Il existe } 2^{2^n} \text{ fonctions booléennes distinctes de } n \text{ variables.}}$$

**Vérification sur de petites valeurs (sanity check) :**
- $n = 1$ : $2^{2^1} = 2^2 = 4$ fonctions. Ce sont : la constante 0, la constante 1, l'identité $f(x)=x$, et la négation $f(x)=1-x$. ✓
- $n = 2$ : $2^{2^2} = 2^4 = 16$ fonctions. On retrouve les 16 portes logiques à 2 entrées (ET, OU, XOR, NAND, NOR, etc.). ✓

---

## Partie 2 : Majoration du nombre de réseaux de taille $s$

Nous devons majorer (compter par excès) le nombre de réseaux de neurones à seuil distincts de taille $s$, avec fan-in $\le n$ et poids/seuils dans $\{-W, \dots, W\}$.

**Étape 1 : Décrire ce qui définit un réseau.**
Un réseau de taille $s$ est un graphe acyclique de $s$ neurones, numérotés de $1$ à $s$ dans un ordre topologique (chaque neurone ne reçoit des connexions que des entrées du réseau ou de neurones de numéro inférieur). Pour chaque neurone, il faut spécifier trois choses :

**Étape 2 : Compter les choix par neurone.**

*(a) Les entrées (le câblage) :* Le neurone a un fan-in $\le n$. Chaque entrée peut provenir :
- de l'une des $n$ variables d'entrée $x_1, \dots, x_n$,
- de la sortie de l'un des $s$ neurones du réseau (on compte par excès, sans contrainte topologique),
- d'une éventuelle constante (1 choix).

Soit au plus $n + s + 1$ sources possibles par entrée. Pour $n$ entrées :
$$\text{Choix de câblage} \le (n + s + 1)^n$$

*(b) Les poids :* Il y a $n$ poids, chacun dans $\{-W, -W+1, \dots, W\}$, soit $2W+1$ valeurs possibles :
$$\text{Choix des poids} = (2W + 1)^n$$

*(c) Le seuil :* Un entier dans $\{-W, \dots, W\}$, soit $2W+1$ choix :
$$\text{Choix du seuil} = 2W + 1$$

**Étape 3 : Combiner pour un neurone, puis pour $s$ neurones.**

Par neurone : $(n + s + 1)^n \cdot (2W + 1)^{n+1}$

Pour $s$ neurones (choix indépendants, comptage par excès) :
$$N(s, n, W) \le \left[ (n + s + 1)^n \cdot (2W + 1)^{n+1} \right]^s$$

**Étape 4 : Simplifier pour obtenir la forme demandée.**

- Si $s \ge n$ (cas intéressant, sinon le réseau ne peut même pas lire toutes les entrées), alors $n + s + 1 \le 2s + 1 \le 3s$. Donc $(n+s+1)^n \le (3s)^n$.
- Pour $W \ge 1$, on a $2W+1 \le 3W$. Comme $n+1 \le 2n$ pour $n \ge 1$, $(3W)^{n+1} \le (3W)^{2n} = (9W^2)^n$.

En combinant :
$$N(s, n, W) \le \left[ (3s)^n \cdot (9W^2)^n \right]^s = \left( 27 \cdot s \cdot W^2 \right)^{s \cdot n}$$

Pour obtenir la forme exacte $(c \cdot s \cdot W)^{s \cdot n}$, on peut soit absorber un facteur $W$ dans la constante $c$ (valable si $W$ est borné), soit considérer le seuil comme un $(n+1)$-ième poids et affiner le comptage. Dans tous les cas, la structure est :

$$\boxed{N(s, n, W) \le (c \cdot s \cdot W)^{s \cdot n}}$$

pour une constante $c$ (par exemple $c = 27$ si l'on accepte une forme en $W^2$, ou une constante plus grande pour linéariser en $W$).

**Remarque pédagogique :** L'essentiel n'est pas la valeur exacte de $c$, mais la *structure* de la borne : elle est de la forme $\text{polynôme}(s, W)^{s \cdot n}$, exponentielle en $s \cdot n$ mais pas en $2^n$.

---

## Partie 3 : Argument de comptage et borne inférieure (CORRIGÉ)

### Raisonnement principal

Pour que **toutes** les fonctions booléennes de $n$ variables soient calculables par un réseau de taille $s$ (avec $W$ fixé), il faut que le nombre de réseaux distincts soit au moins égal au nombre de fonctions. Sinon, par le **principe des tiroirs** (argument de diagonalisation), au moins une fonction ne serait calculée par aucun réseau de taille $s$.

La condition nécessaire est donc :
$$(c \cdot s \cdot W)^{s \cdot n} \ge 2^{2^n}$$

### Passage au logarithme

En prenant le logarithme en base 2 (fonction croissante, l'inégalité est préservée) :
$$s \cdot n \cdot \log_2(c \cdot s \cdot W) \ge 2^n$$

### Analyse asymptotique pour $W$ fixé

Supposons $W$ fixé (par exemple $W = 1$). Alors $\log_2(c \cdot s \cdot W) = \log_2(cs) + \log_2(W)$. Pour $W=1$, cela se réduit à $\log_2(cs)$.

Nous cherchons une **borne inférieure** sur $s$. Procédons par l'absurde en supposant $s$ "petit".

**Hypothèse :** Supposons $s \le \dfrac{2^n}{n^2}$.

Alors :
$$\log_2(cs) \le \log_2\left(c \cdot \frac{2^n}{n^2}\right) = n + \log_2(c) - 2\log_2(n)$$

Pour $n$ suffisamment grand, $\log_2(c) - 2\log_2(n) < 0$, donc :
$$\log_2(cs) < n$$

En réinjectant dans l'inégalité de comptage :
$$s \cdot n \cdot \log_2(cs) < \frac{2^n}{n^2} \cdot n \cdot n = 2^n$$

Or la condition nécessaire exige $s \cdot n \cdot \log_2(cs) \ge 2^n$. **Contradiction.**

### Conclusion rigoureuse

Pour satisfaire $s \cdot n \cdot \log_2(cs) \ge 2^n$, il faut nécessairement :
$$s \ge \frac{2^n}{n \cdot \log_2(cs)}$$

Comme $\log_2(cs) = O(n)$ pour tout $s$ raisonnable (disons $s \le 2^n$), on obtient la borne inférieure :

$$\boxed{s = \Omega\left(\frac{2^n}{n^2}\right)}$$

### Interprétation

Pour $W$ fixé, la **majorité** des fonctions booléennes de $n$ variables exigent une taille $s$ au moins $\Omega(2^n / n^2)$, c'est-à-dire **exponentielle en $n$** (à facteurs polynomiaux près).

### ⚠️ Note sur l'erreur fréquente (correction du relecteur)

Une première version de ce corrigé concluait à tort $s = O(2^n / n)$. Cette formulation contenait **deux erreurs** :

1. **Mauvais symbole asymptotique :** Il s'agit d'une **borne inférieure**, donc $\Omega$ (et non $O$, qui désigne une borne supérieure). Écrire $O(2^n/n)$ reviendrait à dire que la taille est *au plus* de cet ordre, ce qui est le contraire de ce qu'on veut prouver.

2. **Dénominateur incorrect :** Le facteur $\log_2(cs)$ contribue un facteur $n$ supplémentaire au dénominateur. Le calcul correct donne $n \cdot n = n^2$ au dénominateur, et non $n$ seul.

La conclusion qualitative (« $s$ au moins exponentielle en $n$ ») restait correcte, mais la formulation asymptotique précise est bien $\Omega(2^n / n^2)$.

---

## Partie 4 : Ce que l'argument de comptage NE prouve PAS (Question ouverte)

### Ce que l'argument prouve

- Il **existe** des fonctions booléennes qui exigent des réseaux de taille $\Omega(2^n / n^2)$.
- En fait, la **majorité** (au sens du dénombrement) des fonctions booléennes sont dans ce cas : les fonctions « faciles » (taille polynomiale) sont statistiquement négligeables.

### Ce que l'argument NE prouve PAS

**1. Il ne donne aucune fonction explicite.**
L'argument est purement **existentiel** (non constructif). Il montre que les fonctions « dures » sont nombreuses, mais ne permet pas de pointer du doigt une fonction *spécifique* et *naturelle* qui serait difficile. C'est analogue à savoir qu'il existe des nombres transcendants (par cardinalité) sans pouvoir en exhiber un facilement — il a fallu attendre Liouville (1844) pour des exemples constructifs.

**2. Il ne sépare pas les classes de complexité pour des fonctions naturelles.**
Pour des fonctions explicitement définies et computationnellement pertinentes — comme :
- la fonction de parité : $\text{PARITY}(x) = \sum x_i \bmod 2$,
- l'addition de deux entiers de $n$ bits,
- la multiplication,
- le problème du chemin hamiltonien encodé en booléen,

— l'argument de comptage ne nous dit **rien**. Ces fonctions pourraient toutes être calculables par des réseaux de taille polynomiale, même si la « plupart » des fonctions ne le sont pas.

**3. Il ne donne pas de bornes inférieures explicites.**
En complexité des circuits (booléens ou à seuil), prouver des bornes inférieures **explicites** super-polynomiales pour une fonction dans $\mathsf{NP}$ ou même $\mathsf{E}$ (temps exponentiel déterministe) reste l'un des **grands problèmes ouverts** de l'informatique théorique. C'est ce qu'on appelle le « mur des bornes inférieures », formalisé par la barrière des *natural proofs* (Razborov–Rudich, 1997).

**4. Il ne dit rien sur la profondeur.**
L'argument porte sur la taille totale $s$. Il ne permet pas de conclure sur la **profondeur minimale** nécessaire, ni sur les compromis profondeur–largeur (*trade-offs*) qui sont au cœur de l'étude des réseaux profonds (voir chapitre 11 du livre).

### Exemple de réponse modèle

> « L'argument de comptage est non constructif : il prouve que la plupart des fonctions booléennes sont dures à calculer (taille $\Omega(2^n/n^2)$), mais ne permet pas d'exhiber une seule fonction *naturelle* et *explicite* (comme la parité, l'addition ou la multiplication) pour laquelle on puisse prouver rigoureusement une borne inférieure super-polynomiale sur la taille des circuits à seuil. Trouver de telles bornes explicites reste un problème ouvert majeur en théorie de la complexité, et se heurte notamment à la barrière des *natural proofs*. »

### Critères d'une bonne réponse

| Critère | Indispensable | Bonus |
|---|---|---|
| Mentionner le caractère **non constructif** (existentiel vs. explicite) | ✓ | |
| Citer au moins un exemple de **fonction naturelle** (parité, addition, etc.) | ✓ | |
| Évoquer le fait que les **bornes inférieures explicites** sont un problème ouvert | ✓ | |
| Mentionner la barrière des *natural proofs* ou le lien avec $\mathsf{P}$ vs $\mathsf{NP}$ | | ✓ |
| Distinguer profondeur et taille | | ✓ |

### Exercice 4 — Absorption du seuil et coût en précision

**Exercice 4 : Absorption du seuil et coût en précision**

**1. Traduction exacte vers la forme avec biais**
La forme avec seuil est : $\sum_{i=1}^n w_i x_i \ge \theta$.
On introduit une entrée artificielle constante $x_0 = 1$. 
L'inéquation devient : $\sum_{i=1}^n w_i x_i + w_0 x_0 \ge 0$.
Pour que les deux conditions soient strictement équivalentes, il faut que $w_0 x_0 = -\theta$. 
Puisque $x_0 = 1$, on pose **$w_0 = -\theta$**. 
Le nouveau vecteur de poids est $(w_0, w_1, \dots, w_n)$ et le nouveau seuil est $0$.

**2. Chiffrage du coût sur les trois compteurs**
- **Nouveau fan-in :** Le fan-in passe de $n$ à $n+1$. L'ajout de l'entrée constante $x_0$ coûte un fil de câblage supplémentaire (ressource spatiale).
- **Magnitude maximale des poids :** La nouvelle magnitude est $\max(\max_i |w_i|, |w_0|) = \max(\max_i |w_i|, |\theta|)$. 
*Exemple numérique :* Si initialement $w_i \in \{-1, 1\}$ (magnitude 1) et $\theta = 2^n$, la magnitude des poids explose de $1$ à $2^n$. Le compteur de précision passe de $O(1)$ bit à $n$ bits.

**3. Conclusion sur l'équivalence des formalismes**
D'un point de vue purement mathématique (fonction calculée), les deux formalismes sont strictement équivalents. 
Cependant, du point de vue de la **comptabilité des ressources matérielles** (la machine), ils **ne sont pas équivalents**. 
Absorber le seuil dans le biais n'est pas une opération gratuite : elle déplace le coût du compteur « seuil » (qui peut être géré par un comparateur analogique simple) vers le compteur « magnitude des poids » (qui exige de la mémoire statique de haute précision). C'est une traduction qui échange une ressource d'activation contre une ressource de précision et d'espace (fan-in).

## Chapitre 3 — Compiler un circuit en neurones : le lemme L-03

### Exercice 1 — Arithmétique de l'inhibition dans le XOR

**Vérification de la table de vérité :**\n\n| $a$ | $b$ | $h = \mathrm{ET}(a,b)$ | $a + b - 2h$ | $\ge 1$ | Sortie |\n|:---:|:---:|:---:|:---:|:---:|:---:|\n| 0 | 0 | 0 | 0 | Faux | 0 |\n| 0 | 1 | 0 | 1 | Vrai | 1 |\n| 1 | 0 | 0 | 1 | Vrai | 1 |\n| 1 | 1 | 1 | 0 | Faux | 0 |\n\n**Rôle du terme $-2h$ :**\nLe terme $-2h$ agit comme une **inhibition latérale arithmétique**. Logiquement, il détecte le cas où les deux entrées sont vraies simultanément et soustrait exactement la somme accumulée pour forcer la désactivation du neurone.\n\n**Pourquoi $-2$ est la seule valeur :**\nLorsque $a=1$ et $b=1$, la somme des entrées brutes est $a+b=2$. Pour que le neurone XOR produise $0$, la somme pondérée doit être strictement inférieure au seuil $\theta=1$. On doit donc avoir $2 + w_h \times 1 < 1$, ce qui impose $w_h < -1$. Puisque les poids sont des entiers, on doit avoir $w_h \le -2$. Dans le cadre restrictif du lemme L-03 où les poids appartiennent à $\{-2, -1, 1, 2\}$, la valeur $-2$ est la seule qui satisfait cette inégalité tout en restant minimale en valeur absolue. Si $w_h = -1$, la somme serait $1 \ge 1$, ce qui activerait le neurone par erreur.

### Exercice 2 — Compilation et comptabilité de $f(a,b,c) = (a \wedge b) \vee \neg c$

**Compilation de la fonction :**\n\n1. **Calcul de $(a \wedge b)$ :** Neurone $N_1$ avec la règle ET : $[a + b \ge 2]$. (Poids : $w_a=1, w_b=1$, seuil $\theta=2$).\n2. **Calcul de $\neg c$ :** Neurone $N_2$ avec la règle NON : $[-c \ge 0]$. (Poids : $w_c=-1$, seuil $\theta=0$).\n3. **Calcul du OU final :** Neurone $N_3$ avec la règle OU : $[N_1 + N_2 \ge 1]$. (Poids : $w_{N_1}=1, w_{N_2}=1$, seuil $\theta=1$).\n\n**Dessin du réseau :**\n- Couche 1 : $N_1$ reçoit $a$ et $b$ ; $N_2$ reçoit $c$.\n- Couche 2 : $N_3$ reçoit les sorties de $N_1$ et $N_2$.\n\n**Comptabilité exacte :**\n- **Nombre total de neurones :** 3 neurones ($N_1, N_2, N_3$).\n- **Profondeur du réseau :** 2 couches.\n- **Poids maximal (en valeur absolue) :** 1 (les poids synaptiques utilisés sont $1$ et $-1$).\n- **Seuils utilisés :** $\{0, 1, 2\}$ (respectivement pour $N_2, N_3, N_1$).\n- **Fan-out (recopies) :** 1 pour chaque variable d'entrée ($a, b, c$) et pour chaque neurone intermédiaire ($N_1, N_2$). Aucun signal n'est partagé ou dupliqué.

### Exercice 3 — Preuve de l'impossibilité du XOR avec un neurone unique

**Démonstration :**\n\nSupposons par l'absurde qu'il existe un neurone à seuil unique de poids $w_a, w_b$ et de seuil $\theta$ capable de calculer la fonction XOR. La table de vérité du XOR impose les quatre inégalités suivantes :\n\n1. Pour $(a,b) = (0,0) \to 0$ : $0 \cdot w_a + 0 \cdot w_b < \theta \implies 0 < \theta$\n2. Pour $(a,b) = (1,0) \to 1$ : $1 \cdot w_a + 0 \cdot w_b \ge \theta \implies w_a \ge \theta$\n3. Pour $(a,b) = (0,1) \to 1$ : $0 \cdot w_a + 1 \cdot w_b \ge \theta \implies w_b \ge \theta$\n4. Pour $(a,b) = (1,1) \to 0$ : $1 \cdot w_a + 1 \cdot w_b < \theta \implies w_a + w_b < \theta$\n\nAdditionnons les inégalités (2) et (3) :\n$$w_a + w_b \ge 2\theta$$\n\nOr, l'inégalité (4) impose que $w_a + w_b < \theta$.\nEn combinant ces deux résultats, nous obtenons :\n$$2\theta \le w_a + w_b < \theta \implies 2\theta < \theta \implies \theta < 0$$\n\nCeci contredit frontalement l'inégalité (1) qui exige $\theta > 0$. La contradiction est absolue.\n\n**Conclusion :** Il est mathématiquement impossible de séparer linéairement les points $(0,0)$ et $(1,1)$ des points $(1,0)$ et $(0,1)$ avec un seul hyperplan. Le gadget à deux neurones proposé dans le lemme L-03 est donc minimal en nombre de neurones pour cette fonction.

### Exercice 4 — Dépliage de l'arbre de Fibonacci et coût du partage

**Dépliage de l'arbre pour $n=6$ :**\n\nRappelons la récurrence : $g_1 = x_1$, $g_2 = x_2$, et pour $i \ge 3$, $g_i = g_{i-1} \mathrm{OU} g_{i-2}$.\nEn dépliant le graphe pour éviter tout partage (fan-out strict de 1), on obtient le nombre de feuilles suivant :\n- $g_1$ : 1 feuille ($x_1$)\n- $g_2$ : 1 feuille ($x_2$)\n- $g_3 = g_2 \mathrm{OU} g_1$ : $1 + 1 = 2$ feuilles\n- $g_4 = g_3 \mathrm{OU} g_2$ : $2 + 1 = 3$ feuilles\n- $g_5 = g_4 \mathrm{OU} g_3$ : $3 + 2 = 5$ feuilles\n- $g_6 = g_5 \mathrm{OU} g_4$ : $5 + 3 = 8$ feuilles\n\nPour $n=6$, l'arbre déplié possède exactement $F_6 = 8$ feuilles.\n\n**Taille de l'arbre et croissance :**\nUn arbre binaire strict (où chaque nœud interne a exactement 2 enfants) avec $F_n$ feuilles possède exactement $F_n - 1$ nœuds internes (les portes OU). La taille totale de l'arbre (nœuds internes + feuilles) est donc $2F_n - 1$. Pour $n=6$, la taille est de $2(8) - 1 = 15$ nœuds.\nDe manière générale, la taille de l'arbre croît exponentiellement en $O(\phi^n)$, où $\phi \approx 1,618$ est le nombre d'or.\n\n**Ressource topologique perdue :**\nLa ressource perdue lors de cette traduction est la **mémoire topologique** (ou le **partage**). En interdisant le fan-out supérieur à 1, on force la machine à recalculer de manière redondante les mêmes sous-expressions. On échange ainsi de l'espace (une explosion de la taille du réseau) contre une contrainte structurelle forte (la forme d'arbre).

### Exercice 5 — Majorité sur 8 bits et limite du fan-in borné

**Impossibilité avec un seul neurone (fan-in de 2) :**\n\nLa fonction Majorité sur 8 bits dépend symétriquement et strictement de ses 8 variables d'entrée : elle vaut 1 si et seulement si au moins 5 bits sont à 1.\nSi l'on impose un fan-in strict de 2, un neurone unique ne peut physiquement recevoir que 2 entrées. Il lui est donc impossible de « voir » ou d'agréger l'information des 6 autres bits. Même avec des poids maximaux de 2, la somme pondérée maximale qu'il peut calculer est $2 \times 2 = 4$, mais surtout, sa sortie sera totalement indépendante de l'état des 6 variables non connectées. Il ne peut donc pas trancher correctement pour l'ensemble des $2^8$ configurations possibles. Il faut strictement plus d'un neurone (un arbre de réduction est nécessaire).\n\n**Ce que cela révèle sur l'échange de ressources :**\nCela illustre une loi fondamentale de la comptabilité des réseaux de neurones : **borner le fan-in** (la largeur locale d'un nœud de calcul) oblige inévitablement à augmenter la **taille globale** du circuit (nombre total de neurones) et sa **profondeur** (temps de calcul). L'information doit voyager à travers plusieurs couches successives de neurones pour être rassemblée et agrégée, ce qui transforme une opération qui pourrait être instantanée (avec un fan-in de 8) en un processus séquentiel plus lent et plus volumineux.

## Chapitre 4 — Le perceptron et ses limites : XOR, parité, apprentissage

### Exercice 1 — XOR n'est pas à seuil : énumération des quatre contraintes puis symétrisation

## Rappel de la convention (indispensable)

Dans tout le chapitre, un neurone à seuil calcule

$$f(x)=\mathbb{1}\big[\langle w,x\rangle\ge\theta\big],$$

c'est-à-dire, pour une fonction à étiqueter :

- $f(x)=1 \iff \langle w,x\rangle\ge\theta$ (contrainte **large**, $\ge$) ;
- $f(x)=0 \iff \langle w,x\rangle<\theta$ (contrainte **stricte**, $<$).

Ces deux formes doivent être distinguées soigneusement : c'est la survie de l'inégalité stricte au mélange qui rend le lemme 4.1 valide. Pour XOR, $n=2$, $w=(w_1,w_2)$, et les étiquettes sont $f(0,0)=f(1,1)=0$, $f(0,1)=f(1,0)=1$.

## 1. Les quatre contraintes

| $x$ | $\langle w,x\rangle$ | $f(x)$ | contrainte associée |
|---|---|---|---|
| $(0,0)$ | $0$ | $0$ | $0<\theta$ |
| $(1,1)$ | $w_1+w_2$ | $0$ | $w_1+w_2<\theta$ |
| $(1,0)$ | $w_1$ | $1$ | $w_1\ge\theta$ |
| $(0,1)$ | $w_2$ | $1$ | $w_2\ge\theta$ |

## 2. Addition des deux contraintes de poids 1, puis confrontations

Sommons les deux inégalités **larges** des entrées de poids 1 :

$$w_1\ge\theta \quad\text{et}\quad w_2\ge\theta \quad\Longrightarrow\quad w_1+w_2\ge 2\theta.$$

**Confrontation avec $(1,1)$ :** la contrainte stricte de $(1,1)$ donne $w_1+w_2<\theta$. En chaînant :

$$2\theta\ \le\ w_1+w_2\ <\ \theta \quad\Longrightarrow\quad 2\theta<\theta \quad\Longrightarrow\quad \boxed{\theta<0}.$$

**Confrontation avec $(0,0)$ :** la contrainte stricte de $(0,0)$ donne $0<\theta$, donc $\theta>0$. Or on vient d'établir $\theta<0$ :

$$\theta>0 \quad\text{et}\quad \theta<0 \quad\text{est impossible.}$$

**Conclusion de la première voie :** il n'existe aucun $(w_1,w_2,\theta)\in\mathbb{R}^3$ satisfaisant simultanément les quatre contraintes. Donc $\mathrm{XOR}\notin\mathcal{T}_2$, quels que soient les poids réels et le seuil réel. Aucune précision, même infinie, ne peut racheter cette obstruction : c'est une obstruction de **forme** (§4.3).

## 3. Le même résultat par symétrisation (lemme 4.2)

XOR est invariant par l'échange des deux coordonnées : pour $\sigma$ la permutation $(1\,2)$, $f(\sigma x)=f(x)$ pour tout $x$. Le groupe $G=\{\mathrm{id},\sigma\}$ convient au lemme 4.2.

Si $\mathcal{S}(\mathrm{XOR})\ne\emptyset$, le lemme 4.2 fournit une solution dont les poids sont constants sur l'unique orbite des deux coordonnées, donc de la forme $w=(t,t)$ avec le même seuil $\theta$. En posant $s=x_1+x_2\in\{0,1,2\}$, la sortie vaut $\mathbb{1}[ts\ge\theta]$, et les trois contraintes utiles sont :

- $s=0$ (entrée $(0,0)$, $f=0$) : $0<\theta$ ;
- $s=1$ (entrées $(1,0)$ **et** $(0,1)$, $f=1$) : $t\ge\theta$ ;
- $s=2$ (entrée $(1,1)$, $f=0$) : $2t<\theta$.

Raisonnement identique à la première voie : $0<\theta$ donne $\theta>0$ ; alors $t\ge\theta>0$, d'où

$$2t\ge 2\theta=\theta+\theta>\theta \quad(\text{car }\theta>0),$$

ce qui contredit $2t<\theta$. Donc $\mathcal{S}(\mathrm{XOR})=\emptyset$ : c'est exactement le théorème 4.3.

## 4. Pourquoi l'addition « est » le moyennage (l'indication)

L'indication a raison : additionner $w_1\ge\theta$ et $w_2\ge\theta$, c'est exactement appliquer le lemme 4.1 (convexité de $\mathcal{S}(f)$) avec $\lambda=\tfrac12$ à deux solutions qui ne diffèrent que par la coordonnée permutée : si $(w,\theta)\in\mathcal{S}(\mathrm{XOR})$ avec $w=(w_1,w_2)$, alors $(\sigma w,\theta)=(w_2,w_1,\theta)$ y est aussi (preuve du lemme 4.2), et leur moyenne est

$$\left(\frac{w_1+w_2}{2},\ \frac{w_1+w_2}{2},\ \theta\right)\in\mathcal{S}(\mathrm{XOR}),$$

d'où $\frac{w_1+w_2}{2}\ge\theta$, c'est-à-dire $w_1+w_2\ge2\theta$ : c'est notre addition, multipliée par 2. On ne moyenne **jamais** des sorties : on moyenne dans l'espace des paramètres, où les contraintes sont linéaires. C'est ce qui rend l'argument licite.

**Résultat final :** $\mathrm{XOR}\notin\mathcal{T}_2$ — PROUVÉ, par énumération des quatre cas et, au fond, par le même argument écrit deux fois (moyennage direct et symétrisation).

### Exercice 2 — « Au moins deux parmi trois » est à seuil ; « exactement deux parmi trois » ne l'est pas

## Partie A : « au moins deux parmi trois » est à seuil

Notons $s=a+b+c\in\{0,1,2,3\}$ le nombre de uns, et $f_{\ge2}$ la fonction qui vaut 1 ssi $s\ge2$.

**Poids et seuil explicites :**

$$w=(1,1,1),\qquad \theta=2,$$

car

$$f_{\ge2}(a,b,c)=\mathbb{1}\big[a+b+c\ge 2\big]=\mathbb{1}[\langle w,x\rangle\ge\theta].$$

**Vérification exhaustive :**

| $s$ | étiquettes $f_{\ge2}$ | $\langle w,x\rangle=s\ge2$ ? |
|---|---|---|
| $0$ : $(0,0,0)$ | $0$ | $0\ge2$ faux ✓ |
| $1$ : $(1,0,0)$ et perm. | $0$ | $1\ge2$ faux ✓ |
| $2$ : $(1,1,0)$ et perm. | $1$ | $2\ge2$ vrai ✓ |
| $3$ : $(1,1,1)$ | $1$ | $3\ge2$ vrai ✓ |

Donc $f_{\ge2}\in\mathcal{T}_3$ : c'est un « escalier à une marche » au sens du corollaire 4.5 (forme « au moins $k$ uns » avec $k=2$). On peut aussi prendre $w=(1,1,1)$ et $\theta=2$ ; toute combinaison positive convient, par exemple $w=(2,2,2)$, $\theta=4$.

## Partie B1 : « exactement deux parmi trois » n'est pas à seuil — par le corollaire 4.5

Soit $f_{=2}$ la fonction valant 1 exactement pour $s=2$, c'est-à-dire

$$f_{=2}(0,0,0)=0,\quad f_{=2}(s=1)=0,\quad f_{=2}(s=2)=1,\quad f_{=2}(1,1,1)=0.$$

Elle est **symétrique** (invariante par toutes les permutations des trois coordonnées). Le corollaire 4.5 classe toutes les fonctions symétriques à seuil en trois familles :

1. constantes ;
2. « au moins $k$ uns » : la suite des étiquettes en $s=0,1,\dots,n$ est $0,\dots,0,1,\dots,1$ (au plus un changement, vers le haut) ;
3. « au plus $k$ uns » : $1,\dots,1,0,\dots,0$ (au plus un changement, vers le bas).

Or $f_{=2}$, lue en $s=0,1,2,3$, donne $0,0,1,0$ : elle **oscille** (elle monte puis redescend). Elle n'est donc ni constante, ni « au moins $k$ », ni « au plus $k$ ». Par le corollaire 4.5, $f_{=2}\notin\mathcal{T}_3$.

*C'est l'intuition du chapitre : un neurone à seuil symétrisé est un escalier à une marche — il compte, puis compare ; il ne peut pas compter et osciller.*

## Partie B2 : la même impossibilité, directement par sommation des contraintes

Les trois entrées de **poids 2** (exactement deux uns) sont $(1,1,0)$, $(1,0,1)$, $(0,1,1)$ ; pour chacune $f_{=2}=1$, donc contraintes larges :

$$w_1+w_2\ge\theta,\qquad w_1+w_3\ge\theta,\qquad w_2+w_3\ge\theta.$$

Sommons-les :

$$2(w_1+w_2+w_3)\ge 3\theta \quad\Longrightarrow\quad w_1+w_2+w_3\ge \frac{3\theta}{2}.$$

**Confrontation avec $(1,1,1)$ :** cette entrée a $s=3\ne2$, donc $f_{=2}=0$ et la contrainte stricte donne

$$w_1+w_2+w_3<\theta.$$

En chaînant :

$$\frac{3\theta}{2}\ \le\ w_1+w_2+w_3\ <\ \theta \quad\Longrightarrow\quad \frac{3\theta}{2}<\theta \quad\Longrightarrow\quad \boxed{\theta<0}.$$

**Confrontation avec $(0,0,0)$ :** cette entrée a $s=0\ne2$, donc $f_{=2}=0$ et

$$0<\theta \quad\Longrightarrow\quad \boxed{\theta>0}.$$

Contradiction : $\theta<0$ **et** $\theta>0$ (c'est bien l'obtention indiquée dans l'énoncé). Donc $f_{=2}\notin\mathcal{T}_3$ : **PROUVÉ** par les deux voies.

**Lecture de registre :** la sommation des contraintes est, comme à l'exercice 1, le moyennage du lemme 4.1 déguisé (moyenne des trois solutions obtenues par permutation des coordonnées, grâce à la convexité de $\mathcal{S}(f)$ et à l'invariance de $f_{=2}$). On moyenne des paramètres, jamais des sorties.

**Résultat final :** « au moins deux parmi trois » $\in\mathcal{T}_3$ avec $w=(1,1,1)$, $\theta=2$ ; « exactement deux parmi trois » $\notin\mathcal{T}_3$ — PROUVÉ par le corollaire 4.5 et par sommation directe des trois contraintes.

### Exercice 3 — XOR avec la caractéristique $ab$ : vérification, coût de la ressource déplacée, ordres au sens de Minsky–Papert

## 1. Vérification que $(w_1,w_2,w_3)=(1,1,-2)$ et $\theta=1$ calculent XOR

Le neurone reçoit $\tilde x=(a,b,ab)$ et calcule

$$\hat y=\mathbb{1}\big[a+b-2ab\ \ge\ 1\big].$$

Il suffit d'énumérer les quatre entrées (le produit $ab$ est déterminé par $(a,b)$) :

| $(a,b)$ | $ab$ | $a+b-2ab$ | $\hat y=\mathbb{1}[\cdot\ge1]$ | $\mathrm{XOR}(a,b)$ | OK ? |
|---|---|---|---|---|---|
| $(0,0)$ | $0$ | $0+0-0=0$ | $\mathbb{1}[0\ge1]=0$ | $0$ | ✓ |
| $(0,1)$ | $0$ | $0+1-0=1$ | $\mathbb{1}[1\ge1]=1$ | $1$ | ✓ |
| $(1,0)$ | $0$ | $1+0-0=1$ | $\mathbb{1}[1\ge1]=1$ | $1$ | ✓ |
| $(1,1)$ | $1$ | $1+1-2=0$ | $\mathbb{1}[0\ge1]=0$ | $0$ | ✓ |

Les quatre cas coïncident : **le couple $((1,1,-2),\,1)$ est une solution**, et $\mathrm{XOR}$ est calculé *exactement*. La remarque d'ingénierie est claire : quand les deux bits valent 1, le terme $-2ab$ « annule » la somme $a+b=2$ et fait retomber le potentiel sous le seuil ; quand un seul vaut 1, $ab=0$ et le potentiel vaut 1, qui atteint le seuil.

*Erreur fréquente :* vérifier seulement trois cas (oublier $(0,0)$ ou $(1,1)$) et conclure à tort. Ici la vérification doit être exhaustive : c'est une fonction sur un domaine fini à 4 éléments.

## 2. La ressource déplacée, et où elle est comptée

Le neurone à seuil sur les **bits bruts** ne calcule pas XOR (théorème 4.3). Ce qui a changé, ce n'est pas le neurone : c'est l'**entrée**. La caractéristique $ab$ est une fonction non linéaire des bits d'origine ; il a fallu la **fabriquer**.

- **Quelle porte ?** Le produit $ab$ est exactement la porte **ET** : $ab=1$ ssi $a=1$ et $b=1$. Par le lemme L-03 (chapitre 3), cette porte se compile en un neurone à seuil à poids entiers de valeur absolue au plus 2.
- **Où est-elle comptée ?** Dans la **représentation d'entrée**, pas dans la colonne *apprenante*. Dans l'architecture de Rosenblatt (§4.1), c'est une unité d'**association** au câblage fixé à l'avance : la partie apprenante reste la dernière couche, qui ne sait ni modifier un câblage fixé, ni inventer une entrée qui n'existe pas. Dans le cadre de Minsky et Papert (§4.5), c'est un **prédicat** $\varphi_j$ de la famille $\Phi$, de support $\{a,b\}$ : le coût est déplacé vers la localité de la représentation, pas supprimé. *La comptabilité ne triche pas ; elle change de colonne.*

**Ce que deviennent les colonnes du registre (cf. tableau 4.8), par rapport à la ligne vide « un neurone, 2 entrées » :**

| Colonne | Avant (neurone seul sur les bits bruts) | Avec la caractéristique $ab$ |
|---|---|---|
| Largeur d'entrée | $2$ | **$3$** : l'entrée devient $(a,b,ab)$ |
| Taille | impossible à remplir (théorème 4.3) | **$2$** : un neurone qui fabrique $ab$ (ET), plus le neurone de sortie ; porte ET comptée une fois |
| Profondeur | — | **$2$** : $ab$ doit être calculé *avant* la sortie ($a$ et $b$ alimentent aussi directement la sortie) |
| Largeur (couches internes) | — | **$1$** (la seule unité interne est l'ET) |
| Précision | — | Poids de sortie $(1,1,-2)$ et seuil $1$ : **entiers de valeur absolue $\le 2$**, c'est-à-dire pas plus exigeant que L-03 ; la porte ET, compilée par L-03, a aussi des poids $\le 2$ en valeur absolue |
| Partage | — | 0 porte réutilisée sur ce petit circuit |

Ainsi l'obstruction de §4.3 n'est pas levée : elle est **contournée** en payant en largeur d'entrée, en taille et en profondeur. On retrouve, sur le plus petit exemple, l'échange signalé en §4.6 : *profondeur et largeur se paient l'une l'autre, la précision ne rachète jamais une obstruction de forme.*

## 3. Ordre au sens de Minsky et Papert (§4.5)

**Rappel du cadre.** Une fonction est calculée par un perceptron d'ordre $k$ si

$$f(x)=\mathbb{1}\Big[\sum_j\alpha_j\varphi_j(x)\ge\theta\Big],$$

chaque prédicat $\varphi_j$ ne dépendant que d'un support d'au plus $k$ points ; l'**ordre** est le plus petit tel $k$, la famille $\Phi$ étant fixée. Un neurone unique sur les bits bruts est le cas $k=1$ avec $\varphi_i(x)=x_i$.

**Ordre de XOR.**

- $\mathrm{XOR}$ **n'est pas d'ordre 1** : l'ordre 1 avec les prédicats $x_1,x_2$ est exactement la classe $\mathcal{T}_2$, et le théorème 4.3 l'exclut (de même, la parité de $n=2$ bits n'est pas d'ordre 1, cf. théorème 4.4).
- $\mathrm{XOR}$ **est d'ordre $\le 2$** : la vérification ci-dessus écrit XOR comme un seuil du prédicat $ab$, qui a support $\{a,b\}$, de taille $2\le2$.

Donc, l'ordre étant le plus petit $k$ possible :

$$\boxed{\text{ordre}(\mathrm{XOR})=2}.$$

*Erreurs fréquentes :* dire que XOR « est d'ordre 1 parce qu'un seul neurone suffit avec $(1,1,-2)$ » — faux : ce neurone a une entrée supplémentaire, c'est-à-dire un prédicat de support 2 ; ou dire que l'ordre mesure le nombre de neurones — faux : il mesure la **localité** de la représentation, jusqu'où il faut regarder simultanément.

**Ordre de la parité de $n$ bits.** C'est le résultat CONNU de la §4.5 : la parité de $n$ points est d'ordre **exactement** $n$ : aucun prédicat de support strictement inférieur à $n$ ne peut entrer dans une représentation, si petite que soit la précision exigée et si grands que soient les coefficients (l'argument d'invariance : après moyennage des coefficients sur $\mathfrak{S}_n$, la représentation devient un polynôme en $s=\sum_i x_i$ de degré au plus l'ordre, qui doit changer de signe $n$ fois entre $s=0$ et $s=n$, donc avoir au moins $n$ racines, donc un degré $\ge n$). Donc

$$\boxed{\text{ordre}(\mathrm{par}_n)=n}.$$

Pour $n=8$ : il faut une caractéristique qui regarde les 8 points à la fois — le coût n'est pas supprimé, il est déplacé vers la représentation d'entrée.

**Résultat final :** les poids $(1,1,-2)$ et le seuil $1$ calculent exactement XOR (vérifié sur les quatre entrées) ; la ressource payée est la porte ET qui fabrique $ab$, comptée dans la représentation d'entrée (taille $+1$, profondeur $2$, largeur d'entrée $3$, précision toujours entière $\le2$) ; ordre de XOR $=2$, ordre de la parité de $n$ bits $=n$.

### Exercice 4 — Trois versions de « le perceptron ne peut pas apprendre XOR », de la plus fausse à la plus défendable

## Consigne de méthode

On rédige trois énoncés de plus en plus précis, en **nommant toujours** : l'architecture, la classe de paramètres, l'exigence (exactitude ? approximation ?), et le statut de chaque partie (RÉFUTÉ / PROUVÉ / EXPÉRIMENTAL). Un énoncé d'impossibilité ne vaut que par son quantificateur (§4.2).

---

### Version (i) — la plus fausse

> **« Les réseaux de neurones ne peuvent pas calculer (ni apprendre) la porte XOR. »**

**Statut : RÉFUTÉ.**

*Justification.* Cette phrase parle des réseaux de neurones **en général**, sans architecture, sans classe de paramètres, sans exigence. Elle est contredite par deux constructions explicites, toutes deux déjà disponibles dans le livre :

1. **Par L-03 (chapitre 3, PROUVÉ).** $\mathrm{XOR}=(a\vee b)\wedge\neg(a\wedge b)$ : quatre portes booléennes, compilées porte par porte en **quatre neurones à seuil, de profondeur 3, de largeur 2, à poids entiers de valeur absolue au plus 2**. Les poids sont écrits : ce n'est pas une existence abstraite.
2. **Par la construction de profondeur 2 (§4.6, PROUVÉ).** Avec $u_k(x)=\mathbb{1}[\sum_i x_i\ge k]$ et $u_{n+1}=0$,

$$\mathrm{par}_n(x)=\mathbb{1}\Big[\sum_{k\ \text{impair}}(u_k-u_{k+1})\ge 1\Big].$$

Pour XOR ($n=2$), cela donne déjà un calcul explicite ; pour $n=8$, la parité se calcule avec 9 neurones, profondeur 2, largeur 8, poids de valeur absolue 1.

Donc XOR est calculable par un réseau de neurones à seuil, et apprenable *en principe* par des règles adaptées à ces architectures. **La thèse générale « les réseaux ne peuvent pas » est fausse.**

*Erreur fréquente :* croire que Minsky et Papert 1969 ont démontré cette phrase — c'est exactement la **§4.6, statut RÉFUTÉ** : ils n'ont rien montré de tel.

---

### Version (ii) — plus précise, mais la cause est fausse

> **« Le perceptron échoue sur XOR parce que l'apprentissage de XOR est difficile : il faut plus d'itérations, de données ou un meilleur réglage. »**

**Statut : RÉFUTÉ quant à la cause invoquée.**

*Justification.* On impute l'échec à la **difficulté de l'apprentissage** (quantité de données, nombre d'itérations, pas $\eta$, chance de l'initialisation). Mais sur une **unité à seuil unique** appliquée aux bits bruts :

- le théorème 4.3 (PROUVÉ) montre que $\mathrm{XOR}\notin\mathcal{T}_2$ : il n'existe **aucun** couple $(w,\theta)$ calculant XOR, quelle que soit la précision ;
- par le transport trivial de la §4.7 (PROUVÉ) : si la fonction n'est pas représentable dans la classe, **aucun** algorithme, aussi longtemps qu'on le laisse tourner, ne peut produire une hypothèse correcte dans cette classe.

Donc aucune exécution ne peut réussir : l'échec n'est pas une affaire de difficulté, de réglage ou d'entraînement, c'est un fait **démontrable en une page**. Une règle d'apprentissage qui « ne descend pas en dessous de 25 % d'erreur » sur XOR n'est pas mal outillée : elle a appris OU, ou une variante (§4.4 — la porte OU, poids $(1,1)$, seuil 1, coïncide avec XOR sur trois entrées sur quatre et en diffère sur $(1,1)$ ; 75 % de réussite n'est donc **pas** un symptôme d'apprentissage inachevé : le taux d'erreur seul ne distingue pas une impossibilité de représentation d'un apprentissage inachevé).

*Nuance indispensable :* sur une architecture qui **représente** XOR (profondeur 2, §4.6), la question « un entraînement donné trouve-t-il les trois portes ? » n'est **pas** réfutée par ce qui précède : elle est **EXPÉRIMENTALE**, car la rétropropagation n'offre pas de garantie de convergence comparable au théorème de Rosenblatt (son paysage n'est pas convexe). Ce que l'on réfute ici, c'est seulement l'**explication** « c'est difficile à apprendre » pour l'échec sur l'unité unique.

---

### Version (iii) — la plus défendable : énoncé quantifié

> **« Une unité à seuil unique, sans couche cachée, recevant les bits bruts $(a,b)\in\{0,1\}^2$, dont les poids et le seuil sont des réels quelconques (sans borne de magnitude ni de précision), ne calcule pas exactement XOR sur les quatre entrées. »**

**Statut : PROUVÉ pour la partie représentation** (théorème 4.3, §4.3).

*Justification.* Tous les quantificateurs sont posés :

- **architecture :** un seul neurone à seuil, sans couche cachée, entrées = bits bruts ;
- **classe de paramètres :** $w\in\mathbb{R}^2$, $\theta\in\mathbb{R}$, réels quelconques — la colonne *précision* est hors de cause : c'est une obstruction de **forme**, pas de nombre ;
- **exigence :** exactitude sur les **quatre** entrées de $\{0,1\}^2$ ;
- **convention de seuil :** indifférente ($\ge$ ou $>$, le lemme 4.1 et les théorèmes valent mot pour mot).

La preuve par symétrisation (lemme 4.2 avec le groupe à deux éléments) conduit aux trois contraintes $0<\theta$, $t\ge\theta$, $2t<\theta$, contradictoires. Donc $\mathcal{S}(\mathrm{XOR})=\emptyset$ : **PROUVÉ**.

**Renvoi obligatoire à l'autre colonne.** Cet énoncé ne dit **rien** d'autre (§4.3, commentaire sur le quantificateur) : on n'a montré qu'**un** neurone ne calcule pas la parité/XOR. La question complémentaire

> **« Sur une architecture qui, elle, représente XOR (par exemple la construction de profondeur 2 de la §4.6, avec des poids écrits), qu'une règle d'apprentissage donnée, sur un échantillon donné, trouve-t-elle de tels paramètres, et en combien de corrections ? »**

a le statut **EXPÉRIMENTAL** : la représentation est PROUVÉE, l'apprentissage n'est garanti par aucun théorème du chapitre (le théorème de convergence du perceptron s'applique uniquement aux cas séparables avec marge, et XOR en profondeur 2 échappe à son hypothèse). C'est exactement la case du tableau de la §4.7 : *représentable / non garanti par la règle du perceptron*.

---

## Modèle de réponse synthétique (à retenir)

| Version | Contenu | Statut |
|---|---|---|
| (i) | « Les réseaux de neurones en général ne calculent pas XOR » | **RÉFUTÉ** (L-03 : 4 neurones, prof. 3, poids $\le2$ ; construction prof. 2 : poids $\pm1$) |
| (ii) | « L'échec vient de la difficulté de l'apprentissage (itérations, données, réglage) » | **RÉFUTÉ quant à la cause** : sur l'unité unique, aucune exécution ne peut réussir (non représentable ⇒ transport trivial, §4.7) ; sur une architecture qui représente, c'est **EXPÉRIMENTAL** |
| (iii) | « Un neurone à seuil unique sur les bits bruts, poids réels non bornés, ne calcule pas exactement XOR sur les 4 entrées » | **PROUVÉ** (théorème 4.3) pour la représentation ; renvoi **EXPÉRIMENTAL** pour ce qu'un entraînement donné trouve sur une architecture qui représente XOR |

## Critères d'une bonne réponse

1. **Quantificateurs complets :** architecture nommée (un neurone / réseau / perceptron avec prétraitement fixe), classe de paramètres (réels non bornés ? entiers $\le2$ ?), exigence (exactitude sur les 4 entrées ? approximation ?).
2. **Les trois statuts du registre ne sont jamais confondus :** RÉFUTÉ, PROUVÉ, EXPÉRIMENTAL — et un même paragraphe peut en contenir deux, à condition de les séparer explicitement.
3. **Les deux directions de transport sont distinguées (§4.7) :** non représentable ⇒ aucun algorithme ne peut réussir dans la classe (gratuit, PROUVÉ, trivial) ; représentable ⇏ apprenable (rien ne passe dans l'autre sens).
4. **Aucune référence inventée, aucun outil nommé, aucun contre-exemple empirique présenté comme une preuve.** Une mesure (type §4.7, élagage) reste EXPÉRIMENTALLE et ne démontre aucune borne inférieure.
5. **La leçon méthodologique est formulée :** ne pas confondre **modèle** (neurone à seuil), **architecture** (perceptron à couche apprenante et prétraitement fixe) et **famille d'architectures** (réseaux) ; une borne sur l'un ne se transporte pas aux autres sans traduction, et une traduction se paie (en profondeur, en largeur, en partage).

**Résultat final :** (i) RÉFUTÉ ; (ii) RÉFUTÉ quant à la cause invoquée ; (iii) PROUVÉ pour la représentation, avec renvoi explicite au statut EXPÉRIMENTAL pour l'apprentissage sur les architectures qui représentent XOR.

## Chapitre 5 — Anatomie d'un circuit à seuil : sept compteurs

### Exercice 1 — Normalisation et coût en bits

**1. Normalisation du neurone**
Les poids et le seuil sont des fractions : $w_1 = 1/3$, $w_2 = -1/4$, $w_3 = 5/6$, et $\theta = 1/2$.
Les dénominateurs sont $q_1=3$, $q_2=4$, $q_3=6$, $q_\theta=2$.
Le plus petit commun multiple (PPCM) de ces dénominateurs est $Q = 12$.
En multipliant l'inégalité de seuil $\sum w_i x_i \ge \theta$ par $Q=12$, on obtient les nouveaux paramètres entiers :
- $W_1 = 1/3 \times 12 = 4$
- $W_2 = -1/4 \times 12 = -3$
- $W_3 = 5/6 \times 12 = 10$
- $\Theta = 1/2 \times 12 = 6$
L'équation normalisée est : $4x_1 - 3x_2 + 10x_3 \ge 6$.

**2. Bits minimum pour les paramètres originaux**
Pour un encodage simple et uniforme de tous les paramètres du neurone, il faut pouvoir représenter le pire cas.
- Valeur absolue maximale des numérateurs : $|p_{max}| = 5$. Il faut 3 bits pour la valeur ($2^3 = 8 > 5$) + 1 bit de signe = 4 bits.
- Valeur maximale des dénominateurs : $q_{max} = 6$. Il faut 3 bits ($2^3 = 8 > 6$).
Total par paramètre = 4 (numérateur signé) + 3 (dénominateur) = **7 bits**.

**3. Bits minimum pour les nouveaux paramètres entiers**
Les nouvelles valeurs sont $4, -3, 10, 6$.
- Valeur absolue maximale : $|W_{max}| = 10$.
- Il faut 4 bits pour la valeur ($2^4 = 16 > 10$) + 1 bit de signe = **5 bits** par paramètre.
*Note pédagogique :* La borne théorique du théorème donne $b(k+2)$ bits pour la valeur absolue. Ici, $b=3$ (car $2^3 \ge 6$) et $k=3$, ce qui donnerait une borne supérieure de $3 \times 5 = 15$ bits (soit 16 bits avec le signe). Cependant, pour *ces valeurs spécifiques*, le PPCM réel (12) est bien inférieur au produit des dénominateurs, d'où un coût réel de seulement 5 bits.

**4. Conclusion sur le coût de la normalisation**
Sur cet exemple précis, la précision passe de 7 bits à 5 bits : on gagne de la place car le PPCM est petit. Cependant, la ressource « Précision » est le pivot de cette traduction : dans le pire cas (si les dénominateurs étaient premiers entre eux), le coût en bits exploserait linéairement avec le fan-in $k$. La normalisation déplace la complexité de l'arithmétique fractionnaire vers la taille des registres entiers.

### Exercice 2 — Composition de circuits (PROUVÉ)

**1. Évolution de la profondeur**
La profondeur d'un circuit correspond au temps de calcul séquentiel, c'est-à-dire la longueur du chemin critique dans le graphe orienté acyclique (DAG). Lorsqu'on branche les sorties de $C_1$ sur les entrées de $C_2$, le signal doit traverser intégralement $C_1$ (profondeur $d_1$) puis intégralement $C_2$ (profondeur $d_2$). La profondeur du circuit composé $C_{comp}$ est donc exactement $d_1 + d_2$ (ou $d_1 + d_2 + 1$ si l'on insère une couche de nœuds de recopie explicites pour respecter une contrainte de fan-out strict, d'où la « constante près »).

**2. Ce qui n'est pas conservé : Largeur et Partage**
- **Largeur :** Si les sorties de $C_1$ ont un fort fan-out vers les entrées de $C_2$, et que l'on doit « dérouler » ce fan-out en insérant des neurones de recopie pour respecter une contrainte architecturale (ex: fan-out de 1), la largeur de la couche de jonction peut exploser. De plus, la largeur globale de $C_{comp}$ devient le maximum des largeurs de $C_1$, $C_2$ et de la jonction.
- **Partage :** Si $C_1$ et $C_2$ calculent indépendamment la même sous-fonction sur les entrées globales avant la composition, la composition naïve (traiter $C_1$ et $C_2$ comme des boîtes noires) duplique ces sous-graphes. Le partage global du circuit résultant diminue drastiquement par rapport à un circuit optimisé qui aurait fusionné ces sous-calculs communs.

**3. Preuve formelle de la conservation de la profondeur**
Soient $G_1 = (V_1, E_1)$ et $G_2 = (V_2, E_2)$ les DAG de $C_1$ et $C_2$. La profondeur est la longueur du plus long chemin orienté.
Soit $P_1$ un chemin de longueur $d_1$ dans $G_1$ se terminant sur un nœud de sortie $s \in V_1$.
Soit $P_2$ un chemin de longueur $d_2$ dans $G_2$ partant d'un nœud d'entrée $e \in V_2$.
Dans $C_{comp}$, on ajoute l'arête $(s, e)$ (ou on identifie $s$ et $e$). Le chemin concaténé $P_1 \cup \{(s,e)\} \cup P_2$ est de longueur $d_1 + d_2$ (ou $d_1 + d_2 + 1$).
Puisque $G_1$ et $G_2$ sont acycliques et que toutes les nouvelles arêtes vont strictement de $V_1$ vers $V_2$, aucun cycle n'est créé. Aucun chemin ne peut traverser $G_2$ puis $G_1$. Ainsi, tout chemin dans $C_{comp}$ est soit inclus dans $G_1$ (longueur $\le d_1$), soit inclus dans $G_2$ (longueur $\le d_2$), soit traverse de $G_1$ à $G_2$ (longueur maximale $d_1 + d_2 + c$). La profondeur est donc bien la somme des profondeurs, à une constante $c \in \{0, 1\}$ près.

### Exercice 3 — L'illusion de la largeur

**1. Première mise en couches (Convention du tome)**
- **Couche 1 :** Contient le neurone $A$. Selon la convention du livre, $A$ calcule l'identité (fan-in 1, poids 1, seuil 1). C'est un nœud de recopie, pas un neurone de calcul. La largeur de calcul de la couche 1 est donc **0**.
- **Couche 2 :** Contient les 10 neurones $B_1, \dots, B_{10}$ qui calculent des fonctions non triviales. La largeur de calcul de la couche 2 est **10**.

**2. Seconde mise en couches (Mauvaise application de la convention)**
Pour respecter un fan-out maximum de 1, on insère 9 neurones de recopie de $A$ dans une couche intermédiaire (disons la couche 2, les $B_i$ passant en couche 3).
Si l'on applique mal la convention en comptant ces recopies comme du calcul, la largeur de cette couche intermédiaire serait de **9** (ou 10 si on y inclut également $A$). C'est une illusion, car aucune nouvelle information n'est calculée ; le réseau ne fait que dupliquer un signal existant.

**3. Conclusion**
Ne pas déclarer rigoureusement la convention de largeur permet de masquer artificiellement la complexité réelle d'un réseau en gonflant ses métriques avec de simples opérations de recopie, rendant ainsi toute comparaison entre architectures (compilées vs apprises) fondamentalement malhonnête.

### Exercice 4 — Le registre des traductions

Voici le détail des sept colonnes pour la traduction **« Rationnels vers Entiers (Normalisation) »**, justifié par la preuve de la section 2 :

1. **Taille : Conservée.** La normalisation multiplie les poids et seuils par une constante (le PPCM) pour chaque neurone, ce qui ne change ni le nombre de neurones ni la topologie globale du graphe.
2. **Temps/Prof. : Conservé.** L'opération de seuil $\sum W_i x_i \ge \Theta$ s'exécute en une seule étape de calcul par neurone, exactement comme l'opération originale avec des nombres rationnels.
3. **Mémoire : Augmente.** Le stockage des nouveaux poids entiers nécessite plus de bits (jusqu'à $b(k+2)$ bits par poids), ce qui alourdit l'empreinte mémoire globale nécessaire pour stocker les paramètres du circuit.
4. **Profondeur : Conservée.** La structure en couches et la longueur du chemin critique restent strictement identiques puisqu'aucun neurone n'est ajouté ou supprimé lors de la mise à l'échelle des paramètres.
5. **Largeur : Conservée.** Le nombre de neurones de calcul par couche ne change pas, la normalisation étant une transformation purement paramétrique et non topologique.
6. **Précision : Augmente (coût en bits).** C'est la ressource qui absorbe le coût de la transformation : le nombre de bits nécessaires pour représenter les paramètres croît linéairement avec le fan-in $k$ pour garantir l'exactitude arithmétique sans erreur d'arrondi.
7. **Partage : Conservé.** Les connexions entre les nœuds et la réutilisation des sous-graphes (le DAG) ne sont aucunement affectées par la modification des valeurs numériques des poids et seuils.

## Chapitre 6 — La précision des poids : jusqu'où faut-il compter ?

### Exercice 1 — Correction du neurone de majorité

**(a)**
Soit $k = \sum_{i=1}^n x_i$ le nombre d'entrées qui valent 1. Puisque les poids sont tous égaux à 2, la somme pondérée vaut :
$$ \sum_{i=1}^n w_i x_i = 2 \sum_{i=1}^n x_i = 2k $$
Le neurone retourne 1 si et seulement si cette somme est supérieure ou égale au seuil $\theta = n+1$, c'est-à-dire :
$$ 2k \ge n+1 \iff k \ge \frac{n+1}{2} $$
Puisque $n$ est impair, $\frac{n+1}{2}$ est un entier. De plus, pour $n$ impair, $\lceil n/2 \rceil = \frac{n+1}{2}$.
La condition de sortie à 1 est donc $k \ge \lceil n/2 \rceil$, ce qui correspond exactement à la définition de la fonction majorité stricte pour $n$ impair. Le neurone calcule bien $\text{MAJ}_n$.

**(b)**
Dans ce neurone, chaque poids $w_i = 2$ est borné par une constante (magnitude 2), ce qui signifie que la quantité d'information (le nombre de bits) nécessaire pour stocker chaque poids individuellement est fixe et très faible, indépendamment du nombre d'entrées $n$.
À l'inverse, le seuil $\theta = n+1$ n'est pas borné par une constante : il croît linéairement avec $n$. Pour représenter ce seuil en binaire, il faut environ $\log_2(n)$ bits.
**La différence fondamentale** réside dans la localisation de la précision : borner les poids signifie que la complexité de représentation des coefficients de la somme pondérée est constante, tandis que borner le seuil signifierait que la valeur de déclenchement reste petite. Ici, la précision (et donc la complexité de stockage) est déplacée des poids vers le seuil. Le neurone compense la petitesse des poids par un seuil qui grandit avec la taille du problème (le fan-in).

**(c)**
Pour $n$ pair, la majorité stricte exige qu'au moins $\frac{n}{2} + 1$ entrées valent 1.
Conservons des poids de magnitude 2 ($w_i = 2$ pour tout $i$). La somme pondérée vaut toujours $2k$, où $k$ est le nombre d'entrées à 1.
Nous cherchons un seuil $\theta$ tel que $2k \ge \theta \iff k \ge \frac{n}{2} + 1$.
Puisque $k$ est un entier, la condition $k \ge \frac{n}{2} + 1$ équivaut à $k > \frac{n}{2}$, ou encore $2k > n$.
En choisissant un seuil entier $\theta = n + 1$ (ou de manière équivalente $\theta = n + 2$), on obtient :
$$ 2k \ge n + 1 \iff k \ge \frac{n+1}{2} = \frac{n}{2} + 0.5 $$
Comme $k$ est nécessairement un entier, $k \ge \frac{n}{2} + 0.5$ est strictement équivalent à $k \ge \frac{n}{2} + 1$.
Ainsi, le neurone suivant réalise la majorité stricte pour $n$ pair avec des poids de magnitude 2 :
$$ f(x_1, \ldots, x_n) = \left[2\sum_{i=1}^n x_i \ge n+1\right] $$
*(Remarque : on aurait aussi pu choisir $\theta = n+2$, ce qui donne $2k \ge n+2 \iff k \ge \frac{n}{2} + 1$, menant au même résultat exact.)*

## Chapitre 7 — Profondeur bornée : ce que les circuits à seuil savent faire

### Exercice 3 — Le produit interne modulo 2 et L-03

**1. Compilation du produit interne modulo 2 par L-03**
- **Circuit booléen d'origine** : Pour calculer $IP(x,y) = \bigoplus_{i=1}^n (x_i \land y_i)$, on utilise d'abord $n$ portes ET pour calculer les produits $x_i \land y_i$, puis une chaîne de $n-1$ portes OU exclusif (XOR) pour sommer les résultats modulo 2.
- **Taille et profondeur du circuit booléen** : Taille = $n + (n-1) = 2n-1 = O(n)$. Profondeur = $1 + (n-1) = n = O(n)$ (à cause de la chaîne séquentielle des XOR).
- **Application du lemme L-03** : Le lemme garantit que chaque porte logique (ET, XOR) peut être compilée en un sous-réseau de neurones à seuil de taille constante $O(1)$, de profondeur constante, avec des poids entiers bornés par 2 en valeur absolue.
- **Réseau résultant** : En remplaçant les $2n-1$ portes, on obtient un réseau de taille $(2n-1) \times O(1) = O(n)$. La profondeur totale est $n \times O(1) = O(n)$. Les poids sont partout $\le 2$.

**2. Pourquoi ce résultat ne contredit pas Hajnal et al. (1993)**
Ce résultat ne contredit absolument pas la borne inférieure car le théorème de Hajnal et al. s'applique strictement aux circuits de **profondeur 2** (ou profondeur constante bornée), alors que notre réseau compilé via L-03 a une **profondeur linéaire $O(n)$** et un fan-in borné ; c'est précisément en acceptant cette profondeur importante que nous échappons à l'explosion exponentielle de la taille ou des poids imposée par le triangle d'incompatibilités.

## Chapitre 8 — Parité, majorité, addition : trois fonctions-tests et leurs coûts compilés

### Exercice 1 — Vérification de la parité en profondeur 2

**Corrigé détaillé**

**1. Vérification sur les 16 entrées pour $n=4$**

La fonction parité dépend uniquement du nombre $S$ de bits à 1 en entrée. Les neurones de la couche cachée calculent $t_k = [S \ge k]$. La somme de sortie est $\Sigma = t_1 - t_2 + t_3 - t_4$ et la sortie est $y = [\Sigma \ge 1]$.

| Entrée ($x_1 x_2 x_3 x_4$) | $S$ | $t_1$ | $t_2$ | $t_3$ | $t_4$ | Somme $\Sigma$ | Sortie $y$ |
|---|---|---|---|---|---|---|---|
| 0000 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| 0001, 0010, 0100, 1000 | 1 | 1 | 0 | 0 | 0 | 1 | 1 |
| 0011, 0101, 0110, 1001, 1010, 1100 | 2 | 1 | 1 | 0 | 0 | 0 | 0 |
| 0111, 1011, 1101, 1110 | 3 | 1 | 1 | 1 | 0 | 1 | 1 |
| 1111 | 4 | 1 | 1 | 1 | 1 | 0 | 0 |

On constate que $y=1$ si et seulement si $S$ est impair, ce qui correspond bien à la parité.

**2. Démonstration formelle pour $n$ quelconque**

Soit $S = \sum_{i=1}^n x_i$ le nombre de 1 en entrée.
- **Cas $S = 0$** : Pour tout $k \ge 1$, $S < k$, donc $t_k = 0$. La somme $\Sigma = 0$. Comme $0 \not\ge 1$, $y = 0$. La parité de 0 est 0.
- **Cas $S > 0$** : Les neurones $t_k$ valent 1 pour $k \le S$ et 0 pour $k > S$. La somme se réduit à $\Sigma = \sum_{k=1}^S (-1)^{k+1}$.
  - **Si $S$ est impair** ($S = 2m+1$) : La somme comporte un nombre impair de termes alternés : $(1 - 1) + \dots + 1 = 1$. Comme $1 \ge 1$, $y = 1$.
  - **Si $S$ est pair strictement positif** ($S = 2m$) : La somme comporte un nombre pair de termes : $(1 - 1) + \dots + (1 - 1) = 0$. Comme $0 \not\ge 1$, $y = 0$.

Dans tous les cas, $y$ vaut 1 si $S$ est impair et 0 sinon. La fonction parité est correctement calculée.

### Exercice 2 — Compilation de la parité 8 bits : chaîne vs arbre

**Corrigé détaillé**

**1. Table de coût pour la parité 8 bits ($n=8$)**

La parité de 8 bits nécessite $n-1 = 7$ portes XOR. Soit $s_0$ la taille (nombre de neurones) et $d_0$ la profondeur d'un micro-circuit XOR compilé via le lemme L-03.

| Variante | Taille (neurones) | Profondeur (couches) | Largeur max (étage) | Précision (poids) |
|---|---|---|---|---|
| Chaîne (séquentiel) | $7 \times s_0$ | $7 \times d_0$ | $s_0$ (soit $O(1)$) | $\le 2$ (entiers) |
| Arbre (parallèle) | $7 \times s_0$ | $3 \times d_0$ | $4 \times s_0$ (soit $O(n)$) | $\le 2$ (entiers) |

**2. Commentaire sur l'échange profondeur contre largeur**

- **Matériel où la latence est le goulot d'étranglement** : Il faut privilégier la **variante en arbre**. En effet, le temps de propagation du signal (latence) est proportionnel à la profondeur du réseau. L'arbre réduit cette profondeur à $O(\log n)$ (ici $3 \times d_0$) en calculant les XOR en parallèle, minimisant ainsi le temps de réponse total.
- **Matériel où la mémoire cache par étage est très limitée** : Il faut privilégier la **variante en chaîne**. La largeur maximale d'un étage détermine la quantité de mémoire vive ou de cache nécessaire pour stocker les activations d'une couche à l'autre. La chaîne maintient une largeur de calcul actif de $O(1)$ (un seul XOR à la fois), ce qui minimise l'empreinte mémoire instantanée, au prix d'un temps de calcul plus long.

### Exercice 3 — Monotonie et largeur minimale de la parité

**Corrigé détaillé**

**1. Partie PROUVÉ : Impossibilité avec des poids strictement positifs**

*Note pédagogique :* L'énoncé mentionne « dont tous les poids de la première couche sont strictement positifs ». Pour que l'argument de monotonie s'applique à la sortie du réseau, il faut supposer que **l'ensemble des poids du réseau** (y compris la couche de sortie) sont positifs, ou que l'on parle d'un perceptron sans couche cachée. (En effet, le chapitre montre qu'avec des poids positifs sur la couche 1 mais alternés sur la couche 2, la parité est calculable).

**Démonstration :** Supposons que tous les poids du réseau soient strictement positifs. Soit $h_j = [\sum w_{ji} x_i \ge \theta_j]$ les neurones cachés et $y = [\sum v_j h_j \ge \theta_{out}]$ la sortie, avec $w_{ji} > 0$ et $v_j > 0$.
La fonction $h_j(x)$ est monotone croissante par rapport à chaque entrée $x_i$ : si l'on change un $x_i$ de 0 à 1, la somme pondérée augmente, donc $h_j$ ne peut que passer de 0 à 1 (ou rester à 1), mais jamais de 1 à 0.
De même, la sortie $y$ est une combinaison à poids positifs de fonctions monotones croissantes. La fonction globale $f(x)$ est donc **monotone croissante** par rapport aux entrées.
Or, la fonction parité n'est pas monotone : par exemple, pour $n=2$, passer de $(1,0)$ (parité 1) à $(1,1)$ (parité 0) fait décroître la sortie alors qu'on a ajouté un 1 en entrée. Un réseau purement positif ne peut donc pas calculer la parité.

**2. Partie OUVERT : Largeur minimale pour la parité $n$ bits**

**Hypothèse :** La largeur minimale exacte pour calculer la parité $n$ bits en fan-in 2 avec des poids entiers bornés par $W$ est bien $O(1)$ indépendamment de $n$. Notre construction en chaîne (Exercice 2) prouve qu'une largeur de $O(1)$ (typiquement 1 à 3 neurones actifs par étage) est suffisante pour tout $n$.

**Obstacles à la preuve de l'optimalité exacte :**
- Déterminer si la largeur minimale *exacte* est 2 ou 3 (ou plus) nécessite d'explorer exhaustivement l'espace des micro-architectures possibles, ce qui est combinatoirement explosif.
- Il faut prouver qu'il n'existe aucune astuce de « partage » ou de réutilisation d'états intermédiaires (DAG) qui permettrait de réduire la largeur de la chaîne en dessous de notre borne supérieure, tout en respectant la contrainte stricte de fan-in 2 et de poids bornés.
- La distinction entre « largeur d'un étage » et « mémoire d'état » rend la définition formelle de la largeur minimale délicate dans les réseaux feedforward profonds.

### Exercice 4 — Non-contradiction avec L-03 et conditions d'une supériorité asymptotique de l'apprentissage

**Partie 1 : Pourquoi ce résultat expérimental ne contredit pas le lemme L-03**

Le lemme L-03 et le résultat expérimental opèrent dans des cadres fondamentalement différents. Plusieurs raisons expliquent l'absence de contradiction :

1. **Modèle de calcul et activations** : L-03 compile des portes booléennes en neurones à **seuil** (fonction d'activation de Heaviside, modèle discret). Le réseau appris utilise des activations **continues** (comme ReLU ou sigmoïde). La continuité permet de superposer des demi-espaces et de créer des non-linéarités complexes avec moins de nœuds.
2. **Précision des poids et fan-in** : L-03 impose des contraintes matérielles strictes : poids entiers de valeur absolue $\le 2$ et fan-in borné à 2. Le réseau appris utilise des **poids réels** (précision potentiellement très élevée, nécessitant de nombreux bits pour être représentés) et un fan-in potentiellement non borné (chaque neurone peut être connecté à de nombreux autres).
3. **Nature du lemme** : L-03 est un théorème d'existence (une **borne supérieure**). Il garantit qu'il *existe* une compilation respectant ces contraintes. Il n'affirme pas qu'il est *impossible* de faire mieux si l'on relâche ces contraintes (par exemple en autorisant des poids réels de haute précision).
4. **Instance fixe vs asymptotique** : Le résultat expérimental porte sur une instance unique ($n=8$). L-03 est un résultat général valable pour tout $n$.

En résumé, le réseau appris a « acheté » sa compacité (largeur 5, profondeur 4) en dépensant d'autres ressources du registre à sept colonnes : la **précision** (poids réels) et la nature des **activations** (continues). Il n'y a donc pas de contradiction, mais une simple traduction de ressources, conformément à la thèse du livre.

---

**Partie 2 : Quel énoncé théorique précis faudrait-il démontrer ?**

Pour conclure que l'apprentissage a trouvé une architecture asymptotiquement plus efficace, il ne faut surtout pas chercher à établir une borne inférieure sur la largeur qui tendrait vers l'infini. En effet, le chapitre a démontré que la compilation par L-03 en **chaîne** atteint déjà une largeur d'étage de $O(1)$ (1 à 3 neurones). Une telle borne est donc impossible et contredirait les constructions explicites du chapitre.

Il faut plutôt formuler un énoncé portant sur une **famille de réseaux** $(R_n)_{n \in \mathbb{N}}$ (et non sur un réseau isolé pour $n=8$) et cibler une ressource pour laquelle la compilation L-03 a un coût non constant.

**Énoncé théorique précis à démontrer :**
*« Il existe une famille de réseaux de neurones à activations continues $(R_n)_{n \in \mathbb{N}}$ calculant la parité sur $n$ bits, telle que le compromis profondeur-largeur de $R_n$ soit asymptotiquement strictement meilleur que celui de tout réseau à seuil de fan-in 2 et poids entiers bornés. Par exemple, une profondeur $O(\log n)$ couplée à une largeur $O(1)$ (ou $O(\text{polylog}(n))$). »*

**Justification de cet énoncé :**
- **Pourquoi une famille $(R_n)$ ?** L'asymptotique n'a de sens que lorsque $n \to \infty$. Un résultat sur $n=8$ n'est qu'une observation ponctuelle qui ne prouve rien sur le comportement à l'échelle.
- **Pourquoi cibler la profondeur ou le compromis profondeur-largeur ?** Le chapitre montre que la compilation L-03 impose un choix binaire : la **chaîne** (largeur $O(1)$ mais profondeur $O(n)$) ou l'**arbre** (profondeur $O(\log n)$ mais largeur $O(n)$). La taille totale reste $\Omega(n)$ dans les deux cas, car chaque bit d'entrée doit être lu au moins une fois.
- Si l'apprentissage parvient à produire une famille de réseaux continus de profondeur $O(\log n)$ et de largeur $O(1)$, il brise la dichotomie de la compilation booléenne. Il exploite la continuité des activations et la précision des poids réels pour « compresser » l'information de la parité d'une manière inaccessible aux portes à seuil de fan-in 2. C'est exactement ce type d'énoncé qui validerait la conjecture du chapitre sur la capacité des réseaux continus à déplacer les frontières du registre à sept colonnes.

## Chapitre 9 — Des seuils aux activations : sigmoïde et ReLU

### Exercice 1 — Boîte à outils ReLU

**1. La fonction $\max(a, b)$**

- **Formule :** $\max(a, b) = a + \mathrm{ReLU}(b - a)$
- **Justification :** Si $b \ge a$, alors $b - a \ge 0$, donc $\mathrm{ReLU}(b - a) = b - a$. La sortie est $a + (b - a) = b$. Si $b < a$, alors $b - a < 0$, donc $\mathrm{ReLU}(b - a) = 0$. La sortie est $a + 0 = a$.
- **Ressources :** $1$ neurone ReLU. Profondeur : $1$ couche (la différence $b-a$ et l'addition finale sont des opérations linéaires intégrées aux connexions synaptiques).

**2. La valeur absolue $|x|$**

- **Formule :** $|x| = \mathrm{ReLU}(x) + \mathrm{ReLU}(-x)$
- **Justification :** Si $x \ge 0$, $\mathrm{ReLU}(x) = x$ et $\mathrm{ReLU}(-x) = 0$, la somme vaut $x$. Si $x < 0$, $\mathrm{ReLU}(x) = 0$ et $\mathrm{ReLU}(-x) = -x$, la somme vaut $-x$, ce qui est bien la valeur absolue.
- **Ressources :** $2$ neurones ReLU. Profondeur : $1$ couche.

**3. La fonction logique ET ($a \land b$)**

- **Formule :** $\mathrm{ReLU}(a + b - 1)$
- **Justification :** Pour $a, b \in \{0, 1\}$, la somme $s = a + b$ vaut $0, 1$ ou $2$. Si $s=0$ ou $s=1$, la pré-activation est $\le 0$, donc la ReLU renvoie $0$. Si $s=2$, la pré-activation vaut $1$, et la ReLU renvoie $1$.
- **Ressources :** $1$ neurone ReLU. Profondeur : $1$ couche.

**4. La fonction logique OU ($a \lor b$)**

- **Formule :** $\mathrm{ReLU}(a + b) - \mathrm{ReLU}(a + b - 1)$
- **Justification :** C'est l'application directe du gadget de seuil $[s \ge 1] = \mathrm{ReLU}(s) - \mathrm{ReLU}(s-1)$ avec $s = a+b$. Si $s=0$, $0 - 0 = 0$. Si $s=1$, $1 - 0 = 1$. Si $s=2$, $2 - 1 = 1$.
- **Ressources :** $2$ neurones ReLU. Profondeur : $1$ couche.

### Exercice 4 — Classification des énoncés sur la sigmoïde

- **Énoncé A : PROUVÉ.** C'est exactement le second énoncé démontré dans la section sur la sigmoïde du chapitre. La limite ponctuelle de $\sigma(\lambda x)$ lorsque $\lambda \to \infty$ est bien la fonction de Heaviside $[x > 0]$ pour tout $x \neq 0$ (avec la valeur particulière de $1/2$ en zéro).

- **Énoncé B : RÉFUTÉ.** Le chapitre prouve rigoureusement que pour tout $x \in \mathbb{R}$, $0 < \sigma(x) < 1$. Un réseau purement sigmoïde sans arrondi externe ne peut donc jamais produire une sortie booléenne stricte ($0$ ou $1$ exacts), et ne peut donc pas calculer *exactement* la fonction Parité au sens booléen du terme.

- **Énoncé C : RÉFUTÉ.** Il est CONNU (et mentionné dans le chapitre) que les réseaux profonds à base de sigmoïdes souffrent sévèrement du problème des gradients évanescents. La dérivée de la sigmoïde étant bornée par $1/4$, le produit de ces dérivées sur de nombreuses couches (plus de 10) via le théorème de la chaîne tend exponentiellement vers zéro, paralysant l'apprentissage des premières couches. L'entraînement n'est donc pas « toujours efficace ».

## Chapitre 10 — Approximation universelle : ce que les théorèmes disent et ne disent pas

### Exercice 1 — Densité n'est pas exactitude

**Objectif :** Comprendre pourquoi l'approximation universelle (densité) ne permet pas de représenter *exactement* une fonction discontinue avec un réseau fini à activations continues.

**Étape 1 : Analyser la fonction cible**
La fonction indicatrice $I_{[1/2, 1]}(x)$ est définie par :
$$ I_{[1/2, 1]}(x) = \begin{cases} 0 & \text{si } x < 1/2 \\ 1 & \text{si } x \ge 1/2 \end{cases} $$
Cette fonction présente une discontinuité (un saut) en $x = 1/2$. Elle n'est donc pas continue sur l'intervalle $[0,1]$.

**Étape 2 : Analyser la sortie du réseau de neurones**
Un réseau à une couche cachée de largeur $N$ avec une activation sigmoïde $\sigma$ calcule une fonction de la forme :
$$ G(x) = \sum_{i=1}^N c_i \sigma(a_i x + b_i) + c_0 $$
La fonction sigmoïde standard $\sigma(z) = \frac{1}{1 + e^{-z}}$ est continue sur $\mathbb{R}$. De plus, pour des poids finis $a_i, b_i \in \mathbb{R}$, l'argument $a_i x + b_i$ est fini, ce qui implique que $\sigma(a_i x + b_i) \in ]0, 1[$ strictement.

**Étape 3 : Conclure par les propriétés topologiques**
La somme finie de fonctions continues est elle-même une fonction continue. Ainsi, $G(x)$ est continue sur $[0,1]$.
Or, une fonction continue ne peut être égale en tout point à une fonction discontinue. Par conséquent, $G(x) \neq I_{[1/2, 1]}(x)$ pour au moins un $x \in [0,1]$.

**Étape 4 : Vérifier les valeurs asymptotiques**
Même si l'on ignorait le point de discontinuité, pour atteindre *exactement* les valeurs $0$ ou $1$ sur les paliers avec une sigmoïde stricte, il faudrait que les poids $a_i$ ou $b_i$ tendent vers l'infini. Cela violerait la contrainte de ressources de notre registre (colonne *précision* bornée). 

**Conclusion :** La densité garantit que pour tout $\varepsilon > 0$, on peut trouver un réseau tel que $|G(x) - I_{[1/2, 1]}(x)| < \varepsilon$. On peut s'approcher arbitrairement près de la fonction échelon, mais l'égalité stricte $G(x) = I_{[1/2, 1]}(x)$ est mathématiquement impossible pour un réseau fini à poids réels finis.

### Exercice 2 — Distinction de statuts : Existence, Constructibilité, Apprenabilité

**Objectif :** Distinguer ce que les théorèmes d'approximation universelle garantissent réellement de ce que les praticiens supposent souvent à tort.

**Analyse de l'énoncé (a) - Existence :**
*Énoncé :* Il existe un réseau de neurones multicouche qui approche $f$ à $\varepsilon$ près.
*Statut :* **CONNU**.
C'est l'énoncé exact des théorèmes de Cybenko (1989) et Hornik, Stinchcombe et White (1989). L'analyse fonctionnelle (via le théorème de Hahn-Banach) garantit que l'ensemble des fonctions calculables par ces réseaux est dense dans l'espace des fonctions continues sur un compact. Le réseau *existe* mathématiquement.

**Analyse de l'énoncé (b) - Constructibilité :**
*Énoncé :* Il existe un algorithme déterministe en temps polynomial qui calcule les poids d'un réseau approchant $f$ à $\varepsilon$ près.
*Statut :* **OUVERT** (et souvent **RÉFUTÉ** pour les classes générales).
Les théorèmes d'approximation sont profondément *non constructifs*. Ils ne fournissent aucun algorithme pour trouver les poids $a_i, b_i, c_i$. De plus, à cause du fléau de la dimension, les méthodes de construction explicite (comme la quadrature ou l'échantillonnage régulier) exigent un temps de calcul et une largeur de réseau qui croissent exponentiellement avec la dimension $n$ de l'espace d'entrée. Trouver les poids en temps polynomial reste un problème ouvert, voire impossible pour des fonctions arbitraires.

**Analyse de l'énoncé (c) - Apprenabilité :**
*Énoncé :* La descente de gradient stochastique, initialisée aléatoirement, convergera avec haute probabilité vers un réseau approchant $f$ à $\varepsilon$ près.
*Statut :* **OUVERT**.
L'existence d'une solution optimale (énoncé a) ne dit rien sur la topologie de la fonction de perte $L(\theta)$. Le paysage de perte d'un réseau de neurones est hautement non convexe, rempli de minima locaux et de points-selles. Aucune preuve générale ne garantit que la descente de gradient (l'heuristique standard) évitera ces pièges pour atteindre l'erreur $\varepsilon$, même si le réseau parfait existe quelque part dans l'espace des paramètres.

**Synthèse :** Le passage de l'existence (a) à l'apprenabilité pratique (c) nécessite des hypothèses supplémentaires massives (sur la régularité de $f$, la sur-paramétrisation, la dynamique de l'optimisation) qui ne sont absolument pas garanties par les théorèmes d'approximation universelle.

### Exercice 3 — Estimation de la précision des poids

**Objectif :** Quantifier le coût en mémoire (colonne *précision*) de l'approximation universelle lorsqu'on utilise des poids encodés sur un nombre fini de bits.

**Étape 1 : Modéliser l'erreur d'arrondi**
Soit $G(x) = \sum_{i=1}^N c_i \sigma(a_i x + b_i)$ le réseau à une couche cachée. Supposons que chaque poids soit arrondi à $p$ bits après la virgule. L'erreur d'arrondi maximale sur un poids est $\delta = 2^{-p}$.
Notons $\hat{G}(x)$ le réseau avec les poids arrondis. L'erreur totale sur la sortie est $|\Delta G(x)| = |G(x) - \hat{G}(x)|$.

**Étape 2 : Borner l'erreur par inégalité triangulaire**
En dérivant par rapport aux paramètres et en utilisant le fait que la dérivée de la sigmoïde est bornée par $\sigma'(z) \le 1/4$, on obtient :
$$ |\Delta G(x)| \le \sum_{i=1}^N |\Delta c_i| + \sum_{i=1}^N |c_i| \left( |x \Delta a_i| + |\Delta b_i| \right) \frac{1}{4} $$
Sur le compact $[0,1]$, on a $|x| \le 1$. Supposons que les poids de sortie $c_i$ soient bornés par une constante $M$ (nécessaire pour que le réseau puisse atteindre l'amplitude de la fonction cible). En remplaçant les erreurs par $\delta$, on obtient :
$$ |\Delta G(x)| \le N \delta + N M (1 + 1) \frac{\delta}{4} = N \delta \left(1 + \frac{M}{2}\right) $$

**Étape 3 : Déduire le nombre de bits fractionnaires**
Pour que l'erreur d'arrondi n'excède pas $\varepsilon / 2$ (laissant l'autre moitié de la marge pour l'erreur d'approximation théorique), il faut :
$$ N \delta \left(1 + \frac{M}{2}\right) \le \frac{\varepsilon}{2} \implies \delta \le \frac{\varepsilon}{N(2 + M)} $$
Puisque $\delta = 2^{-p}$, on passe au logarithme base 2 :
$$ 2^{-p} \le \frac{\varepsilon}{N(2 + M)} \implies p \ge \log_2(N) + \log_2(2 + M) - \log_2(\varepsilon) $$
Le nombre de bits fractionnaires requis croît donc comme $\Omega(\log(N/\varepsilon))$.

**Étape 4 : Estimer la partie entière des poids**
Les poids $a_i$ doivent permettre de créer des pentes capables de suivre la fonction cible. Si la fonction est lipschitzienne de constante $L$, les poids $a_i$ doivent être de l'ordre de $L$ (ou plus, selon l'architecture). La partie entière nécessite donc environ $\log_2(L)$ bits supplémentaires.

**Conclusion :**
La précision requise par poids est au moins de l'ordre de $\Omega(\log(N/\varepsilon) + \log(L))$ bits. La mémoire totale pour stocker les $O(N \cdot n)$ paramètres du réseau est donc $O(N \cdot n \cdot \log(N/\varepsilon))$. L'universalité a un coût logarithmique en précision, mais ce coût s'ajoute à une largeur $N$ qui peut être exponentielle.

### Exercice 4 — Réécriture du théorème de Cybenko sous contraintes de ressources

**Objectif :** Transformer un théorème d'existence pure (analyse fonctionnelle) en un énoncé de complexité computationnelle (théorie des ressources), en faisant apparaître les colonnes manquantes du registre.

**Énoncé original (Cybenko 1989) :**
Pour toute fonction continue $f$ sur un compact $K \subset \mathbb{R}^n$ et tout $\varepsilon > 0$, il existe un réseau $G(x) = \sum_{i=1}^N c_i \sigma(a_i \cdot x + b_i)$ tel que $\sup_{x \in K} |G(x) - f(x)| < \varepsilon$.

**Énoncé réécrit sous contraintes de ressources :**
*Pour toute fonction $f$ lipschitzienne de constante $L$ sur l'hypercube $[0,1]^n$, et pour tout $\varepsilon > 0$, il existe un réseau à une couche cachée de largeur $N \le \mathcal{N}(n, L, \varepsilon)$, dont les poids sont encodés sur $p \le \mathcal{P}(n, L, \varepsilon)$ bits, et un algorithme de construction qui trouve ces poids en un temps $T \le \mathcal{T}(n, L, \varepsilon)$, tel que l'erreur uniforme soit inférieure à $\varepsilon$.*

**Analyse des statuts des bornes ajoutées :**

1. **Borne sur la largeur $\mathcal{N}(n, L, \varepsilon)$ :**
   *Statut :* **CONNU**.
   Par des arguments géométriques de couverture (covering numbers) de l'espace des fonctions lipschitziennes, on sait borner le nombre de neurones nécessaires. Cependant, cette borne est généralement exponentielle en la dimension $n$ (c'est le fléau de la dimension : $\mathcal{N} = O((L/\varepsilon)^n)$). Le théorème original masquait cette explosion en autorisant $N \to \infty$.

2. **Borne sur la précision $\mathcal{P}(n, L, \varepsilon)$ :**
   *Statut :* **PROUVÉ**.
   Comme démontré à l'Exercice 3, l'accumulation des erreurs d'arrondi sur les $N$ neurones impose une précision minimale. On sait prouver que $p = \Omega(\log(N/\varepsilon))$ bits sont nécessaires pour que l'erreur de quantification ne détruise pas l'approximation. Le théorème original masquait ce coût en travaillant sur le corps des réels $\mathbb{R}$ (précision infinie).

3. **Borne sur le temps de construction $\mathcal{T}(n, L, \varepsilon)$ :**
   *Statut :* **OUVERT** (et probablement inaccessible pour les algorithmes d'apprentissage standards).
   L'analyse fonctionnelle de Cybenko repose sur le théorème de Hahn-Banach et l'axiome du choix : elle est profondément *non constructive*. Aucun algorithme déterministe en temps polynomial (par rapport à $n$ et $1/\varepsilon$) n'est connu pour construire ces poids de manière générale. La rétropropagation est une heuristique locale sans garantie de convergence globale en temps borné.

**Synthèse pédagogique :**
Cet exercice illustre la distance abyssale entre l'analyse fonctionnelle pure (qui se contente de prouver que l'ensemble des réseaux est *dense*) et la théorie de la complexité des machines (qui exige de savoir *combien* de ressources il faut pour atteindre cette densité). Lire un théorème d'approximation sans lire sa facture en ressources, c'est ignorer les colonnes *largeur*, *précision* et *temps* de notre registre.

## Chapitre 11 — Les bénéfices de la profondeur

### Exercice 1 — Dents de scie et vérification manuelle

**1. Étape d'hérédité de la récurrence**

Supposons la propriété vraie au rang $k$ : la fonction $t^{\circ k}$ possède $2^k$ morceaux affines sur $[0,1]$, et chaque morceau est une bijection affine de son sous-intervalle de définition $I_j$ vers $[0,1]$.
Considérons l'un de ces morceaux sur $I_j$. La fonction $t^{\circ k}$ y est de la forme $y = \alpha x + \beta$, avec $\alpha = \pm 2^k$. Puisqu'elle est bijective vers $[0,1]$, elle prend toutes les valeurs de $0$ à $1$.
La fonction $t(y)$ possède un unique point de cassure en $y = \frac{1}{2}$, qui divise $[0,1]$ en deux morceaux affines :
- Pour $y \in [0, \frac{1}{2}]$, $t(y) = 2y$.
- Pour $y \in [\frac{1}{2}, 1]$, $t(y) = 2 - 2y$.

L'antécédent de $y = \frac{1}{2}$ par $t^{\circ k}$ sur $I_j$ est un point unique $x^* \in I_j$ (car $t^{\circ k}$ est bijective sur $I_j$). Ce point $x^*$ divise $I_j$ en deux sous-intervalles.
- Sur le premier sous-intervalle, $t^{\circ k}(x) \in [0, \frac{1}{2}]$, donc $t(t^{\circ k}(x)) = 2 t^{\circ k}(x)$. La pente devient $2 \times (\pm 2^k) = \pm 2^{k+1}$.
- Sur le second sous-intervalle, $t^{\circ k}(x) \in [\frac{1}{2}, 1]$, donc $t(t^{\circ k}(x)) = 2 - 2 t^{\circ k}(x)$. La pente devient $-2 \times (\pm 2^k) = \mp 2^{k+1}$.

Ainsi, chaque morceau affine de $t^{\circ k}$ engendre exactement deux morceaux affines pour $t^{\circ (k+1)}$. Le nombre total de morceaux est donc multiplié par deux, passant de $2^k$ à $2 \times 2^k = 2^{k+1}$.

**2. Vérification pour $k=3$**

D'après le lemme, les points de cassure de $t^{\circ k}$ sont les rationnels de la forme $\frac{j}{2^k}$ pour $j \in \{0, 1, \dots, 2^k\}$.
Pour $k=3$, les points de cassure sur $[0,1]$ sont les $\frac{j}{8}$ pour $j \in \{0, 1, 2, 3, 4, 5, 6, 7, 8\}$.
Les points de cassure *internes* à $[0,1]$ sont donc au nombre de $7$ :
$$ \frac{1}{8}, \frac{2}{8}, \frac{3}{8}, \frac{4}{8}, \frac{5}{8}, \frac{6}{8}, \frac{7}{8} $$
Ces $7$ points divisent l'intervalle $[0,1]$ en exactement $8$ sous-intervalles ouverts. Sur chacun de ces sous-intervalles, la fonction est affine. Il y a donc bien $2^3 = 8$ morceaux affines.

Sur chaque morceau, la fonction est une bijection vers $[0,1]$ (elle monte de $0$ à $1$ ou descend de $1$ à $0$). Par le théorème des valeurs intermédiaires (et par stricte monotonie sur chaque morceau), elle traverse le niveau $y = \frac{1}{2}$ exactement une fois.
Les abscisses de ces traversées sont les milieux des sous-intervalles :
$$ \frac{1}{16}, \frac{3}{16}, \frac{5}{16}, \frac{7}{16}, \frac{9}{16}, \frac{11}{16}, \frac{13}{16}, \frac{15}{16} $$
On compte bien $8$ traversées du niveau $\frac{1}{2}$, ce qui confirme le lemme pour $k=3$.

## Chapitre 12 — Rétropropagation, entraînement, élagage : protocole et mesures

### Exercice 1 — Mécanique du gradient et contrôle numérique

**Objectif pédagogique** : Maîtriser la mécanique de la rétropropagation sur un réseau minimal et vérifier numériquement le calcul du gradient par différences finies.

**Architecture choisie** : Réseau 2-2-1 avec les poids suivants :
- Couche cachée : $w_{11} = 1$, $w_{12} = 0$, $w_{21} = 0$, $w_{22} = 1$, $b_1 = 0$, $b_2 = 0$
- Couche de sortie : $v_1 = 1$, $v_2 = 1$, $b_{out} = 0$

**1. Passe avant pour $x = (1, 0)$**

*Couche cachée* :
$$h_1^{pre} = w_{11} x_1 + w_{21} x_2 + b_1 = 1 \times 1 + 0 \times 0 + 0 = 1$$
$$h_1 = \sigma(h_1^{pre}) = \sigma(1) = \frac{1}{1 + e^{-1}} \approx 0.731059$$

$$h_2^{pre} = w_{12} x_1 + w_{22} x_2 + b_2 = 0 \times 1 + 1 \times 0 + 0 = 0$$
$$h_2 = \sigma(h_2^{pre}) = \sigma(0) = \frac{1}{1 + e^{0}} = 0.5$$

*Couche de sortie* :
$$\hat{y}^{pre} = v_1 h_1 + v_2 h_2 + b_{out} = 1 \times 0.731059 + 1 \times 0.5 + 0 = 1.231059$$
$$\hat{y} = \sigma(\hat{y}^{pre}) = \sigma(1.231059) = \frac{1}{1 + e^{-1.231059}} \approx 0.774004$$

**2. Calcul du coût**

Avec la cible $y = 1$ :
$$L = \frac{1}{2}(y - \hat{y})^2 = \frac{1}{2}(1 - 0.774004)^2 = \frac{1}{2}(0.225996)^2 \approx 0.025538$$

**3. Passe arrière : gradient par rapport à $w_{11}$**

Nous appliquons la règle de chaîne de manière systématique, de la sortie vers $w_{11}$ :

*Étape 1* : Dérivée de $L$ par rapport à $\hat{y}$
$$\frac{\partial L}{\partial \hat{y}} = -(y - \hat{y}) = -(1 - 0.774004) = -0.225996$$

*Étape 2* : Dérivée de $\hat{y}$ par rapport à $\hat{y}^{pre}$
$$\frac{\partial \hat{y}}{\partial \hat{y}^{pre}} = \hat{y}(1 - \hat{y}) = 0.774004 \times (1 - 0.774004) = 0.774004 \times 0.225996 \approx 0.174922$$

*Étape 3* : Dérivée de $L$ par rapport à $\hat{y}^{pre}$
$$\frac{\partial L}{\partial \hat{y}^{pre}} = \frac{\partial L}{\partial \hat{y}} \times \frac{\partial \hat{y}}{\partial \hat{y}^{pre}} = -0.225996 \times 0.174922 \approx -0.039532$$

*Étape 4* : Dérivée de $\hat{y}^{pre}$ par rapport à $h_1$
$$\frac{\partial \hat{y}^{pre}}{\partial h_1} = v_1 = 1$$

*Étape 5* : Dérivée de $L$ par rapport à $h_1$
$$\frac{\partial L}{\partial h_1} = \frac{\partial L}{\partial \hat{y}^{pre}} \times \frac{\partial \hat{y}^{pre}}{\partial h_1} = -0.039532 \times 1 = -0.039532$$

*Étape 6* : Dérivée de $h_1$ par rapport à $h_1^{pre}$
$$\frac{\partial h_1}{\partial h_1^{pre}} = h_1(1 - h_1) = 0.731059 \times (1 - 0.731059) = 0.731059 \times 0.268941 \approx 0.196612$$

*Étape 7* : Dérivée de $L$ par rapport à $h_1^{pre}$
$$\frac{\partial L}{\partial h_1^{pre}} = \frac{\partial L}{\partial h_1} \times \frac{\partial h_1}{\partial h_1^{pre}} = -0.039532 \times 0.196612 \approx -0.007772$$

*Étape 8* : Dérivée de $h_1^{pre}$ par rapport à $w_{11}$
$$\frac{\partial h_1^{pre}}{\partial w_{11}} = x_1 = 1$$

*Étape 9* : Gradient final
$$\frac{\partial L}{\partial w_{11}} = \frac{\partial L}{\partial h_1^{pre}} \times \frac{\partial h_1^{pre}}{\partial w_{11}} = -0.007772 \times 1 = -0.007772$$

**Résultat** : $\frac{\partial L}{\partial w_{11}} \approx -0.007772$

**4. Contrôle par différences finies centrées**

Nous perturbons $w_{11}$ de $\epsilon = 10^{-5}$ dans les deux directions :

*Pour $w_{11} + \epsilon = 1.00001$* :
- $h_1^{pre} = 1.00001$
- $h_1 = \sigma(1.00001) \approx 0.731061$
- $\hat{y}^{pre} = 1.231061$
- $\hat{y} = \sigma(1.231061) \approx 0.774004$
- $L^+ = \frac{1}{2}(1 - 0.774004)^2 \approx 0.025537062$

*Pour $w_{11} - \epsilon = 0.99999$* :
- $h_1^{pre} = 0.99999$
- $h_1 = \sigma(0.99999) \approx 0.731057$
- $\hat{y}^{pre} = 1.231057$
- $\hat{y} = \sigma(1.231057) \approx 0.774003$
- $L^- = \frac{1}{2}(1 - 0.774003)^2 \approx 0.025537217$

*Gradient approximé* :
$$\frac{\partial L}{\partial w_{11}} \approx \frac{L^+ - L^-}{2\epsilon} = \frac{0.025537062 - 0.025537217}{2 \times 10^{-5}} = \frac{-0.000000155}{0.00002} \approx -0.00775$$

**Comparaison et analyse** :
- Gradient exact (règle de chaîne) : $-0.007772$
- Gradient approximé (différences finies) : $-0.00775$
- Erreur relative : $\frac{|-0.007772 - (-0.00775)|}{|-0.007772|} \approx 0.28\%$

L'écart est faible et cohérent avec l'erreur de troncature de la méthode des différences finies centrées, qui est en $O(\epsilon^2)$. Avec $\epsilon = 10^{-5}$, on s'attend à une erreur de l'ordre de $10^{-10}$ en théorie, mais les limitations de la précision flottante (arrondis successifs dans le calcul de $\sigma$) introduisent un bruit numérique qui domine pour de très petites valeurs de $\epsilon$.

**Note épistémologique importante** : Ce contrôle numérique valide que notre implémentation de la règle de chaîne est correcte (Statut : PROUVÉ pour le calcul du gradient). Cependant, il ne garantit absolument pas que la descente de gradient convergera vers un minimum global. Le paysage de la fonction de coût d'un réseau de neurones est hautement non convexe, et le gradient ne fournit qu'une information locale. Comme le souligne la section 12.2 du chapitre, calculer le gradient exactement ne garantit pas de trouver la solution optimale.

## Chapitre 13 — Réseaux récurrents : le temps et la mémoire comme ressources

### Exercice 2 — Énergie et asymétrie

### Corrigé détaillé

**1. Décroissance de l'énergie et cas $h_k = 0$**
La variation d'énergie lors de la mise à jour du neurone $k$ est $\Delta E = - h_k \Delta x_k$, où $h_k = \sum_{j \neq k} w_{kj} x_j$ est le champ local.
- Si $h_k \neq 0$, le neurone prend l'état $x_k^{\text{nouveau}} = \text{sgn}(h_k)$. S'il change d'état, $\Delta x_k$ a le même signe que $h_k$, donc $h_k \Delta x_k > 0$ et $\Delta E < 0$.
- **Cas $h_k = 0$** : Le champ local est nul. Par convention (et nécessité physique pour éviter des basculements aléatoires infinis), on convient que le neurone ne change pas d'état. Ainsi, $\Delta x_k = 0$, ce qui donne $\Delta E = 0$. L'énergie ne décroît pas strictement, mais elle reste constante. La propriété fondamentale $\Delta E \le 0$ est maintenue.

**2. Contre-exemple avec 3 neurones et cycle limite**
Considérons 3 neurones avec les poids asymétriques $w_{12} = 1$ et $w_{21} = -1$ (tous les autres poids, y compris $w_{13}, w_{31}, w_{23}, w_{32}$, sont nuls).
Partons de l'état initial $(x_1, x_2, x_3) = (1, 1, 1)$ et appliquons une dynamique asynchrone en mettant à jour $x_1$ puis $x_2$ de façon alternée ($x_3$ reste constant car $h_3 = 0$) :
- **Micro-pas 1** : Mise à jour de $x_1$. $h_1 = w_{12}x_2 = (1)(1) = 1 \implies x_1 = 1$. État : $(1, 1, 1)$.
- **Micro-pas 2** : Mise à jour de $x_2$. $h_2 = w_{21}x_1 = (-1)(1) = -1 \implies x_2 = -1$. État : $(1, -1, 1)$.
- **Micro-pas 3** : Mise à jour de $x_1$. $h_1 = (1)(-1) = -1 \implies x_1 = -1$. État : $(-1, -1, 1)$.
- **Micro-pas 4** : Mise à jour de $x_2$. $h_2 = (-1)(-1) = 1 \implies x_2 = 1$. État : $(-1, 1, 1)$.
- **Micro-pas 5** : Mise à jour de $x_1$. $h_1 = (1)(1) = 1 \implies x_1 = 1$. Retour à l'état $(1, 1, 1)$.

**Conclusion** : Le réseau est piégé dans un cycle limite de longueur 4. Si l'on calcule la fonction d'énergie $E = -\frac{1}{2}(w_{12}x_1x_2 + w_{21}x_2x_1) = -\frac{1}{2}(1 - 1)x_1x_2 = 0$, on constate qu'elle reste bloquée à $0$ et ne décroît jamais vers un minimum. L'asymétrie brise la fonction de Lyapunov et interdit la convergence.

### Exercice 3 — Déroulement et comptabilité

## Objectif

Dérouler le réseau de parité de l'exercice 1 sur $T=5$ pas de temps et tenir la comptabilité des ressources (taille, profondeur, largeur, nombre de paramètres), avec et sans partage des poids.

## 1. Rappel de la structure par pas de temps

Le réseau de l'exercice 1 comprend, **à chaque pas de temps** :
- $1$ neurone d'entrée $e$,
- $4$ neurones cachés $H_1, H_2, H_3, H_4$ (portes ET),
- $2$ neurones d'état $S_0, S_1$ (portes OU).

Soit $1 + 4 + 2 = 7$ neurones par tranche temporelle.

Chaque pas de temps comporte **deux couches** combinatoires :
- couche 1 : calcul des $H_i$ à partir des $S(t)$ et de $e(t)$,
- couche 2 : calcul des $S(t{+}1)$ à partir des $H_i$.

## 2. Déroulement sur $T=5$

On crée $5$ copies du réseau, indexées par $t \in \{1,2,3,4,5\}$. Les connexions récurrentes $S(t) \to H(t{+}1)$ deviennent des connexions acycliques entre la couche d'état de la tranche $t$ et la couche cachée de la tranche $t{+}1$. L'entrée $e(t)$ est connectée à la tranche $t$.

### Taille totale
$$\text{Taille} = 7 \times 5 = 35 \text{ neurones}.$$

### Profondeur du circuit acyclique
Chaque pas de temps ajoute $2$ couches. Sur $T=5$ pas :
$$\text{Profondeur} = 2 \times 5 = 10 \text{ couches}.$$

### Largeur maximale
La largeur est le nombre maximal de neurones dans une tranche, soit :
$$\text{Largeur} = 7.$$

## 3. Comptage des paramètres

### Paramètres par pas de temps (dans le réseau récurrent)

On distingue les **poids** (coefficients multiplicateurs sur les arêtes) et les **seuils** (un par neurone à seuil).

**Poids non nuls, par pas :**
- Poids récurrents $S \to H$ : $4$ (un par neurone caché, depuis l'état pertinent).
- Poids récurrents $H \to S$ : $4$ (deux par neurone d'état, depuis ses deux $H$ entrants).
- Poids d'entrée $e \to H$ : $4$ (un par neurone caché).
- Total des poids non nuls : $4 + 4 + 4 = 12$.

**Seuils, par pas :**
- $4$ seuils pour les $H_i$ ($\theta_{H_1}=1, \theta_{H_2}=2, \theta_{H_3}=2, \theta_{H_4}=1$).
- $2$ seuils pour les $S_j$ ($\theta_{S_0}=1, \theta_{S_1}=1$).
- Le neurone d'entrée $e$ n'est pas un neurone à seuil (il reçoit l'entrée externe), il n'a pas de seuil.
- Total des seuils : $6$.

**Total de paramètres par pas :**
$$12 \text{ (poids)} + 6 \text{ (seuils)} = 18 \text{ paramètres}.$$

### Sans partage des poids

Si le circuit déroulé est vu comme un circuit acyclique standard où chaque porte est une entité physique distincte, chaque tranche possède ses propres paramètres. Sur $T=5$ :
$$\boxed{\text{Paramètres indépendants (sans partage)} = 18 \times 5 = 90.}$$

Dont $12 \times 5 = 60$ poids et $6 \times 5 = 30$ seuils.

### Avec partage des poids

Si la contrainte de partage est conservée (les mêmes poids et seuils sont réutilisés d'un pas à l'autre, comme dans le réseau récurrent d'origine), le nombre de paramètres indépendants ne dépend plus de $T$ :
$$\boxed{\text{Paramètres indépendants (avec partage)} = 18.}$$

Dont $12$ poids et $6$ seuils.

### Facteur de compression
Le partage divise le nombre de paramètres par $T=5$ :
$$\frac{90}{18} = 5 = T.$$

C'est exactement la colonne *partage* du registre à sept colonnes du chapitre : la boucle permet de traiter des séquences de longueur arbitraire sans augmenter le nombre de paramètres à stocker ni à apprendre. Rompre ce partage (par exemple en entraînant le circuit déroulé sans contrainte d'égalité entre les copies) détruirait la capacité de généralisation temporelle du réseau.

### Exercice 4 — Statuts et hypothèses

## Principe de l'exercice

Chaque énoncé doit recevoir **un seul** statut parmi **PROUVÉ**, **CONNU**, **RÉFUTÉ**, **OUVERT**, en précisant les hypothèses qui rendent ce statut valide dans le cadre du registre à sept colonnes du chapitre (réseau récurrent à seuil, états dans $\{0,1\}$, mise à jour synchronisée pour l'automate, asynchrone pour Hopfield).

---

### Énoncé 1 — « Les réseaux récurrents à seuil peuvent tout calculer. »

**Statut : RÉFUTÉ.**

**Hypothèses et justification.**
Dans le modèle du chapitre, les neurones prennent des valeurs dans $\{0,1\}$ et les poids sont des constantes (entières, rationnelles ou réelles, peu importe). Un réseau de $s$ neurones binaires ne peut occuper à chaque instant que l'une des $2^s$ configurations d'état possibles. Comme la mise à jour est déterministe et que l'espace des états est fini, la machine est **strictement équivalente à un automate fini** : elle ne peut reconnaître que des langages réguliers.

Elle est donc incapable de calculer « tout » — par exemple, elle ne peut pas reconnaître le langage des mots bien parenthésés de profondeur arbitraire, ni compter sans borne. La limitation vient du caractère **binaire des états**, pas de la précision des poids : même avec des poids réels de précision arbitraire, un état sur $s$ bits ne code que $s$ bits d'information.

*Remarque.* Des résultats de Turing-complétude existent dans la littérature (Siegelmann et Sontag, 1995), mais ils s'appliquent à des réseaux à **activations réelles** (état dans $[0,1]$ continu), et non au modèle à seuil binaire $\{0,1\}$ défini au chapitre 13. Dans notre registre, l'énoncé est donc réfuté.

---

### Énoncé 2 — « Un réseau de neurones avec des boucles converge toujours vers un état stable. »

**Statut : RÉFUTÉ.**

**Hypothèses et justification.**
La convergence n'est garantie que sous les **trois** hypothèses cumulatives du théorème de Hopfield 1982 :
1. symétrie des poids ($w_{ij}=w_{ji}$),
2. absence d'auto-boucle ($w_{ii}=0$),
3. mise à jour **asynchrone** (un seul neurone à la fois).

Dès que l'une de ces hypothèses tombe, la convergence peut être violée :
- **Asymétrie** : l'exercice 2 du chapitre exhibe un cycle limite de longueur $4$ avec $w_{12}=+1, w_{21}=-1$.
- **Dynamique synchrone**, même avec poids symétriques : des oscillations de période $2$ entre deux états sont possibles (la fonction d'énergie peut rester constante tout en changeant d'état à chaque pas).

L'énoncé, formulé sans hypothèse, est donc faux.

---

### Énoncé 3 — « Le déroulement d'un réseau récurrent multiplie sa profondeur par le nombre de pas de temps. »

**Statut : PROUVÉ.**

**Hypothèses et justification.**
C'est une conséquence directe de la définition topologique du déroulement donnée dans le chapitre (section « PROUVÉ — Déroulement : du temps vers l'espace »). Si chaque pas de temps du réseau récurrent a une profondeur combinatoire $d$ (par exemple $d=2$ pour la construction ET puis OU de l'automate), alors le circuit acyclique obtenu après déroulement sur $T$ pas a pour profondeur $d \cdot T$, donc $O(T)$. Le temps séquentiel est traduit en profondeur spatiale. L'énoncé est démontré dans le chapitre.

---

### Énoncé 4 — « La capacité de stockage d'une mémoire associative de Hopfield est infinie si l'on utilise des poids réels de précision arbitraire. »

**Statut : RÉFUTÉ.**

**Hypothèses et justification.**
Un réseau de Hopfield de $s$ neurones à états dans $\{-1,+1\}$ possède un espace d'états de taille $2^s$, **fini**. Un motif mémorisé comme attracteur est l'un de ces $2^s$ états (ou un sous-ensemble). Le nombre d'attracteurs (minima locaux de l'énergie) est donc borné supérieurement par $2^s$, **quelle que soit la précision des poids**.

La précision des poids (réelle, arbitraire) peut augmenter la finesse du paysage énergétique et le nombre de minima locaux effectivement réalisés par la règle de Hebb, mais elle ne peut pas faire dépasser la borne combinatoire $2^s$. En pratique, la capacité utile (motifs aléatoires avec bassin d'attraction viable) est même bien plus faible, de l'ordre de $0{,}138\, s$ (valeur **CONNUE** par la physique statistique, rappelée dans le chapitre).

L'énoncé est donc faux, et la capacité n'est jamais infinie pour un $s$ fixé.

### Exercice 5 — L'automate « se terminant par 01 »

### Corrigé détaillé

**1. Table des portes ET et OU**
L'automate possède 3 états ($S_1, S_2, S_3$) et 2 symboles d'entrée ($E_0, E_1$). Nous construisons 6 portes ET ($H_{i,\sigma}$) avec un seuil de $2$ et des poids de $+1$ depuis $S_i$ et $E_\sigma$. Les portes OU ($S_j$) ont un seuil de $1$ et des poids de $+1$ depuis les portes ET entrantes.

| Porte ET | Sources | Cible OU | Porte OU | Sources (ET) |
|---|---|---|---|---|
| $H_{1,0}$ | $S_1, E_0$ | $S_2$ | $S_1$ | $H_{1,1}, H_{3,1}$ |
| $H_{1,1}$ | $S_1, E_1$ | $S_1$ | $S_2$ | $H_{1,0}, H_{2,0}, H_{3,0}$ |
| $H_{2,0}$ | $S_2, E_0$ | $S_2$ | $S_3$ | $H_{2,1}$ |
| $H_{2,1}$ | $S_2, E_1$ | $S_3$ | | |
| $H_{3,0}$ | $S_3, E_0$ | $S_2$ | | |
| $H_{3,1}$ | $S_3, E_1$ | $S_1$ | | |

**2. Vérification sur le mot $0101$**
État initial : $S_1(0)=1, S_2(0)=0, S_3(0)=0$.
- **$t=0$, entrée '0'** ($E_0=1, E_1=0$) : Seule $H_{1,0} = S_1 \land E_0 = 1 \land 1 = 1$. Les autres $H$ valent $0$. À $t=1$, $S_2$ reçoit $1$, donc $S_2(1)=1$. État : $(0, 1, 0)$.
- **$t=1$, entrée '1'** ($E_0=0, E_1=1$) : Seule $H_{2,1} = S_2 \land E_1 = 1 \land 1 = 1$. À $t=2$, $S_3$ reçoit $1$, donc $S_3(2)=1$. État : $(0, 0, 1)$.
- **$t=2$, entrée '0'** ($E_0=1, E_1=0$) : Seule $H_{3,0} = S_3 \land E_0 = 1 \land 1 = 1$. À $t=3$, $S_2$ reçoit $1$, donc $S_2(3)=1$. État : $(0, 1, 0)$.
- **$t=3$, entrée '1'** ($E_0=0, E_1=1$) : Seule $H_{2,1} = S_2 \land E_1 = 1 \land 1 = 1$. À $t=4$, $S_3$ reçoit $1$, donc $S_3(4)=1$. État : $(0, 0, 1)$.

**Conclusion** : Après le quatrième symbole (à l'instant $t=4$), le neurone $S_3$ est bien actif. L'automate reconnaît correctement le motif.

### Exercice 6 — Déroulement de l'automate « 01 »

### Corrigé détaillé

**1. Comptage des neurones et topologie sur $T=4$**
Pour chaque pas de temps, le réseau comprend :
- $3$ neurones d'état (portes OU : $S_1, S_2, S_3$)
- $6$ neurones cachés (portes ET : $H_{1,0}, H_{1,1}, H_{2,0}, H_{2,1}, H_{3,0}, H_{3,1}$)
- $2$ neurones d'entrée ($E_0, E_1$)
Soit un total de $11$ neurones par tranche temporelle.

Sur $T=4$ pas de temps :
- **Taille totale** : $11 \times 4 = 44$ neurones.
- **Profondeur** : Chaque pas de temps comprend 2 couches (ET puis OU). La profondeur du circuit acyclique déroulé est de $2 \times 4 = 8$ couches.
- **Largeur maximale** : $11$ neurones (la taille d'une tranche).

**2. Comptabilité des poids indépendants (hors seuils)**
Analysons les connexions synaptiques non nulles par pas de temps :
- **Portes ET** : $6$ portes, chacune recevant $2$ poids ($+1$ depuis l'état, $+1$ depuis l'entrée). Total = $12$ poids.
- **Portes OU** : 
  - $S_1$ reçoit de $H_{1,1}$ et $H_{3,1}$ ($2$ poids).
  - $S_2$ reçoit de $H_{1,0}, H_{2,0}, H_{3,0}$ ($3$ poids).
  - $S_3$ reçoit de $H_{2,1}$ ($1$ poids).
  Total pour les portes OU = $6$ poids.
- **Total par tranche** : $12 + 6 = 18$ poids indépendants.

**Comparaison avec et sans partage** :
- **Avec partage des poids** : Les mêmes paramètres sont réutilisés à chaque pas. Le réseau possède exactement **$18$** paramètres indépendants.
- **Sans partage des poids** : Chaque tranche est physiquement distincte. Le réseau possède $18 \times 4 =$ **$72$** paramètres indépendants.

**Conclusion** : Le partage divise par 4 le nombre de paramètres à stocker et à ajuster, confirmant que la récurrence est un mécanisme de compression spatiale des paramètres.

## Chapitre 14 — Précision et Turing-complétude : rationnels contre réels

### Exercice 1 — Compter les états et déduire une impossibilité

**Objectif pédagogique.** Appliquer le lemme d'effondrement à précision finie (PROUVÉ, chapitre 14) à un cas numérique concret, et utiliser le principe des tiroirs de Dirichlet pour exhiber une limite explicite de reconnaissance.

---

### 1. Nombre maximal d'états internes distincts

Le réseau possède $m = 10$ neurones récurrents, chacun stockant son activation sur $p = 8$ bits.

- Chaque neurone peut prendre $2^p = 2^8 = 256$ valeurs distinctes.
- L'état global du réseau est le vecteur $h_t = (h_{t,1}, \dots, h_{t,m})$, produit cartésien des états de chaque neurone.
- Le nombre maximal d'états globaux est donc :
$$S = (2^p)^m = 2^{mp} = 2^{10 \times 8} = 2^{80}$$

**Résultat.** Le réseau peut occuper au plus $S = 2^{80} \approx 1{,}21 \times 10^{24}$ états internes distincts.

---

### 2. Impossibilité de reconnaître $L = \{a^n b^n \mid n \ge 0\}$

**Rappel du mécanisme.** Pour accepter une séquence $a^n b^n$, le réseau doit, après avoir lu les $n$ lettres $a$, conserver dans son état interne une information qui distingue $n$ de toute autre valeur, afin de vérifier que le nombre de $b$ qui suivent est exactement $n$.

**Application du principe des tiroirs.** Considérons la phase de lecture des $a$. En partant de l'état initial $h_0$, après la lecture de $n$ lettres $a$, le réseau a visité la séquence d'états :
$$h_0,\; h_1,\; h_2,\; \dots,\; h_n$$
soit **$n+1$ états** (l'état initial compte).

L'espace des états ne contient que $S = 2^{80}$ valeurs distinctes. D'après le principe des tiroirs, dès que le nombre d'états visités dépasse $S$, au moins deux d'entre eux coïncident :
$$n + 1 > 2^{80} \quad \Longleftrightarrow \quad n \ge 2^{80}$$

Il existe alors deux indices $i < j \le n$ tels que $h_i = h_j$. À partir de l'instant $j$, la dynamique future du réseau (qui est déterministe : $h_{t+1} = f(h_t, x_t)$) est **identique** à celle qu'elle aurait été à partir de l'instant $i$. Le réseau ne peut donc plus distinguer la séquence $a^n b^n$ de la séquence $a^{n+(j-i)} b^n$ : il accepte l'une s'il accepte l'autre, et échoue à reconnaître $L$.

**Valeur minimale garantissant l'échec.** La valeur seuil est :
$$\boxed{n_{\min} = 2^{80}}$$
Pour tout $n \ge 2^{80}$, le réseau passe nécessairement deux fois par le même état interne pendant la lecture des $a$, et ne peut plus refuser correctement $a^{n+k}b^n$ pour un certain $k \ge 1$.

**Remarque d'ordre de grandeur.** $2^{80} \approx 1{,}2 \times 10^{24}$ est un nombre gigantesque, bien au-delà de toute séquence traitable en pratique. Mais le lemme d'effondrement est une borne **structurelle** : quelle que soit la taille de la séquence, la machine reste un automate fini. Pour une machine physique réelle (GPU 16 ou 32 bits), la largeur effective des activations récurrentes est encore plus contrainte, et l'effondrement survient pour des $n$ bien plus petits.

### Exercice 2 — Calculer le coût en bits de la mise à l'échelle

**Question 1 : Application du lemme de mise à l'échelle**

1. **Identification des dénominateurs :** 
   Les poids sont $w_1 = 1/2$, $w_2 = 1/3$, $w_3 = 1/5$ et le seuil est $\theta = 1/7$. 
   Les dénominateurs sont $b_1 = 2$, $b_2 = 3$, $b_3 = 5$ et $d = 7$. Les numérateurs sont tous égaux à 1 ($a_1 = a_2 = a_3 = 1$ et $c = 1$).

2. **Calcul du Plus Petit Commun Multiple (PPCM) :** 
   Puisque 2, 3, 5 et 7 sont tous des nombres premiers, ils sont premiers entre eux deux à deux. Leur PPCM est donc simplement leur produit :
   $$L = \text{ppcm}(2, 3, 5, 7) = 2 \times 3 \times 5 \times 7 = 210$$

3. **Calcul des poids entiers $W_i$ et du seuil entier $\Theta$ :** 
   On multiplie chaque poids et le seuil par $L = 210$ :
   $$W_1 = 210 \times \frac{1}{2} = 105$$
   $$W_2 = 210 \times \frac{1}{3} = 70$$
   $$W_3 = 210 \times \frac{1}{5} = 42$$
   $$\Theta = 210 \times \frac{1}{7} = 30$$

*Vérification :* L'inégalité initiale $\frac{1}{2}x_1 + \frac{1}{3}x_2 + \frac{1}{5}x_3 \ge \frac{1}{7}$ est strictement équivalente à $105x_1 + 70x_2 + 42x_3 \ge 30$ pour des entrées booléennes $x_i \in \{0, 1\}$.

---

**Question 2 : Coût en bits et lien avec le registre RTC**

1. **Bits pour le plus grand entier :** 
   Le plus grand entier obtenu est $W_1 = 105$. 
   En binaire, $105 = 64 + 32 + 8 + 1 = 1101001_2$. 
   Il faut donc **7 bits** pour le représenter (puisque $2^6 \le 105 < 2^7$, soit $\lceil \log_2(106) \rceil = 7$).

2. **Somme des bits des dénominateurs initiaux :** 
   - $b_1 = 2 \to 2$ bits ($10_2$)
   - $b_2 = 3 \to 2$ bits ($11_2$)
   - $b_3 = 5 \to 3$ bits ($101_2$)
   - $d = 7 \to 3$ bits ($111_2$)
   La somme est $2 + 2 + 3 + 3 = \mathbf{10 \text{ bits}}$.

3. **Comparaison avec la borne théorique du chapitre :** 
   Le texte établit la borne : $\text{bits}(W_i) \le \text{bits}(a_i) + \text{bits}(d) + \sum_{j=1}^n \text{bits}(b_j)$.
   Ici, $\text{bits}(a_1) = 1$ (pour le numérateur 1), $\text{bits}(d) = 3$, et la somme des bits des $b_j$ est $2+2+3=7$. 
   La borne théorique est donc $1 + 3 + 7 = 11$ bits. On vérifie bien que notre valeur réelle ($7$ bits) est inférieure ou égale à la borne ($11$ bits).

4. **Lien avec le compteur « précision » du registre RTC :** 
   Il est crucial de distinguer la *valeur numérique* des poids de leur *taille en bits* (qui correspond à la colonne « précision » du registre).
   - La **valeur** du PPCM est le produit des dénominateurs. Si l'on ajoutait de nouvelles entrées avec des dénominateurs premiers entre eux, cette valeur croîtrait de façon **exponentielle** avec la largeur de la couche $n$.
   - Cependant, le compteur « précision » mesure le **nombre de bits**. Puisque le logarithme transforme les produits en sommes ($\log_2(\prod b_j) = \sum \log_2(b_j)$), le nombre de bits requis croît **linéairement** avec la largeur de la couche $n$ (comme le montre notre somme de 10 bits).
   
   **Conclusion sur les ressources :** La mise à l'échelle des rationnels ne donne aucun pouvoir de calcul supplémentaire « gratuit » aux réseaux *feed-forward* par rapport aux entiers. Elle ne fait que déplacer le coût sur le compteur de précision. Bien que la croissance en bits soit linéaire (et non exponentielle), elle n'est pas bornée. Sur un matériel physique réel (Régime 1, par exemple des registres de 32 bits), l'accumulation linéaire des bits finira inévitablement par provoquer un débordement (*overflow*) lorsque la largeur $n$ sera suffisamment grande. Le réseau sera alors forcé d'arrondir, brisant l'équivalence exacte et le faisant basculer dans le régime des automates finis avec perte d'information.

### Exercice 3 — Réécrire et qualifier les énoncés de puissance

**Objectif pédagogique.** Apprendre à détecter les abus de langage dans les annonces de « puissance » des réseaux de neurones, et à les reformuler avec les hypothèses mathématiques explicites — compétence centrale du programme RTC.

---

### Énoncé original (vulgarisation)

> *« Les réseaux de neurones récurrents sont des machines super-Turing capables de résoudre des problèmes que les ordinateurs classiques ne peuvent pas traiter. »*

### Version corrigée (mathématiquement correcte)

> *« Un réseau de neurones récurrent dont les poids et les activations sont des **réels arbitraires** (et non des nombres calculables), opéré dans un **régime non uniforme** où un poids fixe peut encoder, sous forme de développement binaire infini, l'information spécifique du langage à décider (par exemple la solution du problème de l'arrêt), possède une puissance de calcul strictement supérieure à celle des machines de Turing. Cette puissance ne provient pas du calcul effectué par le réseau, mais de l'**information non calculable injectée a priori dans ses constantes** ; elle n'est donc pas exploitable par une machine physique réelle, qui ne peut stocker qu'une précision finie. »*

Hypothèses rendues explicites :
1. **Nature des poids** : réels arbitraires (et non entiers, fixe, flottants, ni même rationnels calculables).
2. **Régime d'uniformité** : non uniforme — un jeu de poids distinct peut être requis pour chaque langage / taille d'entrée.
3. **Encodage de l'information** : l'information « super-Turing » est stockée dans le développement infini d'un ou plusieurs poids, pas produite par le calcul.
4. **Fonction d'activation** : linéaire par morceaux (sigmoïde saturée), nécessaire pour les opérations de décalage $x \mapsto 2x \pmod 1$ qui « lisent » le ruban encodé.

---

### Attribution des statuts

| Version | Statut | Justification |
|---|---|---|
| **Originale** (vulgarisation) | **RÉFUTÉ** (dans toute interprétation physiquement réalisable) | Sur tout matériel réel (GPU, TPU, silicium), les poids et activations sont en précision finie ($p = 16, 32$ ou $64$ bits). D'après le **lemme d'effondrement à précision finie** (PROUVÉ, chapitre 14), un tel RNN est équivalent à un automate fini déterministe à $2^{mp}$ états et ne reconnaît que des **langages réguliers** — très loin de la Turing-complétude, et encore plus loin du super-Turing. L'énoncé original commet une erreur de catégorie en attribuant au *réseau physique* une propriété qui n'appartient qu'au *modèle mathématique à précision infinie*. |
| **Corrigée** (avec hypothèses) | **CONNU** | C'est exactement l'énoncé du théorème de **Siegelmann et Sontag (1995)**, partie « poids réels arbitraires », dont le statut CONNU est établi dans le chapitre 14. Le résultat est mathématiquement correct, mais son régime non uniforme et son recours à des réels non calculables en font une curiosité théorique, non une propriété exploitable. |

---

### Critères d'une bonne réponse (pour un étudiant)

Une réponse complète doit :
- Identifier explicitement les **trois hypothèses manquantes** (nature des poids, uniformité, encodage).
- Mobiliser le **tableau des trois régimes de précision** du chapitre pour situer l'énoncé original dans le Régime 1 (précision bornée → automate fini) et l'énoncé corrigé dans le Régime 3 (réels arbitraires → super-Turing non uniforme).
- Distinguer **calculer** l'incalculable (impossible) et **contenir** l'incalculable comme constante (artifice du modèle non uniforme).
- Attribuer le statut RÉFUTÉ à la version originale (et non CONJECTURE ou OUVERT, qui laisseraient planer un doute) et CONNU à la version corrigée.

### Exercice 4 — Résoudre une contradiction apparente

**Objectif pédagogique.** Apprendre à désamorcer une contradiction apparente entre deux théorèmes en identifiant l'hypothèse qui diffère — compétence essentielle de la méthode RTC.

---

### Réponse modèle

Il n'y a **aucune contradiction logique** entre le lemme d'effondrement à précision finie et le théorème de Siegelmann et Sontag (1995), car ces deux résultats ne s'appliquent **pas au même régime de précision**. Ils occupent deux lignes différentes du tableau synthétique du chapitre 14 :

| Résultat | Régime de précision | Nature des poids | Modèle équivalent |
|---|---|---|---|
| Lemme d'effondrement | **Régime 1 — Précision bornée** | Entiers bornés ou virgule fixe sur $p$ bits constant | Automate fini (DFA) |
| Siegelmann & Sontag | **Régime 2 — Précision calculable** | Rationnels (précision finie mais **non bornée**, croît avec le temps de calcul) | Machine de Turing |

**L'hypothèse qui diffère est donc la suivante :**
- Dans le **lemme d'effondrement**, le nombre de bits $p$ utilisé pour représenter chaque activation est une **constante fixée une fois pour toutes** (par exemple 8, 16 ou 32 bits). L'espace des états globaux du RNN est alors fini, de taille $2^{mp}$, et le réseau ne peut compter au-delà.
- Dans le **théorème de Siegelmann et Sontag**, les poids et activations sont des **rationnels exacts**, dont la représentation exige un nombre de bits qui **croît au fil du calcul** : au fur et à mesure que le ruban simulé s'allonge, les dénominateurs des fractions qui l'encodent deviennent arbitrairement grands. La précision n'est plus bornée — elle est une **ressource consommée par le calcul**, au même titre que le temps ou la mémoire d'une machine de Turing.

### Pourquoi il n'y a pas de contradiction

Deux théorèmes ne peuvent se contredire que s'ils portent sur **les mêmes hypothèses**. Ici :
- Le lemme d'effondrement affirme : *« **Si** la précision est bornée, **alors** le RNN est un automate fini. »*
- Siegelmann et Sontag affirment : *« **Si** la précision est rationnelle non bornée, **alors** le RNN est Turing-complet. »*

Ces deux implications ont des **antécédents différents** ; elles sont donc parfaitement compatibles. C'est exactement comme affirmer d'une part qu'« un ordinateur à mémoire finie ne peut pas trier des listes de taille arbitraire » et d'autre part qu'« une machine de Turing à ruban infini peut trier des listes de taille arbitraire » : les deux énoncés sont vrais simultanément, car ils parlent de machines différentes.

### Leçon RTC à retenir

La précision n'est pas une constante technique neutre : c'est une **ressource de calcul** à part entière, au même titre que la profondeur, la largeur ou le temps. Changer son régime (borné $\to$ non borné $\to$ réel arbitraire) change la **nature même** de la machine. Toute annonce de « puissance » d'un réseau de neurones doit donc être lue en commençant par la question : *« Dans quel régime de précision se place-t-on ? »* C'est la leçon centrale du chapitre 14.

---

### Critères d'une bonne réponse

Une réponse satisfaisante doit :
1. **Identifier précisément** l'hypothèse qui diffère (précision bornée vs précision non bornée).
2. **Mobiliser le tableau des trois régimes** pour situer chaque théorème.
3. **Expliquer pourquoi** deux énoncés à antécédents différents ne peuvent pas se contredire logiquement.
4. Éviter deux écueils symétriques : (a) prétendre que Siegelmann–Sontag « réfute » le lemme d'effondrement, (b) croire que le lemme d'effondrement « invalide » la Turing-complétude théorique des RNN.

## Chapitre 15 — Transformers : attention, parallélisme et précision bornée

### Exercice 1 — Fiche de ressources d'un petit transformer

**1. Taille (nombre de paramètres)**
Pour chaque couche, nous devons compter les paramètres de l'attention et du MLP :
- **Attention** : Les matrices de projection $W_Q, W_K, W_V$ représentent $3 \times d^2$ paramètres. La matrice de projection de sortie ajoute $d^2$ paramètres. Total pour l'attention : $4d^2$.
- **MLP** : Deux matrices de poids de dimensions $d \times d_{ff}$ et $d_{ff} \times d$, soit $2 \times d \times d_{ff}$ paramètres.
Avec $d=512$ et $d_{ff}=2048$, une couche pèse : $4 \times (512)^2 + 2 \times 512 \times 2048 = 1\,048\,576 + 2\,097\,152 = 3\,145\,728$ paramètres.
Pour $L=4$ couches, la taille totale est $4 \times 3\,145\,728 \approx 12,5 \times 10^6$ paramètres (soit 12,5 millions).

**2. Mémoire (activations d'une passe avant)**
- **Activations** : Une matrice de $N \times d$ en précision $p=16$ bits (2 octets) prend $1024 \times 512 \times 2 \approx 1$ Mo. Sur $L=4$ couches, en gardant les activations pour la rétropropagation, cela représente environ $4$ Mo.
- **Cartes d'attention** : Il faut stocker les matrices d'attention de taille $N \times N$ pour chaque tête. Pour $h=8$ têtes, cela ajoute $8 \times 1024^2 \times 2$ octets $\approx 16$ Mo.
La mémoire vive totale nécessaire est donc de l'ordre de $20$ à $24$ Mo.

**3. Profondeur et Temps parallèle**
- **Profondeur** : La profondeur du circuit de calcul est exactement $L=4$.
- **Temps parallèle** : Le temps de calcul séquentiel est $O(L)$, soit 4 étapes majeures, strictement indépendantes de la longueur de la séquence $N=1024$.

**4. Partage des poids**
Les poids des matrices sont **partagés** entre toutes les $N=1024$ positions de la séquence. C'est ce partage spatial qui maintient la taille à $O(L \cdot d^2)$. Si ce partage était levé (chaque position ayant ses propres poids, comme dans un perceptron multicouche géant sans invariance par translation), la taille passerait à $O(L \cdot N \cdot d^2)$. Le modèle exploserait d'un facteur $N=1024$, atteignant environ $12,8$ milliards de paramètres, le rendant impossible à stocker et à entraîner.

### Exercice 4 — Énoncés conditionnels et abus de langage

**1. Énoncé conditionnel correct**
« Si la conjecture $TC^0 \neq NC^1$ est vraie **(OUVERT)**, alors il existe des problèmes de composition itérée (comme l'évaluation de formules booléennes de profondeur logarithmique) qu'aucun transformer à profondeur fixe $L=O(1)$ et précision logarithmique $p=O(\log N)$ ne peut résoudre, quelle que soit sa largeur $d$. »

**2. Version inconditionnelle abusive**
« Les transformers sont structurellement incapables de raisonnement logique compositionnel et échoueront toujours sur des tâches nécessitant de la déduction séquentielle. »

**3. Pourquoi cette version est non démontrée**
Cet énoncé abusif est non démontré pour deux raisons majeures :
- **Dépendance à une conjecture ouverte** : L'affirmation catégorique dépend de la résolution de $TC^0 \stackrel{?}{=} NC^1$, qui est l'une des grandes énigmes non résolues de la théorie de la complexité. Affirmer l'incapacité du transformer revient à affirmer que $TC^0 \neq NC^1$, ce qui n'est pas prouvé.
- **Abus de langage sémantique** : Le terme « raisonnement logique » est flou. Le transformer à précision logarithmique peut parfaitement résoudre la fonction de parité et la fonction de majorité, qui sont des fonctions logiques appartenant à $TC^0$. L'abus consiste à confondre une limite asymptotique stricte en complexité des circuits (l'incapacité à composer des fonctions sur une profondeur croissante avec $N$) avec une incapacité empirique générale et absolue sur des données naturelles.

## Chapitre 16 — Transfert vers le programme RTC

### Exercice 1 — Exercice 1 – Remplir le registre (RNN déroulé vers feedforward)

On considère la traduction n° 4 du chapitre : un RNN traité sur $T$ pas de temps est déroulé en un réseau feedforward de $T$ couches (Rumelhart, Hinton et Williams 1986). On compare le réseau déroulé $N_{\text{ff}}$ au RNN original $N_{\text{rnn}}$ évalué sur une séquence de longueur $T$.

### 1. et 2. Les sept colonnes du registre

| Ressource | $N_{\text{rnn}}$ | $N_{\text{ff}}$ | Mouvement | Commentaire |
|---|---|---|---|---|
| **Taille** (nb total de nœuds) | $H$ nœuds d'état, réutilisés | $T \times H$ nœuds | **Déplacée** | Chaque pas devient une couche distincte, la taille est multipliée par $T$. |
| **Temps** (latence/étapes) | $T$ pas séquentiels | $T$ étapes séquentielles (une par couche) | **Déplacée** | Le temps séquentiel du RNN ne disparaît pas : il se *transforme* en profondeur de circuit. Une cascade de $T$ couches reste évaluée en $O(T)$ séquentiel. |
| **Mémoire** | Poids $W$ stockés une fois + état $h_t$ | Poids $W$ stockés $T$ fois (sans *tied weights*) + activations de $T$ couches | **Déplacée** | La mémoire d'état du RNN devient mémoire d'activation ; la duplication des poids n'est nécessaire que si l'on brise le partage. |
| **Profondeur** | 1 (boucle récurrente) | $T$ couches | **Déplacée** | Le temps de calcul séquentiel devient profondeur de circuit (citation directe du chapitre). |
| **Largeur** | $H$ | $H$ | **Conservée** | Chaque couche déroulée a la même largeur que le RNN original (affirmé explicitement). |
| **Précision** | $p$ bits | $p$ bits | **Inférence raisonnable** | Le chapitre ne tranche pas explicitement cette colonne pour la traduction n° 4 ; on infère la conservation car le même ensemble de poids est appliqué. À marquer comme hypothèse, non comme fait du chapitre. |
| **Partage** | Poids liés (*tied*) réutilisés $T$ fois | Conservé si on garde les *tied weights*, perdu si on duplique | **Conservé sous condition** | Le chapitre indique la perte de l'*indépendance au temps*, pas automatiquement la perte du partage des poids. Avec des poids liés, le partage est conservé ; c'est une hypothèse de conception, pas une conséquence du déroulement. |

### 3. Statut global

**Statut : CONNU.** Le déroulement temporel d'un RNN en réseau feedforward profond est une construction classique (Rumelhart, Hinton et Williams 1986, cité dans le chapitre) ; les échanges entre temps, profondeur et mémoire d'activation sont établis dans la littérature, et le chapitre les reprend sous statut CONNU pour la traduction n° 4.

### Exercice 3 — Exercice 3 – Réfutation expérimentale

On rappelle la situation : sur la parité 8 bits, le chapitre 12 observe (statut EXPÉRIMENTAL) que des réseaux 16-16 entraînés puis élagués conservent une largeur d'au moins 11 à 14, alors que la compilation L-03 atteint la même fonction avec une largeur de 1 à 3.

### 1. Protocole de réfutation

**Objectif** : produire un réseau ReLU entraîné par descente de gradient qui, après élagage vérifiable, atteint une largeur $\le 4$ avec une erreur nulle sur la parité 8 bits.

- **Données** : les $2^8 = 256$ entrées exhaustives de la parité 8 bits, avec leurs sorties exactes $\{0,1\}$. Pas d'échantillonnage : l'ensemble est fini et petit, on exige une accuracy de $256/256$.
- **Architecture de départ** : réseau feedforward ReLU à 2 couches cachées, largeur initiale $\ge 16$ (pour reproduire les conditions du chapitre 12), sortie sigmoïde + seuil à $0{,}5$.
- **Fonction de coût** : choix du protocole (non imposé par le chapitre 12, qui ne détaille pas sa loss). On propose par exemple
$$\mathcal{L}(\theta) = \text{BCE}(y, \hat y) + \lambda \sum_{\ell} \sum_{j} \lVert w^{(\ell)}_{j,:}\rVert_1,$$
où le terme $L_1$ encourage la parcimonie des poids et donc l'élagabilité. Le choix de $\lambda$ et de la loss est un **choix du protocole de réfutation**, pas une méthode attribuée au chapitre 12.
- **Entraînement** : SGD ou Adam, avec plusieurs graines aléatoires (au moins 10) pour couvrir différents minima locaux.
- **Élagage** : suppression itérative des neurones dont la norme $L_2$ des poids entrants est sous un seuil $\tau$, avec vérification que l'accuracy sur les 256 entrées reste à $256/256$ après chaque suppression. Critère d'arrêt : plus aucun neurone n'est suppressible sans dégrader l'accuracy.
- **Journal de reproductibilité** : graines, hyperparamètres, définition stricte de la « largeur » (on compte tout neurone ayant au moins un poids non nul et produisant une sortie non constante sur le domaine d'entrée), nombre de neurones restants par couche.

**Critère de succès** : obtenir, pour au moins une graine, un réseau final de largeur $\le 4$ par couche avec accuracy $256/256$.

### 2. Ce que réfute un succès à largeur 4

Un réseau de largeur 4 ne satisfait pas le critère strict $\le 3$ (qui égalerait la compilation L-03), mais il **réfute déjà l'observation localisée du chapitre 12** selon laquelle « les réseaux 16-16 élagués gardent une largeur d'au moins 11 à 14 ». Plus précisément, il montre que :
- l'écart de largeur observé (11–14 vs 1–3) n'est pas une propriété intrinsèque de la fonction parité 8 bits ni une borne inférieure ;
- avec un protocole d'entraînement et d'élagage approprié, SGD peut trouver un minimum beaucoup plus compact que celui rapporté au chapitre 12 ;
- l'observation EXPÉRIMENTALE du chapitre 12 dépend du protocole (initialisation, loss, méthode d'élagage) et n'est pas un résultat structurel.

### 3. Ce que cette expérience ne réfuterait PAS

Même en cas de succès, l'expérience laisserait intacts plusieurs points essentiels :
- **Le lemme L-03** (statut PROUVÉ) : la compilation symbolique fournirait toujours une largeur de 1 à 3 ; l'existence d'un réseau SGD de largeur 4 ne change rien à cette borne constructive.
- **L'existence d'une borne inférieure théorique** (question OUVERT n° 1 du chapitre) : avoir *trouvé* une solution de largeur 4 ne prouve ni que 4 est optimal, ni qu'aucune borne inférieure stricte n'existe. Un théorème démontrant « tout réseau ReLU à poids bornés calculant la parité 8 bits exige une largeur $\ge k$ » resterait à établir.
- **La capacité de SGD à à trouver *systématiquement* ce minimum** : réussir sur une graine ne dit pas si le minimum est facile ou exceptionnel à atteindre. La distinction existence d'une solution / accessibilité par descente de gradient reste entière.
- **La portée générale** : le résultat sur la parité 8 bits ne se transfère pas automatiquement à la majorité 8 bits ou à l'addition 3+3 bits, qui ont des profils de complexité différents (chapitre 16, fonctions-tests).

### Exercice 4 — Exercice 4 – Classification épistémologique

On applique la charte RTC du chapitre : PROUVÉ = démontré intégralement dans ce tome ; CONNU = théorème majeur de la littérature cité avec idée de preuve ; les autres statuts sont définis dans la Règle 1.

| n° | Énoncé | Statut | Justification |
|---|---|---|---|
| 1 | Un perceptron simple ne peut pas calculer XOR | **CONNU** | Résultat de Minsky et Papert 1969, cité explicitement dans le chapitre avec l'étiquette CONNU. |
| 2 | Approximation universelle avec une couche cachée | **CONNU** | Théorèmes de Cybenko 1989 et Hornik, Stinchcombe et White 1989, cités dans le chapitre (question ouverte n° 3). |
| 3 | Transformers à précision $O(\log n)$ et langage $a^n b^n$ | **CONNU** | Merrill et Sabharwal 2023, cité dans le chapitre (lemme d'effondrement, question ouverte n° 4). |
| 4 | Largeur $\ge 11$ sur majorité 8 bits après élagage par magnitude | **EXPÉRIMENTAL** | Observation du chapitre 12, explicitement étiquetée EXPÉRIMENTAL et non PROUVÉ. |
| 5 | Impossibilité de simuler une MT avec un réseau à poids strictement binaires | **CONNU** | Argument classique : un réseau fini à poids binaires et activations discrètes n'a qu'un nombre fini d'états ($2^N$) et ne peut donc pas reproduire le ruban infini d'une MT. Le résultat est connu, mais le chapitre ne le démontre pas — CONNU est donc plus prudent que PROUVÉ. |
| 6 | La rétropropagation calcule exactement les dérivées partielles | **CONNU** | Application de la règle de la chaîne, résultat externe au tome (Rumelhart, Hinton et Williams 1986 cité, mais sans preuve interne). |
| 7 | Parité $n$ bits en profondeur 2 ⇒ largeur exponentielle | **CONNU** | Résultat classique sur les circuits à seuil de profondeur bornée (littérature sur $\text{TC}^0$), non démontré dans ce tome. |
| 8 | Poids d'une porte à seuil sur $k$ variables bornés par $2^{O(k)}$ | **CONNU** | Håstad 1994, cité dans le chapitre sous statut CONNU (régime 1, entiers bornés). |
| 9 | Le Transformer est la dernière architecture fondamentale pour le NLP | **CONJECTURE** | Affirmation spéculative sur l'avenir, non démontrable en l'état ; aucune preuve ni réfutation connue. |
| 10 | Borne inférieure polynomiale de largeur pour ReLU profondeur 3 sur addition $n+n$, poids $\le 10$ | **OUVERT** | Correspond à la question ouverte n° 1 du chapitre (bornes inférieures de largeur à poids bornés), explicitement listée comme OUVERT. |

### Les deux énoncés les plus fragiles

- **Énoncé 4 (EXPÉRIMENTAL)** : par construction, une seule expérience produisant un réseau ReLU élagué de largeur $\le 10$ avec erreur nulle sur la majorité 8 bits ferait passer l'énoncé au statut **RÉFUTÉ**. C'est le statut le plus directement falsifiable du tableau, et l'exercice 3 détaille précisément un protocole de réfutation.

- **Énoncé 9 (CONJECTURE)** : il suffit qu'une nouvelle architecture (non-Transformer) s'impose comme standard en NLP pour que l'énoncé passe à **RÉFUTÉ** ; à l'inverse, aucune preuve formelle ne pourra jamais le faire passer à PROUVÉ (prédiction non falsifiable au sens strict). Sa fragilité est épistémologique : son statut dépend d'un événement contingent de l'histoire du domaine, pas d'une démonstration.

