# Vérification formelle (Lean 4) — Du Lambda-calcul aux Réseaux de Neurones

Moteur : Lean 4.36 + Mathlib · formalisation : qwen-3.7-max-thinking · contrôle de fidélité : deepseek-v4.1-flash.
Une preuve n'est comptée que si Lean la compile sans `sorry`, `admit` ni `axiom`, et si un second modèle juge l'énoncé Lean fidèle au livre.

| Résultat | Nombre |
|---|---|
| non prouvé | 9 |
| hors champ | 8 |
| prouvé, mais formalisation infidèle | 1 |

## Prouvé, mais formalisation infidèle (1)

### E014 · chapitre 7 · Théorème (comptage des fermetures)
Statut annoncé par le livre : PROUVÉ · essais : 3

> Soit un réseau déterministe d'ensemble de configurations $\mathcal{S}$, $|\mathcal{S}|=C$, et un décodage $\delta:\mathcal{S}\rightharpoonup\text{valeurs}$. On suppose la simulation *reprenable* : pour toute valeur close $v$ produite par la machine, il existe une configuration atteignable $s_v$ avec $\delta(s_v)=v$, depuis laquelle le réseau reproduit le calcul de la machine pour tout continuant de test. Alors le nombre de fermetures deux à deux *comportementalement distinctes* ainsi représentables est au plus $C$

Écart relevé : L'hypothèse h_reprenable ne requiert pas que la configuration s soit atteignable, ni que v soit effectivement produite par la machine. Le théorème couvre donc toutes les valeurs décodées par une configuration arbitraire, un ensemble potentiellement plus large que les fermetures représentables au sens du livre. Il est plus général (plus fort) que l'énoncé, même si la borne C reste la même.

Hypothèses ajoutées : Aucune hypothèse ajoutée. Seule la modélisation : comportement v k modélise la réponse sémantique de la fermeture v sur le continuant k, 𝒮 est fini (Fintype, conformément à |𝒮|=C), et S est l'ensemble (Finset) des valeurs représentées, deux à deux comportementalement distinctes — ce qui est exactement l'objet compté par l'énoncé, non la conclusion.

Fichier : `verification_lean/E014.lean`

## Non prouvé (9)

### E001 · chapitre 1 · Lemme (1.1 (Invariance des variables libres)
Statut annoncé par le livre : PROUVÉ · essais : 3

> *Si $t_1$ et $t_2$ sont $\alpha$-équivalents, alors $FV(t_1) = FV(t_2)$.* *Preuve.* La preuve procède par induction sur la dérivation de l'$\alpha$-équivalence. Le seul cas non trivial est le renommage sous une abstraction : $(\lambda x.\, t) \equiv_\alpha (\lambda y.\, t[x := y])$, où $y \notin FV(t)$. Par définition, $FV(\lambda x.\, t) = FV(t) \setminus \{x\}$. Pour le terme renommé, $FV(\lambda y.\, t[x := y]) = FV(t[x := y]) \setminus \{y\}$. Puisque $y$ est fraîche, le remplacement de $x$ par $y$ dans $t$ retire $x$ de l'ensemble des variables libres et y ajoute $y$. En soustrayant ensuite $\{y\}$ par l'abstraction, on retombe exactement sur $FV(t) \setminus \{x\}$. $\blacksquare$

Hypothèses ajoutées : Aucune hypothèse ajoutée. Formalisation fidèle de l'énoncé du livre.

Dernier blocage : Fichier.lean:32:61: error: Application type mismatch: The argument
  h
has type
  a ≠ x ∧ (a ∈ s ∨ a ∈ t)
but is expected to have type
  a ∈ s ∨ a ∈ t
in the application
  Or.imp (fun h' => ⟨h.left, h'⟩) (fun h' => ⟨h.left, h'⟩) h
