import Mathlib

/-!
# Lemme 1.22 (largeur) — « Du Lambda-calcul aux Machines de Turing »

**Lemme (1.22 (largeur)).**  `larg(M[x:=N]) ≤ larg(M) + k·larg(N)`
où
* `larg(M)` est le nombre maximal de nœuds sur un même niveau de l'arbre de `M`
  (racine au niveau 0) ;
* `k` est le nombre d'occurrences libres de `x` dans `M`, c'est-à-dire le nombre
  de copies de `N` greffées par la substitution `M[x:=N]`.

La preuve suit celle du livre : on fixe un niveau `ℓ` et on major le nombre de
nœuds de `M[x:=N]` à ce niveau par `larg(M) + k·larg(N)`.
-/

/-- Termes du λ-calcul. Variables indexées par des `Nat` (sans perte de généralité). -/
inductive Tm where
  | var (x : Nat)
  | app (M N : Tm)
  | lam (x : Nat) (M : Tm)
  deriving Repr, DecidableEq

namespace Tm

/-- Nombre d'occurrences **libres** de `x` dans `M` — c'est le nombre `k`
de copies de `N` greffées par `M[x:=N]`. -/
def freeOcc (x : Nat) : Tm → Nat
  | var y => if y = x then 1 else 0
  | app M₁ M₂ => freeOcc x M₁ + freeOcc x M₂
  | lam y M => if y = x then 0 else freeOcc x M

/-- Substitution `M[x := N]`.  On ne substitue pas sous un lienant égal à `x`. -/
def subst (x : Nat) (N : Tm) : Tm → Tm
  | var y => if y = x then N else var y
  | app M₁ M₂ => app (subst x N M₁) (subst x N M₂)
  | lam y M => if y = x then lam y M else lam y (subst x N M)

/-- Nombre de nœuds de `M` au niveau `n` (racine = niveau 0). -/
def levelCount : Tm → Nat → Nat
  | _, 0 => 1
  | var _, _ + 1 => 0
  | app M₁ M₂, n + 1 => levelCount M₁ n + levelCount M₂ n
  | lam _ M, n + 1 => levelCount M n

/-- Largeur : nombre maximal de nœuds sur un même niveau.
Marqué `noncomputable` car `Sup` sur `Nat` l'est aussi. -/
noncomputable def larg (M : Tm) : Nat := ⨆ n, levelCount M n

lemma levelCount_le_larg (M : Tm) (n : Nat) : levelCount M n ≤ larg M := by
  show levelCount M n ≤ ⨆ m, levelCount M m
  exact le_iSup _ _

/-- **Ingrédient clé.**  À chaque niveau `n`, `M[x:=N]` a au plus
`levelCount(M,n) + k·larg(N)` nœuds.

* les nœuds de `M` au niveau `n` qui ne sont pas des occurrences de `x`
  (les occurrences elles-mêmes étant remplacées par les racines des copies) :
  au plus `levelCount(M,n) ≤ larg(M)` ;
* les nœuds internes, au niveau `n`, des copies de `N` greffées plus haut :
  chacune des `k` copies contribue au plus `larg(N)` nœuds à un niveau fixé. -/
lemma subst_levelCount_le (x : Nat) (N M : Tm) :
    ∀ n, levelCount (subst x N M) n ≤ levelCount M n + freeOcc x M * larg N := by
  intro n
  induction M generalizing n with
  | var y =>
    match n with
    | 0 =>
      simp [subst, levelCount, freeOcc]
    | n + 1 =>
      by_cases h : y = x
      · -- `M = x` : la racine devient la racine de `N`
        subst h
        simp [subst, levelCount, freeOcc]
        exact levelCount_le_larg N (n + 1)
      · -- `M = y` avec `y ≠ x` : rien ne change
        simp [subst, levelCount, freeOcc, h]
  | app M₁ M₂ ih₁ ih₂ =>
    match n with
    | 0 =>
      simp [subst, levelCount]
    | n + 1 =>
      simp only [subst, levelCount, freeOcc]
      have h₁ := ih₁ n
      have h₂ := ih₂ n
      rw [add_mul]
      linarith
  | lam y M ih =>
    match n with
    | 0 =>
      simp [subst, levelCount, freeOcc]
    | n + 1 =>
      by_cases h : y = x
      · -- `y = x` : on ne substitue pas sous le lienant (`k` ne compte pas ces `x`)
        simp [subst, levelCount, freeOcc, h]
      · -- `y ≠ x` : on passe sous le lienant
        simp [subst, levelCount, freeOcc, h]
        exact ih n

/-- **Lemme 1.22 (largeur).**  `larg(M[x:=N]) ≤ larg(M) + k·larg(N)`,
avec `k = freeOcc x M` le nombre d'occurrences libres de `x` dans `M`. -/
theorem enonce (x : Nat) (M N : Tm) :
    larg (subst x N M) ≤ larg M + freeOcc x M * larg N := by
  show ⨆ n, levelCount (subst x N M) n ≤
    ⨆ n, levelCount M n + freeOcc x M * larg N
  apply iSup_le
  intro n
  exact le_trans (subst_levelCount_le x N M n)
    (add_le_add (levelCount_le_larg M n) le_rfl)

end Tm