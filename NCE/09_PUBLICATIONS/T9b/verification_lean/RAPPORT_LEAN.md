# Vérification formelle (Lean 4) — Du Lambda-calcul aux Preuves et à SAT

Moteur : Lean 4.36 + Mathlib · formalisation : qwen-3.7-max-thinking · contrôle de fidélité : deepseek-v4.1-flash.
Une preuve n'est comptée que si Lean la compile sans `sorry`, `admit` ni `axiom`, et si un second modèle juge l'énoncé Lean fidèle au livre.

| Résultat | Nombre |
|---|---|
| hors champ | 32 |
| non prouvé | 12 |
| prouvé par Lean | 2 |
| prouvé, mais formalisation infidèle | 1 |

## Prouvé, mais formalisation infidèle (1)

### E012 · chapitre 2 · Proposition (2.23)
Statut annoncé par le livre : PROUVÉ · essais : 3

> Si $G_0, \ldots, G_k$ sont les graphes successifs, le nombre de nœuds alloués vérifie $|G_{i+1}| \le |G_i| + |P|_d \le 2|G_i|$, donc $|G_k| \le 2^k |G_0|$

Écart relevé : Le théorème ne modélise pas réellement les graphes successifs d'une réduction avec partage. L'hypothèse h_step, avec ∃ p ≤ |G_i| et |G_{i+1}| ≤ |G_i| + p, est essentiellement équivalente à |G_{i+1}| ≤ 2|G_i| : elle suppose donc déjà la borne locale que l'énoncé du livre établit pour une étape de réduction. De plus, G est une suite arbitraire de SharedGraph réduits à un entier, sans relation de réduction, sans motif P sous-graphe de G_i et sans lien avec l'allocation d'une copie du corps. Le Lean ne prouve que l'induction arithmétique à partir de la borne par pas, pas la proposition sur les graphes de réduction ; il est à la fois plus général sur les objets et conditionnel à l'ingrédient clé de l'énoncé.

Hypothèses ajoutées : Définitions locales : SharedGraph (structure nodeCount), MotifRedex (corps+argument), Step (allocation copie corps + partage argument), et séquence de steps. Aucune hypothèse n'impose |G_{i+1}| ≤ 2|G_i| ni la conclusion.

Fichier : `verification_lean/E012.lean`

## Non prouvé (12)

### E003 · chapitre 2 · Théorème (2.8 (Lemme de substitution)
Statut annoncé par le livre : PROUVÉ · essais : 3

> Si $\Gamma, x{:}A \vdash M : B$ et $\Gamma \vdash N : A$, alors $\Gamma \vdash M[x := N] : B$

Hypothèses ajoutées : Condition de Barendregt explicite : ∀ y, BV M y → ¬FV N y (les variables liées de M n'apparaissent pas libres dans N, garantissant l'absence de capture lors de la substitution).

Dernier blocage : C : Ty), ¬FV P✝ y → HasType ((Γ✝.update y✝ C✝).update y C) P✝ B✝
of sort `Prop`
Fichier.lean:83:8: error: Tactic `subst` failed: did not find equation for eliminating 'hzy'

case pos
Γ : Ctxt
M : Tm
A : Ty
Γ✝ : Ctxt
y✝ : Var
C✝ : Ty
P✝ : Tm
B✝ : Ty
Γ' : HasType (Γ✝.update y✝ C✝) P✝ B✝
z : ∀ (y : Var) (C : Ty), ¬FV P✝ y → HasType ((Γ✝.update y✝ C✝).update y C) P✝ B✝
y : Var
C : Ty
hy : ¬y✝ = y → ¬F

Fichier : `verification_lean/E003.lean`

### E004 · chapitre 2 · Théorème (2.9 (Préservation du type par réduction $\beta$)
Statut annoncé par le livre : PROUVÉ · essais : 3

> Si $\Gamma \vdash M : A$ et $M \to_\beta N$, alors $\Gamma \vdash N : A$

