import Mathlib

-- Types du lambda-calcul simplement typé
inductive Ty : Type
| base : Ty
| arrow : Ty → Ty → Ty

-- Termes avec annotations de type sur les abstractions (système de Church).
-- Les variables sont des indices de De Bruijn.
inductive Term : Type
| var : Nat → Term
| app : Term → Term → Term
| abs : Ty → Term → Term

-- Un contexte est une liste de types : le i-ème élément est le type de la variable i.
abbrev Context := List Ty

-- Relation de typage Γ ⊢ M : σ
inductive Typing : Context → Term → Ty → Prop
| var {Γ : Context} {i : Nat} {σ : Ty} :
    Γ[i]? = some σ → Typing Γ (Term.var i) σ
| app {Γ : Context} {M₁ M₂ : Term} {σ τ : Ty} :
    Typing Γ M₁ (Ty.arrow σ τ) → Typing Γ M₂ σ → Typing Γ (Term.app M₁ M₂) τ
| abs {Γ : Context} {σ τ : Ty} {M : Term} :
    Typing (σ :: Γ) M τ → Typing Γ (Term.abs σ M) (Ty.arrow σ τ)

/-- Lemme d'unicité du type (chapitre 9) :
    si Γ ⊢ M : σ et Γ ⊢ M : τ alors σ = τ. -/
theorem enonce : ∀ {Γ : Context} {M : Term} {σ τ : Ty},
  Typing Γ M σ → Typing Γ M τ → σ = τ := by
  intro Γ M σ τ h1
  induction h1 generalizing τ with
  | var h_lookup =>
    intro h2
    cases h2 with
    | var h_lookup2 =>
      -- h_lookup : Γ[i]? = some σ ; h_lookup2 : Γ[i]? = some τ
      have h : some σ = some τ := by
        rw [← h_lookup, h_lookup2]
      injection h
  | app h_typ1 h_typ2 ih1 ih2 =>
    intro h2
    cases h2 with
    | app h_typ1' h_typ2' =>
      -- ih1 : ∀ τ', Typing Γ M₁ τ' → Ty.arrow σ₁ σ = τ'
      -- h_typ1' : Typing Γ M₁ (Ty.arrow σ₁' τ)
      have h_eq := ih1 _ h_typ1'
      -- h_eq : Ty.arrow σ₁ σ = Ty.arrow σ₁' τ
      injection h_eq with _ h_cod
      exact h_cod
  | abs h_typ ih =>
    intro h2
    cases h2 with
    | abs h_typ' =>
      -- ih : ∀ τ', Typing (σ :: Γ) M τ' → σ₁ = τ'
      -- but goal is Ty.arrow σ σ₁ = Ty.arrow σ τ₁
      rw [ih _ h_typ']