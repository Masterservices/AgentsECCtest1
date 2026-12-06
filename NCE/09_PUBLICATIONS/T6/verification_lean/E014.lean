import Mathlib

set_option linter.unusedSimpArgs false

inductive Circuit (n : ℕ)
  | input : Fin n → Circuit n
  | not : Circuit n → Circuit n
  | and : Circuit n → Circuit n → Circuit n
  | or : Circuit n → Circuit n → Circuit n
  | xor : Circuit n → Circuit n → Circuit n

def Circuit.size {n : ℕ} : Circuit n → ℕ
  | .input _ => 0
  | .not c => c.size + 1
  | .and c1 c2 => c1.size + c2.size + 1
  | .or c1 c2 => c1.size + c2.size + 1
  | .xor c1 c2 => c1.size + c2.size + 1

def Circuit.eval {n : ℕ} (assign : Fin n → Bool) : Circuit n → Bool
  | .input i => assign i
  | .not c => !(c.eval assign)
  | .and c1 c2 => c1.eval assign && c2.eval assign
  | .or c1 c2 => c1.eval assign || c2.eval assign
  | .xor c1 c2 => (c1.eval assign) ≠ (c2.eval assign)

structure Literal where
  var : ℕ
  pol : Bool

def Literal.eval (assign : ℕ → Bool) (l : Literal) : Bool :=
  if l.pol then assign l.var else !(assign l.var)

@[simp] lemma Literal.eval_true (assign : ℕ → Bool) (v : ℕ) :
  Literal.eval assign { var := v, pol := true } = assign v := rfl

@[simp] lemma Literal.eval_false (assign : ℕ → Bool) (v : ℕ) :
  Literal.eval assign { var := v, pol := false } = ! assign v := rfl

structure Clause where
  lits : List Literal

def Clause.eval (assign : ℕ → Bool) (c : Clause) : Bool :=
  c.lits.any (fun l => l.eval assign)

@[simp] lemma Clause.eval_nil (assign : ℕ → Bool) :
  Clause.eval assign { lits := [] } = false := by simp [Clause.eval, List.any]

@[simp] lemma Clause.eval_cons (assign : ℕ → Bool) (l : Literal) (ls : List Literal) :
  Clause.eval assign { lits := l :: ls } = (l.eval assign || Clause.eval assign { lits := ls }) := by
  simp [Clause.eval, List.any]

@[simp] lemma Clause.eval_two (assign : ℕ → Bool) (l1 l2 : Literal) :
  Clause.eval assign { lits := [l1, l2] } = (l1.eval assign || l2.eval assign) := by
  simp [Clause.eval, List.any]

@[simp] lemma Clause.eval_three (assign : ℕ → Bool) (l1 l2 l3 : Literal) :
  Clause.eval assign { lits := [l1, l2, l3] } = (l1.eval assign || l2.eval assign || l3.eval assign) := by
  simp [Clause.eval, List.any]

lemma Clause.eval_congr (a1 a2 : ℕ → Bool) (c : Clause) :
  (∀ l ∈ c.lits, a1 l.var = a2 l.var) → Clause.eval a1 c = Clause.eval a2 c := by
  intro h
  simp [Clause.eval]
  apply List.any_congr
  intro l h_l
  simp [Literal.eval]
  split_ifs <;> simp [h l h_l]

structure CNF where
  clauses : List Clause
  num_vars : ℕ

def CNF.eval (assign : ℕ → Bool) (f : CNF) : Bool :=
  f.clauses.all (fun c => c.eval assign)

def tseitin_aux {n : ℕ} (c : Circuit n) (next_var : ℕ) : List Clause × ℕ × ℕ :=
  match c with
  | .input i => ([], i.val, next_var)
  | .not c1 =>
      let (cls1, v1, nv1) := tseitin_aux c1 next_var
      let v_out := nv1
      let cl1 : Clause := { lits := [{ var := v_out, pol := false }, { var := v1, pol := false }] }
      let cl2 : Clause := { lits := [{ var := v_out, pol := true }, { var := v1, pol := true }] }
      (cls1 ++ [cl1, cl2], v_out, nv1 + 1)
  | .and c1 c2 =>
      let (cls1, v1, nv1) := tseitin_aux c1 next_var
      let (cls2, v2, nv2) := tseitin_aux c2 nv1
      let v_out := nv2
      let cl1 : Clause := { lits := [{ var := v_out, pol := false }, { var := v1, pol := true }] }
      let cl2 : Clause := { lits := [{ var := v_out, pol := false }, { var := v2, pol := true }] }
      let cl3 : Clause := { lits := [{ var := v_out, pol := true }, { var := v1, pol := false }, { var := v2, pol := false }] }
      (cls1 ++ cls2 ++ [cl1, cl2, cl3], v_out, nv2 + 1)
  | .or c1 c2 =>
      let (cls1, v1, nv1) := tseitin_aux c1 next_var
      let (cls2, v2, nv2) := tseitin_aux c2 nv1
      let v_out := nv2
      let cl1 : Clause := { lits := [{ var := v_out, pol := true }, { var := v1, pol := false }] }
      let cl2 : Clause := { lits := [{ var := v_out, pol := true }, { var := v2, pol := false }] }
      let cl3 : Clause := { lits := [{ var := v_out, pol := false }, { var := v1, pol := true }, { var := v2, pol := true }] }
      (cls1 ++ cls2 ++ [cl1, cl2, cl3], v_out, nv2 + 1)
  | .xor c1 c2 =>
      let (cls1, v1, nv1) := tseitin_aux c1 next_var
      let (cls2, v2, nv2) := tseitin_aux c2 nv1
      let v_out := nv2
      let cl1 : Clause := { lits := [{ var := v_out, pol := false }, { var := v1, pol := true }, { var := v2, pol := true }] }
      let cl2 : Clause := { lits := [{ var := v_out, pol := false }, { var := v1, pol := false }, { var := v2, pol := false }] }
      let cl3 : Clause := { lits := [{ var := v_out, pol := true }, { var := v1, pol := true }, { var := v2, pol := false }] }
      let cl4 : Clause := { lits := [{ var := v_out, pol := true }, { var := v1, pol := false }, { var := v2, pol := true }] }
      (cls1 ++ cls2 ++ [cl1, cl2, cl3, cl4], v_out, nv2 + 1)