Fichier.lean:42:89: error: unsolved goals
case mpr
s : Finset ℕ
x : ℕ
h : x ∉ s
a : ℕ
h' : a ∈ s
⊢ ¬a = x
Fichier.lean:62:6: error: unsolved goals
case pos
z x : ℕ
hzx :

Fichier : `verification_lean/E001.lean`

### E002 · chapitre 1 · Lemme (1.2 (Substitution composée)
Statut annoncé par le livre : PROUVÉ · essais : 3

> *Soient $x$ et $y$ deux variables distinctes telles que $x \notin FV(v)$. Alors pour tout terme $t$, on a l'égalité (à $\alpha$-équivalence près) :* $$ t[x := u][y := v] = t[y := v][x := u[y := v]] $$ *Preuve.* Par induction structurelle sur $t$. *Cas 1 : $t = z$ (une variable).* - Si $z = x$, alors $x[x := u][y := v] = u[y := v]$. Et $x[y := v][x := u[y := v]] = x[x := u[y := v]] = u[y := v]$. - Si $z = y$, alors $y[x := u][y := v] = y[y := v] = v$. Et $y[y := v][x := u[y := v]] = v[x := u[y := v]]$. Puisque $x \notin FV(v)$ par hypothèse, $v[x := u[y := v]] = v$. - Si $z \neq x$ et $z \neq y$, les deux côtés se réduisent trivialement à $z$. *Cas 2 : $t = t_1\ t_2$.* L'hypothèse d'induction

Hypothèses ajoutées : Aucune hypothèse ajoutée. On utilise FreshBinders pour modéliser la convention de Barendregt (variables liées fraîches par rapport aux variables libres et aux variables de substitution).

Dernier blocage : Fichier.lean:36:4: error: unsolved goals
case neg
y x : Var
u : Term
h : x ∉ {y}
hxy : ¬y = x
⊢ (if False then u else Term.var y) = Term.var y
Fichier.lean:45:4: error: unsolved goals
case pos
y : Var
t : Term
ih : ∀ {x : Var} {u : Term}, x ∉ FV t → t[x := u] = t
u : Term
h : y ∉ FV t \ {y}
⊢ (if True then Term.lam y t else Term.lam y (t[y := u])) = Term.lam y t
Fichier.lean:49:18: error: Applicat

Fichier : `verification_lean/E002.lean`

### E003 · chapitre 1 · Lemme (1.3 (Échange des renommages)
Statut annoncé par le livre : PROUVÉ · essais : 3

