import Mathlib

open Finset BigOperators

/-- Un trit (chiffre ternaire équilibré). -/
inductive Trit where
  | T    : Trit  -- valeur -1
  | zero : Trit  -- valeur  0
  | one  : Trit  -- valeur +1
  deriving DecidableEq, Fintype

instance : Inhabited Trit := ⟨Trit.zero⟩

/-- Valeur entière d'un trit. -/
def Trit.val : Trit → ℤ
  | .T    => -1
  | .zero => 0
  | .one  => 1

@[simp] lemma Trit.val_T    : Trit.val .T    = -1 := rfl
@[simp] lemma Trit.val_zero : Trit.val .zero =  0 := rfl
@[simp] lemma Trit.val_one  : Trit.val .one  =  1 := rfl

/-- Chiffre base 3 standard associé : tritDigit d = v(d) + 1 ∈ {0,1,2}. -/
def tritDigit (d : Trit) : ℕ :=
  match d with
  | .T    => 0
  | .zero => 1
  | .one  => 2

lemma tritDigit_lt_three (d : Trit) : tritDigit d < 3 := by
  cases d <;> simp [tritDigit]

lemma tritDigit_eq_val_add_one (d : Trit) : (tritDigit d : ℤ) = Trit.val d + 1 := by
  cases d <;> simp [tritDigit, Trit.val]

lemma tritDigit_injective : Function.Injective tritDigit := by
  intro d d' h
  cases d <;> cases d' <;> simp [tritDigit] at h <;> try contradiction
  all_goals rfl

/-- M_k = (3^k - 1)/2 : valeur maximale représentable avec k trits. -/
def M (k : ℕ) : ℤ := ((3 : ℤ)^k - 1) / 2

lemma two_mul_M (k : ℕ) : 2 * M k = (3 : ℤ)^k - 1 := by
  have hmod : ((3 : ℤ)^k - 1) % 2 = 0 := by
    have h : ∀ n : ℕ, ((3 : ℤ)^n : ℤ) % 2 = 1 := by
      intro n; induction n with
      | zero => norm_num
      | succ n ih => simp [pow_succ, Int.mul_emod, ih]
    omega
  rw [M, Int.ediv_mul_cancel hmod]

lemma M_nonneg (k : ℕ) : 0 ≤ M k := by
  rw [M]
  apply Int.ediv_nonneg
  · have : (1 : ℤ) ≤ (3 : ℤ)^k := by
      exact_mod_cast Nat.one_le_pow k 3 (by norm_num)
    omega
  · norm_num

/-- Valeur d'un mot de k trits : V(w) = Σ v(w_i) · 3^i. -/
def V (k : ℕ) (w : Fin k → Trit) : ℤ :=
  ∑ i : Fin k, Trit.val (w i) * (3 : ℤ)^(i : ℕ)

/-- Φ(w) en ℕ : Σ (v(w_i)+1) · 3^i = écriture base 3 standard. -/
def PhiNat (k : ℕ) (w : Fin k → Trit) : ℕ :=
  ∑ i : Fin k, tritDigit (w i) * 3^(i : ℕ)

/-- Somme géométrique : 2 · Σ_{i<k} 3^i = 3^k - 1. -/
lemma geom_sum_three (k : ℕ) :
    2 * ∑ i : Fin k, (3 : ℤ)^(i : ℕ) = (3 : ℤ)^k - 1 := by
  induction k with
  | zero => simp
  | succ k ih =>
    rw [Fin.sum_univ_succ]
    have hsucc : ∀ i : Fin k, (Fin.succ i : ℕ) = (i : ℕ) + 1 := by intro i; rfl
    simp_rw [hsucc, pow_succ]
    have hmul : ∀ i : Fin k, (3 : ℤ) ^ (i : ℕ) * 3 = 3 * (3 : ℤ) ^ (i : ℕ) := by
      intro i; ring
    simp_rw [hmul]
    rw [← Finset.mul_sum]
    ring_nf
    rw [ih]
    simp [pow_succ]
    ring

/-- Σ_{i<k} 3^i = M_k. -/
lemma sum_pow_three (k : ℕ) :
    ∑ i : Fin k, (3 : ℤ)^(i : ℕ) = M k := by
  have h2 : 2 * ∑ i : Fin k, (3 : ℤ)^(i : ℕ) = (3 : ℤ)^k - 1 := geom_sum_three k
  have hmod : ((3 : ℤ)^k - 1) % 2 = 0 := by
    have : ∀ n, ((3 : ℤ)^n : ℤ) % 2 = 1 := by
      intro n; induction n <;> simp [pow_succ, Int.mul_emod, *]
    omega
  have hdiv : ((3 : ℤ)^k - 1) / 2 * 2 = (3 : ℤ)^k - 1 := Int.ediv_mul_cancel hmod
  have h : 2 * ∑ i : Fin k, (3 : ℤ)^(i : ℕ) = ((3 : ℤ)^k - 1) / 2 * 2 := by
    linarith
  have heq : ∑ i : Fin k, (3 : ℤ)^(i : ℕ) = ((3 : ℤ)^k - 1) / 2 := by
    apply mul_left_cancel₀ (show (2 : ℤ) ≠ 0 by norm_num)
    exact h
  rw [heq, M]

