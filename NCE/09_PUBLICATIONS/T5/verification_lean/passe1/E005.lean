import Mathlib

inductive Term : Type
  | var : Nat → Term
  | app : Term → Term → Term
  | abs : Term → Term

def size : Term → Nat
  | .var _ => 1
  | .app M N => 1 + size M + size N
  | .abs M => 1 + size M

lemma size_pos (T : Term) : 1 ≤ size T := by
  induction T <;> simp [size] <;> omega

def liftTerm (c : Nat) : Term → Term
  | .var j => if j ≥ c then .var (j + 1) else .var j
  | .app M N => .app (liftTerm c M) (liftTerm c N)
  | .abs M => .abs (liftTerm (c + 1) M)

def subst (i : Nat) (N : Term) : Term → Term
  | .var j => if j = i then N else if j > i then .var (j - 1) else .var j
  | .app M₁ M₂ => .app (subst i N M₁) (subst i N M₂)
  | .abs M => .abs (subst (i + 1) (liftTerm 0 N) M)

def freeOcc (i : Nat) : Term → Nat
  | .var j => if j = i then 1 else 0
  | .app M N => freeOcc i M + freeOcc i N
  | .abs M => freeOcc (i + 1) M

def linear : Term → Prop
  | .var _ => True
  | .app M N => linear M ∧ linear N
  | .abs M => linear M ∧ freeOcc 0 M = 1

