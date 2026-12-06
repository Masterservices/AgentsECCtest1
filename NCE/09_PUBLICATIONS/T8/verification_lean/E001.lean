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

-- Lemmes auxiliaires sur Finset.erase
lemma erase_union (s t : Finset Nat) (x : Nat) : (s ∪ t).erase x = s.erase x ∪ t.erase x := by
  ext a
  simp only [Finset.mem_erase, Finset.mem_union]
  constructor <;> intro h
  · exact Or.imp (fun h' => ⟨h.1, h'⟩) (fun h' => ⟨h.1, h'⟩) h
  · cases h with
    | inl h => exact ⟨h.1, Or.inl h.2⟩
    | inr h => exact ⟨h.1, Or.inr h.2⟩

lemma erase_comm (s : Finset Nat) (x y : Nat) : (s.erase x).erase y = (s.erase y).erase x := by
  ext a
  simp only [Finset.mem_erase]
  tauto

lemma erase_eq_self_of_not_mem {s : Finset Nat} {x : Nat} (h : x ∉ s) : s.erase x = s := by
  ext a
  simp only [Finset.mem_erase]
  constructor <;> intro h' <;> simp_all

lemma mem_erase_of_not_mem {s : Finset Nat} {x y : Nat} (h : x ∉ s) : x ∉ s.erase y := by
  intro h'
  apply h
  exact Finset.mem_of_mem_erase h'

/-! Lemme clé : après renommage de x en y, si on efface y du FV, on obtient le FV original privé de y -/
lemma subst_var_fv_erase (t : Term) (x y : Nat) :
    (FV (subst_var t x y)).erase y = ((FV t).erase x).erase y := by
  induction t generalizing x y with
  | var z =>
    by_cases hzx : z = x
    · subst hzx
      simp [subst_var, FV]
    · simp [subst_var, FV, hzx]
      by_cases hzy : z = y
      · subst hzy
        simp [FV]
      · simp [FV, hzy]
  | app t₁ t₂ ih₁ ih₂ =>
    simp only [subst_var, FV]
    rw [erase_union, ih₁, ih₂, ← erase_union, ← erase_union]
  | lam z t ih =>
    by_cases hzx : z = x
    · subst hzx
      simp [subst_var, FV]
      rw [erase_eq_self_of_not_mem]
      simp
    · simp [subst_var, FV, hzx]
      calc
        ((FV (subst_var t x y)).erase z).erase y
          = ((FV (subst_var t x y)).erase y).erase z := by rw [erase_comm]
        _ = (((FV t).erase x).erase y).erase z := by rw [ih]
        _ = (((FV t).erase x).erase z).erase y := by rw [erase_comm]
        _ = (((FV t).erase z).erase x).erase y := by rw [erase_comm _ x z]

/-! Avec l'hypothèse de fraîcheur y ∉ FV t, on obtient le lemme du livre. -/
lemma subst_var_fv (t : Term) (x y : Nat) (h : y ∉ FV t) :
    FV (subst_var t x y) = (FV t).erase x := by
  have h₁ : (FV (subst_var t x y)).erase y = ((FV t).erase x).erase y :=
    subst_var_fv_erase t x y
  have h₂ : y ∉ (FV t).erase x := mem_erase_of_not_mem h
  have h₃ : y ∉ FV (subst_var t x y) := by
    intro h_in
    have h₄ : y ∈ (FV (subst_var t x y)).erase y := by
      simp only [Finset.mem_erase]
      exact ⟨fun h => False.elim (h rfl), h_in⟩
    rw [h₁] at h₄
    exact h₂ (Finset.mem_of_mem_erase h₄)
  have h₄ : FV (subst_var t x y) = (FV (subst_var t x y)).erase y := by
    rw [erase_eq_self_of_not_mem h₃]
  have h₅ : (FV t).erase x = ((FV t).erase x).erase y := by
    rw [erase_eq_self_of_not_mem h₂]
  rw [h₄, h₁, h₅]

theorem enonce : ∀ t₁ t₂, Alpha t₁ t₂ → FV t₁ = FV t₂ := by
  intro t₁ t₂ h
  induction h with
  | refl_var x => rfl
  | cong_app t₁ t₂ t₁' t₂' _ _ ih₁ ih₂ =>
    simp only [FV]
    rw [ih₁, ih₂]
  | cong_lam x t t' _ ih =>
    simp only [FV]
    rw [ih]
  | rename x y t hfresh =>
    simp only [FV]
    rw [subst_var_fv _ _ _ hfresh]
  | symm t₁ t₂ _ ih => rw [ih]
  | trans t₁ t₂ t₃ _ _ ih₁ ih₂ => rw [ih₁, ih₂]