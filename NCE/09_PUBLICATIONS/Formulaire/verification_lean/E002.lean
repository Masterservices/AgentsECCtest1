import Mathlib

/-!
# Préservation du type (Subject Reduction) pour le λ-calcul simplement typé

Théorème : Si Γ ⊢ t : τ et t →β t', alors Γ ⊢ t' : τ.

Formalisé avec des indices de De Bruijn et des contextes vus comme
fonctions partielles `Nat → Option Ty`.
-/

/-- Types du λ-calcul simplement typé. -/
inductive Ty where
  | base : Ty
  | arrow : Ty → Ty → Ty
  deriving DecidableEq, Repr

/-- Termes avec indices de De Bruijn. -/
inductive Tm where
  | var : Nat → Tm
  | app : Tm → Tm → Tm
  | abs : Tm → Tm
  deriving Repr

namespace Tm

/-- `liftAux c k t` : décale de `c` les variables libres ≥ `k`. -/
def liftAux (c k : Nat) : Tm → Tm
  | var i => if i < k then var i else var (i + c)
  | app t u => app (liftAux c k t) (liftAux c k u)
  | abs t => abs (liftAux c (k + 1) t)

/-- `lift k t` : insère une variable libre à la position `k`. -/
def lift (k : Nat) (t : Tm) : Tm := liftAux 1 k t

/-- `subst k s t` : substitue `s` à la variable `k` dans `t`. -/
def subst (k : Nat) (s : Tm) : Tm → Tm
  | var i => if i = k then s else if i < k then var i else var (i - 1)
  | app t u => app (subst k s t) (subst k s u)
  | abs t => abs (subst (k + 1) (lift 0 s) t)

end Tm

/-- Contexte de typage : fonction partielle `Nat → Option Ty`. -/
def Ctxt := Nat → Option Ty

namespace Ctxt

def cons (τ : Ty) (Γ : Ctxt) : Ctxt := fun i =>
  if i = 0 then some τ else Γ (i - 1)

def insertAt (k : Nat) (τ : Ty) (Γ : Ctxt) : Ctxt := fun i =>
  if i < k then Γ i else if i = k then some τ else Γ (i - 1)

def removeAt (k : Nat) (Γ : Ctxt) : Ctxt := fun i =>
  if i < k then Γ i else Γ (i + 1)

@[simp] theorem cons_apply (τ : Ty) (Γ : Ctxt) (i : Nat) :
    cons τ Γ i = if i = 0 then some τ else Γ (i - 1) := rfl

@[simp] theorem insertAt_apply (k : Nat) (τ : Ty) (Γ : Ctxt) (i : Nat) :
    insertAt k τ Γ i =
    if i < k then Γ i else if i = k then some τ else Γ (i - 1) := rfl

@[simp] theorem removeAt_apply (k : Nat) (Γ : Ctxt) (i : Nat) :
    removeAt k Γ i = if i < k then Γ i else Γ (i + 1) := rfl

theorem cons_insertAt (k : Nat) (τ σ : Ty) (Γ : Ctxt) :
    cons σ (insertAt k τ Γ) = insertAt (k + 1) τ (cons σ Γ) := by
  funext i
  simp only [cons_apply, insertAt_apply]
  by_cases hi : i = 0
  · simp [hi]
  · simp [hi]
    have h_sub : i - 1 + 1 = i := Nat.sub_add_cancel (Nat.pos_of_ne_zero hi)
    simp [h_sub]
    omega

theorem removeAt_cons (k : Nat) (σ : Ty) (Γ : Ctxt) :
    removeAt (k + 1) (cons σ Γ) = cons σ (removeAt k Γ) := by
  funext i
  simp only [removeAt_apply, cons_apply]
  by_cases hi : i = 0
  · simp [hi]
  · simp [hi]
    have h_sub : i - 1 + 1 = i := Nat.sub_add_cancel (Nat.pos_of_ne_zero hi)
    simp [h_sub]
    omega

theorem removeAt_zero_cons (τ : Ty) (Γ : Ctxt) :
    removeAt 0 (cons τ Γ) = Γ := by
  funext i
  simp only [removeAt_apply, cons_apply]

end Ctxt

/-- Relation de typage `Γ ⊢ t : τ`. -/
inductive HasType : Ctxt → Tm → Ty → Prop where
  | var {Γ i τ} : Γ i = some τ → HasType Γ (Tm.var i) τ
  | app {Γ t u τ₁ τ₂} :
      HasType Γ t (Ty.arrow τ₁ τ₂) → HasType Γ u τ₁ →
      HasType Γ (Tm.app t u) τ₂
  | abs {Γ t τ₁ τ₂} :
      HasType (Ctxt.cons τ₁ Γ) t τ₂ →
      HasType Γ (Tm.abs t) (Ty.arrow τ₁ τ₂)

