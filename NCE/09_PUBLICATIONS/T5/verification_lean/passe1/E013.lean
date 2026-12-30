import Mathlib

inductive Term : Type
  | var : Nat → Term
  | app : Term → Term → Term
  | lam : Term → Term

def Term.size : Term → Nat
  | .var _ => 1
  | .app M N => 1 + M.size + N.size
  | .lam M => 1 + M.size

def Term.lift (t : Term) (c : Nat := 0) : Term :=
  match t with
  | .var k => if k < c then .var k else .var (k + 1)
  | .app M N => .app (M.lift c) (N.lift c)
  | .lam M => .lam (M.lift (c + 1))

def Term.subst (t : Term) (idx : Nat) (N : Term) : Term :=
  match t with
  | .var k => if k == idx then N else if k > idx then .var (k - 1) else .var k
  | .app M₁ M₂ => .app (M₁.subst idx N) (M₂.subst idx N)
  | .lam M => .lam (M.subst (idx + 1) (N.lift 0))

def Term.isClosed (t : Term) (c : Nat := 0) : Prop :=
  match t with
  | .var k => k < c
  | .app M N => M.isClosed c ∧ N.isClosed c
  | .lam M => M.isClosed (c + 1)

@[simp] lemma lift_var (k c : Nat) :
    (Term.var k).lift c = if k < c then .var k else .var (k + 1) := by rfl

@[simp] lemma lift_app (M N : Term) (c : Nat) :
    (Term.app M N).lift c = .app (M.lift c) (N.lift c) := by rfl

@[simp] lemma lift_lam (M : Term) (c : Nat) :
    (Term.lam M).lift c = .lam (M.lift (c + 1)) := by rfl

@[simp] lemma subst_var (k idx : Nat) (N : Term) :
    (Term.var k).subst idx N =
      if k == idx then N else if k > idx then .var (k - 1) else .var k := by rfl

@[simp] lemma subst_app (idx : Nat) (N M₁ M₂ : Term) :
    (Term.app M₁ M₂).subst idx N = .app (M₁.subst idx N) (M₂.subst idx N) := by rfl

@[simp] lemma subst_lam (idx : Nat) (N M : Term) :
    (Term.lam M).subst idx N = .lam (M.subst (idx + 1) (N.lift 0)) := by rfl

@[simp] lemma subst_var_eq (idx : Nat) (N : Term) :
    (Term.var idx).subst idx N = N := by
  simp [Nat.beq_refl]

lemma subst_var_lt (k idx : Nat) (N : Term) (h : k < idx) :
    (Term.var k).subst idx N = Term.var k := by
  have hne : k ≠ idx := by omega
  have hnotgt : ¬(k > idx) := by omega
  simp [hne, hnotgt]