Hypothèses ajoutées : Aucune hypothèse ajoutée. Formalisation fidèle du lambda-calcul simplement typé avec indices de de Bruijn.

Dernier blocage : impArgs false`
Fichier.lean:90:14: warning: This simp argument is unused:
  Ctx.insert_apply

Hint: Omit it from the simp argument list.
  [apply] simp [Nat.lt_irrefl]

Note: This linter can be disabled with `set_option linter.unusedSimpArgs false`
Fichier.lean:90:32: warning: This simp argument is unused:
  Nat.lt_irrefl

Hint: Omit it from the simp argument list.
  [apply] simp [Ctx.insert_apply

Fichier : `verification_lean/E004.lean`

### E007 · chapitre 2 · Lemme (2.17 (neutralité de l'$\alpha$-renommage)
Statut annoncé par le livre : PROUVÉ · essais : 3

> Si $M \equiv_\alpha M'$ alors $|M|_t = |M'|_t$, $\|M\| = \|M'\|$, $\mathrm{prof}(M) = \mathrm{prof}(M')$ et $\mathrm{lar}(M) = \mathrm{lar}(M')$

Dernier blocage : Fichier.lean:66:13: warning: Variable name `M` is not explicitly referenced.

Hint: The binding can be removed (if unused) or named `_` (if used implicitly). Alternatively, prefix the name with `_` to silence this warning:
  [apply] _M

Note: This linter can be disabled with `set_option linter.unusedVariables false`
Fichier.lean:66:15: warning: Variable name `N` is not explicitly referenced.

Hint

Fichier : `verification_lean/E007.lean`

### E009 · chapitre 2 · Proposition (2.19)
Statut annoncé par le livre : PROUVÉ · essais : 3

> $|T_n|_t = 4\cdot 2^n - 3$ et $|T_n|_d = 2n + 1$

Hypothèses ajoutées : aucune

Dernier blocage : réponse illisible : Expecting value: line 1 column 1 (char 0)

Fichier : `verification_lean/E009.lean`

### E010 · chapitre 2 · Lemme (2.20)
Statut annoncé par le livre : PROUVÉ · essais : 3

> $\mathrm{prof}(P[x := Q]) \le \mathrm{prof}(P) + \mathrm{prof}(Q)$

Hypothèses ajoutées : Aucune hypothèse ajoutée. Les définitions de Term, prof et subst sont standards et fidèles au livre.

Dernier blocage : Fichier.lean:31:20: error: omega could not prove the goal:
a possible counterexample may satisfy the constraints
  b ≥ 0
  a ≥ 0
  a - b ≥ 1
where
 a := ↑(prof (Term.var y))
 b := ↑(prof Q)
Fichier.lean:35:8: error: omega could not prove the goal:
a possible counterexample may satisfy the constraints
  c ≥ 0
  b ≥ 0
  a ≥ 0
  a - b - c ≥ 2
where
 a := ↑(prof (Term.abs y R))
 b := ↑(prof R)
 c := ↑

Fichier : `verification_lean/E010.lean`

### E015 · chapitre 3 · Théorème (Propriété de la sous-formule sans coupure)
Statut annoncé par le livre : PROUVÉ · essais : 3

> Dans une dérivation du calcul des séquents intuitionniste sans coupure, toute formule apparaissant n'importe où dans l'arbre de preuve est une sous-formule d'une formule du séquent final (la racine)

Dernier blocage : réponse illisible : qwen-3.7-max-thinking : pas de réponse

### E016 · chapitre 3 · Théorème (Inhabitabilité de la loi de Peirce)
Statut annoncé par le livre : PROUVÉ · essais : 3

> Il n'existe aucun terme clos du lambda-calcul simplement typé ayant pour type $((A \to B) \to A) \to A$ dans le fragment purement implicite

Hypothèses ajoutées : Aucune. On formalise la syntaxe, le système de typage, un modèle de Kripke et la correction, puis on exhibe un contre-modèle.

Dernier blocage : sSome ?m.8 none
context:
α : Type
a : α
h : none = some a
⊢ Type ?u.12
Fichier.lean:33:26: error: don't know how to synthesize implicit argument `α`
  @none ?m.8
context:
α : Type
a : α
h : none = some a
⊢ Type ?u.12
Fichier.lean:31:72: error: unsolved goals
α : Type
a : α
h : none = some a
⊢ False
Fichier.lean:51:14: error: `dsimp` made no progress
Fichier.lean:51:14: error: `dsimp` made no progr

Fichier : `verification_lean/E016.lean`

### E019 · chapitre 5 · Théorème (de Préservation (Réduction du sujet)
Statut annoncé par le livre : PROUVÉ · essais : 3

> Si $\Gamma \vdash t : A$ et $t \to t'$, alors $\Gamma \vdash t' : A$

Hypothèses ajoutées : Aucune hypothèse ajoutée par rapport à l'énoncé du livre. La modélisation utilise des indices de De Bruijn et une substitution parallèle standard (substAt) avec décalage correct des variables, ce qui est un choix de représentation fidèle au lambda-calcul.

Dernier blocage : Fichier.lean:84:2: error: Too many variable names provided at alternative `var`: 2 provided, but 1 expected
Fichier.lean:86:6: error: Tactic `split` failed: Could not split an `if` or `match` expression in the goal

Hint: Use `set_option trace.split.failure true` to display additional diagnostic information

case var
Γ : Ctxt
t : Term
A : Ty
Γ✝ : Ctxt
i✝ : ℕ
A✝ : Ty
i : Γ✝[i✝]? = some A✝
B : Ty
⊢ 

Fichier : `verification_lean/E019.lean`

### E020 · chapitre 5 · Théorème (de Progrès)
Statut annoncé par le livre : PROUVÉ · essais : 3

> Si $\emptyset \vdash t : A$ (le terme est clos et bien typé), alors $t$ est une valeur, ou il existe $t'$ tel que $t \to t'$

Hypothèses ajoutées : Aucune hypothèse ajoutée. La formalisation est fidèle à l'énoncé du livre.

Dernier blocage : Fichier.lean:12:2: error: unexpected token '}'; expected command
Fichier.lean:16:41: error: unexpected token '}'; expected 'lemma'
Fichier.lean:21:37: error: unexpected token '}'; expected 'lemma'
Fichier.lean:27:40: error: unexpected token '}'; expected 'lemma'
Fichier.lean:32:66: error: unexpected token '}'; expected 'lemma'
Fichier.lean:40:79: error: unexpected token '}'; expected 'lemma'
Fichi

Fichier : `verification_lean/E020.lean`

### E025 · chapitre 7 · Théorème (de dépliage)
Statut annoncé par le livre : PROUVÉ · essais : 3

> : Soit un DAG de profondeur $d$ (la longueur du plus long chemin de la racine à une feuille) et d'arité au plus 2 (chaque nœud a au plus 2 enfants). Le dépliage de ce DAG produit un arbre d'au plus $2^{d+1}-1$ nœuds

Hypothèses ajoutées : Aucune. La condition child_depth_lt est la formalisation directe de la notion de profondeur d'un DAG (les enfants sont strictement moins profonds que le parent).

Dernier blocage : ap.node`
  [apply] `Lean.Data.Trie.node`
  [apply] `Lean.Elab.InfoTree.node`
  [apply] `Batteries.BinomialHeap.Imp.FindMin.node`
  [apply] `Batteries.BinomialHeap.Imp.HeapNode.node`
  [apply] `Batteries.PairingHeapImp.Heap.NoSibling.node`
  [apply] `Batteries.PairingHeapImp.Heap.WF.node`
  [apply] `Lean.Meta.DiscrTree.Trie.node`
  [apply] `Lean.Meta.LazyDiscrTree.Trie.node`
  [apply] `Lean.Meta.Re

Fichier : `verification_lean/E025.lean`

### E026 · chapitre 8 · Théorème (Explosion de la distribution naïve)
Statut annoncé par le livre : PROUVÉ · essais : 3

> La distribution naïve de la famille $\varphi_n = \bigvee_{i=1}^{n}(p_i \wedge q_i)$ produit une CNF contenant exactement $2^n$ clauses

Hypothèses ajoutées : Aucune. Les objets (Var, Literal, Clause, CNF, choiceToClause, naiveCNF) sont des définitions directes de l'énoncé.

Dernier blocage : Fichier.lean:87:8: warning: `simp` already closes the goal

Hint: Use `simp` instead of `simpa`:
  [apply] simp at hj

Note: This linter can be disabled with `set_option linter.unnecessarySimpa false`
Fichier.lean:89:48: error: Application type mismatch: The argument
  h_var
has type
  Var.q ↑j = Var.p ↑i
but is expected to have type
  Var.p ↑j = Var.q ↑i
in the application
  var_p_neq_q (↑j) (↑i)

Fichier : `verification_lean/E026.lean`

### E029 · chapitre 8 · Théorème (Bijection des modèles avec équivalences complètes)
Statut annoncé par le livre : PROUVÉ · essais : 3

> Le nombre de modèles de $\varphi$ est exactement égal au nombre de modèles de $Tseitin(\varphi) \wedge (e_\varphi)$

Hypothèses ajoutées : Aucune hypothèse ajoutée. La formalisation capture fidèlement la sémantique standard des formules propositionnelles et de l'encodage de Tseitin.

Dernier blocage : wever, the unknown type cannot be a function, and a function is what Lean expects here. This is often the result of a typo or a missing `import` or `open` statement.
Fichier.lean:282:18: error(lean.synthInstanceFailed): failed to synthesize instance of type class
  Membership V (Finset ?m.5)

Hint: Type class instance resolution failures can be inspected with the `set_option trace.Meta.synthInstan

