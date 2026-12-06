import Mathlib

/-- A balanced ternary digit is -1, 0, or 1. -/
def isBTDigit (d : ℤ) : Prop := d = -1 ∨ d = 0 ∨ d = 1

/-- Every element of the list is a balanced ternary digit. -/
def allBTDigits : List ℤ → Prop
  | [] => True
  | d :: ds => isBTDigit d ∧ allBTDigits ds

/-- Evaluate a balanced ternary representation (little-endian: index 0 is units).
    evalBT [d₀, d₁, …, dₙ] = d₀ + d₁·3 + … + dₙ·3ⁿ -/
def evalBT : List ℤ → ℤ
  | [] => 0
  | d :: ds => d + 3 * evalBT ds

/-- The balanced ternary remainder: the unique r ∈ {-1, 0, 1} with w ≡ r (mod 3). -/
def btRem (w : ℤ) : ℤ :=
  let m := w % 3
  if m = 0 then 0 else if m = 1 then 1 else -1

lemma isBTDigit_btRem (w : ℤ) : isBTDigit (btRem w) := by
  unfold btRem isBTDigit
  have h : w % 3 = 0 ∨ w % 3 = 1 ∨ w % 3 = 2 := by
    have h₁ : 0 ≤ w % 3 := Int.emod_nonneg w (by norm_num)
    have h₂ : w % 3 < 3 := Int.emod_lt w (by norm_num)
    omega
  rcases h with (h | h | h) <;> simp [h]

lemma sub_btRem_dvd (w : ℤ) : (3 : ℤ) ∣ (w - btRem w) := by
  rw [Int.dvd_iff_emod_eq_zero]
  unfold btRem
  have h : w % 3 = 0 ∨ w % 3 = 1 ∨ w % 3 = 2 := by
    have h₁ : 0 ≤ w % 3 := Int.emod_nonneg w (by norm_num)
    have h₂ : w % 3 < 3 := Int.emod_lt w (by norm_num)
    omega
  rcases h with (h | h | h)
  · simp [h, Int.sub_emod]
  · simp [h, Int.sub_emod]
  · simp only [h, ↓reduceIte]
    have : (w - (-1)) % 3 = (w + 1) % 3 := by
      rw [show w - (-1) = w + 1 by ring]
    rw [this]
    have : (w + 1) % 3 = (w % 3 + 1 % 3) % 3 := by
      rw [Int.add_emod]
    rw [this, h]
    norm_num

/-- Helper: (Int.natAbs n : ℤ) = Int.abs n -/
lemma natAbs_eq_abs (n : ℤ) : (Int.natAbs n : ℤ) = Int.abs n := by
  cases n <;> simp [Int.natAbs, Int.abs]

/-- Triangle inequality for Int.natAbs -/
lemma natAbs_add_le (a b : ℤ) : Int.natAbs (a + b) ≤ Int.natAbs a + Int.natAbs b := by
  have h : ∀ n : ℤ, (Int.natAbs n : ℤ) = Int.abs n := natAbs_eq_abs
  have h₅ : (Int.natAbs (a + b) : ℤ) ≤ (Int.natAbs a : ℤ) + (Int.natAbs b : ℤ) := by
    calc (Int.natAbs (a + b) : ℤ)
        = Int.abs (a + b) := h (a + b)
      _ ≤ Int.abs a + Int.abs b := abs_add a b
      _ = (Int.natAbs a : ℤ) + (Int.natAbs b : ℤ) := by rw [← h a, ← h b]
  have h₆ : ↑(Int.natAbs (a + b)) ≤ ↑(Int.natAbs a) + ↑(Int.natAbs b) := h₅
  have h₇ : ↑(Int.natAbs a) + ↑(Int.natAbs b) = ↑(Int.natAbs a + Int.natAbs b) := by
    rw [Nat.cast_add]
  rw [h₇] at h₆
  exact Nat.cast_le.mp h₆

/-- Key lemma: if |w| ≤ (3^k - 1)/2, then w has a balanced ternary representation
    of length at most k. -/
