import Mathlib

-- Types du lambda-calcul simplement typé
inductive Ty where
  | base : Ty
  | arrow : Ty → Ty → Ty
  deriving Repr, DecidableEq

-- Termes du lambda-calcul avec variables nommées (indices Nat)
inductive Term where
  | var : Nat → Term
  | app : Term → Term → Term
  | abs : Ty → Nat → Term → Term  -- abs τ x M = λx:τ. M
  deriving Repr, DecidableEq

-- Contexte de typage : fonction des noms de variables vers les types
def Ctxt := Nat → Option Ty

def Ctxt.extend (Γ : Ctxt) (x : Nat) (τ : Ty) : Ctxt :=
  fun y => if y == x then some τ else Γ y

def Ctxt.lookup (Γ : Ctxt) (x : Nat) : Option Ty := Γ x

-- Substitution M[x := N]
def Term.subst (M : Term) (x : Nat) (N : Term) : Term :=
  match M with
  | Term.var y => if y == x then N else Term.var y
  | Term.app M₁ M₂ => Term.app (M₁.subst x N) (M₂.subst x N)
  | Term.abs τ y M₁ =>
    if y == x then Term.abs τ y M₁
    else Term.abs τ y (M₁.subst x N)

-- Relation de typage Γ ⊢ M : τ
-- La règle abs inclut la condition de fraîcheur (Barendregt)
inductive HasType : Ctxt → Term → Ty → Prop where
  | var {Γ x τ} : Γ.lookup x = some τ → HasType Γ (Term.var x) τ
  | app {Γ M N τ σ} : HasType Γ M (Ty.arrow τ σ) → HasType Γ N τ → HasType Γ (Term.app M N) σ
  | abs {Γ x τ M σ} : Γ.lookup x = none → HasType (Γ.extend x τ) M σ → HasType Γ (Term.abs τ x M) (Ty.arrow τ σ)

-- β-réduction M →β N
inductive Beta : Term → Term → Prop where
  | beta {τ x M N} : Beta (Term.app (Term.abs τ x M) N) (M.subst x N)
  | app_left {M M' N} : Beta M M' → Beta (Term.app M N) (Term.app M' N)
  | app_right {M N N'} : Beta N N' → Beta (Term.app M N) (Term.app M N')
  | abs {τ x M M'} : Beta M M' → Beta (Term.abs τ x M) (Term.abs τ x M')

-- Lemme de weakening : si Γ ⊢ M : τ et x ∉ Γ, alors Γ, x:σ ⊢ M : τ
lemma weakening {Γ M τ x σ} (h : HasType Γ M τ) (hx : Γ.lookup x = none) :
    HasType (Γ.extend x σ) M τ := by
  induction h with
  | var Γ' y τ' hlookup =>
    apply HasType.var
    simp [Ctxt.lookup, Ctxt.extend]
    by_cases hxy : y == x
    · subst hxy
      rw [hx] at hlookup
      contradiction
    · simp [hxy]
      exact hlookup
  | app Γ' M N τ' σ' hM hN ihM ihN =>
    apply HasType.app
    · exact ihM hx
    · exact ihN hx
  | abs Γ' y τ' M σ' hy hM ihM =>
    apply HasType.abs
    · simp [Ctxt.lookup, Ctxt.extend]
      by_cases hxy : y == x
      · subst hxy
        simp
      · simp [hxy]
        exact hy
    · by_cases hxy : y == x
      · subst hxy
        have h₁ : (Γ.extend x σ).extend x τ' = Γ.extend x τ' := by
          funext z
          simp [Ctxt.extend]
          by_cases hzx : z == x
          · subst hzx; simp
          · simp [hzx]
        rw [h₁]
        exact hM
      · have h' : (Γ.extend y τ').lookup x = none := by
          simp [Ctxt.lookup, Ctxt.extend, hxy]
          exact hx
        have hM' := ihM h'
        have h₁ : (Γ.extend y τ').extend x σ = (Γ.extend x σ).extend y τ' := by
          funext z
          simp [Ctxt.extend]
          by_cases hzx : z == x
          · subst hzx; simp [hxy]
          · simp [hzx]
            by_cases hzy : z == y
            · subst hzy; simp
            · simp [hzy]
        rw [h₁] at hM'
        exact hM'

-- Lemme de substitution typée
lemma substitution {Γ M N τ σ x} (hM : HasType (Γ.extend x τ) M σ) (hN : HasType Γ N τ) :
    HasType Γ (M.subst x N) σ := by
  induction M generalizing Γ τ σ x with
  | var y =>
    cases hM with
    | var hlookup =>
      simp [Term.subst]
      by_cases hxy : y == x
      · subst hxy
        have h₁ : (Γ.extend x τ).lookup x = some τ := by simp [Ctxt.lookup, Ctxt.extend]
        rw [h₁] at hlookup
        injection hlookup with hτ
        subst hτ
        exact hN
      · simp [hxy]
        apply HasType.var
        have h₁ : (Γ.extend x τ).lookup y = Γ.lookup y := by simp [Ctxt.lookup, Ctxt.extend, hxy]
        rw [h₁] at hlookup
        exact hlookup
  | app M₁ M₂ ihM₁ ihM₂ =>
    cases hM with
    | app hM₁ hM₂ =>
      simp [Term.subst]
      apply HasType.app
      · exact ihM₁ hM₁ hN
      · exact ihM₂ hM₂ hN
  | abs τ' y M₁ ihM₁ =>
    cases hM with
    | abs hy hM_body =>
      have hxy : y ≠ x := by
        intro h
        subst h
        simp [Ctxt.lookup, Ctxt.extend] at hy
      have hΓy : Γ.lookup y = none := by
        have h₁ : (Γ.extend x τ).lookup y = Γ.lookup y := by simp [Ctxt.lookup, Ctxt.extend, hxy]
        rw [h₁] at hy
        exact hy
      simp [Term.subst, hxy]
      apply HasType.abs
      · exact hΓy
      · have h₁ : (Γ.extend x τ).extend y τ' = (Γ.extend y τ').extend x τ := by
          funext z
          simp [Ctxt.extend]
          by_cases hzx : z == x
          · subst hzx; simp [hxy]
          · simp [hzx]
            by_cases hzy : z == y
            · subst hzy; simp
            · simp [hzy]
        rw [h₁] at hM_body
        have hN' : HasType (Γ.extend y τ') N τ := weakening hN hΓy
        exact ihM₁ hM_body hN'

-- Théorème de préservation (subject reduction)
theorem enonce {Γ M M' τ} (hM : HasType Γ M τ) (hBeta : Beta M M') : HasType Γ M' τ := by
  induction hBeta generalizing Γ τ with
  | beta =>
    cases hM with
    | app =>
      rename_i hAbs hN
      cases hAbs with
      | abs =>
        rename_i hy hM'
        exact substitution hM' hN
  | app_left ih =>
    cases hM with
    | app =>
      rename_i hM₁ hN
      apply HasType.app
      · exact ih hM₁
      · exact hN
  | app_right ih =>
    cases hM with
    | app =>
      rename_i hM₁ hN
      apply HasType.app
      · exact hM₁
      · exact ih hN
  | abs ih =>
    cases hM with
    | abs =>
      rename_i hy hM'
      apply HasType.abs
      · exact hy
      · exact ih hM'