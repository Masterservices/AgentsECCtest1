# Corrigés détaillés des exercices

Chaque corrigé a été rédigé puis relu par un second correcteur ; les calculs numériques ont été recalculés. Pour les exercices expérimentaux, le corrigé décrit la démarche et les résultats attendus, sans inventer de mesures.

## Chapitre 1 — Pourquoi un calcul de fonctions pures

### Exercice 1 — Réduction et statut

## 1. Description en français (sans formule)

Ce terme calcule l'application d'une fonction qui prend une fonction et un argument, et qui applique cette fonction deux fois de suite à l'argument. On fournit à cette fonction la fonction identité (qui retourne son argument inchangé) comme premier argument, et la valeur $a$ comme second argument. Appliquer l'identité deux fois à $a$ retourne simplement $a$.

## 2. Réduction explicite, pas à pas

**Rappel des règles utilisées**
- **Associativité gauche** : l'application est associée à gauche, donc $M\,N\,P$ signifie $(M\,N)\,P$.
- **Bêta-réduction** : $(\lambda x. M)\,N \longrightarrow M[x := N]$, c'est-à-dire on remplace toutes les occurrences libres de $x$ dans $M$ par $N$.

**Étape 0 — Parenthésage initial**

Le terme est une application gauche-associative :
$$(\lambda f.\lambda x. f\,(f\,x))\,(\lambda y.y)\,a \equiv ((\lambda f.\lambda x. f\,(f\,x))\,(\lambda y.y))\,a.$$

**Étape 1 — Premier redex (le plus à gauche)**

Le redex le plus à gauche est l'application de $(\lambda f.\lambda x. f\,(f\,x))$ à $(\lambda y.y)$. On substitue $f$ par $(\lambda y.y)$ dans le corps $\lambda x. f\,(f\,x)$ :
$$(\lambda f.\lambda x. f\,(f\,x))\,(\lambda y.y) \longrightarrow \lambda x. (\lambda y.y)\,((\lambda y.y)\,x).$$

*Justification* : dans $\lambda x. f\,(f\,x)$, les deux occurrences de $f$ sont libres (elles ne sont pas liées par le $\lambda x$). On les remplace toutes par $(\lambda y.y)$. La variable $x$ reste liée par le $\lambda x$.

Le terme devient :
$$(\lambda x. (\lambda y.y)\,((\lambda y.y)\,x))\,a.$$

**Étape 2 — Deuxien redex (externe)**

On applique cette abstraction à $a$ : on substitue $x$ par $a$ dans le corps $(\lambda y.y)\,((\lambda y.y)\,x)$ :
$$(\lambda x. (\lambda y.y)\,((\lambda y.y)\,x))\,a \longrightarrow (\lambda y.y)\,((\lambda y.y)\,a).$$

*Justification* : l'occurrence de $x$ dans $(\lambda y.y)\,x$ est libre dans le corps de $\lambda x$ (le $\lambda y$ ne lie pas $x$). On la remplace par $a$. Le $\lambda y$ reste en place.

**Étape 3 — Troisième redex (interne ou externe, par confluence)**

On peut réduire le redex interne $(\lambda y.y)\,a$ :
$$(\lambda y.y)\,a \longrightarrow a.$$

Le terme devient :
$$(\lambda y.y)\,a.$$

*Justification* : dans $\lambda y.y$, l'occurrence de $y$ est liée. On la remplace par $a$, ce qui donne $a$.

**Étape 4 — Dernière réduction**

$$(\lambda y.y)\,a \longrightarrow a.$$

**Résultat final** : le terme se réduit vers $a$ en 4 pas de bêta-réduction (avec la stratégie choisie).

> **Note** : par le théorème de confluence (Church–Rosser, 1936), l'ordre des réductions ne change pas le résultat final. On aurait pu réduire d'abord le redex interne ; on aboutirait aussi à $a$.

## 3. Statut de l'affirmation

L'affirmation « Ce terme évalue vers $a$ » est **PROUVÉE**.

*Justification* : la démonstration syntaxique est complète et ne souffre aucune ambiguïté : on a exhibited une séquence finie de réductions légitimes menant exactement à $a$. Il ne s'agit ni d'une intuition, ni d'une conjecture, ni d'un fait expérimental : c'est un calcul formel dont chaque étape est justifiable dans le système du lambda-calcul pur.

**Réponse finale** : le terme calcule « appliquer deux fois l'identité à $a$ », se réduit en $a$ en 4 pas, et l'affirmation « Ce terme évalue vers $a$ » est de statut **PROUVÉ**.

### Exercice 3 — Fiche de ressources

## Convention de comptage

Pour chaque terme, on compte :
- **Taille** : le nombre total de nœuds de l'arbre syntaxique (variables comprises comme feuilles).
- **Profondeur** : la longueur du plus long chemin de la racine à une feuille (en nombre de nœuds sur ce chemin).
- **Redexes** : le nombre d'expressions réductibles de la forme $(\lambda x. M)\,N$ présentes dans le terme **à l'état initial** (largeur potentielle immédiate).
- **Variables libres** : les variables qui ne sont liées par aucun $\lambda$ dans le terme.

> **Note méthodologique** : le comptage exact des nœuds dépend de la convention choisie pour les feuilles (variables). L'important est la **méthode de comptage** et la distinction nette entre **taille** et **profondeur**.

---

## Terme A : $\lambda x. x$

**Arbre syntaxique** :
```
      Abs
      |
      Var x
```