> *Soient $x$ et $y$ deux variables distinctes. Pour tout terme $t$, si $z$ est une variable fraîche (n'apparaissant ni dans $t$, ni dans $u$), alors :* $$ t[x := z][z := y] = t[x := y] $$ *Preuve.* Par induction sur $t$. *Cas $t = w$ (variable).* Si $w = x$, $x[x:=z][z:=y] = z[z:=y] = y$, et $x[x:=y] = y$. Si $w \neq x$, $w[x:=z][z:=y] = w[z:=y]$. Puisque $z$ est fraîche, $z \neq w$, donc $w[z:=y] = w$. Et $w[x:=y] = w$. *Cas $t = t_1\ t_2$.* Application directe de l'hypothèse d'induction. *Cas $t = \lambda w.\, t_1$.* On suppose $w \neq x, z, y$ par $\alpha$-conversion. $(\lambda w.\, t_1)[x:=z][z:=y] = \lambda w.\, (t_1[x:=z][z:=y]) = \lambda w.\, t_1[x:=y]$ par hypothèse d'induction. $\bla

Hypothèses ajoutées : Convention de Barendregt (NoBoundVarEq z t) : aucune variable liée dans t n'est égale à z. Cela correspond à l'α-conversion évoquée dans la preuve du livre. De plus, on suppose x ≠ y (sinon le résultat est trivial mais l'énoncé le mentionne implicitement en disant 'variables distinctes').

Dernier blocage : Fichier.lean:92:8: error: Type mismatch
  ih hz₁ hbv₁
has type
  subst z (var y) (subst x (var z) t₁) = subst x (var y) t₁
but is expected to have type
  z = x


Fichier : `verification_lean/E003.lean`

### E009 · chapitre 7 · Lemme (d'accès)
Statut annoncé par le livre : PROUVÉ · essais : 3

> Si $e\models E$ et $k<|E|$, la procédure $\mathrm{LIRE}(e,k)$ — suivre $k$ fois le champ $p$, puis lire les deux champs de valeur — rend exactement la $k$-ième valeur de $E$, en $k$ sauts de pointeur et $k+1$ lectures de cellule

Dernier blocage : Fichier.lean:72:13: error: Insufficient number of fields for `⟨...⟩` constructor: Constructor `Eq.refl` does not have explicit fields, but 2 were provided
Fichier.lean:73:6: error: No goals to be solved
Fichier.lean:87:6: error: Tactic `constructor` failed: no applicable constructor found

case succ.cons
m : Addr → Cell
e : Addr
E : List Value
k : ℕ
hmod : Models m e E
hk : k < E.length
n' : ℕ
ih 

Fichier : `verification_lean/E009.lean`

### E010 · chapitre 7 · Lemme (de borne inférieure (accès)
Statut annoncé par le livre : PROUVÉ · essais : 3

> Dans le modèle du *lecteur à pointeurs* — il ne connaît d'abord que $e$, et ne peut lire qu'une cellule dont l'adresse apparaît dans $e$ ou dans une cellule déjà lue — la borne $k+1$ est optimale sur la famille suivante : chaînes fraîches de longueur $n+1$ dont toutes les valeurs sont des fermetures *closes* ($e_v=0$) deux à deux distinctes

Hypothèses ajoutées : Structure FreshChain : orbites de p injectives (pas de cycle), valeurs distinctes sur la chaîne, parent de p^i(e) = p^{i+1}(e) pour i<n, parent de p^n(e)=0, adresses de la chaîne non nulles, et fraîcheur no_external_parent (aucune cellule hors chaîne n'a pour parent une adresse de la chaîne) — indispensable pour qu'on ne découvre pas p^k(e) par une cellule externe. hypothèse hobtains (la lecture de l'adresse p^n(e) a lieu) spécifie ce qu'est « lire la valeur d'indice n », elle n'est pas la conclusion (longueur ≥ n+1).

Dernier blocage : Fichier.lean:49:2: error(lean.synthInstanceFailed): failed to synthesize instance of type class
  Decidable (a ∈ known)

Hint: Type class instance resolution failures can be inspected with the `set_option trace.Meta.synthInstance true` command.
Fichier.lean:52:55: error: unsolved goals
mem : Memory
known : Set Address
a : Address
h : a ∉ known
⊢ sorry () = known
Fichier.lean:53:8: warning: declara

Fichier : `verification_lean/E010.lean`

### E012 · chapitre 7 · Proposition (séparation chaînage / copie)
Statut annoncé par le livre : PROUVÉ · essais : 3

> Considérons la famille $$F_{n,d}=(\lambda x_1.\cdots\lambda x_d.\ G^{\,n}\,I)\ a_1\cdots a_d,\qquad G=\lambda y.\ x_1 .$$ Variante *chaînée* : $n+d$ cellules, et $n(d+1)$ lectures, car $x_1$ est à l'indice $d$ dans chaque appel. Variante *plate* (l'environnement est un vecteur recopié à chaque appel, accès en $O(1)$) : $d+n(d+1)$ entrées, et $n$ lectures. Donc l'espace est $\Theta(n+d)$ contre $\Theta(nd)$. Si l'on remplace $G$ par $G'=\lambda y.y$, qui n'utilise pas sa capture, la variante chaînée fait $n$ lectures tandis que la plate recopie toujours $n(d+1)$ entrées : le *temps* devient $\Theta(n)$ contre $\Theta(nd)$.

Dernier blocage : réponse illisible : qwen-3.7-max-thinking : pas de réponse

### E013 · chapitre 7 · Lemme (d'arité)
Statut annoncé par le livre : PROUVÉ · essais : 3

> Soit $r\ge 1$ 1. L'appel curryfié complet prend exactement $r$ transitions `β`, alloue $r$ cellules, fabrique $r-1$ fermetures intermédiaires, et atteint $t$ dans l'environnement $[a_r,\dots,a_1]$, comme l'appel $r$-aire direct qui, lui, prend $1$ transition et $1$ cadre de $r$ entrées. Les résultats coïncident. 2. Si l'interface du callee transporte au plus $w$ valeurs par unité de temps, tout appel $r$-aire coûte au moins $\lceil r/w\rceil$ unités de temps, et le produit largeur $\times$ temps est $\ge r$. 3. La curryfication ($w=1$) atteint ce produit : $1\times r=r$. Elle est donc *optimale en produit* et *pessimale en latence* dès que $w>1$.

Hypothèses ajoutées : Pour la partie 3 (latence pessimale stricte), j'ajoute r ≥ 2 : quand r = 1, la latence curryfiée (1) égale l'optimum ⌈1/w⌉ = 1 quelle que soit la largeur w, donc l'inégalité stricte r > ⌈r/w⌉ nécessite r ≥ 2. Le livre dit 'pessimale dès que w>1' ce qui est vrai au sens large (≥) pour tout r ≥ 1, et strict (>) pour r ≥ 2.

Dernier blocage : Fichier.lean:69:8: error: omega could not prove the goal:
a possible counterexample may satisfy the constraints
  d ≥ 0
  c ≥ 0
  c - d ≤ -1
where
 c := ↑((b :: rest').length - 1)
 d := ↑rest'.length
Fichier.lean:71:8: error: omega could not prove the goal:
a possible counterexample may satisfy the constraints
  d ≥ 0
  c ≥ 0
  c - d ≤ -1
where
 c := ↑((b :: rest').length - 1)
 d := ↑rest'.length


Fichier : `verification_lean/E013.lean`

### E015 · chapitre 7 · Corollaire (précision)
Statut annoncé par le livre : PROUVÉ · essais : 3

> Pour $N$ unités à $b$ bits d'état, $C\le 2^{Nb}$, donc $Nb\ge\log_2 K$ pour $K$ fermetures distinctes. Mieux : les environnements de longueur $n$ sur deux valeurs closes distinctes ($I$ et $K$, par exemple) sont $2^{n}$ et deux à deux séparables par l'accès à un indice ; si tous doivent rester accessibles, $Nb\ge n$. À largeur $N$ fixée, **la précision par unité doit croître linéairement avec le nombre de liaisons vivantes**. La précision est une mémoire déguisée : ici, c'est , sur des bornes élémentaires

Hypothèses ajoutées : Aucune hypothèse ajoutée au-delà des définitions locales (Reseau, Environnement, nombre_configurations) et des faits standards de Mathlib (card_fin, Fintype.card_le_of_injective, Nat.pow_lt_pow_right, infinite_range_of_injective). Les conditions 0 < N, 0 < b, 0 < K/n sont des hypothèses de l'énoncé lui-même (non-trivialité), pas des ajouts. L'hypothèse d'existence d'une injection vers Fin(2^(Nb)) formalise exactement « K (ou 2^n) configurations distinctes dans un réseau (N,b) », sans contenir la conclusion.

Dernier blocage : Fichier.lean:62:54: error: Application type mismatch: The argument
  hp
has type
  2 ^ (N * b) < 2 ^ n
but is expected to have type
  ?m.272 < 2 ^ (N * b)
in the application
  lt_of_le_of_lt ?m.274 hp
Fichier.lean:73:54: error: Application type mismatch: The argument
  hp
has type
  2 ^ (N * b) < 2 ^ n
but is expected to have type
  ?m.383 < 2 ^ (N * b)
in the application
  lt_of_le_of_lt ?m.385 h

Fichier : `verification_lean/E015.lean`

### E016 · chapitre 9 · Lemme (de dépliage)
Statut annoncé par le livre : PROUVÉ · essais : 3

> Pour toute fermeture $c = (t, \rho)$, le terme $\lfloor c \rfloor$ est un terme bien formé du lambda-calcul pur. De plus, si $\rho$ ne contient que des fermetures dont le dépliage est clos, alors $\lfloor c \rfloor$ est clos. *Preuve.* Par induction structurelle sur la profondeur des références dans $\rho$. Comme nous évaluons des termes clos (ou des termes dont les variables libres sont liées dans un environnement global clos), chaque lookup de variable retombe sur une fermeture valide. L'absence de capture est garantie par la convention $\alpha$ sur le dépliage des abstractions.

Hypothèses ajoutées : L'hypothèse implicite du livre selon laquelle tout lookup de variable aboutit (l'environnement couvre toutes les variables libres du terme) est modélisée par le fait que la relation Unfold n'a pas de cas d'échec de lookup : le théorème est conditionné par l'existence d'un dépliage. Si un lookup échoue, aucune preuve de Unfold n'existe et l'implication est vacuellement vraie.

Dernier blocage : Fichier.lean:64:12: error: Function expected at
  List.mem_cons_self
but this term has type
  ?m.100 ∈ ?m.100 :: ?m.101

Note: Expected a function because this term is being applied to the argument
  hd
Fichier.lean:74:4: error: omega could not prove the goal:
a possible counterexample may satisfy the constraints
  b ≥ 0
  a ≥ 0
  a - b ≥ 0
where
 a := ↑k₂
 b := ↑k₁


Fichier : `verification_lean/E016.lean`

## Hors champ (8)

### E004 · chapitre 1 · Théorème (1.4 (Confluence / Church-Rosser)
Statut annoncé par le livre : — · essais : 0

> Statut : CONNU (Barendregt 1984) *Si $t \to_\beta^* u_1$ et $t \to_\beta^* u_2$, alors il existe un terme $v$ tel que $u_1 \to_\beta^* v$ et $u_2 \to_\beta^* v$.* *Idée de preuve.* La preuve classique ne consiste pas à fermer directement les diagrammes de $\to_\beta$ (ce qui est fastidieux à cause des substitutions imbriquées), mais à introduire une relation de **réduction parallèle** $\to_p$ (due à Tait et Martin-Löf). On que $\to_p$ satisfait la propriété du losange (diamond property) : si $t \to_p u_1$ et $t \to_p u_2$, alors il existe $v$ tel que $u_1 \to_p v$ et $u_2 \to_p v$. Comme la clôture transitive de $\to_p$ est exactement $\to_\beta^*$, la confluence de $\to_\beta$ s'en déduit i

Dernier blocage : Écarté au tri préalable : Théorème de Church-Rosser dont la preuve usuelle exige de développer la réduction parallèle et plusieurs lemmes, bien au-delà de 100 lignes.

### E005 · chapitre 1 · Théorème (1.5 (Indécidabilité de la normalisation)
Statut annoncé par le livre : — · essais : 0

> Statut : CONNU (Church 1936 ; Barendregt 1984)

Dernier blocage : Écarté au tri préalable : Énoncé incomplet réduit à un statut historique, donc non formalisable en l'état.

### E006 · chapitre 1 · Lemme (1.6 (Transport de l'indécidabilité)
Statut annoncé par le livre : PROUVÉ · essais : 0

> *Soit $\mathcal{T}$ une traduction effective (calculable par une machine de Turing) du lambda-calcul vers un modèle de calcul $M$. Si $\mathcal{T}$ est fidèle pour la terminaison (c'est-à-dire que $t$ possède une forme normale si et seulement si l'exécution de $\mathcal{T}(t)$ termine dans $M$), alors le problème de l'arrêt dans $M$ est indécidable.* *Preuve.* Supposons par l'absurde que le problème de l'arrêt dans $M$ soit décidable. Il existe alors une procédure algorithmique $D_M$ qui, étant donné une description de $\mathcal{T}(t)$, répond "oui" si $\mathcal{T}(t)$ termine et "non" sinon. Puisque $\mathcal{T}$ est effective (calculable), la composition $D_\Lambda = D_M \circ \mathcal{T}$

Dernier blocage : Écarté au tri préalable : Théorème d'indécidabilité de l'arrêt nécessitant la théorie des machines de Turing et l'indécidabilité du lambda-calcul.

### E007 · chapitre 4 · Proposition (4.1 , comptage élémentaire)
Statut annoncé par le livre : PROUVÉ · essais : 0

> Soit $\mathcal{N}$ un réseau récurrent à précision $b$ bits construisant la simulation de Siegelmann-Sontag d'une machine de Turing $M$ qui utilise un espace $S(T)$ après $T$ pas. Alors la précision effective requise sur l'état du réseau après $T$ pas est au moins $S(T)$ bits

Dernier blocage : Écarté au tri préalable : Borne de précision pour la simulation de Siegelmann-Sontag, nécessitant de reconstruire toute cette théorie des réseaux récurrents.

### E008 · chapitre 4 · Proposition (4.2 , comptage élémentaire)
Statut annoncé par le livre : PROUVÉ · essais : 0

> Dans la traduction composée termes $\to$ machine à environnements $\to$ réseau récurrent (que nous construirons aux chapitres 9-10), si le terme source contient un sous-terme $s$ partagé en $k$ occurrences, la traduction naïve duplique $s$ en $k$ copies dans le réseau. Le facteur de gonflement spatial est au moins $k$, et peut atteindre la taille du terme

Dernier blocage : Écarté au tri préalable : Affirmation qualitative sur une traduction construite aux chapitres 9-10, dépendant d'une théorie non encore spécifiée.

### E011 · chapitre 7 · Théorème (facture d'un calcul)
Statut annoncé par le livre : PROUVÉ · essais : 0

> Sous (H1)–(H3), pour un calcul de $T$ transitions comportant $\beta$ règles `β` et $\nu$ accès de variables d'indices $k_1,\dots,k_\nu$, avec $D=\max_i k_i$ :

Dernier blocage : Écarté au tri préalable : Énoncé tronqué et incomplet, sans conclusion formalisable.

### E017 · chapitre 9 · Théorème (Correction de M)
Statut annoncé par le livre : PROUVÉ · essais : 0

> Si $(t, \rho, \pi) \to (t', \rho', \pi')$ par l'une des règles 1, 2 ou 3, alors $\lfloor (t, \rho, \pi) \rfloor \to_\beta^* \lfloor (t', \rho', \pi') \rfloor$ par réduction faible de tête (weak head reduction) dans le lambda-calcul pur.

Dernier blocage : Écarté au tri préalable : Cela demande de reconstruire la sémantique opérationnelle d'une machine à fermetures, ses règles 1–3 et la réduction β faible de tête, avec les lemmes de substitution et de capture associés.

### E018 · chapitre 11 · Corollaire ()
Statut annoncé par le livre : PROUVÉ · essais : 0

> À précision bornée $b$ et dimension bornée $d$, un réseau récurrent ne peut exhiber qu'au plus $2^{bd}$ comportements distinguables

Dernier blocage : Écarté au tri préalable : La notion de « comportement distinguable » d'un réseau récurrent à précision bornée reste vague et relève d'une théorie des RNN/apprentissage, malgré le comptage fini apparent en 2^{bd}.