theorem exists_bt_repr_of_bound (w : ℤ) (k : ℕ) (h : Int.natAbs w ≤ (3^k - 1) / 2) :
    ∃ digits : List ℤ, allBTDigits digits ∧ evalBT digits = w ∧ digits.length ≤ k := by
  induction k generalizing w with
  | zero =>
    simp at h
    have hw : w = 0 := by
      have : Int.natAbs w = 0 := by omega
      exact Int.natAbs_eq_zero.mp this
    refine ⟨[], by simp [allBTDigits], by simp [evalBT, hw], by simp⟩
  | succ k ih =>
    let r := btRem w
    let w' := (w - r) / 3
    have hdiv : (3 : ℤ) ∣ (w - r) := sub_btRem_dvd w
    have hw'_mul : 3 * w' = w - r := by
      have : w' * 3 = w - r := by
        have := Int.ediv_mul_cancel hdiv
        simpa [w', mul_comm] using this
      linarith
    have hBT : isBTDigit r := isBTDigit_btRem w
    have hr_abs : Int.natAbs r ≤ 1 := by
      rcases hBT with (hr | hr | hr) <;> simp [hr]

    -- Prove 3 * |w'| ≤ |w| + 1
    have h₃ : 3 * Int.natAbs w' ≤ Int.natAbs w + 1 := by
      have hₐ : Int.natAbs (3 * w') ≤ Int.natAbs w + Int.natAbs r := by
        calc Int.natAbs (3 * w')
            = Int.natAbs (w - r) := by rw [hw'_mul]
          _ = Int.natAbs (w + (-r)) := by congr 1; ring
          _ ≤ Int.natAbs w + Int.natAbs (-r) := natAbs_add_le w (-r)
          _ = Int.natAbs w + Int.natAbs r := by rw [Int.natAbs_neg]
      have hᵧ : Int.natAbs (3 * w') = 3 * Int.natAbs w' := by
        rw [Int.natAbs_mul]
        simp
      rw [hᵧ] at hₐ
      have : Int.natAbs w + Int.natAbs r ≤ Int.natAbs w + 1 :=
        Nat.add_le_add_left hr_abs (Int.natAbs w)
      linarith

    -- Prove |w'| ≤ (3^k - 1)/2
    have h' : Int.natAbs w' ≤ (3^k - 1) / 2 := by
      let N' := 2 * Int.natAbs w' + 1
      let N := 2 * Int.natAbs w + 1

      -- 3N' ≤ N + 4
      have hN' : 3 * N' ≤ N + 4 := by
        calc 3 * N'
            = 2 * (3 * Int.natAbs w') + 3 := by dsimp [N']; ring
          _ ≤ 2 * (Int.natAbs w + 1) + 3 :=
              Nat.add_le_add_right (Nat.mul_le_mul_left 2 h₃) 3
          _ = 2 * Int.natAbs w + 5 := by ring
          _ = N + 4 := by dsimp [N]; ring

      -- N ≤ 3^(k+1)
      have hN_bound : N ≤ 3^(k+1) := by
        dsimp [N]
        have h₂ : Int.natAbs w ≤ (3^(k+1) - 1) / 2 := h
        have h₃ : 2 * Int.natAbs w ≤ 3^(k+1) - 1 := by
          have h₄ : 2 * Int.natAbs w ≤ 2 * ((3^(k+1) - 1) / 2) :=
            Nat.mul_le_mul_left 2 h₂
          have h₅ : 2 * ((3^(k+1) - 1) / 2) = 3^(k+1) - 1 := by
            have h_dvd : 2 ∣ 3^(k+1) - 1 := by
              have : (3^(k+1) - 1) % 2 = 0 := by
                have : 3^(k+1) % 2 = 1 := by simp [Nat.pow_mod]
                omega
              exact Nat.dvd_of_mod_eq_zero this
            rw [mul_comm]
            exact Nat.div_mul_cancel h_dvd
          omega
        omega

      -- 3 * N' ≤ 3 * 3^k + 4
      have h_bound : 3 * N' ≤ 3 * 3^k + 4 := by
        calc 3 * N' ≤ N + 4 := hN'
          _ ≤ 3^(k+1) + 4 := Nat.add_le_add_right hN_bound 4
          _ = 3 * 3^k + 4 := by rw [Nat.pow_succ, mul_comm]

      -- N' ≤ 3^k + 1
      have hN'_le : N' ≤ 3^k + 1 := by omega

      -- N' is odd, 3^k + 1 is even, so N' ≤ 3^k
      have hN'_odd : N' % 2 = 1 := by dsimp [N']; omega
      have h_even : (3^k + 1) % 2 = 0 := by
        have : 3^k % 2 = 1 := by simp [Nat.pow_mod]
        omega
      have hN'_final : N' ≤ 3^k := by
        by_contra hc
        have : N' ≥ 3^k + 1 := by omega
        have : N' = 3^k + 1 := by omega
        have : N' % 2 = (3^k + 1) % 2 := by rw [this]
        omega

      -- Conclude |w'| ≤ (3^k - 1) / 2
      have h_le : 2 * Int.natAbs w' + 1 ≤ 3^k := by
        dsimp [N'] at hN'_final
        exact hN'_final
      have h_pow_pos : 3^k ≥ 1 := Nat.one_le_pow 3 k (by norm_num)
      have h_sub : 2 * Int.natAbs w' ≤ 3^k - 1 := by omega
      have h_div : Int.natAbs w' ≤ (3^k - 1) / 2 := by
        have h_mul : Int.natAbs w' * 2 ≤ 3^k - 1 := by
          rw [mul_comm]
          exact h_sub
        have h_iff : Int.natAbs w' ≤ (3^k - 1) / 2 ↔ Int.natAbs w' * 2 ≤ 3^k - 1 := by
          rw [Nat.le_div_iff_mul_le (by norm_num)]
        exact h_iff.mp h_mul
      exact h_div

    obtain ⟨digits', hBTs', hval', hlen'⟩ := ih w' h'
    refine ⟨r :: digits', ?_, ?_, ?_⟩
    · simp [allBTDigits, hBT, hBTs']
    · simp [evalBT, hval']
      linarith [hw'_mul]
    · simp only [List.length_cons]
      omega

/-- Lemma 9.1 (Balanced ternary decomposition of a weight):
    Every integer w can be represented in balanced ternary with at most
    ⌊log₃(2|w| + 1)⌋ + 1 ternary digits. -/
theorem enonce : ∀ w : ℤ, ∃ digits : List ℤ,
    allBTDigits digits ∧ evalBT digits = w ∧
    digits.length ≤ Nat.log 3 (2 * Int.natAbs w + 1) + 1 := by
  intro w
  let n := 2 * Int.natAbs w + 1
  let k := Nat.log 3 n + 1
  have hk : Int.natAbs w ≤ (3^k - 1) / 2 := by
    have h_lt : n < 3^k := by
      simpa [k] using Nat.lt_pow_succ_log_self (by norm_num : 1 < 3) n
    have h₁ : n ≤ 3^k - 1 := by
      have : 3^k ≥ 1 := Nat.one_le_pow 3 k (by norm_num)
      omega
    have h₂ : 2 * Int.natAbs w + 1 ≤ 3^k - 1 := by
      simpa [n] using h₁
    have hk1 : k ≥ 1 := by simp [k]; omega
    have h3k : 3^k ≥ 3 := by
      have : k = (k - 1) + 1 := by omega
      rw [this, Nat.pow_succ]
      have : 3^(k-1) ≥ 1 := Nat.one_le_pow 3 (k-1) (by norm_num)
      have : 3^(k-1) * 3 ≥ 1 * 3 := Nat.mul_le_mul_right 3 this
      simpa using this
    have h₃ : 2 * Int.natAbs w ≤ 3^k - 2 := by omega
    have h₄ : Int.natAbs w ≤ (3^k - 2) / 2 := by
      have h_iff : Int.natAbs w ≤ (3^k - 2) / 2 ↔ Int.natAbs w * 2 ≤ 3^k - 2 := by
        rw [Nat.le_div_iff_mul_le (by norm_num)]
      have h_mul : Int.natAbs w * 2 ≤ 3^k - 2 := by
        rw [mul_comm]
        exact h₃
      exact h_iff.mp h_mul
    have h₅ : (3^k - 2) / 2 ≤ (3^k - 1) / 2 := by
      apply Nat.div_le_div_right
      omega
    omega
  obtain ⟨digits, hBT, hval, hlen⟩ := exists_bt_repr_of_bound w k hk
  exact ⟨digits, hBT, hval, by simpa [k, n] using hlen⟩