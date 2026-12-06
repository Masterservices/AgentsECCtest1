import Mathlib

open BigOperators

/-- Arrondi d'un rationnel au trit le plus proche, avec égalité vers zéro. -/
def round_to_trit (x : ℚ) : ℤ :=
  if x < -(1 : ℚ) / 2 then -1
  else if x < (1 : ℚ) / 2 then 0
  else 1

lemma round_to_trit_mem (x : ℚ) (_hx : |x| ≤ (3 : ℚ) / 2) :
  round_to_trit x ∈ ({-1, 0, 1} : Set ℤ) := by
  unfold round_to_trit
  split_ifs <;> simp (config := {decide := true})

lemma round_to_trit_error (x : ℚ) (hx : |x| ≤ (3 : ℚ) / 2) :
  |x - round_to_trit x| ≤ (1 : ℚ) / 2 := by
  unfold round_to_trit
  split_ifs
  · -- x < -1/2, round = -1
    rw [abs_le]
    have h : -(3 : ℚ) / 2 ≤ x := (abs_le.mp hx).1
    constructor <;> linarith
  · -- -1/2 ≤ x < 1/2, round = 0
    rw [abs_le]
    constructor <;> linarith
  · -- x ≥ 1/2, round = 1
    rw [abs_le]
    have h : x ≤ (3 : ℚ) / 2 := (abs_le.mp hx).2
    constructor <;> linarith

/-- Algorithme de division en base 3 équilibrée (récurrence descendante). -/
def div_balanced_ternary_aux : ℕ → ℤ → ℤ → ℤ × ℤ
| 0, R, B =>
  let q := round_to_trit ((R : ℚ) / (B : ℚ))
  (q, R - q * B)
| i + 1, R, B =>
  let q := round_to_trit ((R : ℚ) / ((B : ℚ) * (3 : ℚ) ^ (i + 1)))
  let R' := R - q * B * (3 : ℤ) ^ (i + 1)
  let (Q_rest, R_final) := div_balanced_ternary_aux i R' B
  (q * (3 : ℤ) ^ (i + 1) + Q_rest, R_final)

def div_balanced_ternary (A B : ℤ) (k : ℕ) : ℤ × ℤ :=
  div_balanced_ternary_aux k A B

