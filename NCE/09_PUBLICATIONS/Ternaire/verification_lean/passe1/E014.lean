import Mathlib

/-! Corollaire 2.12 — Test de débordement en ternaire équilibré -/

def IsTrit (x : ℤ) : Prop := -1 ≤ x ∧ x ≤ 1

def carryOfSum (s : ℤ) : ℤ := if s ≤ -2 then -1 else if s ≥ 2 then 1 else 0
def digitOfSum (s : ℤ) : ℤ := if s ≤ -2 then s + 3 else if s ≥ 2 then s - 3 else s

lemma sum_decomp (s : ℤ) (_hs : -3 ≤ s ∧ s ≤ 3) : s = 3 * carryOfSum s + digitOfSum s := by
  unfold carryOfSum digitOfSum
  by_cases h : s ≤ -2
  · simp [h]
  · by_cases h' : s ≥ 2
    · simp [h, h']
    · simp [h, h']

lemma carryOfSum_isTrit (s : ℤ) (_hs : -3 ≤ s ∧ s ≤ 3) : IsTrit (carryOfSum s) := by
  unfold carryOfSum IsTrit
  by_cases h : s ≤ -2
  · simp [h]
    norm_num
  · by_cases h' : s ≥ 2
    · simp [h, h']
      norm_num
    · simp [h, h']
      norm_num

lemma digitOfSum_isTrit (s : ℤ) (hs : -3 ≤ s ∧ s ≤ 3) : IsTrit (digitOfSum s) := by
  unfold digitOfSum IsTrit
  by_cases h : s ≤ -2
  · simp [h]
    constructor <;> linarith
  · by_cases h' : s ≥ 2
    · simp [h, h']
      constructor <;> linarith
    · simp [h, h']
      constructor <;> linarith

def carryOut (a b c : ℤ) : ℤ := carryOfSum (a + b + c)
def digitOut (a b c : ℤ) : ℤ := digitOfSum (a + b + c)

lemma carryOut_isTrit (a b c : ℤ) (ha : IsTrit a) (hb : IsTrit b) (hc : IsTrit c) :
    IsTrit (carryOut a b c) := by
  unfold carryOut
  have ha' : -1 ≤ a ∧ a ≤ 1 := ha
  have hb' : -1 ≤ b ∧ b ≤ 1 := hb
  have hc' : -1 ≤ c ∧ c ≤ 1 := hc
  have hsum : -3 ≤ a + b + c ∧ a + b + c ≤ 3 := by
    constructor <;> linarith
  exact carryOfSum_isTrit _ hsum

lemma digitOut_isTrit (a b c : ℤ) (ha : IsTrit a) (hb : IsTrit b) (hc : IsTrit c) :
    IsTrit (digitOut a b c) := by
  unfold digitOut
  have ha' : -1 ≤ a ∧ a ≤ 1 := ha
  have hb' : -1 ≤ b ∧ b ≤ 1 := hb
  have hc' : -1 ≤ c ∧ c ≤ 1 := hc
  have hsum : -3 ≤ a + b + c ∧ a + b + c ≤ 3 := by
    constructor <;> linarith
  exact digitOfSum_isTrit _ hsum

lemma carry_digit_decomp (a b c : ℤ) (ha : IsTrit a) (hb : IsTrit b) (hc : IsTrit c) :
    a + b + c = 3 * carryOut a b c + digitOut a b c := by
  unfold carryOut digitOut
  have ha' : -1 ≤ a ∧ a ≤ 1 := ha
  have hb' : -1 ≤ b ∧ b ≤ 1 := hb
  have hc' : -1 ≤ c ∧ c ≤ 1 := hc
  have hsum : -3 ≤ a + b + c ∧ a + b + c ≤ 3 := by
    constructor <;> linarith
  exact sum_decomp _ hsum

def carryAt : ℕ → (ℕ → ℤ) → (ℕ → ℤ) → ℤ → ℤ
  | 0, _, _, c0 => c0
  | i + 1, a, b, c0 => carryOut (a i) (b i) (carryAt i a b c0)

def digitAt (a b : ℕ → ℤ) (c0 : ℤ) (i : ℕ) : ℤ :=
  digitOut (a i) (b i) (carryAt i a b c0)

lemma carryAt_isTrit (n : ℕ) (a b : ℕ → ℤ) (c0 : ℤ)
    (hc0 : IsTrit c0) (ha : ∀ i < n, IsTrit (a i)) (hb : ∀ i < n, IsTrit (b i)) :
    IsTrit (carryAt n a b c0) := by
  induction n with
  | zero => exact hc0
  | succ n ih =>
    unfold carryAt
    have ha' : ∀ i < n, IsTrit (a i) := fun i hi => ha i (Nat.lt_succ_of_lt hi)
    have hb' : ∀ i < n, IsTrit (b i) := fun i hi => hb i (Nat.lt_succ_of_lt hi)
    have ih' := ih hc0 ha' hb'
    exact carryOut_isTrit (a n) (b n) _ (ha n (Nat.lt_succ_self n)) (hb n (Nat.lt_succ_self n)) ih'

lemma digitAt_isTrit (n : ℕ) (a b : ℕ → ℤ) (c0 : ℤ)
    (hc0 : IsTrit c0) (ha : ∀ i < n, IsTrit (a i)) (hb : ∀ i < n, IsTrit (b i))
    (i : ℕ) (hi : i < n) : IsTrit (digitAt a b c0 i) := by
  unfold digitAt
  have ha' : ∀ j < i, IsTrit (a j) := fun j hj => ha j (Nat.lt_trans hj hi)
  have hb' : ∀ j < i, IsTrit (b j) := fun j hj => hb j (Nat.lt_trans hj hi)
  exact digitOut_isTrit (a i) (b i) _ (ha i hi) (hb i hi) (carryAt_isTrit i a b c0 hc0 ha' hb')

def tritValue (n : ℕ) (d : ℕ → ℤ) : ℤ :=
  (Finset.range n).sum (fun i => d i * (3 : ℤ) ^ i)

lemma tritValue_succ (n : ℕ) (d : ℕ → ℤ) :
    tritValue (n + 1) d = tritValue n d + d n * (3 : ℤ) ^ n := by
  simp [tritValue, Finset.sum_range_succ]

lemma geom_sum_3 (n : ℕ) : (Finset.range n).sum (fun i => (3 : ℤ) ^ i) = ((3 : ℤ) ^ n - 1) / 2 := by
  have h : 2 * (Finset.range n).sum (fun i => (3 : ℤ) ^ i) = (3 : ℤ) ^ n - 1 := by
    induction n with
    | zero => simp
    | succ n ih =>
      simp only [Finset.sum_range_succ] at ih ⊢
      have hpow : (3 : ℤ) ^ (n + 1) = 3 * (3 : ℤ) ^ n := by
        rw [pow_succ]
        ring
      linarith
  have hdiv : ((3 : ℤ) ^ n - 1) / 2 * 2 = (3 : ℤ) ^ n - 1 := by
    have hdvd : (2 : ℤ) ∣ (3 : ℤ) ^ n - 1 := by
      use (Finset.range n).sum (fun i => (3 : ℤ) ^ i)
      linarith
    exact Int.ediv_mul_cancel hdvd
  linarith

lemma tritValue_bounds (n : ℕ) (d : ℕ → ℤ) (hd : ∀ i < n, IsTrit (d i)) :
    -(((3 : ℤ) ^ n - 1) / 2) ≤ tritValue n d ∧ tritValue n d ≤ ((3 : ℤ) ^ n - 1) / 2 := by
  constructor
  · calc
      -(((3 : ℤ) ^ n - 1) / 2) = -((Finset.range n).sum (fun i => (3 : ℤ) ^ i)) := by
        rw [geom_sum_3]
      _ = (Finset.range n).sum (fun i => (-1 : ℤ) * (3 : ℤ) ^ i) := by
        rw [← Finset.sum_neg_distrib]
        apply Finset.sum_congr rfl
        intro i _
        ring
      _ ≤ tritValue n d := by
        apply Finset.sum_le_sum
        intro i hi
        have hdi := (hd i (Finset.mem_range.mp hi)).1
        have hpos : (0 : ℤ) ≤ (3 : ℤ) ^ i := by positivity
        nlinarith
  · calc
      tritValue n d ≤ (Finset.range n).sum (fun i => (1 : ℤ) * (3 : ℤ) ^ i) := by
        apply Finset.sum_le_sum
        intro i hi
        have hdi := (hd i (Finset.mem_range.mp hi)).2
        have hpos : (0 : ℤ) ≤ (3 : ℤ) ^ i := by positivity
        nlinarith
      _ = ((3 : ℤ) ^ n - 1) / 2 := by
        simp
        rw [geom_sum_3]

lemma add_decomposition (n : ℕ) (a b : ℕ → ℤ) (c0 : ℤ)
    (hc0 : IsTrit c0) (ha : ∀ i < n, IsTrit (a i)) (hb : ∀ i < n, IsTrit (b i)) :
    tritValue n a + tritValue n b + c0 =
    tritValue n (digitAt a b c0) + carryAt n a b c0 * (3 : ℤ) ^ n := by
  induction n with
  | zero => simp [tritValue, carryAt]
  | succ n ih =>
    have ha' : ∀ i < n, IsTrit (a i) := fun i hi => ha i (Nat.lt_succ_of_lt hi)
    have hb' : ∀ i < n, IsTrit (b i) := fun i hi => hb i (Nat.lt_succ_of_lt hi)
    have ih' := ih hc0 ha' hb'
    have hc := carryAt_isTrit n a b c0 hc0 ha' hb'
    have decomp := carry_digit_decomp (a n) (b n) (carryAt n a b c0)
      (ha n (Nat.lt_succ_self n)) (hb n (Nat.lt_succ_self n)) hc
    calc
      tritValue (n + 1) a + tritValue (n + 1) b + c0
        = (tritValue n a + a n * (3 : ℤ) ^ n) + (tritValue n b + b n * (3 : ℤ) ^ n) + c0 := by
            rw [tritValue_succ, tritValue_succ]
      _ = (tritValue n a + tritValue n b + c0) + (a n + b n) * (3 : ℤ) ^ n := by ring
      _ = (tritValue n (digitAt a b c0) + carryAt n a b c0 * (3 : ℤ) ^ n) + (a n + b n) * (3 : ℤ) ^ n := by
            rw [ih']
      _ = tritValue n (digitAt a b c0) + (a n + b n + carryAt n a b c0) * (3 : ℤ) ^ n := by ring
      _ = tritValue n (digitAt a b c0) + (3 * carryOut (a n) (b n) (carryAt n a b c0) + digitOut (a n) (b n) (carryAt n a b c0)) * (3 : ℤ) ^ n := by
            rw [decomp]
      _ = tritValue n (digitAt a b c0) + digitOut (a n) (b n) (carryAt n a b c0) * (3 : ℤ) ^ n + carryOut (a n) (b n) (carryAt n a b c0) * (3 : ℤ) ^ (n + 1) := by
            rw [pow_succ (3 : ℤ) n]
            ring
      _ = tritValue (n + 1) (digitAt a b c0) + carryAt (n + 1) a b c0 * (3 : ℤ) ^ (n + 1) := by
            rw [tritValue_succ]
            simp [carryAt, digitAt]
            ring

def Bn (n : ℕ) : Set ℤ := {x | -(((3 : ℤ) ^ n - 1) / 2) ≤ x ∧ x ≤ ((3 : ℤ) ^ n - 1) / 2}

lemma half_times_two (n : ℕ) : ((3 : ℤ) ^ n - 1) / 2 * 2 = (3 : ℤ) ^ n - 1 := by
  have hdvd : (2 : ℤ) ∣ (3 : ℤ) ^ n - 1 := by
    use (Finset.range n).sum (fun i => (3 : ℤ) ^ i)
    have h := geom_sum_3 n
    linarith
  exact Int.ediv_mul_cancel hdvd

theorem enonce (n : ℕ) (a b : ℕ → ℤ)
    (ha : ∀ i < n, IsTrit (a i)) (hb : ∀ i < n, IsTrit (b i)) :
    let c0 : ℤ := 0
    let cn := carryAt n a b c0
    let S := tritValue n a + tritValue n b
    (S ∉ Bn n) ↔ cn ≠ 0 := by
  intro c0 cn S
  have hc0 : IsTrit c0 := by
    simp [c0, IsTrit]
    constructor <;> norm_num
  have hdecomp : S = tritValue n (digitAt a b c0) + cn * (3 : ℤ) ^ n := by
    calc
      S = tritValue n a + tritValue n b + c0 := by simp [S, c0]
      _ = tritValue n (digitAt a b c0) + carryAt n a b c0 * (3 : ℤ) ^ n :=
            add_decomposition n a b c0 hc0 ha hb
      _ = tritValue n (digitAt a b c0) + cn * (3 : ℤ) ^ n := by simp [cn]
  have hd_trit : ∀ i < n, IsTrit (digitAt a b c0 i) := fun i hi =>
    digitAt_isTrit n a b c0 hc0 ha hb i hi
  have hd_bounds := tritValue_bounds n (digitAt a b c0) hd_trit
  have hcn_trit : IsTrit cn := by
    simp only [cn]
    exact carryAt_isTrit n a b c0 hc0 ha hb
  have hcn_cases : cn = -1 ∨ cn = 0 ∨ cn = 1 := by
    have : -1 ≤ cn ∧ cn ≤ 1 := hcn_trit
    omega
  constructor
  · intro hS hcn
    have hS' : S ∈ Bn n := by
      rw [hdecomp, hcn]
      ring_nf
      simp only [Bn, Set.mem_ofPred_eq]
      exact hd_bounds
    exact hS hS'
  · intro hcn hS
    simp only [Bn, Set.mem_ofPred_eq] at hS
    rcases hcn_cases with (hcn_neg | hcn_zero | hcn_pos)
    · have hS_eq : S = tritValue n (digitAt a b c0) - (3 : ℤ) ^ n := by
        rw [hdecomp, hcn_neg]
        ring
      rw [hS_eq] at hS
      have h := half_times_two n
      linarith [hd_bounds.2, hS.1]
    · exact hcn hcn_zero
    · have hS_eq : S = tritValue n (digitAt a b c0) + (3 : ℤ) ^ n := by
        rw [hdecomp, hcn_pos]
        ring
      rw [hS_eq] at hS
      have h := half_times_two n
      linarith [hd_bounds.1, hS.2]