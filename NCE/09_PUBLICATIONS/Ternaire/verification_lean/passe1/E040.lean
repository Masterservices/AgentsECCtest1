import Mathlib

open Filter Real Topology

noncomputable section

/-- Coût de représentation de N en base b selon le modèle C(b,N) = b · ⌈log_b(N)⌉ -/
def C (b N : ℕ) : ℝ := (b : ℝ) * ⌈log (N : ℝ) / log (b : ℝ)⌉

/-- Rapport asymptotique C(3,N)/C(2,N) quand N → ∞ : (3·ln 2)/(2·ln 3) -/
def rapport_asymptotique : ℝ := 3 * log 2 / (2 * log 3)

/-- Gain asymptotique de la base 3 sur la base 2 : 1 - (3·ln 2)/(2·ln 3) ≈ 5,36 % -/
def gain_asymptotique : ℝ := 1 - rapport_asymptotique

/-- Lemme clé : (⌈x⌉ - x) / x → 0 quand x → +∞ -/
lemma tendsto_frac_div_id_atTop :
    Tendsto (fun x : ℝ => (⌈x⌉ - x) / x) atTop (nhds 0) := by
  have h_zero : Tendsto (fun x : ℝ => 0) atTop (nhds 0) := tendsto_const_nhds
  have h_inv : Tendsto (fun x : ℝ => 1 / x) atTop (nhds 0) := tendsto_inv_atTop_zero
  have h_le1 : ∀ᶠ x in atTop, 0 ≤ (⌈x⌉ - x) / x := by
    filter_upwards [eventually_ge_atTop 1] with x hx
    exact div_nonneg (by linarith [Int.le_ceil x]) (by linarith)
  have h_le2 : ∀ᶠ x in atTop, (⌈x⌉ - x) / x ≤ 1 / x := by
    filter_upwards [eventually_ge_atTop 1] with x hx
    exact (div_le_div_right (by linarith : 0 < x)).mpr (le_of_lt (by linarith [Int.ceil_lt_add_one x]))
  exact tendsto_of_tendsto_of_tendsto_of_le_of_le' h_zero h_inv h_le1 h_le2

