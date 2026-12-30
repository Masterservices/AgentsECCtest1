import Mathlib

open Real

/-! Proposition (5.1) : la fonction f(b) = b / ln b atteint son minimum
   global sur le domaine des bases (b > 1) en b = e, de valeur f(e) = e. -/

theorem enonce : (exp 1 / log (exp 1) = exp 1) ∧ (∀ b : ℝ, b > 1 → b / log b ≥ exp 1) := by
  constructor
  · -- f(e) = e / ln e = e / 1 = e
    rw [log_exp, div_one]
  · intro b hb
    have hb_pos : 0 < b := by linarith
    have hlogb_pos : 0 < log b := log_pos hb
    have hexp_pos : 0 < exp 1 := exp_pos 1
    -- inégalité clé : ln x ≤ x - 1 pour x > 0, appliquée à x = b / e
    have hx_pos : 0 < b / exp 1 := div_pos hb_pos hexp_pos
    have h_ineq : log (b / exp 1) ≤ b / exp 1 - 1 := log_le_sub_one_of_pos hx_pos
    have h_log_div : log (b / exp 1) = log b - 1 := by
      rw [log_div (ne_of_gt hb_pos) (ne_of_gt hexp_pos), log_exp]
    rw [h_log_div] at h_ineq
    -- d'où ln b ≤ b / e, puis e · ln b ≤ b
    have h_log_le : log b ≤ b / exp 1 := by linarith
    have h_mul : exp 1 * log b ≤ exp 1 * (b / exp 1) :=
      mul_le_mul_of_nonneg_left h_log_le (le_of_lt hexp_pos)
    have h_exp_mul : exp 1 * (b / exp 1) = b := by
      field_simp [exp_ne_zero]
    rw [h_exp_mul] at h_mul
    -- e · ln b ≤ b avec ln b > 0  ⟹  e ≤ b / ln b
    have hle : exp 1 ≤ b / log b := by
      have h1 : exp 1 = exp 1 * log b / log b := by field_simp [ne_of_gt hlogb_pos]
      rw [h1]
      exact div_le_div_of_le_of_pos h_mul hlogb_pos
    exact hle