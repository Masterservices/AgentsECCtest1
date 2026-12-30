import Mathlib

/-- Un neurone à seuil avec n entrées. -/
structure NeuroneSeuil (n : ℕ) where
  w : Fin n → ℝ
  θ : ℝ

/-- La fonction booléenne calculée par le neurone à seuil. -/
def NeuroneSeuil.fonction {n : ℕ} (neur : NeuroneSeuil n) (x : Fin n → Bool) : Bool :=
  if ∑ i : Fin n, neur.w i * (if x i then (1 : ℝ) else 0) ≥ neur.θ then true else false

/-- Une fonction booléenne est monotone si x ≤ y implique f(x) ≤ f(y). -/
def fonction_monotone {n : ℕ} (f : (Fin n → Bool) → Bool) : Prop :=
  ∀ x y, (∀ i, x i = true → y i = true) → (f x = true → f y = true)

theorem enonce {n : ℕ} (neur : NeuroneSeuil n) (h_poids : ∀ i, 0 ≤ neur.w i) :
    fonction_monotone neur.fonction := by
  intro x y h_le hx
  dsimp [NeuroneSeuil.fonction] at hx ⊢
  have h_sum_x_ge : ∑ i : Fin n, neur.w i * (if x i then (1 : ℝ) else 0) ≥ neur.θ := by
    split_ifs at hx
    · assumption
    · contradiction
  have h_sum_le : ∑ i : Fin n, neur.w i * (if x i then (1 : ℝ) else 0) ≤ ∑ i : Fin n, neur.w i * (if y i then (1 : ℝ) else 0) := by
    apply Finset.sum_le_sum
    intro i _
    have h_val_le : (if x i then (1 : ℝ) else 0) ≤ (if y i then (1 : ℝ) else 0) := by
      cases hx_i : x i
      · simp [hx_i]
      · cases hy_i : y i
        · exfalso
          exact h_le i hx_i
        · simp [hx_i, hy_i]
    exact mul_le_mul_of_nonneg_left h_val_le (h_poids i)
  have h_sum_y_ge : ∑ i : Fin n, neur.w i * (if y i then (1 : ℝ) else 0) ≥ neur.θ := by
    linarith
  split_ifs
  · rfl
  · contradiction