/-- ⌈x⌉/x → 1 quand x → +∞ -/
lemma tendsto_ceil_div_id_atTop :
    Tendsto (fun x : ℝ => ⌈x⌉ / x) atTop (nhds 1) := by
  have h_eq : ∀ᶠ (x : ℝ) in atTop, ⌈x⌉ / x = 1 + (⌈x⌉ - x) / x := by
    filter_upwards [eventually_gt_atTop 0] with x hx
    field_simp [hx.ne']
    ring
  exact (tendsto_const_nhds.add tendsto_frac_div_id_atTop).congr' h_eq

/-- log N / log b → ∞ quand N → ∞ (pour b ≥ 2) -/
lemma tendsto_log_div_log_atTop (b : ℕ) (hb : 2 ≤ b) :
    Tendsto (fun N : ℕ => log (N : ℝ) / log (b : ℝ)) atTop atTop := by
  have hlogb_gt_one : (1 : ℝ) < (b : ℝ) := by exact_mod_cast (by linarith)
  have hlogb_pos : 0 < log (b : ℝ) := log_pos hlogb_gt_one
  have hlog : Tendsto (fun N : ℕ => log (N : ℝ)) atTop atTop :=
    tendsto_log_atTop.comp tendsto_natCast_atTop_atTop
  exact (tendsto_id.atTop_div_const hlogb_pos).comp hlog

/-- ⌈log N / log b⌉ / (log N / log b) → 1 quand N → ∞ -/
lemma tendsto_ceil_log_div_log_div_self (b : ℕ) (hb : 2 ≤ b) :
    Tendsto (fun N : ℕ => (⌈log (N : ℝ) / log (b : ℝ)⌉ : ℝ) / (log (N : ℝ) / log (b : ℝ)))
      atTop (nhds 1) := by
  have h_log := tendsto_log_div_log_atTop b hb
  exact tendsto_ceil_div_id_atTop.comp h_log

/-- Le rapport C(3,N)/C(2,N) tend vers (3·ln 2)/(2·ln 3) quand N → ∞ -/
theorem tendsto_C_ratio :
    Tendsto (fun N : ℕ => C 3 N / C 2 N) atTop (nhds rapport_asymptotique) := by
  dsimp [C, rapport_asymptotique]
  have h2 := tendsto_ceil_log_div_log_div_self 2 (by norm_num)
  have h3 := tendsto_ceil_log_div_log_div_self 3 (by norm_num)
  have h_f : Tendsto (fun N : ℕ => (⌈log (N : ℝ) / log 3⌉ : ℝ) / (log (N : ℝ) / log 3)) atTop (nhds 1) := h3
  have h_g : Tendsto (fun N : ℕ => (⌈log (N : ℝ) / log 2⌉ : ℝ) / (log (N : ℝ) / log 2)) atTop (nhds 1) := h2
  have h_fg : Tendsto (fun N : ℕ => ((⌈log (N : ℝ) / log 3⌉ : ℝ) / (log (N : ℝ) / log 3)) / ((⌈log (N : ℝ) / log 2⌉ : ℝ) / (log (N : ℝ) / log 2))) atTop (nhds (1 / 1)) :=
    h_f.div h_g (by norm_num)
  have h_const : Tendsto (fun N : ℕ => (3 * log 2 / (2 * log 3)) * (((⌈log (N : ℝ) / log 3⌉ : ℝ) / (log (N : ℝ) / log 3)) / ((⌈log (N : ℝ) / log 2⌉ : ℝ) / (log (N : ℝ) / log 2)))) atTop (nhds ((3 * log 2 / (2 * log 3)) * 1)) :=
    tendsto_const_nhds.mul h_fg
  have h_eq : ∀ᶠ (N : ℕ) in atTop, 
      (3 : ℝ) * ⌈log (N : ℝ) / log 3⌉ / (2 * ⌈log (N : ℝ) / log 2⌉) = 
      (3 * log 2 / (2 * log 3)) * (((⌈log (N : ℝ) / log 3⌉ : ℝ) / (log (N : ℝ) / log 3)) / ((⌈log (N : ℝ) / log 2⌉ : ℝ) / (log (N : ℝ) / log 2))) := by
    filter_upwards [eventually_gt_atTop 1] with N hN
    have hN_pos : (1 : ℝ) < N := by exact_mod_cast hN
    have hlogN_pos : 0 < log (N : ℝ) := log_pos hN_pos
    have h2_pos : 0 < log (2 : ℝ) := log_pos (by norm_num)
    have h3_pos : 0 < log (3 : ℝ) := log_pos (by norm_num)
    have h_ceil2_pos : 0 < ⌈log (N : ℝ) / log 2⌉ := by
      apply Int.ceil_pos.mpr
      exact div_pos hlogN_pos h2_pos
    have h_ceil3_pos : 0 < ⌈log (N : ℝ) / log 3⌉ := by
      apply Int.ceil_pos.mpr
      exact div_pos hlogN_pos h3_pos
    field_simp [h2_pos.ne', h3_pos.ne', hlogN_pos.ne', Int.cast_ne_zero.mpr h_ceil2_pos.ne', Int.cast_ne_zero.mpr h_ceil3_pos.ne']
    ring
  exact h_const.congr' h_eq

/-- Le gain asymptotique est strictement entre 5,3 % et 5,4 % (encadrement rigoureux de 5,36 %) -/
theorem gain_bounds : (0.053 : ℝ) < gain_asymptotique ∧ gain_asymptotique < (0.054 : ℝ) := by
  dsimp [gain_asymptotique, rapport_asymptotique]
  have h_log2_gt : (0.693147 : ℝ) < log 2 := by
    have := Real.log_two_gt_d9
    linarith
  have h_log2_lt : log 2 < (0.693148 : ℝ) := by
    have := Real.log_two_lt_d9
    linarith
  have h_log3_pos : 0 < log (3 : ℝ) := log_pos (by norm_num)
  have h2log3_pos : 0 < 2 * log (3 : ℝ) := by positivity
  
  -- Borne inférieure pour log 3 via 2^8 = 256 et 3^5 = 243
  have h_log3_gt : (1.6 : ℝ) * log 2 - 13 / 1215 < log 3 := by
    have h1 : log ((2 : ℝ) ^ 8) - log ((3 : ℝ) ^ 5) = log (256 / 243) := by
      rw [log_div (by positivity) (by positivity), log_pow, log_pow]
      <;> norm_num
    have h2 : log (256 / 243) = log (1 + 13 / 243) := by norm_num
    have h3 : log (1 + (13 : ℝ) / 243) < 13 / 243 := by
      apply Real.log_one_add_lt
      positivity
    have h4 : log ((2 : ℝ) ^ 8) - log ((3 : ℝ) ^ 5) < 13 / 243 := by linarith
    have h5 : 8 * log 2 - 5 * log 3 < 13 / 243 := by
      rw [log_pow, log_pow] at h4 <;> norm_num at h4
      linarith
    have h6 : 5 * log 3 > 8 * log 2 - 13 / 243 := by linarith
    have h7 : log 3 > (8 / 5 : ℝ) * log 2 - 13 / 1215 := by linarith
    norm_num at h7
    exact h7

  -- Borne supérieure pour log 3 via 3^12 = 531441 et 2^19 = 524288
  have h_log3_lt : log 3 < (19 / 12 : ℝ) * log 2 + 7153 / 6291456 := by
    have h1 : log ((3 : ℝ) ^ 12) - log ((2 : ℝ) ^ 19) = log (531441 / 524288) := by
      rw [log_div (by positivity) (by positivity), log_pow, log_pow]
      <;> norm_num
    have h2 : log (531441 / 524288) = log (1 + 7153 / 524288) := by norm_num
    have h3 : log (1 + (7153 : ℝ) / 524288) < 7153 / 524288 := by
      apply Real.log_one_add_lt
      positivity
    have h4 : log ((3 : ℝ) ^ 12) - log ((2 : ℝ) ^ 19) < 7153 / 524288 := by linarith
    have h5 : 12 * log 3 - 19 * log 2 < 7153 / 524288 := by
      rw [log_pow, log_pow] at h4 <;> norm_num at h4
      linarith
    have h6 : 12 * log 3 < 19 * log 2 + 7153 / 524288 := by linarith
    have h7 : log 3 < (19 / 12 : ℝ) * log 2 + 7153 / 6291456 := by linarith
    exact h7

  constructor
  · -- 0.053 < 1 - 3·log 2 / (2·log 3)
    have h : (1500 / 947 : ℝ) * log 2 < log 3 := by
      have h1 : (1500 / 947 : ℝ) * log 2 < 1.6 * log 2 - 13 / 1215 := by
        have h2 : log 2 > (0.693147 : ℝ) := h_log2_gt
        have h3 : (1500 / 947 : ℝ) * (0.693147 : ℝ) < 1.6 * (0.693147 : ℝ) - 13 / 1215 := by norm_num
        have h4 : (1500 / 947 : ℝ) * log 2 < (1500 / 947 : ℝ) * (0.693148 : ℝ) := by
          apply mul_lt_mul_of_pos_left _ (by norm_num)
          linarith
        have h5 : (1500 / 947 : ℝ) * (0.693148 : ℝ) < 1.6 * (0.693147 : ℝ) - 13 / 1215 := by norm_num
        linarith
      linarith
    have h' : 3 * log 2 / (2 * log 3) < (0.947 : ℝ) := by
      rw [div_lt_iff (by positivity)]
      calc 3 * log 2 = 2 * (1.5 * log 2) := by ring
        _ < 2 * (0.947 * log 3) := by
          apply mul_lt_mul_of_pos_left _ (by norm_num)
          calc 1.5 * log 2 = (1500 / 1000 : ℝ) * log 2 := by norm_num
            _ < (1500 / 947 : ℝ) * log 2 * (947 / 1000) := by ring_nf <;> norm_num <;> linarith
            _ = 0.947 * ((1500 / 947 : ℝ) * log 2) := by ring
            _ < 0.947 * log 3 := by apply mul_lt_mul_of_pos_left _ (by norm_num); exact h
        _ = (0.947 : ℝ) * (2 * log 3) := by ring
    linarith
  · -- 1 - 3·log 2 / (2·log 3) < 0.054
    have h : log 3 < (750 / 473 : ℝ) * log 2 := by
      have h1 : (19 / 12 : ℝ) * log 2 + 7153 / 6291456 < (750 / 473 : ℝ) * log 2 := by
        have h2 : log 2 < (0.693148 : ℝ) := h_log2_lt
        have h3 : (19 / 12 : ℝ) * (0.693148 : ℝ) + 7153 / 6291456 < (750 / 473 : ℝ) * (0.693147 : ℝ) := by norm_num
        have h4 : (19 / 12 : ℝ) * log 2 + 7153 / 6291456 < (19 / 12 : ℝ) * (0.693148 : ℝ) + 7153 / 6291456 := by
          apply add_lt_add_right
          apply mul_lt_mul_of_pos_left _ (by norm_num)
          linarith
        have h5 : (19 / 12 : ℝ) * (0.693148 : ℝ) + 7153 / 6291456 < (750 / 473 : ℝ) * log 2 := by
          have h6 : (750 / 473 : ℝ) * (0.693147 : ℝ) < (750 / 473 : ℝ) * log 2 := by
            apply mul_lt_mul_of_pos_left _ (by norm_num)
            linarith
          linarith
        linarith
      linarith
    have h' : (0.946 : ℝ) < 3 * log 2 / (2 * log 3) := by
      rw [lt_div_iff (by positivity)]
      calc (0.946 : ℝ) * (2 * log 3) = 2 * (0.946 * log 3) := by ring
        _ < 2 * (1.5 * log 2) := by
          apply mul_lt_mul_of_pos_left _ (by norm_num)
          calc 0.946 * log 3 = (946 / 1000 : ℝ) * log 3 := by norm_num
            _ < (946 / 1000 : ℝ) * ((750 / 473 : ℝ) * log 2) := by
              apply mul_lt_mul_of_pos_left _ (by norm_num)
              exact h
            _ = 1.5 * log 2 := by ring_nf <;> norm_num
        _ = 3 * log 2 := by ring
    linarith

/-- Exemple 5.3 : C(2, 10⁶) = 40 -/
theorem C_2_1e6 : C 2 1000000 = 40 := by
  dsimp [C]
  have h1 : (2 : ℝ) ^ 19 < (1000000 : ℝ) := by norm_num
  have h2 : (1000000 : ℝ) < (2 : ℝ) ^ 20 := by norm_num
  have hlog2_pos : 0 < log (2 : ℝ) := log_pos (by norm_num)
  have h_lower : (19 : ℝ) < log (1000000 : ℝ) / log (2 : ℝ) := by
    rw [lt_div_iff hlog2_pos]
    have h : log ((2 : ℝ) ^ 19) < log (1000000 : ℝ) := log_lt_log (by positivity) h1
    have h' : log ((2 : ℝ) ^ 19) = (19 : ℝ) * log 2 := by rw [log_pow]; norm_num
    linarith
  have h_upper : log (1000000 : ℝ) / log (2 : ℝ) ≤ 20 := by
    rw [div_le_iff hlog2_pos]
    have h : log (1000000 : ℝ) ≤ log ((2 : ℝ) ^ 20) := log_le_log (by positivity) (le_of_lt h2)
    have h' : log ((2 : ℝ) ^ 20) = (20 : ℝ) * log 2 := by rw [log_pow]; norm_num
    linarith
  have h_ceil : ⌈log (1000000 : ℝ) / log (2 : ℝ)⌉ = 20 := by
    rw [Int.ceil_eq_iff]
    exact ⟨by linarith, by linarith⟩
  rw [h_ceil]
  norm_num

/-- Exemple 5.3 : C(3, 10⁶) = 39 -/
theorem C_3_1e6 : C 3 1000000 = 39 := by
  dsimp [C]
  have h1 : (3 : ℝ) ^ 12 < (1000000 : ℝ) := by norm_num
  have h2 : (1000000 : ℝ) < (3 : ℝ) ^ 13 := by norm_num
  have hlog3_pos : 0 < log (3 : ℝ) := log_pos (by norm_num)
  have h_lower : (12 : ℝ) < log (1000000 : ℝ) / log (3 : ℝ) := by
    rw [lt_div_iff hlog3_pos]
    have h : log ((3 : ℝ) ^ 12) < log (1000000 : ℝ) := log_lt_log (by positivity) h1
    have h' : log ((3 : ℝ) ^ 12) = (12 : ℝ) * log 3 := by rw [log_pow]; norm_num
    linarith
  have h_upper : log (1000000 : ℝ) / log (3 : ℝ) ≤ 13 := by
    rw [div_le_iff hlog3_pos]
    have h : log (1000000 : ℝ) ≤ log ((3 : ℝ) ^ 13) := log_le_log (by positivity) (le_of_lt h2)
    have h' : log ((3 : ℝ) ^ 13) = (13 : ℝ) * log 3 := by rw [log_pow]; norm_num
    linarith
  have h_ceil : ⌈log (1000000 : ℝ) / log (3 : ℝ)⌉ = 13 := by
    rw [Int.ceil_eq_iff]
    exact ⟨by linarith, by linarith⟩
  rw [h_ceil]
  norm_num

/-- Corollaire 5.1 et Exemple 5.3 : énoncé complet -/
theorem enonce :
    (Tendsto (fun N : ℕ => C 3 N / C 2 N) atTop (nhds rapport_asymptotique)) ∧
    ((0.053 : ℝ) < gain_asymptotique ∧ gain_asymptotique < (0.054 : ℝ)) ∧
    (C 2 1000000 = 40) ∧
    (C 3 1000000 = 39) ∧
    (C 3 1000000 / C 2 1000000 = (39 : ℝ) / 40) := by
  refine ⟨tendsto_C_ratio, gain_bounds, C_2_1e6, C_3_1e6, ?_⟩
  rw [C_3_1e6, C_2_1e6]
  norm_num