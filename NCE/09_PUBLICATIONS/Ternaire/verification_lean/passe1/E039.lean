import Mathlib

noncomputable section

/-- Coût de représentation d'un entier N en base b.
    C(b, N) = b × ⌈log_b(N)⌉, modélisant le coût total en états
    pour représenter tout entier de 1 à N en base b :
    chaque position de chiffre requiert b états et il faut ⌈log_b(N)⌉ positions. -/
def C (b : ℕ) (N : ℕ) : ℝ :=
  (b : ℝ) * (Int.ceil (Real.log (N : ℝ) / Real.log (b : ℝ)) : ℝ)

theorem enonce :
  Filter.Tendsto (fun N : ℕ => C 3 N / C 2 N) Filter.atTop
    (nhds (3 * Real.log 2 / (2 * Real.log 3))) := by
  -- Constantes fondamentales
  have h_log2_pos : Real.log 2 > 0 := Real.log_pos (by norm_num)
  have h_log3_pos : Real.log 3 > 0 := Real.log_pos (by norm_num)

  -- log(N : ℝ) → ∞ quand N → ∞
  have h_log_atTop : Filter.Tendsto (fun N : ℕ => Real.log (N : ℝ)) Filter.atTop Filter.atTop :=
    Real.tendsto_log_atTop.comp Filter.tendsto_natCast_atTop_atTop

  -- Fonctions auxiliaires : f(N) = log(N)/log(3), g(N) = log(N)/log(2)
  let f : ℕ → ℝ := fun N => Real.log (N : ℝ) / Real.log 3
  let g : ℕ → ℝ := fun N => Real.log (N : ℝ) / Real.log 2

  -- f(N) → ∞
  have hf_atTop : Filter.Tendsto f Filter.atTop Filter.atTop := by
    have : Filter.Tendsto (fun N => Real.log (N : ℝ) * (Real.log 3)⁻¹) Filter.atTop Filter.atTop :=
      Filter.Tendsto.atTop_mul_const (inv_pos.mpr h_log3_pos) h_log_atTop
    apply Filter.Tendsto.congr' _ this
    filter_upwards [] with N
    field_simp [f, h_log3_pos.ne']

  -- g(N) → ∞
  have hg_atTop : Filter.Tendsto g Filter.atTop Filter.atTop := by
    have : Filter.Tendsto (fun N => Real.log (N : ℝ) * (Real.log 2)⁻¹) Filter.atTop Filter.atTop :=
      Filter.Tendsto.atTop_mul_const (inv_pos.mpr h_log2_pos) h_log_atTop
    apply Filter.Tendsto.congr' _ this
    filter_upwards [] with N
    field_simp [g, h_log2_pos.ne']

  -- (f N)⁻¹ → 0 et (g N)⁻¹ → 0 (car f, g → ∞)
  have h_inv_f : Filter.Tendsto (fun N => (f N)⁻¹) Filter.atTop (nhds 0) :=
    tendsto_inv_atTop_zero.comp hf_atTop
  have h_inv_g : Filter.Tendsto (fun N => (g N)⁻¹) Filter.atTop (nhds 0) :=
    tendsto_inv_atTop_zero.comp hg_atTop

  -- Positivité éventuelle de f et g
  have hf_pos : ∀ᶠ N in Filter.atTop, f N > 0 := hf_atTop (Filter.Ioi_mem_atTop 0)
  have hg_pos : ∀ᶠ N in Filter.atTop, g N > 0 := hg_atTop (Filter.Ioi_mem_atTop 0)

  -- Lemme 1 : ⌈f(N)⌉ / f(N) → 1
  have h_ceil_f : Filter.Tendsto (fun N => (Int.ceil (f N) : ℝ) / f N) Filter.atTop (nhds 1) := by
    let upper : ℕ → ℝ := fun N => 1 + (f N)⁻¹
    have h_upper : Filter.Tendsto upper Filter.atTop (nhds 1) :=
      tendsto_const_nhds.add h_inv_f
    apply (tendsto_const_nhds : Filter.Tendsto (fun _ : ℕ => (1 : ℝ)) _ _).squeeze h_upper
    · filter_upwards [hf_pos] with N hfN
      exact (le_div_iff hfN).mpr (Int.le_ceil (f N))
    · filter_upwards [hf_pos] with N hfN
      have h_ceil : (Int.ceil (f N) : ℝ) < f N + 1 := Int.ceil_lt_add_one (f N)
      have h1 : (Int.ceil (f N) : ℝ) / f N < (f N + 1) / f N := by
        rw [div_lt_div_right hfN]
        exact_mod_cast h_ceil
      have h2 : (f N + 1) / f N = 1 + (f N)⁻¹ := by
        field_simp [hfN.ne']; ring
      rw [h2] at h1
      exact le_of_lt h1

  -- Lemme 2 : g(N) / ⌈g(N)⌉ → 1
  have h_g_ceil : Filter.Tendsto (fun N => g N / (Int.ceil (g N) : ℝ)) Filter.atTop (nhds 1) := by
    let lower : ℕ → ℝ := fun N => g N / (g N + 1)
    have h_lower : Filter.Tendsto lower Filter.atTop (nhds 1) := by
      have h_congr : ∀ᶠ N in Filter.atTop, g N / (g N + 1) = 1 / (1 + (g N)⁻¹) := by
        filter_upwards [hg_pos] with N hgN
        field_simp [hgN.ne']; ring
      apply Filter.Tendsto.congr' h_congr
      have h_denom : Filter.Tendsto (fun N => 1 + (g N)⁻¹) Filter.atTop (nhds 1) :=
        tendsto_const_nhds.add h_inv_g
      have h_lim := tendsto_const_nhds.div h_denom (by norm_num : (1 : ℝ) ≠ 0)
      have h_eq : (1 : ℝ) / 1 = 1 := by norm_num
      rw [h_eq] at h_lim
      exact h_lim
    let upper : ℕ → ℝ := fun _ => 1
    have h_upper : Filter.Tendsto upper Filter.atTop (nhds 1) := tendsto_const_nhds
    apply h_lower.squeeze h_upper
    · filter_upwards [hg_pos] with N hgN
      have h_ceil : (Int.ceil (g N) : ℝ) < g N + 1 := Int.ceil_lt_add_one (g N)
      have h_ceil_pos : (Int.ceil (g N) : ℝ) > 0 := by linarith [Int.le_ceil (g N)]
      have h_gp1_pos : 0 < g N + 1 := by linarith
      have h_num : g N * (Int.ceil (g N) : ℝ) < g N * (g N + 1) :=
        mul_lt_mul_of_pos_left h_ceil hgN
      have : g N / (g N + 1) < g N / (Int.ceil (g N) : ℝ) := by
        rw [div_lt_div_iff h_ceil_pos h_gp1_pos]
        exact h_num
      exact le_of_lt this
    · filter_upwards [hg_pos] with N hgN
      have h_ceil_pos : (Int.ceil (g N) : ℝ) > 0 := by linarith [Int.le_ceil (g N)]
      exact (div_le_iff h_ceil_pos).mpr (Int.le_ceil (g N))

  -- Lemme 3 : f(N)/g(N) = log(2)/log(3) pour N ≥ 2
  have h_fg : Filter.Tendsto (fun N => f N / g N) Filter.atTop (nhds (Real.log 2 / Real.log 3)) := by
    have h_congr : ∀ᶠ N in Filter.atTop, f N / g N = Real.log 2 / Real.log 3 := by
      filter_upwards [Filter.mem_atTop 2] with N hN
      have h_logN_ne : Real.log (N : ℝ) ≠ 0 := by
        have : Real.log (N : ℝ) ≥ Real.log 2 := Real.log_le_log (by positivity) (by exact_mod_cast hN)
        linarith [h_log2_pos]
      simp only [f, g]
      field_simp [h_logN_ne, h_log2_pos.ne', h_log3_pos.ne']
      ring
    apply Filter.Tendsto.congr' h_congr
    exact tendsto_const_nhds

  -- Congruence principale : C(3,N)/C(2,N) = (3/2) × (⌈f⌉/f) × (f/g) × (g/⌈g⌉) pour N ≥ 2
  have h_main : ∀ᶠ N in Filter.atTop,
      C 3 N / C 2 N = (3 / 2 : ℝ) * ((Int.ceil (f N) : ℝ) / f N * (f N / g N) * (g N / (Int.ceil (g N) : ℝ))) := by
    filter_upwards [Filter.mem_atTop 2] with N hN
    have hN_real : (2 : ℝ) ≤ N := by exact_mod_cast hN
    have h_one_lt_N : (1 : ℝ) < N := by linarith
    have h_logN_pos : Real.log (N : ℝ) > 0 := Real.log_pos h_one_lt_N
    have hfN_pos : f N > 0 := div_pos h_logN_pos h_log3_pos
    have hgN_pos : g N > 0 := div_pos h_logN_pos h_log2_pos
    have hcgN_pos : (Int.ceil (g N) : ℝ) > 0 := by linarith [Int.le_ceil (g N)]
    have hcfN_pos : (Int.ceil (f N) : ℝ) > 0 := by linarith [Int.le_ceil (f N)]
    -- Annulation télescopique
    have h_cancel : (Int.ceil (f N) : ℝ) / f N * (f N / g N) * (g N / (Int.ceil (g N) : ℝ))
        = (Int.ceil (f N) : ℝ) / (Int.ceil (g N) : ℝ) := by
      field_simp [hfN_pos.ne', hgN_pos.ne', hcgN_pos.ne']
      ring
    calc
      C 3 N / C 2 N = (3 * (Int.ceil (f N) : ℝ)) / (2 * (Int.ceil (g N) : ℝ)) := by
        simp [C, f, g]
      _ = (3 / 2 : ℝ) * ((Int.ceil (f N) : ℝ) / (Int.ceil (g N) : ℝ)) := by
        field_simp [hcgN_pos.ne']; ring
      _ = (3 / 2 : ℝ) * ((Int.ceil (f N) : ℝ) / f N * (f N / g N) * (g N / (Int.ceil (g N) : ℝ))) := by
        rw [← h_cancel]

  -- Symétrique de h_main pour application de congr'
  have h_main_sym : ∀ᶠ N in Filter.atTop,
      (3 / 2 : ℝ) * ((Int.ceil (f N) : ℝ) / f N * (f N / g N) * (g N / (Int.ceil (g N) : ℝ))) = C 3 N / C 2 N := by
    filter_upwards [h_main] with N hN
    rw [hN]

  -- Assemblage des limites
  have h_p1 : Filter.Tendsto (fun N => (Int.ceil (f N) : ℝ) / f N * (f N / g N)) Filter.atTop
      (nhds (1 * (Real.log 2 / Real.log 3))) := h_ceil_f.mul h_fg

  have h_p2 : Filter.Tendsto
      (fun N => (Int.ceil (f N) : ℝ) / f N * (f N / g N) * (g N / (Int.ceil (g N) : ℝ)))
      Filter.atTop (nhds (1 * (Real.log 2 / Real.log 3) * 1)) := h_p1.mul h_g_ceil

  have h_p3 : Filter.Tendsto
      (fun N => (3 / 2 : ℝ) * ((Int.ceil (f N) : ℝ) / f N * (f N / g N) * (g N / (Int.ceil (g N) : ℝ))))
      Filter.atTop (nhds ((3 / 2 : ℝ) * (1 * (Real.log 2 / Real.log 3) * 1))) :=
    h_p2.const_mul (3 / 2 : ℝ)

  have h_val : (3 / 2 : ℝ) * (1 * (Real.log 2 / Real.log 3) * 1) = 3 * Real.log 2 / (2 * Real.log 3) := by
    field_simp; ring

  have h_p4 : Filter.Tendsto
      (fun N => (3 / 2 : ℝ) * ((Int.ceil (f N) : ℝ) / f N * (f N / g N) * (g N / (Int.ceil (g N) : ℝ))))
      Filter.atTop (nhds (3 * Real.log 2 / (2 * Real.log 3))) := by
    rw [← h_val] at h_p3
    exact h_p3

  -- Conclusion par congruence
  apply Filter.Tendsto.congr' h_main_sym
  exact h_p4