/-- Identité clé : (PhiNat k w : ℤ) = V k w + M k. -/
lemma PhiNat_eq_V_add_M (k : ℕ) (w : Fin k → Trit) :
    (PhiNat k w : ℤ) = V k w + M k := by
  have h1 : ∀ i : Fin k, (tritDigit (w i) * 3^(i : ℕ) : ℕ) = tritDigit (w i) * 3^(i : ℕ) := by
    intro i; rfl
  calc
    (PhiNat k w : ℤ) = (∑ i : Fin k, tritDigit (w i) * 3^(i : ℕ) : ℤ) := by
      simp [PhiNat]
    _ = ∑ i : Fin k, (tritDigit (w i) * 3^(i : ℕ) : ℤ) := by
      apply Finset.sum_congr rfl
      intro i _
      norm_cast
    _ = ∑ i : Fin k, ((tritDigit (w i) : ℤ) * (3 : ℤ)^(i : ℕ)) := by
      apply Finset.sum_congr rfl
      intro i _
      norm_cast
    _ = ∑ i : Fin k, (Trit.val (w i) + 1) * (3 : ℤ)^(i : ℕ) := by
      apply Finset.sum_congr rfl
      intro i _
      rw [tritDigit_eq_val_add_one (w i)]
    _ = ∑ i : Fin k, (Trit.val (w i) * (3 : ℤ)^(i : ℕ) + (3 : ℤ)^(i : ℕ)) := by
      apply Finset.sum_congr rfl
      intro i _
      ring
    _ = ∑ i : Fin k, Trit.val (w i) * (3 : ℤ)^(i : ℕ) + ∑ i : Fin k, (3 : ℤ)^(i : ℕ) := by
      rw [Finset.sum_add_distrib]
    _ = V k w + M k := by
      rw [V, sum_pow_three]
      rfl

/-- Réduction modulo 3 de la somme. -/
lemma mod3_sum_pow_three (k : ℕ) (a : Fin (k+1) → ℕ) :
    (∑ i : Fin (k+1), a i * 3^(i : ℕ)) % 3 = a 0 % 3 := by
  rw [Fin.sum_univ_succ]
  simp [pow_zero, mul_one]
  have hsucc : ∀ i : Fin k, (Fin.succ i : ℕ) = (i : ℕ) + 1 := by intro i; rfl
  simp_rw [hsucc, pow_succ]
  have hmul : ∀ i : Fin k, a (Fin.succ i) * (3 ^ (i : ℕ) * 3)
                        = 3 * (a (Fin.succ i) * 3 ^ (i : ℕ)) := by
    intro i; ring
  simp_rw [hmul]
  rw [← Finset.mul_sum]
  rw [Nat.add_mod, Nat.mul_mod, Nat.mod_self, Nat.zero_mul, Nat.add_zero, Nat.mod_mod]

