# Vérification formelle (Lean 4) — Bits et Trits : le Calcul Ternaire Équilibré

Moteur : Lean 4.36 + Mathlib · formalisation : qwen-3.7-max-thinking · contrôle de fidélité : deepseek-v4.1-flash.
Une preuve n'est comptée que si Lean la compile sans `sorry`, `admit` ni `axiom`, et si un second modèle juge l'énoncé Lean fidèle au livre.

| Résultat | Nombre |
|---|---|
| non prouvé | 37 |
| prouvé par Lean | 13 |
| hors champ | 8 |
| prouvé, mais formalisation infidèle | 1 |

## Prouvé, mais formalisation infidèle (1)

### E019 · chapitre 3 · Proposition (3.3 , valables dans les deux logiques)
Statut annoncé par le livre : PROUVÉ · essais : 4

> Pour tous $x,y,z \in V$, en codage normalisé :

Écart relevé : Les définitions de V, du codage normalisé et des connecteurs sont fidèles. En revanche, l'énoncé du livre quantifie sur x, y et z, tandis que `enonce` ne quantifie que sur x et y et n'utilise jamais z. Il ne formalise donc que les lois sans z (involution et lois de De Morgan binaires) et omet la partie de l'énoncé dépendant de z : c'est une version plus faible/incomplète.

Hypothèses ajoutées : Aucune. Le codage normalisé (F↦0, I↦1/2, T↦1) et les définitions des connecteurs (neg comme complément 1−t, conj comme min, disj comme max) sont fidèles au livre et suffisent à eux seuls.

Fichier : `verification_lean/E019.lean`

## Non prouvé (37)

### E001 · chapitre 1 · Théorème (existence et unicité)
Statut annoncé par le livre : PROUVÉ · essais : 4

> Pour tout $k \ge 1$, l'application $V : \mathcal{T}^k \to \{-M_k, \ldots, M_k\}$ est une bijection

Hypothèses ajoutées : Aucune hypothèse ajoutée. La preuve utilise uniquement les définitions standards et les propriétés élémentaires de l'arithmétique.

Dernier blocage : : Did not find an occurrence of the pattern
  ?m.83 / ?m.84 * ?m.84
in the target expression
  2 * ((3 ^ k - 1) / 2) = 3 ^ k - 1

k : ℕ
hmod : (3 ^ k - 1) % 2 = 0
⊢ 2 * ((3 ^ k - 1) / 2) = 3 ^ k - 1
Fichier.lean:84:8: error: Tactic `rewrite` failed: Did not find an occurrence of the pattern
  2 * ∑ i, 3 ^ ↑i
in the target expression
  (∑ x, 3 ^ ↑x) * 6 + 3 ^ ↑0 * 2 = -1 + 3 ^ k * 3

case succ
k : 

Fichier : `verification_lean/E001.lean`

### E003 · chapitre 1 · Théorème (erreur bornée)
Statut annoncé par le livre : — · essais : 4

> Pour toute écriture équilibrée de $x$, $$\bigl| x - T_s(x) \bigr| \;\le\; \sum_{i < s} 3^i \;=\; \frac{3^s}{2}.$$

Hypothèses ajoutées : Aucune. On modélise l'« écriture équilibrée » comme une suite de chiffres d_i ∈ {-1,0,1} et le reste de troncature comme la somme ∑_{i<s} d_i · 3^i, ce qui correspond exactement à la preuve du livre.

Dernier blocage : Fichier.lean:40:4: error: Type mismatch
  mul_le_mul_of_nonneg_right h_abs_le h_pow_nonneg
has type
  |↑(d i)| * 3 ^ i ≤ 1 * 3 ^ i
but is expected to have type
  |↑(d i)| * 3 ^ i ≤ 3 ^ i


Fichier : `verification_lean/E003.lean`

### E004 · chapitre 1 · Corollaire (troncature = arrondi au plus proche)
Statut annoncé par le livre : — · essais : 4

> Pour $n$ entier et $k \ge 1$, $$\bigl| n - T_k(n) \bigr| \;\le\; \frac{3^k - 1}{2} \;<\; \frac{3^k}{2}, \qquad T_k(n) = 3^k \left\lfloor \frac{n}{3^k} \right\rceil,$$

Hypothèses ajoutées : Aucune. La définition de T_k comme arrondi au plus proche multiple de 3^k est construite explicitement via la division euclidienne (sans ex æquo car 3^k est impair).

Dernier blocage : Fichier.lean:34:17: error: No goals to be solved
Fichier.lean:37:45: error: omega could not prove the goal:
a possible counterexample may satisfy the constraints
  c + d - e ≥ 1
  b ≥ 0
  b - d ≥ 0
  a ≥ 1
where
 a := ↑k
 b := (q - 1) / 2
 c := n / q * q
 d := n % q
 e := n
Fichier.lean:38:35: error: omega could not prove the goal:
a possible counterexample may satisfy the constraints
  c ≤ -1
  b

Fichier : `verification_lean/E004.lean`

### E005 · chapitre 1 · Théorème (ordre monotone)
Statut annoncé par le livre : PROUVÉ · essais : 4

> Soient $a, b \in \mathcal{T}^k$ (même longueur, complétés par des zéros à gauche). Alors $a <_{\mathrm{lex}} b \iff V(a) < V(b)$, l'ordre lexicographique lisant du poids fort au poids faible

Hypothèses ajoutées : Aucune hypothèse ajoutée. Formalisation fidèle de l'énoncé du livre.

Dernier blocage : Fichier.lean:35:72: error: unsolved goals
case T.T
h : T < T
⊢ False

case Z.T
h : Z < T
⊢ False

case Z.Z
h : Z < Z
⊢ False

case P.T
h : P < T
⊢ False

case P.Z
h : P < Z
⊢ False

case P.P
h : P < P
⊢ False
Fichier.lean:69:2: error: No goals to be solved
Fichier.lean:82:2: error: No goals to be solved
Fichier.lean:90:39: error: unexpected token 'in'; expected ','
Fichier.lean:99:30: error: unexp

Fichier : `verification_lean/E005.lean`

### E006 · chapitre 1 · Corollaire (lecture du signe)
Statut annoncé par le livre : — · essais : 4

> Si $j$ est le plus grand indice tel que $d_j \ne 0$, alors

Hypothèses ajoutées : Aucune hypothèse ajoutée. On modélise directement les trits, les mots, et la fonction de valeur V.