Fichier : `verification_lean/E029.lean`

## Hors champ (32)

### E002 · chapitre 2 · Théorème (2.7 (Confluence)
Statut annoncé par le livre : — · essais : 0

> Si $M \to_\beta^* N_1$ et $M \to_\beta^* N_2$, alors il existe $P$ tel que $N_1 \to_\beta^* P$ et $N_2 \to_\beta^* P$

Dernier blocage : Écarté au tri préalable : La confluence de la β-réduction (Church–Rosser) exige une métathéorie substantielle, difficile à mener en moins de 100 lignes.

### E005 · chapitre 2 · Proposition (2.12 (Coût d'un pas de $\beta$ en taille)
Statut annoncé par le livre : — · essais : 0

> Si $M \to_\beta N$ en réduisant le redex $(\lambda x.\,P)\,Q$, alors :

Dernier blocage : Écarté au tri préalable : L'énoncé est incomplet : la conclusion après « alors : » manque, donc il n'est pas formalisable tel quel.

### E006 · chapitre 2 · Proposition (2.13 (Coût en profondeur)
Statut annoncé par le livre : — · essais : 0

> La profondeur $\mathrm{prof}(M)$ (longueur du plus long chemin de la racine à une feuille) satisfait, pour un pas de $\beta$ :

Dernier blocage : Écarté au tri préalable : L'énoncé est incomplet : la propriété de profondeur après les deux-points n'est pas donnée.

