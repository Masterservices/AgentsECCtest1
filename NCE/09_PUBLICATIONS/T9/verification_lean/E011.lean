import Mathlib

open Filter Topology

noncomputable section

/-- Les rationnels dyadiques de [0,1) : rationnels de la forme k/2^n avec 0 ≤ k/2^n < 1. -/
def dyadiques_01 : Set ℝ := {x | 0 ≤ x ∧ x < 1 ∧ ∃ (k n : ℕ), x = (k : ℝ) / (2 ^ n)}

theorem enonce : ¬ ∃ (f : ℝ → ℝ), Continuous f ∧ ∀ x ∈ dyadiques_01, f x = ⌊2 * x⌋ := by
  rintro ⟨f, hf_cont, hf_eq⟩

  let x : ℕ → ℝ := fun n => 1 / 2 - 1 / (2 ^ (n + 2) : ℝ)
  let y : ℕ → ℝ := fun n => 1 / 2 + 1 / (2 ^ (n + 2) : ℝ)

  have hx_mem : ∀ n, x n ∈ dyadiques_01 := by
    intro n
    dsimp only [dyadiques_01]
    refine ⟨?_, ?_, ?_⟩
    · have h : (1 : ℝ) / (2 ^ (n + 2) : ℝ) ≤ 1 / 2 := by
        rw [one_div_le_one_div (by positivity) (by positivity)]
        exact_mod_cast calc
          (2 : ℕ) = 2 ^ 1 := by norm_num
          _ ≤ 2 ^ (n + 2) := Nat.pow_le_pow_right (by norm_num) (by omega)
      change 1 / 2 - 1 / (2 ^ (n + 2) : ℝ) ≥ 0
      linarith
    · change 1 / 2 - 1 / (2 ^ (n + 2) : ℝ) < 1
      have h : (0 : ℝ) < 1 / (2 ^ (n + 2) : ℝ) := by positivity
      linarith
    · use 2 ^ (n + 1) - 1, n + 2
      have h1 : (1 : ℝ) / 2 = (2 ^ (n + 1) : ℝ) / (2 ^ (n + 2) : ℝ) := by
        field_simp
        rw [show (n + 2 : ℕ) = (n + 1) + 1 by omega, pow_succ]
        <;> ring
      change 1 / 2 - 1 / (2 ^ (n + 2) : ℝ) = _
      rw [h1, ← sub_div]
      have hsub : 1 ≤ (2 : ℕ) ^ (n + 1) := Nat.one_le_pow _ _ (by norm_num)
      simp [Nat.cast_sub hsub]

  have hy_mem : ∀ n, y n ∈ dyadiques_01 := by
    intro n
    dsimp only [dyadiques_01]
    refine ⟨?_, ?_, ?_⟩
    · positivity
    · change 1 / 2 + 1 / (2 ^ (n + 2) : ℝ) < 1
      have h1 : (1 : ℝ) / 2 = (2 ^ (n + 1) : ℝ) / (2 ^ (n + 2) : ℝ) := by
        field_simp
        rw [show (n + 2 : ℕ) = (n + 1) + 1 by omega, pow_succ]
        <;> ring
      have hlt : (2 ^ (n + 1) + 1 : ℝ) < (2 ^ (n + 2) : ℝ) := by
        norm_cast
        have h2 : (2 : ℕ) ^ (n + 2) = 2 ^ (n + 1) + 2 ^ (n + 1) := by
          rw [show (n + 2 : ℕ) = (n + 1) + 1 by omega, pow_succ]
          ring
        rw [h2]
        have : (1 : ℕ) < 2 ^ (n + 1) := by
          calc
            (1 : ℕ) < 2 ^ 1 := by norm_num
            _ ≤ 2 ^ (n + 1) := Nat.pow_le_pow_right (by norm_num) (by omega)
        omega
      rw [h1, ← add_div]
      rw [div_lt_iff (by positivity)]
      simp [one_mul]
      exact hlt
    · use 2 ^ (n + 1) + 1, n + 2
      have h1 : (1 : ℝ) / 2 = (2 ^ (n + 1) : ℝ) / (2 ^ (n + 2) : ℝ) := by
        field_simp
        rw [show (n + 2 : ℕ) = (n + 1) + 1 by omega, pow_succ]
        <;> ring
      change 1 / 2 + 1 / (2 ^ (n + 2) : ℝ) = _
      rw [h1, ← add_div]
      simp [Nat.cast_add]

  have hx_floor : ∀ n, ⌊2 * x n⌋ = 0 := by
    intro n
    have h : 2 * x n = 1 - 1 / (2 ^ (n + 1) : ℝ) := by
      dsimp only [x]
      calc
        2 * (1 / 2 - 1 / (2 ^ (n + 2) : ℝ))
          = 2 * (1 / 2) - 2 * (1 / (2 ^ (n + 2) : ℝ)) := by ring
        _ = 1 - 2 / (2 ^ (n + 2) : ℝ) := by
          congr 1
          · norm_num
          · field_simp
        _ = 1 - 1 / (2 ^ (n + 1) : ℝ) := by
          congr 1
          rw [show (n + 2 : ℕ) = 1 + (n + 1) by omega]
          rw [pow_add, pow_one]
          field_simp
    rw [h]
    rw [Int.floor_eq_iff]
    constructor <;> norm_num
    · have h_le : (1 : ℝ) / (2 ^ (n + 1) : ℝ) ≤ 1 := by
        rw [one_div_le_one (by positivity)]
        exact_mod_cast Nat.one_le_pow _ _ (by norm_num)
      linarith
    · have : (0 : ℝ) < 1 / (2 ^ (n + 1) : ℝ) := by positivity
      linarith

  have hy_floor : ∀ n, ⌊2 * y n⌋ = 1 := by
    intro n
    have h : 2 * y n = 1 + 1 / (2 ^ (n + 1) : ℝ) := by
      dsimp only [y]
      calc
        2 * (1 / 2 + 1 / (2 ^ (n + 2) : ℝ))
          = 2 * (1 / 2) + 2 * (1 / (2 ^ (n + 2) : ℝ)) := by ring
        _ = 1 + 2 / (2 ^ (n + 2) : ℝ) := by
          congr 1
          · norm_num
          · field_simp
        _ = 1 + 1 / (2 ^ (n + 1) : ℝ) := by
          congr 1
          rw [show (n + 2 : ℕ) = 1 + (n + 1) by omega]
          rw [pow_add, pow_one]
          field_simp
    rw [h]
    rw [Int.floor_eq_iff]
    constructor <;> norm_num
    · have : (0 : ℝ) ≤ 1 / (2 ^ (n + 1) : ℝ) := by positivity
      linarith
    · have : (1 : ℝ) / (2 ^ (n + 1) : ℝ) < 1 := by
        rw [one_div_lt_one (by positivity)]
        exact_mod_cast Nat.lt_pow_self (by norm_num)
      linarith

  have h_half : (1 / 2 : ℝ) ∈ dyadiques_01 := by
    refine ⟨?_, ?_, ?_⟩
    · norm_num
    · norm_num
    · use 1, 1
      norm_num

  have hf_half : f (1 / 2) = 1 := by
    have h := hf_eq (1 / 2) h_half
    rw [h]
    norm_num

  have hfx : ∀ n, f (x n) = 0 := by
    intro n
    have h := hf_eq (x n) (hx_mem n)
    rw [h, hx_floor n]
    norm_cast

  have hfy : ∀ n, f (y n) = 1 := by
    intro n
    have h := hf_eq (y n) (hy_mem n)
    rw [h, hy_floor n]
    norm_cast

  have h_inv_pow_lim : Tendsto (fun n : ℕ => (1 : ℝ) / (2 ^ (n + 2) : ℝ)) atTop (𝓝 0) := by
    have h : Tendsto (fun n : ℕ => (1 / 2 : ℝ) ^ n) atTop (𝓝 0) :=
      tendsto_pow_atTop_nhds_zero_of_lt_one (by norm_num) (by norm_num)
    have h2 : Tendsto (fun n : ℕ => n + 2) atTop atTop :=
      tendsto_add_atTop_nat 2
    have h3 : Tendsto (fun n : ℕ => (1 / 2 : ℝ) ^ (n + 2)) atTop (𝓝 0) :=
      h.comp h2
    have h4 : (fun n : ℕ => (1 : ℝ) / (2 ^ (n + 2) : ℝ)) = (fun n : ℕ => (1 / 2 : ℝ) ^ (n + 2)) := by
      ext n
      symm
      rw [div_pow]
      norm_num
    rw [h4]
    exact h3

  have hx_lim : Tendsto x atTop (𝓝 (1 / 2)) := by
    dsimp only [x]
    have h : Tendsto (fun n : ℕ => (1 : ℝ) / 2 - 1 / (2 ^ (n + 2) : ℝ)) atTop (𝓝 (1 / 2 - 0)) :=
      Tendsto.sub tendsto_const_nhds h_inv_pow_lim
    have : (1 / 2 - 0 : ℝ) = 1 / 2 := by norm_num
    rw [this] at h
    exact h

  have hy_lim : Tendsto y atTop (𝓝 (1 / 2)) := by
    dsimp only [y]
    have h : Tendsto (fun n : ℕ => (1 : ℝ) / 2 + 1 / (2 ^ (n + 2) : ℝ)) atTop (𝓝 (1 / 2 + 0)) :=
      Tendsto.add tendsto_const_nhds h_inv_pow_lim
    have : (1 / 2 + 0 : ℝ) = 1 / 2 := by norm_num
    rw [this] at h
    exact h

  have hf_cont_half : ContinuousAt f (1 / 2) := hf_cont.continuousAt

  have hfx_lim : Tendsto (f ∘ x) atTop (𝓝 (f (1 / 2))) :=
    hf_cont_half.tendsto.comp hx_lim

  have hfy_lim : Tendsto (f ∘ y) atTop (𝓝 (f (1 / 2))) :=
    hf_cont_half.tendsto.comp hy_lim

  have hfx_const : Tendsto (f ∘ x) atTop (𝓝 0) := by
    have h : f ∘ x = (fun _ => (0 : ℝ)) := by
      ext n
      exact hfx n
    rw [h]
    exact tendsto_const_nhds

  have hfy_const : Tendsto (f ∘ y) atTop (𝓝 1) := by
    have h : f ∘ y = (fun _ => (1 : ℝ)) := by
      ext n
      exact hfy n
    rw [h]
    exact tendsto_const_nhds

  have h0 : f (1 / 2) = 0 :=
    tendsto_nhds_unique hfx_lim hfx_const

  have h1 : f (1 / 2) = 1 :=
    tendsto_nhds_unique hfy_lim hfy_const

  linarith