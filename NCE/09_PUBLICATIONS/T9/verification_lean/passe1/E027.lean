import Mathlib

open Finset BigOperators

/-!
Théorème 7.15 : Si A > B * d_max, toute tournée valide est un minimum local strict
de l'énergie du TSP dans la formulation de Hopfield-Tank.

L'énergie est :
  E(x) = A * Σ_c (Σ_p x_{c,p} - 1)² + A * Σ_p (Σ_c x_{c,p} - 1)²
       + B * Σ_c Σ_{c'} Σ_p d(c,c') x_{c,p} x_{c',p+1}

Le voisinage considéré est le retournement d'un seul bit (distance de Hamming 1).
-/}

section

variable {n : ℕ} (hn : n ≥ 3)

instance : NeZero n := ⟨by omega⟩
instance : OfNat (Fin n) 1 := ⟨⟨1, by omega⟩⟩

variable (d : Fin n → Fin n → ℝ)
variable (d_nonneg : ∀ i j, 0 ≤ d i j)
variable (d_max : ℝ)
variable (d_bound : ∀ i j, d i j ≤ d_max)

abbrev State := Fin n → Fin n → ℝ

noncomputable def penalty_row (x : State n) : ℝ :=
  ∑ c : Fin n, (∑ p : Fin n, x c p - 1) ^ 2

noncomputable def penalty_col (x : State n) : ℝ :=
  ∑ p : Fin n, (∑ c : Fin n, x c p - 1) ^ 2

noncomputable def dist_term (x : State n) : ℝ :=
  ∑ c : Fin n, ∑ c' : Fin n, ∑ p : Fin n, d c c' * x c p * x c' (p + 1)

noncomputable def energy (A B : ℝ) (x : State n) : ℝ :=
  A * penalty_row n x + A * penalty_col n x + B * dist_term n d x

def ValidTour (x : State n) : Prop :=
  (∀ c p, x c p = 0 ∨ x c p = 1) ∧
  (∀ c, ∑ p : Fin n, x c p = 1) ∧
  (∀ p, ∑ c : Fin n, x c p = 1)

def SingleFlip (x y : State n) : Prop :=
  ∃ (c p : Fin n), (∀ c' p', (c', p') ≠ (c, p) → y c' p' = x c' p') ∧
    y c p ≠ x c p ∧ (y c p = 0 ∨ y c p = 1)

def StrictLocalMin (E : State n → ℝ) (x : State n) : Prop :=
  ∀ y, SingleFlip n x y → E y > E x

-- Lemmes auxiliaires sur Fin n
private lemma fin_succ_ne (hn2 : n ≥ 2) (p : Fin n) : p + 1 ≠ p := by
  intro h
  have h1 : (p + 1 : Fin n).val = p.val := by rw [h]
  simp [Fin.val_add] at h1
  omega

private lemma fin_sub_add (p : Fin n) : p - 1 + 1 = p := by
  apply Fin.ext
  simp [Fin.val_add, Fin.val_sub]
  omega

private lemma fin_add_one_iff (p q : Fin n) : p + 1 = q ↔ p = q - 1 := by
  constructor
  · intro h
    have h2 : p + 1 - 1 = p := by
      apply Fin.ext
      simp [Fin.val_add, Fin.val_sub]
      omega
    have h1 : p + 1 - 1 = q - 1 := by rw [h]
    rw [h2] at h1
    exact h1
  · intro h
    rw [h]
    exact fin_sub_add n q

private lemma d_max_nonneg : 0 ≤ d_max := by
  have := d_bound 0 0
  have := d_nonneg 0 0
  linarith