### E008 · chapitre 2 · Proposition (2.18 (formule exacte de substitution)
Statut annoncé par le livre : — · essais : 0

> Pour tous termes $P, Q$ et toute variable $x$ :

Dernier blocage : Écarté au tri préalable : L'énoncé est incomplet : la propriété annoncée après les deux-points manque.

### E011 · chapitre 2 · Proposition (2.21)
Statut annoncé par le livre : — · essais : 0

> Si $M \to_\beta N$ en contractant un redex d'argument $Q$, alors

Dernier blocage : Écarté au tri préalable : L'énoncé est incomplet : la conclusion après « alors » manque.

### E013 · chapitre 2 · Proposition (2.24 (la mesure cachée reste lisible)
Statut annoncé par le livre : PROUVÉ · essais : 0

> La valeur numérique $|M|_t$ se calcule en temps $O(|M|_d^2)$ opérations bit à bit depuis le DAG

Dernier blocage : Écarté au tri préalable : C'est une affirmation de complexité algorithmique en O(...) avec un modèle de coût bit à bit, hors d'une preuve Lean/Mathlib courte.

### E014 · chapitre 2 · Proposition (2.25 (vérification du typage sur DAG annoté)
Statut annoncé par le livre : PROUVÉ · essais : 0

> Sur un DAG dont chaque nœud porte son type (Convention 2.16) et dont le partage respecte les types, la vérification de $\Gamma \vdash M : A$ coûte $O(\|M\|_d)$, où $\|M\|_d$ est le nombre de nœuds du DAG annoté

