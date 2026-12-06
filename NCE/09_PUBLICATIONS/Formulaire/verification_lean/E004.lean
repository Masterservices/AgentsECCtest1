import Mathlib

namespace LambdaCalc

/-- Types du lambda-calcul simplement typé (λ→) -/
inductive SimpleType where
  | base : SimpleType
  | arrow : SimpleType → SimpleType → SimpleType
  deriving Repr

namespace SimpleType

/-- Profondeur maximale d'imbrication des flèches -/
def depth : SimpleType → Nat
  | base => 0
  | arrow a b => max (depth a) (depth b) + 1

theorem depth_arrow_left (a b : SimpleType) : depth a < depth (arrow a b) := by
  simp only [depth]
  exact lt_of_le_of_lt (le_max_left _ _) (Nat.lt_succ_self _)

theorem no_self_arrow (a b : SimpleType) : a ≠ arrow a b := by
  intro h
  have h1 : depth a < depth (arrow a b) := depth_arrow_left a b
  rw [←h] at h1
  exact lt_irrefl _ h1

end SimpleType

/-- Termes du lambda-calcul non typé, représentés avec des indices de de Bruijn -/
inductive Term where
  | var : Nat → Term
  | app : Term → Term → Term
  | lam : Term → Term
  deriving Repr

/-- Contexte de typage -/
def Context := List SimpleType

/-- Lookup dans un contexte -/
def lookup : List SimpleType → Nat → Option SimpleType
  | [], _ => none
  | a :: _, 0 => some a
  | _ :: Γ, i + 1 => lookup Γ i

theorem lookup_inj {Γ i t1 t2} (h1 : lookup Γ i = some t1) (h2 : lookup Γ i = some t2) : t1 = t2 := by
  rw [h1] at h2
  injection h2

/-- Relation de typage dans λ→ -/
inductive Typing : Context → Term → SimpleType → Prop where
  | var {Γ i t} : lookup Γ i = some t → Typing Γ (Term.var i) t
  | app {Γ t1 t2 a b} : Typing Γ t1 (SimpleType.arrow a b) → Typing Γ t2 a → Typing Γ (Term.app t1 t2) b
  | lam {Γ t a b} : Typing (a :: Γ) t b → Typing Γ (Term.lam t) (SimpleType.arrow a b)

namespace Typing

theorem var_eq {Γ i t1 t2} (h1 : Typing Γ (Term.var i) t1) (h2 : Typing Γ (Term.var i) t2) : t1 = t2 := by
  cases h1 with
  | var h1_lookup =>
    cases h2 with
    | var h2_lookup =>
      exact lookup_inj h1_lookup h2_lookup

/-- L'auto-application x x n'est jamais typable -/
theorem not_typable_self_app {Γ t} : ¬ Typing Γ (Term.app (Term.var 0) (Term.var 0)) t := by
  intro h
  cases h with
  | app hf harg =>
    have h_eq := var_eq hf harg
    exact SimpleType.no_self_arrow _ _ h_eq.symm

/-- Le sous-terme M = λx. f (x x) -/
def M : Term := Term.lam (Term.app (Term.var 1) (Term.app (Term.var 0) (Term.var 0)))

/-- Le combinateur Y = λf. M M -/
def Y : Term := Term.lam (Term.app M M)

/-- M n'est pas typable car son corps contient l'auto-application x x -/
theorem not_typable_M {Γ t} : ¬ Typing Γ M t := by
  intro h
  unfold M at h
  cases h with
  | lam h_body =>
    cases h_body with
    | app _ harg =>
      exact not_typable_self_app harg

/-- Le combinateur Y n'est pas typable car il contient M -/
theorem not_typable_Y {Γ t} : ¬ Typing Γ Y t := by
  intro h
  unfold Y at h
  cases h with
  | lam h_body =>
    cases h_body with
    | app hf _ =>
      exact not_typable_M hf

end Typing

end LambdaCalc

open LambdaCalc

/-- Énoncé du corollaire : le combinateur Y n'est pas typable dans λ→ -/
theorem enonce : ∀ (Γ : Context) (τ : SimpleType), ¬ Typing Γ Typing.Y τ := by
  intro Γ τ h
  exact Typing.not_typable_Y h