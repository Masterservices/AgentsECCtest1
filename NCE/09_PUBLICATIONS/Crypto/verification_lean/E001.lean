import Mathlib

open Finset

namespace CryptoChapter3

noncomputable section

/-! ### Distance statistique -/

def statDist {α : Type*} [Fintype α] (p q : α → ℝ) : ℝ :=
  (1 / 2 : ℝ) * ∑ y : α, |p y - q y|

lemma abs_eq_add_sub_two_min {a b : ℝ} :
    |a - b| = a + b - 2 * min a b := by
  by_cases h : a ≥ b
  · rw [abs_of_nonneg (sub_nonneg.mpr h), min_eq_right h]; ring
  · rw [abs_of_nonpos (sub_nonpos.mpr (le_of_not_ge h)), min_eq_left (le_of_not_ge h)]; ring

lemma statDist_eq_one_sub_sum_min {α : Type*} [Fintype α] (p q : α → ℝ)
    (hp_sum : ∑ y : α, p y = 1) (hq_sum : ∑ y : α, q y = 1) :
    statDist p q = 1 - ∑ y : α, min (p y) (q y) := by
  unfold statDist
  have h_sum : ∑ y : α, |p y - q y| = 2 * (1 - ∑ y : α, min (p y) (q y)) := by
    calc
      ∑ y : α, |p y - q y| = ∑ y : α, (p y + q y - 2 * min (p y) (q y)) := by
        apply Finset.sum_congr rfl; intro y _; exact abs_eq_add_sub_two_min
      _ = (∑ y : α, (p y + q y)) - ∑ y : α, 2 * min (p y) (q y) := by
        rw [Finset.sum_sub_distrib]
      _ = (∑ y : α, p y) + (∑ y : α, q y) - 2 * ∑ y : α, min (p y) (q y) := by
        rw [Finset.sum_add_distrib, ← Finset.mul_sum]
      _ = 1 + 1 - 2 * ∑ y : α, min (p y) (q y) := by rw [hp_sum, hq_sum]
      _ = 2 * (1 - ∑ y : α, min (p y) (q y)) := by ring
  rw [h_sum]
  ring

/-! ### Distributions -/

