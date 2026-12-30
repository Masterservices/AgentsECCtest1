import Mathlib

inductive Term where
  | var : Nat → Term
  | app : Term → Term → Term
  | lam : Nat → Term → Term
  deriving DecidableEq

def FV : Term → Finset Nat
  | Term.var x => {x}
  | Term.app t₁ t₂ => FV t₁ ∪ FV t₂
  | Term.lam x t => (FV t).erase x

def subst_var : Term → Nat → Nat → Term
  | Term.var z, x, y => if z = x then Term.var y else Term.var z
  | Term.app t₁ t₂, x, y => Term.app (subst_var t₁ x y) (subst_var t₂ x y)
  | Term.lam z t, x, y => if z = x then Term.lam z t else Term.lam z (subst_var t x y)

inductive Alpha : Term → Term → Prop where
  | refl_var : ∀ x, Alpha (Term.var x) (Term.var x)
  | cong_app : ∀ t₁ t₂ t₁' t₂', Alpha t₁ t₁' → Alpha t₂ t₂' → Alpha (Term.app t₁ t₂) (Term.app t₁' t₂')
  | cong_lam : ∀ x t t', Alpha t t' → Alpha (Term.lam x t) (Term.lam x t')
  | rename : ∀ x y t, y ∉ FV t → Alpha (Term.lam x t) (Term.lam y (subst_var t x y))
  | symm : ∀ t₁ t₂, Alpha t₁ t₂ → Alpha t₂ t₁
  | trans : ∀ t₁ t₂ t₃, Alpha t₁ t₂ → Alpha t₂ t₃ → Alpha t₁ t₃

lemma erase_union (s t : Finset Nat) (x : Nat) : (s ∪ t).erase x = s.erase x ∪ t.erase x := by
  ext a
  simp only [Finset.mem_erase, Finset.mem_union]
  tauto

lemma erase_comm (s : Finset Nat) (x y : Nat) : (s.erase x).erase y = (s.erase y).erase x := by
  ext a
  simp only [Finset.mem_erase]
  tauto

lemma erase_idem (s : Finset Nat) (x : Nat) : (s.erase x).erase x = s.erase x := by
  ext a
  simp only [Finset.mem_erase]
  tauto

lemma erase_of_not_mem {s : Finset Nat} {x : Nat} (h : x ∉ s) : s.erase x = s := by
  ext a
  simp only [Finset.mem_erase]
  constructor
  · intro h'; exact h'.2
  · intro h'
    constructor
    · intro heq; subst heq; exact h h'
    · exact h'

/-! Après renommage de x en y, effacer y du FV du terme substitué
    donne le FV original privé de x puis de y. -/
lemma subst_var_fv_erase (t : Term) (x y : Nat) :
    (FV (subst_var t x y)).erase y = ((FV t).erase x).erase y := by
  induction t generalizing x y with
  | var z =>
    by_cases hzx : z = x
    · subst hzx
      simp [subst_var, FV]
    · by_cases hzy : z = y
      · subst hzy
        simp [subst_var, FV, hzx]
      · ext a
        simp only [subst_var, FV, hzx, hzy]
        simp only [Finset.mem_erase, Finset.mem_singleton]
        omega
  | app t₁ t₂ ih₁ ih₂ =>
    simp only [subst_var, FV, erase_union, ih₁ x y, ih₂ x y]
    rw [← erase_union]
  | lam z t ih =>
    by_cases hzx : z = x
    · subst hzx
      simp [subst_var, FV]
      rw [erase_idem]
    · simp only [subst_var, FV]
      split_ifs with h
      · contradiction
      · rw [erase_comm (FV (subst_var t x y)) z y, ih x y,
            erase_comm ((FV t).erase x) y z, erase_comm (FV t) x z]

theorem enonce : ∀ t₁ t₂, Alpha t₁ t₂ → FV t₁ = FV t₂ := by
  intro t₁ t₂ h
  induction h with
  | refl_var x => rfl
  | cong_app _ _ _ _ _ _ ih₁ ih₂ =>
    simp only [FV]
    rw [ih₁, ih₂]
  | cong_lam _ _ _ _ ih =>
    simp only [FV]
    rw [ih]
  | rename x y t hfv =>
    simp only [FV]
    rw [subst_var_fv_erase]
    have h : y ∉ (FV t).erase x := fun hmem => hfv (Finset.mem_erase.mp hmem).2
    rw [erase_of_not_mem h]
  | symm _ _ _ ih =>
    rw [ih]
  | trans _ _ _ _ _ ih₁ ih₂ =>
    rw [ih₁, ih₂]