- **Taille** : $2$ nœuds (1 abstraction + 1 variable).
- **Profondeur** : $2$ (chemin racine $\to$ feuille : Abs, Var).
- **Redexes** : $0$ (il n'y a aucune application de forme $(\lambda x. M)\,N$ ; le terme est une abstraction, pas une application).
- **Variables libres** : $\emptyset$ (la seule variable $x$ est liée par le $\lambda x$).

---

## Terme B : $(\lambda x. x\,x)\,(\lambda x. x\,x)$

**Arbre syntaxique** (structure : $\mathrm{App}(\mathrm{Abs}(x, \mathrm{App}(x,x)),\ \mathrm{Abs}(x, \mathrm{App}(x,x)))$) :
```
              App
             /   \
          Abs      Abs
           |        |
          App      App
          / \      / \
        Var   Var  Var  Var
         x     x    x    x
```

- **Taille** : on compte précisément :
  - 1 nœud $\mathrm{App}$ (racine)
  - 1 nœud $\mathrm{Abs}$ (gauche)
  - 1 nœud $\mathrm{App}$ (corps de l'abstraction gauche)
  - 2 nœuds $\mathrm{Var}$ (les deux $x$ du corps gauche)
  - 1 nœud $\mathrm{Abs}$ (droite)
  - 1 nœud $\mathrm{App}$ (corps de l'abstraction droite)
  - 2 nœuds $\mathrm{Var}$ (les deux $x$ du corps droit)
  
  **Total : $9$ nœuds.**

- **Profondeur** : le plus long chemin est Racine $\to$ Abs $\to$ App $\to$ Var, soit **$4$**.

- **Redexes** : **$1$** (la racine est une application de la forme $(\lambda x. M)\,N$, où $M = x\,x$ et $N = \lambda x. x\,x$). Les $\lambda x. x\,x$ à l'intérieur ne sont pas eux-mêmes des redex (ils ne sont pas en position de fonction appliquée).

- **Variables libres** : $\emptyset$ (tous les $x$ sont liés par leur $\lambda x$ respectif).

---

## Terme C : $\lambda f. \lambda x. f\,(f\,x)$

**Arbre syntaxique** (structure : $\mathrm{Abs}(f, \mathrm{Abs}(x, \mathrm{App}(f, \mathrm{App}(f, x))))$) :
```
         Abs (f)
           |
         Abs (x)
           |
          App
         /   \
       Var    App
        f     / \
            Var  Var
             f    x
```

- **Taille** : on compte précisément :
  - 1 nœud $\mathrm{Abs}$ (liant $f$)
  - 1 nœud $\mathrm{Abs}$ (liant $x$)
  - 1 nœud $\mathrm{App}$ (application externe)
  - 1 nœud $\mathrm{Var}$ ($f$, fonction de l'application externe)
  - 1 nœud $\mathrm{App}$ (application interne)
  - 1 nœud $\mathrm{Var}$ ($f$, fonction de l'application interne)
  - 1 nœud $\mathrm{Var}$ ($x$, argument de l'application interne)
  
  **Total : $7$ nœuds.**

- **Profondeur** : le plus long chemin est Racine $\to$ Abs $\to$ Abs $\to$ App $\to$ App $\to$ Var, soit **$5$**.

- **Redexes** : **$0$** (le terme est une abstraction, pas une application ; il n'y a aucun $(\lambda x. M)\,N$).

- **Variables libres** : $\emptyset$ (les variables $f$ et $x$ sont toutes deux liées par leurs $\lambda$ respectifs).

---

## Tableau récapitulatif

| Terme | Taille | Profondeur | Redexes | Variables libres |
|-------|--------|------------|---------|------------------|
| A : $\lambda x. x$ | $2$ | $2$ | $0$ | $\emptyset$ |
| B : $(\lambda x. x\,x)\,(\lambda x. x\,x)$ | $9$ | $4$ | $1$ | $\emptyset$ |
| C : $\lambda f. \lambda x. f\,(f\,x)$ | $7$ | $5$ | $0$ | $\emptyset$ |

**Réponse finale** : A $(2, 2, 0, \emptyset)$ ; B $(9, 4, 1, \emptyset)$ ; C $(7, 5, 0, \emptyset)$.

### Exercice 4 — Réfutation et conséquence pour RTC

## 1. Contre-exemple explicite

On réfute l'énoncé « deux termes calculant la même fonction mathématique ont le même coût de réduction » par un contre-exemple fondé sur la **fonction identité**.

**Les deux termes** :

$$M_1 = \lambda x. x \qquad \text{et} \qquad M_2 = \lambda x. (\lambda y. y)\,x.$$

**Ces deux termes calculent exactement la même fonction mathématique** : l'identité. En effet, pour tout argument $N$ :
- $M_1\,N \longrightarrow N$
- $M_2\,N \longrightarrow (\lambda y. y)\,N \longrightarrow N$

Ils produisent le même résultat sémantique.

**Mais leurs coûts de réduction diffèrent** :

Appliquons les deux à un argument $a$.

*Pour $M_1$* :
$$M_1\,a = (\lambda x. x)\,a \longrightarrow a.$$
→ **Coût temporel : 1 pas de bêta-réduction.**

*Pour $M_2$* :
$$M_2\,a = (\lambda x. (\lambda y. y)\,x)\,a \longrightarrow (\lambda y. y)\,a \longrightarrow a.$$
→ **Coût temporel : 2 pas de bêta-réduction.**

**De plus, la taille initiale diffère** :
- $M_1$ : taille $= 2$ nœuds (Abs + Var).
- $M_2$ : taille $= 5$ nœuds (Abs + App + Abs + Var + Var).

La taille de $M_2$ est strictement supérieure à celle de $M_1$.

**Conclusion de la réfutation** : deux termes calculant la même fonction peuvent avoir des coûts **différents** (1 pas contre 2 pas, taille 2 contre taille 5). L'énoncé est donc **faux**, et il est réfuté par cet contre-exemple explicite.

---

## 2. Conséquence directe pour le programme RTC

Cette réfutation a une conséquence capitale pour le programme **RTC** (Ressources, Traductions, Calcul) :

**Le coût n'est pas une propriété intrinsèque de la fonction mathématique sous-jacente.**

C'est une propriété de :
1. Du **terme syntaxique** qui implémente la fonction (ici $M_1$ vs $M_2$), et
2. De la **stratégie d'évaluation** choisie (appel par nom, appel par valeur, réduction optimale, etc.).

**Conséquences pour RTC** :

- Le programme RTC **ne peut pas se contenter d'étudier les fonctions** en tant que telles : il doit impérativement étudier les **traductions entre termes**.
- Lorsqu'on traduit un programme d'un langage vers le lambda-calcul, le choix de la **traduction** (par exemple, l'encodage des entiers de Church, l'encodage des structures de données, le choix des combinateurs) détermine **entièrement le profil de coût** sur les sept ressources (taille, temps, mémoire, profondeur, largeur, précision, partage).
- C'est pourquoi l'**atlas des traductions** (Partie IV du livre) est le cœur de l'anatomie fonctionnelle : c'est là que se négocie le prix de chaque abstraction.

**Lien avec l'intuition du chapitre** : comme illustré dans la section « Puissance contre coût », le lambda-calcul et les machines de Turing ont la **même puissance** (même classe de fonctions calculables) mais leurs **modèles de coût sont incommensurables** sans une traduction explicite. La réfutation ci-dessus en est un cas particulier au sein même du lambda-calcul : même puissance sémantique, coûts structurellement différents.

---

**Réponse finale** : l'énoncé est **RÉFUTÉ** par le contre-exemple $M_1 = \lambda x. x$ (1 pas, taille 2) vs $M_2 = \lambda x. (\lambda y. y)\,x$ (2 pas, taille 5), qui calculent tous deux l'identité. Conséquence RTC : le coût dépend du **terme** et de la **stratégie**, non de la fonction ; RTC doit donc étudier les **traductions** entre termes, ce qui justifie l'atlas des traductions de la Partie IV.

## Chapitre 2 — Termes, portée, alpha-équivalence

### Exercice 1 — Exercice 2.1 — Décision d'alpha-équivalence

## Rappels utiles

Deux termes sont **alpha-équivalents** (noté $=_\alpha$) s'ils ne diffèrent que par le nom de leurs variables liées. Formellement, $=_\alpha$ est la plus petite congruence vérifiant l'axiome de renommage
$$
\lambda x.M =_\alpha \lambda y.M[y := x],
$$
à condition que $y \notin FV(M)$ et que $y$ ne soit pas lié dans $M$ (pas de capture).

En pratique, on peut décider l'alpha-équivalence en traduisant chaque terme en **indices positionnels** : deux termes sont alpha-équivalents si et seulement si leurs traductions sont syntaxiquement identiques.

---

## Première paire : $\lambda x.\lambda y. x\,y$ et $\lambda a.\lambda b. a\,b$

### Étape 1 : traduction du premier terme

Traduisons $M_1 = \lambda x.\lambda y. x\,y$ avec un contexte vide $\Gamma = []$.

- Sous $\lambda x$, le contexte devient $[x]$. Sous $\lambda y$, il devient $[y, x]$ (tête de liste = lieur le plus proche).
- Dans le corps $x\,y$ avec $\Gamma = [y, x]$ :
  - $x$ est à l'indice $1$ dans $[y, x]$ (on compte à partir de $0$).
  - $y$ est à l'indice $0$ dans $[y, x]$.
- Donc $\mathcal{T}(x\,y) = 1\,0$.

D'où :
$$
\mathcal{T}(\lambda x.\lambda y. x\,y) = \lambda \lambda 1\,0.
$$

### Étape 2 : traduction du second terme

Traduisons $M_2 = \lambda a.\lambda b. a\,b$ avec $\Gamma = []$.

- Sous $\lambda a$ puis $\lambda b$, le contexte intérieur est $[b, a]$.
- Dans le corps $a\,b$ avec $\Gamma = [b, a]$ :
  - $a$ est à l'indice $1$.
  - $b$ est à l'indice $0$.
- Donc $\mathcal{T}(a\,b) = 1\,0$.

D'où :
$$
\mathcal{T}(\lambda a.\lambda b. a\,b) = \lambda \lambda 1\,0.
$$

### Étape 3 : conclusion

Les deux traductions sont identiques :
$$
\mathcal{T}(M_1) = \lambda \lambda 1\,0 = \mathcal{T}(M_2).
$$
Par la caractérisation de l'alpha-équivalence par les indices, $M_1 =_\alpha M_2$.

**Autre démonstration (par renommage)** : on peut renommer $a$ en $x$ puis $b$ en $y$ dans $M_2$, ce qui donne exactement $M_1$, et ces renommages sont légaux car $x \notin FV(M_2)$ et $y \notin FV(M_2)$ (les variables $a, b$ sont liées, $FV(M_2) = \emptyset$).

**Résultat :**
$$
\boxed{\lambda x.\lambda y. x\,y =_\alpha \lambda a.\lambda b. a\,b.}
$$

---

## Seconde paire : $\lambda x.\lambda x.x$ et $\lambda y.\lambda x.x$

Cette paire est un **piège classique** : les noms de lieurs semblent différents, mais le masquage (shadowing) change tout.

### Étape 1 : analyse de $\lambda x.\lambda x.x$

- Il y a deux lieurs nommés $x$.
- L'occurrence de $x$ dans le corps se réfère au **lieur le plus proche**, c'est-à-dire $\lambda x$ intérieur.
- Le lieur extérieur est « masqué » : sa variable est en fait inutilisée dans le corps.

Traduction avec $\Gamma = []$ :
- Contexte intérieur : $[x, x]$ (tête = lieur le plus proche).
- La variable $x$ dans le corps pointe vers la tête, donc indice $0$.

$$
\mathcal{T}(\lambda x.\lambda x.x) = \lambda \lambda 0.
$$

### Étape 2 : analyse de $\lambda y.\lambda x.x$

- Lieur extérieur $y$, lieur intérieur $x$.
- L'occurrence de $x$ dans le corps se réfère au lieur intérieur $\lambda x$.

Traduction avec $\Gamma = []$ :
- Contexte intérieur : $[x, y]$.
- La variable $x$ dans le corps est la tête, donc indice $0$.

$$
\mathcal{T}(\lambda y.\lambda x.x) = \lambda \lambda 0.
$$

### Étape 3 : conclusion

Les deux traductions sont identiques :
$$
\mathcal{T}(\lambda x.\lambda x.x) = \lambda \lambda 0 = \mathcal{T}(\lambda y.\lambda x.x).
$$

Donc les deux termes sont alpha-équivalents.

**Interprétation :** le nom $x$ du lieur **extérieur** de $\lambda x.\lambda x.x$ est « mort » : aucune occurrence libre n'y pointe. Renommer ce lieur extérieur en $y$ ne change rien au sens du terme. Le renommage est légal car $y \notin FV(\lambda x.x)$ et $y$ n'est pas lié dans $\lambda x.x$ (le seul lieur est $\lambda x$, et $y \neq x$).

**Résultat :**
$$
\boxed{\lambda x.\lambda x.x =_\alpha \lambda y.\lambda x.x.}
$$

---

## Résumé des résultats finaux

| Paire | Traductions en indices | Alpha-équivalents ? |
|---|---|---|
| $\lambda x.\lambda y. x\,y$ et $\lambda a.\lambda b. a\,b$ | $\lambda \lambda 1\,0$ et $\lambda \lambda 1\,0$ | **Oui** |
| $\lambda x.\lambda x.x$ et $\lambda y.\lambda x.x$ | $\lambda \lambda 0$ et $\lambda \lambda 0$ | **Oui** |

$$
\boxed{\lambda x.\lambda y. x\,y =_\alpha \lambda a.\lambda b. a\,b \qquad\text{et}\qquad \lambda x.\lambda x.x =_\alpha \lambda y.\lambda x.x.}
$$

---

## Erreurs fréquentes

1. **Croire que la seconde paire n'est pas alpha-équivalente** parce que les noms de lieurs diffèrent. En réalité, seul le **lieur le plus proche** est pertinent pour chaque occurrence ; le lieur extérieur masqué est inerte.
2. **Mauvais comptage des indices** : dans un contexte $[y, x]$, l'indice de $x$ est $1$ (pas $0$), car la tête de liste ($y$) correspond à l'indice $0$ (lieur le plus proche).
3. **Confondre alpha-équivalence et égalité syntaxique** : $\lambda x.\lambda y. x\,y$ et $\lambda x.\lambda y. y\,x$ ne sont **pas** alpha-équivalents (traductions $\lambda \lambda 1\,0$ vs $\lambda \lambda 0\,1$).

## Chapitre 3 — La substitution : définition honnête et coût réel

### Exercice 1 — Le piège de la capture

**1. Substitution rigoureuse sans capture**
Nous devons calculer $(\lambda y.x)[x := y]$.
- Le terme est une abstraction $M = \lambda y.P$ avec $P = x$.
- La variable à substituer est $x$, et le terme de remplacement est $N = y$.
- Vérifions les conditions : le lieur est $y$. On a $y \neq x$. De plus, $FV(N) = FV(y) = \{y\}$, donc $y \in FV(N)$.
- Nous sommes dans le **cas 6** (risque de capture). Il faut choisir une variable fraîche $z \notin FV(P) \cup FV(N) \cup \{x\}$.
- Ici, $FV(P) = \{x\}$ et $FV(N) = \{y\}$, donc $z \notin \{x, y\}$. Choisissons $z$.
- La règle donne : $(\lambda y.x)[x := y] \equiv \lambda z.(x[y := z][x := y])$.
- Calculons la substitution interne : $x[y := z] = x$ (car $x \neq y$).
- Calculons la substitution externe : $x[x := y] = y$.
- **Résultat final correct :** $\lambda z.y$.

**2. Substitution textuelle naïve et capture**
- **Résultat faux :** En remplaçant textuellement $x$ par $y$, on obtient $\lambda y.y$.
- **Variable capturée :** La variable $y$, qui était libre dans le terme de remplacement $N = y$, se retrouve liée par le $\lambda y$ préexistant dans $M$.
- **Différence sémantique :** 
  - Le terme original $\lambda y.x$ (et son résultat correct $\lambda z.y$) est une fonction constante qui dépend d'une variable libre externe ($x$ ou $y$). Son ensemble de variables libres est $\{x\}$ (ou $\{y\}$ après substitution).
  - Le terme naïf $\lambda y.y$ est la fonction identité. Il ne dépend d'aucune variable externe ($FV(\lambda y.y) = \emptyset$). La capture a détruit la dépendance externe du programme.

### Exercice 2 — Maîtrise du lemme de substitution

**1. Hypothèse de fraîcheur requise pour $z$**
Pour que le cas $M = \lambda z.P$ du lemme de substitution se déroule sans $\alpha$-conversion supplémentaire (cas 6 de la substitution), le lieur $z$ doit être choisi tel qu'il n'entre en conflit avec aucune variable libre ou cible. Selon la convention de Barendregt, $z$ doit être fraîche, c'est-à-dire :
$$ z \neq x, \quad z \neq y, \quad z \notin FV(N), \quad z \notin FV(L) $$

**2. Rédaction du cas $M = \lambda z.P$**
Soit $M = \lambda z.P$ avec $z$ fraîche selon les critères ci-dessus.
- **Membre de gauche :**
$$(\lambda z.P)[x := N][y := L]$$
Puisque $z \neq x$ et $z \notin FV(N)$, la première substitution descend dans le corps (cas 5) :
$$= \lambda z.(P[x := N])[y := L]$$
Puisque $z \neq y$ et $z \notin FV(L)$, la seconde substitution descend également :
$$= \lambda z.(P[x := N][y := L])$$

- **Membre de droite :**
$$(\lambda z.P)[y := L][x := N[y := L]]$$
Puisque $z \neq y$ et $z \notin FV(L)$, la première substitution descend :
$$= \lambda z.(P[y := L])[x := N[y := L]]$$
Pour la seconde substitution, le terme à insérer est $N' = N[y := L]$. Puisque $z \notin FV(N)$ et $z \notin FV(L)$, on a $z \notin FV(N')$. De plus $z \neq x$. La substitution descend donc sans conflit :
$$= \lambda z.(P[y := L][x := N[y := L]])$$

- **Conclusion par hypothèse d'induction :**
Par l'hypothèse d'induction appliquée au sous-terme $P$, on a $P[x := N][y := L] \equiv_\alpha P[y := L][x := N[y := L]]$. L'abstraction $\lambda z$ préserve cette $\alpha$-équivalence.

**3. Rôle de la convention de Barendregt**
La convention de variables de Barendregt postule que les variables liées sont toujours choisies distinctes des variables libres du contexte. En supposant $z$ fraîche dès le départ, elle permet d'absorber les $\alpha$-conversions silencieuses : on évite systématiquement le cas 6 (renommage préventif) dans les étapes intermédiaires. Les égalités deviennent strictes (ou trivialement $\alpha$-équivalentes) sans avoir à expliciter de renommages de lieurs à chaque pas de la preuve.

### Exercice 3 — Anatomie de l'explosion

**1. Démonstration de la borne exacte pour $M = P \ Q$**
Soit $k$ le nombre d'occurrences libres de $x$ dans $M = P \ Q$. On a $k = k_P + k_Q$, où $k_P$ et $k_Q$ sont les occurrences dans $P$ et $Q$.
Par définition de la taille et de la substitution sur une application :
$$ |(P \ Q)[x := N]| = 1 + |P[x := N]| + |Q[x := N]| $$
En appliquant l'hypothèse d'induction sur $P$ et $Q$ :
$$ = 1 + \big(|P| + k_P(|N| - 1)\big) + \big(|Q| + k_Q(|N| - 1)\big) $$
En réorganisant les termes :
$$ = (1 + |P| + |Q|) + (k_P + k_Q)(|N| - 1) $$
Puisque $|M| = 1 + |P| + |Q|$ et $k = k_P + k_Q$, on obtient bien l'égalité exacte :
$$ |M[x := N]| = |M| + k(|N| - 1) $$

**2. Famille de termes $M_k$**
L'égalité démontrée ci-dessus est **exacte** pour tout terme du lambda-calcul, et non une simple borne supérieure. Toute famille de termes où $x$ apparaît $k$ fois atteint cette égalité. 
*Exemple :* La famille $M_k$ définie par l'auto-application successive $M_1 = x$, $M_2 = x \ x$, $M_3 = x \ x \ x$, etc. Pour $M_k$, on a $k$ occurrences de $x$ et $|M_k| = 2k - 1$. L'égalité $|M_k[x := N]| = (2k - 1) + k(|N| - 1)$ est toujours vérifiée.

**3. Construction d'un terme clos avec explosion de taille**
Cherchons un terme $(\lambda x. P) \ Q$ tel que le facteur de croissance soit $> 1,5$.
- Choisissons $P = x \ x$. On a $k = 2$ et $|P| = 3$.
- La taille avant réduction est $T_{avant} = 1 + |\lambda x.P| + |Q| = 1 + (1 + 3) + |Q| = 5 + |Q|$.
- La taille après réduction est $T_{apres} = |P[x := Q]| = |P| + k(|Q| - 1) = 3 + 2(|Q| - 1) = 2|Q| + 1$.
- On veut $\frac{2|Q| + 1}{5 + |Q|} > 1,5 \implies 2|Q| + 1 > 7,5 + 1,5|Q| \implies 0,5|Q| > 6,5 \implies |Q| > 13$.
- Choisissons $Q = \lambda y. y \ y \ y \ y \ y \ y \ y$ (7 occurrences de $y$). Sa taille est $|Q| = 1 + (2 \times 7 - 1) = 14$.
- **Terme clos proposé :** $(\lambda x. x \ x) \ (\lambda y. y \ y \ y \ y \ y \ y \ y)$
- **Calcul de taille :**
  - Avant : $5 + 14 = 19$ nœuds.
  - Après : $2(14) + 1 = 29$ nœuds.
  - Facteur : $29 / 19 \approx 1,526 > 1,5$. L'explosion est démontrée.

## Chapitre 4 — Bêta-réduction et confluence : le théorème de Church-Rosser

### Exercice 1 — Stratégies et garanties

## Exercice 1 : Stratégies et garanties

Rappels du chapitre : un **redex** est un terme de la forme $(\lambda x.P)Q$ ; la réduction en un pas est $\to_\beta$ ; la clôture réflexive et transitive est $\twoheadrightarrow_\beta$ ; la confluence (Church-Rosser) garantit l'existence d'un réduct commun, et l'unicité de la forme normale quand elle existe.

### Premier terme : $M_1 = (\lambda x.x\,x)(\lambda y.y)$

Le terme possède un seul redex, en racine : $(\lambda x.x\,x)(\lambda y.y)$.

**Chemin A (redex le plus à gauche / réduction externe d'abord).**

- Pas 1 : on contracte le redex racine. On substitue l'argument $\lambda y.y$ à $x$ dans le corps $x\,x$ :
$$M_1 \to_\beta (x\,x)[x:=\lambda y.y] = (\lambda y.y)(\lambda y.y).$$
- Pas 2 : le nouveau terme contient le redex $(\lambda y.y)(\lambda y.y)$ :
$$(\lambda y.y)(\lambda y.y) \to_\beta (y)[y:=\lambda y.y] = \lambda y.y.$$
$\lambda y.y$ ne contient aucun redex : c'est une forme normale. **Résultat : $\lambda y.y$ en 2 pas.**

**Chemin B (redex le plus à droite / réduction interne d'abord).**

L'argument $\lambda y.y$ est déjà une forme normale (corps = variable, aucun $(\lambda v.A)B$). Il n'existe donc **aucun redex interne** à contracter avant le redex racine. Le chemin B coïncide avec le chemin A :
$$M_1 \to_\beta (\lambda y.y)(\lambda y.y) \to_\beta \lambda y.y.$$

**Ce que la confluence garantit ici.**

- *Résultat final* : $\lambda y.y$ est l'**unique** forme normale atteignable (Corollaire 1, unicité). Les deux ordres de réduction convergent vers le même terme à alpha-équivalence près.
- *Ce qu'elle ne garantit pas* : la **terminaison de tous les chemins en général** (dans ce terme précis, tous les chemins terminent, mais la confluence ne l'aurait pas imposé pour un terme plus complexe) ; le **nombre de pas** (coût temporel) ; le **coût spatial** (taille des termes intermédiaires).

### Second terme : $M_2 = (\lambda x.\lambda y.x)\,a\,\Omega$ avec $\Omega = (\lambda x.x\,x)(\lambda x.x\,x)$

Par associativité gauche des applications : $M_2 = ((\lambda x.\lambda y.x)\,a)\,\Omega$.

**Chemin A (réduction gauche / externe).**

- Pas 1 : le redex le plus à gauche est $(\lambda x.\lambda y.x)\,a$ :
$$(\lambda x.\lambda y.x)\,a \to_\beta (\lambda y.x)[x:=a] = \lambda y.a,$$
d'où
$$M_2 \to_\beta (\lambda y.a)\,\Omega.$$
- Pas 2 : le redex $(\lambda y.a)\,\Omega$ se contracte. La variable $y$ n'apparaît **pas** dans le corps $a$ : l'argument $\Omega$ est jeté :
$$(\lambda y.a)\,\Omega \to_\beta a[y:=\Omega] = a.$$
$a$ est une variable : forme normale. **Résultat : $a$ en 2 pas.**

**Chemin B (réduction droite / interne).**

On choisit de réduire d'abord l'argument $\Omega$. Or $\Omega$ est la boucle paradigmatique :
$$\Omega \to_\beta (x\,x)[x:=\lambda x.x\,x] = (\lambda x.x\,x)(\lambda x.x\,x) = \Omega.$$
On obtient donc la suite infinie :
$$M_2 = ((\lambda x.\lambda y.x)\,a)\,\Omega \to_\beta ((\lambda x.\lambda y.x)\,a)\,\Omega \to_\beta ((\lambda x.\lambda y.x)\,a)\,\Omega \to_\beta \cdots$$
Ce chemin **diverge** : il n'atteint jamais $a$ ni aucune autre forme normale.

**Ce que la confluence garantit ici.**

- *Résultat final* : $a$ est forme normale. Si un chemin termine, la confluence (unicité des formes normales) impose qu'il produise $a$ ; il n'existe **pas** de forme normale alternative. Le chemin B, s'il avait pu s'arrêter, aurait nécessairement donné $a$.
- *Ce qu'elle ne garantit pas* : elle **ne force pas** le chemin B à terminer ; elle est aveugle au coût temporel (infini ici) ; elle **ne dicte aucun choix de stratégie** d'évaluation.

### Résultats finaux

- $M_1 = (\lambda x.x\,x)(\lambda y.y) \twoheadrightarrow_\beta \lambda y.y$ : forme normale unique, atteinte en 2 pas sur les deux chemins.
- $M_2 = (\lambda x.\lambda y.x)\,a\,\Omega \twoheadrightarrow_\beta a$ sur le chemin gauche (2 pas) ; le chemin droit **diverge**. La confluence garantit l'unicité de la destination $a$, pas l'existence d'un voyage fini sur chaque chemin.

### Exercice 2 — Vérification complète du diamant pour la réduction parallèle

## Exercice 2 : Vérification complète du diamant

**Énoncé à vérifier.** Pour tout terme $M$ et toutes réductions parallèles $M \Rightarrow M_1$, $M \Rightarrow M_2$, il existe $M_3$ tel que $M_1 \Rightarrow M_3$ et $M_2 \Rightarrow M_3$.

**Rappel des règles de $\Rightarrow$ (définition inductive du chapitre).**

1. **Variable :** $x \Rightarrow x$.
2. **Abstraction :** si $M \Rightarrow M'$, alors $\lambda x.M \Rightarrow \lambda x.M'$.
3. **Application :** si $M \Rightarrow M'$ et $N \Rightarrow N'$, alors $M\,N \Rightarrow M'\,N'$.
4. **Bêta parallèle :** si $M \Rightarrow M'$ et $N \Rightarrow N'$, alors $(\lambda x.M)N \Rightarrow M'[x:=N']$.

On procède par induction sur la structure de $M$ (et sur les dérivations de $M \Rightarrow M_1$ et $M \Rightarrow M_2$). Les cas sont traités exhaustivement ; les cas symétriques sont signalés.

### Cas 1 : $M = x$ (variable)

La seule règle applicable en racine est la règle 1 : $M_1 = x$ et $M_2 = x$. Posons $M_3 = x$. Par la règle 1, $M_1 \Rightarrow M_3$ et $M_2 \Rightarrow M_3$. Diamant trivial (zéro pas effectif).

### Cas 2 : $M = \lambda x.P$ (abstraction)

Seule la règle 2 s'applique en racine (les règles 3 et 4 portent sur des applications). Donc $M_1 = \lambda x.P_1$ avec $P \Rightarrow P_1$, et $M_2 = \lambda x.P_2$ avec $P \Rightarrow P_2$.

Par hypothèse d'induction sur $P$, il existe $P_3$ tel que $P_1 \Rightarrow P_3$ et $P_2 \Rightarrow P_3$.

Posons $M_3 = \lambda x.P_3$. Par la règle 2, $M_1 \Rightarrow M_3$ et $M_2 \Rightarrow M_3$.

### Cas 3 : $M = P\,Q$ (application), aucune contraction bêta parallèle en racine

Alors les deux côtés passent par la règle 3 : $M_1 = P_1\,Q_1$ avec $P \Rightarrow P_1$, $Q \Rightarrow Q_1$ ; $M_2 = P_2\,Q_2$ avec $P \Rightarrow P_2$, $Q \Rightarrow Q_2$.

Par hypothèse d'induction sur $P$ : il existe $P_3$ avec $P_1 \Rightarrow P_3$ et $P_2 \Rightarrow P_3$.
Par hypothèse d'induction sur $Q$ : il existe $Q_3$ avec $Q_1 \Rightarrow Q_3$ et $Q_2 \Rightarrow Q_3$.

Posons $M_3 = P_3\,Q_3$. Par la règle 3, $M_1 \Rightarrow M_3$ et $M_2 \Rightarrow M_3$.

*Remarque.* Si $M$ est de la forme $(\lambda x.P)Q$ mais que **ni** $M_1$ ni $M_2$ n'utilise la règle 4, on est exactement dans ce cas. Si l'un ou l'autre utilise la règle 4, voir les cas 4 et 5.

### Cas 4 : $M = (\lambda x.P)Q$ — cas croisé (règle 3 d'un côté, règle 4 de l'autre)

C'est le cas critique exigé par l'énoncé. Supposons, sans perte de généralité :

- $M \Rightarrow M_1$ par la **règle 3** (le redex racine n'est pas contracté) : $M_1 = (\lambda x.P_1)\,Q_1$ avec $P \Rightarrow P_1$ et $Q \Rightarrow Q_1$.
- $M \Rightarrow M_2$ par la **règle 4** (le redex racine est contracté, avec réduction parallèle du corps et de l'argument) : $M_2 = P_2[x:=Q_2]$ avec $P \Rightarrow P_2$ et $Q \Rightarrow Q_2$.

**Fermeture du diamant sur les sous-termes.** Par hypothèse d'induction sur $P$, il existe $P_3$ tel que $P_1 \Rightarrow P_3$ et $P_2 \Rightarrow P_3$. Par hypothèse d'induction sur $Q$, il existe $Q_3$ tel que $Q_1 \Rightarrow Q_3$ et $Q_2 \Rightarrow Q_3$.

**Candidat de jonction :** $M_3 = P_3[x:=Q_3]$.

**1. Fermeture depuis $M_1$.** On doit montrer $(\lambda x.P_1)Q_1 \Rightarrow P_3[x:=Q_3]$. Puisque $P_1 \Rightarrow P_3$ et $Q_1 \Rightarrow Q_3$, on applique directement la **règle 4** au redex racine de $M_1$ :
$$(\lambda x.P_1)Q_1 \Rightarrow P_3[x:=Q_3],$$
soit $M_1 \Rightarrow M_3$. Aucun lemme technique n'est nécessaire ici : on contracte encore un redex en racine.

**2. Fermeture depuis $M_2$.** On doit montrer $P_2[x:=Q_2] \Rightarrow P_3[x:=Q_3]$. On ne peut **plus** appliquer la règle 4 : la substitution $[x:=Q_2]$ est déjà effectuée, il n'y a plus de redex racine de forme $(\lambda x.\cdot)(\cdot)$ à contracter en racine de $M_2$. C'est exactement le rôle du **lemme de substitution** :

> **Lemme de substitution.** Si $P_2 \Rightarrow P_3$ et $Q_2 \Rightarrow Q_3$, alors $P_2[x:=Q_2] \Rightarrow P_3[x:=Q_3]$.

On a $P_2 \Rightarrow P_3$ et $Q_2 \Rightarrow Q_3$ par l'hypothèse d'induction ; le lemme donne donc $M_2 \Rightarrow M_3$.

**Justification de l'usage du lemme.** Sans ce lemme, la preuve s'arrêterait : la règle 4 ne s'applique qu'à un terme **encore sous forme de redex** $(\lambda x.M)N$, alors que $M_2$ est un terme **déjà substitué**. Le lemme établit que la relation $\Rightarrow$ est compatible avec la substitution — y compris dans le cas où la substitution **duplique** un réducte (cas $M = x$ du lemme : $x[x:=N] = N$) ou doit éviter la capture de variable (cas abstraction du lemme : $y \neq x$ et $y$ non libre dans $N, N'$). C'est cette compatibilité qui « commute » réduction parallèle et substitution.

Le cas symétrique ($M \Rightarrow M_1$ par la règle 4, $M \Rightarrow M_2$ par la règle 3) se traite identiquement en permutant les indices 1 et 2.

### Cas 5 : $M = (\lambda x.P)Q$ — deux réductions bêta parallèles (règle 4 des deux côtés)

$M_1 = P_1[x:=Q_1]$ avec $P \Rightarrow P_1$, $Q \Rightarrow Q_1$ ; $M_2 = P_2[x:=Q_2]$ avec $P \Rightarrow P_2$, $Q \Rightarrow Q_2$.

Par hypothèse d'induction sur $P$ et $Q$ : existent $P_3, Q_3$ avec $P_1 \Rightarrow P_3$, $P_2 \Rightarrow P_3$, $Q_1 \Rightarrow Q_3$, $Q_2 \Rightarrow Q_3$.

Posons $M_3 = P_3[x:=Q_3]$.

- Depuis $M_1$ : lemme de substitution ($P_1 \Rightarrow P_3$, $Q_1 \Rightarrow Q_3$) $\Rightarrow$ $P_1[x:=Q_1] \Rightarrow P_3[x:=Q_3]$, soit $M_1 \Rightarrow M_3$.
- Depuis $M_2$ : lemme de substitution ($P_2 \Rightarrow P_3$, $Q_2 \Rightarrow Q_3$) $\Rightarrow$ $M_2 \Rightarrow M_3$.

### Bilan

Tous les cas de la définition inductive sont traités. Dans chaque cas, le diamant se referme en **un seul** pas parallèle (pas de transitivité de $\Rightarrow$ nécessaire). Le lemme de substitution est **indispensable** dès qu'un côté a déjà contracté le redex racine (cas 4 depuis $M_2$, cas 5 depuis les deux côtés), car la substitution est alors déjà « consommée ».

**Résultat final :** la propriété du diamant est vérifiée pour $\Rightarrow$ (PROUVÉ), ce qui, via le lemme de bande et $\Rightarrow^* = \twoheadrightarrow_\beta$, établit la confluence de $\twoheadrightarrow_\beta$ (théorème de Church-Rosser).

### Exercice 3 — Non-égalité des booléens de Church

## Exercice 3 : Non-égalité des booléens de Church

**Définitions (chapitre).** $\text{true} = \lambda x.\lambda y.x$ et $\text{false} = \lambda x.\lambda y.y$.

### Étape 1 : ce sont des formes normales

Un redex est un terme de la forme $(\lambda v.A)B$. Or :
- $\text{true} = \lambda x.\lambda y.x$ : les sous-termes sont $\lambda y.x$ et les variables $x, y$ ; aucune sous-expression n'est une application de forme $(\lambda v.A)B$.
- $\text{false} = \lambda x.\lambda y.y$ : idem.

Donc aucun des deux termes ne peut être réduit : $\text{true}$ et $\text{false}$ sont des **formes normales**.

### Étape 2 : elles ne sont pas alpha-équivalentes

L'alpha-équivalence préserve la **structure de liaisons**. En $\text{true}$, le corps de l'abstraction interne est la variable **liée en premier** (celle de $\lambda x$) ; en $\text{false}$, c'est la variable **liée en second** (celle de $\lambda y$). Les arbres syntaxiques ne sont pas identiques à alpha-équivalence près :
$$\text{true} \not\equiv \text{false}.$$

### Étape 3 : déduction de $\text{true} \neq_\beta \text{false}$ par la confluence

On utilise le lemme standard qui découle du théorème de Church-Rosser pour l'égalité bêta $=_\beta$ :

> Si $M =_\beta N$, alors il existe un terme $Z$ tel que $M \twoheadrightarrow_\beta Z$ et $N \twoheadrightarrow_\beta Z$ (réduct commun).

**Raisonnement par l'absurde.** Supposons $\text{true} =_\beta \text{false}$. Par le lemme, il existerait $Z$ avec
$$\text{true} \twoheadrightarrow_\beta Z \quad \text{et} \quad \text{false} \twoheadrightarrow_\beta Z.$$
Or $\text{true}$ et $\text{false}$ sont des formes normales : la seule suite possible de $\to_\beta$ est la **suite vide** (clôture réflexive de $\twoheadrightarrow_\beta$). Donc nécessairement
$$Z \equiv \text{true} \quad \text{et} \quad Z \equiv \text{false},$$
d'où $\text{true} \equiv \text{false}$ à alpha-équivalence près. Cela contredit l'étape 2.

**Conclusion (PROUVÉ) :** $\text{true} \neq_\beta \text{false}$.

*Variante via l'unicité des formes normales (Corollaire 1).* La confluence implique que deux formes normales $\beta$-égales doivent être alpha-équivalentes : si $\text{true} =_\beta \text{false}$, le réduct commun $Z$ serait une forme normale égale aux deux, ce qui force $\text{true} \equiv \text{false}$. Même contradiction.

### Pourquoi cette preuve serait impossible sans confluence

La clé de la preuve est le lemme « $=_\beta$ implique réduct commun », une **conséquence directe** de Church-Rosser. Sans confluence :

1. On ne pourrait pas conclure que $\text{true}$ et $\text{false}$ ont un réduct commun : une suite de réductions et d'expansions pourrait relier deux formes normales distinctes sans jamais converger vers un terme unique.
2. On aurait alors $\text{true} =_\beta \text{false}$ (ou plus généralement $K =_\beta K_*$ avec $K = \lambda x.\lambda y.x$, $K_* = \lambda x.\lambda y.y$) sans contradiction : le système serait **trivial** (« tout vaut tout »).
3. Dans un système trivial, n'importe quelle proposition serait démontrable, y compris son contraire : le lambda-calcul cesserait d'encoder des distinctions logiques (par exemple les booléens de Church du chapitre 7).

La confluence est donc le **gardien de la cohérence** : elle garantit que l'égalité bêta ne fusionne pas des formes normales structurellement différentes.

### Exercice 4 — Réfutation d'une idée reçue : la confluence n'implique pas la terminaison (RÉFUTÉ)

## Exercice 4 : Réfutation d'une idée reçue (RÉFUTÉ)

**Énoncé à réfuter :** « Puisque le lambda-calcul est confluent, tout terme finit par atteindre une forme normale si on le réduit assez longtemps. »

**Statut : RÉFUTÉ.**

### Contre-exemple formel principal

Soit le terme paradigmatique de divergence :
$$\Omega = (\lambda x.x\,x)(\lambda x.x\,x).$$

*Étape 1 : contraction.* Le seul redex de $\Omega$ est $\Omega$ lui-même. En un pas :
$$\Omega \to_\beta (x\,x)[x := \lambda x.x\,x] = (\lambda x.x\,x)(\lambda x.x\,x) = \Omega.$$

*Étape 2 : boucle.* Par conséquent :
$$\Omega \to_\beta \Omega \to_\beta \Omega \to_\beta \cdots$$

*Étape 3 : absence de forme normale.* Une forme normale est un terme sans redex, donc non réductible. Or tout réduct de $\Omega$ est encore $\Omega$, qui contient un redex. **Aucune** forme normale n'est atteignable depuis $\Omega$, quelle que soit la durée du calcul. « Réduire assez longtemps » ne suffit jamais.

### Contre-exemple secondaire : forme normale accessible, mais divergence possible

Soit $K = \lambda x.\lambda y.x$ et considérons $K\,a\,\Omega$, c'est-à-dire $((\lambda x.\lambda y.x)\,a)\,\Omega$.

- **Chemin externe :** $K\,a\,\Omega \to_\beta (\lambda y.a)\,\Omega \to_\beta a$ (2 pas, $y$ non libre dans $a$). Forme normale $a$ atteinte.
- **Chemin interne :** $K\,a\,\Omega \to_\beta K\,a\,\Omega \to_\beta \cdots$ en contractant d'abord $\Omega$ : divergence infinie.

Ici la confluence est **respectée** ($a$ est l'unique forme normale ; le chemin divergent ne produit aucune forme normale concurrente), mais « réduire assez longtemps » sur le chemin interne ne mène jamais à $a$.

### Nom de l'erreur de raisonnement

L'erreur est une **confusion entre deux propriétés distinctes** :

| Propriété | Nature | Formulation |
|---|---|---|
| **Confluence** (Church-Rosser) | *Conditionnelle*, de convergence | **Si** $M$ admet des formes normales $N_1, N_2$ atteignables, alors $N_1 \equiv N_2$ ; les chemins convergent. |
| **Terminaison** (normalisation forte) | *Absolue*, d'existence | **Tout** chemin de réduction depuis $M$ est fini ; $M$ admet toujours une forme normale. |

L'énoncé confond « la destination est unique si elle existe » (confluence) avec « la destination existe nécessairement et tout chemin y mène » (terminaison). Le lambda-calcul pur possède la première propriété, **pas** la seconde : $\Omega$ est confluent (trivialement : un seul chemin, en boucle) mais n'est pas normalisable.

### Résultat final

- **Statut : RÉFUTÉ.**
- **Contre-exemple :** $\Omega = (\lambda x.x\,x)(\lambda x.x\,x)$, avec $\Omega \to_\beta \Omega \to_\beta \cdots$, aucune forme normale.
- **Erreur logique :** confusion entre la propriété **conditionnelle** de convergence (confluence) et la propriété **absolue** de terminaison (normalisation forte). La confluence garantit l'unicité de la destination, pas l'existence du voyage.

### Exercice 6 — Chemins distincts et diagramme de rejoint

## Exercice 6 : Chemins distincts et diagramme de rejoint

**Terme :** $M = (\lambda x. x\,x)\,((\lambda y. y)\,z)$.

Le terme contient deux redexes : le redex **racine** $(\lambda x. x\,x)\,((\lambda y.y)z)$ et le redex **interne** $(\lambda y.y)z$ (situé dans l'argument).

### Chemin 1 : réduction externe (redex racine d'abord)

- **Pas 1 :** on contracte le redex racine, en substituant l'argument $(\lambda y.y)z$ à $x$ dans le corps $x\,x$ (la substitution **duplique** l'argument) :
$$M \to_\beta ((\lambda y.y)z)\,((\lambda y.y)z) =: M_1.$$
- **Pas 2 :** on réduit le redex de gauche de $M_1$ :
$$M_1 \to_\beta z\,((\lambda y.y)z) =: M_1'.$$
- **Pas 3 :** on réduit le redex restant (à droite) :
$$M_1' \to_\beta z\,z =: M_3.$$

Depuis $M_1$, il faut donc **2 pas** pour atteindre $z\,z$. (On peut aussi contracter d'abord le redex de droite de $M_1$ : $M_1 \to ((\lambda y.y)z)\,z \to z\,z$, toujours 2 pas.)

### Chemin 2 : réduction interne (redex interne d'abord)

- **Pas 1 :** on contracte le redex interne $(\lambda y.y)z$ dans l'argument du terme (contexte $(\lambda x. x\,x)\,[\cdot]$) :
$$M \to_\beta (\lambda x. x\,x)\,z =: M_2.$$
- **Pas 2 :** on contracte le redex racine de $M_2$ :
$$M_2 \to_\beta (x\,x)[x:=z] = z\,z =: M_3.$$

Depuis $M_2$, il faut **1 seul pas** pour atteindre $z\,z$.

### Vérification de la confluence : diagramme de rejoint

Les deux chemins distincts convergent vers le même terme $M_3 = z\,z$ :

$$\begin{array}{ccc}
M & \xrightarrow{\ \to_\beta\ } & M_1 = ((\lambda y.y)z)((\lambda y.y)z) \\
\downarrow{\scriptstyle\to_\beta} & & \downarrow{\scriptstyle\twoheadrightarrow_\beta\ (2\ \text{pas})} \\
M_2 = (\lambda x. x\,x)\,z & \xrightarrow{\ \to_\beta\ } & M_3 = z\,z
\end{array}$$

C'est-à-dire :

$$M \to_\beta M_1 \twoheadrightarrow_\beta z\,z \qquad \text{et} \qquad M \to_\beta M_2 \to_\beta z\,z.$$

**Points de vérification :**

1. **Le diamant en un seul pas est brisé** : $M_2$ atteint $z\,z$ en 1 pas, mais $M_1$ exige 2 pas. Il n'existe pas de $M_3$ tel que $M_1 \to_\beta M_3$ et $M_2 \to_\beta M_3$ avec un unique $\to_\beta$ de chaque côté. C'est précisément pour cela que le chapitre introduit la réduction parallèle $\Rightarrow$ (qui referme le diamant en un seul pas) avant de démontrer la confluence de $\twoheadrightarrow_\beta$.
2. **La confluence de $\twoheadrightarrow_\beta$ est respectée** : $M_1 \twoheadrightarrow_\beta z\,z$ et $M_2 \twoheadrightarrow_\beta z\,z$ avec $z\,z$ commun.
3. **$z\,z$ est bien une forme normale** : $z$ est une variable ; une application de deux variables n'est pas un redex de la forme $(\lambda v.A)B$. Par l'unicité des formes normales, $z\,z$ est la **seule** forme normale atteignable depuis $M$.

### Résultat final

Deux chemins de réduction distincts :
- externe : $M \to_\beta ((\lambda y.y)z)((\lambda y.y)z) \to_\beta z\,((\lambda y.y)z) \to_\beta z\,z$ ;
- interne : $M \to_\beta (\lambda x. x\,x)\,z \to_\beta z\,z$.

Ils se rejoignent en $z\,z$ : le diagramme se referme, confirmant la confluence de $\twoheadrightarrow_\beta$ sur cet exemple, malgré l'échec du diamant en un pas pour $\to_\beta$.

### Exercice 7 — Absence de forme normale pour $M' = (\lambda x. x\,x)(\lambda x. x\,x)\,z$

## Exercice 7 : Absence de forme normale

**Terme :** $M' = (\lambda x. x\,x)\,((\lambda x. x\,x)\,z)$ ? Non — l'énoncé s'écrit, avec l'associativité gauche des applications :
$$M' = (\lambda x. x\,x)\,(\lambda x. x\,x)\,z = \big((\lambda x. x\,x)(\lambda x. x\,x)\big)\,z = \Omega\,z,$$
où $\Omega = (\lambda x. x\,x)(\lambda x. x\,x)$.

### Étape 1 : identification des redexes de $M'$

Parcourons l'arbre syntaxique de $M' = \Omega\,z$ :

- $\Omega = (\lambda x. x\,x)(\lambda x. x\,x)$ est un **redex** (forme $(\lambda v.A)B$ avec $v = x$, $A = x\,x$, $B = \lambda x. x\,x$).
- Chaque sous-terme $\lambda x. x\,x$ est une abstraction dont le corps $x\,x$ est une application de deux variables : **pas un redex**.
- $z$ est une variable : **pas un redex**.
- L'application externe $\Omega\,z$ n'est **pas** un redex, car $\Omega$ est une *application* et non une *abstraction* : la forme $(\lambda v.A)B$ n'est pas vérifiée en racine.

**Conclusion : l'unique redex de $M'$ est le sous-terme $\Omega$.**

### Étape 2 : $\Omega$ se réduit à lui-même

En un pas de bêta :
$$\Omega = (\lambda x. x\,x)(\lambda x. x\,x) \to_\beta (x\,x)[x := \lambda x. x\,x] = (\lambda x. x\,x)(\lambda x. x\,x) = \Omega.$$

La substitution duplique $\lambda x. x\,x$ dans $x\,x$ et on retrouve exactement le même terme.

### Étape 3 : boucle infinie sur $M'$

Puisque l'unique redex de $M'$ est $\Omega$, et que $\Omega \to_\beta \Omega$, toute réduction en un pas de $M'$ (contexte $[\cdot]\,z$) redonne $M'$ :
$$M' = \Omega\,z \to_\beta \Omega\,z = M' \to_\beta \Omega\,z \to_\beta \cdots$$

Formellement, on peut aussi le voir comme : toute suite de réductions de $M'$ ne peut que réduire l'unique redex disponible, qui se reconstitue à l'identique à chaque pas. Aucun terme de la suite n'est dépourvu de redex.

### Étape 4 : conclusion

Une forme normale est un terme **non réductible**. Or tout réduct accessible depuis $M'$ contient encore le redex $\Omega$. Donc $M'$ **n'a pas de forme normale** : aucune suite finie de pas de $\to_\beta$ (ni longue ni courte) ne permet d'atteindre un terme sans redex.

**Remarque sur la confluence.** Cet exemple ne contredit pas le théorème de Church-Rosser : la confluence est une propriété **conditionnelle** (si des formes normales existent, elles sont uniques) ; elle ne garantit pas l'**existence** d'une forme normale. Ici, le terme est confluent (en un sens trivial : tous les chemins « bouclent » sur le même terme $M'$), mais il diverge. L'unique sous-terme $\Omega$ crée la boucle infinie qui empêche toute normalisation, conformément à l'indication de correction.

### Résultat final

$M' = (\lambda x. x\,x)(\lambda x. x\,x)\,z = \Omega\,z$ **n'a pas de forme normale**, car $\Omega \to_\beta \Omega$ et $\Omega$ est son unique redex : $M' \to_\beta M' \to_\beta M' \to_\beta \cdots$.

## Chapitre 5 — Stratégies d'évaluation : choisir l'ordre des redexes

### Exercice 1 — Divergence et terminaison

**1. Écriture explicite du terme**

Soit $K' = \lambda x. \lambda y. y$ (une variante de $K$ qui jette son premier argument et retourne le second). Soit $\Omega = (\lambda w. w w)(\lambda w. w w)$ le terme qui diverge. Soit $I = \lambda z. z$ l'identité.
Nous posons le terme $M = K' \Omega I$, qui s'écrit avec les parenthèses explicites : $M = ((\lambda x. \lambda y. y) \Omega) I$.

**2. Séquence de réduction par ordre normal (gauche-extérieur)**

L'ordre normal cherche le redex le plus à gauche et le plus externe.
- **Étape 1 :** Le redex le plus externe est $(\lambda x. \lambda y. y) \Omega$. On l'applique. La variable $x$ n'apparaissant pas dans le corps $\lambda y. y$, l'argument $\Omega$ est purement et simplement jeté.
$$((\lambda x. \lambda y. y) \Omega) I \to (\lambda y. y) I$$
- **Étape 2 :** Le nouveau redex externe est $(\lambda y. y) I$. On l'applique.
$$(\lambda y. y) I \to I$$
Le terme $I$ (soit $\lambda z. z$) est une abstraction sans redex interne. C'est la forme normale. L'ordre normal termine en exactement 2 pas.

**3. Divergence de l'ordre applicatif (gauche-intérieur)**

L'ordre applicatif exige d'évaluer les arguments d'une application avant d'appliquer la fonction. Le terme est $((\lambda x. \lambda y. y) \Omega) I$. Pour évaluer cette application principale, il faut d'abord évaluer la partie fonction, soit $(\lambda x. \lambda y. y) \Omega$.
Pour évaluer $(\lambda x. \lambda y. y) \Omega$, l'ordre applicatif exige d'évaluer l'argument $\Omega$ avant de faire la substitution.
Or, $\Omega = (\lambda w. w w)(\lambda w. w w)$. Son évaluation donne :
$$\Omega \to (\lambda w. w w)(\lambda w. w w) \to \dots$$
L'évaluateur entre dans une boucle infinie en tentant de réduire $\Omega$ à une forme normale (qui n'existe pas). L'application de $K'$ n'a jamais lieu. L'ordre applicatif diverge.

### Exercice 2 — Déterminisme et formes normales de tête

**1. Vérification de la preuve de l'Énoncé A (Déterminisme)**

La preuve repose sur l'unicité de la décomposition de tête. Tout terme $M$ s'écrit de manière unique $\lambda x_1 \dots x_n. H M_1 \dots M_k$.
- Si $H$ est une variable $y$, la tête est bloquée par une variable. Il n'y a aucun redex de tête. La réduction de tête faible ($\to_{wh}$) ne peut s'appliquer. Le déterminisme est trivialement vérifié (zéro choix possible).
- Si $H$ est une abstraction $(\lambda x. P)$, alors le terme est de la forme $\lambda x_1 \dots x_n. (\lambda x. P) M_1 M_2 \dots M_k$. Le sous-terme $(\lambda x. P) M_1$ est l'unique redex de tête, car il est le plus externe et n'est protégé par aucune autre abstraction que celles de la racine. Sa contraction produit un unique terme : $\lambda x_1 \dots x_n. P[x := M_1] M_2 \dots M_k$. L'unicité du résultat garantit le déterminisme.

**2. Exhiber un terme en forme normale de tête mais pas en forme normale complète**

Considérons le terme $M = \lambda x. x ((\lambda y. y) z)$.
- **Forme normale de tête :** Le terme commence par une abstraction $\lambda x$. La réduction de tête faible ne pénètre jamais sous les abstractions. De plus, le corps est $x ((\lambda y. y) z)$, dont la tête est la variable $x$. Il n'y a donc pas de redex de tête. La réduction de tête faible s'arrête immédiatement : $M$ est en forme normale de tête.
- **Pas en forme normale complète :** Le sous-terme $(\lambda y. y) z$ est un redex (une application d'une abstraction à un argument). $M$ n'est donc pas en forme normale complète.

**3. Identification et explication des redexes ignorés**

Le redex restant est $(\lambda y. y) z$. Il se trouve à l'intérieur du corps d'une abstraction ($\lambda x. \dots$) et en position d'argument de la variable de tête $x$.
La réduction de tête faible les ignore pour deux raisons cumulatives définies par son contrat :
1. Elle ne réduit jamais sous les abstractions (elle s'arrête dès qu'elle rencontre un $\lambda$ en position externe).
2. Même si elle pénétrait dans le corps, elle ne réduit pas les arguments d'une variable de tête (ici $x$), car ces arguments ne peuvent pas interagir avec la tête pour créer un nouveau redex de tête. C'est la limite de précision de l'appel par nom : on obtient une enveloppe stable, mais le contenu reste non évalué.

### Exercice 3 — Protocole expérimental

**Protocole expérimental attendu (Démarche et analyse)**

*Note : Cet exercice est expérimental. Aucune mesure chiffrée n'est inventée ici. Le corrigé décrit la démarche rigoureuse attendue, les observations théoriques et les pièges à éviter.*

**1. Implémentation des stratégies**
- **Ordre normal pur et ordre applicatif pur :** Utiliser une représentation arborescente (AST). La substitution se fait par copie physique des sous-arbres.
- **Appel par nécessité :** Introduire des nœuds de type "thunk" (pointeurs). Lors de la première évaluation d'un thunk, son résultat remplace le nœud pointé (mutation/mémoïsation) pour éviter les réévaluations.

**2. Familles de termes à définir**
1. $K I \Omega$ (ou $(\lambda x. \lambda y. y) \Omega I$) : test de terminaison face à un argument divergent.
2. $(\lambda x. x x x) (\lambda y. y)$ : test d'explosion de la taille (duplication).
3. Addition d'entiers de Church (ex: $\text{plus } \overline{2} \overline{3}$) : test de calcul utile et itératif.
4. $Y (\lambda f. \lambda x. f x)$ : test de divergence contrôlée (génération infinie de couches).
5. $K I P$ où $P$ est un terme lourd (ex: $\overline{100}$) : test de coût de substitution inutile.

**3. Mesures et observations théoriques attendues**
- **Nombre de pas :** L'ordre normal et l'appel par nécessité auront un nombre de pas très proche (et minimal sur les familles 1 et 5). L'ordre applicatif divergera sur les familles 1 et 4 (nombre de pas infini).
- **Taille maximale du terme :** L'ordre normal pur subira une explosion exponentielle de la taille de l'AST sur la famille 2 (à cause de la copie de $P$ lors de $(\lambda x. x x x) P \to P P P$). L'appel par nécessité maintiendra une taille de graphe quasi constante grâce au partage.
- **Mémoire allouée :** L'ordre applicatif aura une empreinte mémoire faible tant qu'il ne diverge pas. L'appel par nécessité allouera de la mémoire pour les thunks, mais restera linéaire par rapport à la taille du terme initial.

**4. Analyse des compromis et erreurs fréquentes**
- **Erreur fréquente 1 :** Compter la substitution en ordre normal comme une opération $O(1)$. En réalité, copier un AST de taille $N$ prend un temps $O(N)$. Le nombre de pas bêta n'est pas le temps réel.
- **Erreur fréquente 2 :** Oublier de mettre à jour les thunks (mémoïsation) dans l'implémentation de l'appel par nécessité, ce qui le dégrade en un simple appel par nom avec explosion du nombre de pas.
- **Erreur fréquente 3 :** Ne pas détecter les boucles infinies dans l'ordre applicatif (familles 1 et 4), ce qui fait planter l'interpréteur par épuisement de la pile d'appel au lieu de mesurer une divergence propre.

**Conclusion du protocole :** L'expérience confirme que le choix de la stratégie est un compromis économique. L'ordre normal achète la terminaison au prix de la mémoire (taille). L'ordre applicatif achète la prédictibilité de la substitution au prix de la terminaison. L'appel par nécessité utilise la mémoire (pointeurs) pour acheter du temps et préserver la terminaison.

### Exercice 4 — L'idée de la normalisation gauche (CONNU)

## Corrigé — Exercice 4 : L'idée de la normalisation gauche (CONNU)

**Statut de l'énoncé : CONNU (Barendregt 1984).**

**Théorème visé :** si un terme $M$ possède une forme normale, alors la stratégie de l'ordre normal (gauche-extérieur) termine et produit cette forme normale. Autrement dit, l'ordre normal est une stratégie normalisante : si une réponse existe, il la trouve.

### Réponse modèle — exactement dix lignes

1. Le théorème de normalisation gauche a pour statut CONNU (Barendregt 1984).
2. Son idée de preuve consiste à décomposer toute réduction en deux phases : la réduction de tête et la réduction interne.
3. La réduction de tête ne traite que le redex de tête ; elle stabilise la « colonne vertébrale » du terme sans pénétrer sous les abstractions ni dans les arguments.
4. On montre d'abord que si une forme normale existe, cette réduction de tête termine nécessairement (théorème de normalisation de tête).
5. Vient ensuite le théorème de standardisation : toute séquence de pas bêta $M \to^* N$ peut être réordonnée en une séquence standard, de gauche à droite et de l'extérieur vers l'intérieur.
6. On peut donc toujours réorganiser le calcul pour effectuer toutes les réductions de tête avant toutes les réductions internes.
7. Or l'ordre normal suit exactement cette discipline gauche-extérieur : il sature la tête avant de plonger dans les arguments.
8. Par conséquent, si une forme normale existe, la stratégie de l'ordre normal ne peut pas la manquer : elle termine et la produit.
9. Il s'agit ici d'une idée de preuve et non d'une preuve formelle complète.
10. La démonstration rigoureuse exige une combinatoire complexe des résidus de réduction pour garantir que les permutations de pas terminent toujours et ne créent pas de nouvelles divergences (Barendregt 1984).

### Lecture pédagogique des dix lignes

- **Lignes 1–2 :** on annonce le statut et le plan (décomposition en deux phases). Rien n'est encore démontré, on expose l'architecture de l'argument.
- **Lignes 3–4 :** première phase. La réduction de tête (unique et déterministe, cf. Énoncé A) ne regarde que le redex de tête $(\lambda x. P) Q$ de la forme $\lambda x_1 \dots x_n. (\lambda x. P) Q M_1 \dots M_k$. L'hypothèse « si une forme normale existe » est essentielle : sans elle, la réduction de tête peut diverger (ex. $\Omega$).
- **Lignes 5–8 :** seconde phase. Le théorème de standardisation (statut CONNU) permet de réordonner n'importe quelle séquence aboutissant à la forme normale en une séquence standard ; l'ordre normal est précisément cette discipline. D'où la conclusion : $M \to_{\text{normal}}^* N$ où $N$ est la forme normale de $M$.
- **Lignes 9–10 :** éthique de la transmission : on distingue nettement l'idée (accessible) de la preuve formelle (complexe, non donnée ici).

### Critères d'une bonne réponse

1. **Exactement dix lignes** (ni plus, ni moins), lisibles par un informaticien non spécialiste : pas de jargon non expliqué (résidus, permutation de pas) sans glose.
2. **Présence explicite** d'une phrase du type : il s'agit d'une *idée* de preuve et non d'une preuve formelle complète.
3. **Citation du statut** : CONNU, avec la référence Barendregt 1984.
4. **Les deux phases** apparaissent clairement : réduction de tête (stabilisation de la racine) puis réduction interne (arguments).
5. **Le rôle du théorème de standardisation** est mentionné : réordonner toute séquence menant à la forme normale en une séquence standard.
6. **L'hypothèse de départ est conservée** : « si une forme normale existe » (on ne prouve pas que tout terme termine).
7. **La conclusion est correcte** : l'ordre normal termine et produit la forme normale ; il ne « trouve pas » une forme normale qui n'existe pas.
8. **Cohérence avec le chapitre** : pas d'invention de référence, pas de prétention à une démonstration complète.

### Erreurs fréquentes

- Écrire 9 ou 11 lignes (compter les sauts de ligne, pas les paragraphes).
- Omettre la phrase « idée de preuve et non preuve formelle » ou citer un autre statut que CONNU (Barendregt 1984).
- Confondre le théorème avec la confluence de Church-Rosser : la confluence dit que tous les chemins mènent au même résultat *si le calcul termine* ; la normalisation gauche dit que l'ordre normal *termine* dès qu'une forme normale existe.
- Affirmer que l'ordre normal termine sur *tout* terme : faux ($\Omega$ diverge en ordre normal) ; l'hypothèse « si une forme normale existe » est indispensable.
- Présenter l'idée comme une démonstration complète, ou affirmer que la preuve formelle est donnée dans le chapitre (elle ne l'est pas : elle exige la combinatoire des résidus).
- Utiliser un vocabulaire de spécialiste sans le rendre accessible (c'est explicitement exigé dans l'énoncé).

**Résultat final :** la réponse modèle ci-dessus (10 lignes exactement) respecte le cahier des charges : statut CONNU (Barendregt 1984), idée de preuve en deux phases + standardisation, mention explicite que ce n'est pas une preuve formelle complète.

## Chapitre 6 — Normalisation, divergence, limites

### Exercice 1 — Divergence et normalisation

**1. Divergence de $\Omega$**

Le terme est défini par $\Omega = (\lambda x. x \, x)(\lambda x. x \, x)$.

- **Recherche des redexes :** L'unique redex de ce terme est le terme lui-même, car il s'agit d'une application dont l'opérateur est une abstraction $\lambda x. x \, x$.
- **Réduction :** En appliquant la règle de bêta-réduction, on substitue l'argument $(\lambda x. x \, x)$ à la variable $x$ dans le corps $x \, x$. On obtient :
$$ \Omega \to_\beta (\lambda x. x \, x)(\lambda x. x \, x) = \Omega $$
- **Conclusion :** La seule suite de réduction possible est $\Omega \to_\beta \Omega \to_\beta \Omega \dots$, qui est infinie. Le terme ne peut jamais être réduit en un terme ne contenant aucun redex. Par définition, $\Omega$ n'admet donc aucune forme normale. $\blacksquare$

**2. Terme faiblement normalisant mais non fortement normalisant**

Considérons le terme $T = (\lambda x. y) \, \Omega$, où $y$ est une variable libre.

- **Normalisation faible (WN) :** Il existe au moins une suite de réduction finie menant à une forme normale. Si nous réduisons le redex de tête (l'application principale), nous obtenons :
$$ T = (\lambda x. y) \, \Omega \to_\beta y $$
Le terme $y$ est une variable, il ne contient aucun redex : c'est une forme normale. Puisqu'il existe une suite finie aboutissant à une forme normale, $T$ est faiblement normalisant.

- **Absence de normalisation forte (non-SN) :** Pour qu'un terme soit fortement normalisant, *toutes* les suites de réduction doivent être finies. Or, nous pouvons choisir de réduire le redex interne $\Omega$ au lieu du redex de tête :
$$ T = (\lambda x. y) \, \Omega \to_\beta (\lambda x. y) \, \Omega \to_\beta (\lambda x. y) \, \Omega \dots $$
Cette suite de réduction est infinie. Puisqu'il existe au moins une suite de réduction infinie, $T$ n'est pas fortement normalisant. $\blacksquare$

### Exercice 2 — Famille d'explosion de taille

**1. Résolution de la récurrence et preuve de la borne**

La taille de la forme normale $y_n$ est régie par la récurrence : $|y_0| = 1$ et $|y_k| = 1 + 2|y_{k-1}|$ pour $k \ge 1$.

- **Point fixe :** On cherche le point fixe de l'application $f(X) = 1 + 2X$. En résolvant $X = 1 + 2X$, on trouve $X = -1$.
- **Suite auxiliaire :** Posons $u_k = |y_k| - (-1) = |y_k| + 1$. 
Calculons $u_k$ :
$$ u_k = |y_k| + 1 = (1 + 2|y_{k-1}|) + 1 = 2(|y_{k-1}| + 1) = 2u_{k-1} $$
La suite $u_k$ est donc une suite géométrique de raison $2$.
- **Condition initiale :** $u_0 = |y_0| + 1 = 1 + 1 = 2$.
- **Terme général :** $u_k = u_0 \times 2^k = 2 \times 2^k = 2^{k+1}$.
- **Conclusion pour $|y_k|$ :** $|y_k| = u_k - 1 = 2^{k+1} - 1$.

Pour le terme $t_n = M_n \, y$, la réduction gauche-extérieur s'effectue en exactement $n$ pas et aboutit à la forme normale $y_n$. Sa taille est $|y_n| = 2^{n+1} - 1$.
Puisque $2^{n+1} - 1 = 2 \cdot 2^n - 1$, on a bien une croissance de la forme $2^{\Theta(n)}$ (avec $c_1 = c_2 = 1$ pour la définition asymptotique). $\blacksquare$

**2. Vérification numérique et démarche expérimentale**

- **Démarche attendue :** L'implémentation nécessite de définir un type algébrique pour l'arbre syntaxique (AST) du lambda-calcul (variables, abstractions, applications). La réduction gauche-extérieur (stratégie normale) doit être programmée avec une fonction de substitution prenant garde à la capture de variables (via renommage ou indices de De Bruijn). À chaque pas, on compte les nœuds de l'AST résultant.
- **Valeurs théoriques observables :** Pour $n$ allant de 1 à 12, le nombre de pas de réduction est exactement $n$, et la taille de la forme normale (en nombre de nœuds) suit la suite $2^{n+1}-1$ :
  - $n=1 : 3$ nœuds
  - $n=2 : 7$ nœuds
  - $n=3 : 15$ nœuds
  - $n=4 : 31$ nœuds
  - $n=5 : 63$ nœuds
  - $n=6 : 127$ nœuds
  - $n=7 : 255$ nœuds
  - $n=8 : 511$ nœuds
  - $n=9 : 1023$ nœuds
  - $n=10 : 2047$ nœuds
  - $n=11 : 4095$ nœuds
  - $n=12 : 8191$ nœuds
- **Ce qu'on doit observer et pourquoi :** Le nombre de pas croît linéairement ($O(n)$), tandis que l'occupation mémoire de l'AST croît exponentiellement. Pour $n \le 12$, la taille maximale (8191 nœuds) reste tout à fait gérable pour un allocateur mémoire moderne, l'expérience se termine donc instantanément.
- **Erreurs fréquentes et limites :** 
  1. *Capture de variable :* Si la substitution n'est pas hygiénique, les variables libres peuvent être capturées, faussant l'AST.
  2. *Explosion mémoire (saturation) :* Si l'étudiant tente de pousser l'expérience vers $n = 30$, la taille théorique $2^{31}-1 \approx 2 \times 10^9$ nœuds provoquera un dépassement de mémoire (OOM) ou un temps de calcul prohibitif. Cela illustre physiquement le coût de la substitution pure sans mécanisme de partage (graphes de réduction). $\blacksquare$

### Exercice 3 — Non-définissabilité interne

**Preuve de la non-définissabilité interne de la terminaison**

**Hypothèse :** Supposons par l'absurde qu'il existe un terme clos $H$ tel que pour tout terme clos $M$ :
- Si $M$ admet une forme normale, alors $H \, M \to^* \text{true}$.
- Si $M$ n'admet pas de forme normale, alors $H \, M \to^* \text{false}$.
(où $\text{true} = \lambda t. \lambda f. t$ et $\text{false} = \lambda t. \lambda f. f$).

**Construction du terme diagonal $D$ :**
Le lambda-calcul pur ne permet pas l'auto-référence directe. Nous utilisons donc le combinateur de point fixe de Curry : 
$$ Y = \lambda f. (\lambda x. f \, (x \, x)) \, (\lambda x. f \, (x \, x)) $$
Définissons la fonctionnelle $F$ qui attend un terme $d$ et interroge $H$ sur ce terme :
$$ F = \lambda d. (H \, d) \, \Omega \, I $$
où $\Omega$ est le terme divergent et $I = \lambda x. x$ est l'identité.
Posons $D = Y \, F$. Par la propriété fondamentale du combinateur $Y$, on a $Y \, F =_\beta F \, (Y \, F)$, ce qui donne :
$$ D =_\beta F \, D = (\lambda d. (H \, d) \, \Omega \, I) \, D \to_\beta (H \, D) \, \Omega \, I $$

**Analyse des cas et contradiction :**
La propriété « admettre une forme normale » est close par la relation d'équivalence $=_\beta$ (issue du théorème de Church-Rosser et de la confluence). Ainsi, $D$ admet une forme normale si et seulement si $(H \, D) \, \Omega \, I$ en admet une.

- **Cas 1 : $D$ admet une forme normale.**
  Par hypothèse sur $H$, on a $H \, D \to^* \text{true}$.
  En substituant dans l'expression de $D$, on obtient :
  $$ D \to^* (H \, D) \, \Omega \, I \to^* \text{true} \, \Omega \, I $$
  Par définition des booléens de Church, $\text{true} \, \Omega \, I = (\lambda t. \lambda f. t) \, \Omega \, I \to^* \Omega$.
  Donc $D \to^* \Omega$. Puisque $D$ admet une forme normale, par confluence, tous ses réduits (dont $\Omega$) doivent admettre cette même forme normale. Or, $\Omega$ diverge et n'a pas de forme normale. **Contradiction.**

- **Cas 2 : $D$ n'admet pas de forme normale.**
  Par hypothèse sur $H$, on a $H \, D \to^* \text{false}$.
  En substituant, on obtient :
  $$ D \to^* (H \, D) \, \Omega \, I \to^* \text{false} \, \Omega \, I $$
  Par définition, $\text{false} \, \Omega \, I = (\lambda t. \lambda f. f) \, \Omega \, I \to^* I$.
  Donc $D \to^* I$. Le terme $I = \lambda x. x$ est une forme normale. Puisque $D$ se réduit en $I$, $D$ admet donc une forme normale. **Contradiction.**

**Conclusion :**
Dans les deux cas, l'hypothèse de l'existence de $H$ mène à une absurdité. Aucun terme clos ne peut décider de l'existence d'une forme normale pour tout terme clos. $\blacksquare$

### Exercice 4 — De l'interne à l'externe

**De la non-définissabilité interne à l'indécidabilité externe**

**1. La limite de la preuve interne**
L'exercice 3 prouve qu'il n'existe aucun *terme lambda* $H$ capable de décider si un *terme lambda* $M$ possède une forme normale. C'est un résultat de **non-définissabilité interne** : le prédicat de terminaison n'est pas représentable au sein même du langage.
Cependant, cela ne prouve pas encore que le problème de l'arrêt est **indécidable** au sens de la théorie de la calculabilité (c'est-à-dire qu'aucune machine de Turing ou fonction récursive ne peut le résoudre).

**2. L'étape manquante : l'encodage formel**
Pour franchir le pas vers l'indécidabilité externe (théorème de Church-Turing), il manque une étape cruciale : la construction d'un **encodage effectif et calculable** des modèles de calcul externes vers le lambda-calcul.
Plus précisément, il faut démontrer qu'il existe une fonction récursive (ou calculable par une machine de Turing) qui, étant donnée la description d'une machine de Turing $\mathcal{M}$ et d'une entrée $w$, produit un terme lambda clos $\ulcorner \mathcal{M}, w \urcorner$ tel que :
- $\mathcal{M}$ s'arrête sur $w$ $\iff$ le terme $\ulcorner \mathcal{M}, w \urcorner$ admet une forme normale.

**3. Pourquoi cet encodage est-il nécessaire ?**
Si cet encodage n'existe pas ou n'est pas calculable, on ne peut pas relier le comportement du terme lambda à celui de la machine de Turing. 
Une fois cet encodage établi (ce qu'ont fait Church avec les fonctions récursives et Turing avec ses machines en 1936-1937), le raisonnement par l'absurde fonctionne ainsi :
- Supposons que le problème de l'arrêt soit décidable. Il existe alors une machine de Turing (ou un programme) qui décide l'arrêt.
- Par la thèse de Church-Turing et l'encodage, cette machine pourrait être traduite en un terme lambda $H$ qui déciderait la terminaison des termes lambda encodés.
- Cela contredirait directement la preuve de non-définissabilité interne (Exercice 3).

**En résumé :** La preuve interne montre que le lambda-calcul ne peut pas « s'auto-diagnostiquer ». Les travaux de Church et Turing fournissent le pont (l'encodage des rubans, des états et des transitions) permettant de traduire le problème de l'arrêt des machines de Turing en un problème de normalisation de termes lambda, prouvant ainsi que ces deux problèmes sont une seule et même limite fondamentale du calcul. $\blacksquare$

### Exercice 5 — Taille et réduction

**Réfutation de l'énoncé naïf sur la décroissance de la taille**

L'énoncé « un pas de bêta-réduction fait toujours décroître la taille du terme » est faux. La taille syntaxique (nombre de nœuds de l'arbre) peut augmenter lors de la substitution, car celle-ci duplique l'argument pour chaque occurrence de la variable liée. Rappelons la définition de la taille : $|x| = 1$, $|\lambda x. M| = 1 + |M|$, et $|M \, N| = 1 + |M| + |N|$.

**Contre-exemple 1 : Duplication d'un argument de grande taille**

Soit $\Delta = \lambda x. x \, x$. Considérons le terme $T_1 = (\lambda z. z \, z) \, A$, où l'argument est $A = \Delta \, \Delta \, \Delta$.

- **Calcul de la taille de l'argument $A$ :**
  - $|\Delta| = |\lambda x. x \, x| = 1 + (1 + 1 + 1) = 4$.
  - $|\Delta \, \Delta| = 1 + |\Delta| + |\Delta| = 1 + 4 + 4 = 9$.
  - $|A| = |(\Delta \, \Delta) \, \Delta| = 1 + 9 + 4 = 14$.
- **Taille du terme initial $T_1$ :**
  - Le corps de l'abstraction est $z \, z$, de taille $1 + 1 + 1 = 3$.
  - $|\lambda z. z \, z| = 1 + 3 = 4$.
  - $|T_1| = 1 + |\lambda z. z \, z| + |A| = 1 + 4 + 14 = 19$.
- **Réduction et taille finale :**
  En réduisant le redex de tête, on substitue $A$ aux deux occurrences de $z$ :
  $$ T_1 \to_\beta A \, A $$
  La taille du terme résultant est $|A \, A| = 1 + |A| + |A| = 1 + 14 + 14 = 29$.
- **Conclusion :** La taille est passée de 19 à 29 en un seul pas. La substitution a créé de la matière syntaxique en dupliquant un argument massif. $\blacksquare$

**Contre-exemple 2 : Substitution multiple d'un argument composé**

Considérons le terme $T_2 = (\lambda x. x \, x \, x) \, B$, avec un argument de petite taille $B = y \, y$.

- **Calcul des tailles initiales :**
  - $|B| = |y \, y| = 1 + 1 + 1 = 3$.
  - Le corps $x \, x \, x$ s'écrit $(x \, x) \, x$. Sa taille est $1 + (1 + 1 + 1) + 1 = 5$.
  - $|\lambda x. x \, x \, x| = 1 + 5 = 6$.
  - $|T_2| = 1 + |\lambda x. x \, x \, x| + |B| = 1 + 6 + 3 = 10$.
- **Réduction et taille finale :**
  En réduisant, on substitue $B$ aux trois occurrences de $x$ :
  $$ T_2 \to_\beta (y \, y) \, (y \, y) \, (y \, y) $$
  Ce terme est une chaîne de deux applications : $((B \, B) \, B)$.
  - $|B \, B| = 1 + 3 + 3 = 7$.
  - $|(B \, B) \, B| = 1 + 7 + 3 = 11$.
  (On peut aussi calculer directement : 2 nœuds d'application + 3 copies de $B$, soit $2 + 3 \times 3 = 11$).
- **Conclusion :** La taille est passée de 10 à 11. Bien que l'explosion soit modeste ici, elle prouve que la dérivée de la taille par rapport au nombre de pas n'est pas strictement négative. En augmentant le nombre d'occurrences de $x$ (par exemple $\lambda x. x \, x \, x \, x \, x$), on peut obtenir des croissances arbitrairement grandes en un seul pas, ce qui préfigure l'explosion exponentielle de la famille $t_n$. $\blacksquare$

## Chapitre 7 — Encodages de Church : données et programmes dans le même univers

### Exercice 1 — Preuve et coût de l'addition et de la multiplication

**1. Preuve de l'addition**

On part de la définition : $\mathrm{add} = \lambda m.\lambda n.\lambda f.\lambda x. m\,f\,(n\,f\,x)$.
Appliquons $\mathrm{add}$ aux numéraux $\overline{m}$ et $\overline{n}$ :
$$ \mathrm{add}\,\overline{m}\,\overline{n} = (\lambda m.\lambda n.\lambda f.\lambda x. m\,f\,(n\,f\,x))\,\overline{m}\,\overline{n} $$
Par stratégie de réduction par nom (leftmost-outermost), on réduit d'abord les applications externes :
1. Substitution de $m$ par $\overline{m}$ (1 pas bêta) : $\to_\beta (\lambda n.\lambda f.\lambda x. \overline{m}\,f\,(n\,f\,x))\,\overline{n}$
2. Substitution de $n$ par $\overline{n}$ (1 pas bêta) : $\to_\beta \lambda f.\lambda x. \overline{m}\,f\,(\overline{n}\,f\,x)$

On obtient ainsi $\lambda f.\lambda x. \overline{m}\,f\,(\overline{n}\,f\,x)$ en exactement 2 pas bêta. Ensuite, on évalue le corps de l'abstraction. Le sous-terme $\overline{n}\,f\,x$ se réduit en appliquant $f$ exactement $n$ fois, ce qui nécessite $n$ pas bêta pour produire $f^n\,x$. Enfin, $\overline{m}\,f\,(f^n\,x)$ applique $f$ exactement $m$ fois à ce résultat, nécessitant $m$ pas bêta pour produire $f^m\,(f^n\,x)$, ce qui est syntaxiquement identique à $f^{m+n}\,x$, soit la définition de $\overline{m+n}$.

**Conclusion pour l'addition :** $\mathrm{add}\,\overline{m}\,\overline{n} \twoheadrightarrow_\beta \overline{m+n}$. Le nombre exact de pas bêta est $m + n + 2$. Le statut de cette borne exacte est **(PROUVÉ)**.

**2. Énoncé et preuve pour la multiplication**

**Énoncé :** Pour tous entiers $m, n \ge 0$, $\mathrm{mult}\,\overline{m}\,\overline{n} \twoheadrightarrow_\beta \overline{m \times n}$.
On part de $\mathrm{mult} = \lambda m.\lambda n.\lambda f.\lambda x. m\,(n\,f)\,x$. L'application à $\overline{m}$ et $\overline{n}$ donne :
$$ (\lambda m.\lambda n.\lambda f.\lambda x. m\,(n\,f)\,x)\,\overline{m}\,\overline{n} $$
Les 2 premiers pas bêta (substitutions de $m$ et $n$) donnent :
$$ \lambda f.\lambda x. \overline{m}\,(\overline{n}\,f)\,x $$
L'application de $\overline{m}$ à la fonction $(\overline{n}\,f)$ va dupliquer le terme $(\overline{n}\,f)$ exactement $m$ fois dans le corps de la fonction itérative. Chacune de ces $m$ copies devra ensuite être réduite. La réduction de $\overline{n}\,f$ prend $n$ pas bêta (pour générer la composition $f^n$). Puisqu'il y a $m$ copies, cela prend $m \times n$ pas bêta. Enfin, l'application finale à $x$ et les réductions administratives initiales ajoutent un coût constant.

**Conclusion pour la multiplication :** Le nombre total de pas bêta est de l'ordre de $2 + m + m \times n$. La borne asymptotique $\Theta(m \times n)$ est **(PROUVÉ)**.

### Exercice 2 — Le prédécesseur à l'épreuve

**1. Vérification manuelle sur $\overline{0}$**

On rappelle que $\mathrm{pred} = \lambda n.\lambda f.\lambda x. \mathrm{fst}\,(n\,\Phi\,(\mathrm{pair}\,x\,x))$ et $\overline{0} = \lambda f.\lambda x.x$.
$$ \mathrm{pred}\,\overline{0} \to_\beta \lambda f.\lambda x. \mathrm{fst}\,(\overline{0}\,\Phi\,(\mathrm{pair}\,x\,x)) $$
Puisque $\overline{0}$ ignore son premier argument (la fonction $\Phi$) et retourne son second argument, l'application $\overline{0}\,\Phi\,(\mathrm{pair}\,x\,x)$ se réduit en 2 pas bêta vers $\mathrm{pair}\,x\,x$. En appliquant $\mathrm{fst}$, on extrait le premier élément : $\mathrm{fst}\,(\mathrm{pair}\,x\,x) \twoheadrightarrow_\beta x$. Le résultat final est $\lambda f.\lambda x.x$, ce qui est exactement la définition de $\overline{0}$. Le comportement tronqué est correct.

**2. Vérification manuelle sur $\overline{3}$**

Pour $\overline{3} = \lambda f.\lambda x. f\,(f\,(f\,x))$, l'itérateur applique $\Phi$ trois fois à la paire initiale $(\mathrm{pair}\,x\,x)$.
- **Étape 1 :** $\Phi\,(\mathrm{pair}\,x\,x) \twoheadrightarrow_\beta \mathrm{pair}\,(\mathrm{snd}\,(\mathrm{pair}\,x\,x))\,(f\,(\mathrm{snd}\,(\mathrm{pair}\,x\,x))) \twoheadrightarrow_\beta \mathrm{pair}\,x\,(f\,x)$
- **Étape 2 :** $\Phi\,(\mathrm{pair}\,x\,(f\,x)) \twoheadrightarrow_\beta \mathrm{pair}\,(f\,x)\,(f\,(f\,x))$
- **Étape 3 :** $\Phi\,(\mathrm{pair}\,(f\,x)\,(f\,(f\,x))) \twoheadrightarrow_\beta \mathrm{pair}\,(f\,(f\,x))\,(f\,(f\,(f\,x)))$

L'application de $\mathrm{fst}$ sur cette paire finale retourne $f\,(f\,x)$, qui est exactement la définition de $\overline{2}$.

**3. Preuve générale par récurrence**

**Hypothèse de récurrence :** À l'étape $k \ge 1$, l'application de $\Phi$ $k$ fois sur $(\mathrm{pair}\,x\,x)$ produit la paire $(f^{k-1}\,x, f^k\,x)$.
- **Initialisation ($k=1$) :** Montré à l'étape 1 ci-dessus, on obtient $\mathrm{pair}\,x\,(f\,x)$, ce qui correspond à $(f^0\,x, f^1\,x)$ puisque $f^0\,x = x$.
- **Hérédité :** Supposons la propriété vraie au rang $k$. La paire est $(f^{k-1}\,x, f^k\,x)$. L'application de $\Phi$ donne :
$$ \mathrm{pair}\,(\mathrm{snd}\,(\dots))\,(f\,(\mathrm{snd}\,(\dots))) \twoheadrightarrow_\beta \mathrm{pair}\,(f^k\,x)\,(f\,(f^k\,x)) $$
Ce qui est exactement $(f^{(k+1)-1}\,x, f^{k+1}\,x)$. La propriété est donc **(PROUVÉ)** par récurrence forte.
Pour tout $n \ge 1$, l'application de $\overline{n}$ produit $(f^{n-1}\,x, f^n\,x)$. L'extraction par $\mathrm{fst}$ donne $f^{n-1}\,x$, soit $\overline{n-1}$.

**4. Le rôle de la paire**

L'astuce de la paire permet de « mémoriser » l'état précédent en conservant un historique glissant de l'itération. Le numéral de Church n'ayant pas de mémoire de son point de départ, la paire $(v_{i-1}, v_i)$ force la fonction $\Phi$ à décaler l'historique : l'ancien résultat courant ($v_i$) devient l'état précédent, et le nouveau résultat ($f\,v_i$) devient l'état courant. C'est ce décalage qui permet d'extraire $n-1$ à la fin.

### Exercice 3 — Listes et itérateurs

**1. Définition de la fonction $\mathrm{map}$**

En utilisant le repli ($\mathrm{fold}$), la fonction $\mathrm{map}$ applique $g$ à la tête de liste et reconstruit la liste avec $\mathrm{cons}$ :
$$ \mathrm{map} = \lambda g.\lambda l. \mathrm{fold}\,l\,(\lambda h.\lambda t. \mathrm{cons}\,(g\,h)\,t)\,\mathrm{nil} $$

**2. Démonstration de la correction du repli sur $L$**

Soit $L = \mathrm{cons}\,\overline{1}\,(\mathrm{cons}\,\overline{2}\,(\mathrm{cons}\,\overline{3}\,\mathrm{nil}))$.
L'évaluation de $\mathrm{fold}\,L\,\mathrm{add}\,\overline{0}$ procède par substitutions successives. Le $\mathrm{fold}$ déroule la liste en remplaçant $\mathrm{nil}$ par $\overline{0}$ et $\mathrm{cons}$ par $\mathrm{add}$, ce qui forme l'expression :
$$ \mathrm{add}\,\overline{1}\,(\mathrm{add}\,\overline{2}\,(\mathrm{add}\,\overline{3}\,\overline{0})) $$
En utilisant le coût de l'addition démontré à l'exercice 1 ($m + n + 2$ pas bêta), on somme les pas pour chaque addition imbriquée :
- L'addition de $\overline{3}$ et $\overline{0}$ prend $3 + 0 + 2 = 5$ pas bêta et produit $\overline{3}$.
- L'addition de $\overline{2}$ et $\overline{3}$ (le résultat précédent) prend $2 + 3 + 2 = 7$ pas bêta et produit $\overline{5}$.
- L'addition de $\overline{1}$ et $\overline{5}$ prend $1 + 5 + 2 = 8$ pas bêta et produit $\overline{6}$.

Le coût total de l'agrégation est la somme de ces étapes ($5 + 7 + 8 = 20$ pas), augmenté des pas administratifs du $\mathrm{fold}$ (substitutions des constructeurs). Le résultat final est bien $\overline{6}$. La correction du résultat est **(PROUVÉ)**.

### Exercice 4 — Una contre binaire, le prix de la pureté

**1. Proposition d'encodage binaire**

Un encodage binaire peut être vu comme une liste de booléens de Church, où $\mathrm{nil}$ représente zéro et $\mathrm{cons}$ ajoute un bit de poids faible. Par exemple, l'entier 5 (101 en binaire) s'écrit $\mathrm{cons}\,\mathrm{true}\,(\mathrm{cons}\,\mathrm{false}\,(\mathrm{cons}\,\mathrm{true}\,\mathrm{nil}))$. L'addition binaire nécessite une fonction de propagation de la retenue (carry). En lambda-calcul pur, cette propagation s'écrit comme un $\mathrm{fold}$ sur la liste des bits, où l'état accumulé est une paire contenant le bit résultant et la nouvelle retenue, évaluée par des branchements conditionnels.

**2. Comparaison des coûts et démarche expérimentale**

- **Démarche attendue :** Il faut implémenter une machine abstraite de réduction bêta, encoder les entiers en unaire (Church) et en binaire (listes de booléens), et mesurer le nombre de pas bêta pour des additions de $n$ allant de 1 à 1000.
- **Ce qu'on doit observer :** Si la taille statique de l'entier binaire est $O(\log n)$, le $\mathrm{fold}$ parcourt une liste de longueur $\log n$. Cependant, à chaque étape, le test conditionnel et la manipulation des paires introduisent une constante multiplicative importante en nombre de pas bêta. Pour de petites valeurs, le coût administratif de l'encodage binaire dépasse le coût linéaire de l'encodage unaire. Le croisement des courbes de coût est **(EXPÉRIMENTAL)** et dépend de la machine abstraite sous-jacente.
- **Valeurs théoriques calculables :** La taille de l'encodage unaire est $\Theta(n)$, celle du binaire est $\Theta(\log n)$. Le coût théorique de l'addition unaire est $\Theta(n)$.
- **Erreurs fréquentes :** Confondre la taille statique du terme (nombre de symboles) avec le coût dynamique (nombre de pas bêta). Oublier que sans mécanisme de partage explicite, la duplication des termes de contrôle (les booléens et les paires de retenue) lors des réductions peut faire exploser la taille des termes intermédiaires, annulant le gain asymptotique.

**3. Conclusion sur la ressource perdue**

Ce que l'encodage binaire perd par rapport à l'architecture matérielle classique, c'est l'accès $O(1)$ aux bits. En lambda-calcul pur, atteindre le $k$-ième bit d'une liste encodée par $\mathrm{fold}$ nécessite de dérouler $k$ itérations, soit un coût en temps incompressible de $\Omega(k)$. L'encodage a déplacé le coût de l'espace vers le temps. Le statut des bornes théoriques de l'unaire est **(PROUVÉ)**, tandis que les mesures comparatives sur machine abstraite restent **(EXPÉRIMENTAL)**.

### Exercice 5 — Typage des opérations de Church

**1. Typage des numéraux de Church**

Dans le lambda-calcul simplement typé, on pose le type de base $o$. Une fonction $f$ qui itère sur un état $x$ de type $o$ doit être de type $o \to o$. Un numéral de Church $\overline{n} = \lambda f.\lambda x. f^n\,x$ prend une fonction $f : o \to o$ et un état $x : o$, et retourne un état de type $o$. Son type est donc : $\sigma = (o \to o) \to o \to o$.

**2. Typabilité de l'addition**

Soit $\mathrm{add} = \lambda m.\lambda n.\lambda f.\lambda x. m\,f\,(n\,f\,x)$.
- On suppose $m : \sigma$ et $n : \sigma$.
- L'application $n\,f\,x$ : puisque $n : (o \to o) \to o \to o$, $f$ doit être de type $o \to o$ et $x$ de type $o$. Le résultat de $n\,f\,x$ est donc de type $o$.
- L'application $m\,f\,(n\,f\,x)$ : $m$ attend une fonction de type $o \to o$ (ce qui est le cas de $f$) et une valeur de type $o$ (ce qui est le cas du résultat de $n\,f\,x$). Le résultat final est de type $o$.
En remontant les abstractions, $\mathrm{add}$ a pour type $\sigma \to \sigma \to \sigma$. La preuve de typabilité est **(PROUVÉ)**.

**3. Typabilité de la multiplication**

Soit $\mathrm{mult} = \lambda m.\lambda n.\lambda f.\lambda x. m\,(n\,f)\,x$.
- On suppose $m : \sigma$ et $n : \sigma$.
- $n$ est appliqué à $f : o \to o$. Le résultat de $n\,f$ est donc une fonction de type $o \to o$.
- $m$ est appliqué à $(n\,f)$ qui est de type $o \to o$, et à $x : o$. Le résultat est de type $o$.
En remontant les abstractions, $\mathrm{mult}$ a pour type $\sigma \to \sigma \to \sigma$. La preuve de typabilité est **(PROUVÉ)**.

**4. Limites et question ouverte (Exercice de rédaction)**

**Exemple de réponse modèle :** Bien que les opérations de base soient typables, la caractérisation générale des opérations définissables sous typage simple avec ce seul type de base touche aux limites de l'expressivité du système. Le lambda-calcul simplement typé ne peut exprimer que les fonctions récursives primitives étendues. La question de savoir si l'on peut typer un interprète universel ou la fonction d'Ackermann dans ce cadre strict reste explicitement **OUVERTE** dans le cadre de ce tome, car elle nécessite l'introduction du polymorphisme (Système F) ou des types récursifs.

**Critères d'une bonne réponse :** L'étudiant doit explicitement mentionner que le typage simple restreint la puissance de calcul et identifier que certaines opérations (comme le prédécesseur généralisé ou l'auto-interprétation) ne sont pas typables avec le seul type $\sigma$. Il doit conclure que la caractérisation complète reste **OUVERTE** dans ce tome, en citant la nécessité d'étendre le système de types.

## Chapitre 8 — Combinateurs et récursion : S, K, Y

### Exercice 1 — Déroulement de la factorielle en ordre normal

**1. Vérification du point fixe**

Partons de la définition $Y = \lambda f.(\lambda x.f\,(x\,x))\,(\lambda x.f\,(x\,x))$. Appliquons $Y$ à un terme $f$ :
$$ Y\,f = (\lambda f.(\lambda x.f\,(x\,x))\,(\lambda x.f\,(x\,x)))\,f $$
La première réduction (leftmost-outermost) substitue $f$ dans le corps :
$$ \to_\beta (\lambda x.f\,(x\,x))\,(\lambda x.f\,(x\,x)) $$
La seconde réduction substitue le premier $x$ par le second membre :
$$ \to_\beta f\,((\lambda x.f\,(x\,x))\,(\lambda x.f\,(x\,x))) $$
Le terme entre parenthèses étant exactement la définition de $Y\,f$, nous avons bien $Y\,f \twoheadrightarrow_\beta f\,(Y\,f)$.

**2. Terme combinatoire pur pour la factorielle**

Le générateur est $F = \lambda f.\lambda n.\text{if } (\text{IsZero } n) \text{ then } \overline{1} \text{ else } (\text{Mult } n \,(f \,(\text{Pred } n)))$.
Le terme calculant la factorielle est $Fact = Y\,F$. C'est un terme combinatoire pur (sans variables libres) calculant la factorielle.

**3. Réduction de $Fact\,\overline{2}$ en ordre normal**

Appliquons $Fact$ à l'entier de Church $\overline{2} = \lambda s.\lambda z. s\,(s\,z)$ et observons les trois premières étapes en ordre normal (leftmost-outermost) :

- **Étape 1 :** Le redex le plus externe est l'application de $Y$ à $F$.
$$ Y\,F\,\overline{2} \to_\beta (\lambda x.F\,(x\,x))\,(\lambda x.F\,(x\,x))\,\overline{2} $$
- **Étape 2 :** Le redex le plus externe est maintenant l'auto-application.
$$ \to_\beta F\,((\lambda x.F\,(x\,x))\,(\lambda x.F\,(x\,x)))\,\overline{2} $$
Ce qui se réécrit par équivalence structurelle : $F\,(Y\,F)\,\overline{2}$.
- **Étape 3 :** Le redex le plus externe est l'application de $F$ à $(Y\,F)$. En développant $F$, on obtient :
$$ \to_\beta (\lambda n.\text{if } (\text{IsZero } n) \dots)\,\overline{2} $$
L'argument $(Y\,F)$ n'a pas été réduit ; il est préservé intact. L'ordre normal évite ainsi la boucle infinie en retardant le coût de la récursion.

### Exercice 2 — Combinateur alternatif et appel par valeur

**1. Construction de $Y'$ basé sur $\omega$**

Soit $\omega = \lambda x. x\,x$. Définissons $Y' = \lambda f. \omega\,(\lambda x. f\,(x\,x))$.
Appliquons $Y'$ à un terme $F$ quelconque :
$$ Y'\,F = (\lambda f. (\lambda x. x\,x)\,(\lambda x. f\,(x\,x)))\,F $$
Par bêta-réduction sur $f$ :
$$ \to_\beta (\lambda x. x\,x)\,(\lambda x. F\,(x\,x)) $$
En réduisant l'auto-application $\omega$ :
$$ \to_\beta (\lambda x. F\,(x\,x))\,(\lambda x. F\,(x\,x)) $$
En réduisant à nouveau :
$$ \to_\beta F\,((\lambda x. F\,(x\,x))\,(\lambda x. F\,(x\,x))) $$
On reconnaît ici $Y'\,F$ dans l'argument de $F$, d'où $Y'\,F \twoheadrightarrow_\beta F\,(Y'\,F)$. Le théorème de point fixe est démontré pour $Y'$.

**2. Variante $Z$ pour l'appel par valeur**

Le combinateur $Z$ est défini par :
$$ Z = \lambda f. (\lambda x. f\,(\lambda v. x\,x\,v))\,(\lambda x. f\,(\lambda v. x\,x\,v)) $$
Appliquons $Z$ à $F$ :
$$ Z\,F \to_\beta (\lambda x. F\,(\lambda v. x\,x\,v))\,(\lambda x. F\,(\lambda v. x\,x\,v)) $$
Notons $W' = (\lambda x. F\,(\lambda v. x\,x\,v))$. Nous avons $W'\,W'$. Réduisons en substituant $x$ par $W'$ :
$$ \to_\beta F\,(\lambda v. W'\,W'\,v) $$
Puisque $W'\,W' \equiv Z\,F$, nous obtenons bien :
$$ = F\,(\lambda v. Z\,F\,v) $$
**Statut : PROUVÉ.**

**3. Nécessité de l'eta-expansion**

En stratégie d'appel par valeur (stricte), un argument est évalué avant d'être lié. Si nous utilisions $Y$, le terme $Y\,F$ dans la branche récursive serait évalué immédiatement : $Y\,F \to_\beta F\,(Y\,F) \to_\beta F\,(F\,(Y\,F)) \dots$, menant à une divergence immédiate avant même l'évaluation du test d'arrêt.
Avec $Z$, l'argument passé à $F$ est $\lambda v. Z\,F\,v$. C'est une abstraction, donc une *valeur*. La machine s'arrête, attendant que $F$ applique cette fermeture à un argument $v$. L'eta-expansion agit comme un bouclier suspensif, rachetant la terminaison au prix d'une indirection supplémentaire.

### Exercice 3 — Explosion combinatoire et optimisation

**1. Traduction naïve (Base $S, K$)**

Traduisons $M = \lambda x.\lambda y. x\,y\,x$.
Commençons par l'abstraction interne $\lambda^* y. (x\,y)\,x$ :
- $\lambda^* y. (x\,y)\,x = S\,(\lambda^* y. x\,y)\,(\lambda^* y. x)$
- $\lambda^* y. x\,y = S\,(\lambda^* y. x)\,(\lambda^* y. y) = S\,(K\,x)\,(S\,K\,K)$
- $\lambda^* y. x = K\,x$
L'abstraction interne donne donc : $S\,(S\,(K\,x)\,(S\,K\,K))\,(K\,x)$. Notons ce terme $T(x)$.
Passons à l'abstraction externe $\lambda^* x. T(x)$ :
$$ \lambda^* x. S\,(S\,(K\,x)\,(S\,K\,K))\,(K\,x) = S\,(\lambda^* x. S\,(S\,(K\,x)\,(S\,K\,K)))\,(\lambda^* x. K\,x) $$
Le développement complet de cette expression dépasse les 40 nœuds. L'arbre est profond, redondant, et la variable $x$ est dupliquée structurellement par le combinateur $S$ à chaque niveau.

**2. Traduction optimisée (Base $S, K, B, C, I$)**

Reprenons avec les règles de court-circuit.
Abstraction interne : $\lambda^* y. (x\,y)\,x$.
Puisque $y \notin FV(x)$, nous utilisons la règle d'échange $C$ :
$$ \lambda^* y. (x\,y)\,x = C\,(\lambda^* y. x\,y)\,x $$
Par eta-réduction ($\lambda^* y. x\,y = x$ car $y \notin FV(x)$), cela se simplifie radicalement en : $C\,x\,x$.
Abstraction externe : $\lambda^* x. C\,x\,x$.
$$ = S\,(\lambda^* x. C\,x)\,(\lambda^* x. x) = S\,C\,I $$
**Taille finale : 3 nœuds** (en comptant les combinateurs principaux $S, C, I$).

**3. Commentaire sur le déplacement de coût**

Le coût n'a pas été annulé, il a été *déplacé*. L'algorithme naïf paie le coût de la permutation des arguments par une duplication exponentielle de la taille de l'arbre (mémoire statique). L'algorithme optimisé paie ce coût en enrichissant l'alphabet de la machine (complexité de l'instruction set). Nous avons échangé de la largeur d'arbre contre de la profondeur sémantique dans les primitives de la machine.

### Exercice 4 — Correction de l'abstraction combinatoire

**Démonstration par induction sur la structure de $M$**

Nous devons prouver que pour tout terme $N$, $(\lambda^* x. M)\,N \twoheadrightarrow_\beta M[x := N]$.

*Cas 1 : $M = x$.*
$\lambda^* x. x = S\,K\,K$.
$(S\,K\,K)\,N \to_\beta (K\,N)\,(K\,N) \to_\beta N$.
Or, $x[x := N] = N$. Le cas est vérifié.

*Cas 2 : $M = y$ (avec $y \neq x$) ou $M$ est une constante.*
$\lambda^* x. y = K\,y$.
$(K\,y)\,N \to_\beta y$.
Or, $y[x := N] = y$. Le cas est vérifié.

*Cas 3 : $M = P\,Q$.*
- **Sous-cas 3a : $x \in FV(P\,Q)$.**
  La traduction donne $\lambda^* x. (P\,Q) = S\,(\lambda^* x. P)\,(\lambda^* x. Q)$.
  Appliquons ce terme à $N$ :
  $$ S\,(\lambda^* x. P)\,(\lambda^* x. Q)\,N \to_\beta (\lambda^* x. P)\,N\,((\lambda^* x. Q)\,N) $$
  Par hypothèse d'induction, cela donne :
  $$ \twoheadrightarrow_\beta P[x := N]\,(Q[x := N]) = (P\,Q)[x := N] $$
- **Sous-cas 3b (cas critique) : $x \notin FV(P)$ et $x \notin FV(Q)$.**
  Selon la règle 2, $x \notin FV(P\,Q)$, donc $\lambda^* x. (P\,Q) = K\,(P\,Q)$.
  Appliquons ce terme à $N$ :
  $$ (K\,(P\,Q))\,N \to_\beta P\,Q $$
  Parallèlement, la substitution sémantique donne :
  $$ (P\,Q)[x := N] = P[x := N]\,Q[x := N] = P\,Q $$
  L'équation est parfaitement vérifiée.

**Interaction entre $K$ et $S$**
Ce cas démontre le rôle du combinateur $K$ comme « bouclier d'ignorance ». Là où $S$ force la distribution et la duplication du contexte de calcul, $K$ agit comme un puits absorbeur : il prend l'argument $N$, le détruit, et restitue le terme original intact. C'est l'exacte traduction mécanique du fait qu'une substitution sur une variable absente est une opération nulle.

## Chapitre 9 — Lambda-calcul simplement typé

### Exercice 1 — Typage et unicité

**Question 1 : Arbre de dérivation**

Pour typer le terme $M = \lambda f. \lambda x. f\,(f\,x)$ dans le contexte vide $\emptyset$, nous devons d'abord déterminer le type de $f$. Puisque $f$ est appliqué à $x$, et que le résultat de $f\,x$ est à nouveau appliqué à $f$, $f$ doit être une fonction qui prend un type $\sigma$ et retourne ce même type $\sigma$. Ainsi, $f : \sigma \to \sigma$ et $x : \sigma$.

Voici l'arbre de dérivation complet, construit de bas en haut (des feuilles vers la racine) avec les barres de fraction correctement formatées pour chaque règle :

$$
\dfrac{
  \dfrac{
    \dfrac{
      \dfrac{}{f:\sigma \to \sigma, x:\sigma \vdash f : \sigma \to \sigma}\text{(Var)}
      \quad
      \dfrac{
        \dfrac{}{f:\sigma \to \sigma, x:\sigma \vdash f : \sigma \to \sigma}\text{(Var)}
        \quad
        \dfrac{}{f:\sigma \to \sigma, x:\sigma \vdash x : \sigma}\text{(Var)}
      }{f:\sigma \to \sigma, x:\sigma \vdash f\,x : \sigma}\text{(App)}
    }{f:\sigma \to \sigma, x:\sigma \vdash f\,(f\,x) : \sigma}\text{(App)}
  }{f:\sigma \to \sigma \vdash \lambda x. f\,(f\,x) : \sigma \to \sigma}\text{(Abs)}
}{\emptyset \vdash \lambda f. \lambda x. f\,(f\,x) : (\sigma \to \sigma) \to \sigma \to \sigma}\text{(Abs)}
$$

Le type final de $M$ dans le contexte vide est donc $(\sigma \to \sigma) \to \sigma \to \sigma$ (ou de manière équivalente $(\sigma \to \sigma) \to (\sigma \to \sigma)$ par associativité à droite de $\to$).

---

**Question 2 : Unicité du type**

Nous devons démontrer que ce type est unique à une renomination des variables de type près.

Supposons qu'il existe une autre dérivation valide donnant un type $\tau$ à $M$ dans le contexte vide : $\emptyset \vdash M : \tau$.
Par inversion de la règle (Abs) sur $\lambda f. \dots$, le type $\tau$ doit nécessairement être de la forme $\tau_1 \to \tau_2$, et on doit avoir :
$$ f:\tau_1 \vdash \lambda x. f\,(f\,x) : \tau_2 $$
Par une seconde inversion de la règle (Abs) sur $\lambda x. \dots$, $\tau_2$ doit être de la forme $\tau_3 \to \tau_4$, et on doit avoir :
$$ f:\tau_1, x:\tau_3 \vdash f\,(f\,x) : \tau_4 $$
Par inversion de la règle (App) sur $f\,(f\,x)$, il existe un type $\rho$ tel que :
1. $f:\tau_1, x:\tau_3 \vdash f : \rho \to \tau_4$
2. $f:\tau_1, x:\tau_3 \vdash f\,x : \rho$

De la première condition, par la règle (Var), on déduit que le type de $f$ dans le contexte est $\rho \to \tau_4$. Or, le contexte déclare $f:\tau_1$. Par le lemme d'unicité du type (ou simplement par définition du contexte), on a l'équation :
$$ \tau_1 = \rho \to \tau_4 $$

De la deuxième condition, par inversion de (App) sur $f\,x$, il existe un type $\alpha$ tel que :
- $f:\tau_1, x:\tau_3 \vdash f : \alpha \to \rho$
- $f:\tau_1, x:\tau_3 \vdash x : \alpha$

Par (Var) sur $x$, on obtient $\tau_3 = \alpha$.
Par (Var) sur $f$, on obtient $\tau_1 = \alpha \to \rho$, soit $\tau_1 = \tau_3 \to \rho$.

Nous avons donc le système d'équations sur les types :
1. $\tau_1 = \rho \to \tau_4$
2. $\tau_1 = \tau_3 \to \rho$

Puisque les types sont des arbres finis et que le constructeur $\to$ est injectif, l'égalité de ces deux types fonctionnels impose l'égalité de leurs domaines et codomaines respectifs :
- $\rho = \tau_3$
- $\tau_4 = \rho$

On en déduit que $\tau_3 = \tau_4 = \rho$. Posons $\sigma = \rho$. 
Alors $\tau_1 = \sigma \to \sigma$.
Le type $\tau_2$ était $\tau_3 \to \tau_4$, donc $\tau_2 = \sigma \to \sigma$.
Le type final $\tau$ était $\tau_1 \to \tau_2$, donc $\tau = (\sigma \to \sigma) \to (\sigma \to \sigma)$.

Ce résultat montre que toute dérivation valide aboutit exactement à la même structure de type, où toutes les variables de type de base impliquées sont unifiées en une seule et même variable méta-logique $\sigma$. Le type est donc unique à une substitution uniforme (renomination de $\sigma$ en une autre variable de type, par exemple $\alpha$) près. $\blacksquare$

### Exercice 2 — Préservation en tête

**Preuve complète de la préservation pour la réduction en tête**

**Hypothèse :** Nous avons un terme $M = (\lambda x.M_1)\,M_2$ qui se réduit en tête par bêta-réduction vers $M' = M_1[x:=M_2]$. Nous supposons que $\Gamma \vdash M : \sigma$.
**Objectif :** Montrer que $\Gamma \vdash M' : \sigma$.

**Étape 1 : Inversion de la règle d'application (App)**
Puisque $\Gamma \vdash (\lambda x.M_1)\,M_2 : \sigma$ est dérivé par la règle (App), l'analyse de cette règle nous impose l'existence d'un type intermédiaire $\rho$ tel que les deux prémisses suivantes soient vérifiées :
1. $\Gamma \vdash \lambda x.M_1 : \rho \to \sigma$
2. $\Gamma \vdash M_2 : \rho$

**Étape 2 : Inversion de la règle d'abstraction (Abs)**
La prémisse (1) a été obtenue par la règle (Abs). L'inversion de cette règle sur $\lambda x.M_1$ nous indique que le contexte a été étendu avec la variable $x$ de type $\rho$, et que le corps de l'abstraction possède le type de retour $\sigma$. Nous obtenons donc :
3. $\Gamma, x:\rho \vdash M_1 : \sigma$

**Étape 3 : Application du lemme de substitution typée**
Nous avons maintenant à notre disposition deux jugements clés :
- D'après l'étape 2 : $\Gamma, x:\rho \vdash M_1 : \sigma$
- D'après l'étape 1 : $\Gamma \vdash M_2 : \rho$

Ces deux jugements sont exactement les hypothèses requises pour appliquer le **lemme de substitution typée** (démontré dans le chapitre). Ce lemme énonce que si un terme $M_1$ est de type $\sigma$ dans un contexte où $x$ est de type $\rho$, et si un terme $M_2$ est de type $\rho$ dans le contexte $\Gamma$, alors la substitution de $x$ par $M_2$ dans $M_1$ préserve le type $\sigma$ dans le contexte $\Gamma$.

**Conclusion :**
En appliquant le lemme de substitution typée, nous déduisons directement :
$$ \Gamma \vdash M_1[x:=M_2] : \sigma $$
Ce qui s'écrit également $\Gamma \vdash M' : \sigma$. Le théorème de préservation est donc rigoureusement démontré pour le cas de la réduction en tête. $\blacksquare$

### Exercice 3 — Non-typabilité et point fixe

**1. Non-typabilité de l'auto-application $\lambda x.x\,x$**

**Preuve par l'absurde :**
Supposons qu'il existe un contexte $\Gamma$ et un type $\tau$ tels que $\Gamma \vdash \lambda x.x\,x : \tau$.
- Par inversion de la règle (Abs), $\tau$ doit être de la forme $\tau_1 \to \tau_2$, et nous devons avoir :
  $\Gamma, x:\tau_1 \vdash x\,x : \tau_2$
- Pour que l'application $x\,x$ soit typable, la règle (App) exige l'existence d'un type $\rho$ tel que :
  (i) $\Gamma, x:\tau_1 \vdash x : \rho \to \tau_2$
  (ii) $\Gamma, x:\tau_1 \vdash x : \rho$
- D'après la règle (Var), le type d'une variable dans un contexte est unique et correspond à sa déclaration. Ici, $x$ est déclaré de type $\tau_1$ dans $\Gamma, x:\tau_1$.
- L'équation (i) impose donc : $\tau_1 = \rho \to \tau_2$
- L'équation (ii) impose donc : $\tau_1 = \rho$
- En substituant $\rho$ par $\tau_1$ dans la première équation, nous obtenons la contrainte structurelle :
  $$ \tau_1 = \tau_1 \to \tau_2 $$

**Analyse des arbres de types :**
Dans le lambda-calcul simplement typé, les types sont des arbres finis. La profondeur (ou la taille) de l'arbre $\tau_1 \to \tau_2$ est strictement supérieure à la profondeur de $\tau_1$ (puisqu'il contient $\tau_1$ comme sous-arbre gauche, plus le nœud $\to$ et le sous-arbre $\tau_2$).
Un arbre fini ne peut pas être structurellement égal à un arbre qui le contient strictement. L'équation $\tau_1 = \tau_1 \to \tau_2$ n'admet donc aucune solution dans l'ensemble des types finis.
**Conclusion :** L'hypothèse de départ est fausse. Le terme $\lambda x.x\,x$ n'est pas typable. $\blacksquare$

**2. Non-typabilité du combinateur de point fixe $Y$**

Le combinateur est $Y = \lambda f.(\lambda x.f\,(x\,x))(\lambda x.f\,(x\,x))$.
**Preuve par l'absurde :**
Supposons $\Gamma \vdash Y : \tau$.
- Par inversion de (Abs), $\tau = \tau_f \to \tau_{body}$ et $\Gamma, f:\tau_f \vdash (\lambda x.f\,(x\,x))(\lambda x.f\,(x\,x)) : \tau_{body}$.
- Par inversion de (App), il existe $\rho$ tel que :
  (1) $\Gamma, f:\tau_f \vdash \lambda x.f\,(x\,x) : \rho \to \tau_{body}$
  (2) $\Gamma, f:\tau_f \vdash \lambda x.f\,(x\,x) : \rho$
- Par inversion de (Abs) sur (1), on obtient :
  (3) $\Gamma, f:\tau_f, x:\rho \vdash f\,(x\,x) : \tau_{body}$
- Par inversion de (App) sur (3), il existe $\alpha$ tel que :
  (4) $\Gamma, f:\tau_f, x:\rho \vdash f : \alpha \to \tau_{body}$
  (5) $\Gamma, f:\tau_f, x:\rho \vdash x\,x : \alpha$
- De (4) et de la règle (Var), on tire $\tau_f = \alpha \to \tau_{body}$.
- Pour que (5) soit valide, par inversion de (App), il existe $\beta$ tel que :
  $\Gamma, f:\tau_f, x:\rho \vdash x : \beta \to \alpha$ et $\Gamma, f:\tau_f, x:\rho \vdash x : \beta$.
- Par la règle (Var), le type de $x$ est $\rho$. On obtient donc $\rho = \beta \to \alpha$ et $\rho = \beta$.
- En substituant $\beta$ par $\rho$, on retombe sur la contrainte :
  $$ \rho = \rho \to \alpha $$

**Conclusion :**
Nous retrouvons exactement la même contrainte impossible $\rho = \rho \to \alpha$ (un arbre fini égal à un de ses sous-arbres stricts) que pour l'auto-application simple. Le sous-terme $x\,x$ force cette contradiction structurelle au cœur de la dérivation de $Y$. Le combinateur $Y$ est donc formellement non typable dans le système simple. $\blacksquare$

### Exercice 4 — Typabilité et normalisation

**1. Exemple de terme non typable à forme normale typable**

Considérons le terme $M$ suivant, qui applique une fonction constante (qui ignore son argument et retourne l'identité) à un terme d'auto-application :
$$ M = (\lambda x. \lambda y. y) (\lambda z. z\,z) $$

- **Non-typabilité de $M$ :** Si $M$ était typable dans le système simple, alors par inversion des règles de typage (App et Abs), tous ses sous-termes devraient être typables dans un certain contexte. Or, le sous-terme argument $(\lambda z. z\,z)$ n'est pas typable (comme démontré à l'exercice 3). Par conséquent, le terme global $M$ est rejeté par le filtre statique du typage simple.
- **Évaluation et forme normale :** Si l'on évalue $M$ par bêta-réduction (en remplaçant $x$ par l'argument, qui n'est jamais utilisé dans le corps $\lambda y. y$), on obtient :
  $$ M \to_\beta \lambda y. y $$
  La forme normale de $M$ est la fonction identité $\lambda y. y$, qui est parfaitement typable (son type est $\sigma \to \sigma$ pour tout type $\sigma$).

**2. Conclusion et analyse critique**

**Ce que rejette le typage simple :**
Cet exemple révèle que le typage simple est un filtre **intensionnel** (qui analyse la structure syntaxique et le code) et non **extensionnel** (qui ne s'intéresse qu'au résultat final). Il rejette un terme non pas parce que son résultat est absurde, mais parce que son *chemin de calcul* potentiel contient une violation de la hiérarchie des types. Le typage simple exige que même le "code mort" (l'argument $x$ qui est jeté sans être évalué) respecte les contrats de types.

**Différence fondamentale :**
La typabilité d'un terme garantit la sûreté de son processus de calcul, tandis que la typabilité de sa forme normale ne garantit que la cohérence de sa valeur finale. Le système de typage simple ne peut pas "deviner" qu'un sous-terme mal typé sera finalement éliminé avant d'être exécuté.

**Implications pour les stratégies d'évaluation :**
- **Appel par valeur (strict) :** L'argument $(\lambda z. z\,z)$ serait évalué avant l'application, ce qui mènerait à la divergence ($\Omega$) ou à une erreur. Le rejet statique de $M$ est ici totalement justifié et protège le programmeur.
- **Appel par nom (paresseux) :** L'argument n'est jamais évalué car $x$ n'apparaît pas dans $\lambda y. y$. Sous une sémantique paresseuse, $M$ ne planterait jamais et produirait bien l'identité.

Le typage simple, en garantissant la sécurité pour *toutes* les stratégies d'évaluation, se montre conservateur : il sacrifie l'expressivité de l'appel par nom (en rejetant des programmes qui seraient sûres paresseusement) pour offrir une garantie statique absolue et indépendante de la machine d'exécution. C'est la limite intrinsèque d'un système qui achète sa sécurité au prix de l'auto-référence et de l'analyse de flux fine.

**Critères d'une bonne réponse pour ce type d'exercice ouvert :**
- Fournir un exemple syntaxiquement correct et pertinent (comme $M = (\lambda x. \lambda y. y) (\lambda z. z\,z)$).
- Prouver brièvement pourquoi le terme est rejeté (propriété des sous-termes) et montrer sa réduction.
- Mobiliser le vocabulaire adéquat (intensionnel vs extensionnel, code mort, stratégie d'évaluation).
- Faire le lien avec les concepts du chapitre (le typage comme filtre statique indépendant de la dynamique, le coût de la sécurité).

## Chapitre 11 — Curry-Howard : réduire, c'est simplifier une preuve

### Exercice 1 — Exercice 11.1 – Traduction et réduction d'un détour

On travaille sur la proposition $(A \to B) \to (A \to B)$, qui est le type de la fonction identité sur les fonctions de $A$ vers $B$. On note $A$ et $B$ des types de base quelconques.

---

## 1. Dérivation en déduction naturelle contenant un détour

On construit une preuve qui introduit l'implication $(A \to B) \to (A \to B)$ pour l'utiliser immédiatement comme prémisse majeure d'un Modus Ponens. On introduit pour cela une hypothèse intermédiaire $g : A \to B$ que l'on « renvoie » bêtement, puis on l'applique à une preuve de $A \to B$ construite à partir d'une hypothèse $f : A \to B$.

$$\frac{\displaystyle \frac{\displaystyle \frac{}{g : A \to B \vdash g : A \to B}\text{Hyp}}{\vdash \lambda g. g : (A \to B) \to (A \to B)}\to\text{-Intro}^g \qquad \frac{\displaystyle \frac{\displaystyle \frac{}{f : A \to B, x : A \vdash f : A \to B}\text{Hyp} \quad \frac{}{f : A \to B, x : A \vdash x : A}\text{Hyp}}{f : A \to B, x : A \vdash f \ x : B}\to\text{-Elim}}{f : A \to B \vdash \lambda x. f \ x : A \to B}\to\text{-Intro}^x}{\displaystyle f : A \to B \vdash (\lambda g. g)\ (\lambda x. f \ x) : A \to B}\to\text{-Elim}$$

$$\rule{6cm}{0.4pt}$$

$$\frac{\displaystyle f : A \to B \vdash (\lambda g. g)\ (\lambda x. f \ x) : A \to B}{\vdash \lambda f. (\lambda g. g)\ (\lambda x. f \ x) : (A \to B) \to (A \to B)}\to\text{-Intro}^f$$

Le **détour** est clairement visible dans la partie supérieure de l'arbre : on introduit $(A \to B) \to (A \to B)$ par une règle $\to$-Intro (en déchargeant l'hypothèse $g$), puis on élimine immédiatement cette implication par un Modus Ponens dont la prémisse mineure est $\lambda x. f \ x : A \to B$. C'est exactement la configuration « introduction suivie d'élimination de la même implication » décrite dans le chapitre.

---

## 2. Traduction en un terme lambda simplement typé

En annotant chaque règle par le terme correspondant (abstraction pour chaque introduction, application pour chaque élimination, variable pour chaque hypothèse), on lit directement le terme sous les jugements :

$$t \;=\; \lambda f^{A \to B}.\ \bigl(\lambda g^{A \to B}.\ g\bigr)\ \bigl(\lambda x^A.\ f\ x\bigr)$$

Vérification du typage :
- $\lambda g^{A \to B}. g : (A \to B) \to (A \to B)$ (identité polymorphe instanciée au type $A \to B$).
- $\lambda x^A. f\ x : A \to B$ sous l'hypothèse $f : A \to B$.
- L'application $(\lambda g. g)\ (\lambda x. f\ x)$ est donc bien typée $A \to B$.
- L'abstraction sur $f$ donne le type $(A \to B) \to (A \to B)$.

Le redex (détour computationnel) est l'application $(\lambda g. g)\ (\lambda x. f\ x)$ : une abstraction immédiatement appliquée à un argument.

---

## 3. Une étape de bêta-réduction

On réduit le redex externe :

$$(\lambda g^{A \to B}.\ g)\ (\lambda x^A.\ f\ x) \;\to_\beta\; g[g := \lambda x^A.\ f\ x] \;=\; \lambda x^A.\ f\ x$$

Le terme complet devient donc :

$$t' \;=\; \lambda f^{A \to B}.\ \lambda x^A.\ f\ x$$

Ce terme est en **forme normale** (plus aucun redex : toutes les applications sont de la forme $f\ x$ où $f$ est une variable, donc pas d'abstraction en position de fonction). Il s'agit de la fonction identité « développée » sur $A \to B$, qui prend une fonction $f$ et un argument $x$ puis applique $f$ à $x$.

---

## 4. Traduction retour et vérification de l'élimination du détour

On reconstruit l'arbre de preuve associé à $t' = \lambda f. \lambda x. f\ x$ :

$$\frac{\displaystyle \frac{\displaystyle \frac{\displaystyle \frac{}{f : A \to B, x : A \vdash f : A \to B}\text{Hyp} \quad \frac{}{f : A \to B, x : A \vdash x : A}\text{Hyp}}{f : A \to B, x : A \vdash f\ x : B}\to\text{-Elim}}{f : A \to B \vdash \lambda x. f\ x : A \to B}\to\text{-Intro}^x}{\vdash \lambda f. \lambda x. f\ x : (A \to B) \to (A \to B)}\to\text{-Intro}^f$$

**Vérification de l'élimination du détour :** dans cet arbre, chaque règle d'introduction de l'implication est soit la dernière règle de la branche, soit immédiatement suivie d'une autre introduction. Aucune introduction n'est suivie d'une élimination de la *même* implication. L'arbre est donc une **preuve directe, sans détour**, exactement comme le prédit la correspondance : réduire le terme, c'est simplifier la preuve.

**Identification précise de la substitution opérée :**

Dans la preuve initiale, le détour était structuré ainsi :
- Une sous-dérivation $\mathcal{D}$ qui, sous l'hypothèse $g : A \to B$, produit $B$ (en l'occurrence, $\mathcal{D}$ se réduit ici à l'unique feuille $g : A \to B \vdash g : A \to B$, puis est refermée en $\lambda g. g : (A \to B) \to (A \to B)$).
- Une sous-dérivation $\mathcal{E}$ qui prouve la prémisse mineure $A \to B$, à savoir $f : A \to B \vdash \lambda x. f\ x : A \to B$.

L'élimination du détour consiste à **substituer, dans la sous-dérivation $\mathcal{D}$, chaque occurrence de l'hypothèse $g : A \to B$ par la sous-dérivation complète $\mathcal{E}$**. Concrètement :
- l'unique occurrence de $g$ (qui était simplement « renvoyée » comme conclusion) est remplacée par la preuve $\lambda x. f\ x$ ;
- l'introduction intermédiaire $\to\text{-Intro}^g$ et l'élimination $\to\text{-Elim}$ qui la suivait immédiatement disparaissent ;
- il ne reste plus que la construction directe $\lambda f. \lambda x. f\ x$, où $f$ est utilisée directement comme fonction appliquée à $x$.

Autrement dit : la sous-dérivation $\mathcal{E} = (\lambda x. f\ x)$ a été substituée à l'hypothèse $g$ dans le corps de l'abstraction $\lambda g. g$, ce qui correspond exactement à la bêta-réduction $(\lambda g. g)\ (\lambda x. f\ x) \to_\beta \lambda x. f\ x$.

## Chapitre 12 — Machines abstraites : SECD et Krivine

### Exercice 1 — Déroulement de la machine par nom

**Analyse préalable**

Le terme donné est $(\lambda x.\lambda y.x)\,a\,b$. En lambda-calcul, l'application est associative à gauche. Ce terme est donc le sucre syntaxique pour $((\lambda x.\lambda y.x) a) b$.

L'évaluation commence dans l'état initial avec un environnement $e_0$ (l'environnement initial, supposé vide ou ne contenant que des variables libres globales) et une pile vide.
État initial : $(((\lambda x.\lambda y.x) a) b, e_0, [])$

---

**Étape 1 : Première transition (Push)**

Le terme courant est une application de la forme $t_1 t_2$ avec $t_1 = (\lambda x.\lambda y.x) a$ et $t_2 = b$.
On applique la règle **Push (Application)** : $(t_1 t_2, e, \pi) \to (t_1, e, (t_2, e) :: \pi)$.
La machine garde la fonction $t_1$ comme terme courant et empile l'argument $t_2$ capturé dans son environnement $e_0$.
*État 1* : $((\lambda x.\lambda y.x) a, e_0, [(b, e_0)])$

---

**Étape 2 : Deuxième transition (Push)**

Le terme courant est à nouveau une application, cette fois avec $t_1 = \lambda x.\lambda y.x$ et $t_2 = a$.
On applique à nouveau la règle **Push**. L'argument $a$ est empilé au sommet de la pile, devant $(b, e_0)$.
*État 2* : $(\lambda x.\lambda y.x, e_0, [(a, e_0), (b, e_0)])$

*Note pédagogique* : Remarquez que ni $a$ ni $b$ n'ont été évalués. Ils sont simplement emballés dans des fermetures et mis en attente sur la pile. C'est le principe de l'évaluation par nom.

---

**Étape 3 : Troisième transition (Grab)**

Le terme courant est maintenant une abstraction $\lambda x.t'$ où $t' = \lambda y.x$. La pile n'est pas vide, son sommet est la fermeture $c = (a, e_0)$.
On applique la règle **Grab (Abstraction)** : $(\lambda x.t, e, c :: \pi) \to (t, e[x \mapsto c], \pi)$.
La machine attrape l'argument au sommet de la pile, dépouille le lambda, et entre dans le corps de la fonction en étendant l'environnement $e_0$ avec la liaison $x \mapsto (a, e_0)$. On note ce nouvel environnement $e_1 = e_0[x \mapsto (a, e_0)]$.
*État 3* : $(\lambda y.x, e_1, [(b, e_0)])$

---

**Étape 4 : Quatrième transition (Grab)**

Le terme courant est une nouvelle abstraction $\lambda y.x$. La pile contient encore un argument, la fermeture $(b, e_0)$.
On applique la règle **Grab** une seconde fois. L'environnement $e_1$ est étendu avec la liaison $y \mapsto (b, e_0)$. On note ce nouvel environnement $e_2 = e_1[y \mapsto (b, e_0)]$.
*État 4* : $(x, e_2, [])$

*Note pédagogique* : La pile est maintenant vide. L'environnement $e_2$ contient à la fois la définition de $x$ et celle de $y$.

---

**Étape 5 : Cinquième transition (Lookup)**

Le terme courant est la variable $x$.
On applique la règle **Lookup (Variable)** : $(x, e, \pi) \to (u, e', \pi)$ si $e(x) = (u, e')$.
La machine consulte l'environnement courant $e_2$ pour y chercher la valeur de $x$. Par construction à l'étape 3, $e_2(x) = (a, e_0)$.
La machine remplace donc le terme courant par $a$ et l'environnement par $e_0$.
*État 5* : $(a, e_0, [])$

---

**Arrêt de la machine et fermeture finale**

La machine s'arrête car le terme courant $a$ est une variable (ou une constante) et la pile $\pi$ est vide. Aucune règle n'est plus applicable.
La **fermeture finale produite** est $(a, e_0)$. Si $a$ est une variable libre ou une constante, sa reconstitution donne simplement $a$.

---

**Pourquoi le terme $b$ n'a-t-il jamais été évalué ni substitué ?**

C'est l'illustration parfaite de l'évaluation paresseuse (ou par nom) implémentée par la machine de Krivine :
1. **Empilement sans évaluation** : Dès le début, $b$ a été empilé sous forme de fermeture $(b, e_0)$ sans aucun calcul préalable (Étape 1).
2. **Liaison inutilisée** : À l'Étape 4, cette fermeture a été associée à la variable $y$ dans l'environnement $e_2$.
3. **Abandon** : Le corps de la fonction finale étant simplement $x$, la variable $y$ n'y apparaît jamais. Lors du Lookup de l'Étape 5, la machine n'a besoin que de la valeur de $x$. La fermeture $(b, e_0)$ reste dans l'environnement $e_2$ mais n'est jamais consultée. Elle sera ultimement ignorée.

Le coût de traitement de $b$ est donc strictement nul en temps de calcul effectif : $b$ n'est ni évalué, ni dupliqué, ni substitué. Si $b$ avait été un terme divergent (comme $\Omega$), la machine aurait tout de même terminé et retourné $a$, prouvant que la machine par nom peut terminer là où l'appel par valeur bouclerait.

## Chapitre 13 — Le coût de la réduction : du nombre de pas au temps réel

### Exercice 1 — Anatomie d'une explosion

**1. Nombre exact de pas bêta pour $M_n z$ (Statut : PROUVÉ)**

D'après le chapitre, la suite de termes $M_n$ est définie par $M_0 = x$ et $M_{n+1} = (\lambda y. y y) M_n$. Le texte établit que la réduction de $M_n$ en son terme résultant $M'_n$ (où $x$ apparaît $2^n$ fois) prend exactement $n$ pas bêta. 

Lorsque l'on applique $M_n$ à une variable libre $z$, on obtient le terme $M_n z$. La réduction de ce terme consiste d'abord à réduire $M_n$ en $M'_n$, ce qui prend $n$ pas. Le terme résultant est $M'_n z$. Puisque $M'_n$ est un arbre complet d'applications de la variable $x$ (par exemple, $(x x) (x x)$ pour $n=2$), la tête de l'application est une variable. Il n'y a donc plus de redex bêta (ni en tête, ni dans les arguments, puisque $z$ et $x$ sont des variables). Le terme $M'_n z$ est sous forme normale.

**Conclusion :** Le nombre exact de pas bêta pour atteindre la forme normale de $M_n z$ est exactement **$n$**.

---

**2. Transitions de la machine de Krivine pour $(\lambda x. w) (M_n z)$ (Statut : PROUVÉ)**

La machine de Krivine procède par évaluation faible (de tête) avec des fermetures. Évaluons le terme $T = (\lambda x. w) (M_n z)$ :
1. **Transition 1 (Push) :** La machine décompose l'application. Elle empile la fermeture de l'argument $(M_n z, \emptyset)$ sur la pile et continue l'évaluation avec le terme fonction $\lambda x. w$.
2. **Transition 2 (Abstraction) :** La machine rencontre le lambda. Elle dépile le premier argument $(M_n z, \emptyset)$, lie la variable $x$ à cette fermeture dans l'environnement, et entre dans le corps de la fonction, qui est $w$.
3. **Transition 3 (Variable / Arrêt) :** Le terme courant est la variable $w$. La machine cherche $w$ dans l'environnement. Comme $w$ est libre (ou une valeur de base), la machine s'arrête et retourne la fermeture correspondante.

**Conclusion :** L'argument $M_n z$ a été encapsulé dans une fermeture (un simple pointeur) et n'a **jamais été parcouru ni évalué**. Le nombre de transitions de la machine est constant (de l'ordre de 3 transitions élémentaires), **strictement indépendant de $n$**.

---

**3. Rapport asymptotique et démarche expérimentale (Statut : EXPÉRIMENTAL)**

*Démarche attendue :* Pour répondre à cette question, il faut implémenter un évaluateur utilisant des graphes de partage (où les sous-termes sont liés par des pointeurs) et un compteur de nœuds mémoire, puis le comparer à un compteur de nœuds sur l'arbre syntaxique déplié (où chaque duplication crée de nouveaux nœuds).

*Valeurs théoriques observables :*
- **Arbre déplié :** La taille de l'arbre final $M'_n z$ croît exponentiellement, soit $O(2^n)$ nœuds.
- **Graphe partagé :** Lors de la construction de $M_{n+1} = (\lambda y. y y) M_n$, le sous-terme $M_n$ n'est pas copié ; les deux occurrences de $y$ pointent vers la même racine de $M_n$. La taille du graphe croît donc linéairement, ajoutant seulement un nœud lambda et un nœud application par étape, soit $O(n)$ nœuds.

**Rapport asymptotique :** Le rapport (taille du graphe partagé) / (taille de l'arbre déplié) est en $O\left(\frac{n}{2^n}\right)$, ce qui tend vers $0$ quand $n \to \infty$. L'arbre est exponentiellement plus grand que le graphe.

*Question de synthèse : Ressources payées vs masquées*
- **Scénario 1 (Pas bêta syntaxiques) :** Le modèle « paye » le temps de calcul abstrait ($n$ pas), mais **masque** le temps réel et le coût de copie (l'explosion de la taille des termes substitués).
- **Scénario 2 (Machine de Krivine) :** Le modèle « paye » le temps réel d'exécution (constant, grâce à la paresse), mais **masque** la largeur de l'arbre et la mémoire qu'il faudrait allouer si l'argument devait finalement être forcé.
- **Scénario 3 (Graphe partagé) :** Le modèle « paye » la mémoire de stockage réelle ($O(n)$ nœuds), mais **masque** le temps de calcul qu'il faudrait pour déplier ce graphe et la largeur structurelle de l'arbre sous-jacent ($O(2^n)$).

### Exercice 3 — Résumé de l'invariance

**Exemple de réponse modèle :**

L'invariance de l'ordre gauche-extérieur (Accattoli et Dal Lago 2016) est un résultat **(CONNU)** fondamental, dont la preuve complète dépasse le cadre de cet ouvrage. Elle repose sur l'articulation entre la stratégie LO et le partage utile.

La **substitution linéaire** consiste à ne remplacer qu'une seule occurrence de variable à la fois, évitant la duplication globale immédiate. Le **partage utile**, lui, est une restriction sémantique plus forte : une substitution n'est effectuée et comptabilisée que si elle contribue directement à la création d'un redex qui sera effectivement réduit plus tard (c'est-à-dire lorsque le terme substitué est exposé en position de fonction).

La stratégie LO est cruciale car elle impose un ordre séquentiel strict qui évalue toujours le redex le plus externe en premier. Ainsi, lorsqu'on substitue un terme, on sait immédiatement et localement s'il sera exposé (utile) ou s'il restera bloqué sous un lambda ou jeté (inutile), sans avoir à deviner le futur du calcul. Cette décidabilité locale permet de borner les transitions de la machine à environnements par un polynôme du nombre de pas LO, assurant ainsi la simulation polynomiale avec la machine de Turing.

---

**Critères d'une bonne réponse :**
1. **Distinction conceptuelle :** Avoir clairement séparé la substitution linéaire (mécanisme syntaxique de copie unitaire) du partage utile (critère sémantique de nécessité de la substitution pour créer un redex).
2. **Rôle de la stratégie LO :** Avoir expliqué que l'ordre gauche-extérieur garantit la décidabilité locale de l'utilité (on ne réduit jamais un argument avant qu'il ne soit nécessaire, ce qui évite les substitutions inutiles).
3. **Mention des statuts :** Avoir explicitement indiqué que le théorème est **(CONNU)** et que sa preuve intégrale (machines à environnements, dérivées de substitutions) n'est pas reconstructuite dans le présent chapitre.

### Exercice 4 — Indépendance relative des ressources

**1. Construction du terme $P_n$**

Soit $w$ une variable libre et $A_1, A_2, \dots, A_n$ une suite de termes quelconques (par exemple, des variables $a_1, \dots, a_n$). Définissons le terme $P_n$ comme une chaîne d'applications associatives à gauche :
$$P_n = (\lambda x. w) A_1 A_2 \dots A_n$$
Ce qui s'écrit explicitement : $((\dots((\lambda x. w) A_1) A_2) \dots A_n)$.

---

**2. Analyse du nombre de pas bêta (Temps)**

En stratégie gauche-extérieur (ou évaluation faible de tête), le redex le plus externe est $(\lambda x. w) A_1$. 
- **Pas 1 :** $(\lambda x. w) A_1 \to w$. La variable $x$ n'apparaît pas dans le corps, donc $A_1$ est jeté.
Le terme résultant est $w A_2 \dots A_n$. Puisque $w$ est une variable libre, elle est en forme normale de tête. Aucune réduction de tête n'est plus possible.
**Conclusion :** Le nombre de pas bêta de tête est exactement **$1$** (une constante $C=1$, indépendante de $n$).

---

**3. Analyse de la machine de Krivine (Mémoire)**

Simulons l'évaluation de $P_n$ sur la machine à fermetures :
1. La machine rencontre une cascade d'applications. Elle descend l'arbre syntaxique en empilant successivement les fermetures des arguments : $(A_n, \emptyset)$, puis $(A_{n-1}, \emptyset)$, \dots, jusqu'à $(A_1, \emptyset)$.
2. À ce stade, la pile contient exactement **$n$ fermetures**. C'est le pic de mémoire (profondeur de pile).
3. La machine évalue ensuite $\lambda x. w$. Elle dépile $(A_1, \emptyset)$, lie $x$ dans l'environnement, et entre dans le corps $w$.
4. $w$ est une variable libre, la machine s'arrête.

**Conclusion :** La mémoire maximale (profondeur de la pile) est au moins **$n$**.

---

**4. Conclusion sur l'indépendance des ressources (Statut : PROUVÉ)**

Cet exemple démontre rigoureusement que le « temps » de calcul (mesuré par le nombre de pas bêta, ici $O(1)$) et la « mémoire » (mesurée par la profondeur de la pile ou l'espace de stockage des environnements, ici $O(n)$) sont des **ressources indépendantes** en lambda-calcul. Un terme peut exiger un espace de travail arbitrairement grand pour accumuler des contextes d'évaluation, tout en se résolvant en un nombre de pas de réduction minimal. Cela souligne que l'invariance polynomiale du temps (Accattoli et Dal Lago) ne garantit en rien une invariance de l'espace, justifiant la nécessité d'analyser séparément la complexité spatiale dans le programme RTC.

## Chapitre 15 — Atlas des traductions : ce qui est conservé, ce qui est perdu

### Exercice 1 — La fiche de traduction des indices

**1. Domaine et Codomaine**
- **Domaine** : Le lambda-calcul pur avec des noms de variables (arbres syntaxiques nommés).
- **Codomaine** : Le lambda-calcul avec indices de De Bruijn (entiers naturels représentant la distance au lieur).

**2. Énoncé de correction**
Le théorème de correction établit que si $M \rightarrow_\beta N$ dans le domaine, alors $T(M) \rightarrow^* T(N)$ dans le codomaine, où $T$ est la fonction de traduction. De plus, l'alpha-équivalence complexe du domaine devient la stricte identité syntaxique dans le codomaine : $M \equiv_\alpha N \iff T(M) = T(N)$.

**3. Coût en temps**
Lors d'une substitution traversant $k$ lieurs, l'opération de décalage (*shifting*) doit incrémenter les indices des variables libres du terme substitué. La complexité de cette opération est $O(|N|)$, où $|N|$ est la taille du terme à décaler, car l'algorithme doit parcourir l'intégralité de l'arbre syntaxique une fois pour appliquer le décalage conditionnel. Le coût ne dépend pas de $k$ en terme de complexité asymptotique de parcours, mais l'opération doit être répétée ou ajustée selon la profondeur.

**4. Coût en taille**
La taille structurelle (nombre de nœuds de l'arbre syntaxique) est strictement conservée : elle reste linéaire, $O(n)$, où $n$ est la taille du terme source. La taille mémoire peut même être légèrement réduite, les chaînes de caractères (noms) étant remplacées par des entiers (indices).

**5. Ressources conservées et perdues**
- **Conservées** : Puissance de calcul (Turing-complétude), confluence, structure arborescente, associativité.
- **Perdues** : Lisibilité humaine immédiate (les noms explicites disparaissent au profit d'entiers positionnels).

**6. Statuts**
- Identité syntaxique pour l'alpha-équivalence : **PROUVÉ** (Barendregt 1984).
- Correction de la bêta-réduction : **PROUVÉ**.
- Bornes de coût (temps et taille) pour le décalage : **PROUVÉ** (Accattoli et Dal Lago 2016).

### Exercice 2 — Composition de traductions et dégradation des bornes

**1. Analyse de la première traduction (Termes $\lambda$ vers combinateurs $S, K, I$)**

L'abstraction par crochets naïve est définie récursivement par les règles suivantes :
- $[x].x = I$
- $[x].y = K y$ (pour $y \neq x$)
- $[x].(M N) = S ([x].M) ([x].N)$

**Coût en espace (taille des termes)** :
Lorsqu'on traduit un terme comportant des abstractions imbriquées sur un corps contenant des applications, la règle $[x].(M N)$ introduit le combinateur $S$ et force la descente récursive dans les deux sous-termes. Pour certaines familles de termes de taille $n$ (par exemple, des termes de la forme $\lambda x_1. \lambda x_2. \dots \lambda x_k. M$ où $M$ est un arbre d'applications complet utilisant les variables $x_i$), la taille du terme combinatoire résultant $C(M)$ croît de manière exponentielle.

Plus précisément, la taille du terme traduit est bornée supérieurement par $O(2^n)$. Surtout, il existe des familles de termes pour lesquelles la taille pire cas est exactement $\Theta(2^n)$ (ce qui implique qu'une borne inférieure $\Omega(2^n)$ est effectivement atteinte pour ces termes). La complexité en espace de la traduction naïve est donc exponentielle dans le pire cas.

**Coût en temps de la traduction** :
Le temps nécessaire pour construire ce terme est au moins proportionnel à sa taille, donc $\Omega(2^n)$ dans le pire cas.

---

**2. Analyse de la seconde traduction (Évaluation sur machine à pile)**

La machine à pile abstraite doit charger, parcourir et réduire le terme combinatoire $C(M)$.

**Coût en temps d'évaluation** :
Puisque la machine doit au minimum lire ou initialiser son état avec le code combinatoire, et que la taille de ce code est $\Theta(2^n)$ pour les termes du pire cas identifiés ci-dessus, le temps d'évaluation est mécaniquement borné inférieurement par la taille de l'entrée. Le coût en temps de l'évaluation sur la machine à pile est donc $\Omega(2^n)$ dans le pire cas. (De plus, chaque réduction du combinateur $S$ duplique son argument, ce qui peut amplifier cette explosion lors de l'exécution, mais la simple lecture du code suffit à établir la borne $\Omega(2^n)$).

**Coût en espace d'évaluation** :
L'espace mémoire nécessaire à la machine pour stocker la pile et le code est également $\Omega(2^n)$ dans le pire cas, car il faut allouer la structure de données représentant le terme combinatoire de taille $\Theta(2^n)$.

---

**3. Borne de coût composée**

Pour un terme source de taille $n$, la composition des deux traductions donne :
- **Espace** : $O(2^n)$ en général, et $\Theta(2^n)$ (donc $\Omega(2^n)$) pour certaines familles de termes.
- **Temps** : $\Omega(2^n)$ dans le pire cas (coût dominé par la génération et le parcours du terme combinatoire).

---

**4. Identification de l'étape de dégradation irréversible**

La dégradation asymptotique se produit **dès la première traduction** (l'abstraction par crochets naïve). C'est à cette étape que la borne passe de linéaire (taille du terme $\lambda$ source) à exponentielle (taille du terme combinatoire).

**Pourquoi la machine à pile ne peut pas "récupérer" la compacité perdue :**
La machine à pile est un évaluateur aveugle à la sémantique de haut niveau : elle exécute les instructions (ou réduit les combinateurs) qu'on lui fournit sans connaître leur origine. L'abstraction par crochets a détruit la structure lexicale (les lieurs $\lambda$ et la portée des variables) pour la remplacer par une distribution globale et explicite de l'information via les combinateurs $S$ et $K$. 

Cette transformation est à sens unique : la machine à pile ne dispose d'aucun mécanisme de "dé-compilation" ou de factorisation *a posteriori*. Elle ne peut pas deviner que deux sous-arbres identiques dans le terme combinatoire proviennent d'une même variable liée par un $\lambda$ unique. Elle est donc condamnée à allouer, parcourir et réduire la structure exponentielle telle qu'elle lui a été fournie. La compacité est perdue de manière irréversible car l'information de partage (le lieur) a été éliminée au profit de la duplication syntaxique explicite.

### Exercice 3 — Séparation des précisions sémantiques

Pour séparer ces notions, rappelons les définitions :
- **Valeur** (évaluation par valeur) : une abstraction $\lambda x. M$.
- **Forme normale de tête (HNF)** : un terme de la forme $\lambda x_1 \dots \lambda x_m. y M_1 \dots M_k$ (où $y$ est une variable).
- **Forme normale complète (FNC)** : un terme ne contenant aucun $\beta$-rédex.

**1. Terme $T_1$ (Valeur mais pas en FNC)**
Posons $T_1 = \lambda x. (\lambda y. y) x$.
- **Valeur** : $T_1$ est une abstraction, c'est donc une valeur pour l'évaluation par valeur.
- **Pas en FNC** : Le corps de l'abstraction contient le rédex $(\lambda y. y) x$.
- **Réduction** : $T_1 \rightarrow \lambda x. x$ (qui est sa FNC).

**2. Terme $T_2$ (HNF, ni valeur, ni FNC, diverge en complet)**
Posons $\Omega = (\lambda z. z z)(\lambda z. z z)$ et $T_2 = (\lambda x. x) (y \Omega)$, où $y$ est une variable libre.
- **Ni valeur** : $T_2$ est une application, pas une abstraction.
- **Ni FNC** : $T_2$ contient le rédex de tête $(\lambda x. x) M$ et le rédex $\Omega$.
- **Possède une HNF** : La réduction de tête s'arrête dès qu'elle atteint une forme $\lambda \dots y \dots$. Ici, $T_2 \rightarrow_{tête} y \Omega$. Le terme $y \Omega$ est une HNF (avec $m=0$ lambda en tête, et la variable de tête est $y$).
- **Diverge en réduction complète** : Pour obtenir la FNC de $y \Omega$, il faut réduire l'argument $\Omega$. Or, $\Omega \rightarrow \Omega \rightarrow \dots$ diverge à l'infini.

**3. Démonstration des séparations (Statut : PROUVÉ)**
Les réductions ci-dessus prouvent formellement que :
- Être une valeur n'implique pas d'être en FNC ($T_1$).
- Posséder une HNF n'implique pas d'être une valeur ($T_2 \rightarrow^* y \Omega$ n'est pas une abstraction).
- Posséder une HNF n'implique pas la terminaison de la réduction complète ($T_2$ diverge).

### Exercice 4 — Réfutation de l'équivalence de coût

**1. Réfutation de l'énoncé (Statut : RÉFUTÉ)**
L'affirmation selon laquelle le coût en temps est identique à une constante multiplicative près confond la **puissance de calcul** (calculabilité, classe des fonctions récursives) et le **coût métrique** (complexité temporelle physique). Comme le démontrent Accattoli et Dal Lago (2016), le surcoût d'implémentation d'un pas bêta peut être polynomial, et non constant.

**2. Contre-exemple 1 : Substitution explicite vs Fermetures**
- **Lambda-calcul pur (arbres)** : Substituer un terme $M$ de taille $n$ dans un contexte où la variable apparaît $k$ fois exige de copier la syntaxe de $M$ $k$ fois. Le coût physique d'un seul pas bêta est $O(k \times n)$, ce qui peut mener à un coût global polynomial (ex: $O(N^2)$ ou $O(N^3)$ pour un terme de taille $N$).
- **Machine de Krivine / Graphes** : La substitution est remplacée par la création d'une fermeture (closure) ou d'un pointeur partagé. Le coût d'un pas bêta tombe à $O(1)$ en temps réel. Le surcoût de la réécriture d'arbres par rapport aux fermetures est donc polynomial, réfutant l'équivalence à constante près.

**3. Contre-exemple 2 : Accès à l'environnement**
- **Réécriture d'arbres nommés** : La variable est remplacée directement lors de la substitution, l'accès est 'gratuit' une fois la copie faite.
- **Machine SECD avec indices de De Bruijn** : L'accès à une variable nécessite de parcourir l'environnement (une liste ou un tableau) jusqu'à l'indice $i$. Le coût d'accès est $O(i)$. Sur une séquence de $P$ pas de calcul, le surcoût administratif de recherche dans l'environnement s'accumule et introduit un facteur polynomial par rapport au modèle de coût abstrait.

**Conclusion** : Le surcoût n'est pas une simple constante $C$, mais une fonction de la taille des données manipulées (taille du terme, profondeur de l'environnement). L'équivalence de coût à constante près est formellement **RÉFUTÉE**.

### Exercice 5 — Rédaction critique d'une ligne du tableau

**Critères d'une bonne réponse** : Le paragraphe doit justifier le statut épistémologique (PROUVÉ, CONNU, EXPÉRIMENTAL) en s'appuyant sur la nature du surcoût administratif (décalage, explosion combinatoire, accès mémoire, comptabilité de graphes) et sur les théorèmes d'invariance.

**Modèle de réponse pour la ligne 'Temps d'évaluation'** :

- **Indices (De Bruijn) - PROUVÉ (Surcoût shift)** : Le surcoût temporel provient exclusivement de l'opération de décalage (*shifting*) nécessaire lors des substitutions traversant des lieurs. Ce surcoût est **PROUVÉ** car la complexité de l'opération est formellement bornée (parcours linéaire du terme substitué) et son impact sur le temps global est rigoureusement encadré par les théorèmes d'invariance d'Accattoli et Dal Lago (2016).

- **Combinateurs (S,K) - CONNU (Surcoût combin.)** : La réduction des combinateurs $S$ et $K$ engendre un nombre de pas de réduction supérieur au nombre de pas bêta originaux, et l'abstraction naïve peut causer une explosion de la taille. Ce statut est **CONNU** car il repose sur des théorèmes établis dans la littérature (Hindley et Seldin 2008), bien que les bornes exactes dépendent fortement des algorithmes d'optimisation (abstraction par crochets) choisis, qui complexifient les règles de réécriture.

- **Machines (SECD/Krivine) - PROUVÉ (Surcoût accès)** : Le temps d'évaluation est dominé par les accès à l'environnement et l'allocation de fermetures. Ce surcoût est **PROUVÉ** polynomial et contrôlé. Accattoli et Dal Lago (2016) ont démontré que le nombre de pas bêta (stratégie *leftmost-outermost*) est une mesure invariante et raisonnable du temps, garantissant que la surcharge administrative de la machine reste une fonction polynomiale du calcul pur.

- **Graphes (Lamping) - EXPÉRIMENTAL (Overhead)** : Bien que la réduction optimale minimise théoriquement le travail de duplication, elle alourdit chaque pas d'une comptabilité complexe (gestion des *fans*, appariements, étiquetage des arêtes). Le statut est **EXPÉRIMENTAL** concernant le temps d'horloge réel : sur des programmes courants non massivement duplicatifs, cette surcharge administrative constante ou logarithmique rend souvent l'algorithme plus lent en pratique qu'une machine naïve. L'optimalité théorique ne se traduit pas systématiquement en rapidité pratique, une observation empirique non prouvée en général.

- **Types (Curry-Howard) - PROUVÉ (Borné)** : Le typage simplement typé garantit la normalisation forte. Le temps d'évaluation est donc strictement **PROUVÉ** comme étant fini et borné pour tout terme bien typé. Bien que la borne supérieure de ce temps puisse être non élémentaire (tour d'exponentielles), l'absence de divergence et la terminaison garantie en font un coût temporel théoriquement maîtrisé et prouvé par les candidats de réductibilité.

