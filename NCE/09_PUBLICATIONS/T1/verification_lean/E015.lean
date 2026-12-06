import Mathlib

/-!
# Le Lambda-calcul — Chapitre 9 : théorème de progrès

Si `∅ ⊢ M : σ` alors `M` est une valeur (`λx.M₁`) ou
il existe `M'` avec `M →β M'`.
-/

/-- Types du λ-calcul simplement typé. -/
inductive Ty where
  | base : Ty
  | arrow : Ty → Ty → Ty

/-- Termes. -/
inductive Tm where
  | var : String → Tm
  | lam : String → Tm → Tm
  | app : Tm → Tm → Tm

/-- Contextes de typage. -/
abbrev Ctx := String → Option Ty

/-- Contexte vide `∅`. -/
emptyCtx : Ctx := fun _ => none

/-- Valeurs : exactement les abstractions. -/
inductive Value : Tm → Prop where
  | lam {x : String} {M : Tm} : Value (Tm.lam x M)

/-- Substitution `[x := s] M`. -/
def subst (x : String) (s : Tm) : Tm → Tm
  | Tm.var y   => if y = x then s else Tm.var y
  | Tm.lam y M => Tm.lam y (if y = x then M else subst x s M)
  | Tm.app M N => Tm.app (subst x s M) (subst x s N)

/-- Typage `Γ ⊢ M : σ`. -/
inductive Tying : Ctx → Tm → Ty → Prop where
  | var {Γ : Ctx} {x : String} {τ : Ty}
      (h : Γ x = some τ) :
      Tying Γ (Tm.var x) τ
  | lam {Γ : Ctx} {x : String} {M : Tm} {σ τ : Ty}
      (h : Tying (fun y => if y = x then some τ else Γ y) M σ) :
      Tying Γ (Tm.lam x M) (Ty.arrow τ σ)
  | app {Γ : Ctx} {M₁ M₂ : Tm} {ρ σ : Ty}
      (h₁ : Tying Γ M₁ (Ty.arrow ρ σ))
      (h₂ : Tying Γ M₂ ρ) :
      Tying Γ (Tm.app M₁ M₂) σ

/-- Un pas de réduction β (call-by-value) : redex sur valeur,
congruence en position d'argument. -/
inductive Red : Tm → Tm → Prop where
  | beta {x : String} {M V : Tm}
      (hv : Value V) :
      Red (Tm.app (Tm.lam x M) V) (subst x V M)
  | app₁ {M M' N : Tm}
      (h : Red M M') :
      Red (Tm.app M N) (Tm.app M' N)
  | app₂ {M N N' : Tm}
      (hv : Value M)
      (h : Red N N') :
      Red (Tm.app M N) (Tm.app M N')

/-- **Théorème de progrès** : `∅ ⊢ M : σ` ⇒ valeur ou pas β possible. -/
theorem enonce {M : Tm} {σ : Ty} (h : Tying emptyCtx M σ) :
    Value M ∨ ∃ M', Red M M' := by
  induction h with
  | var hx =>
    -- (Var) : `emptyCtx x = some τ` est impossible.
    simp [emptyCtx] at hx
  | lam _h _ih =>
    -- (Abs) : `M = λx.M₁` est une valeur.
    exact Or.inl Value.lam
  | app _h₁ _h₂ ih₁ ih₂ =>
    -- (App) : `M = M₁ M₂` ; IH sur `M₁` puis `M₂`.
    rcases ih₁ with hv₁ | ⟨M₁', hr₁⟩
    · obtain ⟨x, N, rfl⟩ := hv₁
      rcases ih₂ with hv₂ | ⟨M₂', hr₂⟩
      · exact Or.inr ⟨subst x M₂ N, Red.beta hv₂⟩
      · exact Or.inr ⟨Tm.app (Tm.lam x N) M₂', Red.app₂ Value.lam hr₂⟩
    · exact Or.inr ⟨Tm.app M₁' _, Red.app₁ hr₁⟩