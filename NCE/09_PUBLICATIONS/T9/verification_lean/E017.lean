import Mathlib

variable {α : Type*} {n : ℕ}

def F (P : Fin n → α → ℝ) : Set α := {x | ∀ k : Fin n, P k x = 0}

def E (f : α → ℝ) (P : Fin n → α → ℝ) (lam : ℝ) (x : α) : ℝ :=
  f x + lam * (∑ k : Fin n, P k x)

theorem enonce
  (f : α → ℝ) (P : Fin n → α → ℝ) (lam M : ℝ)
  (hλ : lam > M)
  (hP_pos : ∀ k x, P k x ≠ 0 → P k x ≥ 1)
  (hf_bound : ∀ x ∈ F P, f x ≤ M)
  (hf_nonneg : ∀ x, 0 ≤ f x)
  (hF_nonempty : (F P).Nonempty)
  (x : α)
  (hx_min : ∀ y : α, E f P lam y ≥ E f P lam x) :
  x ∈ F P ∧ ∀ y ∈ F P, f x ≤ f y := by
  have h1 : x ∈ F P := by
    by_contra hx_not_F
    simp only [F, Set.mem_setOf_eq, not_forall] at hx_not_F
    obtain ⟨k, hk⟩ := hx_not_F
    have hPk_ge_one : P k x ≥ 1 := hP_pos k x hk
    have hP_nonneg : ∀ j, 0 ≤ P j x := by
      intro j
      by_cases hj : P j x = 0
      · exact le_of_eq hj.symm
      · exact le_trans zero_le_one (hP_pos j x hj)
    have hsum_ge_one : ∑ j : Fin n, P j x ≥ 1 := by
      calc
        ∑ j, P j x ≥ ∑ j, if j = k then P k x else 0 := by
          apply Finset.sum_le_sum
          intro j _
          split <;> [exact hPk_ge_one; exact hP_nonneg j]
        _ = P k x := by simp [Finset.sum_ite_eq']
        _ ≥ 1 := hPk_ge_one
    obtain ⟨x_star, hx_star_F⟩ := hF_nonempty
    have h_sum_zero : ∑ k, P k x_star = 0 := by
      apply Finset.sum_eq_zero
      intro k _
      exact hx_star_F k
    have hEx_star : E f P lam x_star = f x_star := by
      simp [E, h_sum_zero]
    have hf_x_star : f x_star ≤ M := hf_bound x_star hx_star_F
    have hEx_ge : E f P lam x ≥ lam := by
      calc
        E f P lam x = f x + lam * (∑ k, P k x) := rfl
        _ ≥ 0 + lam * (∑ k, P k x) := by gcongr; exact hf_nonneg x
        _ ≥ 0 + lam * 1 := by gcongr; exact hsum_ge_one
        _ = lam := by ring
    have hEx_star_le_M : E f P lam x_star ≤ M := by linarith
    have hEx_gt_M : E f P lam x > M := by linarith
    linarith [hx_min x_star]
  have h2 : ∀ y ∈ F P, f x ≤ f y := by
    intro y hy
    have h_sum_x : ∑ k, P k x = 0 := by
      apply Finset.sum_eq_zero
      intro k _
      exact h1 k
    have h_sum_y : ∑ k, P k y = 0 := by
      apply Finset.sum_eq_zero
      intro k _
      exact hy k
    have hEx : E f P lam x = f x := by simp [E, h_sum_x]
    have hEy : E f P lam y = f y := by simp [E, h_sum_y]
    linarith [hx_min y]
  exact ⟨h1, h2⟩