def tseitin {n : ℕ} (c : Circuit n) : CNF :=
  let (cls, v_out, _) := tseitin_aux c n
  let out_clause : Clause := { lits := [{ var := v_out, pol := true }] }
  { clauses := cls ++ [out_clause], num_vars := n + c.size }

def out_var {n : ℕ} (c : Circuit n) (next_var : ℕ) : ℕ :=
  match c with
  | .input i => i.val
  | .not c1 => next_var + c1.size
  | .and c1 c2 => next_var + c1.size + c2.size
  | .or c1 c2 => next_var + c1.size + c2.size
  | .xor c1 c2 => next_var + c1.size + c2.size

lemma out_var_eq {n : ℕ} (c : Circuit n) (next_var : ℕ) :
  out_var c next_var = (tseitin_aux c next_var).2.1 := by
  induction c with
  | input i => simp [out_var, tseitin_aux]
  | not c1 ih => simp [out_var, tseitin_aux, ih, Circuit.size]
  | and c1 c2 ih1 ih2 => simp [out_var, tseitin_aux, ih1, ih2, Circuit.size]; omega
  | or c1 c2 ih1 ih2 => simp [out_var, tseitin_aux, ih1, ih2, Circuit.size]; omega
  | xor c1 c2 ih1 ih2 => simp [out_var, tseitin_aux, ih1, ih2, Circuit.size]; omega

lemma tseitin_aux_next_var {n : ℕ} (c : Circuit n) (next_var : ℕ) :
  (tseitin_aux c next_var).2.2 = next_var + c.size := by
  induction c with
  | input i => simp [tseitin_aux, Circuit.size]
  | not c1 ih => simp [tseitin_aux, Circuit.size, ih]; omega
  | and c1 c2 ih1 ih2 => simp [tseitin_aux, Circuit.size, ih1, ih2]; omega
  | or c1 c2 ih1 ih2 => simp [tseitin_aux, Circuit.size, ih1, ih2]; omega
  | xor c1 c2 ih1 ih2 => simp [tseitin_aux, Circuit.size, ih1, ih2]; omega

def val_of_var {n : ℕ} (c : Circuit n) (assign_in : Fin n → Bool) (next_var : ℕ) (v : ℕ) : Bool :=
  match c with
  | .input i => if v == i.val then assign_in i else false
  | .not c1 =>
      if v == next_var + c1.size then !(c1.eval assign_in)
      else val_of_var c1 assign_in next_var v
  | .and c1 c2 =>
      if v == next_var + c1.size + c2.size then c1.eval assign_in && c2.eval assign_in
      else if v < next_var + c1.size then val_of_var c1 assign_in next_var v
      else val_of_var c2 assign_in (next_var + c1.size) v
  | .or c1 c2 =>
      if v == next_var + c1.size + c2.size then c1.eval assign_in || c2.eval assign_in
      else if v < next_var + c1.size then val_of_var c1 assign_in next_var v
      else val_of_var c2 assign_in (next_var + c1.size) v
  | .xor c1 c2 =>
      if v == next_var + c1.size + c2.size then c1.eval assign_in ≠ c2.eval assign_in
      else if v < next_var + c1.size then val_of_var c1 assign_in next_var v
      else val_of_var c2 assign_in (next_var + c1.size) v

lemma val_of_var_out {n : ℕ} (c : Circuit n) (assign_in : Fin n → Bool) (next_var : ℕ) :
  val_of_var c assign_in next_var (out_var c next_var) = c.eval assign_in := by
  induction c with
  | input i => simp [val_of_var, out_var]
  | not c1 ih => simp [val_of_var, out_var, Circuit.eval]
  | and c1 c2 ih1 ih2 => simp [val_of_var, out_var, Circuit.eval]; omega
  | or c1 c2 ih1 ih2 => simp [val_of_var, out_var, Circuit.eval]; omega
  | xor c1 c2 ih1 ih2 => simp [val_of_var, out_var, Circuit.eval]; omega

