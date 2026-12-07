import Mathlib

abbrev Var := ℕ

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
    let new_clauses : CNF := [[.neg y, .neg r₁.output_var], [.pos y, .pos r₁.output_var]]
    ⟨r₁.cnf ++ new_clauses, y, y + 1⟩
  | .and c₁ c₂, nv =>
    let r₁ := tseitin_aux c₁ nv
    let r₂ := tseitin_aux c₂ r₁.next_var
    let y := r₂.next_var
    let new_clauses : CNF := [[.neg y, .pos r₁.output_var], [.neg y, .pos r₂.output_var],
       [.pos y, .neg r₁.output_var, .neg r₂.output_var]]
    ⟨r₁.cnf ++ r₂.cnf ++ new_clauses, y, y + 1⟩
  | .or c₁ c₂, nv =>
    let r₁ := tseitin_aux c₁ nv
    let r₂ := tseitin_aux c₂ r₁.next_var
    let y := r₂.next_var
    let new_clauses : CNF := [[.neg y, .pos r₁.output_var, .pos r₂.output_var],
       [.pos y, .neg r₁.output_var], [.pos y, .neg r₂.output_var]]
    ⟨r₁.cnf ++ r₂.cnf ++ new_clauses, y, y + 1⟩

def tseitin_transform (c : Circuit) (nv : Var) : CNF × Var :=
  let r := tseitin_aux c nv
  let unit_clause : CNF := [[.pos r.output_var]]
  (r.cnf ++ unit_clause, r.output_var)

def restrict_to_inputs (σ : Assignment) (n : Nat) : Assignment :=
  fun x => if x < n then σ x else false

def all_vars_lt : Circuit → Nat → Prop
  | .var x, n => x < n
  | .not c, n => all_vars_lt c n
  | .and c₁ c₂, n => all_vars_lt c₁ n ∧ all_vars_lt c₂ n
  | .or c₁ c₂, n => all_vars_lt c₁ n ∧ all_vars_lt c₂ n

-- ======== Lemmes auxiliaires ========

lemma eval_cnf_append {Φ₁ Φ₂ : CNF} {M : Assignment} :
    eval_cnf (Φ₁ ++ Φ₂) M = true ↔ eval_cnf Φ₁ M = true ∧ eval_cnf Φ₂ M = true := by
  simp only [eval_cnf, List.all_eq_true, List.mem_append]
  constructor
  · intro h; constructor <;> intro cl hcl
    · exact h cl (Or.inl hcl)
    · exact h cl (Or.inr hcl)
  · rintro ⟨h₁, h₂⟩ cl (hcl | hcl)
    · exact h₁ cl hcl
    · exact h₂ cl hcl

lemma eval_cnf_append_left {Φ₁ Φ₂ : CNF} {M : Assignment}
    (h : eval_cnf (Φ₁ ++ Φ₂) M = true) : eval_cnf Φ₁ M = true :=
  (eval_cnf_append.mp h).1

lemma eval_cnf_append_right {Φ₁ Φ₂ : CNF} {M : Assignment}
    (h : eval_cnf (Φ₁ ++ Φ₂) M = true) : eval_cnf Φ₂ M = true :=
  (eval_cnf_append.mp h).2

lemma all_vars_lt_mono {c : Circuit} {n m : Nat}
    (h : all_vars_lt c n) (hle : n ≤ m) : all_vars_lt c m := by
  induction c generalizing n m with
  | var x => exact Nat.lt_of_lt_of_le h hle
  | not c ih => exact ih h hle
  | and c₁ c₂ ih₁ ih₂ => exact ⟨ih₁ h.1 hle, ih₂ h.2 hle⟩
  | or c₁ c₂ ih₁ ih₂ => exact ⟨ih₁ h.1 hle, ih₂ h.2 hle⟩

