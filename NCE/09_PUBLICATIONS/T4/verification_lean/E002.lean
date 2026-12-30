import Mathlib

/-- Un neurone à seuil avec n entrées. -/
structure NeuroneSeuil (n : ℕ) where
  w : Fin n → ℝ
  θ : ℝ

/-- La fonction booléenne calculée par le neurone à seuil. -/
noncomputable def NeuroneSeuil.fonction {n : ℕ} (neur : NeuroneSeuil n) (x : Fin n → Bool) : Bool :=
  if ∑ i : Fin n, neur.w i * (if x i then (1 : ℝ) else 0) ≥ neur.θ then true else false

/-- Une fonction booléenne est monotone si x ≤ y implique f(x) ≤ f(y). -/
def fonction_monotone {n : ℕ} (f : (Fin n → Bool) → Bool) : Prop :=
  ∀ x y, (∀ i, x i = true → y i = true) → (f x = true → f y = true)

theorem enonce {n : ℕ} (neur : NeuroneSeuil n) (h_poids : ∀ i, 0 ≤ neur.w i) :
    fonction_monotone neur.fonction := by
  intro x y h_le hx
  dsimp [NeuroneSeuil.fonction] at hx ⊢
  -- hx nous dit que la somme pour x est ≥ θ ; on extrait cette inégalité
  have h_sum_x_ge : ∑ i : Fin n, neur.w i * (if x i then (1 : ℝ) else 0) ≥ neur.θ := by
    by_contra h
    have h_if_false : (if ∑ i : Fin n, neur.w i * (if x i then (1 : ℝ) else 0) ≥ neur.θ then true else false) = false := by
      apply if_neg
      exact h
    rw [h_if_false] at hx
    contradiction
  -- On montre que la somme pour x est ≤ la somme pour y (terme à terme)
  have h_sum_le : ∑ i : Fin n, neur.w i * (if x i then (1 : ℝ) else 0) ≤ ∑ i : Fin n, neur.w i * (if y i then (1 : ℝ) else 0) := by
    apply Finset.sum_le_sum
    intro i _
    have h_val_le : (if x i then (1 : ℝ) else 0) ≤ (if y i then (1 : ℝ) else 0) := by
      by_cases hx_i : x i
      · -- Cas x i = true : alors y i = true par hypothèse de monotonie des entrées
        have hy_i : y i = true := h_le i hx_i
        simp [hx_i, hy_i]
      · -- Cas x i = false : le membre gauche vaut 0, le droit est ≥ 0
        simp [hx_i]
        split_ifs <;> norm_num
    -- w i ≥ 0, donc la multiplication préserve l'inégalité
    exact mul_le_mul_of_nonneg_left h_val_le (h_poids i)
  -- Par transitivité, la somme pour y est ≥ θ
  have h_sum_y_ge : ∑ i : Fin n, neur.w i * (if y i then (1 : ℝ) else 0) ≥ neur.θ := by
    linarith
  -- Donc f(y) = true
  apply if_pos
  exact h_sum_y_ge