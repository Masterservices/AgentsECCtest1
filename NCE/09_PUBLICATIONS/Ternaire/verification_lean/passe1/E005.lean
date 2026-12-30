import Mathlib

/-- Un trit du système ternaire équilibré : T = -1, Z = 0, P = +1. -/
inductive Trit where
  | T : Trit
  | Z : Trit
  | P : Trit
  deriving DecidableEq

/-- Valeur entière d'un trit. -/
def Trit.val : Trit → ℤ
  | T => -1
  | Z => 0
  | P => 1

lemma Trit.val_bounds (t : Trit) : -1 ≤ t.val ∧ t.val ≤ 1 := by
  cases t <;> simp [Trit.val]

lemma Trit.val_inj {a b : Trit} : a.val = b.val ↔ a = b := by
  cases a <;> cases b <;> simp [Trit.val]

/-- Ordre sur les trits hérité de ℤ. -/
instance : LT Trit := ⟨fun a b => a.val < b.val⟩
instance : LE Trit := ⟨fun a b => a.val ≤ b.val⟩

instance (a b : Trit) : Decidable (a < b) :=
  inferInstanceAs (Decidable (a.val < b.val))

instance (a b : Trit) : Decidable (a ≤ b) :=
  inferInstanceAs (Decidable (a.val ≤ b.val))

lemma Trit.lt_iff_val_lt {a b : Trit} : a < b ↔ a.val < b.val := Iff.rfl
lemma Trit.le_iff_val_le {a b : Trit} : a ≤ b ↔ a.val ≤ b.val := Iff.rfl

lemma Trit.val_diff_pos {a b : Trit} (h : a < b) : 1 ≤ b.val - a.val := by
  cases a <;> cases b <;> simp [Trit.val] at h ⊢

lemma Trit.val_diff_bounded (a b : Trit) : -2 ≤ b.val - a.val ∧ b.val - a.val ≤ 2 := by
  have ha := a.val_bounds
  have hb := b.val_bounds
  omega

/-- Une séquence de k trits, indexée de 0 (poids faible) à k-1 (poids fort). -/
def TritSeq (k : ℕ) := Fin k → Trit

@[ext]
lemma TritSeq.ext {k : ℕ} {a b : TritSeq k} (h : ∀ i, a i = b i) : a = b :=
  funext h

/-- Valeur numérique d'une séquence : V(a) = ∑ᵢ aᵢ · 3ⁱ. -/
noncomputable def TritSeq.val {k : ℕ} (a : TritSeq k) : ℤ :=
  ∑ i : Fin k, (a i).val * (3 : ℤ) ^ (i : ℕ)

/-- Ordre lexicographique du poids fort au poids faible. -/
def TritSeq.lexLt {k : ℕ} (a b : TritSeq k) : Prop :=
  ∃ j : Fin k, (∀ i : Fin k, j < i → a i = b i) ∧ a j < b j

-- Décomposition head (poids fort, indice k) / tail (poids faibles, indices 0..k-1)
def TritSeq.head {k : ℕ} (a : TritSeq (k + 1)) : Trit :=
  a ⟨k, Nat.lt_succ_self k⟩

def TritSeq.tail {k : ℕ} (a : TritSeq (k + 1)) : TritSeq k :=
  fun i => a ⟨i.val, Nat.lt_trans i.is_lt (Nat.lt_succ_self k)⟩

lemma TritSeq.tail_eq_castSucc {k : ℕ} (a : TritSeq (k + 1)) (i : Fin k) :
    a.tail i = a (Fin.castSucc i) := by
  simp only [TritSeq.tail, Fin.castSucc]
  congr
  apply Fin.ext
  simp

lemma TritSeq.head_eq_last {k : ℕ} (a : TritSeq (k + 1)) :
    a.head = a (Fin.last k) := by
  simp only [TritSeq.head, Fin.last]

