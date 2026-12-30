import Mathlib

/-
Chapitre 9 : Du Lambda-calcul aux Réseaux de Neurones
Lemme de dépliage

Formalisation : pour toute fermeture c = (t, ρ), si ρ ne contient que
des fermetures dont le dépliage est clos, alors ⌊c⌋ est clos (sous réserve
que le dépliage existe, c'est-à-dire que tout lookup aboutisse).

Les indices de De Bruijn garantissent l'absence de capture (convention α).
-/

inductive Term
| var : Nat → Term
| abs : Term → Term
| app : Term → Term → Term

def envLookup : List α → Nat → Option α
| [], _ => none
| a :: _, 0 => some a
| _ :: l, n+1 => envLookup l n

def hasFreeVarAt : Term → Nat → Prop
| Term.var n, k => n ≥ k
| Term.abs body, k => hasFreeVarAt body (k + 1)
| Term.app t₁ t₂, k => hasFreeVarAt t₁ k ∨ hasFreeVarAt t₂ k

def isClosedAt (t : Term) (k : Nat) : Prop := ¬ hasFreeVarAt t k
def isClosed (t : Term) : Prop := isClosedAt t 0

inductive Closure : Type where
| mk (term : Term) (env : List Closure)

def Closure.term (c : Closure) : Term := match c with | .mk t _ => t
def Closure.env (c : Closure) : List Closure := match c with | .mk _ e => e

inductive Unfold : Term → List Closure → Nat → Term → Prop
| var_bound (n k : Nat) (env : List Closure) :
    n < k → Unfold (Term.var n) env k (Term.var n)
| var_lookup (n k : Nat) (env : List Closure) (c : Closure) (t' : Term) :
    k ≤ n → envLookup env (n - k) = some c →
    Unfold c.term c.env 0 t' →
    Unfold (Term.var n) env k t'
| abs (body body' : Term) (env : List Closure) (k : Nat) :
    Unfold body env (k + 1) body' →
    Unfold (Term.abs body) env k (Term.abs body')
| app (t₁ t₁' t₂ t₂' : Term) (env : List Closure) (k : Nat) :
    Unfold t₁ env k t₁' → Unfold t₂ env k t₂' →
    Unfold (Term.app t₁ t₂) env k (Term.app t₁' t₂')

def UnfoldClosure (c : Closure) (t' : Term) : Prop :=
  Unfold c.term c.env 0 t'

lemma mem_of_envLookup {α : Type} {l : List α} {n : Nat} {a : α}
    (h : envLookup l n = some a) : a ∈ l := by
  induction l generalizing n with
  | nil => cases h
  | cons hd tl ih =>
    cases n with
    | zero =>
      simp [envLookup] at h
      cases h
      exact List.mem_cons_self hd tl
    | succ n =>
      simp [envLookup] at h
      exact List.mem_cons_of_mem hd (ih h)

lemma hasFreeVarAt_mono (t : Term) {k₁ k₂ : Nat} (hle : k₁ ≤ k₂) :
    hasFreeVarAt t k₂ → hasFreeVarAt t k₁ := by
  induction t generalizing k₁ k₂ with
  | var n =>
    intro h
    omega
  | abs body ih =>
    intro h
    exact ih (by omega) h
  | app t₁ t₂ ih₁ ih₂ =>
    intro h
    cases h with
    | inl h => exact Or.inl (ih₁ hle h)
    | inr h => exact Or.inr (ih₂ hle h)

lemma isClosedAt_mono (t : Term) {k₁ k₂ : Nat} (hle : k₁ ≤ k₂) :
    isClosedAt t k₁ → isClosedAt t k₂ := by
  intro h hf
  exact h (hasFreeVarAt_mono t hle hf)

lemma unfold_closed (t : Term) (env : List Closure) (k : Nat) (t' : Term) :
  Unfold t env k t' →
  (∀ c, c ∈ env → ∀ t'', Unfold c.term c.env 0 t'' → isClosed t'') →
  isClosedAt t' k := by
  intro hu henv
  induction hu with
  | var_bound n k env hlt =>
    intro hf
    simp [hasFreeVarAt] at hf
    omega
  | var_lookup n k env c t' hle hget huc ih =>
    have hcin : c ∈ env := mem_of_envLookup hget
    have hc : isClosed t' := henv c hcin t' huc
    exact isClosedAt_mono t' (Nat.zero_le k) hc
  | abs body body' env k hbody ih =>
    exact ih henv
  | app t₁ t₁' t₂ t₂' env k h₁ h₂ ih₁ ih₂ =>
    have hc₁ : isClosedAt t₁' k := ih₁ henv
    have hc₂ : isClosedAt t₂' k := ih₂ henv
    intro hf
    cases hf with
    | inl h => exact hc₁ h
    | inr h => exact hc₂ h

theorem enonce (c : Closure) :
  (∀ c' ∈ c.env, ∀ t', UnfoldClosure c' t' → isClosed t') →
  ∀ t', UnfoldClosure c t' → isClosed t' := by
  intro henv t' hu
  exact unfold_closed c.term c.env 0 t' hu henv