lemma Term.isClosed_mono {M : Term} {c c' : Nat}
    (h : M.isClosed c) (hle : c ≤ c') : M.isClosed c' := by
  induction M generalizing c c' with
  | var k => exact Nat.lt_of_lt_of_le h hle
  | app M₁ M₂ ih₁ ih₂ =>
    constructor
    · exact ih₁ h.1 hle
    · exact ih₂ h.2 hle
  | lam M ih => exact ih h (Nat.add_le_add_right hle 1)

lemma Term.lift_closed {M : Term} {c : Nat}
    (h : M.isClosed c) : M.lift c = M := by
  induction M generalizing c with
  | var k => 
    simp
    have hk : k < c := h
    split_ifs with hif
    · rfl
    · exfalso
      omega
  | app M₁ M₂ ih₁ ih₂ => 
    simp [ih₁ h.1, ih₂ h.2]
  | lam M ih => 
    simp [ih h]

lemma Term.subst_closed {M N : Term} {idx c : Nat}
    (h : M.isClosed c) (hidx : idx ≥ c) : M.subst idx N = M := by
  induction M generalizing idx c N with
  | var k =>
    have hk : k < c := h
    have hlt : k < idx := by omega
    have hne : k ≠ idx := by omega
    have hnotgt : ¬(k > idx) := by omega
    simp [hne, hnotgt]
  | app M₁ M₂ ih₁ ih₂ => simp [ih₁ h.1 hidx, ih₂ h.2 hidx]
  | lam M ih => simp [ih h (by omega : idx + 1 ≥ c + 1)]

inductive BetaWeak : Term → Term → Prop
  | beta (M N : Term) : BetaWeak (.app (.lam M) N) (M.subst 0 N)
  | app_left (M M' N : Term) : BetaWeak M M' → BetaWeak (.app M N) (.app M' N)
  | app_right (M N N' : Term) : BetaWeak N N' → BetaWeak (.app M N) (.app M N')

inductive BetaWeakN : Nat → Term → Term → Prop
  | zero (M : Term) : BetaWeakN 0 M M
  | succ (n : Nat) (M M' M'' : Term) :
      BetaWeak M M' → BetaWeakN n M' M'' → BetaWeakN (n + 1) M M''

lemma BetaWeakN.trans {k₁ k₂ : Nat} {M₁ M₂ M₃ : Term}
    (h₁ : BetaWeakN k₁ M₁ M₂) (h₂ : BetaWeakN k₂ M₂ M₃) :
    BetaWeakN (k₁ + k₂) M₁ M₃ := by
  induction h₁ generalizing k₂ M₃ with
  | zero => exact h₂
  | succ n Ma Mb Mc hstep hrest ih =>
    have h := ih h₂
    exact (Nat.add_right_comm n k₂ 1) ▸ BetaWeakN.succ (n + k₂) Ma Mb M₃ hstep h

lemma BetaWeakN.app_right_const (N : Term) {M M' : Term} {k : Nat}
    (h : BetaWeakN k M M') : BetaWeakN k (.app N M) (.app N M') := by
  induction h with
  | zero M => exact .zero (.app N M)
  | succ n M₁ M₂ M₃ hstep hrest ih =>
    exact .succ n (.app N M₁) (.app N M₂) (.app N M₃)
      (.app_right N M₁ M₂ hstep) ih

def I : Term := .lam (.var 0)
def p : Term := .lam (.lam (.lam (.app (.app (.var 0) (.var 2)) (.var 1))))
def d : Term := .lam (.app (.app p (.var 0)) (.var 0))

def t : Nat → Term
  | 0 => I
  | n + 1 => .app d (t n)

def v : Nat → Term
  | 0 => I
  | n + 1 => .lam (.app (.app (.var 0) (v n)) (v n))

lemma size_t (n : Nat) : (t n).size = 2 + 14 * n := by
  induction n with
  | zero => rfl
  | succ n ih =>
    simp only [t, ih, d, p, Term.size]
    omega

lemma size_v (n : Nat) : (v n).size = 6 * 2^n - 4 := by
  induction n with
  | zero => rfl
  | succ n ih =>
    simp only [v, Term.size, ih, Nat.pow_succ]
    have : 2^n ≥ 1 := Nat.one_le_pow n 2 (by decide)
    omega

lemma size_v_lower (n : Nat) : (v n).size ≥ 2^n := by
  rw [size_v]
  have : 2^n ≥ 1 := Nat.one_le_pow n 2 (by decide)
  omega

lemma I_closed : I.isClosed 0 := by
  simp [I, Term.isClosed]; omega

lemma p_closed : p.isClosed 0 := by
  simp [p, Term.isClosed]
  constructor
  · constructor
    · constructor
      · omega
      · omega
    · omega
  · omega

lemma d_closed : d.isClosed 0 := by
  simp [d, Term.isClosed]
  constructor
  · constructor
    · constructor
      · exact p_closed.isClosed_mono (by omega)
      · omega
    · omega
  · omega

lemma v_closed (n : Nat) : (v n).isClosed 0 := by
  induction n with
  | zero => exact I_closed
  | succ n ih =>
    simp [v, Term.isClosed]
    constructor
    · constructor
      · omega
      · exact ih.isClosed_mono (by omega)
    · exact ih.isClosed_mono (by omega)

lemma subst_d_body (N : Term) (hN : N.isClosed 0) :
    (Term.app (Term.app p (Term.var 0)) (Term.var 0)).subst 0 N =
    Term.app (Term.app p N) N := by
  have hp : p.subst 0 N = p :=
    Term.subst_closed p_closed (by omega : 0 ≥ 0)
  simp [hp]

lemma subst_p_body (N : Term) (hN : N.isClosed 0) :
    (Term.lam (Term.lam
      (Term.app (Term.app (Term.var 0) (Term.var 2)) (Term.var 1)))).subst 0 N =
    Term.lam (Term.lam
      (Term.app (Term.app (Term.var 0) N) (Term.var 1))) := by
  have hlift : N.lift 0 = N := Term.lift_closed hN
  simp [hlift]

lemma subst_step3 (N : Term) (hN : N.isClosed 0) :
    (Term.lam (Term.app (Term.app (Term.var 0) N) (Term.var 1))).subst 0 N =
    Term.lam (Term.app (Term.app (Term.var 0) N) N) := by
  have hlift : N.lift 0 = N := Term.lift_closed hN
  have hsubN : N.subst 1 N = N := Term.subst_closed hN (by omega)
  simp [hlift, hsubN]

lemma reduce_d (N : Term) (hN : N.isClosed 0) :
    BetaWeak (.app d N) (.app (.app p N) N) := by
  have h := subst_d_body N hN
  rw [← h]
  simp only [d]
  exact BetaWeak.beta (Term.app (Term.app p (Term.var 0)) (Term.var 0)) N

lemma reduce_p (N : Term) (hN : N.isClosed 0) :
    BetaWeak (.app p N)
      (.lam (.lam (.app (.app (.var 0) N) (.var 1)))) := by
  have h := subst_p_body N hN
  rw [← h]
  simp only [p]
  exact BetaWeak.beta
    (Term.lam (Term.lam
      (Term.app (Term.app (Term.var 0) (Term.var 2)) (Term.var 1)))) N

lemma reduce_step3 (N : Term) (hN : N.isClosed 0) :
    BetaWeak (.app (.lam (.lam (.app (.app (.var 0) N) (.var 1)))) N)
             (.lam (.app (.app (.var 0) N) N)) := by
  have h := subst_step3 N hN
  rw [← h]
  exact BetaWeak.beta
    (Term.lam (Term.app (Term.app (Term.var 0) N) (Term.var 1))) N

lemma reduce_t_v (n : Nat) : BetaWeakN (3 * n) (t n) (v n) := by
  induction n with
  | zero => simp [t, v]; exact BetaWeakN.zero I
  | succ n ih =>
    have h₁ : BetaWeakN (3 * n) (.app d (t n)) (.app d (v n)) :=
      BetaWeakN.app_right_const d ih
    have h₂ : BetaWeak (.app d (v n)) (.app (.app p (v n)) (v n)) :=
      reduce_d (v n) (v_closed n)
    have h₃ : BetaWeak (.app (.app p (v n)) (v n))
        (.app (.lam (.lam (.app (.app (.var 0) (v n)) (.var 1)))) (v n)) :=
      BetaWeak.app_left _ _ _ (reduce_p (v n) (v_closed n))
    have h₄ : BetaWeak
        (.app (.lam (.lam (.app (.app (.var 0) (v n)) (.var 1)))) (v n))
        (v (n + 1)) := by
      simp only [v]; exact reduce_step3 (v n) (v_closed n)
    have h₂₃₄ : BetaWeakN 3 (.app d (v n)) (v (n + 1)) :=
      BetaWeakN.succ 2 _ _ _ h₂
        (BetaWeakN.succ 1 _ _ _ h₃
          (BetaWeakN.succ 0 _ _ _ h₄ (.zero _)))
    have h_all : BetaWeakN (3 * n + 3) (t (n + 1)) (v (n + 1)) :=
      BetaWeakN.trans h₁ h₂₃₄
    have heq : 3 * (n + 1) = 3 * n + 3 := by simp [Nat.mul_succ]
    exact heq ▸ h_all

lemma pow2_gt_sq_from5 : ∀ k : Nat, 2^(k + 5) > (k + 5) * (k + 5) := by
  intro k
  induction k with
  | zero => decide
  | succ k ih =>
    calc
      2^(k + 1 + 5) = 2^((k + 5) + 1) := by ring_nf
      _ = 2 * 2^(k + 5) := by rw [Nat.pow_succ]
      _ > 2 * ((k + 5) * (k + 5)) := by
        exact Nat.mul_lt_mul_of_pos_left 2 ih
      _ ≥ (k + 1 + 5) * (k + 1 + 5) := by
        ring_nf at *
        nlinarith

lemma pow2_gt_bound (C : Nat) : ∃ n : Nat, 2^n > C * (2 + 17 * n) := by
  let n := 20 * C + 5
  use n
  have hn_ge5 : n ≥ 5 := by simp [n]; omega
  have h_pow : 2^n > n * n := by
    have k := n - 5
    have hk : n = k + 5 := by omega
    rw [hk]
    exact pow2_gt_sq_from5 k
  have h₁ : n * n ≥ 19 * C * n := by
    have : n ≥ 19 * C := by simp [n]; omega
    have : 0 < n := by omega
    nlinarith
  have h₂ : 19 * C * n ≥ C * (2 + 17 * n) := by
    have h₃ : 19 * n ≥ 2 + 17 * n := by omega
    have h₄ : C * (19 * n) ≥ C * (2 + 17 * n) :=
      Nat.mul_le_mul_left C h₃
    have h₅ : 19 * C * n = C * (19 * n) := by ring
    rw [h₅]
    exact h₄
  omega

def enonce_naif : Prop :=
  ∃ C : Nat, ∀ (M N : Term) (k : Nat),
    BetaWeakN k M N → N.size ≤ C * (M.size + k)

theorem enonce_faux : ¬ enonce_naif := by
  intro h
  rcases h with ⟨C, hC⟩
  obtain ⟨n, hn⟩ := pow2_gt_bound C
  have hred : BetaWeakN (3 * n) (t n) (v n) := reduce_t_v n
  have hbound : (v n).size ≤ C * ((t n).size + 3 * n) :=
    hC (t n) (v n) (3 * n) hred
  rw [size_t, size_v] at hbound
  have hsimp : 2 + 14 * n + 3 * n = 2 + 17 * n := by omega
  rw [hsimp] at hbound
  have hlower : 6 * 2^n - 4 ≥ 2^n := by
    have : 2^n ≥ 1 := Nat.one_le_pow n 2 (by decide)
    omega
  have hfinal : 2^n ≤ 6 * 2^n - 4 := by omega
  have hcontra : 2^n > C * (2 + 17 * n) := hn
  omega