import Mathlib

/-- La fonction XOR sur deux entrées binaires (0 ou 1), à valeurs dans {0, 1}. -/
def xor_val (x₁ x₂ : ℕ) : ℕ :=
  if x₁ = x₂ then 0 else 1

/-- Un neurone à seuil à 2 entrées : sort 1 si w₁·x₁ + w₂·x₂ ≥ θ, sinon 0. -/
noncomputable def neurone_seuil (w₁ w₂ θ : ℝ) (x₁ x₂ : ℕ) : ℕ :=
  if w₁ * (x₁ : ℝ) + w₂ * (x₂ : ℝ) ≥ θ then 1 else 0

/-- T₂ : l'ensemble des fonctions {0,1}² → {0,1} calculables par un neurone
    à seuil à 2 entrées (poids et seuil réels). -/
def T₂ : Set (ℕ → ℕ → ℕ) :=
  {f | ∃ w₁ w₂ θ : ℝ, ∀ x₁ x₂ : ℕ, x₁ ≤ 1 → x₂ ≤ 1 →
    neurone_seuil w₁ w₂ θ x₁ x₂ = f x₁ x₂}

/-- Lemme 4.2 (symétrie) : si XOR est calculé par un neurone (w₁, w₂, θ),
    alors il l'est aussi par (t, t, θ) avec t = (w₁+w₂)/2. -/
lemma lemme_4_2 (w₁ w₂ θ : ℝ)
    (h : ∀ x₁ x₂ : ℕ, x₁ ≤ 1 → x₂ ≤ 1 →
      neurone_seuil w₁ w₂ θ x₁ x₂ = xor_val x₁ x₂) :
    ∃ t : ℝ, ∀ x₁ x₂ : ℕ, x₁ ≤ 1 → x₂ ≤ 1 →
      neurone_seuil t t θ x₁ x₂ = xor_val x₁ x₂ := by
  use (w₁ + w₂) / 2
  intro x₁ x₂ hx₁ hx₂
  have hx₁_val : x₁ = 0 ∨ x₁ = 1 := by omega
  have hx₂_val : x₂ = 0 ∨ x₂ = 1 := by omega
  rcases hx₁_val with (rfl | rfl) <;> rcases hx₂_val with (rfl | rfl)
  · -- 0, 0
    have h00 := h 0 0 (by decide) (by decide)
    dsimp [neurone_seuil, xor_val] at h00 ⊢
    ring_nf at h00 ⊢
    norm_num at h00 ⊢
    exact h00
  · -- 0, 1
    have h01 := h 0 1 (by decide) (by decide)
    dsimp [neurone_seuil, xor_val] at h01
    ring_nf at h01
    norm_num at h01
    have hw₂ : w₂ ≥ θ := by
      by_contra hnw
      have hw₂_lt : ¬ (w₂ ≥ θ) := by linarith
      simp [hw₂_lt] at h01
    have h10 := h 1 0 (by decide) (by decide)
    dsimp [neurone_seuil, xor_val] at h10
    ring_nf at h10
    norm_num at h10
    have hw₁ : w₁ ≥ θ := by
      by_contra hnw
      have hw₁_lt : ¬ (w₁ ≥ θ) := by linarith
      simp [hw₁_lt] at h10
    have ht : (w₁ + w₂) / 2 ≥ θ := by linarith
    dsimp [neurone_seuil, xor_val]
    ring_nf
    norm_num
    simp [ht]
  · -- 1, 0
    have h10 := h 1 0 (by decide) (by decide)
    dsimp [neurone_seuil, xor_val] at h10
    ring_nf at h10
    norm_num at h10
    have hw₁ : w₁ ≥ θ := by
      by_contra hnw
      have hw₁_lt : ¬ (w₁ ≥ θ) := by linarith
      simp [hw₁_lt] at h10
    have h01 := h 0 1 (by decide) (by decide)
    dsimp [neurone_seuil, xor_val] at h01
    ring_nf at h01
    norm_num at h01
    have hw₂ : w₂ ≥ θ := by
      by_contra hnw
      have hw₂_lt : ¬ (w₂ ≥ θ) := by linarith
      simp [hw₂_lt] at h01
    have ht : (w₁ + w₂) / 2 ≥ θ := by linarith
    dsimp [neurone_seuil, xor_val]
    ring_nf
    norm_num
    simp [ht]
  · -- 1, 1
    have h11 := h 1 1 (by decide) (by decide)
    dsimp [neurone_seuil, xor_val] at h11 ⊢
    ring_nf at h11 ⊢
    norm_num at h11 ⊢
    by_cases h_cond : w₁ + w₂ ≥ θ
    · have h_cond' : (w₁ + w₂) / 2 + (w₁ + w₂) / 2 ≥ θ := by linarith
      simp [h_cond, h_cond'] at h11 ⊢
      exact h11
    · have h_cond' : ¬ ((w₁ + w₂) / 2 + (w₁ + w₂) / 2 ≥ θ) := by
        intro h_ge; linarith
      simp [h_cond, h_cond'] at h11 ⊢
      exact h11

/-- Théorème 4.3 : XOR ∉ T₂. La fonction XOR n'est pas calculable par un
    neurone à seuil à 2 entrées, quels que soient les poids et le seuil réels. -/
theorem enonce : xor_val ∉ T₂ := by
  simp only [T₂, Set.mem_setOf_eq]
  rintro ⟨w₁, w₂, θ, h⟩
  obtain ⟨t, ht⟩ := lemme_4_2 w₁ w₂ θ h
  have h00 := ht 0 0 (by decide) (by decide)
  have h01 := ht 0 1 (by decide) (by decide)
  have h11 := ht 1 1 (by decide) (by decide)
  dsimp [neurone_seuil, xor_val] at h00 h01 h11
  ring_nf at h00 h01 h11
  norm_num at h00 h01 h11
  
  have hθ_pos : θ > 0 := by
    by_contra hθ
    have hθ_le : (0 : ℝ) ≥ θ := by linarith
    simp [hθ_le] at h00
    
  have ht_ge : t ≥ θ := by
    by_contra hnt
    have ht_lt : ¬ (t ≥ θ) := by linarith
    simp [ht_lt] at h01
    
  have h2t_ge : t + t ≥ θ := by linarith
  simp [h2t_ge] at h11