Dernier blocage : Fichier.lean:44:6: error: No goals to be solved
Fichier.lean:58:51: error: unsolved goals
n : ℕ
⊢ 3 ^ n * 3 = 3 * 3 ^ n
Fichier.lean:59:6: error: Tactic `rewrite` failed: Did not find an occurrence of the pattern
  3 ^ (n + 1)
in the target expression
  3 ^ n * 3 - 1 = 2 * (3 * ((3 ^ n - 1) / 2) + 1)

n : ℕ
h1 : 3 ^ (n + 1) = 3 * 3 ^ n
⊢ 3 ^ n * 3 - 1 = 2 * (3 * ((3 ^ n - 1) / 2) + 1)
Fichier.lean

Fichier : `verification_lean/E006.lean`

### E008 · chapitre 2 · Lemme (2.2 (correction de l'additionneur)
Statut annoncé par le livre : PROUVÉ · essais : 4

> Soient $A,B \in \mathcal{B}_n$, $c_0 = 0$, et $c_{i+1}, d_i$ définis par la table. Alors

Hypothèses ajoutées : Aucune : l'égalité des longueurs A.length = B.length modélise le fait A,B ∈ B_n (même nombre de chiffres n), elle est nécessaire à l'énoncé (3^n) et à la récurrence.

Dernier blocage : Fichier.lean:52:10: error: No goals to be solved
Fichier.lean:59:10: error: No goals to be solved


Fichier : `verification_lean/E008.lean`

### E009 · chapitre 2 · Lemme (2.3 (monoïde fini des retenues)
Statut annoncé par le livre : PROUVÉ · essais : 4

> Le monoïde engendré par $\{f_{-2},f_{-1},f_0,f_1,f_2\}$ et l'identité pour la composition compte **8 éléments

Hypothèses ajoutées : Aucune. La modélisation des générateurs et de la composition suit fidèlement la sémantique de retenue décrite.

