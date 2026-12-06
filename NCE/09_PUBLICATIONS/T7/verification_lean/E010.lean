import Mathlib

variable {X : Type*} [Fintype X] [Nonempty X] [DecidableEq X]
variable {α : Type*} [DecidableEq α]

/-- Probabilité uniforme d'un prédicat sur un type fini (définie via l'inverse multiplicatif pour éviter les lemmes de division) -/
noncomputable def Pr (p : X → Prop) [DecidablePred p] : ℝ :=
  (Finset.univ.filter p).card * (Fintype.card X : ℝ)⁻¹

/-- Monotonie : si p implique q, alors Pr p ≤ Pr q -/
lemma Pr_mono {p q : X → Prop} [DecidablePred p] [DecidablePred q]
    (h : ∀ x, p x → q x) : Pr p ≤ Pr q := by
  unfold Pr
  have hcard : (Finset.univ.filter p).card ≤ (Finset.univ.filter q).card := by
    apply Finset.card_le_card
    intro x hx
    have hp : p x := by simpa [Finset.mem_filter] using hx
    have hq : q x := h x hp
    simpa [Finset.mem_filter, hq]
  have hcast : ((Finset.univ.filter p).card : ℝ) ≤ ((Finset.univ.filter q).card : ℝ) := by
    exact_mod_cast hcard
  have hinv : 0 ≤ (↑(Fintype.card X) : ℝ)⁻¹ := by positivity
  exact mul_le_mul_of_nonneg_right hcast hinv

/-- Sous-additivité : Pr (p ∨ q) ≤ Pr p + Pr q -/
lemma Pr_union_le (p q : X → Prop) [DecidablePred p] [DecidablePred q] :
    Pr (fun x => p x ∨ q x) ≤ Pr p + Pr q := by
  unfold Pr
  have hcard : (Finset.univ.filter (fun x => p x ∨ q x)).card ≤
      (Finset.univ.filter p).card + (Finset.univ.filter q).card := by
    have hsub : Finset.univ.filter (fun x => p x ∨ q x) ⊆
        (Finset.univ.filter p) ∪ (Finset.univ.filter q) := by
      intro x hx
      have hpq : p x ∨ q x := by simpa [Finset.mem_filter] using hx
      cases hpq with
      | inl hp =>
        left
        simpa [Finset.mem_filter, hp]
      | inr hq =>
        right
        simpa [Finset.mem_filter, hq]
    have h1 := Finset.card_le_card hsub
    have h2 := Finset.card_union_le (s := Finset.univ.filter p) (t := Finset.univ.filter q)
    linarith
  have hcast : ((Finset.univ.filter (fun x => p x ∨ q x)).card : ℝ) ≤
      (((Finset.univ.filter p).card + (Finset.univ.filter q).card) : ℝ) := by
    exact_mod_cast hcard
  have hinv : 0 ≤ (↑(Fintype.card X) : ℝ)⁻¹ := by positivity
  have hmain : ((Finset.univ.filter (fun x => p x ∨ q x)).card : ℝ) * (↑(Fintype.card X))⁻¹ ≤
      (((Finset.univ.filter p).card + (Finset.univ.filter q).card) : ℝ) * (↑(Fintype.card X))⁻¹ := by
    exact mul_le_mul_of_nonneg_right hcast hinv
  have hrhs : (((Finset.univ.filter p).card + (Finset.univ.filter q).card) : ℝ) * (↑(Fintype.card X))⁻¹ =
      ((Finset.univ.filter p).card : ℝ) * (↑(Fintype.card X))⁻¹ + ((Finset.univ.filter q).card : ℝ) * (↑(Fintype.card X))⁻¹ := by
    rw [Nat.cast_add, add_mul]
  rw [hrhs] at hmain
  exact hmain

theorem enonce (a : X → α) (T₁ T₂ : (X → α) → (X → α))
    (ε₁ ε₂ : ℝ)
    (h1 : Pr (fun x => T₁ a x ≠ a x) ≤ ε₁)
    (h2 : ∀ b : X → α, Pr (fun x => T₂ b x ≠ b x) ≤ ε₂) :
    Pr (fun x => T₂ (T₁ a) x ≠ a x) ≤ ε₁ + ε₂ := by
  let E₁ := fun x => T₁ a x ≠ a x
  let E₂ := fun x => T₂ (T₁ a) x ≠ T₁ a x
  -- L'ensemble des entrées mal traitées par la composition est contenu dans E₁ ∪ E₂
  have hsub : ∀ x, (T₂ (T₁ a) x ≠ a x) → (E₁ x ∨ E₂ x) := by
    intro x h
    by_cases h1x : T₁ a x = a x
    swap
    · left
      exact h1x
    by_cases h2x : T₂ (T₁ a) x = T₁ a x
    swap
    · right
      exact h2x
    -- Si les deux égalités tiennent, alors T₂(T₁(a))(x) = a(x), contradiction avec h
    rw [h2x, h1x] at h
    exfalso
    exact h rfl
  -- Monotonie : l'erreur de la composition est bornée par Pr(E₁ ∨ E₂)
  have hmono : Pr (fun x => T₂ (T₁ a) x ≠ a x) ≤ Pr (fun x => E₁ x ∨ E₂ x) := by
    apply Pr_mono
    intro x hx
    exact hsub x hx
  -- Sous-additivité : Pr(E₁ ∨ E₂) ≤ Pr(E₁) + Pr(E₂)
  have hunion : Pr (fun x => E₁ x ∨ E₂ x) ≤ Pr E₁ + Pr E₂ := by
    apply Pr_union_le
  -- Instanciation de l'hypothèse universelle sur T₂ avec b = T₁(a)
  have h2_spec := h2 (T₁ a)
  -- Chaîne d'inégalités
  calc
    Pr (fun x => T₂ (T₁ a) x ≠ a x) ≤ Pr (fun x => E₁ x ∨ E₂ x) := hmono
    _ ≤ Pr E₁ + Pr E₂ := hunion
    _ = Pr (fun x => T₁ a x ≠ a x) + Pr (fun x => T₂ (T₁ a) x ≠ T₁ a x) := by rfl
    _ ≤ ε₁ + ε₂ := by
      apply add_le_add
      · exact h1
      · exact h2_spec