lemma TritSeq.val_succ {k : ℕ} (a : TritSeq (k + 1)) :
    TritSeq.val a = TritSeq.val a.tail + (a.head).val * (3 : ℤ) ^ k := by
  simp only [TritSeq.val]
  rw [Fin.sum_univ_castSucc]
  rw [TritSeq.head_eq_last]
  congr 1
  · apply Finset.sum_congr rfl
    intro i _
    have h_cast_val : ((Fin.castSucc i) : ℕ) = (i : ℕ) := by simp [Fin.castSucc]
    rw [h_cast_val]
    rw [← TritSeq.tail_eq_castSucc]
  · simp [Fin.last]

/-- Lemme clé : la somme géométrique 2·∑_{i<j} 3^i = 3^j - 1. -/
lemma geom_sum_three (j : ℕ) : 2 * (∑ i in Finset.range j, (3 : ℤ) ^ i) = (3 : ℤ) ^ j - 1 := by
  induction j with
  | zero => simp
  | succ j ih =>
    rw [Finset.sum_range_succ, ih]
    ring

/-- Réindexation : somme sur Fin k = somme sur range k. -/
lemma sum_fin_eq_sum_range {k : ℕ} (f : ℕ → ℤ) :
    ∑ i : Fin k, f i.val = ∑ i in Finset.range k, f i := by
  induction k with
  | zero => simp
  | succ k ih =>
    rw [Fin.sum_univ_castSucc, Finset.sum_range_succ]
    congr 1
    · have h : (∑ i : Fin k, f (Fin.castSucc i).val) = ∑ i : Fin k, f i.val := by
        apply Finset.sum_congr rfl
        intro i _
        simp [Fin.castSucc]
      rw [h, ih]
    · simp [Fin.last]

/-- Si le poids fort de a est strictement inférieur à celui de b, alors V(a) < V(b). -/
lemma val_lt_of_head_lt {k : ℕ} (a b : TritSeq (k + 1)) (h : a.head < b.head) :
    TritSeq.val a < TritSeq.val b := by
  have h_head_diff : 1 ≤ (b.head).val - (a.head).val := Trit.val_diff_pos h
  have h_tail_bound : TritSeq.val a.tail - TritSeq.val b.tail ≤ (3 : ℤ) ^ k - 1 := by
    calc
      TritSeq.val a.tail - TritSeq.val b.tail
        = ∑ i : Fin k, ((a.tail i).val - (b.tail i).val) * (3 : ℤ) ^ (i : ℕ) := by
          simp [TritSeq.val, Finset.sum_sub_distrib, sub_mul]
      _ ≤ ∑ i : Fin k, 2 * (3 : ℤ) ^ (i : ℕ) := by
        apply Finset.sum_le_sum
        intro i _
        have hb := Trit.val_diff_bounded (b.tail i) (a.tail i)
        have hpos : (0 : ℤ) < (3 : ℤ) ^ (i : ℕ) := by positivity
        nlinarith
      _ = 2 * ∑ i : Fin k, (3 : ℤ) ^ (i : ℕ) := by
        rw [Finset.mul_sum]
      _ = 2 * ∑ i in Finset.range k, (3 : ℤ) ^ i := by
        congr 1
        exact (sum_fin_eq_sum_range (fun i => (3 : ℤ) ^ i)).symm
      _ = (3 : ℤ) ^ k - 1 := by
        rw [geom_sum_three]
  have h_diff : TritSeq.val b - TritSeq.val a ≥ 1 := by
    calc
      TritSeq.val b - TritSeq.val a
        = ((b.head).val - (a.head).val) * (3 : ℤ) ^ k + (TritSeq.val b.tail - TritSeq.val a.tail) := by
          rw [TritSeq.val_succ a, TritSeq.val_succ b]
          ring
      _ ≥ 1 * (3 : ℤ) ^ k + (TritSeq.val b.tail - TritSeq.val a.tail) := by
        have hpos : (0 : ℤ) ≤ (3 : ℤ) ^ k := by positivity
        have h_mul : (1 : ℤ) * (3 : ℤ) ^ k ≤ ((b.head).val - (a.head).val) * (3 : ℤ) ^ k := by
          nlinarith
        nlinarith
      _ = (3 : ℤ) ^ k + (TritSeq.val b.tail - TritSeq.val a.tail) := by ring
      _ = (3 : ℤ) ^ k - (TritSeq.val a.tail - TritSeq.val b.tail) := by ring
      _ ≥ (3 : ℤ) ^ k - ((3 : ℤ) ^ k - 1) := by
        have : TritSeq.val a.tail - TritSeq.val b.tail ≤ (3 : ℤ) ^ k - 1 := h_tail_bound
        nlinarith
      _ = 1 := by ring
  linarith