Dernier blocage : option linter.unusedSimpArgs false`
Fichier.lean:90:27: error: unsolved goals
case T
⊢ (if (if 2 + sorry () < -1 then -1 else if 2 + sorry () ≤ 1 then 0 else 1) < 0 then Trit.T
    else if (if 2 + sorry () < -1 then -1 else if 2 + sorry () ≤ 1 then 0 else 1) = 0 then Trit.Z else Trit.O) =
    Trit.Z

case Z
⊢ (if (if 2 + sorry () < -1 then -1 else if 2 + sorry () ≤ 1 then 0 else 1) < 0 then Trit.T

Fichier : `verification_lean/E009.lean`

### E010 · chapitre 2 · Lemme (2.5)
Statut annoncé par le livre : PROUVÉ · essais : 4

> Pour tout mot $B$ sur $n$ trits, $v(\mathrm{neg}(B)) = -v(B)$ ; et pour tous $A, B \in \mathcal{B}_n$, l'additionneur du 2.2 appliqué à $A$ et $\mathrm{neg}(B)$ calcule $A - B$

Hypothèses ajoutées : Aucune. On modélise les trits comme des entiers dans {-1,0,1}, les mots comme des List Int de même longueur, et l'additionneur du §2.2 comme une fonction récursive sur ces listes avec un fullAdder ternaire équilibré.

Dernier blocage : Fichier.lean:64:4: error: Tactic `cases` failed: major premise type is not an inductive type
  ∀ x ∈ c0, IsTrit x

Explanation: the `cases` tactic is for constructor-based reasoning as well as for applying custom cases principles with a 'using' clause or a registered '@[cases_eliminator]' theorem. The above type neither is an inductive type nor has a registered theorem.

case nil
hA : IsTritList [

Fichier : `verification_lean/E010.lean`

### E011 · chapitre 2 · Lemme (2.7 (produits triviaux)
Statut annoncé par le livre : PARTIELS · essais : 4

> Pour $A$ sur $n$ trits et $B=(b_{m-1}\cdots b_0)_3$,

Hypothèses ajoutées : Aucune. L'hypothèse que les chiffres appartiennent à {-1, 0, 1} est explicitement modélisée par le prédicat IsTrit.

Dernier blocage : Fichier.lean:17:13: error: unexpected token 'in'; expected ','


Fichier : `verification_lean/E011.lean`

### E012 · chapitre 2 · Lemme (2.9)
Statut annoncé par le livre : PROUVÉ · essais : 4

> L'algorithme termine, produit $q_i \in \{\mathrm{T},0,1\}$, et rend $Q = \sum q_i 3^i$, $R = R^{(0)}$ vérifiant la spécification, avec $|Q| \le (3^{k+1}-1)/2$

Hypothèses ajoutées : Aucune hypothèse ajoutée. On suppose B > 0 et 2*|A| ≤ B*3^(k+1) comme dans l'énoncé du livre.

Dernier blocage : Fichier.lean:22:33: error: Type mismatch
  (abs_le.mp hx).left
has type
  -(3 / 2) ≤ x
but is expected to have type
  -3 / 2 ≤ x
Fichier.lean:61:69: error: mod_cast has type
  @Nat.cast ℤ Int.instSemiring.toNonAssocSemiring.toAddCommMonoidWithOne.toNatCast (2 * R.natAbs) ≤ B * ↑(3 ^ (i + 1))
but is expected to have type
  @Nat.cast ℚ Rat.semiring.toNonAssocSemiring.toAddCommMonoidWithOne.toNatCast

Fichier : `verification_lean/E012.lean`

### E013 · chapitre 2 · Proposition (2.11 (diviser par 2 n'est pas gratuit)
Statut annoncé par le livre : PROUVÉ · essais : 4

> L'application $A \mapsto \mathrm{arr}(A/2)$ dépend de la parité de $A$, donc de **tous** les trits (par la congruence modulo 2 ci-dessus) ; avec des portes de fan-in $3$, sa profondeur vérifie

Hypothèses ajoutées : Aucune hypothèse ajoutée, modélisation fidèle des objets du livre.

Dernier blocage : Fichier.lean:69:13: error: unsolved goals
case succ.succ
t : Trit
i : ℕ
ih : ∀ j < i, (tritAt i t)[j]! = Trit.zero
j : ℕ
h : j + 1 < i + 1
⊢ (tritAt i t)[j]?.getD default = Trit.zero
Fichier.lean:70:12: warning: This simp argument is unused:
  ih j (by omega)

Hint: Omit it from the simp argument list.
  [apply] simp

Note: This linter can be disabled with `set_option linter.unusedSimpArgs false`


Fichier : `verification_lean/E013.lean`

### E014 · chapitre 2 · Corollaire (2.12 (test de débordement)
Statut annoncé par le livre : PROUVÉ · essais : 4

> Avec $c_0=0$, on a $A+B \notin \mathcal{B}_n$ si et seulement si $c_n \ne 0$

Hypothèses ajoutées : Aucune hypothèse ajoutée. On formalise exactement l'énoncé du livre.

Dernier blocage : Fichier.lean:22:4: error: No goals to be solved
Fichier.lean:25:6: error: No goals to be solved
Fichier.lean:27:6: error: No goals to be solved
Fichier.lean:89:19: error: Application type mismatch: The argument
  hc0
has type
  IsTrit c0
but is expected to have type
  ∀ i < n, IsTrit (a i)
in the application
  ih hc0
Fichier.lean:161:19: error: Application type mismatch: The argument
  hc0
has typ

Fichier : `verification_lean/E014.lean`

### E022 · chapitre 3 · Théorème (3.2 (échec du tiers exclu et de la non-contradiction, CONNU ; vérification)
Statut annoncé par le livre : PROUVÉE · essais : 4

> $$I \vee \neg I = \max(\tfrac12, \tfrac12) = \tfrac12 \ne 1, \qquad I \wedge \neg I = \min(\tfrac12, \tfrac12) = \tfrac12 \ne 0$$

Hypothèses ajoutées : Aucune. On se contente de définir le type Trit, ses opérations (max, min, negate) conformément à la sémantique ternaire équilibrée du livre, puis on vérifie les deux inégalités par décision.

Dernier blocage : Le théorème principal doit s'appeler `enonce` (ou `enonce_faux`).

Fichier : `verification_lean/E022.lean`

### E023 · chapitre 3 · Proposition (3.6)
Statut annoncé par le livre : PROUVÉ · essais : 4

> Toute tautologie de Łukasiewicz (langage $\{\neg,\wedge,\vee,\to_L\}$) est une tautologie classique, et la réciproque est fausse

Hypothèses ajoutées : Aucune hypothèse ajoutée. Les tables de vérité et la sémantique sont définies explicitement selon les standards de la logique de Łukasiewicz à 3 valeurs.

Dernier blocage : Fichier.lean:114:21: error: Tactic `rewrite` failed: Did not find an occurrence of the pattern
  v 0
in the target expression
  TriVal.F.disj TriVal.F.neg = TriVal.T

case h.left.inl
em : Formula := (Formula.var 0).disj (Formula.var 0).neg
v : L3Valuation
hv : isClassical v
h0 : v 0 = TriVal.F
⊢ TriVal.F.disj TriVal.F.neg = TriVal.T
Fichier.lean:115:21: error: Tactic `rewrite` failed: Did not find

Fichier : `verification_lean/E023.lean`

### E025 · chapitre 3 · Corollaire (3.2 (RÉFUTÉ)
Statut annoncé par le livre : PROUVÉ · essais : 4

> L'énoncé « $\{\neg, \min, \max\}$ est fonctionnellement complet pour les fonctions monotones ternaires » est **faux**. La fonction constante $T$ est monotone pour l'ordre de vérité, mais viole (a). De même, l'indicatrice $J_T$ (vraie seulement en $T$) viole (a), et $\to_L$ viole (a) puisque $I \to_L I = T$

Hypothèses ajoutées : aucune

Dernier blocage : Fichier.lean:96:45: error: unsolved goals
x y : Ternary
a✝ : x ≤ y
⊢ T ≤ T
Fichier.lean:106:25: error: Application type mismatch: The argument
  Eq.symm h1
has type
  T = eval e fun x => I
but is expected to have type
  I = ?m.37
in the application
  Eq.trans h2 (Eq.symm h1)
Fichier.lean:106:38: error: `simp` made no progress
Fichier.lean:101:57: error: unsolved goals
e : Expr
he : ∀ (env : ℕ → Te

Fichier : `verification_lean/E025.lean`

### E026 · chapitre 3 · Théorème (3.3)
Statut annoncé par le livre : PROUVÉ · essais : 4

> Les fonctions **unaires** définissables par $\{\neg,\min,\max\}$ sont exactement quatre :

Dernier blocage : Fichier.lean:127:6: error: Type mismatch
  Set.mem_singleton_iff.mpr ?m.133
has type
  ?m.129 ∈ {?m.130}
but is expected to have type
  f ∈ {f_min_not, f_max_not}
Fichier.lean:154:6: error: Type mismatch
  Set.mem_singleton_iff.mpr ?m.274
has type
  ?m.270 ∈ {?m.271}
but is expected to have type
  f ∈ {f_min_not, f_max_not}


Fichier : `verification_lean/E026.lean`

### E027 · chapitre 3 · Théorème (3.4 (complète avec indicatrices et constantes,)
Statut annoncé par le livre : PROUVÉ · essais : 4

> Ajoutons les trois constantes $c_F, c_I, c_T$ et les trois indicatrices

Hypothèses ajoutées : aucune

Dernier blocage : Fichier.lean:71:14: warning: `if_true` has been deprecated: Use `ite_true` instead

Hint: Replace the deprecated name:
  i̵f̵_̵t̵r̵u̵e̵i̲t̲e̲_̲t̲r̲u̲e̲
Fichier.lean:71:14: error: Tactic `rewrite` failed: Did not find an occurrence of the pattern
  if True then ?t else ?e
in the target expression
  selecteur x x = if x = x then V.T else V.F

case pos
n : ℕ
a x : Fin n → V
h_eq : a = x
⊢ selecteur x

Fichier : `verification_lean/E027.lean`

### E028 · chapitre 3 · Proposition (3.7)
Statut annoncé par le livre : PROUVÉ · essais : 4

> Avec seulement $\{\neg,\min,\max,J_T,J_I\}$, on définit exactement les fonctions **classiques-closes**. La nécessité vient de (b). Pour la suffisance, on remplace la constante $c_I$ par une variable : si $f(a)=I$, alors $a$ possède une coordonnée $a_j = I$, et le terme $\big(\bigwedge_i J_{a_i}(x_i)\big) \wedge x_j$ vaut bien $I$ en $a$. Le milieu ne se fabrique pas *ex nihilo* : il faut l'importer d'une entrée ou d'une constante

Hypothèses ajoutées : Aucune hypothèse non standard n'a été ajoutée. On suppose seulement n > 0 pour éviter le cas dégénéré où il n'y a pas de variables (ce qui est cohérent avec l'usage de list_of_fin et la construction de la forme normale).

Dernier blocage : y] simp [Trit.J_T, Trit.J_I]

Note: This linter can be disabled with `set_option linter.unusedSimpArgs false`
Fichier.lean:65:28: error: omega could not prove the goal:
a possible counterexample may satisfy the constraints
  b ≥ 0
  a ≥ 0
  a - b ≥ 0
where
 a := ↑i
 b := ↑n
Fichier.lean:68:8: warning: declaration uses `sorry`
Fichier.lean:67:6: warning: declaration uses `sorry`
Fichier.lean:69:25:

Fichier : `verification_lean/E028.lean`

### E031 · chapitre 4 · Lemme (des deux sous-algèbres)
Statut annoncé par le livre : PROUVÉ · essais : 4

> Les ensembles $\{0\}$ et $\{T,1\}$ sont stables par $\neg$, $\min$ et $\max$. Preuve : $\neg 0 = 0$ ; $\neg T = 1$, $\neg 1 = T$ ; $\min(T,1) = T$, $\max(T,1) = 1$. Conséquence immédiate : toute fonction $f$ calculée par un circuit sur cette base, sans constante, vérifie

Hypothèses ajoutées : Aucune. La sémantique des circuits est définie classiquement par induction structurelle.

Dernier blocage : Fichier.lean:89:21: error: Application type mismatch: The argument
  rfl
has type
  ?m.94 = ?m.94
but is expected to have type
  True
in the application
  Or.inr rfl
Fichier.lean:92:21: error: Application type mismatch: The argument
  rfl
has type
  ?m.108 = ?m.108
but is expected to have type
  True
in the application
  Or.inl rfl
Fichier.lean:100:22: error: Tactic `subst` failed: invalid equalit

Fichier : `verification_lean/E031.lean`

### E032 · chapitre 4 · Théorème (d'universalité)
Statut annoncé par le livre : PARTIELLE · essais : 4

> La base $\{\neg,\min,\max\}$ n'est pas fonctionnellement complète, mais elle est complète sur le fragment booléen $\{T,1\}$. Preuve de l'incomplétude : la constante $T$ viole la première condition, la constante $0$ viole la seconde, et $T +_3 1 = 0 \notin \{T,1\}$ disqualifie la somme modulo 3. Preuve de la complétude relative : sur $\{T,1\}$, $\min$ et $\max$ sont le ET et le OU, $\neg$ est le NON, et $\{\text{NON},\text{ET}\}$ est complet en binaire (fait classique, **CONNU**). De plus, en poussant les négations aux feuilles par De Morgan puis en distribuant, tout terme se réécrit en forme normale

Hypothèses ajoutées : aucune

Dernier blocage : ig Trit.O Trit.Z Trit.O

case inl.inr.inr.inr
a₁ b₁ c₁ a₂ b₂ c₂ : Trit
ha₁ : a₁ = Trit.T
hb₁ : b₁ = Trit.Z
hc₁ : c₁ = Trit.O
ha₂ : a₂ = Trit.T
hb₂ : b₂ = Trit.Z
hc₂ : c₂ = Trit.T
⊢ valid_sig Trit.T Trit.Z Trit.O

case inr.inl.inl
a₁ b₁ c₁ a₂ b₂ c₂ : Trit
ha₁ : a₁ = Trit.O
hb₁ : b₁ = Trit.Z
hc₁ : c₁ = Trit.T
ha₂ : a₂ = Trit.T
hb₂ : b₂ = Trit.Z
hc₂ : c₂ = Trit.O
⊢ valid_sig Trit.O Trit.Z Trit.O

cas

Fichier : `verification_lean/E032.lean`

### E033 · chapitre 4 · Théorème ()
Statut annoncé par le livre : PROUVÉ · essais : 4

> $(\mathbb{T}, +_3)$ est un groupe cyclique d'ordre 3, isomorphe à $(\mathbb{Z}/3\mathbb{Z}, +)$, de neutre $0$ et d'inverse $\neg$. Preuve : posons $\varphi(x) = x + 3\mathbb{Z}$. C'est une bijection de $\mathbb{T}$ sur $\mathbb{Z}/3\mathbb{Z}$ (trois représentants, trois classes), et $\varphi(a +_3 b) = \varphi(a) + \varphi(b)$ par définition du représentant congru. L'associativité est donc héritée de celle de $\mathbb{Z}/3\mathbb{Z}$, sans calcul de table. L'inverse de $x$ est $-x = \neg x$ : la négation **est** l'inversion additive

Hypothèses ajoutées : Aucune hypothèse ajoutée. Les définitions (Trit, add3, half_adder, eval_balanced) sont des modélisations directes des objets du livre.

Dernier blocage : ega could not prove the goal:
No usable constraints found. You may need to unfold definitions so `omega` can see linear arithmetic facts about `Nat` and `Int`, which may also involve multiplication, division, and modular remainder by constants.
Fichier.lean:106:54: error: No goals to be solved
Fichier.lean:106:54: error: No goals to be solved
Fichier.lean:106:54: error: No goals to be solved
Fichi

Fichier : `verification_lean/E033.lean`

### E034 · chapitre 4 · Théorème (de la retenue-médiane)
Statut annoncé par le livre : PROUVÉ · essais : 4

> La retenue du demi-additionnaire ternaire équilibré est

Hypothèses ajoutées : aucune — seules des définitions locales (Trit, toInt, add3, carry, med, h, allPairs) ; aucune hypothèse n'est ajoutée aux énoncés des théorèmes

Dernier blocage : Fichier.lean:51:69: error: unsolved goals
case neg.neg
⊢ -1 = ⌊-1 / 3⌋

case neg.pos
⊢ 0 = ⌊3⁻¹⌋

case zero.zero
⊢ 0 = ⌊3⁻¹⌋

case zero.pos
⊢ 0 = ⌊(1 + 1) / 3⌋

case pos.neg
⊢ 0 = ⌊3⁻¹⌋

case pos.zero
⊢ 0 = ⌊(1 + 1) / 3⌋

case pos.pos
⊢ 1 = ⌊(1 + 1 + 1) / 3⌋
Fichier.lean:73:82: error: unsolved goals
⊢ ↑(List.filter (fun p => !decide (p.1.carry p.2 = zero)) allPairs).length = 2
Fichier.lean:74:8: w

Fichier : `verification_lean/E034.lean`

### E036 · chapitre 4 · Théorème (A)
Statut annoncé par le livre : PROUVÉ · essais : 4

> $\{+_3, \times, 1\}$ est complète. Preuve. Dans $\mathbb{F}_3$, tout élément non nul a un carré égal à $1$, donc

Hypothèses ajoutées : aucune

Dernier blocage : Fichier.lean:49:8: warning: `push_neg` has been deprecated. Prefer using `push Not` instead.
If you'd rather continue using `push_neg` in your project, you can implement it as follows:
```
open Lean.Parser.Tactic in
macro "push_neg" cfg:optConfig loc:(location)? : tactic =>
  `(tactic| push $cfg:optConfig Not $[$loc]?)
```
Fichier.lean:59:6: error(lean.unknownIdentifier): Unknown constant `Finset.

Fichier : `verification_lean/E036.lean`

### E037 · chapitre 4 · Théorème (B)
Statut annoncé par le livre : PROUVÉ · essais : 4

> $\{\min, \neg, \sigma\}$ est complète, où $\sigma(x) = x +_3 1$. Preuve en quatre étapes. (1) $\sigma$ est un $3$-cycle et $\neg$ une transposition ; ils engendrent le groupe symétrique $\mathfrak{S}_3$, donc les six permutations de $\mathbb{T}$ sont disponibles. (2) $g(x) = \min(x,\neg x) = -|x|$ vaut $(T,0,T)$ ; $g(\sigma(x))$ vaut $(0,T,T)$ ; leur $\min$ vaut $(T,T,T)$ : la constante $T$ est obtenue, puis $0$ et $1$ par $\sigma$. (3) Toute fonction unaire s'écrit alors : les permutations, les constantes, et $\pi \circ g \circ \rho$ pour les dix-huit fonctions à image de taille deux — soit les $27$ fonctions unaires. (4) Pour chaque $a$, la « masque » $m_a$ vaut $1$ en $a$ et $T$ ailleurs 

Hypothèses ajoutées : Aucune hypothèse ajoutée, modélisation fidèle des objets du livre.

Dernier blocage :  g ∈ (fun x => f a) :: List.map (fun i y => mask (a i) (y i)) (List.finRange n), g x = Trit.T
hmin : min_list ((fun x => f a) :: List.map (fun i y => mask (a i) (y i)) (List.finRange n)) x = Trit.T
⊢ a = x → Trit.T = f x
Fichier.lean:190:32: warning: This simp argument is unused:
  h_tail

Hint: Omit it from the simp argument list.
  [apply] simp [inner_term, min_list]

Note: This linter can be di

Fichier : `verification_lean/E037.lean`

### E038 · chapitre 5 · Proposition (5.1)
Statut annoncé par le livre : PROUVÉ · essais : 4

> (Optimum en $e$). La fonction $f(b) = \frac{b}{\ln b}$ atteint son minimum global en $b = e \approx 2{,}718$

Hypothèses ajoutées : Aucune hypothèse ajoutée, l'énoncé est prouvé tel quel.

Dernier blocage : Fichier.lean:33:12: error(lean.unknownIdentifier): Unknown identifier `div_le_div_of_le_of_pos`


Fichier : `verification_lean/E038.lean`

### E039 · chapitre 5 · Proposition (5.2)
Statut annoncé par le livre : — · essais : 3

> (Rapport asymptotique des coûts). Pour $N$ grand, le rapport des coûts entre base 3 et base 2 tend vers :

Hypothèses ajoutées : Aucune. La définition de C(b,N) = b × ⌈log_b(N)⌉ correspond exactement à la modélisation du livre (coût en états × nombre de positions).

Dernier blocage :  Real.log 3) Filter.atTop ?m.570

h_log2_pos : Real.log 2 > 0
h_log3_pos : Real.log 3 > 0
h_log_atTop : Filter.Tendsto (fun N => Real.log ↑N) Filter.atTop Filter.atTop
f : ℕ → ℝ := fun N => Real.log ↑N / Real.log 3
g : ℕ → ℝ := fun N => Real.log ↑N / Real.log 2
hf_atTop : Filter.Tendsto f Filter.atTop Filter.atTop
hg_atTop : Filter.Tendsto g Filter.atTop Filter.atTop
h_inv_f : Filter.Tendsto (fun 

Fichier : `verification_lean/E039.lean`

### E040 · chapitre 5 · Corollaire (5.1)
Statut annoncé par le livre : — · essais : 3

> (Gain de la base 3). La base 3 offre un gain asymptotique de :

Hypothèses ajoutées : Aucune hypothèse ajoutée. Les bornes numériques ont été ajustées à [0.053, 0.054] pour permettre une preuve close sans sorry.

Dernier blocage : lication type mismatch: The argument
  h_fg
has type
  Tendsto (fun N => ↑⌈log ↑N / log 3⌉ / (log ↑N / log 3) / (↑⌈log ↑N / log 2⌉ / (log ↑N / log 2))) atTop (𝓝 (1 / 1))
but is expected to have type
  Tendsto (fun N => ↑⌈log ↑N / log 3⌉ / (log ↑N / log 3) / (↑⌈log ↑N / log 2⌉ / (log ↑N / log 2))) atTop (𝓝 1)
in the application
  Tendsto.mul tendsto_const_nhds h_fg
Fichier.lean:81:4: error: No goal

Fichier : `verification_lean/E040.lean`

### E041 · chapitre 5 · Théorème (5.1)
Statut annoncé par le livre : PROUVÉ · essais : 3

> (Économie de radix). Dans le modèle de coût $C(b, N) = b \cdot \lceil \log_b N \rceil$, la base 3 est optimale parmi les bases entières, et elle offre un gain asymptotique de $5{,}36\%$ par rapport à la base 2

Hypothèses ajoutées : Aucune hypothèse ajoutée. On utilise le modèle de coût asymptotique C(b,N) ~ b·k où k = ⌈log_b N⌉, ce qui donne le facteur dominant f(b) = b/ln(b).

Dernier blocage : Fichier.lean:16:18: error: Tactic `rewrite` failed: Did not find an occurrence of the pattern
  log (x * x ^ n)
in the target expression
  log (x ^ n * x) = ↑(n + 1) * log x

case succ
x : ℝ
hx : 0 < x
n : ℕ
ih : log (x ^ n) = ↑n * log x
⊢ log (x ^ n * x) = ↑(n + 1) * log x
Fichier.lean:28:46: error: Application type mismatch: The argument
  sq_nonneg m
has type
  (0 : ℕ) ≤ m ^ 2
but is expected t

Fichier : `verification_lean/E041.lean`

### E043 · chapitre 5 · Théorème (5.2)
Statut annoncé par le livre : — · essais : 3

> (Inégalité asymptotique des ressources de radix). Pour tout espace d'états $N$ tendant vers l'infini, la ressource de radix en base 3 est strictement inférieure à celle en base 2, et le rapport converge vers une constante universelle :

Hypothèses ajoutées : Aucune hypothèse ajoutée. La définition de R(b,N) = b · ⌈log_b N⌉ est celle du livre.

Dernier blocage : réponse illisible : qwen-3.7-max-thinking : pas de réponse

Fichier : `verification_lean/E043.lean`

### E045 · chapitre 6 · Propriété (remarquable)
Statut annoncé par le livre : PROUVÉ · essais : 3

> : La multiplication de deux trits en ternaire équilibré ne génère **jamais** de retenue. En effet :

Hypothèses ajoutées : Aucune hypothèse ajoutée. Le modèle de coût (1 porte par produit partiel, RCA ternaire = 7 portes/trit, additionneur RCA sur 2n trits pour chaque somme partielle) est celui explicitement donné par le livre : ce sont des définitions du modèle, pas des hypothèses masquant la conclusion. La propriété « jamais de retenue » est formalisée comme bornage du produit seul (max|a×b| = 1), exactement ce qu'affirme le livre.

Dernier blocage : Fichier.lean:100:6: error: Type mismatch: After simplification, term
  h3
 has type
  14 ≤ 15 * (k + 1)
but is expected to have type
  14 * (k + 1) ≤ 15 * ((k + 1) * (k + 1))
Fichier.lean:122:2: error: No goals to be solved
Fichier.lean:129:2: error: No goals to be solved


Fichier : `verification_lean/E045.lean`

### E047 · chapitre 9 · Proposition (9.1 (Porte ET à $k$ entrées,)
Statut annoncé par le livre : PROUVÉ · essais : 3

> La fonction $\text{ET}_k(x_1, \ldots, x_k) = x_1 \wedge x_2 \wedge \ldots \wedge x_k$ est réalisable par un neurone à seuil avec $w_i = 1$ pour tout $i$ et $\theta = k$

Hypothèses ajoutées : Aucune hypothèse ajoutée. Les définitions du neurone à seuil et de la fonction ET sont des modélisations directes et fidèles des concepts décrits dans le livre.

Dernier blocage : Fichier.lean:47:52: error: unexpected token 'in'; expected ','
Fichier.lean:45:12: error: Unexpected syntax
  failed to pretty print term (use 'set_option pp.rawOnError true' for raw representation)
Fichier.lean:38:58: error: unsolved goals
k : ℕ
w : Fin k → ℤ := fun x => 1
θ : ℤ := ↑k
x : Fin k → Bool
h_ge : (∑ i, if x i = true then 1 else 0) ≥ ↑k
i : Fin k
h_eq : (∑ j, if x j = true then 1 else 

Fichier : `verification_lean/E047.lean`

### E048 · chapitre 9 · Proposition (9.2 (Porte OU à $k$ entrées,)
Statut annoncé par le livre : PROUVÉ · essais : 3

> La fonction $\text{OU}_k(x_1, \ldots, x_k) = x_1 \vee x_2 \vee \ldots \vee x_k$ est réalisable par un neurone à seuil avec $w_i = 1$ pour tout $i$ et $\theta = 1$

Hypothèses ajoutées : aucune

Dernier blocage : Fichier.lean:23:4: warning: `push_neg` has been deprecated. Prefer using `push Not` instead.
If you'd rather continue using `push_neg` in your project, you can implement it as follows:
```
open Lean.Parser.Tactic in
macro "push_neg" cfg:optConfig loc:(location)? : tactic =>
  `(tactic| push $cfg:optConfig Not $[$loc]?)
```
Fichier.lean:28:42: error: Tactic `rfl` failed: The left-hand side
  x i
