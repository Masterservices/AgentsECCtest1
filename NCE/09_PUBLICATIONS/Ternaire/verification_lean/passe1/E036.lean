import Mathlib

open MvPolynomial Finset

/-!
# Bits et Trits, Chapitre 4 : Complétude de {+_₃, ×, 1}

Théorème (A) : dans 𝔽₃ tout non-nul a carré 1, donc δ_a(x) = 1 - (x-a)²
est l'indicateur de a ; interpolation ⇒ toute fonction (𝔽₃)^n → 𝔽₃ est polynomiale.
-/

/-- Dans 𝔽₃ : c² = 0 si c = 0, et 1 sinon. -/
lemma trit_sq (c : ZMod 3) : c ^ 2 = if c = 0 then (0 : ZMod 3) else 1 := by
  fin_cases c <;> decide

/-- Indicateur : 1 - c² vaut 1 si c = 0, 0 sinon. -/
lemma trit_delta (c : ZMod 3) :
    (1 : ZMod 3) - c ^ 2 = if c = 0 then (1 : ZMod 3) else 0 := by
  fin_cases c <;> decide

/-- L'évaluation commute avec les produits finis. -/
lemma eval_prod' {n : ℕ} (x : Fin n → ZMod 3)
    (g : Fin n → MvPolynomial (Fin n) (ZMod 3)) :
    eval x (∏ i : Fin n, g i) = ∏ i : Fin n, eval x (g i) :=
  map_prod (eval x) g Finset.univ

/-- **Théorème (A)** : {+_₃, ×, 1} est complet — toute fonction
`(Fin n → ZMod 3) → ZMod 3` est l'évaluation d'un polynôme. -/
theorem enonce (n : ℕ) (f : (Fin n → ZMod 3) → ZMod 3) :
    ∃ p : MvPolynomial (Fin n) (ZMod 3), ∀ x, eval x p = f x := by
  let δ : (Fin n → ZMod 3) → MvPolynomial (Fin n) (ZMod 3) := fun a =>
    ∏ i : Fin n, (1 - (X i - C (a i)) ^ 2)
  let p : MvPolynomial (Fin n) (ZMod 3) :=
    ∑ a : Fin n → ZMod 3, C (f a) * δ a
  refine ⟨p, ?_⟩
  intro x
  -- Évaluation de l'indicateur δ_a en x
  have hδ (a : Fin n → ZMod 3) :
      eval x (δ a) = if a = x then (1 : ZMod 3) else 0 := by
    show eval x (∏ i : Fin n, (1 - (X i - C (a i)) ^ 2)) = if a = x then 1 else 0
    rw [eval_prod']
    simp only [map_sub, map_one, map_pow, eval_X, eval_C]
    by_cases h : a = x
    · subst h
      simp [sub_self]
    · simp [h]
      obtain ⟨i, hi⟩ : ∃ i : Fin n, x i ≠ a i := by
        by_contra hall
        push_neg at hall
        exact h (funext fun i => (hall i).symm)
      exact Finset.prod_eq_zero (Finset.mem_univ i) (by
        rw [trit_delta (x i - a i)]
        simp [sub_eq_zero.not.mpr hi])
  -- Évaluation du polynôme d'interpolation p = ∑_a f(a) · δ_a
  show eval x (∑ a : Fin n → ZMod 3, C (f a) * δ a) = f x
  simp only [map_sum, map_mul, eval_C]
  simp_rw [hδ]
  simp only [mul_ite, mul_one, mul_zero]
  rw [Finset.sum_ite_eq_univ]

/-!
## Minimum dans l'ordre tritique (T < 0 < 1)
-/

/-- Ordre tritique : T < 0 < 1, où T = 2 dans ZMod 3. -/
def trit_le (a b : ZMod 3) : Prop :=
  (a = 2 ∧ (b = 2 ∨ b = 0 ∨ b = 1)) ∨
  (a = 0 ∧ (b = 0 ∨ b = 1)) ∨
  (a = 1 ∧ b = 1)

instance trit_le_decidable (a b : ZMod 3) : Decidable (trit_le a b) := by
  unfold trit_le
  infer_instance

/-- Minimum selon l'ordre T < 0 < 1. -/
def trit_min (a b : ZMod 3) : ZMod 3 :=
  if trit_le a b then a else b

/-- Formule correcte du minimum (interpolation, degré total 4). -/
theorem min_correct (x y : ZMod 3) :
    trit_min x y = x^2 + y^2 - x - y - x*y - x^2 * y^2 := by
  fin_cases x <;> fin_cases y <;> decide

/-- **Piège réfuté** : réduire mod 3 la formule entière du min est faux.
Contre-exemple : x = 1, y = T donne 1 ≠ T. -/
theorem min_piege_faux :
    ¬ (∀ x y : ZMod 3, trit_min x y = 2 * (x + y - (x - y)^2)) := by
  intro h
  have h1 := h 1 2
  have e1 : trit_min 1 2 = (2 : ZMod 3) := by decide
  have e2 : (2 : ZMod 3) * (1 + 2 - (1 - 2)^2) = (1 : ZMod 3) := by decide
  simp only [e1, e2] at h1
  exact absurd h1 (by norm_num)