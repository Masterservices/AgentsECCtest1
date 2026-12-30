import Mathlib

/-!
# Proposition d'arrondi — Chapitre 1 des « Réseaux de Neurones comme Machines »

Soit `D` un domaine **fini**, `f : D → {0,1}` et `N : D → ℝ` tels que
`|N x - f x| ≤ ε < 1/2` pour tout `x`. Alors l'arrondi
`Ñ x = [N x ≥ 1/2]` vaut `f x` pour tout `x`.

La marge strictement positive (ε < 1/2) est essentielle : à ε = 1/2,
le réseau constant N(x) = 1/2 vérifie |1/2 - f(x)| ≤ 1/2 pour toute
fonction booléenne f, mais [N ≥ 1/2] donne true partout.
-/

variable {D : Type} [Fintype D]

/-- Codage de `{0,1}` dans `ℝ` : `false ↦ 0`, `true ↦ 1`. -/
def toBit : Bool → ℝ
  | false => 0
  | true  => 1

@[simp] theorem toBit_false : toBit false = 0 := rfl
@[simp] theorem toBit_true  : toBit true  = 1 := rfl

/-- L'arrondi au seuil 1/2 : `Ñ x = [N x ≥ 1/2]` (bracket d'Iverson). -/
noncomputable def nTilde (N : D → ℝ) (x : D) : Bool :=
  if N x ≥ (1 : ℝ) / 2 then true else false

/-- **Proposition** (Chapitre 1).
    Soit `D` un domaine fini. Si `|N x - f x| ≤ ε < 1/2` partout,
    alors l'arrondi au seuil 1/2 de `N` coïncide exactement avec `f`
    sur tout `D`.

    Preuve (miroir du livre) :
    - cas `f x = 0` : `|N x| ≤ ε < 1/2`, donc `N x < 1/2`, donc `Ñ x = false` ;
    - cas `f x = 1` : `|N x - 1| ≤ ε`, donc `N x ≥ 1 - ε > 1/2`, donc `Ñ x = true`.

    Remarque : la finitude de `D` est supposée conformément à l'énoncé
    du livre, mais la preuve est ponctuelle en `x` et ne l'utilise pas. -/
theorem enonce (f : D → Bool) (N : D → ℝ) (ε : ℝ)
    (hε : ε < (1 : ℝ) / 2)
    (h  : ∀ x, |N x - toBit (f x)| ≤ ε) :
    ∀ x, nTilde N x = f x := by
  intro x
  cases hf : f x with
  | false =>
    -- f(x) = 0 : |N x| ≤ ε < 1/2 ⟹ N x < 1/2 ⟹ Ñ x = false
    have hx : |N x| ≤ ε := by simpa [hf] using h x
    have hlt : N x < (1 : ℝ) / 2 := by
      rw [abs_le] at hx
      linarith
    rw [nTilde]
    split_ifs with hcond
    · -- hcond : N x ≥ 1/2 contredit hlt : N x < 1/2
      linarith
    · -- ¬hcond : le but false = false est trivial
      rfl
  | true =>
    -- f(x) = 1 : |N x - 1| ≤ ε ⟹ N x ≥ 1 - ε > 1/2 ⟹ Ñ x = true
    have hx : |N x - 1| ≤ ε := by simpa [hf] using h x
    have hge : N x ≥ (1 : ℝ) / 2 := by
      rw [abs_le] at hx
      linarith
    rw [nTilde]
    split_ifs with hcond
    · -- hcond : le but true = true est trivial
      rfl
    · -- ¬hcond : N x < 1/2 contredit hge : N x ≥ 1/2
      linarith