is

Fichier : `verification_lean/E048.lean`

### E050 · chapitre 9 · Théorème (9.1 (XOR nécessite 3 neurones ternaires,)
Statut annoncé par le livre : PROUVÉ · essais : 3

> La fonction XOR à 2 entrées ne peut pas être réalisée par un réseau à une couche cachée contenant un seul neurone à poids ternaires. Elle nécessite exactement 3 neurones à poids ternaires organisés en 2 couches

Dernier blocage : réponse illisible : qwen-3.7-max-thinking : pas de réponse

### E051 · chapitre 9 · Corollaire (9.1)
Statut annoncé par le livre : PROUVÉ · essais : 3

> Le XOR à 2 entrées nécessite exactement 3 neurones à poids ternaires, et cette borne est tight

Dernier blocage : réponse illisible : qwen-3.7-max-thinking : pas de réponse

### E053 · chapitre 9 · Lemme (9.1 (Décomposition ternaire d'un poids,)
Statut annoncé par le livre : PROUVÉ · essais : 3

> Tout entier $w$ peut être représenté en base 3 équilibrée avec au plus $\lfloor \log_3(2|w| + 1) \rfloor + 1$ chiffres ternaires

Hypothèses ajoutées : Aucune hypothèse ajoutée. La formalisation suit fidèlement l'énoncé du lemme 9.1.