/-- Décomposition de lexLt pour k+1 en fonction du poids fort. -/
lemma TritSeq.lexLt_succ {k : ℕ} (a b : TritSeq (k + 1)) :
    TritSeq.lexLt a b ↔
      (a.head < b.head) ∨ (a.head = b.head ∧ TritSeq.lexLt a.tail b.tail) := by
  constructor
  · rintro ⟨j, h_eq, h_lt⟩
    by_cases hj : j = Fin.last k
    · left
      rw [hj] at h_lt
      simpa [TritSeq.head, Fin.last] using h_lt
    · right
      have h_j_val_lt_k : j.val < k := by
        have h_j_le_last : j ≤ Fin.last k := Fin.le_last j
        have h_j_lt_last : j.val < (Fin.last k).val := by
          have : j < Fin.last k := Ne.lt_of_le hj h_j_le_last
          exact this
        simpa [Fin.last] using h_j_lt_last
      let j' : Fin k := ⟨j.val, h_j_val_lt_k⟩
      have h_head_eq : a.head = b.head := by
        have h_j_lt_last : j.val < k := h_j_val_lt_k
        simpa [TritSeq.head, Fin.last] using h_eq (Fin.last k) (by omega)
      constructor
      · exact h_head_eq
      · refine ⟨j', ?_, ?_⟩
        · intro i hi
          have h_j_lt_i : j.val < i.val := by
            simpa [Fin.lt_def, j'] using hi
          let i_cast : Fin (k + 1) := ⟨i.val, Nat.lt_trans i.is_lt (Nat.lt_succ_self k)⟩
          have h_j_lt_i_cast : j.val < i_cast.val := h_j_lt_i
          have h_eq_i : a i_cast = b i_cast := h_eq i_cast (by omega)
          have h_ai : a.tail i = a i_cast := by
            simp only [TritSeq.tail, i_cast]
            congr
            apply Fin.ext
            simp
          have h_bi : b.tail i = b i_cast := by
            simp only [TritSeq.tail, i_cast]
            congr
            apply Fin.ext
            simp
          rw [h_ai, h_bi]
          exact h_eq_i
        · have h_aj : a.tail j' = a j := by
            simp only [TritSeq.tail, j']
            congr
            apply Fin.ext
            simp
          have h_bj : b.tail j' = b j := by
            simp only [TritSeq.tail, j']
            congr
            apply Fin.ext
            simp
          rw [h_aj, h_bj]
          exact h_lt
  · rintro (h_head_lt | ⟨h_head_eq, h_tail_lex⟩)
    · refine ⟨Fin.last k, ?_, ?_⟩
      · intro i hi
        have h1 : i.val < k + 1 := i.is_lt
        have h2 : (Fin.last k).val < i.val := by
          exact hi
        simp [Fin.last] at h2
        omega
      · simpa [TritSeq.head, Fin.last] using h_head_lt
    · obtain ⟨j', h_eq_tail, h_lt⟩ := h_tail_lex
      let j : Fin (k + 1) := ⟨j'.val, Nat.lt_succ_of_lt j'.is_lt⟩
      refine ⟨j, ?_, ?_⟩
      · intro i hi
        by_cases hi_last : i = Fin.last k
        · subst hi_last
          simpa [TritSeq.head, Fin.last] using h_head_eq
        · have h_i_val_lt_k : i.val < k := by
            have h_i_le_last : i ≤ Fin.last k := Fin.le_last i
            have h_i_lt_last : i.val < (Fin.last k).val := by
              have : i < Fin.last k := Ne.lt_of_le hi_last h_i_le_last
              exact this
            simpa [Fin.last] using h_i_lt_last
          let i' : Fin k := ⟨i.val, h_i_val_lt_k⟩
          have h_j_lt_i' : j'.val < i'.val := by
            have : j.val < i.val := by
              exact hi
            simpa [j, j', i'] using this
          have h_eq : a.tail i' = b.tail i' := h_eq_tail i' (by omega)
          let i_cast : Fin (k + 1) := ⟨i.val, Nat.lt_trans i.is_lt (Nat.lt_succ_self k)⟩
          have h_ai : a i = a.tail i' := by
            simp only [TritSeq.tail, i']
            congr
            apply Fin.ext
            simp
          have h_bi : b i = b.tail i' := by
            simp only [TritSeq.tail, i']
            congr
            apply Fin.ext
            simp
          rw [h_ai, h_bi]
          exact h_eq
      · have h_aj : a j = a.tail j' := by
          simp only [TritSeq.tail, j, j']
          congr
          apply Fin.ext
          simp
        have h_bj : b j = b.tail j' := by
          simp only [TritSeq.tail, j, j']
          congr
          apply Fin.ext
          simp
        rw [h_aj, h_bj]
        exact h_lt

theorem enonce {k : ℕ} (a b : TritSeq k) :
    TritSeq.lexLt a b ↔ TritSeq.val a < TritSeq.val b := by
  induction k with
  | zero =>
    simp only [TritSeq.lexLt, TritSeq.val]
    constructor
    · rintro ⟨j, _, _⟩
      exact Fin.elim0 j
    · intro h
      simp only [Finset.sum_empty] at h
      linarith
  | succ k ih =>
    rw [TritSeq.lexLt_succ]
    by_cases h_head : a.head = b.head
    · have h_val_iff : TritSeq.val a < TritSeq.val b ↔ TritSeq.val a.tail < TritSeq.val b.tail := by
        rw [TritSeq.val_succ a, TritSeq.val_succ b]
        simp only [h_head]
        exact Int.add_lt_add_iff_right
      rw [h_val_iff]
      constructor
      · rintro (h_false | ⟨h_eq, h_lex⟩)
        · have h_val : (a.head).val < (b.head).val := Trit.lt_iff_val_lt.mp h_false
          simp only [h_head] at h_val
          omega
        · exact (ih a.tail b.tail).mp h_lex
      · intro h_val
        have h_lex : TritSeq.lexLt a.tail b.tail := (ih a.tail b.tail).mpr h_val
        right
        exact ⟨h_head, h_lex⟩
    · have h_lt_or_gt : a.head < b.head ∨ b.head < a.head := by
        have h_val_ne : (a.head).val ≠ (b.head).val := by
          intro h; apply h_head; exact Trit.val_inj.mp h
        have h_val_lt_or_gt : (a.head).val < (b.head).val ∨ (b.head).val < (a.head).val := by
          omega
        cases h_val_lt_or_gt with
        | inl h => left; exact Trit.lt_iff_val_lt.mpr h
        | inr h => right; exact Trit.lt_iff_val_lt.mpr h
      cases h_lt_or_gt with
      | inl h_ab =>
        constructor
        · intro _
          exact val_lt_of_head_lt a b h_ab
        · intro _
          left
          exact h_ab
      | inr h_ba =>
        constructor
        · intro h_lex
          cases h_lex with
          | inl h_head_lt =>
            have h1 := Trit.lt_iff_val_lt.mp h_head_lt
            have h2 := Trit.lt_iff_val_lt.mp h_ba
            omega
          | inr h =>
            exfalso
            exact h_head h.1
        · intro h_val
          have h_val_gt : TritSeq.val b < TritSeq.val a := val_lt_of_head_lt b a h_ba
          linarith