import Mathlib

variable {n : Type*} [Fintype n] [DecidableEq n]

def action_weights (σ : Equiv.Perm n) (w : n → ℝ) : n → ℝ :=
  fun i => w (σ⁻¹ i)

def constant_on_orbits (G : Subgroup (Equiv.Perm n)) (w : n → ℝ) : Prop :=
  ∀ i j, (∃ σ ∈ G, σ i = j) → w i = w j

theorem enonce 
  (G : Subgroup (Equiv.Perm n)) 
  [Fintype G]
  (S : Set ((n → ℝ) × ℝ))
  (hS_nonempty : S.Nonempty)
  (hS_stable : ∀ σ ∈ G, ∀ w θ, (w, θ) ∈ S → (action_weights σ w, θ) ∈ S)
  (hS_convex_partial : ∀ θ, Convex ℝ {w | (w, θ) ∈ S}) :
  ∃ w θ, (w, θ) ∈ S ∧ constant_on_orbits G w := by
  obtain ⟨⟨w, θ⟩, h_in_S⟩ := hS_nonempty
  let w_avg : n → ℝ := fun i => (1 / (Fintype.card G : ℝ)) * ∑ σ : G, action_weights ↑σ w i
  have h_w_avg_in_S : (w_avg, θ) ∈ S := by
    let S_theta : Set (n → ℝ) := {w | (w, θ) ∈ S}
    have h_convex : Convex ℝ S_theta := hS_convex_partial θ
    have h_all_in : ∀ σ : G, action_weights ↑σ w ∈ S_theta := by
      intro σ
      exact hS_stable ↑σ σ.prop w θ h_in_S
    have h_card_pos : 0 < Fintype.card G := Fintype.card_pos_iff.mpr ⟨1⟩
    have h_sum_in : (∑ σ : G, (1 / (Fintype.card G : ℝ)) • action_weights ↑σ w) ∈ S_theta := by
      apply h_convex.sum_mem
      · intro i hi
        positivity
      · calc
          ∑ _i : G, 1 / (Fintype.card G : ℝ) = Fintype.card G * (1 / (Fintype.card G : ℝ)) := by
            simp [Finset.sum_const, nsmul_eq_mul]
          _ = 1 := by
            field_simp
            exact_mod_cast h_card_pos.ne'
      · intro i hi
        exact h_all_in i
    have h_eq : w_avg = ∑ σ : G, (1 / (Fintype.card G : ℝ)) • action_weights ↑σ w := by
      ext i
      simp only [w_avg, action_weights]
      rw [Finset.mul_sum]
      rfl
    rw [h_eq]
    exact h_sum_in
  have h_const : constant_on_orbits G w_avg := by
    intro i j hij
    obtain ⟨τ, hτ, hτ_eq⟩ := hij
    have hτ_inv : τ⁻¹ ∈ G := Subgroup.inv_mem _ hτ
    calc
      w_avg i = (1 / (Fintype.card G : ℝ)) * ∑ σ : G, w (↑σ⁻¹ i) := by simp [w_avg, action_weights]
      _ = (1 / (Fintype.card G : ℝ)) * ∑ σ : G, w (↑(⟨τ⁻¹, hτ_inv⟩ * σ)⁻¹ i) := by
        congr 1
        rw [← Equiv.sum_comp (Equiv.mulLeft (⟨τ⁻¹, hτ_inv⟩ : G)) (fun σ : G => w (↑σ⁻¹ i))]
      _ = (1 / (Fintype.card G : ℝ)) * ∑ σ : G, w (↑σ⁻¹ j) := by
        congr 1
        apply Finset.sum_congr rfl
        intro σ hσ
        congr 1
        have h1 : (τ⁻¹ * ↑σ)⁻¹ = ↑σ⁻¹ * τ := by
          simp [mul_inv_rev]
        rw [h1]
        simp [hτ_eq]
      _ = w_avg j := by simp [w_avg, action_weights]
  exact ⟨w_avg, θ, h_w_avg_in_S, h_const⟩