def canonical_assign {n : ℕ} (c : Circuit n) (assign_in : Fin n → Bool) (v : ℕ) : Bool :=
  if h : v < n then assign_in ⟨v, h⟩
  else val_of_var c assign_in n v

lemma val_of_var_not_reduce {n : ℕ} (c1 : Circuit n) (assign_in : Fin n → Bool) (next_var : ℕ) (v : ℕ) :
  v < next_var + c1.size →
  val_of_var (Circuit.not c1) assign_in next_var v = val_of_var c1 assign_in next_var v := by
  intro h; simp [val_of_var]; omega

lemma val_of_var_and_left {n : ℕ} (c1 c2 : Circuit n) (assign_in : Fin n → Bool) (next_var : ℕ) (v : ℕ) :
  v < next_var + c1.size →
  val_of_var (Circuit.and c1 c2) assign_in next_var v = val_of_var c1 assign_in next_var v := by
  intro h; simp [val_of_var]; omega

lemma val_of_var_and_right {n : ℕ} (c1 c2 : Circuit n) (assign_in : Fin n → Bool) (next_var : ℕ) (v : ℕ) :
  v ≥ next_var + c1.size →
  val_of_var (Circuit.and c1 c2) assign_in next_var v = val_of_var c2 assign_in (next_var + c1.size) v := by
  intro h; simp [val_of_var]; omega

lemma val_of_var_or_left {n : ℕ} (c1 c2 : Circuit n) (assign_in : Fin n → Bool) (next_var : ℕ) (v : ℕ) :
  v < next_var + c1.size →
  val_of_var (Circuit.or c1 c2) assign_in next_var v = val_of_var c1 assign_in next_var v := by
  intro h; simp [val_of_var]; omega

lemma val_of_var_or_right {n : ℕ} (c1 c2 : Circuit n) (assign_in : Fin n → Bool) (next_var : ℕ) (v : ℕ) :
  v ≥ next_var + c1.size →
  val_of_var (Circuit.or c1 c2) assign_in next_var v = val_of_var c2 assign_in (next_var + c1.size) v := by
  intro h; simp [val_of_var]; omega

lemma val_of_var_xor_left {n : ℕ} (c1 c2 : Circuit n) (assign_in : Fin n → Bool) (next_var : ℕ) (v : ℕ) :
  v < next_var + c1.size →
  val_of_var (Circuit.xor c1 c2) assign_in next_var v = val_of_var c1 assign_in next_var v := by
  intro h; simp [val_of_var]; omega

lemma val_of_var_xor_right {n : ℕ} (c1 c2 : Circuit n) (assign_in : Fin n → Bool) (next_var : ℕ) (v : ℕ) :
  v ≥ next_var + c1.size →
  val_of_var (Circuit.xor c1 c2) assign_in next_var v = val_of_var c2 assign_in (next_var + c1.size) v := by
  intro h; simp [val_of_var]; omega

lemma tseitin_aux_var_bound {n : ℕ} (c : Circuit n) (next_var : ℕ) :
  ∀ cl ∈ (tseitin_aux c next_var).1, ∀ l ∈ cl.lits, l.var < next_var + c.size := by
  induction c with
  | input i => simp [tseitin_aux]
  | not c1 ih =>
      intro cl h_cl l h_l
      simp [tseitin_aux] at h_cl
      rcases h_cl with (h_cl | h_cl)
      · exact ih next_var cl h_cl l h_l
      · simp at h_cl; rcases h_cl with (rfl | rfl) <;> simp [Circuit.size] <;> omega
  | and c1 c2 ih1 ih2 =>
      intro cl h_cl l h_l
      simp [tseitin_aux] at h_cl
      rcases h_cl with (h_cl | h_cl | h_cl)
      · have h := ih1 next_var cl h_cl l h_l; omega
      · have h := ih2 (next_var + c1.size) cl h_cl l h_l; omega
      · simp at h_cl; rcases h_cl with (rfl | rfl | rfl) <;> simp [Circuit.size] <;> omega
  | or c1 c2 ih1 ih2 =>
      intro cl h_cl l h_l
      simp [tseitin_aux] at h_cl
      rcases h_cl with (h_cl | h_cl | h_cl)
      · have h := ih1 next_var cl h_cl l h_l; omega
      · have h := ih2 (next_var + c1.size) cl h_cl l h_l; omega
      · simp at h_cl; rcases h_cl with (rfl | rfl | rfl) <;> simp [Circuit.size] <;> omega
  | xor c1 c2 ih1 ih2 =>
      intro cl h_cl l h_l
      simp [tseitin_aux] at h_cl
      rcases h_cl with (h_cl | h_cl | h_cl)
      · have h := ih1 next_var cl h_cl l h_l; omega
      · have h := ih2 (next_var + c1.size) cl h_cl l h_l; omega
      · simp at h_cl; rcases h_cl with (rfl | rfl | rfl | rfl) <;> simp [Circuit.size] <;> omega

