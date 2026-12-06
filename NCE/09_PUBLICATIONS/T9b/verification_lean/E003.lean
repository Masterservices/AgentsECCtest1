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
  (Ctxt.update Γ x A) x = some A := by
  simp [Ctxt.update]

lemma Ctxt.update_diff (Γ : Ctxt) (x y : Var) (A : Ty) (h : y ≠ x) :
  (Ctxt.update Γ x A) y = Γ y := by
  simp [Ctxt.update, h]

lemma Ctxt.update_swap (Γ : Ctxt) (x y : Var) (A B : Ty) (h : x ≠ y) :
  Ctxt.update (Ctxt.update Γ x A) y B = Ctxt.update (Ctxt.update Γ y B) x A := by
  funext w
  simp only [Ctxt.update]
  by_cases hwx : w = x
  · simp [hwx, h]
  · by_cases hwy : w = y
    · have hyx : y ≠ x := fun heq => h (heq.symm)
      simp [hwy, hwx, hyx]
    · simp [hwx, hwy]

lemma Ctxt.update_idem (Γ : Ctxt) (x : Var) (A B : Ty) :
  Ctxt.update (Ctxt.update Γ x A) x B = Ctxt.update Γ x B := by
  funext w
  by_cases hwx : w = x
  · simp [Ctxt.update, hwx]
  · simp [Ctxt.update, hwx]

inductive HasType : Ctxt → Tm → Ty → Prop where
  | var {Γ : Ctxt} {x : Var} {A : Ty} (h : Γ x = some A) : HasType Γ (Tm.var x) A
  | app {Γ : Ctxt} {P Q : Tm} {A B : Ty} (hP : HasType Γ P (Ty.arrow A B)) (hQ : HasType Γ Q A) :
      HasType Γ (Tm.app P Q) B
  | abs {Γ : Ctxt} {y : Var} {C : Ty} {P : Tm} {B : Ty} (hP : HasType (Ctxt.update Γ y C) P B) :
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
  | Tm.var _ _, _ => False
  | Tm.app P Q, x => BV P x ∨ BV Q x
  | Tm.abs y _ P, x => x = y ∨ BV P x

theorem weakening {Γ : Ctxt} {M : Tm} {A : Ty} (hM : HasType Γ M A) (y : Var) (C : Ty) (hy : ¬ FV M y) :
  HasType (Ctxt.update Γ y C) M A := by
  induction hM generalizing y C with
  | var Γ' z B h =>
      simp [FV] at hy
      apply HasType.var
      rw [Ctxt.update_diff _ _ _ _ hy]
      exact h
  | app Γ' P Q B₁ B₂ hP hQ ihP ihQ =>
      have hyP : ¬FV P y := fun hfv => hy (Or.inl hfv)
      have hyQ : ¬FV Q y := fun hfv => hy (Or.inr hfv)
      exact HasType.app (ihP y C hyP) (ihQ y C hyQ)
  | abs Γ' z D P B hP ihP =>
      simp [FV] at hy
      by_cases hzy : z = y
      · subst hzy
        rw [Ctxt.update_idem]
        exact hP
      · have hfv : ¬FV P y := fun hfv' => hy ⟨hzy, hfv'⟩
        have hswap : Ctxt.update (Ctxt.update Γ' z D) y C = Ctxt.update (Ctxt.update Γ' y C) z D := by
          apply Ctxt.update_swap
          exact hzy
        have ihP' := ihP y C hfv
        rw [hswap] at ihP'
        exact HasType.abs ihP'

theorem enonce : ∀ {Γ : Ctxt} {x : Var} {A B : Ty} {M N : Tm},
  HasType (Ctxt.update Γ x A) M B →
  HasType Γ N A →
  (∀ y, BV M y → ¬ FV N y) →
  HasType Γ (subst x N M) B := by
  intros Γ x A B M N hM hN hBV
  revert Γ B hM hN hBV
  induction M with
  | var z =>
      intros Γ B hM hN hBV
      cases hM with
      | var h =>
        by_cases hzx : z = x
        · subst hzx
          have hB : B = A := by
            rw [Ctxt.update_same] at h
            injection h with h'
            exact h'.symm
          subst hB
          simp [subst]
          exact hN
        · simp [subst, hzx]
          apply HasType.var
          rw [Ctxt.update_diff _ _ _ _ hzx] at h
          exact h
  | app P Q ihP ihQ =>
      intros Γ B hM hN hBV
      cases hM with
      | app hP hQ =>
        have hBV_P : ∀ y, BV P y → ¬FV N y := fun y hy => hBV y (Or.inl hy)
        have hBV_Q : ∀ y, BV Q y → ¬FV N y := fun y hy => hBV y (Or.inr hy)
        exact HasType.app (ihP Γ _ hP hN hBV_P) (ihQ Γ _ hQ hN hBV_Q)
  | abs y C P ihP =>
      intros Γ B hM hN hBV
      cases hM with
      | abs hP =>
        by_cases hyx : y = x
        · subst hyx
          simp [subst]
          rw [Ctxt.update_idem] at hP
          exact HasType.abs hP
        · simp [subst, hyx]
          have hswap : Ctxt.update (Ctxt.update Γ x A) y C = Ctxt.update (Ctxt.update Γ y C) x A := by
            apply Ctxt.update_swap
            exact hyx
          rw [hswap] at hP
          have hN_fv : ¬FV N y := hBV y (Or.inl rfl)
          have hN' : HasType (Ctxt.update Γ y C) N A := weakening hN y C hN_fv
          have hBV_P : ∀ w, BV P w → ¬FV N w := fun w hw => hBV w (Or.inr hw)
          exact HasType.abs (ihP (Ctxt.update Γ y C) _ hP hN' hBV_P)