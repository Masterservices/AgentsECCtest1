import Mathlib

open Real

noncomputable section

/-- Fonction de coût asymptotique (à constante multiplicative près) pour la base b.
    f(b) = b / ln(b), facteur dominant dans C(b, N) = b · ⌈log_b N⌉ quand N → ∞. -/
def f (b : ℝ) : ℝ := b / log b

/-- Lemme auxiliaire : log(x^n) = n · log(x) pour x > 0. -/
lemma my_log_pow (x : ℝ) (hx : 0 < x) (n : ℕ) : log (x ^ n) = (n : ℝ) * log x := by
  induction n with
  | zero => simp
  | succ n ih =>
    rw [pow_succ, Real.log_mul (ne_of_gt hx) (ne_of_gt (pow_pos hx n)), ih]
    simp [Nat.cast_add, Nat.cast_one, add_mul, one_mul]

/-- Lemme auxiliaire : n³ ≤ 3ⁿ pour tout entier n ≥ 3. -/
lemma pow3_le_pow3_self (n : ℕ) (hn : 3 ≤ n) : n ^ 3 ≤ 3 ^ n := by
  induction' hn with k hk IH
  · norm_num
  · have h_aux : (k + 1) ^ 3 ≤ 3 * k ^ 3 := by
      obtain ⟨m, rfl⟩ := Nat.exists_eq_add_of_le hk
      have h_int : ((m + 4) : ℤ) ^ 3 ≤ 3 * ((m + 3) : ℤ) ^ 3 := by
        ring_nf
        have hm : (0 : ℤ) ≤ m := by omega
        nlinarith [sq_nonneg m, mul_nonneg hm (sq_nonneg m)]
      exact_mod_cast h_int
    calc
      (k + 1) ^ 3 ≤ 3 * k ^ 3 := h_aux
      _ ≤ 3 * 3 ^ k := by exact Nat.mul_le_mul_left 3 IH
      _ = 3 ^ (k + 1) := by rw [pow_succ]

/-- Théorème 5.1 (Économie de radix) :
    La base 3 est optimale parmi les bases entières ≥ 2 dans le modèle C(b,N) = b·⌈log_b N⌉,
    et offre un gain asymptotique d'environ 5,36 % par rapport à la base 2. -/
