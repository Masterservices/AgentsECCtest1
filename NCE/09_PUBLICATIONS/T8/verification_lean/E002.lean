import Mathlib

abbrev Var := ℕ

inductive Term where
  | var : Var → Term
  | app : Term → Term → Term
  | lam : Var → Term → Term
  deriving Repr

def FV : Term → Set Var
  | .var x => {x}
  | .app t₁ t₂ => FV t₁ ∪ FV t₂
  | .lam x t => FV t \ {x}

def subst : Term → Var → Term → Term
  | .var y, x, u => if y = x then u else .var y
  | .app t₁ t₂, x, u => .app (subst t₁ x u) (subst t₂ x u)
  | .lam y t, x, u => if y = x then .lam y t else .lam y (subst t x u)

notation t "[" x " := " u "]" => subst t x u

def FreshBinders : Term → Set Var → Prop
  | .var _, _ => True
  | .app t₁ t₂, S => FreshBinders t₁ S ∧ FreshBinders t₂ S
  | .lam z t, S => z ∉ S ∧ FreshBinders t S

theorem subst_of_not_FV {t : Term} {x : Var} {u : Term} (h : x ∉ FV t) : t[x := u] = t := by
  induction t generalizing x u with
  | var y =>
    simp only [FV, subst] at h ⊢
    by_cases hxy : y = x
    · subst hxy
      simp only [Set.mem_singleton_iff] at h
      contradiction
    · simp only [hxy]
  | app t₁ t₂ ih₁ ih₂ =>
    simp only [FV, subst] at h ⊢
    have h₁ : x ∉ FV t₁ := fun hx => h (Set.mem_union_left _ hx)
    have h₂ : x ∉ FV t₂ := fun hx => h (Set.mem_union_right _ hx)
    simp only [ih₁ h₁, ih₂ h₂]
  | lam y t ih =>
    simp only [FV, subst] at h ⊢
    by_cases hxy : y = x
    · subst hxy
      simp only
    · have h' : x ∉ FV t := by
        intro hx
        have := h hx
        simp only [Set.mem_sdiff, Set.mem_singleton_iff] at this
        tauto
      simp only [hxy, ih h']

theorem FV_subst_subset {u v : Term} {y : Var} :
    FV (u[y := v]) ⊆ (FV u \ {y}) ∪ FV v := by
  induction u generalizing y v with
  | var z =>
    simp only [FV, subst]
    by_cases hzy : z = y
    · subst hzy
      intro x hx
      simp
      exact Or.inr hx
    · intro x hx
      simp [hzy]
      exact Or.inl ⟨hx, hzy⟩
  | app t₁ t₂ ih₁ ih₂ =>
    simp only [FV, subst]
    intro x hx
    simp at hx ⊢
    cases hx with
    | inl h =>
      have := ih₁ h
      simp at this
      cases this with
      | inl h' => exact Or.inl ⟨Or.inl h'.1, h'.2⟩
      | inr h' => exact Or.inr h'
    | inr h =>
      have := ih₂ h
      simp at this
      cases this with
      | inl h' => exact Or.inl ⟨Or.inr h'.1, h'.2⟩
      | inr h' => exact Or.inr h'
  | lam z t ih =>
    simp only [FV, subst]
    by_cases hzy : z = y
    · subst hzy
      intro x hx
      simp at hx ⊢
      exact Or.inl hx
    · intro x hx
      simp [hzy] at hx ⊢
      have := ih hx.1
      simp at this
      cases this with
      | inl h => exact Or.inl ⟨h.1, hx.2, h.2⟩
      | inr h => exact Or.inr h

theorem enonce (x y : Var) (u v : Term) (t : Term)
    (hxy : x ≠ y) (hxv : x ∉ FV v)
    (hfresh : FreshBinders t ({x, y} ∪ FV u ∪ FV v)) :
    t[x := u][y := v] = t[y := v][x := u[y := v]] := by
  induction t generalizing x y u v with
  | var z =>
    simp only [FreshBinders] at hfresh
    by_cases hzx : z = x
    · subst hzx
      simp [subst]
    · by_cases hzy : z = y
      · subst hzy
        simp [subst]
        rw [subst_of_not_FV hxv]
      · simp [subst, hzx, hzy]
  | app t₁ t₂ ih₁ ih₂ =>
    simp only [subst, FreshBinders] at hfresh ⊢
    rw [ih₁ x y u v hxy hxv hfresh.1, ih₂ x y u v hxy hxv hfresh.2]
  | lam z t ih =>
    simp only [subst, FreshBinders] at hfresh ⊢
    have hz_not_x : z ≠ x := by
      intro h; subst h
      simp only [Set.mem_union, Set.mem_insert_iff, Set.mem_singleton_iff] at hfresh
      tauto
    have hz_not_y : z ≠ y := by
      intro h; subst h
      simp only [Set.mem_union, Set.mem_insert_iff, Set.mem_singleton_iff] at hfresh
      tauto
    have h₁ : (if z = x then Term.lam z t else Term.lam z (subst t x u)) = Term.lam z (subst t x u) := by
      simp [hz_not_x]
    have h₂ : (if z = y then Term.lam z t else Term.lam z (subst t y v)) = Term.lam z (subst t y v) := by
      simp [hz_not_y]
    rw [h₁, h₂]
    have h₃ : subst (Term.lam z (subst t x u)) y v = Term.lam z (subst (subst t x u) y v) := by
      simp [subst, hz_not_y]
    have h₄ : subst (Term.lam z (subst t y v)) x (subst u y v) = Term.lam z (subst (subst t y v) x (subst u y v)) := by
      simp [subst, hz_not_x]
    rw [h₃, h₄]
    congr 1
    exact ih x y u v hxy hxv hfresh.2