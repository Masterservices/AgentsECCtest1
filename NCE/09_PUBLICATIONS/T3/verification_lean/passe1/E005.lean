import Mathlib

def Var := ℕ

inductive Circuit : Type where
  | var : Var → Circuit
  | not : Circuit → Circuit
  | and : Circuit → Circuit → Circuit
  | or : Circuit → Circuit → Circuit

def Assignment := Var → Bool

def eval_circuit : Circuit → Assignment → Bool
  | .var x, σ => σ x
  | .not c, σ => !(eval_circuit c σ)
  | .and c₁ c₂, σ => eval_circuit c₁ σ && eval_circuit c₂ σ
  | .or c₁ c₂, σ => eval_circuit c₁ σ || eval_circuit c₂ σ

inductive Literal : Type where
  | pos : Var → Literal
  | neg : Var → Literal

def Clause := List Literal
def CNF := List Clause

instance : HAppend CNF CNF CNF := ⟨List.append⟩

def eval_literal : Literal → Assignment → Bool
  | .pos x, σ => σ x
  | .neg x, σ => !(σ x)

def eval_clause (cl : Clause) (σ : Assignment) : Bool :=
  cl.any (fun l => eval_literal l σ)

def eval_cnf (Φ : CNF) (σ : Assignment) : Bool :=
  Φ.all (fun cl => eval_clause cl σ)

structure TseitinResult where
  cnf : CNF
  output_var : Var
  next_var : Var

def tseitin_aux : Circuit → Var → TseitinResult
  | .var x, nv => ⟨[], x, nv⟩
  | .not c₁, nv =>
    let r₁ := tseitin_aux c₁ nv
    let y := r₁.next_var
    ⟨r₁.cnf ++ [[.neg y, .neg r₁.output_var], [.pos y, .pos r₁.output_var]], y, y + 1⟩
  | .and c₁ c₂, nv =>
    let r₁ := tseitin_aux c₁ nv
    let r₂ := tseitin_aux c₂ r₁.next_var
    let y := r₂.next_var
    ⟨r₁.cnf ++ r₂.cnf ++ [[.neg y, .pos r₁.output_var], [.neg y, .pos r₂.output_var],
       [.pos y, .neg r₁.output_var, .neg r₂.output_var]], y, y + 1⟩
  | .or c₁ c₂, nv =>
    let r₁ := tseitin_aux c₁ nv
    let r₂ := tseitin_aux c₂ r₁.next_var
    let y := r₂.next_var
    ⟨r₁.cnf ++ r₂.cnf ++ [[.neg y, .pos r₁.output_var, .pos r₂.output_var],
       [.pos y, .neg r₁.output_var], [.pos y, .neg r₂.output_var]], y, y + 1⟩

def tseitin_transform (c : Circuit) (nv : Var) : CNF × Var :=
  let r := tseitin_aux c nv
  (r.cnf ++ [[.pos r.output_var]], r.output_var)

def restrict_to_inputs (σ : Assignment) (n : Nat) : Assignment :=
  fun x => if x < n then σ x else false

def all_vars_lt : Circuit → Nat → Prop
  | .var x, n => x < n
  | .not c, n => all_vars_lt c n
  | .and c₁ c₂, n => all_vars_lt c₁ n ∧ all_vars_lt c₂ n
  | .or c₁ c₂, n => all_vars_lt c₁ n ∧ all_vars_lt c₂ n

lemma eval_cnf_append_left {Φ₁ Φ₂ : CNF} {M : Assignment}
  (h : eval_cnf (Φ₁ ++ Φ₂) M = true) : eval_cnf Φ₁ M = true := by
  simp only [eval_cnf, List.all_eq_true] at h ⊢
  intro cl hcl
  exact h cl (Or.inl hcl)

lemma eval_cnf_append_right {Φ₁ Φ₂ : CNF} {M : Assignment}
  (h : eval_cnf (Φ₁ ++ Φ₂) M = true) : eval_cnf Φ₂ M = true := by
  simp only [eval_cnf, List.all_eq_true] at h ⊢
  intro cl hcl
  exact h cl (Or.inr hcl)

lemma not_gate_correct (y a : Var) (M : Assignment)
  (h1 : eval_clause [.neg y, .neg a] M = true)
  (h2 : eval_clause [.pos y, .pos a] M = true) :
  M y = !M a := by
  unfold eval_clause eval_literal at h1 h2
  simp only [List.any, Bool.or_false] at h1 h2
  cases hy : M y <;> cases ha : M a <;>
    simp [hy, ha] at h1 h2 ⊢

lemma and_gate_correct (y a b : Var) (M : Assignment)
  (h1 : eval_clause [.neg y, .pos a] M = true)
  (h2 : eval_clause [.neg y, .pos b] M = true)
  (h3 : eval_clause [.pos y, .neg a, .neg b] M = true) :
  M y = (M a && M b) := by
  unfold eval_clause eval_literal at h1 h2 h3
  simp only [List.any, Bool.or_false] at h1 h2 h3
  cases hy : M y <;> cases ha : M a <;> cases hb : M b <;>
    simp [hy, ha, hb] at h1 h2 h3 ⊢

