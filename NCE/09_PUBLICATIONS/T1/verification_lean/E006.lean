import Mathlib

inductive Term : Type where
  | var : String → Term
  | abs : String → Term → Term
  | app : Term → Term → Term
  deriving Repr

def subst (M : Term) (x : String) (N : Term) : Term :=
  match M with
  | Term.var y => if y = x then N else Term.var y
  | Term.abs y P => if y = x then Term.abs y P else Term.abs y (subst P x N)
  | Term.app P Q => Term.app (subst P x N) (subst Q x N)

inductive subst_rel : Term → String → Term → Term → Prop where
  | var_eq (x : String) (N : Term) : subst_rel (Term.var x) x N N
  | var_ne (y x : String) (N : Term) (h : y ≠ x) : subst_rel (Term.var y) x N (Term.var y)
  | abs_eq (y : String) (M N : Term) : subst_rel (Term.abs y M) y N (Term.abs y M)
  | abs_ne (y x : String) (M N M' : Term) (h : y ≠ x) (hsub : subst_rel M x N M') : subst_rel (Term.abs y M) x N (Term.abs y M')
  | app (M₁ M₂ M₁' M₂' : Term) (x : String) (N : Term) (h₁ : subst_rel M₁ x N M₁') (h₂ : subst_rel M₂ x N M₂') : subst_rel (Term.app M₁ M₂) x N (Term.app M₁' M₂')

lemma subst_rel_of_subst (M : Term) (x : String) (N : Term) :
    subst_rel M x N (subst M x N) := by
  induction M generalizing x N with
  | var y =>
    simp [subst]
    split_ifs with h
    · subst h; exact subst_rel.var_eq x N
    · exact subst_rel.var_ne y x N h
  | abs y M ih =>
    simp [subst]
    split_ifs with h
    · subst h; exact subst_rel.abs_eq y M N
    · exact subst_rel.abs_ne y x M N (subst M x N) h (ih x N)
  | app M₁ M₂ ih₁ ih₂ =>
    simp [subst]
    exact subst_rel.app M₁ M₂ (subst M₁ x N) (subst M₂ x N) x N (ih₁ x N) (ih₂ x N)

inductive par : Term → Term → Prop where
  | var (x : String) : par (Term.var x) (Term.var x)
  | abs (x : String) {P P' : Term} : par P P' → par (Term.abs x P) (Term.abs x P')
  | app {P P' Q Q' : Term} : par P P' → par Q Q' → par (Term.app P Q) (Term.app P' Q')
  | beta (x : String) {P P' Q Q' R : Term} : par P P' → par Q Q' → subst_rel P' x Q' R → par (Term.app (Term.abs x P) Q) R

def cd : Term → Term
  | Term.var x => Term.var x
  | Term.abs x M => Term.abs x (cd M)
  | Term.app (Term.abs x P) Q => subst (cd P) x (cd Q)
  | Term.app M N => Term.app (cd M) (cd N)

lemma par_cd (M : Term) : par M (cd M) := by
  induction M with
  | var x => simp [cd]; exact par.var x
  | abs x M ih => simp [cd]; exact par.abs x ih
  | app M N ihM ihN =>
    cases M with
    | var y =>
      simp [cd]
      exact par.app ihM ihN
    | abs x P =>
      simp [cd]
      cases ihM with
      | abs _ hP =>
        exact par.beta x hP ihN (subst_rel_of_subst (cd P) x (cd N))
      | _ => contradiction
    | app P Q =>
      simp [cd]
      exact par.app ihM ihN

lemma par_abs_inv {x P M'} (h : par (Term.abs x P) M') :
    ∃ P', M' = Term.abs x P' ∧ par P P' := by
  cases h with
  | abs y hP => exact ⟨_, rfl, hP⟩
  | var x => contradiction
  | app hP hQ => contradiction
  | beta x hP hQ hS => contradiction

lemma subst_par_rel {P' P_cd Q' Q_cd R : Term} {x : String}
    (hSubst : subst_rel P' x Q' R) (hP : par P' P_cd) (hQ : par Q' Q_cd) :
    par R (subst P_cd x Q_cd) := by
  induction hSubst generalizing P_cd Q_cd with
  | var_eq y N =>
    cases hP with
    | var => simp [subst]; exact hQ
    | _ => contradiction
  | var_ne y z N hne =>
    cases hP with
    | var => simp [subst, hne]; exact par.var y
    | _ => contradiction
  | abs_eq y M N =>
    cases hP with
    | abs => simp [subst]; exact hP
    | _ => contradiction
  | abs_ne y z M N M' hne hsub ih =>
    cases hP with
    | abs w hM =>
      simp [subst, hne]
      exact par.abs y (ih hM hQ)
    | _ => contradiction
  | app M₁ M₂ M₁' M₂' z N h₁ h₂ ih₁ ih₂ =>
    cases hP with
    | app hM₁ hM₂ =>
      simp [subst]
      exact par.app (ih₁ hM₁ hQ) (ih₂ hM₂ hQ)
    | _ => contradiction

lemma par_cd_complete {M M' : Term} (h : par M M') : par M' (cd M) := by
  induction h with
  | var x => simp [cd]; exact par.var x
  | abs x hP ih => simp [cd]; exact par.abs x ih
  | app hP hQ ihP ihQ =>
    cases hP with
    | var y =>
      simp [cd]
      exact par.app ihP ihQ
    | abs x hP_body =>
      simp [cd]
      cases hP with
      | abs y hP_body' =>
        have ⟨_, _, hP_body_cd⟩ := par_abs_inv ihP
        exact par.beta x hP_body_cd ihQ (subst_rel_of_subst (cd hP_body) x (cd Q))
      | _ => contradiction
    | app hP₁ hP₂ =>
      simp [cd]
      exact par.app ihP ihQ
    | beta x hP₁ hQ₁ hSubst =>
      simp [cd]
      exact par.app ihP ihQ
  | beta x hP hQ hSubst ihP ihQ =>
    simp [cd]
    exact subst_par_rel hSubst ihP ihQ

theorem enonce {M M₁ M₂ : Term} (h₁ : par M M₁) (h₂ : par M M₂) :
    ∃ M₃, par M₁ M₃ ∧ par M₂ M₃ := by
  refine ⟨cd M, ?_, ?_⟩
  · exact par_cd_complete h₁
  · exact par_cd_complete h₂