import Mathlib

/-!
# Lemme d'affaiblissement (weakening) — Lambda-calcul simplement typé
Formalisation fidèle du chapitre 9 du livre « Le Lambda-calcul ».
-/

inductive Ty
| base : Ty
| arrow : Ty → Ty → Ty
deriving DecidableEq

inductive Term
| var : String → Term
| app : Term → Term → Term
| abs : String → Ty → Term → Term

abbrev Context := List (String × Ty)

def Context.lookup : Context → String → Option Ty
| [], _ => none
| (y, σ) :: Γ, x => if y = x then some σ else Context.lookup Γ x

def notIn (x : String) (Γ : Context) : Prop :=
  x ∉ List.map Prod.fst Γ

def boundVars : Term → List String
| Term.var _ => []
| Term.app M₁ M₂ => boundVars M₁ ++ boundVars M₂
| Term.abs y _ M₁ => y :: boundVars M₁

def freshFor (x : String) (M : Term) : Prop :=
  x ∉ boundVars M

inductive Typing : Context → Term → Ty → Prop
| var {Γ x σ} : Context.lookup Γ x = some σ → Typing Γ (Term.var x) σ
| app {Γ M₁ M₂ ρ σ} :
    Typing Γ M₁ (Ty.arrow ρ σ) → Typing Γ M₂ ρ →
    Typing Γ (Term.app M₁ M₂) σ
| abs {Γ y ρ M₁ σ₂} :
    Typing ((y, ρ) :: Γ) M₁ σ₂ →
    Typing Γ (Term.abs y ρ M₁) (Ty.arrow ρ σ₂)

lemma lookup_cons_self (x : String) (σ : Ty) (Γ : Context) :
    Context.lookup ((x, σ) :: Γ) x = some σ := by
  simp [Context.lookup]

lemma lookup_cons_ne (a b : String) (σ : Ty) (Γ : Context) (h : a ≠ b) :
    Context.lookup ((a, σ) :: Γ) b = Context.lookup Γ b := by
  simp [Context.lookup, h]

lemma lookup_some_mem (Γ : Context) (x : String) (σ : Ty) :
    Context.lookup Γ x = some σ → x ∈ List.map Prod.fst Γ := by
  induction Γ with
  | nil => simp [Context.lookup]
  | cons hd tl ih =>
    intro h
    simp [Context.lookup] at h
    obtain ⟨y, τ⟩ := hd
    by_cases hyx : y = x
    · subst hyx; simp
    · simp [hyx] at h
      right
      exact ih h

lemma typing_context_eq : ∀ {Γ₁ Γ₂ : Context} {M : Term} {σ : Ty},
    Typing Γ₁ M σ → (∀ z, Context.lookup Γ₁ z = Context.lookup Γ₂ z) → Typing Γ₂ M σ := by
  intro Γ₁ Γ₂ M σ h h_eq
  revert h_eq
  induction h generalizing Γ₂ with
  | var Γ x σ hl =>
    intro h_eq
    apply Typing.var
    rw [← h_eq x]
    exact hl
  | app M₁ M₂ ρ σ hM1 hM2 ih1 ih2 =>
    intro h_eq
    apply Typing.app
    · exact ih1 h_eq
    · exact ih2 h_eq
  | abs y ρ M₁ σ₂ hprem ih =>
    intro h_eq
    apply Typing.abs
    apply ih
    intro z
    by_cases hzy : z = y
    · subst hzy
      rw [lookup_cons_self, lookup_cons_self]
    · rw [lookup_cons_ne y z ρ Γ₁ (Ne.symm hzy), lookup_cons_ne y z ρ Γ₂ (Ne.symm hzy)]
      exact h_eq z