lemma tseitin_aux_var_ge {n : ℕ} (c : Circuit n) (next_var : ℕ) :
  ∀ cl ∈ (tseitin_aux c next_var).1, ∀ l ∈ cl.lits, l.var ≥ next_var := by
  induction c with
  | input i => simp [tseitin_aux]
  | not c1 ih =>
      intro cl h_cl l h_l
      simp [tseitin_aux] at h_cl
      rcases h_cl with (h_cl | h_cl)
      · exact ih next_var cl h_cl l h_l
      · simp at h_cl; rcases h_cl with (rfl | rfl) <;> simp [Circuit.size, out_var, tseitin_aux_next_var] <;> omega
  | and c1 c2 ih1 ih2 =>
      intro cl h_cl l h_l
      simp [tseitin_aux] at h_cl
      rcases h_cl with (h_cl | h_cl | h_cl)
      · exact ih1 next_var cl h_cl l h_l
      · exact ih2 (next_var + c1.size) cl h_cl l h_l
      · simp at h_cl; rcases h_cl with (rfl | rfl | rfl) <;> simp [Circuit.size, out_var, tseitin_aux_next_var] <;> omega
  | or c1 c2 ih1 ih2 =>
      intro cl h_cl l h_l
      simp [tseitin_aux] at h_cl
      rcases h_cl with (h_cl | h_cl | h_cl)
      · exact ih1 next_var cl h_cl l h_l
      · exact ih2 (next_var + c1.size) cl h_cl l h_l
      · simp at h_cl; rcases h_cl with (rfl | rfl | rfl) <;> simp [Circuit.size, out_var, tseitin_aux_next_var] <;> omega
  | xor c1 c2 ih1 ih2 =>
      intro cl h_cl l h_l
      simp [tseitin_aux] at h_cl
      rcases h_cl with (h_cl | h_cl | h_cl)
      · exact ih1 next_var cl h_cl l h_l
      · exact ih2 (next_var + c1.size) cl h_cl l h_l
      · simp at h_cl; rcases h_cl with (rfl | rfl | rfl | rfl) <;> simp [Circuit.size, out_var, tseitin_aux_next_var] <;> omega