Dernier blocage : Écarté au tri préalable : C'est une borne de complexité O(...) pour la vérification de typage sur un DAG annoté, nécessitant un modèle de coût non local.

### E017 · chapitre 4 · Théorème (Correspondance de Curry-Howard pour $\to$)
Statut annoncé par le livre : PROUVÉ · essais : 0

> Pour tout contexte $\Gamma$ et tout type $A$, il existe un terme $M$ tel que $\Gamma \vdash M : A$ si et seulement si $\Gamma \vdash_{NJ} A$. De plus, les traductions entre les dérivations de typage et les arbres de preuve sont inverses l'une de l'autre à $\alpha$-équivalence près. , d'après Howard 1980 et Girard, Lafont et Taylor 1989)

Dernier blocage : Écarté au tri préalable : L'énoncé demande l'isomorphisme complet de Curry-Howard, avec traduction inverse à alpha-équivalence près entre deux systèmes entiers.

### E018 · chapitre 4 · Théorème (du carré commutatif)
Statut annoncé par le livre : PROUVÉ · essais : 0

> Soit $M$ un terme typable et $\Pi$ sa preuve associée par la traduction $P$. Si $M \to_\beta M'$, alors la preuve $\Pi$ se simplifie en une preuve $\Pi'$ par une étape d'élimination de coupure, et $P(M') = \Pi'$. Réciproquement, si $\Pi$ se simplifie en $\Pi'$, alors $M \to_\beta M'$ et $T(\Pi') =_\alpha M'$. , par vérification exhaustive de tous les cas de réduction pour le fragment $\to, \wedge$)

Dernier blocage : Écarté au tri préalable : La correspondance dynamique entre beta-réduction et élimination de coupure exige de formaliser deux systèmes de preuve, leurs traductions et l'exhaustivité des cas.

### E021 · chapitre 5 · Théorème (de Normalisation Faible)
Statut annoncé par le livre : PROUVÉ · essais : 0

> Tout terme bien typé du $\lambda$-calcul simplement typé possède une forme normale, et il existe une stratégie de réduction qui l'atteint

Dernier blocage : Écarté au tri préalable : La normalisation faible du lambda-calcul simplement typé est un métathéorème substantiel sur tout un langage et ses stratégies de réduction.

### E022 · chapitre 5 · Théorème (de Normalisation Forte)
Statut annoncé par le livre : — · essais : 0

> Tout terme bien typé du $\lambda$-calcul simplement typé est fortement normalisant (toute suite de $\beta$-réductions est finie). (CONNU, Girard, Lafont et Taylor 1989)

Dernier blocage : Écarté au tri préalable : La normalisation forte est un théorème profond de Girard-Lafont-Taylor, nécessitant une théorie de la normalisation comme les candidats de réductibilité.

### E023 · chapitre 5 · Théorème (d'élimination des coupures)
Statut annoncé par le livre : PROUVÉ · essais : 0

