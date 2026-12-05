import Mathlib

/-- Un trit est un entier dans {-1, 0, 1}. -/
abbrev Trit := {x : ℤ // -1 ≤ x ∧ x ≤ 1}

/-- Valeur entière d'un trit. -/
def tritVal (t : Trit) : ℤ := t.1

/-- Un mot = suite finie de trits. Position 0 = tête = poids fort. -/
abbrev Word := List Trit

/-- Valeur entière d'un mot en ternaire équilibré.
    V([]) = 0 ; V(h :: ts) = tritVal(h) * 3^|ts| + V(ts).
    Le trit en position i (0 = tête) a pour poids 3^(|w|-1-i). -/
noncomputable def V : Word → ℤ
  | []      => 0
  | h :: ts => tritVal h * (3 : ℤ) ^ ts.length + V ts

/-- Digit en position n (0 = tête, poids fort). -/
noncomputable def digitAt : Word → ℕ → ℤ
  | [],     _     => 0
  | h :: _, 0     => tritVal h
  | _ :: ts, n+1  => digitAt ts n

/-- j est le plus petit indice de liste avec digitAt w j ≠ 0
    (ce qui correspond au « plus grand indice j » du livre,
    car position 0 = poids fort). Tous les indices avant j
    (poids plus forts) sont nuls. -/
def IsLeadingIndex (w : Word) (j : ℕ) : Prop :=
  digitAt w j ≠ 0 ∧ ∀ k < j, digitAt w k = 0

/-- Fonction signe : -1, 0 ou 1. -/
def sgn (x : ℤ) : ℤ := if x < 0 then -1 else if x = 0 then 0 else 1

/-- Borne supérieure pour la valeur, évite l'usage de valeurs absolues. -/
def M (n : ℕ) : ℤ := (3^n - 1) / 2

lemma pow3_eq_M (n : ℕ) : (3 : ℤ) ^ n = 2 * M n + 1 := by
  have h_mod : (3 : ℤ) ^ n % 2 = 1 := by
    induction n with
    | zero => norm_num
    | succ n ih => 
      simp [pow_succ, Int.mul_emod, ih]
      norm_num
  have h_div : 2 ∣ (3 : ℤ) ^ n - 1 := by
    rw [Int.dvd_iff_emod_eq_zero]
    have h : (3 : ℤ) ^ n % 2 = 1 := h_mod
    omega
  have h2 : 2 * ((3 ^ n - 1) / 2) = (3 : ℤ) ^ n - 1 := by
    rw [mul_comm]
    exact Int.ediv_mul_cancel h_div
  simp [M]
  omega

lemma M_succ (n : ℕ) : M (n + 1) = 3 * M n + 1 := by
  simp [M, pow_succ]
  apply Int.ediv_eq_of_eq_mul_right (by norm_num : (2 : ℤ) ≠ 0)
  have h1 : (3 : ℤ) ^ (n + 1) = 3 * (3 : ℤ) ^ n := by rw [pow_succ]
  rw [h1]
  have h2 := pow3_eq_M n
  ring_nf at h2 ⊢
  omega

/-- Lemme auxiliaire : -M(|ts|) ≤ V(ts) ≤ M(|ts|). -/
theorem V_bounds (w : Word) : -M w.length ≤ V w ∧ V w ≤ M w.length := by
  induction w with
  | nil => simp [V, M]; norm_num
  | cons h ts ih =>
      have h_trit : -1 ≤ tritVal h ∧ tritVal h ≤ 1 := by
        rcases h with ⟨val, hl, hu⟩; simp only [tritVal]; exact ⟨hl, hu⟩
      constructor
      · calc
          -(M (ts.length + 1)) = -(3 * M ts.length + 1) := by rw [M_succ]
          _ = - (2 * M ts.length + 1) - M ts.length := by ring
          _ = - (3 : ℤ) ^ ts.length - M ts.length := by rw [pow3_eq_M]
          _ ≤ tritVal h * (3 : ℤ) ^ ts.length + V ts := by
            have h1 : - (3 : ℤ) ^ ts.length ≤ tritVal h * (3 : ℤ) ^ ts.length := by
              nlinarith [h_trit.1, pow_pos (by norm_num : (0 : ℤ) < 3) ts.length]
            nlinarith [ih.1]
          _ = V (h :: ts) := by simp [V]
      · calc
          V (h :: ts) = tritVal h * (3 : ℤ) ^ ts.length + V ts := by simp [V]
          _ ≤ 1 * (3 : ℤ) ^ ts.length + M ts.length := by
            have h1 : tritVal h * (3 : ℤ) ^ ts.length ≤ 1 * (3 : ℤ) ^ ts.length := by
              nlinarith [h_trit.2, pow_pos (by norm_num : (0 : ℤ) < 3) ts.length]
            nlinarith [ih.2]
          _ = (3 : ℤ) ^ ts.length + M ts.length := by ring
          _ = 2 * M ts.length + 1 + M ts.length := by rw [pow3_eq_M]
          _ = 3 * M ts.length + 1 := by ring
          _ = M (ts.length + 1) := by rw [M_succ]

/-- Corollaire (lecture du signe) : si j est l'indice du premier trit non nul
    en partant du poids fort, alors sgn(V(w)) = sgn(digitAt w j). -/
theorem enonce (w : Word) (j : ℕ) (hj : IsLeadingIndex w j) :
    sgn (V w) = sgn (digitAt w j) := by
  induction w generalizing j with
  | nil =>
      rcases hj with ⟨h0, _⟩
      simp [digitAt] at h0
  | cons h ts ih =>
      rcases hj with ⟨h0, hall⟩
      have hd0 : digitAt (h :: ts) 0 = tritVal h := rfl
      have hdS : ∀ n, digitAt (h :: ts) (n + 1) = digitAt ts n := fun n => rfl
      by_cases hj0 : j = 0
      · -- j = 0 : le trit de tête est non nul, c'est le premier non nul.
        subst hj0
        have hnz : tritVal h ≠ 0 := by simpa [hd0] using h0
        have hb : -M ts.length ≤ V ts ∧ V ts ≤ M ts.length := V_bounds ts
        have hV : V (h :: ts) = tritVal h * (3 : ℤ) ^ ts.length + V ts := by simp [V]
        have p_eq := pow3_eq_M ts.length
        have h_trit_val : tritVal h = 1 ∨ tritVal h = -1 := by
          rcases h with ⟨val, hl, hu⟩
          simp only [tritVal] at *
          have h_ne_zero : val ≠ 0 := by
            intro h_eq
            apply hnz
            simp [h_eq, hd0]
          omega
        rcases h_trit_val with (h_eq_1 | h_eq_m1)
        · -- tritVal h = 1
          have hV_pos : V (h :: ts) > 0 := by
            rw [hV, h_eq_1]
            have h1 : (1 : ℤ) * (3 : ℤ) ^ ts.length = 2 * M ts.length + 1 := by rw [p_eq]; ring
            rw [h1]
            nlinarith [hb.1]
          have h_sgn_V : sgn (V (h :: ts)) = 1 := by
            unfold sgn
            rw [ite_eq_right (by linarith : ¬V (h :: ts) < 0)]
            rw [ite_eq_right (by linarith : V (h :: ts) ≠ 0)]
            rfl
          have h_sgn_d : sgn (digitAt (h :: ts) 0) = 1 := by
            rw [hd0, h_eq_1]
            unfold sgn; norm_num
          rw [h_sgn_V, h_sgn_d]
        · -- tritVal h = -1
          have hV_neg : V (h :: ts) < 0 := by
            rw [hV, h_eq_m1]
            have h1 : (-1 : ℤ) * (3 : ℤ) ^ ts.length = -(2 * M ts.length + 1) := by rw [p_eq]; ring
            rw [h1]
            nlinarith [hb.2]
          have h_sgn_V : sgn (V (h :: ts)) = -1 := by
            unfold sgn
            rw [ite_eq_left (by linarith : V (h :: ts) < 0)]
          have h_sgn_d : sgn (digitAt (h :: ts) 0) = -1 := by
            rw [hd0, h_eq_m1]
            unfold sgn; norm_num
          rw [h_sgn_V, h_sgn_d]
      · -- j > 0 : le trit de tête est nul.
        have hjpos : j > 0 := by omega
        obtain ⟨j', rfl⟩ : ∃ j', j = j' + 1 := by omega
        have hh : tritVal h = 0 := by
          have h_hall_0 : digitAt (h :: ts) 0 = 0 := hall 0 (by omega)
          simpa [hd0] using h_hall_0
        have hV0 : V (h :: ts) = V ts := by simp [V, hh]
        have hlead : IsLeadingIndex ts j' := by
          constructor
          · have h_eq : digitAt ts j' = digitAt (h :: ts) (j' + 1) := by rw [hdS]
            rw [h_eq]; exact h0
          · intro k hk
            have h_eq : digitAt ts k = digitAt (h :: ts) (k + 1) := by rw [hdS]
            rw [h_eq]; exact hall (k + 1) (by omega)
        have hIH := ih j' hlead
        rw [hV0]
        have h_dig : digitAt (h :: ts) (j' + 1) = digitAt ts j' := hdS j'
        rw [h_dig]
        exact hIH