def pushforward (n ℓ : ℕ) (G : Fin (2^n) → Fin (2^ℓ)) (y : Fin (2^ℓ)) : ℝ :=
  (Fintype.card {x : Fin (2^n) // G x = y} : ℝ) / (2^n : ℝ)

def uniform (k : ℕ) : Fin (2^k) → ℝ := fun _ => 1 / (2^k : ℝ)

lemma sum_card_fiber {α β : Type*} [Fintype α] [Fintype β] [DecidableEq β] (f : α → β) :
    ∑ y : β, Fintype.card {x : α // f x = y} = Fintype.card α := by
  let e : α ≃ Σ y : β, {x : α // f x = y} := {
    toFun := fun x => ⟨f x, x, rfl⟩
    invFun := fun p => p.2.1
    left_inv := fun _ => rfl
    right_inv := fun p => by
      rcases p with ⟨y, x, h⟩
      refine Sigma.ext h ?_
      cases h; rfl
  }
  have h₁ := Fintype.card_congr e
  rw [Fintype.card_sigma] at h₁
  exact h₁.symm

lemma pushforward_sum (n ℓ : ℕ) (G : Fin (2^n) → Fin (2^ℓ)) :
    ∑ y : Fin (2^ℓ), pushforward n ℓ G y = 1 := by
  calc
    ∑ y : Fin (2^ℓ), pushforward n ℓ G y
      = ∑ y : Fin (2^ℓ), (Fintype.card {x : Fin (2^n) // G x = y} : ℝ) / (2^n : ℝ) := by rfl
    _ = (∑ y : Fin (2^ℓ), (Fintype.card {x : Fin (2^n) // G x = y} : ℝ)) / (2^n : ℝ) := by
      rw [Finset.sum_div]
    _ = (Fintype.card (Fin (2^n)) : ℝ) / (2^n : ℝ) := by
      congr 1
      norm_cast
      rw [sum_card_fiber]
    _ = (2^n : ℝ) / (2^n : ℝ) := by
      congr 1
      norm_cast
      rw [Fintype.card_fin]
    _ = 1 := by
      field_simp

lemma uniform_sum (k : ℕ) : ∑ y : Fin (2^k), uniform k y = 1 := by
  simp [uniform, Finset.sum_const, nsmul_eq_mul, Fintype.card_fin]
  field_simp

theorem enonce (n ℓ : ℕ) (h : n < ℓ) (G : Fin (2^n) → Fin (2^ℓ)) :
    statDist (pushforward n ℓ G) (uniform ℓ) ≥ 1 / 2 := by
  have h_sum_p : ∑ y : Fin (2^ℓ), pushforward n ℓ G y = 1 := pushforward_sum n ℓ G
  have h_sum_q : ∑ y : Fin (2^ℓ), uniform ℓ y = 1 := uniform_sum ℓ
  rw [statDist_eq_one_sub_sum_min _ _ h_sum_p h_sum_q]
  have h_bound : (1 : ℝ) - (2^n : ℝ) / (2^ℓ : ℝ) ≥ 1 / 2 := by
    have h_pow : (2^n : ℝ) / (2^ℓ : ℝ) ≤ 1 / 2 := by
      have h_pos : (0 : ℝ) < 2^ℓ := by positivity
      rw [div_le_div_iff (by positivity) (by positivity)]
      norm_cast
      have h_sub : ℓ - n ≥ 1 := by omega
      calc
        2^n * 2 = 2^n * 2^1 := by norm_num
        _ ≤ 2^n * 2^(ℓ - n) := by gcongr
        _ = 2^(n + (ℓ - n)) := by rw [← pow_add]
        _ = 2^ℓ := by rw [Nat.add_sub_of_le (by omega)]
    linarith
  suffices h_sum_min : ∑ y : Fin (2^ℓ), min (pushforward n ℓ G y) (uniform ℓ y) ≤ (2^n : ℝ) / (2^ℓ : ℝ) by
    linarith
  let S : Finset (Fin (2^ℓ)) := Finset.univ.image G
  have hS_card : S.card ≤ 2^n := by
    calc
      S.card = (Finset.univ.image G).card := rfl
      _ ≤ Finset.card (Finset.univ : Finset (Fin (2^n))) := Finset.card_image_le
      _ = 2^n := Fintype.card_fin (2^n)
  have h_decomp : ∑ y : Fin (2^ℓ), min (pushforward n ℓ G y) (uniform ℓ y) =
      ∑ y ∈ S, min (pushforward n ℓ G y) (uniform ℓ y) + ∑ y ∈ Finset.univ \ S, min (pushforward n ℓ G y) (uniform ℓ y) := by
    have h_sub : S ⊆ Finset.univ := Finset.subset_univ S
    rw [← Finset.sum_sdiff h_sub]
    congr 1
    ext y
    simp
  rw [h_decomp]
  have h_zero : ∑ y ∈ Finset.univ \ S, min (pushforward n ℓ G y) (uniform ℓ y) = 0 := by
    apply Finset.sum_eq_zero
    intro y hy
    have hy_not_S : y ∉ S := by simp at hy; exact hy
    have h_push_zero : pushforward n ℓ G y = 0 := by
      unfold pushforward
      have h_empty : ¬ Nonempty {x : Fin (2^n) // G x = y} := by
        intro ⟨x, hx⟩
        have : y ∈ S := by
          simp only [S, Finset.mem_image, Finset.mem_univ, true_and]
          exact ⟨x, hx⟩
        contradiction
      rw [Fintype.card_eq_zero.mpr h_empty]
      simp
    rw [h_push_zero, min_eq_left (by positivity)]
  rw [h_zero, add_zero]
  calc
    ∑ y ∈ S, min (pushforward n ℓ G y) (uniform ℓ y)
      ≤ ∑ y ∈ S, uniform ℓ y := by
      apply Finset.sum_le_sum
      intro y _
      exact min_le_right _ _
    _ = ∑ y ∈ S, (1 / (2^ℓ : ℝ)) := by rfl
    _ = (S.card : ℝ) * (1 / (2^ℓ : ℝ)) := by
      simp [Finset.sum_const, nsmul_eq_mul]
    _ ≤ (2^n : ℝ) * (1 / (2^ℓ : ℝ)) := by
      gcongr
      exact_mod_cast hS_card
    _ = (2^n : ℝ) / (2^ℓ : ℝ) := by ring

end