import Mathlib

open BigOperators Finset

def is_threshold (n : ℕ) (f : (ZMod n → Fin 2) → Fin 2) : Prop :=
  ∃ (w : ZMod n → ℝ) (θ : ℝ), ∀ (x : ZMod n → Fin 2),
    f x = 1 ↔ ∑ i, w i * (x i : ℝ) ≥ θ

def par (n : ℕ) (x : ZMod n → Fin 2) : Fin 2 :=
  if (∑ i, (x i : ℕ)) % 2 = 1 then 1 else 0

theorem enonce (n : ℕ) (hn : 2 ≤ n) : ¬ is_threshold n (par n) := by
  letI : Fact (0 < n) := ⟨Nat.zero_lt_of_lt hn⟩
  intro h
  rcases h with ⟨w, θ, hf⟩
  let t : ℝ := (∑ i, w i) / n
  let S (x : ZMod n → Fin 2) : ℕ := ∑ i, (x i : ℕ)
  
  -- Étape 1 : Invariance par décalage cyclique
  have h_shift (x : ZMod n → Fin 2) (k : ZMod n) :
    par n x = 1 ↔ ∑ i, w i * (x (i + k) : ℝ) ≥ θ := by
    let x_k := x ∘ (fun j => j + k)
    have hx : par n x_k = par n x := by
      simp only [par, S, x_k]
      congr 1
      rw [Finset.sum_comp_equiv (Equiv.addRight k)]
    have h_eq : (∑ i, w i * (x (i + k) : ℝ)) = ∑ i, w i * (x_k i : ℝ) := by
      rfl
    rw [h_eq, ← hf x_k, hx]
    
  -- Étape 2 : Sommation sur tous les décalages (symétrisation des poids)
  have h_sum (x : ZMod n → Fin 2) :
    par n x = 1 ↔ t * (S x : ℝ) ≥ θ := by
    constructor
    · intro hx
      have h1 : ∀ k : ZMod n, ∑ i, w i * (x (i + k) : ℝ) ≥ θ := fun k => (h_shift x k).mp hx
      have h2 : ∑ k : ZMod n, ∑ i, w i * (x (i + k) : ℝ) ≥ ∑ k : ZMod n, θ := by
        apply Finset.sum_le_sum
        intro k _
        exact h1 k
      have h3 : ∑ k : ZMod n, θ = (n : ℝ) * θ := by
        simp [Finset.sum_const, nsmul_eq_mul]
        <;> norm_cast
      have h4 : ∑ k : ZMod n, ∑ i, w i * (x (i + k) : ℝ) = (n : ℝ) * t * (S x : ℝ) := by
        calc
          _ = ∑ i, w i * ∑ k : ZMod n, (x (i + k) : ℝ) := by
            rw [Finset.sum_comm]
            congr; ext i; congr; ext k; ring
          _ = ∑ i, w i * (S x : ℝ) := by
            congr; ext i
            have h_sum_k : ∑ k : ZMod n, (x (i + k) : ℝ) = (S x : ℝ) := by
              rw [← Finset.sum_comp_equiv (Equiv.addRight i)]
              simp [S]
              <;> norm_cast
            rw [h_sum_k]
          _ = (∑ i, w i) * (S x : ℝ) := by
            rw [Finset.sum_mul]
          _ = (n : ℝ) * t * (S x : ℝ) := by
            rw [mul_assoc]
            congr 1
            field_simp [t, hn]
            <;> ring
            <;> norm_cast
      rw [h4, h3] at h2
      have hn_pos : (0 : ℝ) < n := by exact_mod_cast (Nat.zero_lt_of_lt hn)
      have h5 : t * (S x : ℝ) ≥ θ := by
        apply le_of_mul_le_mul_left _ hn_pos
        linarith
      exact h5
    · intro hx
      by_contra h_contra
      have h0 : par n x = 0 := by
        cases hx_val : par n x with
        | zero => exact rfl
        | one => contradiction
      have h1 : ∀ k : ZMod n, ∑ i, w i * (x (i + k) : ℝ) < θ := by
        intro k
        have h_eq := h_shift x k
        rw [h0] at h_eq
        simp only [Fin.zero_ne_one, false_iff] at h_eq
        exact h_eq.mp
      have h2 : ∑ k : ZMod n, ∑ i, w i * (x (i + k) : ℝ) < ∑ k : ZMod n, θ := by
        apply Finset.sum_lt_sum
        · intro k _; exact le_of_lt (h1 k)
        · use 0; simp; exact h1 0
      have h3 : ∑ k : ZMod n, θ = (n : ℝ) * θ := by
        simp [Finset.sum_const, nsmul_eq_mul]; norm_cast
      have h4 : ∑ k : ZMod n, ∑ i, w i * (x (i + k) : ℝ) = (n : ℝ) * t * (S x : ℝ) := by
        calc
          _ = ∑ i, w i * ∑ k : ZMod n, (x (i + k) : ℝ) := by
            rw [Finset.sum_comm]; congr; ext i; congr; ext k; ring
          _ = ∑ i, w i * (S x : ℝ) := by
            congr; ext i
            rw [← Finset.sum_comp_equiv (Equiv.addRight i)]
            simp [S]; norm_cast
          _ = (∑ i, w i) * (S x : ℝ) := by rw [Finset.sum_mul]
          _ = (n : ℝ) * t * (S x : ℝ) := by
            rw [mul_assoc]; congr 1; field_simp [t, hn]; ring; norm_cast
      rw [h4, h3] at h2
      have hn_pos : (0 : ℝ) < n := by exact_mod_cast (Nat.zero_lt_of_lt hn)
      have h5 : t * (S x : ℝ) < θ := by
        apply lt_of_mul_lt_mul_left _ hn_pos
        linarith
      linarith

  -- Étape 3 : Contradiction avec les sommes s = 0, 1, 2
  let x0 : ZMod n → Fin 2 := fun _ => 0
  let x1 : ZMod n → Fin 2 := fun i => if i = 0 then 1 else 0
  let x2 : ZMod n → Fin 2 := fun i => if i = 0 ∨ i = 1 then 1 else 0
  
  have hS0 : S x0 = 0 := by
    simp [S, x0]
  have hS1 : S x1 = 1 := by
    simp [S, x1]
    have h : (∑ i : ZMod n, if i = 0 then (1 : ℕ) else 0) = 
             (∑ i in ({0} : Finset (ZMod n)), 1) := by
      apply Finset.sum_subset (s₁ := {0}) (s₂ := Finset.univ)
      · intro i hi; simp at hi; simp [hi]
      · intro i _ hi; simp at hi; simp [hi]
    rw [h]
    simp [Finset.sum_const, nsmul_eq_mul]
    <;> norm_cast
  have hS2 : S x2 = 2 := by
    have h_ne : (0 : ZMod n) ≠ 1 := by
      intro h_eq
      have h_mod : (0 : ℕ) ≡ 1 [MOD n] := by
        simpa [ZMod.eq_iff_modEq_nat] using h_eq
      have h_n : n ∣ 1 := by
        simpa [Nat.ModEq, Nat.mod_eq_of_lt (Nat.zero_lt_of_lt hn)] using h_mod
      have h_n1 : n = 1 := Nat.dvd_one.mp h_n
      omega
    simp [S, x2]
    have h : (∑ i : ZMod n, if i = 0 ∨ i = 1 then (1 : ℕ) else 0) = 
             (∑ i in ({0, 1} : Finset (ZMod n)), 1) := by
      apply Finset.sum_subset (s₁ := {0, 1}) (s₂ := Finset.univ)
      · intro i hi; simp at hi; simp [hi]
      · intro i _ hi; simp at hi; simp [hi]
    rw [h]
    simp [Finset.sum_const, nsmul_eq_mul]
    norm_cast
    simp [Finset.card_insert_of_not_mem, h_ne]

  have h_par0 : par n x0 = 0 := by simp [par, x0, hS0]
  have h_par1 : par n x1 = 1 := by simp [par, x1, hS1]
  have h_par2 : par n x2 = 0 := by simp [par, x2, hS2]
  
  have h0 : ¬ (t * (S x0 : ℝ) ≥ θ) := by
    intro h_ge
    have h_eq := (h_sum x0).mpr h_ge
    simp [h_par0] at h_eq
  have h1 : t * (S x1 : ℝ) ≥ θ := (h_sum x1).mpr (by simp [h_par1])
  have h2 : ¬ (t * (S x2 : ℝ) ≥ θ) := by
    intro h_ge
    have h_eq := (h_sum x2).mpr h_ge
    simp [h_par2] at h_eq
    
  simp [hS0] at h0
  simp [hS1] at h1
  simp [hS2] at h2
  
  have h_theta_pos : (0 : ℝ) < θ := by
    by_contra h_le
    push_neg at h_le
    have h := h1
    linarith
  have h_t_pos : (0 : ℝ) < t := by
    by_contra h_le
    push_neg at h_le
    have h := h1
    linarith
  have h_contra : (2 : ℝ) * t < t := by
    by_contra h_ge
    push_neg at h_ge
    have h := h2
    linarith
  linarith