lemma val_of_var_sat {n : ℕ} (c : Circuit n) (assign_in : Fin n → Bool) (next_var : ℕ) :
  ∀ cl ∈ (tseitin_aux c next_var).1, Clause.eval (val_of_var c assign_in next_var) cl = true := by
  induction c generalizing next_var with
  | input i => simp [tseitin_aux]
  | not c1 ih1 =>
      intro cl h_cl
      simp [tseitin_aux] at h_cl
      rcases h_cl with (h_cl | h_cl)
      · have h_eq : ∀ l ∈ cl.lits, val_of_var (c1.not) assign_in next_var l.var = val_of_var c1 assign_in next_var l.var := by
          intro l h_l
          have h_bound := tseitin_aux_var_bound c1 next_var cl h_cl l h_l
          exact val_of_var_not_reduce c1 assign_in next_var l.var h_bound
        have h_eval_eq : Clause.eval (val_of_var (c1.not) assign_in next_var) cl = Clause.eval (val_of_var c1 assign_in next_var) cl := by
          apply Clause.eval_congr; intro l h_l; exact h_eq l h_l
        rw [h_eval_eq]
        exact ih1 next_var cl h_cl
      · simp at h_cl
        rcases h_cl with (rfl | rfl)
        · simp [Clause.eval_two, Literal.eval_true, Literal.eval_false, val_of_var, out_var, Circuit.eval, tseitin_aux_next_var]
          <;> cases c1.eval assign_in <;> simp
        · simp [Clause.eval_two, Literal.eval_true, Literal.eval_false, val_of_var, out_var, Circuit.eval, tseitin_aux_next_var]
          <;> cases c1.eval assign_in <;> simp
  | and c1 c2 ih1 ih2 =>
      intro cl h_cl
      simp [tseitin_aux] at h_cl
      rcases h_cl with (h_cl | h_cl | h_cl)
      · have h_eq : ∀ l ∈ cl.lits, val_of_var (c1.and c2) assign_in next_var l.var = val_of_var c1 assign_in next_var l.var := by
          intro l h_l
          have h_bound := tseitin_aux_var_bound c1 next_var cl h_cl l h_l
          exact val_of_var_and_left c1 c2 assign_in next_var l.var h_bound
        have h_eval_eq : Clause.eval (val_of_var (c1.and c2) assign_in next_var) cl = Clause.eval (val_of_var c1 assign_in next_var) cl := by
          apply Clause.eval_congr; intro l h_l; exact h_eq l h_l
        rw [h_eval_eq]
        exact ih1 next_var cl h_cl
      · have h_eq : ∀ l ∈ cl.lits, val_of_var (c1.and c2) assign_in next_var l.var = val_of_var c2 assign_in (next_var + c1.size) l.var := by
          intro l h_l
          have h_bound := tseitin_aux_var_bound c2 (next_var + c1.size) cl h_cl l h_l
          have h_ge := tseitin_aux_var_ge c2 (next_var + c1.size) cl h_cl l h_l
          have h_v_ge : l.var ≥ next_var + c1.size := by omega
          exact val_of_var_and_right c1 c2 assign_in next_var l.var h_v_ge
        have h_eval_eq : Clause.eval (val_of_var (c1.and c2) assign_in next_var) cl = Clause.eval (val_of_var c2 assign_in (next_var + c1.size)) cl := by
          apply Clause.eval_congr; intro l h_l; exact h_eq l h_l
        rw [h_eval_eq]
        exact ih2 (next_var + c1.size) cl h_cl
      · simp at h_cl
        rcases h_cl with (rfl | rfl | rfl)
        all_goals {
          simp [Clause.eval_two, Clause.eval_three, Literal.eval_true, Literal.eval_false, val_of_var, out_var, Circuit.eval, tseitin_aux_next_var]
          <;> cases c1.eval assign_in <;> cases c2.eval assign_in <;> simp
        }
  | or c1 c2 ih1 ih2 =>
      intro cl h_cl
      simp [tseitin_aux] at h_cl
      rcases h_cl with (h_cl | h_cl | h_cl)
      · have h_eq : ∀ l ∈ cl.lits, val_of_var (c1.or c2) assign_in next_var l.var = val_of_var c1 assign_in next_var l.var := by
          intro l h_l
          have h_bound := tseitin_aux_var_bound c1 next_var cl h_cl l h_l
          exact val_of_var_or_left c1 c2 assign_in next_var l.var h_bound
        have h_eval_eq : Clause.eval (val_of_var (c1.or c2) assign_in next_var) cl = Clause.eval (val_of_var c1 assign_in next_var) cl := by
          apply Clause.eval_congr; intro l h_l; exact h_eq l h_l
        rw [h_eval_eq]
        exact ih1 next_var cl h_cl
      · have h_eq : ∀ l ∈ cl.lits, val_of_var (c1.or c2) assign_in next_var l.var = val_of_var c2 assign_in (next_var + c1.size) l.var := by
          intro l h_l
          have h_bound := tseitin_aux_var_bound c2 (next_var + c1.size) cl h_cl l h_l
          have h_ge := tseitin_aux_var_ge c2 (next_var + c1.size) cl h_cl l h_l
          have h_v_ge : l.var ≥ next_var + c1.size := by omega
          exact val_of_var_or_right c1 c2 assign_in next_var l.var h_v_ge
        have h_eval_eq : Clause.eval (val_of_var (c1.or c2) assign_in next_var) cl = Clause.eval (val_of_var c2 assign_in (next_var + c1.size)) cl := by
          apply Clause.eval_congr; intro l h_l; exact h_eq l h_l
        rw [h_eval_eq]
        exact ih2 (next_var + c1.size) cl h_cl
      · simp at h_cl
        rcases h_cl with (rfl | rfl | rfl)
        all_goals {
          simp [Clause.eval_two, Clause.eval_three, Literal.eval_true, Literal.eval_false, val_of_var, out_var, Circuit.eval, tseitin_aux_next_var]
          <;> cases c1.eval assign_in <;> cases c2.eval assign_in <;> simp
        }
  | xor c1 c2 ih1 ih2 =>
      intro cl h_cl
      simp [tseitin_aux] at h_cl
      rcases h_cl with (h_cl | h_cl | h_cl)
      · have h_eq : ∀ l ∈ cl.lits, val_of_var (c1.xor c2) assign_in next_var l.var = val_of_var c1 assign_in next_var l.var := by
          intro l h_l
          have h_bound := tseitin_aux_var_bound c1 next_var cl h_cl l h_l
          exact val_of_var_xor_left c1 c2 assign_in next_var l.var h_bound
        have h_eval_eq : Clause.eval (val_of_var (c1.xor c2) assign_in next_var) cl = Clause.eval (val_of_var c1 assign_in next_var) cl := by
          apply Clause.eval_congr; intro l h_l; exact h_eq l h_l
        rw [h_eval_eq]
        exact ih1 next_var cl h_cl
      · have h_eq : ∀ l ∈ cl.lits, val_of_var (c1.xor c2) assign_in next_var l.var = val_of_var c2 assign_in (next_var + c1.size) l.var := by
          intro l h_l
          have h_bound := tseitin_aux_var_bound c2 (next_var + c1.size) cl h_cl l h_l
          have h_ge := tseitin_aux_var_ge c2 (next_var + c1.size) cl h_cl l h_l
          have h_v_ge : l.var ≥ next_var + c1.size := by omega
          exact val_of_var_xor_right c1 c2 assign_in next_var l.var h_v_ge
        have h_eval_eq : Clause.eval (val_of_var (c1.xor c2) assign_in next_var) cl = Clause.eval (val_of_var c2 assign_in (next_var + c1.size)) cl := by
          apply Clause.eval_congr; intro l h_l; exact h_eq l h_l
        rw [h_eval_eq]
        exact ih2 (next_var + c1.size) cl h_cl
      · simp at h_cl
        rcases h_cl with (rfl | rfl | rfl | rfl)
        all_goals {
          simp [Clause.eval_three, Literal.eval_true, Literal.eval_false, val_of_var, out_var, Circuit.eval, tseitin_aux_next_var]
          <;> cases c1.eval assign_in <;> cases c2.eval assign_in <;> simp
        }

