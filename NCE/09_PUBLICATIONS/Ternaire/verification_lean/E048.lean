import Mathlib

noncomputable section

/-- Fonction indicatrice : 1 si b = true, 0 sinon -/
def indicator (b : Bool) : ℝ := if b then 1 else 0

/-- Neurone à seuil : la sortie est active (proposition vraie) ssi ∑ wᵢ xᵢ ≥ θ.
    Les entrées xᵢ sont booléennes, les poids wᵢ et le seuil θ sont réels. -/
def neurone_seuil (k : ℕ) (w : Fin k → ℝ) (θ : ℝ) (x : Fin k → Bool) : Prop :=
  (∑ i : Fin k, indicator (x i) * w i) ≥ θ

/-- Fonction OU à k entrées : vraie ssi au moins une entrée est vraie -/
def OU_k (k : ℕ) (x : Fin k → Bool) : Prop :=
  ∃ i : Fin k, x i = true

theorem enonce (k : ℕ) (x : Fin k → Bool) :
  neurone_seuil k (fun _ => 1) 1 x ↔ OU_k k x := by
  simp only [neurone_seuil, OU_k, indicator]
  constructor
  · intro h
    by_contra hcontra
    push_neg at hcontra
    have hx : ∀ i, x i = false := by
      intro i
      cases x i with
      | false => rfl
      | true => exfalso; apply hcontra i; rfl
    have hsum : (∑ i : Fin k, (if x i then (1 : ℝ) else 0) * 1) = 0 := by
      apply Finset.sum_eq_zero
      intro i _
      rw [hx i]
      simp
    rw [hsum] at h
    linarith
  · intro h
    obtain ⟨i, hi⟩ := h
    have h₁ : (if x i then (1 : ℝ) else 0) * 1 = 1 := by
      rw [hi]; simp
    have h₂ : ∀ j : Fin k, 0 ≤ (if x j then (1 : ℝ) else 0) * 1 := by
      intro j; split_ifs <;> norm_num
    have h₃ : (if x i then (1 : ℝ) else 0) * 1 ≤ ∑ j : Fin k, (if x j then (1 : ℝ) else 0) * 1 := by
      apply Finset.single_le_sum
      · intro j _; exact h₂ j
      · exact Finset.mem_univ i
    linarith