lemma or_gate_correct (y a b : Var) (M : Assignment)
  (h1 : eval_clause [.neg y, .pos a, .pos b] M = true)
  (h2 : eval_clause [.pos y, .neg a] M = true)
  (h3 : eval_clause [.pos y, .neg b] M = true) :
  M y = (M a || M b) := by
  unfold eval_clause eval_literal at h1 h2 h3
  simp only [List.any, Bool.or_false] at h1 h2 h3
  cases hy : M y <;> cases ha : M a <;> cases hb : M b <;>
    simp [hy, ha, hb] at h1 h2 h3 ⊢

lemma eval_circuit_restrict (c : Circuit) (σ : Assignment) (n : Nat)
  (h : all_vars_lt c n) :
  eval_circuit c σ = eval_circuit c (restrict_to_inputs σ n) := by
  induction c with
  | var x =>
    simp only [eval_circuit, restrict_to_inputs, all_vars_lt] at h ⊢
    rw [if_pos h]
  | not c₁ ih =>
    simp only [eval_circuit, all_vars_lt] at h ⊢
    simp only [ih h]
  | and c₁ c₂ ih₁ ih₂ =>
    simp only [eval_circuit, all_vars_lt] at h ⊢
    simp only [ih₁ h.1, ih₂ h.2]
  | or c₁ c₂ ih₁ ih₂ =>
    simp only [eval_circuit, all_vars_lt] at h ⊢
    simp only [ih₁ h.1, ih₂ h.2]