/-- β-réduction en un pas. -/
inductive Beta : Tm → Tm → Prop where
  | beta {t u} : Beta (Tm.app (Tm.abs t) u) (Tm.subst 0 u t)
  | appL {t t' u} : Beta t t' → Beta (Tm.app t u) (Tm.app t' u)
  | appR {t u u'} : Beta u u' → Beta (Tm.app t u) (Tm.app t u')
  | abs_ {t t'} : Beta t t' → Beta (Tm.abs t) (Tm.abs t')

/-! ## Lemme d'affaiblissement (weakening) -/

theorem lift_type {Γ : Ctxt} {t : Tm} {σ : Ty} {k : Nat} {τ : Ty}
    (ht : HasType Γ t σ) :
    HasType (Ctxt.insertAt k τ Γ) (Tm.lift k t) σ := by
  induction ht generalizing k τ with
  | @var Γ i σ hget =>
    simp only [Tm.lift, Tm.liftAux]
    apply HasType.var
    by_cases h_lt : i < k
    · simp [Ctxt.insertAt_apply, h_lt]
      exact hget
    · have h1 : ¬(i + 1 < k) := by omega
      have h2 : i + 1 ≠ k := by omega
      simp [Ctxt.insertAt_apply, h_lt, h1, h2]
      exact hget
  | @app Γ t u τ₁ τ₂ ht₁ ht₂ ih₁ ih₂ =>
    apply HasType.app ih₁ ih₂
  | @abs Γ t τ₁ τ₂ ht' ih =>
    apply HasType.abs
    rw [Ctxt.cons_insertAt]
    exact ih

/-! ## Lemme de substitution -/

theorem subst_type {Γ : Ctxt} {t : Tm} {σ : Ty} {k : Nat} {τ : Ty} {u : Tm}
    (ht : HasType Γ t σ) (hkty : Γ k = some τ)
    (hu : HasType (Ctxt.removeAt k Γ) u τ) :
    HasType (Ctxt.removeAt k Γ) (Tm.subst k u t) σ := by
  induction ht generalizing k τ u with
  | @var Γ i σ hget =>
    simp only [Tm.subst]
    split_ifs with h_eq h_lt
    · subst h_eq
      have hστ : σ = τ := by
        have : some σ = some τ := by rw [← hget, hkty]
        exact Option.some_inj.mp this
      subst hστ
      exact hu
    · apply HasType.var
      simp [Ctxt.removeAt_apply, h_lt]
      exact hget
    · apply HasType.var
      have h_gt : k < i := by omega
      have h_not_lt : ¬(i - 1 < k) := by omega
      have h_add : (i - 1) + 1 = i := Nat.sub_add_cancel (Nat.le_of_lt h_gt)
      simp [Ctxt.removeAt_apply, h_lt, h_not_lt, h_add]
      exact hget
  | @app Γ t u τ₁ τ₂ ht₁ ht₂ ih₁ ih₂ =>
    apply HasType.app
    · exact ih₁ hkty hu
    · exact ih₂ hkty hu
  | @abs Γ t τ₁ τ₂ ht' ih =>
    apply HasType.abs
    rw [← Ctxt.removeAt_cons]
    have h₁ : (Ctxt.cons τ₁ Γ) (k + 1) = some τ := by
      simp [Ctxt.cons_apply, hkty]
    have h₂ : HasType (Ctxt.removeAt (k + 1) (Ctxt.cons τ₁ Γ)) (Tm.lift 0 u) τ := by
      rw [Ctxt.removeAt_cons]
      have hlift := lift_type (k := 0) (τ := τ₁) hu
      have h_eq : Ctxt.insertAt 0 τ₁ (Ctxt.removeAt k Γ) = Ctxt.cons τ₁ (Ctxt.removeAt k Γ) := by
        funext j
        simp only [Ctxt.insertAt_apply, Ctxt.cons_apply, Ctxt.removeAt_apply]
        by_cases hj : j = 0
        · simp [hj]
        · simp [hj]
      rw [h_eq] at hlift
      exact hlift
    exact ih h₁ h₂

/-! ## Théorème principal : préservation du type -/

theorem enonce {Γ : Ctxt} {t t' : Tm} {τ : Ty}
    (ht : HasType Γ t τ) (hb : Beta t t') : HasType Γ t' τ := by
  induction hb generalizing Γ τ with
  | @beta t u =>
    match τ, ht with
    | _, HasType.app (τ₁ := τ₁) ht₁ ht₂ =>
      match ht₁ with
      | HasType.abs ht₃ =>
        have hkty : (Ctxt.cons τ₁ Γ) 0 = some τ₁ := by simp [Ctxt.cons_apply]
        have hrem : Ctxt.removeAt 0 (Ctxt.cons τ₁ Γ) = Γ := Ctxt.removeAt_zero_cons τ₁ Γ
        have hu' : HasType (Ctxt.removeAt 0 (Ctxt.cons τ₁ Γ)) u τ₁ := by rw [hrem]; exact ht₂
        have h := subst_type ht₃ hkty hu'
        rw [hrem] at h
        exact h
  | @appL t t' u _ ih =>
    match ht with
    | HasType.app ht₁ ht₂ =>
      exact HasType.app (ih ht₁) ht₂
  | @appR t u u' _ ih =>
    match ht with
    | HasType.app ht₁ ht₂ =>
      exact HasType.app ht₁ (ih ht₂)
  | @abs_ t t' _ ih =>
    match ht with
    | HasType.abs ht' =>
      exact HasType.abs (ih ht')