lemma tseitin_aux_next_var_ge (c : Circuit) (nv : Var) :
    nv ≤ (tseitin_aux c nv).next_var := by
  induction c generalizing nv with
  | var x => rfl
  | not c₁ ih =>
    dsimp [tseitin_aux]
    exact Nat.le_trans ih (Nat.le_succ _)
  | and c₁ c₂ ih₁ ih₂ =>
    dsimp [tseitin_aux]
    have h1 : nv ≤ (tseitin_aux c₁ nv).next_var := ih₁ nv
    have h2 : (tseitin_aux c₁ nv).next_var ≤ (tseitin_aux c₂ (tseitin_aux c₁ nv).next_var).next_var := ih₂ _
    exact Nat.le_trans (Nat.le_trans h1 h2) (Nat.le_succ _)
  | or c₁ c₂ ih₁ ih₂ =>
    dsimp [tseitin_aux]
    have h1 : nv ≤ (tseitin_aux c₁ nv).next_var := ih₁ nv
    have h2 : (tseitin_aux c₁ nv).next_var ≤ (tseitin_aux c₂ (tseitin_aux c₁ nv).next_var).next_var := ih₂ _
    exact Nat.le_trans (Nat.le_trans h1 h2) (Nat.le_succ _)

-- ======== Correction des portes Tseitin ========

lemma tseitin_not_correct {y v : Var} {M : Assignment}
    (h1 : eval_clause [.neg y, .neg v] M = true)
    (h2 : eval_clause [.pos y, .pos v] M = true) :
    M y = !M v := by
  simp only [eval_clause, eval_literal, List.any_cons, List.any_nil,
    Bool.or_eq_true, Bool.not_eq_true] at h1 h2
  cases hy : M y <;> cases hv : M v <;>
    simp [hy, hv] at h1 h2 ⊢ <;> (try contradiction) <;> (try rfl)

lemma tseitin_and_correct {y v1 v2 : Var} {M : Assignment}
    (h1 : eval_clause [.neg y, .pos v1] M = true)
    (h2 : eval_clause [.neg y, .pos v2] M = true)
    (h3 : eval_clause [.pos y, .neg v1, .neg v2] M = true) :
    M y = (M v1 && M v2) := by
  simp only [eval_clause, eval_literal, List.any_cons, List.any_nil,
    Bool.or_eq_true, Bool.not_eq_true, Bool.and_eq_true] at h1 h2 h3
  cases hy : M y <;> cases hv1 : M v1 <;> cases hv2 : M v2 <;>
    simp [hy, hv1, hv2] at h1 h2 h3 ⊢ <;> (try contradiction) <;> (try rfl)

lemma tseitin_or_correct {y v1 v2 : Var} {M : Assignment}
    (h1 : eval_clause [.neg y, .pos v1, .pos v2] M = true)
    (h2 : eval_clause [.pos y, .neg v1] M = true)
    (h3 : eval_clause [.pos y, .neg v2] M = true) :
    M y = (M v1 || M v2) := by
  simp only [eval_clause, eval_literal, List.any_cons, List.any_nil,
    Bool.or_eq_true, Bool.not_eq_true] at h1 h2 h3
  cases hy : M y <;> cases hv1 : M v1 <;> cases hv2 : M v2 <;>
    simp [hy, hv1, hv2] at h1 h2 h3 ⊢ <;> (try contradiction) <;> (try rfl)

-- ======== Lemme principal : correction de tseitin_aux ========