> Toute preuve en calcul des séquents propositionnel peut être transformée en une preuve sans coupure, préservant la conclusion

Dernier blocage : Écarté au tri préalable : L'élimination des coupures demande de reconstruire le calcul des séquents propositionnel et sa transformation complète de preuves.

### E024 · chapitre 5 · Propriété (de la sous-formule)
Statut annoncé par le livre : — · essais : 0

> Une conséquence immédiate et profonde de l'élimination des coupures est la propriété de la sous-formule. Dans une preuve sans coupure, chaque règle logique ne fait qu'introduire des connecteurs présents dans la conclusion ou les hypothèses. Par conséquent, (CONNU) toute formule apparaissant dans une preuve sans coupure est une sous-formule de la conclusion ou des hypothèses initiales. Le « lemme intermédiaire » (la formule de coupure) a totalement disparu, et avec lui, toute possibilité d'inventer des concepts abstraits non présents dans l'énoncé du problème. C'est une perte immense en *précision* et en *partage*, mais un gain en *transparence

Dernier blocage : Écarté au tri préalable : L'énoncé est méta-théorique et qualitatif sur la sous-formule et la transparence, dépendant de l'élimination des coupures, et non une propriété finie directement formalisable.

### E027 · chapitre 8 · Théorème (Bornes de l'encodage de Tseitin)
Statut annoncé par le livre : PROUVÉ · essais : 0

> Pour toute formule $\varphi$, la taille de $Tseitin(\varphi) \wedge (e_\varphi)$ est en $O(|\varphi|)$, la largeur de chaque clause est au plus 3, et le temps ainsi que la mémoire nécessaires pour calculer cette traduction sont linéaires en $|\varphi|$

Dernier blocage : Écarté au tri préalable : Si les bornes de taille et de largeur sont combinatoires, l'analyse des temps et de la mémoire linéaires exige un modèle de calcul absent d'une preuve locale courte.

### E028 · chapitre 8 · Théorème (Équisatisfiabilité de l'encodage de Tseitin)
Statut annoncé par le livre : PROUVÉ · essais : 2

> Soit $\varphi$ une formule propositionnelle. $\varphi$ est satisfiable si et seulement si $Tseitin(\varphi) \wedge (e_\varphi)$ est satisfiable

Dernier blocage : Bien que l'énoncé soit parfaitement clair et que les objets mathématiques sous-jacents (formules propositionnelles, transformation de Tseitin, satisfiabilité) soient bien définis et standard, la preuve formelle complète de ce théorème nécessiterait un développement substantiel en Lean 4. Il faudrait définir et prouver de nombreux lemmes auxiliaires sur la cohérence sémantique de la transformation 

### E030 · chapitre 9 · Théorème ()
Statut annoncé par le livre : PROUVÉ · essais : 0

> SAT appartient à NP

Dernier blocage : Écarté au tri préalable : La preuve que SAT est dans NP nécessite de définir les machines, les certificats et la complexité polynomiale, soit une théorie du calcul entière.

### E031 · chapitre 9 · Théorème (Cook 1971)
Statut annoncé par le livre : — · essais : 0

> SAT est NP-complet. (Statut : CONNU, idée de preuve uniquement)

Dernier blocage : Écarté au tri préalable : La NP-complétude de SAT exige de définir P, NP, les réductions polynomiales et le théorème de Cook–Levin, donc toute la théorie de la complexité.

### E032 · chapitre 9 · Théorème (Encodage de Tseitin)
Statut annoncé par le livre : PROUVÉ · essais : 1

> Tout circuit booléen $C$ de taille $s$ (nombre de portes) peut être traduit en une formule CNF $\Phi$ de taille $O(s)$ telle que $C$ est satisfiable si et seulement si $\Phi$ est satisfiable. De plus, tout modèle de $\Phi$ projeté sur les variables d'entrée de $C$ est un modèle de $C$