inductive Step : Term → Term → Prop
  | beta (M N : Term) : Step (.app (.abs M) N) (subst 0 N M)
  | appL (M M' N : Term) : Step M M' → Step (.app M N) (.app M' N)
  | appR (M N N' : Term) : Step N N' → Step (.app M N) (.app M N')
  | abs (M M' : Term) : Step M M' → Step (.abs M) (.abs M')

inductive RedSeqLen : Term → Nat → Prop
  | zero (T : Term) : RedSeqLen T 0
  | succ (T T' : Term) (n : Nat) : Step T T' → RedSeqLen T' n → RedSeqLen T (n + 1)

def SN (T : Term) : Prop := Acc (fun T₂ T₁ => Step T₁ T₂) T

lemma size_lift (c : Nat) (T : Term) : size (liftTerm c T) = size T := by
  induction T generalizing c <;> simp [size, liftTerm, *]

lemma freeOcc_lift (i c : Nat) (T : Term) :
    freeOcc i (liftTerm c T) = if i < c then freeOcc i T else if i = c then 0 else freeOcc (i - 1) T := by
  induction T generalizing i c with
  | var j =>
    simp only [freeOcc, liftTerm]
    by_cases hjc : j ≥ c
    · simp [hjc]
      by_cases hic : i < c
      · simp [hic]; have : i ≠ j + 1 := by omega; have : i ≠ j := by omega; simp [*]
      · by_cases hic2 : i = c
        · simp [hic, hic2]; have : j + 1 ≠ c := by omega; simp [*]
        · simp [hic, hic2]; have : (i = j + 1) ↔ (i - 1 = j) := by omega; simp [*]
    · simp [hjc]
      by_cases hic : i < c
      · simp [hic]
      · by_cases hic2 : i = c
        · simp [hic, hic2]; have : j ≠ c := by omega; simp [*]
        · simp [hic, hic2]; have : i ≠ j := by omega; have : i - 1 ≠ j := by omega; simp [*]
  | app M N ihM ihN =>
    simp only [freeOcc, liftTerm]
    by_cases hic : i < c
    · simp [hic, ihM, ihN]
    · by_cases hic2 : i = c
      · simp [hic, hic2, ihM, ihN]
      · simp [hic, hic2, ihM, ihN]
  | abs M ihM =>
    simp only [freeOcc, liftTerm]
    have h := ihM (i + 1) (c + 1)
    by_cases hic : i < c
    · have : i + 1 < c + 1 := by omega
      simp [hic, this] at h ⊢; exact h
    · by_cases hic2 : i = c
      · have : i + 1 = c + 1 := by omega
        simp [hic, hic2, this] at h ⊢; exact h
      · have h1 : ¬(i + 1 < c + 1) := by omega
        have h2 : ¬(i + 1 = c + 1) := by omega
        simp [hic, hic2, h1, h2] at h ⊢; exact h

lemma freeOcc_lift_zero (N : Term) : freeOcc 0 (liftTerm 0 N) = 0 := by
  have h := freeOcc_lift 0 0 N
  simp at h; exact h

lemma freeOcc_lift_succ (j : Nat) (N : Term) : freeOcc (j + 1) (liftTerm 0 N) = freeOcc j N := by
  have h := freeOcc_lift (j + 1) 0 N
  simp at h; exact h

lemma linear_lift (c : Nat) (T : Term) (hT : linear T) : linear (liftTerm c T) := by
  induction T generalizing c with
  | var j => simp [linear, liftTerm]
  | app M N ihM ihN =>
    simp [linear] at hT; simp [linear, liftTerm]
    exact ⟨ihM hT.1, ihN hT.2⟩
  | abs M ihM =>
    simp [linear] at hT; simp [linear, liftTerm]
    constructor
    · exact ihM hT.1
    · have h := freeOcc_lift 0 (c + 1) M
      have : 0 < c + 1 := by omega
      simp [this] at h; rw [h, hT.2]

lemma freeOcc_subst_preserve (k i : Nat) (N M : Term) (hki : k < i) (hN : freeOcc k N = 0) :
    freeOcc k (subst i N M) = freeOcc k M := by
  induction M generalizing k i with
  | var j =>
    by_cases hji : j = i
    · simp [subst, hji, freeOcc, hN]; have : k ≠ i := by omega; simp [*]
    · by_cases hj_gt : j > i
      · simp [subst, hji, hj_gt, freeOcc]
        have : j - 1 ≠ k := by omega; have : j ≠ k := by omega; simp [*]
      · have hj_lt : j < i := by omega
        simp [subst, hji, hj_lt, freeOcc]
  | app M₁ M₂ ih₁ ih₂ => simp [subst, freeOcc, ih₁, ih₂]
  | abs M ih =>
    simp [subst, freeOcc]
    have hki' : k + 1 < i + 1 := by omega
    have hN' : freeOcc (k + 1) (liftTerm 0 N) = 0 := by
      rw [freeOcc_lift_succ k N, hN]
    rw [ih hki' hN']

lemma freeOcc_subst_zero_gen (i k : Nat) (N M : Term) (h : freeOcc i M = 0) :
    freeOcc k (subst i N M) = if k < i then freeOcc k M else freeOcc (k + 1) M := by
  induction M generalizing i k with
  | var j =>
    simp [freeOcc] at h
    by_cases hji : j = i
    · simp [hji] at h
    · by_cases hj_gt : j > i
      · simp [subst, hji, hj_gt, freeOcc]
        by_cases hki : k < i
        · simp [hki]; have : k ≠ j := by omega; have : k ≠ j - 1 := by omega; simp [*]
        · simp [hki]; have : (k = j - 1) ↔ (k + 1 = j) := by omega; simp [*]
      · have hj_lt : j < i := by omega
        simp [subst, hji, hj_lt, freeOcc]
        by_cases hki : k < i
        · simp [hki]
        · simp [hki]; have : k ≠ j := by omega; have : k + 1 ≠ j := by omega; simp [*]
  | app M₁ M₂ ih₁ ih₂ =>
    simp [freeOcc] at h
    have h₁ : freeOcc i M₁ = 0 := by omega
    have h₂ : freeOcc i M₂ = 0 := by omega
    simp [subst, freeOcc, ih₁ h₁, ih₂ h₂]
    by_cases hki : k < i <;> simp [hki]
  | abs M ih =>
    simp [freeOcc] at h; have h' : freeOcc (i + 1) M = 0 := h
    simp [subst, freeOcc]
    have ih' := ih (i + 1) (k + 1) h'
    by_cases hki : k < i
    · have : k + 1 < i + 1 := by omega; simp [hki, this] at ih' ⊢; exact ih'
    · have : ¬(k + 1 < i + 1) := by omega; simp [hki, this] at ih' ⊢; exact ih'

lemma freeOcc_subst_gen (i k : Nat) (N M : Term) (h : freeOcc i M = 1) :
    freeOcc k (subst i N M) = if k < i then freeOcc k M + freeOcc k N else freeOcc (k + 1) M + freeOcc k N := by
  induction M generalizing i k with
  | var j =>
    simp [freeOcc] at h
    by_cases hji : j = i
    · simp [hji] at h; simp [subst, hji, freeOcc]
      by_cases hki : k < i
      · simp [hki]; have : k ≠ i := by omega; simp [*]
      · simp [hki]; have : k + 1 ≠ i := by omega; simp [*]
    · simp [hji] at h; omega
  | app M₁ M₂ ih₁ ih₂ =>
    simp [freeOcc] at h
    have hsum : freeOcc i M₁ + freeOcc i M₂ = 1 := h
    have hcases : (freeOcc i M₁ = 1 ∧ freeOcc i M₂ = 0) ∨ (freeOcc i M₁ = 0 ∧ freeOcc i M₂ = 1) := by omega
    simp [subst, freeOcc]
    rcases hcases with ⟨h₁, h₂⟩ | ⟨h₁, h₂⟩
    · have ih₁' := ih₁ i k h₁
      have h_sub₂ := freeOcc_subst_zero_gen i k N M₂ h₂
      by_cases hki : k < i
      · simp [hki] at ih₁' h_sub₂ ⊢; rw [ih₁', h_sub₂]; omega
      · simp [hki] at ih₁' h_sub₂ ⊢; rw [ih₁', h_sub₂]; omega
    · have ih₂' := ih₂ i k h₂
      have h_sub₁ := freeOcc_subst_zero_gen i k N M₁ h₁
      by_cases hki : k < i
      · simp [hki] at ih₂' h_sub₁ ⊢; rw [h_sub₁, ih₂']; omega
      · simp [hki] at ih₂' h_sub₁ ⊢; rw [h_sub₁, ih₂']; omega
  | abs M ih =>
    simp [freeOcc] at h; have h' : freeOcc (i + 1) M = 1 := h
    simp [subst, freeOcc]
    have ih' := ih (i + 1) (k + 1) h'
    by_cases hki : k < i
    · have hki' : k + 1 < i + 1 := by omega
      simp [hki, hki'] at ih' ⊢
      rw [ih']; simp [freeOcc_lift_succ k N, freeOcc]
    · have hki' : ¬(k + 1 < i + 1) := by omega
      simp [hki, hki'] at ih' ⊢
      rw [ih']; simp [freeOcc_lift_succ k N, freeOcc]

lemma linear_subst_zero (i : Nat) (N M : Term) (h : freeOcc i M = 0) (hM : linear M) :
    linear (subst i N M) := by
  induction M generalizing i with
  | var j => simp [linear]
  | app M₁ M₂ ih₁ ih₂ =>
    simp [linear] at hM ⊢
    simp [freeOcc] at h
    have h₁ : freeOcc i M₁ = 0 := by omega
    have h₂ : freeOcc i M₂ = 0 := by omega
    exact ⟨ih₁ h₁ hM.1, ih₂ h₂ hM.2⟩
  | abs M ih =>
    simp [linear] at hM ⊢
    simp [freeOcc] at h
    have h' : freeOcc (i + 1) M = 0 := h
    constructor
    · exact ih h' hM.1
    · have hi : 0 < i + 1 := by omega
      have hN0 : freeOcc 0 (liftTerm 0 N) = 0 := freeOcc_lift_zero N
      have h0 : freeOcc 0 (subst (i + 1) (liftTerm 0 N) M) = freeOcc 0 M :=
        freeOcc_subst_preserve 0 (i + 1) (liftTerm 0 N) M hi hN0
      rw [h0, hM.2]

lemma linear_subst (i : Nat) (N M : Term) (hN : linear N) (hM : linear M) (hocc : freeOcc i M = 1) :
    linear (subst i N M) := by
  induction M generalizing i with
  | var j =>
    simp [linear] at hocc
    by_cases hj : j = i
    · simp [subst, hj]; exact hN
    · simp [subst, hj]
  | app M₁ M₂ ih₁ ih₂ =>
    simp [linear] at hM hocc ⊢
    have hM1 : linear M₁ := hM.1
    have hM2 : linear M₂ := hM.2
    have hsum : freeOcc i M₁ + freeOcc i M₂ = 1 := hocc
    have hcases : (freeOcc i M₁ = 1 ∧ freeOcc i M₂ = 0) ∨ (freeOcc i M₁ = 0 ∧ freeOcc i M₂ = 1) := by omega
    rcases hcases with ⟨h₁, h₂⟩ | ⟨h₁, h₂⟩
    · have hsub₁ : linear (subst i N M₁) := ih₁ hN hM1 h₁
      have hsub₂ : linear (subst i N M₂) := linear_subst_zero i N M₂ h₂ hM2
      exact ⟨hsub₁, hsub₂⟩
    · have hsub₁ : linear (subst i N M₁) := linear_subst_zero i N M₁ h₁ hM1
      have hsub₂ : linear (subst i N M₂) := ih₂ hN hM2 h₂
      exact ⟨hsub₁, hsub₂⟩
  | abs M ih =>
    simp [linear] at hM hocc ⊢
    have hM_lin : linear M := hM.1
    have hM_occ : freeOcc 0 M = 1 := hM.2
    have hocc' : freeOcc (i + 1) M = 1 := hocc
    constructor
    · have hN_lift : linear (liftTerm 0 N) := linear_lift 0 N hN
      exact ih hN_lift hM_lin hocc'
    · have hi : 0 < i + 1 := by omega
      have hN0 : freeOcc 0 (liftTerm 0 N) = 0 := freeOcc_lift_zero N
      have h0 : freeOcc 0 (subst (i + 1) (liftTerm 0 N) M) = freeOcc 0 M :=
        freeOcc_subst_preserve 0 (i + 1) (liftTerm 0 N) M hi hN0
      rw [h0, hM_occ]

lemma freeOcc_step (k : Nat) (M M' : Term) (hStep : Step M M') (hlin : linear M) :
    freeOcc k M' = freeOcc k M := by
  induction hStep generalizing k with
  | beta M₁ N =>
    simp [linear] at hlin
    have hlin_abs : linear (.abs M₁) := hlin.1
    simp [linear] at hlin_abs
    have hocc : freeOcc 0 M₁ = 1 := hlin_abs.2
    have h1 := freeOcc_subst_gen 0 k N M₁ hocc
    simp [freeOcc] at h1 ⊢
    rw [h1]
    simp [freeOcc]
  | appL M₁ M₁' N h ih =>
    simp [linear] at hlin; simp [freeOcc]
    have ih' := ih k hlin.1; rw [ih']
  | appR M N N' h ih =>
    simp [linear] at hlin; simp [freeOcc]
    have ih' := ih k hlin.2; rw [ih']
  | abs M₁ M₁' h ih =>
    simp [linear] at hlin; simp [freeOcc]
    have ih' := ih (k + 1) hlin.1; exact ih'

lemma linear_step (T T' : Term) (hStep : Step T T') (hT : linear T) : linear T' := by
  induction hStep generalizing T with
  | beta M₁ N =>
    simp [linear] at hT
    have hlin_abs : linear (.abs M₁) := hT.1
    have hlin_N : linear N := hT.2
    simp [linear] at hlin_abs
    have hlin_M₁ : linear M₁ := hlin_abs.1
    have hocc : freeOcc 0 M₁ = 1 := hlin_abs.2
    exact linear_subst 0 N M₁ hlin_N hlin_M₁ hocc
  | appL M M' N h ih =>
    simp [linear] at hT
    have hM' : linear M' := ih M hT.1
    exact ⟨hM', hT.2⟩
  | appR M N N' h ih =>
    simp [linear] at hT
    have hN' : linear N' := ih N hT.2
    exact ⟨hT.1, hN'⟩
  | abs M M' h ih =>
    simp [linear] at hT
    have hM' : linear M' := ih M hT.1
    have hocc : freeOcc 0 M' = freeOcc 0 M := freeOcc_step 0 M M' h hT.1
    rw [hocc, hT.2]
    exact hM'

lemma size_subst_zero (i : Nat) (N M : Term) (h : freeOcc i M = 0) :
    size (subst i N M) = size M := by
  induction M generalizing i with
  | var j =>
    simp [freeOcc] at h
    by_cases hji : j = i
    · simp [hji] at h
    · by_cases hj_gt : j > i
      · simp [subst, size, hji, hj_gt]
      · simp [subst, size, hji, by omega : j < i]
  | app M₁ M₂ ih₁ ih₂ =>
    simp [freeOcc] at h
    have h₁ : freeOcc i M₁ = 0 := by omega
    have h₂ : freeOcc i M₂ = 0 := by omega
    simp [subst, size, ih₁ h₁, ih₂ h₂]
  | abs M ih =>
    simp [freeOcc] at h
    simp [subst, size, ih h, size_lift]

lemma size_subst_one (i : Nat) (N M : Term) (h : freeOcc i M = 1) :
    size (subst i N M) = size M - 1 + size N := by
  induction M generalizing i with
  | var j =>
    simp [freeOcc] at h
    by_cases hji : j = i
    · simp [hji] at h; simp [subst, size, hji]; omega
    · simp [hji] at h; omega
  | app M₁ M₂ ih₁ ih₂ =>
    simp [freeOcc] at h
    have hsum : freeOcc i M₁ + freeOcc i M₂ = 1 := h
    have hcases : (freeOcc i M₁ = 1 ∧ freeOcc i M₂ = 0) ∨ (freeOcc i M₁ = 0 ∧ freeOcc i M₂ = 1) := by omega
    rcases hcases with ⟨h₁, h₂⟩ | ⟨h₁, h₂⟩
    · simp [subst, size, ih₁ h₁, size_subst_zero i N M₂ h₂]; omega
    · simp [subst, size, size_subst_zero i N M₁ h₁, ih₂ h₂]; omega
  | abs M ih =>
    simp [freeOcc] at h; have h' : freeOcc (i + 1) M = 1 := h
    simp [subst, size, ih h', size_lift]
    have hM : size M ≥ 1 := size_pos M
    omega

lemma size_ge_four (T T' : Term) (hStep : Step T T') (hT : linear T) :
    size T ≥ 4 := by
  induction hStep with
  | beta M N =>
    have hM : size M ≥ 1 := size_pos M
    have hN : size N ≥ 1 := size_pos N
    simp [size]; omega
  | appL M M' N h ih =>
    simp [linear] at hT
    have ih' := ih hT.1
    simp [size]; omega
  | appR M N N' h ih =>
    simp [linear] at hT
    have ih' := ih hT.2
    simp [size]; omega
  | abs M M' h ih =>
    simp [linear] at hT
    have ih' := ih hT.1
    simp [size]; omega

lemma size_step (T T' : Term) (hStep : Step T T') (hT : linear T) :
    size T' = size T - 3 := by
  induction hStep with
  | beta M N =>
    simp [linear] at hT
    have hocc : freeOcc 0 M = 1 := (hT.1).2
    have hsize := size_subst_one 0 N M hocc
    simp [size] at hsize ⊢
    have hM : size M ≥ 1 := size_pos M
    have hN : size N ≥ 1 := size_pos N
    omega
  | appL M M' N h ih =>
    simp [linear] at hT
    have ih' := ih hT.1
    simp [size, ih']
    have hM : size M ≥ 4 := size_ge_four M M' h hT.1
    omega
  | appR M N N' h ih =>
    simp [linear] at hT
    have ih' := ih hT.2
    simp [size, ih']
    have hN : size N ≥ 4 := size_ge_four N N' h hT.2
    omega
  | abs M M' h ih =>
    simp [linear] at hT
    have ih' := ih hT.1
    simp [size, ih']
    have hM : size M ≥ 4 := size_ge_four M M' h hT.1
    omega

lemma div3_succ (a : Nat) : (a + 3) / 3 = a / 3 + 1 := by
  rw [Nat.add_comm]
  rw [Nat.add_div (by omega : 0 < 3)]
  simp [Nat.div_self (by omega : 0 < 3)]
  have hmod : a % 3 < 3 := Nat.mod_lt a (by omega)
  have hmod_div : a % 3 / 3 = 0 := Nat.div_eq_of_lt hmod
  simp [hmod_div]
  omega

theorem enonce (T : Term) (hT : linear T) :
    SN T ∧ ∀ (p : Nat), RedSeqLen T p → p ≤ (size T - 1) / 3 := by
  have h_sn : SN T := by
    have h_all_sn : ∀ T : Term, linear T → SN T :=
      WellFounded.fix (measure_wf size) fun T ih hlin =>
        Acc.intro T fun T' hStep =>
          have hlin' : linear T' := linear_step T T' hStep hlin
          have hsize_lt : size T' < size T := by
            have hge : size T ≥ 4 := size_ge_four T T' hStep hlin
            have hs : size T' = size T - 3 := size_step T T' hStep hlin
            omega
          ih T' hsize_lt hlin'
    exact h_all_sn T hT
  have h_bound : ∀ (p : Nat) (T : Term), linear T → RedSeqLen T p → p ≤ (size T - 1) / 3 := by
    intro p
    induction p with
    | zero =>
      intro T hlin hseq
      cases hseq with
      | zero => simp
      | succ => omega
    | succ p ih =>
      intro T hlin hseq
      cases hseq with
      | zero => omega
      | succ T T' n hStep hseq' =>
        have hn : n = p := by omega
        subst hn
        have hlin' : linear T' := linear_step T T' hStep hlin
        have hsize' : size T' = size T - 3 := size_step T T' hStep hlin
        have hsize_ge : size T ≥ 4 := size_ge_four T T' hStep hlin
        have ih' : p ≤ (size T' - 1) / 3 := ih T' hlin' hseq'
        rw [hsize'] at ih'
        have h_arith : (size T - 4) / 3 + 1 ≤ (size T - 1) / 3 := by
          have h : size T ≥ 4 := hsize_ge
          have h2 : size T - 1 = size T - 4 + 3 := by omega
          rw [h2]
          rw [div3_succ (size T - 4)]
        omega
  exact ⟨h_sn, fun p hseq => h_bound p T hT hseq⟩