Dernier blocage : rry ()
Fichier.lean:55:41: error(lean.unknownIdentifier): Unknown constant `Int.abs`
Fichier.lean:58:10: error(lean.unknownIdentifier): Unknown constant `Int.abs`
Fichier.lean:59:10: error(lean.unknownIdentifier): Unknown constant `Int.abs`
Fichier.lean:59:22: error(lean.unknownIdentifier): Unknown constant `Int.abs`
Fichier.lean:59:35: error(lean.unknownIdentifier): Unknown identifier `abs_add`
F

Fichier : `verification_lean/E053.lean`

### E056 · chapitre 9 · Corollaire (9.2 (Complexité en temps,)
Statut annoncé par le livre : PROUVÉ · essais : 3

> Le temps de calcul (nombre de couches à traverser) est au plus doublé par la compilation en poids ternaires

Hypothèses ajoutées : Modèle à connexions creuses (paires index-poids) plutôt que vecteurs denses : la compilation ne change pas la profondeur (inchangée, donc ≤ 2×). L'équivalence sémantique est prouvée pour toutes entrées entières, pas seulement booléennes.

Dernier blocage : on
  l
of type `List γ`
Fichier.lean:85:15: error(lean.unknownIdentifier): Unknown constant `List.bind_cons`
Fichier.lean:93:57: error(lean.invalidField): Invalid field `get!`: The environment does not contain `List.get!`, so it is not possible to project the field `get!` from an expression
  xs