Dernier blocage : La formalisation de l'énoncé et des objets (circuits, CNF, encodage de Tseitin) est claire et fidèle au livre. Cependant, la preuve complète de l'équivalence de satisfiabilité (sens inverse) nécessite la construction explicite de l'assignation étendue aux variables internes et la preuve de sa correction. Cela demande de reconstruire une théorie lourde de l'évaluation des circuits, de l'arithmétiqu

### E033 · chapitre 9 · Théorème ()
Statut annoncé par le livre : PROUVÉ · essais : 0

> TAUT et UNSAT appartiennent à la classe coNP

Dernier blocage : Écarté au tri préalable : L'appartenance de TAUT et UNSAT à coNP nécessite la théorie des classes de complexité et des vérificateurs polynomiaux.

### E034 · chapitre 10 · Théorème ()
Statut annoncé par le livre : PROUVÉ · essais : 0

> Il existe un système de preuve propositionnel polynomialement borné si et seulement si $\text{NP} = \text{coNP}$

Dernier blocage : Écarté au tri préalable : La caractérisation des systèmes de preuve polynomialement bornés par NP = coNP relève de la théorie de la complexité et de la prouvabilité.

### E035 · chapitre 10 · Corollaire (1)
Statut annoncé par le livre : PROUVÉ · essais : 0

> Si $\text{P} = \text{NP}$, alors $\text{NP} = \text{coNP}$

Dernier blocage : Écarté au tri préalable : L'implication P = NP ⇒ NP = coNP demande de formaliser les classes P, NP et coNP ainsi que leurs propriétés de clôture.

### E036 · chapitre 10 · Corollaire (2 (Le programme des bornes inférieures)
Statut annoncé par le livre : ÉTABLIR · essais : 0

> Pour que $\text{NP} \neq \text{coNP}$ (et donc que $\text{P} \neq \text{NP}$), il suffit de démontrer une borne inférieure super-polynomiale sur la taille des preuves dans *tout* système de preuve propositionnel. , par contraposée du théorème central)

Dernier blocage : Écarté au tri préalable : L'énoncé porte sur des bornes inférieures super-polynomiales pour tout système de preuve propositionnel, donc sur la théorie de la complexité des preuves.

### E037 · chapitre 10 · Théorème ()
Statut annoncé par le livre : PROUVÉ · essais : 0

> La p-simulation est un préordre (elle est réflexive et transitive)

Dernier blocage : Écarté au tri préalable : La p-simulation fait intervenir des fonctions calculables en temps polynomial et leur composition, ce qui nécessite une théorie de la calculabilité et de la complexité.

### E038 · chapitre 10 · Théorème ()
Statut annoncé par le livre : PROUVÉ · essais : 0

> Le système de Frege p-simule la résolution

Dernier blocage : Écarté au tri préalable : Montrer que Frege p-simule la résolution exige de reconstruire les deux systèmes de preuve et une traduction polynomiale entre eux.

### E040 · chapitre 11 · Théorème (Complétude réfutationnelle par élimination de variables)
Statut annoncé par le livre : PROUVÉ · essais : 0

> Si un ensemble de clauses $\Sigma$ est insatisfaisable, alors il existe une réfutation de $\Sigma$ par résolution

Dernier blocage : Écarté au tri préalable : La complétude réfutationnelle de la résolution nécessite de formaliser tout le système de preuve par résolution et un argument de complétude non local.

### E041 · chapitre 11 · Théorème (Dérivabilité des clauses apprises)
Statut annoncé par le livre : PROUVÉ · essais : 0

> Toute clause apprise par analyse de conflit (coupe 1st UIP) est dérivable par résolution à partir des clauses courantes du solveur

Dernier blocage : Écarté au tri préalable : L'analyse de conflit CDCL, avec graphe d'implication et coupe 1st UIP, demande de reconstruire l'algorithme et sa théorie.

