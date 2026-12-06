import Mathlib

/-!
# Proposition d'arrondi — §1.4 des « Réseaux de Neurones comme Machines »

Soit `D` un domaine, `f : D → {0,1}` et `N : D → ℝ` tels que
`|N x - f x| ≤ ε < 1/2` pour tout `x`. Alors l'arrondi
`Ñ x = [N x ≥ 1/2]` vaut `f x` pour tout `x`.

Statut du livre : **PROUVÉ**.

Ce qui casse à ε = 1/2 (marge nulle) : le réseau constant N(x) = 1/2
vérifie |1/2 - f(x)| = 1/2 pour toute fonction booléenne f, mais
l'arrondi [N ≥ 1/2] donne 1 partout — il ne calcule rien. La marge
strictement positive est la condition nécessaire et suffisante pour
que l'arrondi restaure le contrat exact.
-/

variable {D : Type}

/-- Codage de `{0,1}` dans `ℝ` : `false ↦ 0`, `true ↦ 1`. -/
def toBit : Bool → ℝ
  | false => 0
  | true  => 1

@[simp] theorem toBit_false : toBit false = 0 := rfl
@[simp] theorem toBit_true  : toBit true  = 1 := rfl

/-- L'arrondi au seuil 1/2 : `Ñ x = [N x ≥ 1/2]` (bracket d'Iverson). -/
noncomputable def nTilde (N : D → ℝ) (x : D) : Bool :=
  if N x ≥ (1 : ℝ) / 2 then true else false

/-- **Proposition 1.4** (PROUVÉ).
    Si `|N x - f x| ≤ ε < 1/2` partout, alors l'arrondi au seuil 1/2
    de `N` coïncide exactement avec `f` sur tout `D`.

    Preuve (miroir du livre) :
    - cas `f x = 0` : `|N x| ≤ ε < 1/2`, donc `N x < 1/2`, donc `Ñ x = 0` ;
    - cas `f x = 1` : `|N x - 1| ≤ ε`, donc `N x ≥ 1 - ε > 1/2`, donc `Ñ x = 1`. -/
theorem enonce (f : D → Bool) (N : D → ℝ) (ε : ℝ)
    (hε : ε < (1 : ℝ) / 2)
    (h  : ∀ x, |N x - toBit (f x)| ≤ ε) :
    ∀ x, nTilde N x = f x := by
  intro x
  cases hf : f x with
  | false =>
    -- f(x) = 0 : |N x - 0| ≤ ε < 1/2, donc N x < 1/2.
    have hx   : |N x - (0 : ℝ)| ≤ ε := by simpa [hf] using h x
    have hle  : N x ≤ ε := by
      rw [abs_le] at hx
      linarith
    have hnot : ¬(N x ≥ (1 : ℝ) / 2) := by
      intro hge
      linarith
    simp only [nTilde, hnot, ite_false]
    exact hf.symm
  | true =>
    -- f(x) = 1 : |N x - 1| ≤ ε, donc N x ≥ 1 - ε > 1/2.
    have hx  : |N x - (1 : ℝ)| ≤ ε := by simpa [hf] using h x
    have hge : (1 : ℝ) - ε ≤ N x := by
      rw [abs_le] at hx
      linarith
    have hgt : N x ≥ (1 : ℝ) / 2 := by
      linarith
    simp only [nTilde, hgt, ite_true]
    exact hf.symm

/-!
### Remarque sur la marge nulle (ε = 1/2)

Le contre-exemple du livre se formalise immédiatement :
le réseau constant `N x = 1/2` satisfait `|1/2 - f x| ≤ 1/2` pour
toute fonction booléenne `f`, mais son arrondi `[N ≥ 1/2]` vaut 1
partout et ne calcule donc que la fonction constante 1.
-/

theorem marge_nulle_insuffisante :
    ∃ (D' : Type) (_ : Fintype D') (f : D' → Bool) (N' : D' → ℝ),
      (∀ x, |N' x - toBit (f x)| ≤ (1 : ℝ) / 2) ∧
      ¬(∀ x, nTilde N' x = f x) := by
  refine ⟨Bool, inferInstance, id, fun _ => (1 : ℝ) / 2, ?_, ?_⟩
  · intro x
    cases x <;> simp [toBit] <;> norm_num
  · intro hcontra
    have hfalse := hcontra false
    dsimp only [nTilde] at hfalse
    rw [if_pos (by norm_num)] at hfalse
    cases hfalse