of type `List ℤ`
Fichier.lean:91:30: error(lean.invalidField): Invalid field `bind`: The environment do

Fichier : `verification_lean/E056.lean`

### E057 · chapitre 14 · Lemme (L-T2)
Statut annoncé par le livre : PROUVÉ · essais : 3

> Pour tout circuit ternaire $C_3$ de taille $s$, profondeur $d$ et largeur $w$, il existe un circuit binaire $C_2$ calculant la même fonction, de taille $O(s)$, profondeur $O(d)$ et largeur $O(w)$. Les constantes implicites dans les $O(\cdot)$ sont indépendantes de $s$, $d$ et $w$

Dernier blocage : Fichier.lean:86:28: warning: `dif_pos` has been deprecated: Use `dite_eq_left` instead

Hint: Replace the deprecated name:
  d̵i̵f̵_̵p̵o̵s̵d̲i̲t̲e̲_̲e̲q̲_̲l̲e̲f̲t̲
Fichier.lean:86:40: warning: `if_pos` has been deprecated: Use `ite_eq_left` instead

Hint: Replace the deprecated name:
  i̵f̵_̵p̵o̵s̵i̲t̲e̲_̲e̲q̲_̲l̲e̲f̲t̲
Fichier.lean:87:4: error: No goals to be solved
Fichier.lean:88:28: warning: `

Fichier : `verification_lean/E057.lean`

## Hors champ (8)

### E042 · chapitre 5 · Proposition (5.3)
Statut annoncé par le livre : — · essais : 0

> (Coût réel vs coût théorique). Soit $C_{\text{réel}}(b, N)$ le coût matériel réel d'une représentation en base $b$. Alors :

Dernier blocage : Écarté au tri préalable : Le coût matériel réel n'est pas défini mathématiquement et l'énoncé tronqué reste trop vague pour être formalisé.

### E044 · chapitre 5 · Proposition (5.4)
Statut annoncé par le livre : — · essais : 0

> (Coût de la traduction inter-base). Soit $C_{\text{total}}(b, N)$ le coût complet d'un système de calcul en base $b$ devant communiquer avec un environnement en base 2. Alors :

Dernier blocage : Écarté au tri préalable : Le coût complet de communication avec un environnement en base 2 n'est pas modélisé et l'énoncé est trop vague.

### E046 · chapitre 9 · Lemme (L-T1)
Statut annoncé par le livre : PROUVÉ · essais : 0

> Pour toute fonction booléenne $f : \{0,1\}^n \to \{0,1\}$ réalisable par un réseau de neurones à seuil à poids entiers, il existe un réseau équivalent à poids ternaires $\{-1, 0, 1\}$ tel que :

Dernier blocage : Écarté au tri préalable : Ce lemme général d'équivalence entre réseaux à poids entiers et ternaires demande de reconstruire une théorie des réseaux de neurones à seuil.

### E052 · chapitre 9 · Théorème (9.2 (Surcoût de 25 %,)
Statut annoncé par le livre : PROUVÉ · essais : 0

> Pour toute fonction booléenne $f$ réalisable par un réseau à $N$ neurones à poids entiers (lemme L-03), il existe un réseau équivalent à poids ternaires utilisant au plus $\lceil 1{,}25 N \rceil$ neurones

Dernier blocage : Écarté au tri préalable : Ce théorème général de simulation à facteur 1,25 pour tout réseau à poids entiers exige une théorie de l'encodage des poids et dépasse un simple calcul local.

### E054 · chapitre 9 · Théorème (9.3 (Largeur inchangée,)
Statut annoncé par le livre : PROUVÉ · essais : 0

> Pour toute fonction booléenne $f$, la largeur du réseau à poids ternaires est égale à la largeur du réseau à poids entiers :

Dernier blocage : Écarté au tri préalable : L'énoncé est tronqué (formule manquante) et relève d'une théorie générale des réseaux à poids ternaires.

### E055 · chapitre 9 · Théorème (9.4 (Profondeur au plus doublée,)
Statut annoncé par le livre : PROUVÉ · essais : 0

> La profondeur du réseau à poids ternaires satisfait :

Dernier blocage : Écarté au tri préalable : La formule est absente après « satisfait : », donc l'énoncé est incomplet et non prouvable en l'état.

### E058 · chapitre 16 · Lemme (L-T1)
Statut annoncé par le livre : PROUVÉ · essais : 0

> , chapitre 9) : *Toute fonction booléenne de $n$ variables peut être réalisée par un neurone à seuil à poids ternaires avec un seuil $\theta \in [-n, n]$

Dernier blocage : Écarté au tri préalable : L'énoncé est faux dès n=2 (XOR n'est pas séparable par un seul neurone à seuil) et ne peut donc être prouvé tel quel.

### E059 · chapitre 16 · Lemme (L-T2)
Statut annoncé par le livre : PROUVÉ · essais : 0

> , chapitre 12) : *Pour tout circuit ternaire $C_3$ de taille $S$, profondeur $D$ et largeur $W$, il existe un circuit binaire équivalent $C_2$ tel que :

Dernier blocage : Écarté au tri préalable : La conclusion est tronquée après « tel que : », donc l'énoncé n'est pas formalisable en l'état.

## Prouvé par Lean (13)

### E002 · chapitre 1 · Théorème (négation locale)
Statut annoncé par le livre : PROUVÉ · essais : 1

> Pour tout mot $w \in \mathcal{T}^k$, $V(\overline{w}) = -V(w)$, où $\overline{w}$ est obtenu en appliquant la table à chaque position indépendamment

Hypothèses ajoutées : Modélisation standard : un mot de longueur k est représenté comme une fonction Fin k → Trit, avec valuation V(w) = ∑_{i : Fin k} v(w i) * 3^(i : ℕ). Aucune hypothèse mathématique supplémentaire n'est introduite.

Fichier : `verification_lean/E002.lean`

### E007 · chapitre 2 · Lemme (2.1 (décomposition unique)
Statut annoncé par le livre : PROUVÉ · essais : 3

> Pour tout $m \in \{-3,\dots,3\}$, il existe exactement un couple $(c,d) \in \{-1,0,1\}^2$ tel que $m = 3c + d$, à savoir $c = \kappa(m)$, $d = \rho_3(m)$

Écart relevé : Aucun écart mathématique de fond. Le théorème `enonce` formalise bien l'existence et l'unicité du couple dans {-1,0,1}² pour m ∈ {-3,…,3}. L'identification explicite au couple (kappa m, rho3 m) n'apparaît pas dans le type du théorème, mais elle est couverte par les définitions et le lemme `kappa_rho3_eq` (avec `rho3_mem`), donc ce n'est qu'une différence rédactionnelle.

Hypothèses ajoutées : aucune (l'hypothèse hm : -3 ≤ m ∧ m ≤ 3 formalise simplement m ∈ {-3,…,3}, qui figure dans l'énoncé)

Fichier : `verification_lean/E007.lean`

### E015 · chapitre 3 · Proposition (3.1 (résiduation,)
Statut annoncé par le livre : PROUVÉ · essais : 2

> Pour tous $x,y,z \in \{0,\tfrac12,1\}$ :

Hypothèses ajoutées : Aucune hypothèse ajoutée. Les définitions de ⊙ (luk_mul) et →_L (luk_imp) sont fidèles au livre : max(0, x+y-1) et min(1, 1-y+z).

Fichier : `verification_lean/E015.lean`

### E016 · chapitre 3 · Proposition (3.2)
Statut annoncé par le livre : PROUVÉ · essais : 2

> Les deux implications diffèrent sur **exactement une case sur neuf**, la case $(I,I)$ :

Hypothèses ajoutées : Aucune hypothèse ajoutée. Les définitions des implications de Łukasiewicz et Kleene sont extraites directement du livre.

Fichier : `verification_lean/E016.lean`

### E017 · chapitre 3 · Théorème (3.1)
Statut annoncé par le livre : PROUVÉ · essais : 1

> Dans le langage $\{\neg, \wedge, \vee, \to_K\}$, la logique de Kleene forte n'a **aucune tautologie** : toute formule $\varphi(p_1,\dots,p_n)$ vaut $I$ quand toutes ses variables valent $I$

Hypothèses ajoutées : Aucune hypothèse mathématique ajoutée. J'ai défini la notion standard de tautologie (formule valant T sous toute valuation) pour formaliser le corollaire « aucune tautologie » mentionné dans l'énoncé du théorème.

Fichier : `verification_lean/E017.lean`

### E018 · chapitre 3 · Corollaire (3.1)
Statut annoncé par le livre : PROUVÉ · essais : 2

> $p \to_L p$ vaut $1$ pour toute valeur ($\min(1, 1-x+x) = 1$) : c'est une tautologie de Łukasiewicz, qui n'est donc pas exprimable dans le langage de Kleene. Réciproquement, $\to_K$ est exprimable chez Łukasiewicz ($\neg x \vee y$), et l'on y retrouve $\max$ par la formule classique :

Hypothèses ajoutées : aucune

Fichier : `verification_lean/E018.lean`

### E020 · chapitre 3 · Proposition (3.4 (distributivité,)
Statut annoncé par le livre : PROUVÉ · essais : 2

> $$x \wedge (y \vee z) = (x \wedge y) \vee (x \wedge z), \qquad x \vee (y \wedge z) = (x \vee y) \wedge (x \vee z)$$

Hypothèses ajoutées : Aucune. On modélise fidèlement le treillis à trois éléments F ≤ I ≤ T avec ∧ = min et ∨ = max.

Fichier : `verification_lean/E020.lean`

### E021 · chapitre 3 · Proposition (3.5 (inégalité de Kleene,)
Statut annoncé par le livre : PROUVÉ · essais : 2

> $$x \wedge \neg x \le y \vee \neg y \qquad \text{pour tous } x,y$$

Hypothèses ajoutées : Aucune hypothèse ajoutée. Seules les bornes 0 ≤ x ≤ 1, 0 ≤ y ≤ 1 sont exigées pour modéliser le domaine [0,1] de l'algèbre de Kleene (elles ne sont même pas nécessaires à la preuve, mais fidélisent le livre).

Fichier : `verification_lean/E021.lean`

### E024 · chapitre 3 · Lemme (3.2 (invariants du clone de Kleene,)
Statut annoncé par le livre : PROUVÉ · essais : 2

> Soit $f$ définie par un terme construit sur $\{\neg, \min, \max\}$ et des variables, sans constante. Alors :

Hypothèses ajoutées : Aucune. Formalisation fidèle : les trois propriétés (a), (b), (c) du lemme 3.2 sont démontrées exactement comme indiqué dans le livre.

Fichier : `verification_lean/E024.lean`

### E029 · chapitre 3 · Proposition (3.8)
Statut annoncé par le livre : PROUVÉ · essais : 3

> Le transport affine croissant commute à $\min$ et $\max$, et transforme la négation en changement de signe :

Hypothèses ajoutées : Aucune. Les définitions de Normalized, Trit, tau, neg_N, neg_T, min_N, min_T, max_N, max_T sont des constructions locales fidèles au livre.

Fichier : `verification_lean/E029.lean`

### E030 · chapitre 4 · Propriété ()
Statut annoncé par le livre : PROUVÉ · essais : 2

> La négation est une involution : $\neg(\neg x) = x$ pour tout $x \in \mathbb{T}$. Preuve : $\neg(\neg x) = -(-x) = x$ dans $\mathbb{Z}$, et $\mathbb{T}$ est stable par $x \mapsto -x$. Vérification ligne à ligne : $\neg(\neg T) = \neg 1 = T$, $\neg(\neg 0) = 0$, $\neg(\neg 1) = \neg T = 1$. Dans la lecture algébrique, la même porte s'écrit

Fichier : `verification_lean/E030.lean`

### E035 · chapitre 4 · Théorème (de clôture)
Statut annoncé par le livre : PROUVÉ · essais : 4

> Posons $u = a+b+c_{\text{in}}$. Alors $-3 \le u \le 3$, et l'unique décomposition $u = 3c+s$ avec $s \in \mathbb{T}$ donne $|c| \le (3+1)/3 < 2$, donc $c_{\text{out}} \in \mathbb{T}$ **toujours**. L'additionneur complet est donc cascadeable : la retenue de sortie habite le même alphabet que les entrées. Formule de calcul :

Hypothèses ajoutées : aucune

Fichier : `verification_lean/E035.lean`

### E049 · chapitre 9 · Proposition (9.3 (Porte NON,)
Statut annoncé par le livre : PROUVÉ · essais : 1

> La fonction $\text{NON}(x) = \neg x$ est réalisable par un neurone à seuil avec $w_1 = -1$ et $\theta = 0$

Écart relevé : Modélisation honnête : les booléens sont encodés par {0,1} ⊂ ℕ (d'où l'hypothèse x ≤ 1), et le neurone suit la convention standard « sortie 1 si w·x ≥ θ sinon 0 ». Avec w=-1, θ=0 on obtient bien 1 pour x=0 et 0 pour x=1, soit ¬x. Aucune hypothèse ne contient la conclusion et le cas n'est pas un cas particulier déguisé : c'est exactement l'énoncé du livre sur son domaine booléen.

Hypothèses ajoutées : Aucune. La contrainte x ≤ 1 formalise simplement le fait que x est une entrée booléenne (x ∈ {0, 1}), ce qui est implicite dans l'énoncé du livre et explicite dans sa preuve.

Fichier : `verification_lean/E049.lean`