theorem enonce :
  (∀ (n : ℕ), n ≥ 2 → f 3 ≤ f (n : ℝ)) ∧
  ((536 : ℚ) / 10000 : ℝ) ≤ 1 - f 3 / f 2 ∧ 1 - f 3 / f 2 ≤ (537 : ℚ) / 10000 := by
  constructor
  · -- Partie 1 : optimalité de la base 3 parmi les entiers ≥ 2
    intro n hn
    have : n = 2 ∨ 3 ≤ n := by omega
    rcases this with (rfl | h3)
    · -- Cas n = 2 : f(3) ≤ f(2) ⟺ 3·ln 2 ≤ 2·ln 3 ⟺ ln 8 ≤ ln 9 ⟺ 8 ≤ 9
      have hlog2 : (0 : ℝ) < log 2 := log_pos (by norm_num)
      have hlog3 : (0 : ℝ) < log 3 := log_pos (by norm_num)
      rw [f, f, div_le_div_iff (by positivity) (by positivity)]
      have h8 : (3 : ℝ) * log 2 = log 8 := by
        have h := my_log_pow (2 : ℝ) (by norm_num) 3
        norm_num at h
        exact h.symm
      have h9 : (2 : ℝ) * log 3 = log 9 := by
        have h := my_log_pow (3 : ℝ) (by norm_num) 2
        norm_num at h
        exact h.symm
      rw [h8, h9]
      exact log_le_log (by norm_num) (by norm_num)
    · -- Cas n ≥ 3 : f(3) ≤ f(n) ⟺ 3·ln n ≤ n·ln 3 ⟺ n³ ≤ 3ⁿ
      have hlogn : (0 : ℝ) < log (n : ℝ) := log_pos (by
        exact_mod_cast Nat.succ_le_of_lt (Nat.lt_of_lt_of_le (by norm_num : 1 < 3) h3))
      have h_pow : (n : ℕ) ^ 3 ≤ 3 ^ n := pow3_le_pow3_self n h3
      have h_pow_real : (n : ℝ) ^ 3 ≤ (3 : ℝ) ^ n := by norm_cast
      have h_log_pow : log ((n : ℝ) ^ 3) ≤ log ((3 : ℝ) ^ n) := by
        exact log_le_log (by positivity) h_pow_real
      have h_log_n3 : log ((n : ℝ) ^ 3) = (3 : ℝ) * log (n : ℝ) := by
        rw [my_log_pow (n : ℝ) (by positivity) 3]
        <;> norm_num
      have h_log_3n : log ((3 : ℝ) ^ n) = (n : ℝ) * log 3 := by
        rw [my_log_pow (3 : ℝ) (by norm_num) n]
        <;> norm_num
      rw [h_log_n3, h_log_3n] at h_log_pow
      rw [f, f, div_le_div_iff (by positivity) (by positivity)]
      exact h_log_pow
  · -- Partie 2 : gain asymptotique 1 - f(3)/f(2) ≈ 5,36 %
    constructor
    · -- Borne inférieure : 0,0536 ≤ 1 - f(3)/f(2)
      -- Équivaut à f(3)/f(2) ≤ 9464/10000, i.e. 2^30000 ≤ 3^18928
      have hpos2 : (0 : ℝ) < log 2 := log_pos (by norm_num)
      have hpos3 : (0 : ℝ) < log 3 := log_pos (by norm_num)
      have h_nat : (2 : ℕ) ^ 30000 ≤ (3 : ℕ) ^ 18928 := by norm_num
      have h_real : (2 : ℝ) ^ 30000 ≤ (3 : ℝ) ^ 18928 := by norm_cast
      have h_log : log ((2 : ℝ) ^ 30000) ≤ log ((3 : ℝ) ^ 18928) := by
        exact log_le_log (by positivity) h_real
      have h2 : log ((2 : ℝ) ^ 30000) = (30000 : ℝ) * log 2 := by
        rw [my_log_pow (2 : ℝ) hpos2 30000]; norm_num
      have h3 : log ((3 : ℝ) ^ 18928) = (18928 : ℝ) * log 3 := by
        rw [my_log_pow (3 : ℝ) hpos3 18928]; norm_num
      rw [h2, h3] at h_log
      have hf : f 3 / f 2 = (3 * log 2) / (2 * log 3) := by
        unfold f; field_simp; ring
      rw [hf]
      have h_div : (3 * log 2) / (2 * log 3) ≤ (9464 : ℝ) / 10000 := by
        rw [div_le_div_iff (by positivity) (by positivity)]
        ring_nf at h_log ⊢
        exact h_log
      have : (1 : ℝ) - (9464 : ℝ) / 10000 = (536 : ℝ) / 10000 := by norm_num
      linarith
    · -- Borne supérieure : 1 - f(3)/f(2) ≤ 0,0537
      -- Équivaut à f(3)/f(2) ≥ 9463/10000, i.e. 3^18926 ≤ 2^30000
      have hpos2 : (0 : ℝ) < log 2 := log_pos (by norm_num)
      have hpos3 : (0 : ℝ) < log 3 := log_pos (by norm_num)
      have h_nat : (3 : ℕ) ^ 18926 ≤ (2 : ℕ) ^ 30000 := by norm_num
      have h_real : (3 : ℝ) ^ 18926 ≤ (2 : ℝ) ^ 30000 := by norm_cast
      have h_log : log ((3 : ℝ) ^ 18926) ≤ log ((2 : ℝ) ^ 30000) := by
        exact log_le_log (by positivity) h_real
      have h3 : log ((3 : ℝ) ^ 18926) = (18926 : ℝ) * log 3 := by
        rw [my_log_pow (3 : ℝ) hpos3 18926]; norm_num
      have h2 : log ((2 : ℝ) ^ 30000) = (30000 : ℝ) * log 2 := by
        rw [my_log_pow (2 : ℝ) hpos2 30000]; norm_num
      rw [h3, h2] at h_log
      have hf : f 3 / f 2 = (3 * log 2) / (2 * log 3) := by
        unfold f; field_simp; ring
      rw [hf]
      have h_div : (9463 : ℝ) / 10000 ≤ (3 * log 2) / (2 * log 3) := by
        rw [div_le_div_iff (by positivity) (by positivity)]
        ring_nf at h_log ⊢
        exact h_log
      have : (1 : ℝ) - (9463 : ℝ) / 10000 = (537 : ℝ) / 10000 := by norm_num
      linarith

end