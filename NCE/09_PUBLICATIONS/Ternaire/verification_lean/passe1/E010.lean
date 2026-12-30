import Mathlib

def IsTrit (x : Int) : Prop := x = -1 ∨ x = 0 ∨ x = 1

def negTrit (x : Int) : Int := -x

def fullAdder (a b c : Int) : Int × Int :=
  let s := a + b + c
  let cout := if s = 3 then 1
              else if s = 2 then 1
              else if s = 1 then 0
              else if s = 0 then 0
              else if s = -1 then 0
              else if s = -2 then -1
              else if s = -3 then -1
              else 0
  let d := s - 3 * cout
  (d, cout)

theorem fullAdder_spec (a b c : Int) (ha : IsTrit a) (hb : IsTrit b) (hc : IsTrit c) :
  a + b + c = (fullAdder a b c).1 + 3 * (fullAdder a b c).2 ∧
  IsTrit (fullAdder a b c).1 ∧ IsTrit (fullAdder a b c).2 := by
  have ha' : a = -1 ∨ a = 0 ∨ a = 1 := by simpa [IsTrit] using ha
  have hb' : b = -1 ∨ b = 0 ∨ b = 1 := by simpa [IsTrit] using hb
  have hc' : c = -1 ∨ c = 0 ∨ c = 1 := by simpa [IsTrit] using hc
  rcases ha' with (rfl | rfl | rfl) <;> rcases hb' with (rfl | rfl | rfl) <;> rcases hc' with (rfl | rfl | rfl) <;>
    norm_num [fullAdder, IsTrit]

def IsTritList (l : List Int) : Prop := ∀ x ∈ l, IsTrit x

def vAux (i : Nat) (l : List Int) : Int :=
  match l with
  | [] => 0
  | x :: xs => x * (3 ^ i : Int) + vAux (i + 1) xs

def v (l : List Int) : Int := vAux 0 l

theorem vAux_map_neg (i : Nat) (l : List Int) : vAux i (l.map negTrit) = - vAux i l := by
  induction l generalizing i with
  | nil => simp [vAux]
  | cons x xs ih =>
    simp [vAux, negTrit, ih]
    ring

theorem v_map_neg (l : List Int) : v (l.map negTrit) = - v l := by
  simp [v, vAux_map_neg]

def adderAux : List Int → List Int → Int → List Int × Int
| [], [], c => ([], c)
| a::as, b::bs, c =>
  let (d, cout) := fullAdder a b c
  let (ds, cfinal) := adderAux as bs cout
  (d::ds, cfinal)
| _, _, c => ([], c)

