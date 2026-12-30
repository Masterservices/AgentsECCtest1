import Mathlib

/-- Termes du lambda-calcul non typé, avec variables indexées par ℕ. -/
inductive Term : Type where
  | var : Nat → Term
  | app : Term → Term → Term
  | abs : Nat → Term → Term

namespace Term

/-- `OccursFree x t` : la variable `x` apparaît libre dans `t`. -/
def OccursFree (x : Nat) : Term → Prop
  | var y => x = y
  | app t₁ t₂ => OccursFree x t₁ ∨ OccursFree x t₂
  | abs y t => x ≠ y ∧ OccursFree x t

/-- Substitution `t[x := s]`, définition naïve (correcte sous convention de Barendregt). -/
def subst (x : Nat) (s : Term) : Term → Term
  | var y => if y = x then s else var y
  | app t₁ t₂ => app (subst x s t₁) (subst x s t₂)
  | abs y t => if y = x then abs y t else abs y (subst x s t)

/-- Convention de Barendregt pour `z` : aucune variable liée dans `t` n'est égale à `z`.
    Correspond à l'α-conversion dans la preuve informelle du livre. -/
def NoBoundVarEq (z : Nat) : Term → Prop
  | var _ => True
  | app t₁ t₂ => NoBoundVarEq z t₁ ∧ NoBoundVarEq z t₂
  | abs w t => w ≠ z ∧ NoBoundVarEq z t

/-- Si `z` n'apparaît pas libre dans `t`, alors `t[z := s] = t`. -/
lemma subst_fresh_eq_self {t : Term} {z : Nat} {s : Term}
    (hz : ¬ OccursFree z t) : subst z s t = t := by
  induction t with
  | var w =>
      by_cases hw : w = z
      · subst hw; exfalso; exact hz rfl
      · simp [subst, hw]
  | app t₁ t₂ ih₁ ih₂ =>
      have h₁ : ¬ OccursFree z t₁ := fun h => hz (Or.inl h)
      have h₂ : ¬ OccursFree z t₂ := fun h => hz (Or.inr h)
      simp only [subst]
      rw [ih₁ h₁, ih₂ h₂]
  | abs w t ih =>
      by_cases hw : w = z
      · subst hw; simp [subst]
      · have hz' : ¬ OccursFree z t := by
          intro h; exact hz ⟨Ne.symm hw, h⟩
        simp [subst, hw]
        rw [ih hz']

/-- **Lemme 1.3 (Échange des renommages)** — Du Lambda-calcul aux Réseaux de Neurones, ch. 1.

Soient `x` et `y` deux variables distinctes. Pour tout terme `t`, si `z` est fraîche
(n'apparaissant pas librement dans `t`), alors `t[x := z][z := y] = t[x := y]`.

La preuve informelle suppose par α-conversion qu'aucune variable liée de `t`
n'est égale à `z` (convention de Barendregt, hypothèse `h_bv`). -/
theorem enonce (x y z : Nat) (t : Term)
    (hxy : x ≠ y)
    (hz_fresh : ¬ OccursFree z t)
    (h_bv : NoBoundVarEq z t) :
    subst z (var y) (subst x (var z) t) = subst x (var y) t := by
  induction t with
  | var w =>
      by_cases hw : w = x
      · subst hw; simp [subst]
      · have hwx : w ≠ x := hw
        simp [subst, hwx]
        have hzw : z ≠ w := by
          intro h; subst h
          exact hz_fresh (by simp [OccursFree])
        simp [Ne.symm hzw]
  | app t₁ t₂ ih₁ ih₂ =>
      have hz₁ : ¬ OccursFree z t₁ := fun h => hz_fresh (Or.inl h)
      have hz₂ : ¬ OccursFree z t₂ := fun h => hz_fresh (Or.inr h)
      simp only [subst]
      rw [ih₁ hz₁ h_bv.1, ih₂ hz₂ h_bv.2]
  | abs w t₁ ih =>
      have hwz : w ≠ z := h_bv.1
      have hbv₁ : NoBoundVarEq z t₁ := h_bv.2
      by_cases hw : w = x
      · subst hw
        have hz₁ : ¬ OccursFree z t₁ := by
          intro h; exact hz_fresh ⟨Ne.symm hwz, h⟩
        simp [subst, hwz]
        rw [subst_fresh_eq_self hz₁]
      · have hwx : w ≠ x := hw
        have hz₁ : ¬ OccursFree z t₁ := by
          intro h; exact hz_fresh ⟨Ne.symm hwz, h⟩
        simp [subst, hwx, hwz]
        congr 1
        exact ih hz₁ hbv₁

end Term