/-- Unicité de l'écriture en base 3 (longueur fixée, chiffres dans {0,1,2}). -/
lemma base3_unique (k : ℕ) (a b : Fin k → ℕ)
    (ha : ∀ i, a i < 3) (hb : ∀ i, b i < 3)
    (h : ∑ i : Fin k, a i * 3^(i : ℕ) = ∑ i : Fin k, b i * 3^(i : ℕ)) :
    a = b := by
  funext i
  induction k with
  | zero => exact Fin.elim0 i
  | succ k ih =>
    have h0 : a 0 = b 0 := by
      have hmod : a 0 % 3 = b 0 % 3 := by
        have := congrArg (· % 3) h
        rw [mod3_sum_pow_three, mod3_sum_pow_three] at this
        exact this
      have ha0 : a 0 < 3 := ha 0
      have hb0 : b 0 < 3 := hb 0
      omega
    have hdecomp_a : ∑ i : Fin (k+1), a i * 3^(i : ℕ)
                   = a 0 + 3 * ∑ i : Fin k, a (Fin.succ i) * 3^(i : ℕ) := by
      rw [Fin.sum_univ_succ]
      simp [pow_zero, mul_one]
      have hsucc : ∀ i : Fin k, (Fin.succ i : ℕ) = (i : ℕ) + 1 := by intro i; rfl
      simp_rw [hsucc, pow_succ]
      have hmul : ∀ i : Fin k, a (Fin.succ i) * (3 ^ (i : ℕ) * 3)
                            = 3 * (a (Fin.succ i) * 3 ^ (i : ℕ)) := by
        intro i; ring
      simp_rw [hmul]
      rw [← Finset.mul_sum]
    have hdecomp_b : ∑ i : Fin (k+1), b i * 3^(i : ℕ)
                   = b 0 + 3 * ∑ i : Fin k, b (Fin.succ i) * 3^(i : ℕ) := by
      rw [Fin.sum_univ_succ]
      simp [pow_zero, mul_one]
      have hsucc : ∀ i : Fin k, (Fin.succ i : ℕ) = (i : ℕ) + 1 := by intro i; rfl
      simp_rw [hsucc, pow_succ]
      have hmul : ∀ i : Fin k, b (Fin.succ i) * (3 ^ (i : ℕ) * 3)
                            = 3 * (b (Fin.succ i) * 3 ^ (i : ℕ)) := by
        intro i; ring
      simp_rw [hmul]
      rw [← Finset.mul_sum]
    rw [hdecomp_a, hdecomp_b] at h
    rw [h0] at h
    have hsum : 3 * ∑ i : Fin k, a (Fin.succ i) * 3^(i : ℕ)
              = 3 * ∑ i : Fin k, b (Fin.succ i) * 3^(i : ℕ) := by
      apply Nat.add_left_cancel at h
      exact h
    have hsum' : ∑ i : Fin k, a (Fin.succ i) * 3^(i : ℕ)
               = ∑ i : Fin k, b (Fin.succ i) * 3^(i : ℕ) := by
      apply Nat.eq_of_mul_eq_mul_left (show 0 < 3 by norm_num)
      exact hsum
    have ih' := ih (fun i => a (Fin.succ i)) (fun i => b (Fin.succ i))
      (fun i => ha (Fin.succ i)) (fun i => hb (Fin.succ i)) hsum'
    by_cases hi0 : (i : ℕ) = 0
    · have : i = 0 := by apply Fin.eq_of_val_eq; simp [hi0]
      rw [this]; exact h0
    · have hi_pos : 0 < (i : ℕ) := Nat.pos_of_ne_zero hi0
      let j : Fin k := ⟨(i : ℕ) - 1, by omega⟩
      have hji : i = Fin.succ j := by
        ext
        simp [j, Fin.succ]
        omega
      rw [hji]
      exact congrFun ih' j