/-- Lemme d'étape : si l'invariant tient à l'entrée, il tient à la sortie. -/
lemma step_bound (R B : ℤ) (i : ℕ) (hB : B > 0)
  (hinv : 2 * Int.natAbs R ≤ B * 3 ^ (i + 1)) :
  let q := round_to_trit ((R : ℚ) / ((B : ℚ) * 3 ^ i))
  let R' := R - q * B * (3 : ℤ) ^ i
  2 * Int.natAbs R' ≤ B * 3 ^ i ∧ q ∈ ({-1, 0, 1} : Set ℤ) := by
  intro q R'
  have hBpos : (0 : ℚ) < B := by exact_mod_cast hB
  have h3pos : (0 : ℚ) < (3 : ℚ) ^ i := by positivity
  have hdenom_pos : (0 : ℚ) < (B : ℚ) * 3 ^ i := by positivity
  have hdenom_ne : (B : ℚ) * 3 ^ i ≠ 0 := by positivity
  -- Montrer |R / (B * 3^i)| ≤ 3/2
  have h1 : |((R : ℚ) / ((B : ℚ) * 3 ^ i))| ≤ (3 : ℚ) / 2 := by
    have h2 : (2 : ℚ) * |(R : ℚ)| ≤ (B : ℚ) * 3 ^ (i + 1) := by
      have h3 : (2 * Int.natAbs R : ℤ) ≤ B * 3 ^ (i + 1) := by exact_mod_cast hinv
      have h4 : (2 * Int.natAbs R : ℚ) ≤ (B * 3 ^ (i + 1) : ℚ) := by exact_mod_cast h3
      have h5 : (Int.natAbs R : ℚ) = |(R : ℚ)| := by simp [Int.cast_abs]
      simpa [h5, ← mul_assoc, mul_comm] using h4
    calc
      |((R : ℚ) / ((B : ℚ) * 3 ^ i))| = |(R : ℚ)| / ((B : ℚ) * 3 ^ i) := by
        rw [abs_div, abs_of_pos hdenom_pos]
      _ ≤ ((B : ℚ) * 3 ^ (i + 1) / 2) / ((B : ℚ) * 3 ^ i) := by
        gcongr
        linarith
      _ = (3 : ℚ) / 2 := by
        have h6 : (3 : ℚ) ^ (i + 1) = 3 * (3 : ℚ) ^ i := by simp [pow_succ]
        rw [h6]
        field_simp [hdenom_ne]
        ring
  -- q est un trit
  have h2 : q ∈ ({-1, 0, 1} : Set ℤ) := round_to_trit_mem _ h1
  -- Erreur d'arrondi ≤ 1/2
  have h3 : |((R : ℚ) / ((B : ℚ) * 3 ^ i)) - q| ≤ (1 : ℚ) / 2 :=
    round_to_trit_error _ h1
  -- |R - q * B * 3^i| ≤ B * 3^i / 2
  have h4 : |(R : ℚ) - (q : ℚ) * B * (3 : ℤ) ^ i| ≤ (B : ℚ) * (3 : ℤ) ^ i / 2 := by
    have h5 : |(R : ℚ) - (q : ℚ) * B * (3 : ℤ) ^ i| =
        ((B : ℚ) * (3 : ℤ) ^ i) * |((R : ℚ) / ((B : ℚ) * 3 ^ i)) - q| := by
      calc
        |(R : ℚ) - (q : ℚ) * B * (3 : ℤ) ^ i| =
            |((B : ℚ) * (3 : ℤ) ^ i) * (((R : ℚ) / ((B : ℚ) * 3 ^ i)) - q)| := by
          congr 1
          field_simp [hdenom_ne]
          ring
        _ = |(B : ℚ) * (3 : ℤ) ^ i| * |((R : ℚ) / ((B : ℚ) * 3 ^ i)) - q| := by
          rw [abs_mul]
        _ = ((B : ℚ) * (3 : ℤ) ^ i) * |((R : ℚ) / ((B : ℚ) * 3 ^ i)) - q| := by
          congr 1
          rw [abs_of_pos]
          positivity
    rw [h5]
    have h6 : ((B : ℚ) * (3 : ℤ) ^ i : ℚ) ≥ 0 := by positivity
    gcongr
    exact h3
  -- Conversion en entier : 2 * |R'| ≤ B * 3^i
  have h5 : 2 * Int.natAbs R' ≤ B * 3 ^ i := by
    have h6 : (R' : ℚ) = (R : ℚ) - (q : ℚ) * B * (3 : ℤ) ^ i := by
      simp only [R']
      norm_cast
      ring
    have h7 : |(R' : ℚ)| ≤ (B : ℚ) * (3 : ℤ) ^ i / 2 := by
      simpa [h6] using h4
    have h8 : (2 * Int.natAbs R' : ℚ) ≤ (B * 3 ^ i : ℚ) := by
      have h9 : (Int.natAbs R' : ℚ) = |(R' : ℚ)| := by simp [Int.cast_abs]
      calc
        (2 * Int.natAbs R' : ℚ) = 2 * |(R' : ℚ)| := by rw [h9]
        _ ≤ 2 * ((B : ℚ) * (3 : ℤ) ^ i / 2) := by gcongr
        _ = (B : ℚ) * (3 : ℤ) ^ i := by ring
        _ = (B * 3 ^ i : ℚ) := by norm_cast
    exact_mod_cast h8
  exact ⟨h5, h2⟩

/-- Spécification de l'algorithme auxiliaire. -/
lemma div_balanced_ternary_aux_spec (R B : ℤ) (k : ℕ) (hB : B > 0)
  (hinv : 2 * Int.natAbs R ≤ B * 3 ^ (k + 1)) :
  let (Q, R_final) := div_balanced_ternary_aux k R B
  R = Q * B + R_final ∧
  2 * Int.natAbs R_final ≤ B ∧
  Int.natAbs Q ≤ (3 ^ (k + 1) - 1) / 2 := by
  induction k with
  | zero =>
    simp only [div_balanced_ternary_aux]
    let q := round_to_trit ((R : ℚ) / (B : ℚ))
    have h1 : 2 * Int.natAbs R ≤ B * 3 := by
      simpa [pow_one, mul_comm] using hinv
    have h2 := step_bound R B 0 hB h1
    simp only [pow_zero, mul_one] at h2
    let R_final := R - q * B
    have h3 : 2 * Int.natAbs R_final ≤ B := h2.1
    have h4 : q ∈ ({-1, 0, 1} : Set ℤ) := h2.2
    have h5 : Int.natAbs q ≤ 1 := by
      simp only [Set.mem_insert_iff, Set.mem_singleton_iff] at h4
      rcases h4 with (hq | hq | hq) <;> simp [hq]
    have h6 : Int.natAbs q ≤ (3 - 1) / 2 := by
      norm_num
      exact h5
    have h7 : R = q * B + R_final := by
      simp only [R_final]
      ring
    exact ⟨h7, h3, h6⟩
  | succ k ih =>
    simp only [div_balanced_ternary_aux]
    let q := round_to_trit ((R : ℚ) / ((B : ℚ) * 3 ^ (k + 1)))
    have h1 := step_bound R B (k + 1) hB hinv
    let R' := R - q * B * (3 : ℤ) ^ (k + 1)
    have h2 : 2 * Int.natAbs R' ≤ B * 3 ^ (k + 1) := h1.1
    have h3 : q ∈ ({-1, 0, 1} : Set ℤ) := h1.2
    have ih' := ih hB h2
    let (Q_rest, R_final) := div_balanced_ternary_aux k R' B
    have h4 : R' = Q_rest * B + R_final := ih'.1
    have h5 : 2 * Int.natAbs R_final ≤ B := ih'.2.1
    have h6 : Int.natAbs Q_rest ≤ (3 ^ (k + 1) - 1) / 2 := ih'.2.2
    have h7 : Int.natAbs q ≤ 1 := by
      simp only [Set.mem_insert_iff, Set.mem_singleton_iff] at h3
      rcases h3 with (hq | hq | hq) <;> simp [hq]
    have h8 : R = (q * (3 : ℤ) ^ (k + 1) + Q_rest) * B + R_final := by
      calc
        R = q * B * (3 : ℤ) ^ (k + 1) + R' := by
          simp only [R']
          ring
        _ = q * B * (3 : ℤ) ^ (k + 1) + (Q_rest * B + R_final) := by rw [h4]
        _ = (q * (3 : ℤ) ^ (k + 1) + Q_rest) * B + R_final := by ring
    have h9 : Int.natAbs (q * (3 : ℤ) ^ (k + 1) + Q_rest) ≤ (3 ^ (k + 2) - 1) / 2 := by
      have h10 : Int.natAbs (q * (3 : ℤ) ^ (k + 1) + Q_rest) ≤
          Int.natAbs (q * (3 : ℤ) ^ (k + 1)) + Int.natAbs Q_rest := by
        apply Int.natAbs_add_le
      have h11 : Int.natAbs (q * (3 : ℤ) ^ (k + 1)) = Int.natAbs q * 3 ^ (k + 1) := by
        simp [Int.natAbs_mul]
      rw [h11] at h10
      have h12 : Int.natAbs q * 3 ^ (k + 1) + Int.natAbs Q_rest ≤
          1 * 3 ^ (k + 1) + (3 ^ (k + 1) - 1) / 2 := by
        gcongr
      have h13 : 1 * 3 ^ (k + 1) + (3 ^ (k + 1) - 1) / 2 = (3 ^ (k + 2) - 1) / 2 := by
        have h14 : 3 ^ (k + 2) = 3 * 3 ^ (k + 1) := by simp [pow_succ, mul_assoc]
        rw [h14]
        have h15 : 3 ^ (k + 1) > 0 := by positivity
        have h16 : (3 ^ (k + 1) - 1) % 2 = 0 := by
          have h17 : 3 ^ (k + 1) % 2 = 1 := by
            induction k with
            | zero => norm_num
            | succ k ih => simp [pow_succ, Nat.mul_mod, ih]; omega
          omega
        have h17 : 3 * 3 ^ (k + 1) - 1 = 2 * 3 ^ (k + 1) + (3 ^ (k + 1) - 1) := by omega
        rw [h17]
        have h18 : (2 * 3 ^ (k + 1) + (3 ^ (k + 1) - 1)) / 2 =
            3 ^ (k + 1) + (3 ^ (k + 1) - 1) / 2 := by
          have h19 : 2 * 3 ^ (k + 1) / 2 = 3 ^ (k + 1) := by omega
          omega
        omega
      omega
    exact ⟨h8, h5, h9⟩

/-- Théorème principal : l'algorithme termine, produit des trits, et satisfait la spécification. -/
theorem enonce (A B : ℤ) (k : ℕ) (hB : B > 0) (hk : 2 * Int.natAbs A ≤ B * 3 ^ (k + 1)) :
  let (Q, R) := div_balanced_ternary A B k
  A = Q * B + R ∧
  Int.natAbs R ≤ B / 2 ∧
  Int.natAbs Q ≤ (3 ^ (k + 1) - 1) / 2 := by
  have h1 := div_balanced_ternary_aux_spec A B k hB hk
  simp only at h1
  have h2 : Int.natAbs R ≤ B / 2 := by
    have h3 : 2 * Int.natAbs R ≤ B := h1.2.1
    omega
  exact ⟨h1.1, h2, h1.2.2⟩