lemma lookup_exchange (Γ : Context) (x y : String) (ρ τ : Ty) (hne : x ≠ y) (z : String) :
    Context.lookup ((y, ρ) :: (x, τ) :: Γ) z = Context.lookup ((x, τ) :: (y, ρ) :: Γ) z := by
  by_cases hzy : z = y
  · subst hzy
    have h1 : Context.lookup ((y, ρ) :: (x, τ) :: Γ) y = some ρ :=
      lookup_cons_self y ρ ((x, τ) :: Γ)
    have h2 : Context.lookup ((x, τ) :: (y, ρ) :: Γ) y = some ρ := by
      rw [lookup_cons_ne x y τ ((y, ρ) :: Γ) hne, lookup_cons_self y ρ Γ]
    rw [h1, h2]
  · by_cases hzx : z = x
    · subst hzx
      have h1 : Context.lookup ((y, ρ) :: (x, τ) :: Γ) x = some τ := by
        rw [lookup_cons_ne y x ρ ((x, τ) :: Γ) (Ne.symm hne), lookup_cons_self x τ Γ]
      have h2 : Context.lookup ((x, τ) :: (y, ρ) :: Γ) x = some τ :=
        lookup_cons_self x τ ((y, ρ) :: Γ)
      rw [h1, h2]
    · have h1 : Context.lookup ((y, ρ) :: (x, τ) :: Γ) z = Context.lookup Γ z := by
        rw [lookup_cons_ne y z ρ ((x, τ) :: Γ) (Ne.symm hzy),
            lookup_cons_ne x z τ Γ (Ne.symm hzx)]
      have h2 : Context.lookup ((x, τ) :: (y, ρ) :: Γ) z = Context.lookup Γ z := by
        rw [lookup_cons_ne x z τ ((y, ρ) :: Γ) (Ne.symm hzx),
            lookup_cons_ne y z ρ Γ (Ne.symm hzy)]
      rw [h1, h2]

theorem exchange (Γ : Context) (M : Term) (σ : Ty)
    (x y : String) (ρ τ : Ty) (hne : x ≠ y)
    (h : Typing ((y, ρ) :: (x, τ) :: Γ) M σ) :
    Typing ((x, τ) :: (y, ρ) :: Γ) M σ := by
  apply typing_context_eq h
  intro z
  exact lookup_exchange Γ x y ρ τ hne z

theorem enonce (Γ : Context) (M : Term) (σ : Ty) (x : String) (τ : Ty)
    (h_typ : Typing Γ M σ) (h_notin : notIn x Γ) (h_fresh : freshFor x M) :
    Typing ((x, τ) :: Γ) M σ := by
  induction h_typ with
  | var hl =>
    rename_i y
    apply Typing.var
    have hym : y ∈ List.map Prod.fst Γ := lookup_some_mem Γ y σ hl
    have hxy : x ≠ y := by
      intro hxy; subst hxy; exact h_notin hym
    rw [lookup_cons_ne x y τ Γ hxy]
    exact hl
  | app M₁ M₂ ρ σ' hM1 hM2 ih1 ih2 =>
    have h_fresh' : x ∉ boundVars M₁ ++ boundVars M₂ := by
      simpa [freshFor, boundVars] using h_fresh
    have hf_split := List.not_mem_append.mp h_fresh'
    have hf1 : freshFor x M₁ := by simpa [freshFor] using hf_split.1
    have hf2 : freshFor x M₂ := by simpa [freshFor] using hf_split.2
    exact Typing.app (ih1 h_notin hf1) (ih2 h_notin hf2)
  | abs y ρ M₁ σ₂ hprem ih =>
    have h_fresh' : x ∉ y :: boundVars M₁ := by
      simpa [freshFor, boundVars] using h_fresh
    have hxy : x ≠ y := by
      intro h; subst h
      simpa using h_fresh'
    have hfresh₁ : freshFor x M₁ := by
      simp [freshFor]
      exact (List.not_mem_cons.mp h_fresh').2
    have hnotin' : notIn x ((y, ρ) :: Γ) := by
      intro hx
      have : x = y ∨ x ∈ List.map Prod.fst Γ := by
        simpa [notIn] using hx
      cases this with
      | inl hxy' => exact hxy hxy'
      | inr hxΓ => exact h_notin hxΓ
    have h_ih := ih hnotin' hfresh₁
    have h_exch := exchange Γ M₁ σ₂ y x τ ρ (Ne.symm hxy) h_ih
    exact Typing.abs h_exch