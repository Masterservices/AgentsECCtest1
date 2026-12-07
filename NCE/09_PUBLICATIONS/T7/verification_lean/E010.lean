import Mathlib

variable {X : Type*} [Fintype X] [Nonempty X] [DecidableEq X]
variable {α : Type*} [DecidableEq α]

/-- Probabilité uniforme d'un prédicat sur un type fini. -/
noncomputable def Pr (p : X → Prop) [DecidablePred p] : ℝ :=
  (Finset.univ.filter p).card * (Fintype.card X : ℝ)⁻¹

/-- Monotonie : si p implique q, alors Pr p ≤ Pr q. -/
lemma Pr_mono {p q : X → Prop} [DecidablePred p] [DecidablePred q]
    (h : ∀ x, p x → q x) : Pr p ≤ Pr q := by
  unfold Pr
  have hcard : (Finset.univ.filter p).card ≤ (Finset.univ.filter q).card :=
    Finset.card_le_card fun x hx =>
      have hp : p x := (Finset.mem_filter.mp hx).2
      (Finset.mem_filter.mpr ⟨Finset.mem_univ x, h x hp⟩)
  have hcast : ((Finset.univ.filter p).card : ℝ) ≤ ((Finset.univ.filter q).card : ℝ) := by
    exact_mod_cast hcard
  have hinv : 0 ≤ (↑(Fintype.card X) : ℝ)⁻¹ := by positivity
  exact mul_le_mul_of_nonneg_right hcast hinv

/-- Sous-additivité : Pr (p ∨ q) ≤ Pr p + Pr q. -/
lemma Pr_union_le (p q : X → Prop) [DecidablePred p] [DecidablePred q] :
    Pr (fun x => p x ∨ q x) ≤ Pr p + Pr q := by
  unfold Pr
  have hcard : (Finset.univ.filter (fun x => p x ∨ q x)).card ≤
      (Finset.univ.filter p).card + (Finset.univ.filter q).card := by
    have hsub : Finset.univ.filter (fun x => p x ∨ q x) ⊆
        (Finset.univ.filter p) ∪ (Finset.univ.filter q) := by
      intro x hx
      simp only [Finset.mem_filter, Finset.mem_univ, true_and] at hx
      simp only [Finset.mem_union, Finset.mem_filter, Finset.mem_univ, true_and]
      exact hx
    exact le_trans (Finset.card_le_card hsub) (Finset.card_union_le (s := Finset.univ.filter p) (t := Finset.univ.filter q))
  have hcast : ((Finset.univ.filter (fun x => p x ∨ q x)).card : ℝ) ≤
      (((Finset.univ.filter p).card + (Finset.univ.filter q).card) : ℝ) := by
    exact_mod_cast hcard
  have hinv : 0 ≤ (↑(Fintype.card X) : ℝ)⁻¹ := by positivity
  have hmain : ((Finset.univ.filter (fun x => p x ∨ q x)).card : ℝ) * (↑(Fintype.card X))⁻¹ ≤
      (((Finset.univ.filter p).card + (Finset.univ.filter q).card) : ℝ) * (↑(Fintype.card X))⁻¹ :=
    mul_le_mul_of_nonneg_right hcast hinv
  have hrhs : (((Finset.univ.filter p).card + (Finset.univ.filter q).card) : ℝ) * (↑(Fintype.card X))⁻¹ =
      (Finset.univ.filter p).card * (↑(Fintype.card X))⁻¹ +
      (Finset.univ.filter q).card * (↑(Fintype.card X))⁻¹ := by ring
  linarith

/-- Proposition 16.2 : accumulation additive sous hypothèse uniforme. -/
theorem enonce
    (a : X → α)
    (T1 T2 : (X → α) → (X → α))
    (ε1 ε2 : ℝ)
    (h1 : Pr (fun x => T1 a x ≠ a x) ≤ ε1)
    (h2 : ∀ b : X → α, Pr (fun x => T2 b x ≠ b x) ≤ ε2) :
    Pr (fun x => T2 (T1 a) x ≠ a x) ≤ ε1 + ε2 := by
  -- Inclusion clé : si T2(T1(a))(x) ≠ a(x), alors soit T2(T1(a))(x) ≠ T1(a)(x), soit T1(a)(x) ≠ a(x)
  have hincl : ∀ x, T2 (T1 a) x ≠ a x → T2 (T1 a) x ≠ T1 a x ∨ T1 a x ≠ a x := by
    intro x h
    by_cases h' : T2 (T1 a) x = T1 a x
    · right
      intro h''
      exact h (h' ▸ h'')
    · left
      exact h'
  have hsub : Pr (fun x => T2 (T1 a) x ≠ a x) ≤
      Pr (fun x => T2 (T1 a) x ≠ T1 a x ∨ T1 a x ≠ a x) :=
    Pr_mono hincl
  have hunion := Pr_union_le (fun x => T2 (T1 a) x ≠ T1 a x) (fun x => T1 a x ≠ a x)
  have h2' := h2 (T1 a)
  linarith [hsub, hunion, h1, h2']