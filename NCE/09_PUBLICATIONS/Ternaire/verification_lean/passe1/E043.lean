import Mathlib

open Filter Topology Real

noncomputable section

/-- `R b N` est la ressource de radix en base `b` pour un espace de `N` états :
    coût = (nombre de niveaux par chiffre) × (nombre de chiffres) = b · ⌈log_b N⌉. -/
def R (b N : ℕ) : ℝ := (b : ℝ) * ↑⌈logb (b : ℝ) (N : ℝ)⌉

/-- Théorème 5.2 : lim_{N→∞} R₃(N)/R₂(N) = 3 ln 2 / (2 ln 3). -/
theorem enonce :
    Tendsto (fun N : ℕ => R 3 N / R 2 N) atTop (𝓝 ((3 * log 2) / (2 * log 3))) := by
  let C := (3 * log 2) / (2 * log 3)

  -- Lemme 1 : ⌈x⌉ / x → 1 quand x → +∞
  have h_ceil : Tendsto (fun x : ℝ => (⌈x⌉ : ℝ) / x) atTop (𝓝 1) := by
    have h_low : ∀ᶠ x : ℝ in atTop, 1 ≤ (⌈x⌉ : ℝ) / x := by
      filter_upwards [Ici_mem_atTop (1 : ℝ)] with x hx
      have hx_pos : 0 < x := lt_of_lt_of_le zero_lt_one hx
      have h_num : (1 : ℝ) ≤ ⌈x⌉ := by
        have : (x : ℝ) ≤ ⌈x⌉ := Int.le_ceil x
        linarith
      rw [le_div_iff hx_pos, one_mul]
      exact h_num
    have h_up : ∀ᶠ x : ℝ in atTop, (⌈x⌉ : ℝ) / x ≤ 1 + 1 / x := by
      filter_upwards [Ici_mem_atTop (1 : ℝ)] with x hx
      have hx_pos : 0 < x := lt_of_lt_of_le zero_lt_one hx
      have hx_ne : x ≠ 0 := hx_pos.ne'
      have h_ceil_bound : (⌈x⌉ : ℝ) < x + 1 := Int.ceil_lt_add_one x
      have h_ceil_le : (⌈x⌉ : ℝ) ≤ x + 1 := h_ceil_bound.le
      rw [div_le_iff hx_pos]
      calc
        (⌈x⌉ : ℝ) ≤ x + 1 := h_ceil_le
        _ = (1 + 1 / x) * x := by
          field_simp [hx_ne]
          ring
    have h_mid : Tendsto (fun x : ℝ => 1 + 1 / x) atTop (𝓝 1) := by
      have h1 : Tendsto (fun x : ℝ => (1 : ℝ)) atTop (𝓝 1) := tendsto_const_nhds
      have h2 : Tendsto (fun x : ℝ => 1 / x) atTop (𝓝 0) := tendsto_inv_atTop_zero
      have h3 : Tendsto (fun x : ℝ => 1 + 1 / x) atTop (𝓝 (1 + 0)) := Tendsto.add h1 h2
      simpa using h3
    exact tendsto_of_tendsto_of_tendsto_of_le_of_le' tendsto_const_nhds h_mid h_low h_up

  -- Lemme 2 : log_b N → +∞ pour b ≥ 2
  have h_logb_atTop (b : ℕ) (hb : 1 < b) :
      Tendsto (fun N : ℕ => logb (b : ℝ) (N : ℝ)) atTop atTop := by
    have hb_gt_one : (1 : ℝ) < (b : ℝ) := by exact_mod_cast hb
    have h_log_pos : 0 < log (b : ℝ) := log_pos hb_gt_one
    have h_inv_pos : 0 < 1 / log (b : ℝ) := one_div_pos.mpr h_log_pos
    have h_eq : (fun N : ℕ => logb (b : ℝ) (N : ℝ)) =
        (fun N : ℕ => (1 / log (b : ℝ)) * log (N : ℝ)) := by
      funext N
      rw [logb, div_eq_mul_inv, mul_comm]
      <;> simp [h_log_pos.ne']
    rw [h_eq]
    exact (tendsto_log_atTop.comp tendsto_natCast_atTop_atTop).const_mul_atTop h_inv_pos

  -- Lemme 3 : ⌈log_b N⌉ / log_b N → 1 pour b ≥ 2
  have h_ceil_logb (b : ℕ) (hb : 1 < b) :
      Tendsto (fun N : ℕ => (⌈logb (b : ℝ) (N : ℝ)⌉ : ℝ) / logb (b : ℝ) (N : ℝ))
          atTop (𝓝 1) :=
    h_ceil.comp (h_logb_atTop b hb)

  -- Lemme 4 : R b N / (b · log_b N) → 1 pour b ≥ 2
  have h_R_ratio (b : ℕ) (hb : 1 < b) :
      Tendsto (fun N : ℕ => R b N / ((b : ℝ) * logb (b : ℝ) (N : ℝ))) atTop (𝓝 1) := by
    have h_eventually : ∀ᶠ N in atTop,
        R b N / ((b : ℝ) * logb (b : ℝ) (N : ℝ)) =
        (⌈logb (b : ℝ) (N : ℝ)⌉ : ℝ) / logb (b : ℝ) (N : ℝ) := by
      filter_upwards [Ici_mem_atTop 2] with N hN
      have hb_ne : (b : ℝ) ≠ 0 := by
        have : (0 : ℕ) < b := Nat.succ_le_iff.mp hb
        exact_mod_cast this.ne'
      have hN_gt_one : (1 : ℝ) < (N : ℝ) := by
        have : 2 ≤ N := hN
        have : (1 : ℕ) < N := by omega
        exact_mod_cast this
      have h_logb_pos : 0 < logb (b : ℝ) (N : ℝ) := by
        rw [logb]
        have hb_gt_one : (1 : ℝ) < (b : ℝ) := by exact_mod_cast hb
        have h_log_N_pos : 0 < log (N : ℝ) := log_pos hN_gt_one
        have h_log_b_pos : 0 < log (b : ℝ) := log_pos hb_gt_one
        exact div_pos h_log_N_pos h_log_b_pos
      unfold R
      field_simp [hb_ne, h_logb_pos.ne']
      <;> ring
    rw [tendsto_congr' h_eventually]
    exact h_ceil_logb b hb

  -- Lemme 5 : 3·log₃ N / (2·log₂ N) = C pour N ≥ 2
  have h_const : ∀ᶠ N in atTop,
      (3 : ℝ) * logb 3 (N : ℝ) / (2 * logb 2 (N : ℝ)) = C := by
    filter_upwards [Ici_mem_atTop 2] with N hN
    have hN_gt : (1 : ℝ) < (N : ℝ) := by
      have : 2 ≤ N := hN
      have : (1 : ℕ) < N := by omega
      exact_mod_cast this
    have h_logN : log (N : ℝ) ≠ 0 := ne_of_gt (log_pos hN_gt)
    have h_log2 : log (2 : ℝ) ≠ 0 := ne_of_gt (log_pos (by norm_num))
    have h_log3 : log (3 : ℝ) ≠ 0 := ne_of_gt (log_pos (by norm_num))
    simp only [logb]
    field_simp [h_logN, h_log2, h_log3]
    <;> ring
    <;> simp [C]
    <;> ring

  -- Lemme 6 : R 2 N ≠ 0 pour N ≥ 2
  have h_R2_ne : ∀ᶠ N in atTop, R 2 N ≠ 0 := by
    filter_upwards [Ici_mem_atTop 2] with N hN
    have hN_gt : (1 : ℝ) < (N : ℝ) := by
      have : 2 ≤ N := hN
      have : (1 : ℕ) < N := by omega
      exact_mod_cast this
    have h_logb_pos : 0 < logb 2 (N : ℝ) := by
      rw [logb]
      have h_log_N_pos : 0 < log (N : ℝ) := log_pos hN_gt
      have h_log_2_pos : 0 < log (2 : ℝ) := log_pos (by norm_num)
      exact div_pos h_log_N_pos h_log_2_pos
    have h_ceil_pos : (0 : ℝ) < ⌈logb 2 (N : ℝ)⌉ := by
      have h_ge : (1 : ℝ) ≤ logb 2 (N : ℝ) := by
        rw [logb]
        have h_log_N_ge : log (2 : ℝ) ≤ log (N : ℝ) := by
          apply log_le_log <;> norm_num
          <;> exact_mod_cast hN
        have h_log_2_pos : 0 < log (2 : ℝ) := log_pos (by norm_num)
        exact (one_le_div h_log_2_pos).mpr h_log_N_ge
      exact lt_of_lt_of_le zero_lt_one (h_ge.trans (Int.le_ceil _))
    unfold R
    exact ne_of_gt (mul_pos two_pos h_ceil_pos)

  -- Lemme 7 : décomposition du rapport en produit de trois facteurs
  have h_decomp : ∀ᶠ N in atTop,
      R 3 N / R 2 N =
      (R 3 N / (3 * logb 3 (N : ℝ))) *
      ((3 : ℝ) * logb 3 (N : ℝ) / (2 * logb 2 (N : ℝ))) *
      (2 * logb 2 (N : ℝ) / R 2 N) := by
    filter_upwards [Ici_mem_atTop 2, h_R2_ne] with N hN hR2
    have hN_gt : (1 : ℝ) < (N : ℝ) := by
      have : 2 ≤ N := hN
      have : (1 : ℕ) < N := by omega
      exact_mod_cast this
    have h_l2 : 0 < logb 2 (N : ℝ) := by
      rw [logb]
      have h_log_N_pos : 0 < log (N : ℝ) := log_pos hN_gt
      have h_log_2_pos : 0 < log (2 : ℝ) := log_pos (by norm_num)
      exact div_pos h_log_N_pos h_log_2_pos
    have h_l3 : 0 < logb 3 (N : ℝ) := by
      rw [logb]
      have h_log_N_pos : 0 < log (N : ℝ) := log_pos hN_gt
      have h_log_3_pos : 0 < log (3 : ℝ) := log_pos (by norm_num)
      exact div_pos h_log_N_pos h_log_3_pos
    unfold R
    field_simp [hR2, h_l2.ne', h_l3.ne']
    <;> ring

  -- Continuité de x ↦ x⁻¹ en 1
  have h_inv_tendsto : Tendsto (fun x : ℝ => x⁻¹) (𝓝 1) (𝓝 (1 : ℝ)) := by
    have h_cont : ContinuousAt (fun x : ℝ => x⁻¹) 1 := by
      have h : ContinuousAt (fun x : ℝ => (1 : ℝ) / x) 1 :=
        continuousAt_const.div continuousAt_id (by norm_num)
      simp [one_div] at h
      exact h
    simpa [inv_one] using h_cont.tendsto

  -- Tendsto des trois facteurs
  have h_f1 : Tendsto (fun N : ℕ => R 3 N / (3 * logb 3 (N : ℝ))) atTop (𝓝 1) :=
    h_R_ratio 3 (by norm_num)

  have h_f2 : Tendsto (fun N : ℕ => (3 : ℝ) * logb 3 (N : ℝ) / (2 * logb 2 (N : ℝ)))
      atTop (𝓝 C) := by
    refine tendsto_congr' ?_ |>.mpr tendsto_const_nhds
    exact h_const

  have h_f3 : Tendsto (fun N : ℕ => 2 * logb 2 (N : ℝ) / R 2 N) atTop (𝓝 1) := by
    have h := h_R_ratio 2 (by norm_num)
    have h_inv : Tendsto (fun N : ℕ => (R 2 N / (2 * logb 2 (N : ℝ)))⁻¹) atTop (𝓝 1) :=
      h_inv_tendsto.comp h
    refine tendsto_congr' ?_ |>.mp h_inv
    filter_upwards [Ici_mem_atTop 2, h_R2_ne] with N hN hR2
    have hN_gt : (1 : ℝ) < (N : ℝ) := by
      have : 2 ≤ N := hN
      have : (1 : ℕ) < N := by omega
      exact_mod_cast this
    have h_l2 : 0 < logb 2 (N : ℝ) := by
      rw [logb]
      have h_log_N_pos : 0 < log (N : ℝ) := log_pos hN_gt
      have h_log_2_pos : 0 < log (2 : ℝ) := log_pos (by norm_num)
      exact div_pos h_log_N_pos h_log_2_pos
    have h_num_ne : (2 : ℝ) * logb 2 (N : ℝ) ≠ 0 := mul_ne_zero two_ne_zero h_l2.ne'
    unfold R
    field_simp [hR2, h_num_ne]
    <;> ring

  -- Produit des trois tendsto
  have h_prod : Tendsto (fun N : ℕ =>
      (R 3 N / (3 * logb 3 (N : ℝ))) *
      ((3 : ℝ) * logb 3 (N : ℝ) / (2 * logb 2 (N : ℝ))) *
      (2 * logb 2 (N : ℝ) / R 2 N)) atTop (𝓝 (1 * C * 1)) :=
    (h_f1.mul h_f2).mul h_f3

  -- Conclusion
  refine (tendsto_congr' h_decomp).mpr ?_
  simpa [one_mul, mul_one] using h_prod