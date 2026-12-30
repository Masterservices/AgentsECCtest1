import Mathlib

/-!
# Non-typabilité de l'auto-application dans le lambda-calcul simplement typé

Formalisation du théorème du chapitre 9 du livre « Le Lambda-calcul » :
Le terme λx. x x n'est pas typable dans le lambda-calcul simplement typé.

Preuve : par inversion des règles de typage, on aboutit à l'équation
ρ = ρ → σ₂, qui n'a pas de solution car les types sont des arbres finis
et la taille de ρ → σ₂ est strictement supérieure à celle de ρ.
-/

/-- Types du lambda-calcul simplement typé (arbres finis). -/
inductive Ty : Type
  | base  : Ty              -- type de base
  | arrow : Ty → Ty → Ty    -- type fonctionnel σ → τ

/-- Taille d'un type (nombre de nœuds de l'arbre). -/
def Ty.size : Ty → Nat
  | Ty.base      => 1
  | Ty.arrow σ τ => 1 + σ.size + τ.size

/-- Tout type est de taille strictement positive. -/
lemma Ty.size_pos (σ : Ty) : 0 < Ty.size σ := by
  cases σ <;> simp [Ty.size]

/-- Un type σ ne peut être égal à σ → τ (qui le contient strictement).
    C'est le cœur de l'argument du livre : les types sont des arbres finis,
    et σ → τ a une taille strictement supérieure à celle de σ. -/
lemma Ty.arrow_neq_left (σ τ : Ty) : Ty.arrow σ τ ≠ σ := by
  intro h
  have : Ty.size σ < Ty.size (Ty.arrow σ τ) := by
    simp [Ty.size]
    have : 0 < Ty.size τ := Ty.size_pos τ
    omega
  rw [h] at this
  omega

/-- Termes du lambda-calcul (variables nommées). -/
inductive Term : Type
  | var : String → Term        -- variable x
  | app : Term → Term → Term   -- application t₁ t₂
  | lam : String → Term → Term -- abstraction λx. t

/-- Contexte de typage : association partielle variable → type. -/
def Context : Type := String → Option Ty

/-- Extension d'un contexte avec une liaison x ↦ σ (masquage des liaisons antérieures). -/
def Context.extend (Γ : Context) (x : String) (σ : Ty) : Context :=
  fun y => if y = x then some σ else Γ y

/-- Relation de typage Γ ⊢ t : σ du lambda-calcul simplement typé. -/
inductive HasType : Context → Term → Ty → Prop
  -- Règle (Var) : si Γ(x) = σ, alors Γ ⊢ x : σ
  | var {Γ x σ} :
      Γ x = some σ →
      HasType Γ (Term.var x) σ
  -- Règle (App) : si Γ ⊢ t₁ : σ → τ et Γ ⊢ t₂ : σ, alors Γ ⊢ t₁ t₂ : τ
  | app {Γ t₁ t₂ σ τ} :
      HasType Γ t₁ (Ty.arrow σ τ) →
      HasType Γ t₂ σ →
      HasType Γ (Term.app t₁ t₂) τ
  -- Règle (Abs) : si Γ, x:σ ⊢ t : τ, alors Γ ⊢ λx.t : σ → τ
  | lam {Γ x σ τ t} :
      HasType (Γ.extend x σ) t τ →
      HasType Γ (Term.lam x t) (Ty.arrow σ τ)

/-- Le terme d'auto-application λx. x x. -/
def self_app : Term := Term.lam "x" (Term.app (Term.var "x") (Term.var "x"))

-- Lemmes d'inversion pour les règles de typage.
-- Définis par pattern matching direct sur le constructeur pour garantir
-- l'ordre correct des prémisses (contourne le problème de rename_i
-- qui inversait h₁ et h₂ dans l'inversion de App).

lemma HasType.var_inv {Γ x σ} :
    HasType Γ (Term.var x) σ → Γ x = some σ
  | .var h => h

lemma HasType.app_inv {Γ t₁ t₂ τ} :
    HasType Γ (Term.app t₁ t₂) τ →
    ∃ ρ, HasType Γ t₁ (Ty.arrow ρ τ) ∧ HasType Γ t₂ ρ
  | .app h₁ h₂ => ⟨_, h₁, h₂⟩

/-- Théorème (non-typabilité de l'auto-application) :
    Le terme λx. x x n'est pas typable dans le lambda-calcul simplement typé. -/
theorem enonce : ¬ ∃ (Γ : Context) (σ : Ty), HasType Γ self_app σ := by
  rintro ⟨Γ, σ, h⟩
  -- Inversion de la règle (Abs) :
  -- σ = σ₁ → σ₂ et Γ, x:σ₁ ⊢ x x : σ₂
  cases h
  rename_i σ₁ σ₂ hbody
  -- Inversion de la règle (App) sur x x :
  -- il existe ρ tel que Γ, x:σ₁ ⊢ x : ρ → σ₂ et Γ, x:σ₁ ⊢ x : ρ
  obtain ⟨ρ, h₁, h₂⟩ := HasType.app_inv hbody
  -- Inversion de la règle (Var) sur chaque occurrence de x
  have hv₁ := HasType.var_inv h₁
  have hv₂ := HasType.var_inv h₂
  -- De hv₁ et hv₂ on déduit : some (ρ → σ₂) = some ρ
  have h_eq : some (Ty.arrow ρ σ₂) = some ρ := by
    rw [← hv₁, hv₂]
  -- Par injectivité de some : ρ → σ₂ = ρ
  injection h_eq with heq
  -- Contradiction par l'argument de taille du livre :
  -- un arbre fini ne peut être égal à un arbre qui le contient strictement
  exact Ty.arrow_neq_left ρ σ₂ heq