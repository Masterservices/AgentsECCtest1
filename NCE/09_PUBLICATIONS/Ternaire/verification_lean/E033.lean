import Mathlib

inductive Trit where
  | neg : Trit
  | zero : Trit
  | pos : Trit
  deriving DecidableEq, Fintype

def Trit.toZ : Trit → ℤ
  | neg => -1
  | zero => 0
  | pos => 1

def Trit.add3 : Trit → Trit → Trit
  | neg, neg => pos
  | neg, zero => neg
  | neg, pos => zero
  | zero, neg => neg
  | zero, zero => zero
  | zero, pos => pos
  | pos, neg => zero
  | pos, zero => pos
  | pos, pos => neg

def Trit.negate : Trit → Trit
  | neg => pos
  | zero => zero
  | pos => neg

instance : AddCommGroup Trit where
  add := Trit.add3
  add_comm a b := by cases a <;> cases b <;> rfl
  add_assoc a b c := by cases a <;> cases b <;> cases c <;> rfl
  zero := Trit.zero
  zero_add a := by cases a <;> rfl
  add_zero a := by cases a <;> rfl
  neg := Trit.negate
  add_left_neg a := by cases a <;> rfl
  nsmul := nsmulRec
  zsmul := zsmulRec

def Trit.toZMod3 : Trit → ZMod 3
  | neg => 2
  | zero => 0
  | pos => 1

def Trit.ofZMod3 (x : ZMod 3) : Trit :=
  if x = 0 then Trit.zero
  else if x = 1 then Trit.pos
  else Trit.neg

def Trit.isoZMod3 : Trit ≃+ ZMod 3 where
  toFun := Trit.toZMod3
  invFun := Trit.ofZMod3
  left_inv := by
    intro t; cases t <;> simp [Trit.toZMod3, Trit.ofZMod3] <;> decide
  right_inv := by
    intro x; fin_cases x <;> simp [Trit.toZMod3, Trit.ofZMod3] <;> decide
  map_add' := by
    intro a b; cases a <;> cases b <;> simp [Trit.toZMod3, Trit.add3] <;> decide

theorem enonce :
    Nonempty (Trit ≃+ ZMod 3) ∧
    Fintype.card Trit = 3 ∧
    (∀ a : Trit, Trit.add3 a Trit.zero = a) ∧
    (∀ a : Trit, Trit.add3 a (Trit.negate a) = Trit.zero) ∧
    (∀ a b : Trit, Trit.add3 a b = Trit.add3 b a) ∧
    (∀ a b c : Trit, Trit.add3 a (Trit.add3 b c) = Trit.add3 (Trit.add3 a b) c) := by
  refine ⟨⟨Trit.isoZMod3⟩, ?_, ?_, ?_, ?_, ?_⟩
  · decide
  · intro a; cases a <;> rfl
  · intro a; cases a <;> rfl
  · intro a b; cases a <;> cases b <;> rfl
  · intro a b c; cases a <;> cases b <;> cases c <;> rfl

theorem identites_surprenantes (x : Trit) :
    Trit.add3 x x = Trit.negate x ∧ Trit.add3 (Trit.add3 x x) x = Trit.zero := by
  cases x <;> simp [Trit.add3, Trit.negate]

theorem non_monotonie :
    (Trit.toZ Trit.zero < Trit.toZ Trit.pos) ∧
    (Trit.add3 Trit.pos Trit.zero = Trit.pos) ∧
    (Trit.add3 Trit.pos Trit.pos = Trit.neg) ∧
    (Trit.toZ Trit.pos > Trit.toZ Trit.neg) := by
  simp [Trit.toZ, Trit.add3]

def half_adder (a b : Trit) : Trit × Trit :=
  match a, b with
  | neg, neg => (pos, neg)
  | neg, zero => (neg, zero)
  | neg, pos => (zero, zero)
  | zero, neg => (neg, zero)
  | zero, zero => (zero, zero)
  | zero, pos => (pos, zero)
  | pos, neg => (zero, zero)
  | pos, zero => (pos, zero)
  | pos, pos => (neg, pos)

theorem half_adder_spec (a b : Trit) :
    a.toZ + b.toZ = 3 * (half_adder a b).2.toZ + (half_adder a b).1.toZ := by
  cases a <;> cases b <;> simp [half_adder, Trit.toZ]

theorem half_adder_unique (a b : Trit) (s c : Trit)
    (h : a.toZ + b.toZ = 3 * c.toZ + s.toZ) : (s, c) = half_adder a b := by
  cases a <;> cases b <;> cases s <;> cases c <;>
    (first | rfl | (simp [half_adder, Trit.toZ] at h; omega))

theorem half_adder_exists_unique (a b : Trit) :
    ∃! p : Trit × Trit, a.toZ + b.toZ = 3 * p.2.toZ + p.1.toZ := by
  refine ⟨half_adder a b, half_adder_spec a b, ?_⟩
  rintro ⟨s, c⟩ h
  exact half_adder_unique a b s c h

def eval_balanced (ds : List Trit) : ℤ :=
  ds.foldr (fun d acc => d.toZ + 3 * acc) 0

def Trit.toZMod2 : Trit → ZMod 2
  | neg => 1
  | zero => 0
  | pos => 1

theorem Trit.toZ_mod2_eq_toZMod2 (d : Trit) : (d.toZ : ZMod 2) = d.toZMod2 := by
  cases d <;> simp [Trit.toZ, Trit.toZMod2] <;> decide

theorem modulo_3 (ds : List Trit) :
    (eval_balanced ds : ZMod 3) =
    (match ds.head? with
      | some d => d.toZ
      | none => 0 : ZMod 3) := by
  induction ds with
  | nil => simp [eval_balanced, Trit.toZ]
  | cons d ds ih =>
    simp only [eval_balanced, List.head?]
    have h3 : (3 : ZMod 3) = 0 := by decide
    simp [h3, Trit.toZ, Int.cast_add, Int.cast_mul]

theorem parite (ds : List Trit) :
    (eval_balanced ds : ZMod 2) = ((ds.filter (· ≠ Trit.zero)).length : ZMod 2) := by
  induction ds with
  | nil => simp [eval_balanced]
  | cons d ds ih =>
    simp only [eval_balanced]
    have h3 : (3 : ZMod 2) = 1 := by decide
    have hcast : ((d.toZ + 3 * eval_balanced ds : ℤ) : ZMod 2) =
                 (d.toZ : ZMod 2) + (eval_balanced ds : ZMod 2) := by
      simp only [Int.cast_add, Int.cast_mul, h3, one_mul]
    rw [hcast, ih, Trit.toZ_mod2_eq_toZMod2]
    cases d with
    | zero =>
      simp [Trit.toZMod2]
    | neg =>
      have hn : Trit.neg ≠ Trit.zero := by decide
      simp [hn, Trit.toZMod2, Nat.cast_add]
      <;> ring
    | pos =>
      have hp : Trit.pos ≠ Trit.zero := by decide
      simp [hp, Trit.toZMod2, Nat.cast_add]
      <;> ring

theorem modulo_3_et_parite (ds : List Trit) :
    ((eval_balanced ds : ZMod 3) =
      (match ds.head? with | some d => d.toZ | none => 0 : ZMod 3)) ∧
    ((eval_balanced ds : ZMod 2) = ((ds.filter (· ≠ Trit.zero)).length : ZMod 2)) := by
  exact ⟨modulo_3 ds, parite ds⟩