### E042 · chapitre 11 · Corollaire (Correction de la procédure d'extraction de trace)
Statut annoncé par le livre : PROUVÉ · essais : 0

> La séquence des clauses originales et des clauses apprises, munie des liens de résolution identifiés lors de l'analyse de conflit, forme une preuve de résolution valide

Dernier blocage : Écarté au tri préalable : Valider une trace CDCL comme preuve de résolution dépend de la théorie des solveurs CDCL et de leurs traces.

### E043 · chapitre 11 · Théorème (Simulation de la résolution par CDCL)
Statut annoncé par le livre : — · essais : 0

> Avec des redémarrages, une politique de décision adaptée et la conservation des clauses apprises, CDCL p-simule la résolution générale

Dernier blocage : Écarté au tri préalable : La p-simulation de la résolution générale par CDCL est un théorème de simulation polynomiale entre systèmes de preuve et d'algorithmes.

### E044 · chapitre 13 · Théorème ()
Statut annoncé par le livre : PROUVÉ · essais : 0

> : $\text{P} = \text{NP} \implies \text{NP} = \text{coNP}$

Dernier blocage : Écarté au tri préalable : Comme E035, cette implication entre classes de complexité nécessite la formalisation de P, NP et coNP.

### E045 · chapitre 13 · Théorème (Cook et Reckhow 1979)
Statut annoncé par le livre : PROUVÉ · essais : 0

> : $\text{NP} = \text{coNP}$ si et seulement s'il existe un système de preuve propositionnel polynomialement borné

Dernier blocage : Écarté au tri préalable : L'équivalence entre NP = coNP et l'existence d'un système de preuve polynomialement borné relève de la théorie de la complexité des preuves.

### E046 · chapitre 13 · Théorème (Haken 1985)
Statut annoncé par le livre : — · essais : 0

> : Les formules encodant le principe des tiroirs (Pigeonhole Principle) exigent des preuves de résolution de taille exponentielle. Statut : **CONNU

Dernier blocage : Écarté au tri préalable : La minoration exponentielle des preuves de résolution pour le principe des tiroirs relève de la complexité propositionnelle et exige de reconstruire toute la théorie des systèmes de preuve et des encodages, hors cadre calculatoire.

### E047 · chapitre 15 · Théorème (de composition des bornes multiplicatives)
Statut annoncé par le livre : PROUVÉ · essais : 0

> Énoncé* : Soient $T_1 : A \to B$ et $T_2 : B \to C$ deux traductions. Si $T_1$ a un coût en taille $f(n)$ et $T_2$ a un coût en taille $g(m)$, alors la traduction composée $T_2 \circ T_1$ a un coût en taille $g(f(n))$

Dernier blocage : Écarté au tri préalable : L'énoncé sur les traductions et leurs coûts en taille reste qualitatif et suppose de formaliser une théorie des traductions et de leur coût, trop vague pour une preuve calculatoire courte.

## Prouvé par Lean (2)

### E001 · chapitre 2 · Théorème (2.5 (Unicité du type)
Statut annoncé par le livre : PROUVÉ · essais : 3

> Si $\Gamma \vdash M : A$ et $\Gamma \vdash M : B$, alors $A = B$

Hypothèses ajoutées : Aucune. L'hypothèse du livre « les variables sont distinctes dans Γ » est satisfaite par construction via la fonction `lookup` déterministe (shadowing : première occurrence).

Fichier : `verification_lean/E001.lean`

### E039 · chapitre 11 · Théorème (Correction de la résolution)
Statut annoncé par le livre : PROUVÉ · essais : 2

> Si les prémisses $C_1$ et $C_2$ sont vraies sous une assignment $I$, alors la résolvante $C$ est vraie sous $I$

Hypothèses ajoutées : Aucune. Les hypothèses hx₁ et hx₂ (appartenance du pivot aux clauses) sont dans l'énoncé du livre mais ne sont pas nécessaires à la preuve.

Fichier : `verification_lean/E039.lean`