theorem enonce (A B : ℝ) (hB : 0 ≤ B) (hA : A > B * d_max) :
  ∀ x, ValidTour n x → StrictLocalMin n (energy n d A B) x := by
  intro x hx y hflip
  rcases hflip with ⟨c₀, p₀, h_other, h_diff, h_bin_y⟩
  rcases hx with ⟨hx_bin, hx_row, hx_col⟩
  let δ : ℝ := y c₀ p₀ - x c₀ p₀
  have hn2 : n ≥ 2 := by omega

  have hδ_cases : δ = 1 ∨ δ = -1 := by
    have hxc := hx_bin c₀ p₀
    have hyc := h_bin_y
    rcases hxc with (hxc | hxc) <;> rcases hyc with (hyc | hyc) <;>
      simp only [hxc, hyc, δ] at h_diff ⊢
    · exact (h_diff rfl).elim
    · exact .inl rfl
    · exact .inr rfl
    · exact (h_diff rfl).elim

  have hδ_sq : δ ^ 2 = 1 := by rcases hδ_cases with (rfl | rfl) <;> norm_num

  let e : Fin n → Fin n → ℝ := fun c p => if c = c₀ ∧ p = p₀ then 1 else 0

  have h_y_eq : ∀ c p, y c p = x c p + δ * e c p := by
    intro c p
    by_cases h : c = c₀ ∧ p = p₀
    · obtain ⟨rfl, rfl⟩ := h
      simp [e, δ]
      ring
    · have : (c, p) ≠ (c₀, p₀) := fun h' => h (Prod.ext_iff.mp h')
      simp [e, h]
      exact (h_other c p this).symm

  -- Sommes modifiées pour la ligne c₀ et la colonne p₀
  have h_row_y : ∑ p : Fin n, y c₀ p = 1 + δ := by
    calc
      ∑ p, y c₀ p = ∑ p, (x c₀ p + δ * e c₀ p) := by
        apply sum_congr rfl
        intro p _
        rw [h_y_eq]
      _ = (∑ p, x c₀ p) + δ * ∑ p, e c₀ p := by simp [sum_add_distrib, mul_sum]
      _ = 1 + δ * 1 := by
        congr
        · exact hx_row c₀
        · calc ∑ p : Fin n, e c₀ p = ∑ p : Fin n, (if p = p₀ then (1 : ℝ) else 0) := by
              apply sum_congr rfl
              intro p _
              simp [e]
            _ = 1 := by simp [sum_ite, sum_const, nsmul_eq_mul]
      _ = 1 + δ := by ring

  have h_col_y : ∑ c : Fin n, y c p₀ = 1 + δ := by
    calc
      ∑ c, y c p₀ = ∑ c, (x c p₀ + δ * e c p₀) := by
        apply sum_congr rfl
        intro c _
        rw [h_y_eq]
      _ = (∑ c, x c p₀) + δ * ∑ c, e c p₀ := by simp [sum_add_distrib, mul_sum]
      _ = 1 + δ * 1 := by
        congr
        · exact hx_col p₀
        · calc ∑ c : Fin n, e c p₀ = ∑ c : Fin n, (if c = c₀ then (1 : ℝ) else 0) := by
              apply sum_congr rfl
              intro c _
              simp [e]
            _ = 1 := by simp [sum_ite, sum_const, nsmul_eq_mul]
      _ = 1 + δ := by ring

  have h_row_other : ∀ c, c ≠ c₀ → ∑ p : Fin n, y c p = ∑ p : Fin n, x c p := by
    intro c hc
    apply sum_congr rfl
    intro p _
    have : (c, p) ≠ (c₀, p₀) := fun h => hc (Prod.mk.inj h).1
    rw [h_y_eq]
    simp [e, this]

  have h_col_other : ∀ p, p ≠ p₀ → ∑ c : Fin n, y c p = ∑ c : Fin n, x c p := by
    intro p hp
    apply sum_congr rfl
    intro c _
    have : (c, p) ≠ (c₀, p₀) := fun h => hp (Prod.mk.inj h).2
    rw [h_y_eq]
    simp [e, this]

  -- Variation des pénalités : chacune passe de 0 à δ² = 1
  have h_drow : penalty_row n y - penalty_row n x = 1 := by
    unfold penalty_row
    calc
      ∑ c, (∑ p, y c p - 1) ^ 2 - ∑ c, (∑ p, x c p - 1) ^ 2
        = ∑ c, ((∑ p, y c p - 1) ^ 2 - (∑ p, x c p - 1) ^ 2) := sum_sub_distrib.symm
      _ = ((∑ p, y c₀ p - 1) ^ 2 - (∑ p, x c₀ p - 1) ^ 2) +
          ∑ c in univ.erase c₀, ((∑ p, y c p - 1) ^ 2 - (∑ p, x c p - 1) ^ 2) := by
        rw [← sum_erase_add _ _ (mem_univ c₀)]
      _ = (1 + δ - 1) ^ 2 - (1 - 1) ^ 2 + 0 := by
        congr 1
        · rw [h_row_y, hx_row c₀]
        · apply sum_eq_zero
          intro c hc
          rw [h_row_other c (mem_erase.mp hc).1]
          ring
      _ = 1 := by rw [hδ_sq]; ring

  have h_dcol : penalty_col n y - penalty_col n x = 1 := by
    unfold penalty_col
    calc
      ∑ p, (∑ c, y c p - 1) ^ 2 - ∑ p, (∑ c, x c p - 1) ^ 2
        = ∑ p, ((∑ c, y c p - 1) ^ 2 - (∑ c, x c p - 1) ^ 2) := sum_sub_distrib.symm
      _ = ((∑ c, y c p₀ - 1) ^ 2 - (∑ c, x c p₀ - 1) ^ 2) +
          ∑ p in univ.erase p₀, ((∑ c, y c p - 1) ^ 2 - (∑ c, x c p - 1) ^ 2) := by
        rw [← sum_erase_add _ _ (mem_univ p₀)]
      _ = (1 + δ - 1) ^ 2 - (1 - 1) ^ 2 + 0 := by
        congr 1
        · rw [h_col_y, hx_col p₀]
        · apply sum_eq_zero
          intro p hp
          rw [h_col_other p (mem_erase.mp hp).1]
          ring
      _ = 1 := by rw [hδ_sq]; ring

  -- Terme de distance
  let S₁ := ∑ c' : Fin n, d c₀ c' * x c' (p₀ + 1)
  let S₂ := ∑ c : Fin n, d c c₀ * x c (p₀ - 1)

  have hS1_nn : 0 ≤ S₁ := by
    unfold S₁
    apply sum_nonneg
    intro c' _
    have : 0 ≤ x c' (p₀ + 1) := by
      rcases hx_bin c' (p₀ + 1) with (rfl|rfl) <;> norm_num
    exact mul_nonneg (d_nonneg c₀ c') this

  have hS2_nn : 0 ≤ S₂ := by
    unfold S₂
    apply sum_nonneg
    intro c _
    have : 0 ≤ x c (p₀ - 1) := by
      rcases hx_bin c (p₀ - 1) with (rfl|rfl) <;> norm_num
    exact mul_nonneg (d_nonneg c c₀) this

  have hS1_le : S₁ ≤ d_max := by
    calc S₁ ≤ ∑ c', d_max * x c' (p₀ + 1) := by
        apply sum_le_sum
        intro c' _
        have : 0 ≤ x c' (p₀ + 1) := by
          rcases hx_bin c' (p₀ + 1) with (rfl|rfl) <;> norm_num
        exact mul_le_mul_of_nonneg_right (d_bound c₀ c') this
      _ = d_max * ∑ c', x c' (p₀ + 1) := by rw [sum_mul]
      _ = d_max := by rw [hx_col (p₀ + 1)]; ring

  have hS2_le : S₂ ≤ d_max := by
    calc S₂ ≤ ∑ c, d_max * x c (p₀ - 1) := by
        apply sum_le_sum
        intro c _
        have : 0 ≤ x c (p₀ - 1) := by
          rcases hx_bin c (p₀ - 1) with (rfl|rfl) <;> norm_num
        exact mul_le_mul_of_nonneg_right (d_bound c c₀) this
      _ = d_max * ∑ c, x c (p₀ - 1) := by rw [sum_mul]
      _ = d_max := by rw [hx_col (p₀ - 1)]; ring

  -- Évaluation des trois sous-sommes de la variation de distance
  have h_sum1 : ∑ c : Fin n, ∑ c' : Fin n, ∑ p : Fin n, d c c' * e c p * x c' (p + 1) = S₁ := by
    let F (c : Fin n) := ∑ c' : Fin n, ∑ p : Fin n, d c c' * e c p * x c' (p + 1)
    have hF : ∀ c, c ≠ c₀ → F c = 0 := by
      intro c hc
      apply sum_eq_zero
      intro c' _
      apply sum_eq_zero
      intro p _
      have : ¬(c = c₀ ∧ p = p₀) := fun h => hc h.1
      simp [e, this]
    have h1 : ∑ c, F c = F c₀ := by
      rw [← sum_erase_add _ _ (mem_univ c₀)]
      have : ∑ c in univ.erase c₀, F c = 0 := by
        apply sum_eq_zero
        intro c hc
        exact hF c (mem_erase.mp hc).1
      simp [this]
    let G (p : Fin n) := ∑ c' : Fin n, d c₀ c' * e c₀ p * x c' (p + 1)
    have hG : ∀ p, p ≠ p₀ → G p = 0 := by
      intro p hp
      apply sum_eq_zero
      intro c' _
      have : ¬(c₀ = c₀ ∧ p = p₀) := fun h => hp h.2
      simp [e, this]
    have h2 : ∑ p, G p = G p₀ := by
      rw [← sum_erase_add _ _ (mem_univ p₀)]
      have : ∑ p in univ.erase p₀, G p = 0 := by
        apply sum_eq_zero
        intro p hp
        exact hG p (mem_erase.mp hp).1
      simp [this]
    calc
      ∑ c, ∑ c', ∑ p, d c c' * e c p * x c' (p + 1) = ∑ c, F c := rfl
      _ = F c₀ := h1
      _ = ∑ p, G p := by unfold F G; rw [sum_comm]
      _ = G p₀ := h2
      _ = ∑ c', d c₀ c' * x c' (p₀ + 1) := by
        unfold G
        apply sum_congr rfl
        intro c' _
        simp only [e]
        split_ifs <;> (try ring) <;> (try norm_num)
      _ = S₁ := rfl

  have h_sum2 : ∑ c : Fin n, ∑ c' : Fin n, ∑ p : Fin n, d c c' * x c p * e c' (p + 1) = S₂ := by
    have h0 : ∑ c, ∑ c', ∑ p, d c c' * x c p * e c' (p + 1) =
              ∑ c', ∑ c, ∑ p, d c c' * x c p * e c' (p + 1) := by rw [sum_comm]
    rw [h0]
    let F (c' : Fin n) := ∑ c : Fin n, ∑ p : Fin n, d c c' * x c p * e c' (p + 1)
    have hF : ∀ c', c' ≠ c₀ → F c' = 0 := by
      intro c' hc'
      apply sum_eq_zero
      intro c _
      apply sum_eq_zero
      intro p _
      have : ¬(c' = c₀ ∧ p + 1 = p₀) := fun h => hc' h.1
      simp [e, this]
    have h1 : ∑ c', F c' = F c₀ := by
      rw [← sum_erase_add _ _ (mem_univ c₀)]
      have : ∑ c' in univ.erase c₀, F c' = 0 := by
        apply sum_eq_zero
        intro c' hc'
        exact hF c' (mem_erase.mp hc').1
      simp [this]
    let G (p : Fin n) := ∑ c : Fin n, d c c₀ * x c p * e c₀ (p + 1)
    have hG : ∀ p, p ≠ p₀ - 1 → G p = 0 := by
      intro p hp
      apply sum_eq_zero
      intro c _
      have : p + 1 ≠ p₀ := by
        intro h
        have : p = p₀ - 1 := by
          rw [fin_add_one_iff n p p₀] at h
          exact h
        contradiction
      have : ¬(c₀ = c₀ ∧ p + 1 = p₀) := fun h => this h.2
      simp [e, this]
    have h2 : ∑ p, G p = G (p₀ - 1) := by
      rw [← sum_erase_add _ _ (mem_univ (p₀ - 1))]
      have : ∑ p in univ.erase (p₀ - 1), G p = 0 := by
        apply sum_eq_zero
        intro p hp
        exact hG p (mem_erase.mp hp).1
      simp [this]
    calc
      ∑ c', F c' = F c₀ := h1
      _ = ∑ p, G p := by unfold F G; rfl
      _ = G (p₀ - 1) := h2
      _ = ∑ c, d c c₀ * x c (p₀ - 1) := by
        unfold G
        have : (p₀ - 1 + 1 : Fin n) = p₀ := fin_sub_add n p₀
        apply sum_congr rfl
        intro c _
        simp only [e, this]
        split_ifs <;> (try ring) <;> (try norm_num)
      _ = S₂ := rfl

  have h_sum3 : ∑ c : Fin n, ∑ c' : Fin n, ∑ p : Fin n, d c c' * e c p * e c' (p + 1) = 0 := by
    apply sum_eq_zero
    intro c _
    apply sum_eq_zero
    intro c' _
    apply sum_eq_zero
    intro p _
    by_cases h : c = c₀ ∧ p = p₀
    · obtain ⟨rfl, rfl⟩ := h
      have : ¬(c₀ = c₀ ∧ p₀ + 1 = p₀) := fun h' => fin_succ_ne n hn2 p₀ h'.2
      simp [e, this]
    · have : ¬(c = c₀ ∧ p = p₀) := h
      simp [e, this]

  -- Variation du terme de distance = δ * (S₁ + S₂)
  have h_dist_diff : dist_term n d y - dist_term n d x = δ * (S₁ + S₂) := by
    unfold dist_term
    calc
      ∑ c, ∑ c', ∑ p, d c c' * y c p * y c' (p + 1) -
      ∑ c, ∑ c', ∑ p, d c c' * x c p * x c' (p + 1)
        = ∑ c, ∑ c', ∑ p, d c c' * (y c p * y c' (p + 1) - x c p * x c' (p + 1)) := by
          simp_rw [← Finset.sum_sub_distrib]
          apply sum_congr rfl
          intro c _
          apply sum_congr rfl
          intro c' _
          apply sum_congr rfl
          intro p _
          ring
        _ = ∑ c, ∑ c', ∑ p, d c c' * ((x c p + δ * e c p) * (x c' (p + 1) + δ * e c' (p + 1)) - x c p * x c' (p + 1)) := by
          apply sum_congr rfl
          intro c _
          apply sum_congr rfl
          intro c' _
          apply sum_congr rfl
          intro p _
          rw [h_y_eq c p, h_y_eq c' (p + 1)]
        _ = ∑ c, ∑ c', ∑ p, (d c c' * δ * e c p * x c' (p + 1) + d c c' * δ * x c p * e c' (p + 1) + d c c' * δ ^ 2 * e c p * e c' (p + 1)) := by
          apply sum_congr rfl
          intro c _
          apply sum_congr rfl
          intro c' _
          apply sum_congr rfl
          intro p _
          ring
        _ = (∑ c, ∑ c', ∑ p, d c c' * δ * e c p * x c' (p + 1)) +
            (∑ c, ∑ c', ∑ p, d c c' * δ * x c p * e c' (p + 1)) +
            (∑ c, ∑ c', ∑ p, d c c' * δ ^ 2 * e c p * e c' (p + 1)) := by
          simp only [Finset.sum_add_distrib]
        _ = δ * S₁ + δ * S₂ + δ ^ 2 * 0 := by
          have h1 : (∑ c, ∑ c', ∑ p, d c c' * δ * e c p * x c' (p + 1)) = δ * S₁ := by
            calc
              _ = ∑ c, ∑ c', ∑ p, δ * (d c c' * e c p * x c' (p + 1)) := by
                apply sum_congr rfl
                intro c _
                apply sum_congr rfl
                intro c' _
                apply sum_congr rfl
                intro p _
                ring
              _ = δ * ∑ c, ∑ c', ∑ p, d c c' * e c p * x c' (p + 1) := by simp [← Finset.mul_sum]
              _ = δ * S₁ := by congr 1; exact h_sum1
          have h2 : (∑ c, ∑ c', ∑ p, d c c' * δ * x c p * e c' (p + 1)) = δ * S₂ := by
            calc
              _ = ∑ c, ∑ c', ∑ p, δ * (d c c' * x c p * e c' (p + 1)) := by
                apply sum_congr rfl
                intro c _
                apply sum_congr rfl
                intro c' _
                apply sum_congr rfl
                intro p _
                ring
              _ = δ * ∑ c, ∑ c', ∑ p, d c c' * x c p * e c' (p + 1) := by simp [← Finset.mul_sum]
              _ = δ * S₂ := by congr 1; exact h_sum2
          have h3 : (∑ c, ∑ c', ∑ p, d c c' * δ ^ 2 * e c p * e c' (p + 1)) = δ ^ 2 * 0 := by
            calc
              _ = ∑ c, ∑ c', ∑ p, δ ^ 2 * (d c c' * e c p * e c' (p + 1)) := by
                apply sum_congr rfl
                intro c _
                apply sum_congr rfl
                intro c' _
                apply sum_congr rfl
                intro p _
                ring
              _ = δ ^ 2 * ∑ c, ∑ c', ∑ p, d c c' * e c p * e c' (p + 1) := by simp [← Finset.mul_sum]
              _ = δ ^ 2 * 0 := by congr 1; exact h_sum3
          rw [h1, h2, h3]
          ring
        _ = δ * (S₁ + S₂) := by ring

  -- Bilan énergétique
  have h_energy_diff : energy n d A B y - energy n d A B x = 2 * A + B * δ * (S₁ + S₂) := by
    unfold energy
    calc
      A * penalty_row n y + A * penalty_col n y + B * dist_term n d y -
      (A * penalty_row n x + A * penalty_col n x + B * dist_term n d x)
        = A * (penalty_row n y - penalty_row n x) +
          A * (penalty_col n y - penalty_col n x) +
          B * (dist_term n d y - dist_term n d x) := by ring
      _ = A * 1 + A * 1 + B * (δ * (S₁ + S₂)) := by rw [h_drow, h_dcol, h_dist_diff]
      _ = 2 * A + B * δ * (S₁ + S₂) := by ring

  have hA_pos : 0 < A := by
    have : 0 ≤ B * d_max := mul_nonneg hB d_max_nonneg
    linarith

  have h_pos : 2 * A + B * δ * (S₁ + S₂) > 0 := by
    rcases hδ_cases with (rfl | rfl)
    · -- Cas δ = 1 : allumer un bit → pénalités +2A, distance ≥ 0
      have : 0 ≤ B * (S₁ + S₂) := mul_nonneg hB (add_nonneg hS1_nn hS2_nn)
      linarith
    · -- Cas δ = -1 : éteindre un bit → pénalités +2A, distance ≥ -2B*d_max
      have hS : S₁ + S₂ ≤ 2 * d_max := by linarith [hS1_le, hS2_le]
      have hBd : B * (S₁ + S₂) ≤ 2 * B * d_max := by
        calc B * (S₁ + S₂) ≤ B * (2 * d_max) := mul_le_mul_of_nonneg_left hS hB
          _ = 2 * B * d_max := by ring
      linarith

  -- Conclusion : E(y) > E(x)
  have : energy n d A B y > energy n d A B x := by
    linarith [h_energy_diff, h_pos]
  exact this

end