theorem adderAux_spec_gen (i : Nat) (A B : List Int) (c0 : Int)
    (hA : IsTritList A) (hB : IsTritList B) (hc0 : IsTrit c0) (hlen : A.length = B.length) :
  vAux i (adderAux A B c0).1 + (3 ^ (i + A.length) : Int) * (adderAux A B c0).2
  = vAux i A + vAux i B + (3 ^ i : Int) * c0 := by
  revert i c0 hc0 B hB hlen
  induction A with
  | nil =>
    intro i c0 hc0 B hB hlen
    cases B with
    | nil => simp [adderAux, vAux]
    | cons b bs => omega
  | cons a as ih =>
    intro i c0 hc0 B hB hlen
    cases B with
    | nil => omega
    | cons b bs =>
      have ha : IsTrit a := hA a List.mem_cons_self
      have hb : IsTrit b := hB b List.mem_cons_self
      have hfa := fullAdder_spec a b c0 ha hb hc0
      let d := (fullAdder a b c0).1
      let cout := (fullAdder a b c0).2
      have hsum : a + b + c0 = d + 3 * cout := by simpa [d, cout] using hfa.1
      have hcout : IsTrit cout := by simpa [cout] using hfa.2.2
      have hlen' : as.length = bs.length := by simpa using hlen
      have hA' : IsTritList as := fun x hx => hA x (List.mem_cons_of_mem a hx)
      have hB' : IsTritList bs := fun x hx => hB x (List.mem_cons_of_mem b hx)
      have ih_inst := ih (i + 1) cout hcout bs hB' hlen'
      have h_exp : i + (a :: as).length = (i + 1) + as.length := by omega
      have h_adder_fst : (adderAux (a :: as) (b :: bs) c0).1 = d :: (adderAux as bs cout).1 := by
        simp [adderAux, d, cout]
      have h_adder_snd : (adderAux (a :: as) (b :: bs) c0).2 = (adderAux as bs cout).2 := by
        simp [adderAux, d, cout]
      simp only [h_adder_fst, h_adder_snd, vAux, h_exp]
      have h_pow : (3 : Int) ^ (i + 1) = 3 * (3 : Int) ^ i := by
        rw [pow_add, pow_one]
        ring
      have h_ih : vAux (i + 1) (adderAux as bs cout).1 + (3 : Int) ^ ((i + 1) + as.length) * (adderAux as bs cout).2
                = vAux (i + 1) as + vAux (i + 1) bs + (3 : Int) ^ (i + 1) * cout := ih_inst
      calc
        d * (3 : Int) ^ i + vAux (i + 1) (adderAux as bs cout).1 + (3 : Int) ^ ((i + 1) + as.length) * (adderAux as bs cout).2
        _ = d * (3 : Int) ^ i + (vAux (i + 1) (adderAux as bs cout).1 + (3 : Int) ^ ((i + 1) + as.length) * (adderAux as bs cout).2) := by ring
        _ = d * (3 : Int) ^ i + (vAux (i + 1) as + vAux (i + 1) bs + (3 : Int) ^ (i + 1) * cout) := by rw [h_ih]
        _ = d * (3 : Int) ^ i + vAux (i + 1) as + vAux (i + 1) bs + 3 * (3 : Int) ^ i * cout := by rw [h_pow]; ring
        _ = (d + 3 * cout) * (3 : Int) ^ i + vAux (i + 1) as + vAux (i + 1) bs := by ring
        _ = (a + b + c0) * (3 : Int) ^ i + vAux (i + 1) as + vAux (i + 1) bs := by rw [← hsum]
        _ = (a * (3 : Int) ^ i + vAux (i + 1) as) + (b * (3 : Int) ^ i + vAux (i + 1) bs) + (3 : Int) ^ i * c0 := by ring

def adder (A B : List Int) (c0 : Int) : List Int × Int := adderAux A B c0

theorem adder_spec (A B : List Int) (c0 : Int)
    (hA : IsTritList A) (hB : IsTritList B) (hc0 : IsTrit c0) (hlen : A.length = B.length) :
  v (adder A B c0).1 + (3 ^ A.length : Int) * (adder A B c0).2 = v A + v B + c0 := by
  simp [adder, v]
  have h := adderAux_spec_gen 0 A B c0 hA hB hc0 hlen
  simpa [vAux, pow_zero, mul_one] using h

theorem enonce :
  (∀ (B : List Int), IsTritList B → v (B.map negTrit) = - v B) ∧
  (∀ (A B : List Int), IsTritList A → IsTritList B → A.length = B.length →
    v (adder A (B.map negTrit) 0).1 + (3 ^ A.length : Int) * (adder A (B.map negTrit) 0).2 = v A - v B) := by
  constructor
  · intro B hB
    exact v_map_neg B
  · intro A B hA hB hlen
    have hnegB : IsTritList (B.map negTrit) := by
      simp only [IsTritList]
      intro x hx
      rw [List.mem_map] at hx
      rcases hx with ⟨y, hy, rfl⟩
      have hBy := hB y hy
      simp only [IsTrit, negTrit] at hBy ⊢
      rcases hBy with (rfl | rfl | rfl) <;> norm_num
    have hlen' : A.length = (B.map negTrit).length := by
      rw [List.length_map]
      exact hlen
    have h := adder_spec A (B.map negTrit) 0 hA hnegB (by simp [IsTrit]) hlen'
    have hneg : v (B.map negTrit) = - v B := v_map_neg B
    rw [hneg] at h
    linarith