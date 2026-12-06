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

inductive par : Term → Term → Prop where
  | var (x : String) : par (Term.var x) (Term.var x)
  | abs (x : String) {P P' : Term} : par P P' → par (Term.abs x P) (Term.abs x P')
  | app {P P' Q Q' : Term} : par P P' → par Q Q' → par (Term.app P Q) (Term.app P' Q')
  | beta (x : String) {P P' Q Q' : Term} : par P P' → par Q Q' → par (Term.app (Term.abs x P) Q) (subst P' x Q')

lemma subst_par {P P' Q Q' : Term} {x : String} (hP : par P P') (hQ : par Q Q') :
    par (subst P x Q) (subst P' x Q') := by
  induction hP generalizing Q Q' x with
  | var y =>
    simp [subst]
    split_ifs with h
    · subst h; exact hQ
    · exact par.var y
  | abs y hP ih =>
    simp [subst]
    split_ifs with h
    · subst h; exact par.abs y hP
    · exact par.abs y (ih Q Q' hQ)
  | app hP hQ₁ ihP ihQ₁ =>
    simp [subst]
    exact par.app (ihP Q Q' hQ) (ihQ₁ Q Q' hQ)
  | beta y hP hQ₁ ihP ihQ₁ =>
    simp [subst]
    exact par.beta y (ihP Q Q' hQ) (ihQ₁ Q Q' hQ)

theorem enonce {M M₁ M₂ : Term} (h₁ : par M M₁) (h₂ : par M M₂) :
    ∃ M₃, par M₁ M₃ ∧ par M₂ M₃ := by
  induction h₁ generalizing M₂ with
  | var x =>
    match h₂ with
    | par.var y => exact ⟨Term.var x, par.var x, par.var x⟩
  | abs x hP ihP =>
    match h₂ with
    | par.abs y hP₂ =>
      obtain ⟨P₃, hP₁₃, hP₂₃⟩ := ihP _ hP₂
      exact ⟨Term.abs x P₃, par.abs x hP₁₃, par.abs x hP₂₃⟩
  | app hP hQ ihP ihQ =>
    match h₂ with
    | par.app hP₂ hQ₂ =>
      obtain ⟨P₃, hP₁₃, hP₂₃⟩ := ihP _ hP₂
      obtain ⟨Q₃, hQ₁₃, hQ₂₃⟩ := ihQ _ hQ₂
      exact ⟨Term.app P₃ Q₃, par.app hP₁₃ hQ₁₃, par.app hP₂₃ hQ₂₃⟩
    | par.beta y hP₂ hQ₂ =>
      cases hP with
      | abs y' hP_body =>
        obtain ⟨M₃, hP₁₃, hP₂₃⟩ := ihP _ (par.abs y hP₂)
        cases hP₁₃ with
        | abs y₁ hP₁₃_body =>
          cases hP₂₃ with
          | abs y₂ hP₂₃_body =>
            obtain ⟨Q₃, hQ₁₃, hQ₂₃⟩ := ihQ _ hQ₂
            exact ⟨subst P₃ y Q₃, subst_par hP₁₃_body hQ₁₃, par.beta y hP₂₃_body hQ₂₃⟩
  | beta x hP hQ ihP ihQ =>
    match h₂ with
    | par.app hP₂ hQ₂ =>
      cases hP₂ with
      | abs y' hP₂_body =>
        obtain ⟨P₃, hP₁₃, hP₂₃⟩ := ihP _ hP₂_body
        obtain ⟨Q₃, hQ₁₃, hQ₂₃⟩ := ihQ _ hQ₂
        exact ⟨subst P₃ x Q₃, par.beta x hP₁₃ hQ₁₃, subst_par hP₂₃ hQ₂₃⟩
    | par.beta y hP₂ hQ₂ =>
      obtain ⟨P₃, hP₁₃, hP₂₃⟩ := ihP _ hP₂
      obtain ⟨Q₃, hQ₁₃, hQ₂₃⟩ := ihQ _ hQ₂
      exact ⟨subst P₃ x Q₃, subst_par hP₁₃ hQ₁₃, subst_par hP₂₃ hQ₂₃⟩