/-- Injectivité de PhiNat. -/
lemma PhiNat_injective (k : ℕ) : Function.Injective (PhiNat k) := by
  intro w w' h
  have hdigits := base3_unique k (fun i => tritDigit (w i)) (fun i => tritDigit (w' i))
    (fun i => tritDigit_lt_three (w i)) (fun i => tritDigit_lt_three (w' i)) h
  have : ∀ i, tritDigit (w i) = tritDigit (w' i) := funext_iff.mp hdigits
  have : ∀ i, w i = w' i := fun i => tritDigit_injective (this i)
  exact funext this

/-- Σ_{i<k} 2·3^i = 3^k - 1 (dans ℤ). -/
lemma sum_two_mul_pow_three_int (k : ℕ) :
    ∑ i : Fin k, (2 : ℤ) * (3 : ℤ)^(i : ℕ) = (3 : ℤ)^k - 1 := by
  have h : ∑ i : Fin k, (2 : ℤ) * (3 : ℤ)^(i : ℕ)
         = 2 * ∑ i : Fin k, (3 : ℤ)^(i : ℕ) := by
    simp [Finset.mul_sum]
  rw [h, sum_pow_three, two_mul_M]

/-- PhiNat k w ≤ 3^k - 1. -/
lemma PhiNat_le (k : ℕ) (w : Fin k → Trit) :
    (PhiNat k w : ℤ) ≤ (3 : ℤ)^k - 1 := by
  have hle : PhiNat k w ≤ ∑ i : Fin k, 2 * 3^(i : ℕ) := by
    apply Finset.sum_le_sum
    intro i _
    exact Nat.mul_le_mul_right _ (by cases w i <;> simp [tritDigit])
  have h1 : (PhiNat k w : ℤ) ≤ (∑ i : Fin k, 2 * 3^(i : ℕ) : ℕ) := by
    exact_mod_cast hle
  have h2 : (∑ i : Fin k, (2 * 3^(i : ℕ) : ℕ) : ℤ)
         = ∑ i : Fin k, (2 : ℤ) * (3 : ℤ)^(i : ℕ) := by
    apply Finset.sum_congr rfl
    intro i _
    norm_cast
  have h3 : (∑ i : Fin k, (2 : ℤ) * (3 : ℤ)^(i : ℕ)) = (3 : ℤ)^k - 1 := by
    exact sum_two_mul_pow_three_int k
  linarith

/-- V(w) ∈ [-M_k, M_k]. -/
lemma V_mem_Icc (k : ℕ) (w : Fin k → Trit) :
    -M k ≤ V k w ∧ V k w ≤ M k := by
  have hPhi : (PhiNat k w : ℤ) = V k w + M k := PhiNat_eq_V_add_M k w
  have hlow : 0 ≤ (PhiNat k w : ℤ) := Int.natCast_nonneg _
  have hhigh : (PhiNat k w : ℤ) ≤ (3 : ℤ)^k - 1 := PhiNat_le k w
  have hM : (3 : ℤ)^k - 1 = 2 * M k := by rw [two_mul_M]
  rw [hM] at hhigh
  constructor <;> omega

/-- Injectivité de V. -/
lemma V_injective (k : ℕ) : Function.Injective (V k) := by
  intro w w' h
  have hPhi : PhiNat k w = PhiNat k w' := by
    have h1 : (PhiNat k w : ℤ) = V k w + M k := PhiNat_eq_V_add_M k w
    have h2 : (PhiNat k w' : ℤ) = V k w' + M k := PhiNat_eq_V_add_M k w'
    have h3 : (PhiNat k w : ℤ) = (PhiNat k w' : ℤ) := by
      calc
        (PhiNat k w : ℤ) = V k w + M k := h1
        _ = V k w' + M k := by rw [h]
        _ = (PhiNat k w' : ℤ) := by rw [h2]
    exact_mod_cast h3
  exact PhiNat_injective k hPhi

/-- Cardinal de (Fin k → Trit) = 3^k. -/
lemma card_words (k : ℕ) : Fintype.card (Fin k → Trit) = 3^k := by
  rw [Fintype.card_fun]
  simp [Fintype.card]
  rfl

/-- Cardinal de [-M_k, M_k] = 3^k. -/
lemma card_Icc_M (k : ℕ) :
    (Finset.Icc (-M k) (M k)).card = 3^k := by
  have hle : -M k ≤ M k := by
    have := M_nonneg k
    omega
  have hcard : (Finset.Icc (-M k) (M k)).card = Int.toNat (M k - (-M k) + 1) := by
    rw [Int.card_Icc]
    simp [hle]
  rw [hcard]
  have h : M k - (-M k) + 1 = 2 * M k + 1 := by ring
  rw [h, two_mul_M]
  simp
  rw [Int.toNat_of_nonneg (by
    have : (0 : ℤ) ≤ (3 : ℤ)^k := by
      exact_mod_cast Nat.zero_le (3^k)
    omega)]
  norm_cast

/-- Surjectivité de V sur {-M_k, ..., M_k}. -/
lemma V_surjective (k : ℕ) :
    Set.image (V k) Set.univ = {n : ℤ | -M k ≤ n ∧ n ≤ M k} := by
  apply Set.Subset.antisymm
  · intro n hn
    simp only [Set.mem_image, Set.mem_univ, true_and] at hn
    obtain ⟨w, rfl⟩ := hn
    exact V_mem_Icc k w
  · intro n hn
    let S_image : Finset ℤ := Finset.univ.image (V k)
    let S_Icc   : Finset ℤ := Finset.Icc (-M k) (M k)
    have hsub : S_image ⊆ S_Icc := by
      intro x hx
      simp only [Finset.mem_image, Finset.mem_univ, true_and] at hx
      obtain ⟨w, rfl⟩ := hx
      have := V_mem_Icc k w
      simp only [Finset.mem_Icc]
      exact this
    have hcard_image : S_image.card = 3^k := by
      have hinj : Function.Injective (V k) := V_injective k
      rw [Finset.card_image_of_injective _ hinj]
      rw [Finset.card_univ, card_words]
    have hcard_Icc : S_Icc.card = 3^k := card_Icc_M k
    have heq : S_image = S_Icc := by
      apply Finset.eq_of_subset_of_card_le hsub
      rw [hcard_Icc, hcard_image]
    have hn' : n ∈ S_Icc := by
      simp only [Finset.mem_Icc]
      exact hn
    have : n ∈ S_image := by rw [heq]; exact hn'
    simp only [Finset.mem_image, Finset.mem_univ, true_and] at this
    exact this

/-- Théorème principal : pour tout k ≥ 1, V est une bijection de T^k sur {-M_k, ..., M_k}. -/
theorem enonce (k : ℕ) (hk : 1 ≤ k) :
    Set.BijOn (V k) Set.univ {n : ℤ | -M k ≤ n ∧ n ≤ M k} := by
  refine ⟨?mapsTo, ?inj, ?surj⟩
  · intro w _
    exact V_mem_Icc k w
  · intro w _ w' _ h
    exact V_injective k h
  · intro n hn
    have hsurj := V_surjective k
    have hn' : n ∈ Set.image (V k) Set.univ := by
      rw [← hsurj]
      exact hn
    simp only [Set.mem_image, Set.mem_univ, true_and] at hn'
    exact hn'