lemma tseitin_aux_correct (c : Circuit) (nv : Var) (M : Assignment)
    (hvars : all_vars_lt c nv)
    (hsat : eval_cnf (tseitin_aux c nv).cnf M = true) :
    M (tseitin_aux c nv).output_var = eval_circuit c M := by
  induction c generalizing nv with
  | var x =>
    dsimp [tseitin_aux, eval_circuit]
    rfl
  | not c₁ ih =>
    dsimp [tseitin_aux] at hsat ⊢
    let r₁ := tseitin_aux c₁ nv
    let y := r₁.next_var
    dsimp [r₁, y] at hsat ⊢
    have h_r₁ : eval_cnf r₁.cnf M = true := eval_cnf_append_left hsat
    let new_clauses : CNF := [[.neg y, .neg r₁.output_var], [.pos y, .pos r₁.output_var]]
    have h_cls : eval_cnf new_clauses M = true := eval_cnf_append_right hsat
    have ih_app := ih nv hvars h_r₁
    have h_cls_prop : ∀ cl ∈ new_clauses, eval_clause cl M = true := by
      simp only [eval_cnf] at h_cls
      exact List.all_eq_true.mp h_cls
    have hcl1 : eval_clause [.neg y, .neg r₁.output_var] M = true := h_cls_prop _ (by simp [new_clauses])
    have hcl2 : eval_clause [.pos y, .pos r₁.output_var] M = true := h_cls_prop _ (by simp [new_clauses])
    have h_not := tseitin_not_correct hcl1 hcl2
    rw [h_not, ih_app]
    rfl
  | and c₁ c₂ ih₁ ih₂ =>
    dsimp [tseitin_aux] at hsat ⊢
    let r₁ := tseitin_aux c₁ nv
    let r₂ := tseitin_aux c₂ r₁.next_var
    let y := r₂.next_var
    dsimp [r₁, r₂, y] at hsat ⊢
    let new_clauses : CNF := [[.neg y, .pos r₁.output_var], [.neg y, .pos r₂.output_var],
       [.pos y, .neg r₁.output_var, .neg r₂.output_var]]
    have hvars₁ : all_vars_lt c₁ nv := hvars.1
    have hvars₂ : all_vars_lt c₂ nv := hvars.2
    have hvars₂' : all_vars_lt c₂ r₁.next_var :=
      all_vars_lt_mono hvars₂ (tseitin_aux_next_var_ge c₁ nv)
    have h_app : eval_cnf (r₁.cnf ++ (r₂.cnf ++ new_clauses)) M = true := by
      simpa [List.append_assoc] using hsat
    have h_r₁ : eval_cnf r₁.cnf M = true := eval_cnf_append_left h_app
    have h_rest : eval_cnf (r₂.cnf ++ new_clauses) M = true := eval_cnf_append_right h_app
    have h_r₂ : eval_cnf r₂.cnf M = true := eval_cnf_append_left h_rest
    have h_cls : eval_cnf new_clauses M = true := eval_cnf_append_right h_rest
    have ih₁_app := ih₁ nv hvars₁ h_r₁
    have ih₂_app := ih₂ r₁.next_var hvars₂' h_r₂
    have h_cls_prop : ∀ cl ∈ new_clauses, eval_clause cl M = true := by
      simp only [eval_cnf] at h_cls
      exact List.all_eq_true.mp h_cls
    have hcl1 : eval_clause [.neg y, .pos r₁.output_var] M = true := h_cls_prop _ (by simp [new_clauses])
    have hcl2 : eval_clause [.neg y, .pos r₂.output_var] M = true := h_cls_prop _ (by simp [new_clauses])
    have hcl3 : eval_clause [.pos y, .neg r₁.output_var, .neg r₂.output_var] M = true := h_cls_prop _ (by simp [new_clauses])
    have h_and := tseitin_and_correct hcl1 hcl2 hcl3
    rw [h_and, ih₁_app, ih₂_app]
    rfl
  | or c₁ c₂ ih₁ ih₂ =>
    dsimp [tseitin_aux] at hsat ⊢
    let r₁ := tseitin_aux c₁ nv
    let r₂ := tseitin_aux c₂ r₁.next_var
    let y := r₂.next_var
    dsimp [r₁, r₂, y] at hsat ⊢
    let new_clauses : CNF := [[.neg y, .pos r₁.output_var, .pos r₂.output_var],
       [.pos y, .neg r₁.output_var], [.pos y, .neg r₂.output_var]]
    have hvars₁ : all_vars_lt c₁ nv := hvars.1
    have hvars₂ : all_vars_lt c₂ nv := hvars.2
    have hvars₂' : all_vars_lt c₂ r₁.next_var :=
      all_vars_lt_mono hvars₂ (tseitin_aux_next_var_ge c₁ nv)
    have h_app : eval_cnf (r₁.cnf ++ (r₂.cnf ++ new_clauses)) M = true := by
      simpa [List.append_assoc] using hsat
    have h_r₁ : eval_cnf r₁.cnf M = true := eval_cnf_append_left h_app
    have h_rest : eval_cnf (r₂.cnf ++ new_clauses) M = true := eval_cnf_append_right h_app
    have h_r₂ : eval_cnf r₂.cnf M = true := eval_cnf_append_left h_rest
    have h_cls : eval_cnf new_clauses M = true := eval_cnf_append_right h_rest
    have ih₁_app := ih₁ nv hvars₁ h_r₁
    have ih₂_app := ih₂ r₁.next_var hvars₂' h_r₂
    have h_cls_prop : ∀ cl ∈ new_clauses, eval_clause cl M = true := by
      simp only [eval_cnf] at h_cls
      exact List.all_eq_true.mp h_cls
    have hcl1 : eval_clause [.neg y, .pos r₁.output_var, .pos r₂.output_var] M = true := h_cls_prop _ (by simp [new_clauses])
    have hcl2 : eval_clause [.pos y, .neg r₁.output_var] M = true := h_cls_prop _ (by simp [new_clauses])
    have hcl3 : eval_clause [.pos y, .neg r₂.output_var] M = true := h_cls_prop _ (by simp [new_clauses])
    have h_or := tseitin_or_correct hcl1 hcl2 hcl3
    rw [h_or, ih₁_app, ih₂_app]
    rfl