lemma tseitin_aux_length {n : ℕ} (c : Circuit n) (next_var : ℕ) :
  (tseitin_aux c next_var).1.length ≤ 4 * c.size := by
  induction c with
  | input i => simp [tseitin_aux, Circuit.size]
  | not c1 ih1 => simp [tseitin_aux, Circuit.size, List.length_append]; omega
  | and c1 c2 ih1 ih2 => simp [tseitin_aux, Circuit.size, List.length_append]; omega
  | or c1 c2 ih1 ih2 => simp [tseitin_aux, Circuit.size, List.length_append]; omega
  | xor c1 c2 ih1 ih2 => simp [tseitin_aux, Circuit.size, List.length_append]; omega

lemma not_clauses_sat (v_out v1 : ℕ) (a : ℕ → Bool) :
  (Clause.eval a { lits := [{ var := v_out, pol := false }, { var := v1, pol := false }] } ∧
   Clause.eval a { lits := [{ var := v_out, pol := true }, { var := v1, pol := true }] }) ↔
  a v_out = ! a v1 := by
  cases a v_out <;> cases a v1 <;> simp [Clause.eval_two, Literal.eval_true, Literal.eval_false]

lemma and_clauses_sat (v_out v1 v2 : ℕ) (a : ℕ → Bool) :
  (Clause.eval a { lits := [{ var := v_out, pol := false }, { var := v1, pol := true }] } ∧
   Clause.eval a { lits := [{ var := v_out, pol := false }, { var := v2, pol := true }] } ∧
   Clause.eval a { lits := [{ var := v_out, pol := true }, { var := v1, pol := false }, { var := v2, pol := false }] }) ↔
  a v_out = (a v1 && a v2) := by
  cases a v_out <;> cases a v1 <;> cases a v2 <;> simp [Clause.eval_two, Clause.eval_three, Literal.eval_true, Literal.eval_false]

lemma or_clauses_sat (v_out v1 v2 : ℕ) (a : ℕ → Bool) :
  (Clause.eval a { lits := [{ var := v_out, pol := true }, { var := v1, pol := false }] } ∧
   Clause.eval a { lits := [{ var := v_out, pol := true }, { var := v2, pol := false }] } ∧
   Clause.eval a { lits := [{ var := v_out, pol := false }, { var := v1, pol := true }, { var := v2, pol := true }] }) ↔
  a v_out = (a v1 || a v2) := by
  cases a v_out <;> cases a v1 <;> cases a v2 <;> simp [Clause.eval_two, Clause.eval_three, Literal.eval_true, Literal.eval_false]

lemma xor_clauses_sat (v_out v1 v2 : ℕ) (a : ℕ → Bool) :
  (Clause.eval a { lits := [{ var := v_out, pol := false }, { var := v1, pol := true }, { var := v2, pol := true }] } ∧
   Clause.eval a { lits := [{ var := v_out, pol := false }, { var := v1, pol := false }, { var := v2, pol := false }] } ∧
   Clause.eval a { lits := [{ var := v_out, pol := true }, { var := v1, pol := true }, { var := v2, pol := false }] } ∧
   Clause.eval a { lits := [{ var := v_out, pol := true }, { var := v1, pol := false }, { var := v2, pol := true }] }) ↔
  a v_out = (a v1 ≠ a v2) := by
  cases a v_out <;> cases a v1 <;> cases a v2 <;> simp [Clause.eval_three, Literal.eval_true, Literal.eval_false]

def IsExtension {n : ℕ} (assign_in : Fin n → Bool) (assign_full : ℕ → Bool) : Prop :=
  ∀ i : Fin n, assign_full i.val = assign_in i