theorem tseitin_aux_correct (c : Circuit) (nv : Var) (M : Assignment)
  (h : eval_cnf (tseitin_aux c nv).cnf M = true) :
  M (tseitin_aux c nv).output_var = eval_circuit c M := by
  induction c generalizing nv with
  | var x =>
    dsimp only [tseitin_aux, eval_circuit]
  | not c₁ ih =>
    dsimp only [tseitin_aux] at h ⊢
    have h_cnf₁ : eval_cnf (tseitin_aux c₁ nv).cnf M = true := eval_cnf_append_left h
    have h_clauses : eval_cnf [[.neg (tseitin_aux c₁ nv).next_var, .neg (tseitin_aux c₁ nv).output_var],
                               [.pos (tseitin_aux c₁ nv).next_var, .pos (tseitin_aux c₁ nv).output_var]] M = true :=
      eval_cnf_append_right h
    have ih_app : M (tseitin_aux c₁ nv).output_var = eval_circuit c₁ M := ih nv h_cnf₁
    simp only [eval_cnf, List.all_eq_true] at h_clauses
    have hc1 : eval_clause [.neg (tseitin_aux c₁ nv).next_var, .neg (tseitin_aux c₁ nv).output_var] M = true :=
      h_clauses _ (by simp)
    have hc2 : eval_clause [.pos (tseitin_aux c₁ nv).next_var, .pos (tseitin_aux c₁ nv).output_var] M = true :=
      h_clauses _ (by simp)
    have hgate := not_gate_correct _ _ M hc1 hc2
    simp only [hgate, ih_app, eval_circuit]
  | and c₁ c₂ ih₁ ih₂ =>
    dsimp only [tseitin_aux] at h ⊢
    have h_lr : eval_cnf ((tseitin_aux c₁ nv).cnf ++ (tseitin_aux c₂ (tseitin_aux c₁ nv).next_var).cnf) M = true :=
      eval_cnf_append_left h
    have h_clauses : eval_cnf [[.neg (tseitin_aux c₂ (tseitin_aux c₁ nv).next_var).next_var, .pos (tseitin_aux c₁ nv).output_var],
                               [.neg (tseitin_aux c₂ (tseitin_aux c₁ nv).next_var).next_var, .pos (tseitin_aux c₂ (tseitin_aux c₁ nv).next_var).output_var],
                               [.pos (tseitin_aux c₂ (tseitin_aux c₁ nv).next_var).next_var, .neg (tseitin_aux c₁ nv).output_var, .neg (tseitin_aux c₂ (tseitin_aux c₁ nv).next_var).output_var]] M = true :=
      eval_cnf_append_right h
    have h_cnf₁ : eval_cnf (tseitin_aux c₁ nv).cnf M = true := eval_cnf_append_left h_lr
    have h_cnf₂ : eval_cnf (tseitin_aux c₂ (tseitin_aux c₁ nv).next_var).cnf M = true := eval_cnf_append_right h_lr
    have ih₁_app : M (tseitin_aux c₁ nv).output_var = eval_circuit c₁ M := ih₁ nv h_cnf₁
    have ih₂_app : M (tseitin_aux c₂ (tseitin_aux c₁ nv).next_var).output_var = eval_circuit c₂ M :=
      ih₂ (tseitin_aux c₁ nv).next_var h_cnf₂
    simp only [eval_cnf, List.all_eq_true] at h_clauses
    have hc1 : eval_clause [.neg (tseitin_aux c₂ (tseitin_aux c₁ nv).next_var).next_var, .pos (tseitin_aux c₁ nv).output_var] M = true :=
      h_clauses _ (by simp)
    have hc2 : eval_clause [.neg (tseitin_aux c₂ (tseitin_aux c₁ nv).next_var).next_var, .pos (tseitin_aux c₂ (tseitin_aux c₁ nv).next_var).output_var] M = true :=
      h_clauses _ (by simp)
    have hc3 : eval_clause [.pos (tseitin_aux c₂ (tseitin_aux c₁ nv).next_var).next_var, .neg (tseitin_aux c₁ nv).output_var, .neg (tseitin_aux c₂ (tseitin_aux c₁ nv).next_var).output_var] M = true :=
      h_clauses _ (by simp)
    have hgate := and_gate_correct _ _ _ M hc1 hc2 hc3
    simp only [hgate, ih₁_app, ih₂_app, eval_circuit]
  | or c₁ c₂ ih₁ ih₂ =>
    dsimp only [tseitin_aux] at h ⊢
    have h_lr : eval_cnf ((tseitin_aux c₁ nv).cnf ++ (tseitin_aux c₂ (tseitin_aux c₁ nv).next_var).cnf) M = true :=
      eval_cnf_append_left h
    have h_clauses : eval_cnf [[.neg (tseitin_aux c₂ (tseitin_aux c₁ nv).next_var).next_var, .pos (tseitin_aux c₁ nv).output_var, .pos (tseitin_aux c₂ (tseitin_aux c₁ nv).next_var).output_var],
                               [.pos (tseitin_aux c₂ (tseitin_aux c₁ nv).next_var).next_var, .neg (tseitin_aux c₁ nv).output_var],
                               [.pos (tseitin_aux c₂ (tseitin_aux c₁ nv).next_var).next_var, .neg (tseitin_aux c₂ (tseitin_aux c₁ nv).next_var).output_var]] M = true :=
      eval_cnf_append_right h
    have h_cnf₁ : eval_cnf (tseitin_aux c₁ nv).cnf M = true := eval_cnf_append_left h_lr
    have h_cnf₂ : eval_cnf (tseitin_aux c₂ (tseitin_aux c₁ nv).next_var).cnf M = true := eval_cnf_append_right h_lr
    have ih₁_app : M (tseitin_aux c₁ nv).output_var = eval_circuit c₁ M := ih₁ nv h_cnf₁
    have ih₂_app : M (tseitin_aux c₂ (tseitin_aux c₁ nv).next_var).output_var = eval_circuit c₂ M :=
      ih₂ (tseitin_aux c₁ nv).next_var h_cnf₂
    simp only [eval_cnf, List.all_eq_true] at h_clauses
    have hc1 : eval_clause [.neg (tseitin_aux c₂ (tseitin_aux c₁ nv).next_var).next_var, .pos (tseitin_aux c₁ nv).output_var, .pos (tseitin_aux c₂ (tseitin_aux c₁ nv).next_var).output_var] M = true :=
      h_clauses _ (by simp)
    have hc2 : eval_clause [.pos (tseitin_aux c₂ (tseitin_aux c₁ nv).next_var).next_var, .neg (tseitin_aux c₁ nv).output_var] M = true :=
      h_clauses _ (by simp)
    have hc3 : eval_clause [.pos (tseitin_aux c₂ (tseitin_aux c₁ nv).next_var).next_var, .neg (tseitin_aux c₂ (tseitin_aux c₁ nv).next_var).output_var] M = true :=
      h_clauses _ (by simp)
    have hgate := or_gate_correct _ _ _ M hc1 hc2 hc3
    simp only [hgate, ih₁_app, ih₂_app, eval_circuit]

theorem enonce
  (c : Circuit)
  (num_input_vars : Nat)
  (M : Assignment)
  (h_vars : all_vars_lt c num_input_vars)
  (hM : eval_cnf (tseitin_transform c num_input_vars).1 M = true) :
  eval_circuit c (restrict_to_inputs M num_input_vars) = true := by
  dsimp only [tseitin_transform] at hM
  have h_aux : eval_cnf (tseitin_aux c num_input_vars).cnf M = true := eval_cnf_append_left hM
  have h_output : M (tseitin_aux c num_input_vars).output_var = true := by
    have h_unit : eval_cnf [[.pos (tseitin_aux c num_input_vars).output_var]] M = true := eval_cnf_append_right hM
    unfold eval_cnf at h_unit
    simp only [List.all, Bool.and_true] at h_unit
    unfold eval_clause at h_unit
    simp only [List.any, Bool.or_false] at h_unit
    unfold eval_literal at h_unit
    exact h_unit
  have h_correct := tseitin_aux_correct c num_input_vars M h_aux
  have h_restrict := eval_circuit_restrict c M num_input_vars h_vars
  rw [← h_restrict, ← h_correct]
  exact h_output