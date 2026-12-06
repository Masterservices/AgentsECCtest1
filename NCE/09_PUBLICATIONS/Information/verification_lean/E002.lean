import Mathlib

theorem enonce (t : ℝ) (ht : t > 0) : Real.log t ≤ t - 1 ∧ (Real.log t = t - 1 ↔ t = 1) := by
  have h_ineq : Real.log t ≤ t - 1 := Real.log_le_sub_one_of_pos ht
  have h_eq : (Real.log t = t - 1 ↔ t = 1) := by
    constructor
    · intro h
      by_contra ht1
      have h_lt : Real.log t < t - 1 := Real.log_lt_sub_one_of_pos ht ht1
      linarith
    · intro h
      rw [h]
      simp [Real.log_one]
  exact ⟨h_ineq, h_eq⟩