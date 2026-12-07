import Mathlib

abbrev Var := Nat

inductive Ty where
  | base : Ty
  | arrow : Ty → Ty → Ty
  deriving DecidableEq

inductive Tm where
  | var : Var → Tm
  | app : Tm → Tm → Tm
  | abs : Var → Ty → Tm → Tm

def Ctxt := Var → Option Ty

def Ctxt.update (Γ : Ctxt) (x : Var) (A : Ty) : Ctxt :=
  fun y => if y = x then some A else Γ y

lemma Ctxt.update_same (Γ : Ctxt) (x : Var) (A : Ty) :
  (Ctxt.update Γ x A) x = some A := by simp [Ctxt.update]

lemma Ctxt.update_diff (Γ : Ctxt) (x y : Var) (A : Ty) (h : y ≠ x) :
  (Ctxt.update Γ x A) y = Γ y := by simp [Ctxt.update, h]

lemma Ctxt.update_swap (Γ : Ctxt) (x y : Var) (A B : Ty) (h : x ≠ y) :
  Ctxt.update (Ctxt.update Γ x A) y B = Ctxt.update (Ctxt.update Γ y B) x A := by
  funext w
  simp only [Ctxt.update]
  by_cases hwx : w = x <;> by_cases hwy : w = y <;> simp [hwx, hwy, h, Ne.symm h]

lemma Ctxt.update_idem (Γ : Ctxt) (x : Var) (A B : Ty) :
  Ctxt.update (Ctxt.update Γ x A) x B = Ctxt.update Γ x B := by
  funext w
  by_cases hwx : w = x <;> simp [Ctxt.update, hwx]

inductive HasType : Ctxt → Tm → Ty → Prop where
  | var {Γ x A} (h : Γ x = some A) : HasType Γ (Tm.var x) A
  | app {Γ P Q A B} (hP : HasType Γ P (Ty.arrow A B)) (hQ : HasType Γ Q A) :
      HasType Γ (Tm.app P Q) B
  | abs {Γ y C P B} (hP : HasType (Ctxt.update Γ y C) P B) :
      HasType Γ (Tm.abs y C P) (Ty.arrow C B)

def subst (x : Var) (N : Tm) : Tm → Tm
  | Tm.var y => if y = x then N else Tm.var y
  | Tm.app P Q => Tm.app (subst x N P) (subst x N Q)
  | Tm.abs y C P => if y = x then Tm.abs y C P else Tm.abs y C (subst x N P)

def FV : Tm → Var → Prop
  | Tm.var y, x => y = x
  | Tm.app P Q, x => FV P x ∨ FV Q x
  | Tm.abs y _ P, x => y ≠ x ∧ FV P x

def BV : Tm → Var → Prop
  | Tm.var _, _ => False
  | Tm.app P Q, x => BV P x ∨ BV Q x
  | Tm.abs y _ P, x => x = y ∨ BV P x

theorem weakening {Γ : Ctxt} {M : Tm} {A : Ty} (hM : HasType Γ M A) (y : Var) (C : Ty) (hy : ¬ FV M y) :
  HasType (Ctxt.update Γ y C) M A := by
  induction hM generalizing y C with
  | var h =>
      simp [FV] at hy
      apply HasType.var
      rw [Ctxt.update_diff _ _ _ _ hy]
      exact h
  | app hP hQ ihP ihQ =>
      apply HasType.app
      · exact ihP y C (fun h => hy (Or.inl h))
      · exact ihQ y C (fun h => hy (Or.inr h))
  | abs hP ih =>
      rename_i y' C' P' B'
      by_cases hy' : y' = y
      · subst hy'
        apply HasType.abs
        rw [Ctxt.update_idem]
        exact hP
      · have h_not_fv : ¬ FV P' y := by
          intro hfv
          apply hy
          simp [FV]
          exact And.intro hy' hfv
        apply HasType.abs
        rw [Ctxt.update_swap Γ y y' C C' (Ne.symm hy')]
        exact ih y C h_not_fv

theorem enonce {Γ : Ctxt} {x : Var} {A : Ty} {M : Tm} {B : Ty} {N : Tm}
  (hM : HasType (Ctxt.update Γ x A) M B) (hN : HasType Γ N A)
  (h_fresh : ∀ y, BV M y → ¬ FV N y) :
  HasType Γ (subst x N M) B := by
  induction M generalizing Γ B N with
  | var z =>
      cases hM with
      | var h =>
          by_cases hzx : z = x
          · subst hzx
            simp [subst]
            rw [Ctxt.update_same] at h
            injection h with h_eq
            subst h_eq
            exact hN
          · simp [subst, hzx]
            apply HasType.var
            rw [Ctxt.update_diff _ _ _ _ hzx] at h
            exact h
  | app P Q ihP ihQ =>
      cases hM with
      | app hP hQ =>
          rename_i A'
          simp [subst]
          apply HasType.app
          · exact ihP hP hN (fun y hy => h_fresh y (Or.inl hy))
          · exact ihQ hQ hN (fun y hy => h_fresh y (Or.inr hy))
  | abs y C P ih =>
      cases hM with
      | abs hP =>
          rename_i B'
          by_cases hyx : y = x
          · subst hyx
            simp [subst]
            apply HasType.abs
            rw [Ctxt.update_idem] at hP
            exact hP
          · simp [subst, hyx]
            apply HasType.abs
            rw [Ctxt.update_swap Γ x y A C (Ne.symm hyx)] at hP
            have h_not_fv : ¬ FV N y := h_fresh y (Or.inl rfl)
            exact ih hP (weakening hN y C h_not_fv) (fun y' hy' => h_fresh y' (Or.inr hy'))