import Mathlib

-- Types du lambda-calcul simplement typé
inductive Ty : Type where
  | base : Ty
  | arrow : Ty → Ty → Ty
  deriving DecidableEq

-- Termes du lambda-calcul avec noms de variables
inductive Tm : Type where
  | var : String → Tm
  | app : Tm → Tm → Tm
  | abs : String → Ty → Tm → Tm

-- Variables libres d'un terme
def FV : Tm → Set String
  | Tm.var x => {x}
  | Tm.app M₁ M₂ => FV M₁ ∪ FV M₂
  | Tm.abs x _ M => FV M \ {x}

-- Convention de Barendregt : les variables liées de M sont disjointes de S
def Barendregt : Tm → Set String → Prop
  | Tm.var _, _ => True
  | Tm.app M₁ M₂, S => Barendregt M₁ S ∧ Barendregt M₂ S
  | Tm.abs x _ M, S => x ∉ S ∧ Barendregt M S

-- Contexte de typage : fonction partielle des noms vers les types
def Context := String → Option Ty

-- Extension/mise à jour d'un contexte
def Context.update (Γ : Context) (x : String) (τ : Ty) : Context :=
  fun y => if y = x then some τ else Γ y

notation:max Γ "[" x "↦" τ "]" => Context.update Γ x τ

-- Jugement de typage Γ ⊢ M : τ
inductive HasType : Context → Tm → Ty → Prop where
  | var {Γ x τ} (h : Γ x = some τ) :
      HasType Γ (Tm.var x) τ
  | app {Γ M₁ M₂ σ τ} :
      HasType Γ M₁ (Ty.arrow σ τ) → HasType Γ M₂ σ →
      HasType Γ (Tm.app M₁ M₂) τ
  | abs {Γ x σ τ M} :
      HasType (Γ[x ↦ σ]) M τ →
      HasType Γ (Tm.abs x σ M) (Ty.arrow σ τ)

-- Substitution M[x:=N]
def subst (x : String) (N : Tm) : Tm → Tm
  | Tm.var y => if y = x then N else Tm.var y
  | Tm.app M₁ M₂ => Tm.app (subst x N M₁) (subst x N M₂)
  | Tm.abs y τ M => if y = x then Tm.abs y τ M else Tm.abs y τ (subst x N M)

-- Lemmes auxiliaires sur les contextes
lemma update_same (Γ : Context) (x : String) (τ : Ty) :
  (Γ[x ↦ τ]) x = some τ := by
  simp [Context.update]

lemma update_diff {Γ : Context} {x y : String} {τ : Ty} (h : y ≠ x) :
  (Γ[x ↦ τ]) y = Γ y := by
  simp [Context.update, h]

lemma update_comm (Γ : Context) (x y : String) (σ τ : Ty) (h : x ≠ y) :
  Γ[x ↦ σ][y ↦ τ] = Γ[y ↦ τ][x ↦ σ] := by
  funext z
  by_cases hzx : z = x
  · subst hzx
    simp [Context.update, h]
  · by_cases hzy : z = y
    · subst hzy
      simp [Context.update, hzx, h]
    · simp [Context.update, hzx, hzy]

lemma update_idem (Γ : Context) (x : String) (σ τ : Ty) :
  Γ[x ↦ σ][x ↦ τ] = Γ[x ↦ τ] := by
  funext z
  by_cases hzx : z = x <;> simp [Context.update, hzx]

-- Lemme d'invariance du contexte pour le typage
lemma typing_context_invariance {Γ Γ' : Context} {M : Tm} {τ : Ty}
  (h : HasType Γ M τ) (hall : ∀ z ∈ FV M, Γ z = Γ' z) :
  HasType Γ' M τ := by
  induction h with
  | var _ y _ hyp =>
    refine HasType.var ?_
    rw [← hall y (by simp [FV])]
    exact hyp
  | app _ _ _ _ _ h₁ h₂ ih₁ ih₂ =>
    exact HasType.app
      (ih₁ fun z hz => hall z (by simp [FV]; exact Or.inl hz))
      (ih₂ fun z hz => hall z (by simp [FV]; exact Or.inr hz))
  | abs _ y ρ _ _ h₀ ih =>
    apply HasType.abs
    refine ih ?_
    intro z hz
    by_cases hzy : z = y
    · subst hzy
      simp [Context.update]
    · simp only [Context.update, hzy]
      exact hall z (by simp [FV]; tauto)

-- Lemme de substitution typée (énoncé du livre, chapitre 9)
theorem enonce : ∀ {Γ : Context} {x : String} {σ τ : Ty} {M N : Tm},
  HasType (Γ[x ↦ σ]) M τ →
  HasType Γ N σ →
  Barendregt M (FV N) →
  HasType Γ (subst x N M) τ := by
  intro Γ x σ τ M N
  induction M generalizing Γ τ with
  | var y =>
    intro hM hN hBar
    cases hM with
    | var h =>
      by_cases hyx : y = x
      · subst hyx
        simp only [subst, if_pos rfl]
        have heq : σ = τ := by
          rw [update_same] at h
          injection h
        subst heq
        exact hN
      · simp only [subst, if_neg hyx]
        rw [update_diff hyx] at h
        exact HasType.var h
  | app M₁ M₂ ih₁ ih₂ =>
    intro hM hN hBar
    cases hM with
    | app h₁ h₂ =>
      simp only [subst]
      exact HasType.app (ih₁ Γ _ h₁ hN hBar.1) (ih₂ Γ _ h₂ hN hBar.2)
  | abs y ρ M₁ ih =>
    intro hM hN hBar
    cases hM with
    | abs h₁ =>
      simp only [subst]
      by_cases hyx : y = x
      · subst hyx
        rw [if_pos rfl]
        rw [update_idem] at h₁
        exact HasType.abs h₁
      · rw [if_neg hyx]
        apply HasType.abs
        rw [update_comm Γ x y σ ρ (Ne.symm hyx)] at h₁
        have hN' : HasType (Γ[y ↦ ρ]) N σ := by
          apply typing_context_invariance hN
          intro z hz
          have hzy : z ≠ y := fun h => hBar.1 (h ▸ hz)
          rw [update_diff hzy]
        exact ih (Γ[y ↦ ρ]) _ h₁ hN' hBar.2