-- ======== L'évaluation d'un circuit ne dépend que de ses variables d'entrée ========

lemma eval_circuit_restrict (c : Circuit) (M : Assignment) (n : Nat)
    (hvars : all_vars_lt c n) :
    eval_circuit c (restrict_to_inputs M n) = eval_circuit c M := by
  induction c generalizing n with
  | var x =>
    simp [eval_circuit, restrict_to_inputs]
    have : x < n := hvars
    simp [this]
  | not c₁ ih =>
    simp [eval_circuit]
    exact ih n hvars
  | and c₁ c₂ ih₁ ih₂ =>
    simp [eval_circuit]
    rw [ih₁ n hvars.1, ih₂ n hvars.2]
  | or c₁ c₂ ih₁ ih₂ =>
    simp [eval_circuit]
    rw [ih₁ n hvars.1, ih₂ n hvars.2]

-- ======== Théorème principal ========

theorem enonce (C : Circuit) (nv : Var) (M : Assignment)
    (hvars : all_vars_lt C nv)
    (hmodel : eval_cnf (tseitin_transform C nv).fst M = true) :
    eval_circuit C (restrict_to_inputs M nv) = true := by
  dsimp [tseitin_transform] at hmodel
  have h_r : eval_cnf (tseitin_aux C nv).cnf M = true := eval_cnf_append_left hmodel
  have h_unit : eval_cnf (([[.pos (tseitin_aux C nv).output_var]] : CNF)) M = true :=
    eval_cnf_append_right hmodel
  have h_out : M (tseitin_aux C nv).output_var = true := by
    simp only [eval_cnf] at h_unit
    replace h_unit := List.all_eq_true.mp h_unit
    have h_cl : eval_clause [.pos (tseitin_aux C nv).output_var] M = true := h_unit _ (by simp)
    simp [eval_clause, eval_literal] at h_cl
    exact h_cl
  have h_correct : M (tseitin_aux C nv).output_var = eval_circuit C M :=
    tseitin_aux_correct C nv M hvars h_r
  have h_eval : eval_circuit C M = true := by
    rw [← h_correct]
    exact h_out
  rw [eval_circuit_restrict C M nv hvars]
  exact h_eval