theorem enonce {n : ℕ} (c : Circuit n) :
  let F := tseitin c
  (F.num_vars = n + c.size) ∧
  (F.clauses.length ≤ 4 * c.size + 1) ∧
  (∀ assign_in : Fin n → Bool,
    (c.eval assign_in = true) ↔
    (∃ assign_full : ℕ → Bool, IsExtension assign_in assign_full ∧ CNF.eval assign_full F)) := by
  intro F
  constructor
  · simp [F, tseitin]
  constructor
  · simp [F, tseitin, List.length_append]
    have h_len := tseitin_aux_length c n
    omega
  intro assign_in
  constructor
  · intro h_eval
    use canonical_assign c assign_in
    constructor
    · intro i
      simp [canonical_assign, IsExtension]
    · simp [F, tseitin, CNF.eval, List.all_append, List.all_cons]
      constructor
      · intro cl h_cl
        have h_sat := val_of_var_sat c assign_in n cl h_cl
        have h_eq : ∀ l ∈ cl.lits, canonical_assign c assign_in l.var = val_of_var c assign_in n l.var := by
          intro l h_l
          simp [canonical_assign]
          have h_ge := tseitin_aux_var_ge c n cl h_cl l h_l
          omega
        have h_eval_eq : Clause.eval (canonical_assign c assign_in) cl = Clause.eval (val_of_var c assign_in n) cl := by
          apply Clause.eval_congr; intro l h_l; exact h_eq l h_l
        rw [h_eval_eq]
        exact h_sat
      · simp
        have h_out := val_of_var_out c assign_in n
        simp [canonical_assign, h_out, h_eval]
  · intro h_sat
    rcases h_sat with ⟨assign_full, h_ext, h_sat_F⟩
    simp [F, tseitin, CNF.eval, List.all_append, List.all_cons] at h_sat_F
    have h_out_sat := h_sat_F.2
    simp at h_out_sat
    have h_clauses := h_sat_F.1
    have h_eval_eq : assign_full (out_var c n) = c.eval assign_in := by
      induction c with
      | input i =>
          simp [out_var, Circuit.eval]
          exact (h_ext i).symm
      | not c1 ih1 =>
          simp [out_var, Circuit.eval]
          have h1 : ∀ cl ∈ (tseitin_aux c1 n).1, Clause.eval assign_full cl = true := by
            intro cl h_cl; exact h_clauses cl (by simp [tseitin_aux, h_cl])
          have h_ih := ih1 assign_full h_ext h1
          have h_gate := not_clauses_sat (n + c1.size) (out_var c1 n) assign_full
          have h_cls_sat : (Clause.eval assign_full { lits := [{ var := n + c1.size, pol := false }, { var := out_var c1 n, pol := false }] } ∧
                           Clause.eval assign_full { lits := [{ var := n + c1.size, pol := true }, { var := out_var c1 n, pol := true }] }) := by
            have h1_mem : _ ∈ (tseitin_aux (c1.not) n).1 := by simp [tseitin_aux, out_var_eq c1 n, tseitin_aux_next_var c1 n]
            have h2_mem : _ ∈ (tseitin_aux (c1.not) n).1 := by simp [tseitin_aux, out_var_eq c1 n, tseitin_aux_next_var c1 n]
            exact ⟨h_clauses _ h1_mem, h_clauses _ h2_mem⟩
          simp [h_ih, out_var_eq] at h_gate
          exact h_gate.mp h_cls_sat
      | and c1 c2 ih1 ih2 =>
          simp [out_var, Circuit.eval]
          have h1 : ∀ cl ∈ (tseitin_aux c1 n).1, Clause.eval assign_full cl = true := by
            intro cl h_cl; exact h_clauses cl (by simp [tseitin_aux, h_cl])
          have h2 : ∀ cl ∈ (tseitin_aux c2 (n + c1.size)).1, Clause.eval assign_full cl = true := by
            intro cl h_cl; exact h_clauses cl (by simp [tseitin_aux, h_cl])
          have h_ih1 := ih1 assign_full h_ext h1
          have h_ih2 := ih2 assign_full h_ext h2
          have h_gate := and_clauses_sat (n + c1.size + c2.size) (out_var c1 n) (out_var c2 (n + c1.size)) assign_full
          have h_cls_sat : (Clause.eval assign_full { lits := [{ var := n + c1.size + c2.size, pol := false }, { var := out_var c1 n, pol := true }] } ∧
                           Clause.eval assign_full { lits := [{ var := n + c1.size + c2.size, pol := false }, { var := out_var c2 (n + c1.size), pol := true }] } ∧
                           Clause.eval assign_full { lits := [{ var := n + c1.size + c2.size, pol := true }, { var := out_var c1 n, pol := false }, { var := out_var c2 (n + c1.size), pol := false }] }) := by
            have h1_mem : _ ∈ (tseitin_aux (c1.and c2) n).1 := by simp [tseitin_aux, out_var_eq c1 n, out_var_eq c2 (n + c1.size), tseitin_aux_next_var c1 n, tseitin_aux_next_var c2 (n + c1.size)]
            have h2_mem : _ ∈ (tseitin_aux (c1.and c2) n).1 := by simp [tseitin_aux, out_var_eq c1 n, out_var_eq c2 (n + c1.size), tseitin_aux_next_var c1 n, tseitin_aux_next_var c2 (n + c1.size)]
            have h3_mem : _ ∈ (tseitin_aux (c1.and c2) n).1 := by simp [tseitin_aux, out_var_eq c1 n, out_var_eq c2 (n + c1.size), tseitin_aux_next_var c1 n, tseitin_aux_next_var c2 (n + c1.size)]
            exact ⟨h_clauses _ h1_mem, h_clauses _ h2_mem, h_clauses _ h3_mem⟩
          simp [h_ih1, h_ih2, out_var_eq] at h_gate
          exact h_gate.mp h_cls_sat
      | or c1 c2 ih1 ih2 =>
          simp [out_var, Circuit.eval]
          have h1 : ∀ cl ∈ (tseitin_aux c1 n).1, Clause.eval assign_full cl = true := by
            intro cl h_cl; exact h_clauses cl (by simp [tseitin_aux, h_cl])
          have h2 : ∀ cl ∈ (tseitin_aux c2 (n + c1.size)).1, Clause.eval assign_full cl = true := by
            intro cl h_cl; exact h_clauses cl (by simp [tseitin_aux, h_cl])
          have h_ih1 := ih1 assign_full h_ext h1
          have h_ih2 := ih2 assign_full h_ext h2
          have h_gate := or_clauses_sat (n + c1.size + c2.size) (out_var c1 n) (out_var c2 (n + c1.size)) assign_full
          have h_cls_sat : (Clause.eval assign_full { lits := [{ var := n + c1.size + c2.size, pol := true }, { var := out_var c1 n, pol := false }] } ∧
                           Clause.eval assign_full { lits := [{ var := n + c1.size + c2.size, pol := true }, { var := out_var c2 (n + c1.size), pol := false }] } ∧
                           Clause.eval assign_full { lits := [{ var := n + c1.size + c2.size, pol := false }, { var := out_var c1 n, pol := true }, { var := out_var c2 (n + c1.size), pol := true }] }) := by
            have h1_mem : _ ∈ (tseitin_aux (c1.or c2) n).1 := by simp [tseitin_aux, out_var_eq c1 n, out_var_eq c2 (n + c1.size), tseitin_aux_next_var c1 n, tseitin_aux_next_var c2 (n + c1.size)]
            have h2_mem : _ ∈ (tseitin_aux (c1.or c2) n).1 := by simp [tseitin_aux, out_var_eq c1 n, out_var_eq c2 (n + c1.size), tseitin_aux_next_var c1 n, tseitin_aux_next_var c2 (n + c1.size)]
            have h3_mem : _ ∈ (tseitin_aux (c1.or c2) n).1 := by simp [tseitin_aux, out_var_eq c1 n, out_var_eq c2 (n + c1.size), tseitin_aux_next_var c1 n, tseitin_aux_next_var c2 (n + c1.size)]
            exact ⟨h_clauses _ h1_mem, h_clauses _ h2_mem, h_clauses _ h3_mem⟩
          simp [h_ih1, h_ih2, out_var_eq] at h_gate
          exact h_gate.mp h_cls_sat
      | xor c1 c2 ih1 ih2 =>
          simp [out_var, Circuit.eval]
          have h1 : ∀ cl ∈ (tseitin_aux c1 n).1, Clause.eval assign_full cl = true := by
            intro cl h_cl; exact h_clauses cl (by simp [tseitin_aux, h_cl])
          have h2 : ∀ cl ∈ (tseitin_aux c2 (n + c1.size)).1, Clause.eval assign_full cl = true := by
            intro cl h_cl; exact h_clauses cl (by simp [tseitin_aux, h_cl])
          have h_ih1 := ih1 assign_full h_ext h1
          have h_ih2 := ih2 assign_full h_ext h2
          have h_gate := xor_clauses_sat (n + c1.size + c2.size) (out_var c1 n) (out_var c2 (n + c1.size)) assign_full
          have h_cls_sat : (Clause.eval assign_full { lits := [{ var := n + c1.size + c2.size, pol := false }, { var := out_var c1 n, pol := true }, { var := out_var c2 (n + c1.size), pol := true }] } ∧
                           Clause.eval assign_full { lits := [{ var := n + c1.size + c2.size, pol := false }, { var := out_var c1 n, pol := false }, { var := out_var c2 (n + c1.size), pol := false }] } ∧
                           Clause.eval assign_full { lits := [{ var := n + c1.size + c2.size, pol := true }, { var := out_var c1 n, pol := true }, { var := out_var c2 (n + c1.size), pol := false }] } ∧
                           Clause.eval assign_full { lits := [{ var := n + c1.size + c2.size, pol := true }, { var := out_var c1 n, pol := false }, { var := out_var c2 (n + c1.size), pol := true }] }) := by
            have h1_mem : _ ∈ (tseitin_aux (c1.xor c2) n).1 := by simp [tseitin_aux, out_var_eq c1 n, out_var_eq c2 (n + c1.size), tseitin_aux_next_var c1 n, tseitin_aux_next_var c2 (n + c1.size)]
            have h2_mem : _ ∈ (tseitin_aux (c1.xor c2) n).1 := by simp [tseitin_aux, out_var_eq c1 n, out_var_eq c2 (n + c1.size), tseitin_aux_next_var c1 n, tseitin_aux_next_var c2 (n + c1.size)]
            have h3_mem : _ ∈ (tseitin_aux (c1.xor c2) n).1 := by simp [tseitin_aux, out_var_eq c1 n, out_var_eq c2 (n + c1.size), tseitin_aux_next_var c1 n, tseitin_aux_next_var c2 (n + c1.size)]
            have h4_mem : _ ∈ (tseitin_aux (c1.xor c2) n).1 := by simp [tseitin_aux, out_var_eq c1 n, out_var_eq c2 (n + c1.size), tseitin_aux_next_var c1 n, tseitin_aux_next_var c2 (n + c1.size)]
            exact ⟨h_clauses _ h1_mem, h_clauses _ h2_mem, h_clauses _ h3_mem, h_clauses _ h4_mem⟩
          simp [h_ih1, h_ih2, out_var_eq] at h_gate
          exact h_gate.mp h_cls_sat
    have h_out_var_eq : (tseitin_aux c n).2.1 = out_var c n := (out_var_eq c n).symm
    rw [h_out_var_eq] at h_out_sat
    rw [← h_eval_eq] at h_out_sat
    exact h_out_sat