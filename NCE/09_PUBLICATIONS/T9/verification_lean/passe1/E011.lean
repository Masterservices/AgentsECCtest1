import Mathlib

open Filter Topology

noncomputable section

/-- Les rationnels dyadiques de [0,1) : rationnels de la forme k/2^n avec 0 ≤ k/2^n < 1. -/
def dyadiques_01 : Set ℝ := {x | 0 ≤ x ∧ x < 1 ∧ ∃ (k n : ℕ), x = (k : ℝ) / (2 ^ n)}

theorem enonce : ¬ ∃ (f : ℝ → ℝ), Continuous f ∧ ∀ x ∈ dyadiques_01, f x = ⌊2 * x⌋ := by
  rintro ⟨f, hf_cont, hf_eq⟩

  -- Suites : x_n = 1/2 - 1/2^{n+2} ↗ 1/2, y_n = 1/2 + 1/2^{n+2} ↘ 1/2
  let x : ℕ → ℝ := fun n => 1 / 2 - 1 / (2 ^ (n + 2) : ℝ)
  let y : ℕ → ℝ := fun n => 1 / 2 + 1 / (2 ^ (n + 2) : ℝ)

  -- x_n ∈ dyadiques_01
  have hx_mem : ∀ n, x n ∈ dyadiques_01 := by
    intro n
    dsimp only [x, dyadiques_01]
    refine' ⟨_, _, _⟩
    · -- 0 ≤ x_n
      have h : (1 : ℝ) / 2 ≥ 1 / (2 ^ (n + 2) : ℝ) := by
        apply div_le_div_of_le_of_pos (by norm_num)
        · norm_num
        · exact_mod_cast Nat.pow_pos (by norm_num)
        · exact_mod_cast (Nat.pow_le_pow_right (by norm_num) (by omega : 2 ≤ n + 2))
      linarith
    · -- x_n < 1
      have h : (0 : ℝ) < 1 / (2 ^ (n + 2) : ℝ) := by positivity
      linarith
    · -- ∃ k n, x_n = k / 2^n
      use 2 ^ (n + 1) - 1, n + 2
      have h1 : (1 : ℝ) / 2 = (2 ^ (n + 1) : ℝ) / (2 ^ (n + 2) : ℝ) := by
        field_simp
        rw [← pow_succ]
        ring
      rw [h1, ← sub_div]
      simp [Nat.cast_sub (Nat.one_le_pow _ _ (by norm_num))]

  -- y_n ∈ dyadiques_01
  have hy_mem : ∀ n, y n ∈ dyadiques_01 := by
    intro n
    dsimp only [y, dyadiques_01]
    refine' ⟨_, _, _⟩
    · -- 0 ≤ y_n
      positivity
    · -- y_n < 1
      have h1 : (1 : ℝ) / 2 = (2 ^ (n + 1) : ℝ) / (2 ^ (n + 2) : ℝ) := by
        field_simp
        rw [← pow_succ]
        ring
      have hlt : (2 ^ (n + 1) : ℕ) + 1 < 2 ^ (n + 2) := by
        have h1 : (1 : ℕ) < 2 ^ (n + 1) := by
          calc
            (1 : ℕ) < 2 ^ 1 := by norm_num
            _ ≤ 2 ^ (n + 1) := Nat.pow_le_pow_right (by norm_num) (by omega)
        have h2 : 2 ^ (n + 2) = 2 ^ (n + 1) + 2 ^ (n + 1) := by
          rw [← pow_succ, pow_succ]
          ring
        rw [h2]
        omega
      rw [h1, ← add_div]
      apply div_lt_one (by positivity)
      exact_mod_cast hlt
    · -- ∃ k n, y_n = k / 2^n
      use 2 ^ (n + 1) + 1, n + 2
      have h1 : (1 : ℝ) / 2 = (2 ^ (n + 1) : ℝ) / (2 ^ (n + 2) : ℝ) := by
        field_simp
        rw [← pow_succ]
        ring
      rw [h1, ← add_div]
      simp [Nat.cast_add]

  -- ⌊2 * x_n⌋ = 0
  have hx_floor : ∀ n, ⌊2 * x n⌋ = 0 := by
    intro n
    have h : 2 * x n = 1 - 1 / (2 ^ (n + 1) : ℝ) := by
      dsimp only [x]
      ring
      field_simp
      rw [← pow_succ]
      ring
    rw [h]
    rw [Int.floor_eq_iff]
    refine' ⟨_, _⟩
    · -- (0 : ℝ) ≤ 1 - 1 / 2^(n+1)
      have hle : (1 : ℝ) ≤ 2 ^ (n + 1) := by
        exact_mod_cast Nat.one_le_pow _ _ (by norm_num)
      have hdiv : (1 : ℝ) / (2 ^ (n + 1) : ℝ) ≤ 1 := by
        exact div_le_one_of_le hle (by positivity)
      linarith
    · -- 1 - 1 / 2^(n+1) < (0 : ℝ) + 1
      have hpos : (0 : ℝ) < 1 / (2 ^ (n + 1) : ℝ) := by positivity
      linarith

  -- ⌊2 * y_n⌋ = 1
  have hy_floor : ∀ n, ⌊2 * y n⌋ = 1 := by
    intro n
    have h : 2 * y n = 1 + 1 / (2 ^ (n + 1) : ℝ) := by
      dsimp only [y]
      ring
      field_simp
      rw [← pow_succ]
      ring
    rw [h]
    rw [Int.floor_eq_iff]
    refine' ⟨_, _⟩
    · -- (1 : ℝ) ≤ 1 + 1 / 2^(n+1)
      positivity
    · -- 1 + 1 / 2^(n+1) < (1 : ℝ) + 1
      have hlt : (1 : ℝ) < 2 ^ (n + 1) := by
        have h1n : (1 : ℕ) < 2 ^ (n + 1) := by
          calc
            (1 : ℕ) < 2 ^ 1 := by norm_num
            _ ≤ 2 ^ (n + 1) := Nat.pow_le_pow_right (by norm_num) (by omega)
        exact_mod_cast h1n
      have hdiv : (1 : ℝ) / (2 ^ (n + 1) : ℝ) < 1 := by
        exact (div_lt_one (by positivity)).mpr hlt
      linarith

  -- 1/2^{n+2} → 0
  have h_inv : Tendsto (fun n : ℕ => (1 : ℝ) / (2 ^ (n + 2) : ℝ)) atTop (𝓝 0) := by
    have h_pow : Tendsto (fun n : ℕ => (2 : ℝ) ^ (n + 2)) atTop atTop :=
      (tendsto_pow_atTop_atTop_of_one_lt (by norm_num)).comp (tendsto_add_atTop_nat 2)
    have h : Tendsto (fun n : ℕ => ((2 : ℝ) ^ (n + 2))⁻¹) atTop (𝓝 0) :=
      tendsto_inv_atTop_zero.comp h_pow
    have heq : (fun n : ℕ => (1 : ℝ) / (2 ^ (n + 2) : ℝ)) = fun n : ℕ => ((2 : ℝ) ^ (n + 2))⁻¹ := by
      funext n
      simp
    rw [heq]
    exact h

  -- x_n → 1/2 et y_n → 1/2
  have hx_lim : Tendsto x atTop (𝓝 (1 / 2 : ℝ)) := by
    dsimp only [x]
    exact tendsto_const_nhds.sub h_inv
  have hy_lim : Tendsto y atTop (𝓝 (1 / 2 : ℝ)) := by
    dsimp only [y]
    exact tendsto_const_nhds.add h_inv

  -- f est continue en 1/2 : f ∘ x → f(1/2) et f ∘ y → f(1/2)
  have hf_at : Tendsto f (𝓝 (1 / 2 : ℝ)) (𝓝 (f (1 / 2))) := hf_cont.continuousAt
  have hfx : Tendsto (f ∘ x) atTop (𝓝 (f (1 / 2))) := hf_at.comp hx_lim
  have hfy : Tendsto (f ∘ y) atTop (𝓝 (f (1 / 2))) := hf_at.comp hy_lim

  -- f(x_n) = 0 et f(y_n) = 1 (pour tout n)
  have hfx_ev : (fun n => f (x n)) =ᶠ[atTop] fun _ => (0 : ℝ) := by
    filter_upwards [eventually_ge_atTop 0] with n _
    rw [hf_eq (x n) (hx_mem n), hx_floor n]
    simp
  have hfy_ev : (fun n => f (y n)) =ᶠ[atTop] fun _ => (1 : ℝ) := by
    filter_upwards [eventually_ge_atTop 0] with n _
    rw [hf_eq (y n) (hy_mem n), hy_floor n]
    simp

  have hfx_zero : Tendsto (fun n => f (x n)) atTop (𝓝 (0 : ℝ)) :=
    hfx_ev.congr' tendsto_const_nhds
  have hfy_one : Tendsto (fun n => f (y n)) atTop (𝓝 (1 : ℝ)) :=
    hfy_ev.congr' tendsto_const_nhds

  -- f(1/2) = 0 et f(1/2) = 1 : contradiction
  have h0 : f (1 / 2) = 0 := tendsto_nhds_unique hfx hfx_zero
  have h1 : f (1 / 2) = (1 : ℝ) := tendsto_nhds_unique hfy hfy_one
  linarith