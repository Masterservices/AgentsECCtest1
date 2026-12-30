import Mathlib

open Finset BigOperators

/-- Un chiffre ternaire équilibré : un entier dans {-1, 0, 1}. -/
def IsBTDigit (v : ℤ) : Prop := v ∈ ({-1, 0, 1} : Set ℤ)

/--
Théorème (erreur bornée) — « Bits et Trits », chapitre 1.

Pour toute écriture équilibrée de x (chiffres d_i ∈ {-1, 0, 1}),
le reste de la troncature à la position s vérifie :
  |x - T_s(x)| = |∑_{i<s} d_i · 3^i| ≤ (3^s - 1) / 2.
-/ 
theorem enonce (s : ℕ) (d : ℕ → ℤ) (hd : ∀ i < s, IsBTDigit (d i)) :
  |Finset.sum (Finset.range s) (fun i => (d i : ℝ) * (3 : ℝ) ^ i)| ≤ ((3 : ℝ)^s - 1) / 2 := by
  -- 1. Inégalité triangulaire : |∑ aᵢ| ≤ ∑ |aᵢ|
  have h₁ : |Finset.sum (Finset.range s) (fun i => (d i : ℝ) * (3 : ℝ) ^ i)| ≤ 
            Finset.sum (Finset.range s) (fun i => |(d i : ℝ) * (3 : ℝ) ^ i|) :=
    Finset.abs_sum_le_sum_abs _ _
  
  -- 2. |dᵢ · 3ⁱ| = |dᵢ| · 3ⁱ car 3ⁱ ≥ 0
  have h₂ : Finset.sum (Finset.range s) (fun i => |(d i : ℝ) * (3 : ℝ) ^ i|) = 
            Finset.sum (Finset.range s) (fun i => |(d i : ℝ)| * (3 : ℝ) ^ i) := by
    refine Finset.sum_congr rfl fun i _ => ?_
    rw [abs_mul, abs_of_nonneg (pow_nonneg (by norm_num : (0 : ℝ) ≤ 3) i)]
  
  -- 3. |dᵢ| ≤ 1 implique |dᵢ| · 3ⁱ ≤ 3ⁱ
  have h₃ : Finset.sum (Finset.range s) (fun i => |(d i : ℝ)| * (3 : ℝ) ^ i) ≤ 
            Finset.sum (Finset.range s) (fun i => (3 : ℝ) ^ i) := by
    refine Finset.sum_le_sum fun i hi => ?_
    have hdi : IsBTDigit (d i) := hd i (Finset.mem_range.mp hi)
    have h_abs_le : |(d i : ℝ)| ≤ 1 := by
      simp only [IsBTDigit, Set.mem_insert_iff, Set.mem_singleton_iff] at hdi
      rcases hdi with (h | h | h)
      · rw [h]; norm_num
      · rw [h]; norm_num
      · rw [h]; norm_num
    have h_pow_nonneg : (0 : ℝ) ≤ (3 : ℝ) ^ i := pow_nonneg (by norm_num) i
    exact mul_le_mul_of_nonneg_right h_abs_le h_pow_nonneg
  
  -- 4. Somme géométrique : ∑_{i<s} 3ⁱ = (3ˢ - 1) / 2
  have h₄ : Finset.sum (Finset.range s) (fun i => (3 : ℝ) ^ i) = ((3 : ℝ)^s - 1) / 2 := by
    have h_geom : (2 : ℝ) * Finset.sum (Finset.range s) (fun i => (3 : ℝ) ^ i) = (3 : ℝ)^s - 1 := by
      clear hd h₁ h₂ h₃
      induction s with
      | zero => norm_num
      | succ s ih =>
        rw [Finset.sum_range_succ, mul_add, ih, pow_succ]
        ring
    rw [eq_div_iff (by norm_num : (2 : ℝ) ≠ 0)]
    linarith
  
  -- Conclusion par chaîne d'inégalités et d'égalités
  calc
    |Finset.sum (Finset.range s) (fun i => (d i : ℝ) * (3 : ℝ) ^ i)| ≤ 
        Finset.sum (Finset.range s) (fun i => |(d i : ℝ) * (3 : ℝ) ^ i|) := h₁
    _ = Finset.sum (Finset.range s) (fun i => |(d i : ℝ)| * (3 : ℝ) ^ i) := h₂
    _ ≤ Finset.sum (Finset.range s) (fun i => (3 : ℝ) ^ i) := h₃
    _ = ((3 : ℝ)^s - 1) / 2 := h₄