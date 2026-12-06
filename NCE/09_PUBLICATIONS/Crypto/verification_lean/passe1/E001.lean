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
      exact_mod_cast sum_card_fiber G
    _ = (2^n : ℝ) / (2^n : ℝ) := by
      congr 1
      simp [Fintype.card_fin]
    _ = 1 := by
      field_simp

lemma uniform_sum (k : ℕ) : ∑ y : Fin (2^k), uniform k y = 1 := by
  unfold uniform
  calc
    ∑ y : Fin (2^k), (1 : ℝ) / (2^k : ℝ)
      = ((Finset.univ : Finset (Fin (2^k))).card : ℝ) * ((1 : ℝ) / (2^k : ℝ)) := by
      rw [Finset.sum_const]; simp [nsmul_eq_mul]
    _ = (2^k : ℝ) * ((1 : ℝ) / (2^k : ℝ)) := by simp [Fintype.card_fin]
    _ = 1 := by field_simp

/-! ### Théorème principal : le fossé statistique -/

theorem enonce (n ℓ : ℕ) (h : n < ℓ) (G : Fin (2^n) → Fin (2^ℓ)) :
    statDist (pushforward n ℓ G) (uniform ℓ) ≥ 1 - (2 : ℝ)^n / (2 : ℝ)^ℓ := by
  let p := pushforward n ℓ G
  let q := uniform ℓ
  have hp_nonneg : ∀ y, 0 ≤ p y := by intro y; unfold p pushforward; positivity
  have hq_nonneg : ∀ y, 0 ≤ q y := by intro y; unfold q uniform; positivity
  have hp_sum : ∑ y : Fin (2^ℓ), p y = 1 := by unfold p; exact pushforward_sum n ℓ G
  have hq_sum : ∑ y : Fin (2^ℓ), q y = 1 := by unfold q; exact uniform_sum ℓ
  have h_formula : statDist p q = 1 - ∑ y : Fin (2^ℓ), min (p y) (q y) :=
    statDist_eq_one_sub_sum_min p q hp_sum hq_sum
  rw [h_formula]
  suffices h_bound : ∑ y : Fin (2^ℓ), min (p y) (q y) ≤ (2 : ℝ)^n / (2 : ℝ)^ℓ by linarith
  let S : Finset (Fin (2^ℓ)) := Finset.univ.image G
  have hS_card : S.card ≤ 2^n := by
    calc S.card ≤ (Finset.univ : Finset (Fin (2^n))).card := Finset.card_image_le
         _ = Fintype.card (Fin (2^n)) := by simp
         _ = 2^n := by simp
  have h_outside : ∀ y : Fin (2^ℓ), y ∉ S → p y = 0 := by
    intro y hy
    unfold p pushforward
    have h_empty : IsEmpty {x : Fin (2^n) // G x = y} :=
      ⟨fun ⟨x, hx⟩ => hy (hx ▸ Finset.mem_image_of_mem G (Finset.mem_univ x))⟩
    simp [Fintype.card_eq_zero.mpr h_empty]
  have h_union : S ∪ (Finset.univ \ S) = (Finset.univ : Finset (Fin (2^ℓ))) := by
    ext y; simp
  have h_disj : Disjoint S (Finset.univ \ S) := by
    simp [Finset.disjoint_left]
  calc
    ∑ y : Fin (2^ℓ), min (p y) (q y)
      = ∑ y in (S ∪ (Finset.univ \ S)), min (p y) (q y) := by rw [h_union]
    _ = ∑ y in S, min (p y) (q y) + ∑ y in (Finset.univ \ S), min (p y) (q y) := by
      rw [Finset.sum_union h_disj]
    _ = ∑ y in S, min (p y) (q y) := by
      have h_zero : ∑ y in (Finset.univ \ S), min (p y) (q y) = 0 := by
        apply Finset.sum_eq_zero
        intro y hy
        have h_not_S : y ∉ S := by simpa [Finset.mem_sdiff] using hy
        rw [h_outside y h_not_S]
        unfold q uniform
        exact min_eq_left (by positivity)
      rw [h_zero]; simp
    _ ≤ ∑ y in S, q y := by
      apply Finset.sum_le_sum
      intro y _
      exact min_le_right _ _
    _ = (S.card : ℝ) * (1 / (2^ℓ : ℝ)) := by
      unfold q uniform
      simp [Finset.sum_const, nsmul_eq_mul]
    _ ≤ (2^n : ℝ) * (1 / (2^ℓ : ℝ)) := by
      have hS_real : (S.card : ℝ) ≤ (2^n : ℝ) := by exact_mod_cast hS_card
      exact mul_le_mul_of_nonneg_right hS_real (by positivity)
    _ = (2 : ℝ)^n / (2 : ℝ)^ℓ := by
      simp_rw [← Nat.cast_pow]
      field_simp

/-! ### Prédicat difficile : exemple calculé -/

def f_ex : Fin 2 × Fin 2 × Fin 2 → Fin 2 × Fin 2
  | (x₁, x₂, x₃) => (x₁ + x₂, x₂ + x₃)

def b_ex : Fin 2 × Fin 2 × Fin 2 → Fin 2
  | (x₁, x₂, x₃) => x₁ + x₂ + x₃

def fb_ex : Fin 2 × Fin 2 × Fin 2 → (Fin 2 × Fin 2) × Fin 2
  | (x₁, x₂, x₃) => ((x₁ + x₂, x₂ + x₃), x₁ + x₂ + x₃)

def fb_ex_inv : (Fin 2 × Fin 2) × Fin 2 → Fin 2 × Fin 2 × Fin 2
  | ((a, b), c) => (b + c, a + b + c, a + c)

lemma fb_ex_left_inv (x : Fin 2 × Fin 2 × Fin 2) : fb_ex_inv (fb_ex x) = x := by
  rcases x with ⟨x₁, x₂, x₃⟩
  fin_cases x₁ <;> fin_cases x₂ <;> fin_cases x₃ <;> decide

lemma fb_ex_right_inv (y : (Fin 2 × Fin 2) × Fin 2) : fb_ex (fb_ex_inv y) = y := by
  rcases y with ⟨⟨a, b⟩, c⟩
  fin_cases a <;> fin_cases b <;> fin_cases c <;> decide

theorem exemple_predicat_difficile (A : (Fin 2 × Fin 2) → Fin 2) :
    (Fintype.card {x : Fin 2 × Fin 2 × Fin 2 // A (f_ex x) = b_ex x} : ℝ) / 8 = 1 / 2 := by
  have h_card : Fintype.card {x : Fin 2 × Fin 2 × Fin 2 // A (f_ex x) = b_ex x} = 4 := by
    let S := {x : Fin 2 × Fin 2 × Fin 2 // A (f_ex x) = b_ex x}
    let T := {p : (Fin 2 × Fin 2) × Fin 2 // A p.1 = p.2}
    have eST : S ≃ T := {
      toFun := fun ⟨x, hx⟩ => ⟨fb_ex x, by
        rcases x with ⟨x₁, x₂, x₃⟩
        simp only [fb_ex, f_ex, b_ex] at hx ⊢
        exact hx⟩
      invFun := fun ⟨p, hp⟩ => ⟨fb_ex_inv p, by
        rcases p with ⟨⟨y₁, y₂⟩, c⟩
        have h := fb_ex_right_inv ((y₁, y₂), c)
        generalize fb_ex_inv ((y₁, y₂), c) = z at h
        rcases z with ⟨z₁, z₂, z₃⟩
        have h' : ((z₁ + z₂, z₂ + z₃), z₁ + z₂ + z₃) = ((y₁, y₂), c) := by
          simpa [fb_ex] using h
        have h₁ : (z₁ + z₂, z₂ + z₃) = (y₁, y₂) := congrArg Prod.fst h'
        have h₂ : z₁ + z₂ + z₃ = c := congrArg Prod.snd h'
        simp only [f_ex, b_ex]
        rw [h₁, h₂]
        simpa using hp⟩
      left_inv := fun ⟨x, _⟩ => by apply Subtype.ext; exact fb_ex_left_inv x
      right_inv := fun ⟨p, _⟩ => by apply Subtype.ext; exact fb_ex_right_inv p
    }
    have eT : T ≃ Fin 2 × Fin 2 := {
      toFun := fun ⟨p, _⟩ => p.1
      invFun := fun y => ⟨(y, A y), rfl⟩
      left_inv := fun ⟨p, hp⟩ => by
        apply Subtype.ext
        rcases p with ⟨y, c⟩
        ext <;> simp [hp]
      right_inv := fun _ => rfl
    }
    rw [Fintype.card_congr eST, Fintype.card_congr eT]
    simp [Fintype.card_fin]
  rw [h_card]
  norm_num

end
end CryptoChapter3