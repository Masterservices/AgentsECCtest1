import Mathlib

/-- Les trois valeurs de vérité du calcul ternaire équilibré. -/
inductive V : Type
  | F : V
  | I : V
  | T : V
  deriving DecidableEq, Repr

namespace V

/-- Négation : F ↔ T, I fixé. -/
def not : V → V
  | F => T
  | I => I
  | T => F

/-- Minimum pour l'ordre de vérité F < I < T. -/
def min : V → V → V
  | F, _ => F
  | _, F => F
  | I, _ => I
  | _, I => I
  | T, T => T

/-- Maximum pour l'ordre de vérité F < I < T. -/
def max : V → V → V
  | T, _ => T
  | _, T => T
  | I, _ => I
  | _, I => I
  | F, F => F

lemma not_FFT {v : V} (h : v = V.F ∨ v = V.T) :
    V.not v = V.F ∨ V.not v = V.T := by
  rcases h with rfl | rfl <;> simp [V.not]

lemma min_FFT {a b : V} (ha : a = V.F ∨ a = V.T) (hb : b = V.F ∨ b = V.T) :
    V.min a b = V.F ∨ V.min a b = V.T := by
  rcases ha with rfl | rfl <;> rcases hb with rfl | rfl <;> simp [V.min]

lemma max_FFT {a b : V} (ha : a = V.F ∨ a = V.T) (hb : b = V.F ∨ b = V.T) :
    V.max a b = V.F ∨ V.max a b = V.T := by
  rcases ha with rfl | rfl <;> rcases hb with rfl | rfl <;> simp [V.max]

end V

/-- Syntaxe abstraite des termes unaires construits sur {¬, min, max}. -/
inductive Term : Type
  | var : Term
  | neg : Term → Term
  | min : Term → Term → Term
  | max : Term → Term → Term

/-- Évaluation d'un terme en une valeur de V. -/
def Term.eval : Term → V → V
  | var,     x => x
  | neg t,   x => V.not (t.eval x)
  | min s t, x => V.min (s.eval x) (t.eval x)
  | max s t, x => V.max (s.eval x) (t.eval x)

/-- Une fonction unaire est définissable par {¬, min, max} s'il existe un terme
    qui l'engendre. -/
def Definissable (f : V → V) : Prop :=
  ∃ t : Term, ∀ x, f x = t.eval x

/-- Les quatre fonctions candidates (d'après le tableau du livre). -/
def f_id      : V → V := fun x => x
def f_not     : V → V := V.not
def f_min_not : V → V := fun x => V.min x (V.not x)
def f_max_not : V → V := fun x => V.max x (V.not x)

/-- **Invariants d'évaluation.** Tout terme évalue I sur I, et reste dans {F,T}
    sur F et T. C'est exactement les points (a) et (b) de la preuve du livre. -/
lemma eval_invariants (t : Term) :
    t.eval V.I = V.I
    ∧ (t.eval V.F = V.F ∨ t.eval V.F = V.T)
    ∧ (t.eval V.T = V.F ∨ t.eval V.T = V.T) := by
  induction t with
  | var =>
    exact ⟨rfl, Or.inl rfl, Or.inr rfl⟩
  | neg t ih =>
    obtain ⟨hI, hF, hT⟩ := ih
    refine ⟨?_, ?_, ?_⟩
    · rw [Term.eval, hI]; rfl
    · rw [Term.eval]; exact V.not_FFT hF
    · rw [Term.eval]; exact V.not_FFT hT
  | min t₁ t₂ ih₁ ih₂ =>
    obtain ⟨hI₁, hF₁, hT₁⟩ := ih₁
    obtain ⟨hI₂, hF₂, hT₂⟩ := ih₂
    refine ⟨?_, ?_, ?_⟩
    · rw [Term.eval, hI₁, hI₂]; rfl
    · rw [Term.eval]; exact V.min_FFT hF₁ hF₂
    · rw [Term.eval]; exact V.min_FFT hT₁ hT₂
  | max t₁ t₂ ih₁ ih₂ =>
    obtain ⟨hI₁, hF₁, hT₁⟩ := ih₁
    obtain ⟨hI₂, hF₂, hT₂⟩ := ih₂
    refine ⟨?_, ?_, ?_⟩
    · rw [Term.eval, hI₁, hI₂]; rfl
    · rw [Term.eval]; exact V.max_FFT hF₁ hF₂
    · rw [Term.eval]; exact V.max_FFT hT₁ hT₂

/-- **Théorème 3.3.** Les fonctions unaires définissables par {¬, min, max}
    sont exactement les quatre : id, ¬, (x ∧ ¬x) = min x (¬x),
    (x ∨ ¬x) = max x (¬x). -/
theorem enonce :
    {f : V → V | Definissable f} = {f_id, f_not, f_min_not, f_max_not} := by
  apply Set.eq_of_subset_of_subset
  · -- ⊆ : toute fonction définissable est l'une des quatre.
    intro f hf
    have hd : Definissable f := hf
    obtain ⟨t, ht⟩ := hd
    obtain ⟨hI, hF, hT⟩ := eval_invariants t
    have hfI : f V.I = V.I := by
      rw [ht]
      exact hI
    have hfF : f V.F = V.F ∨ f V.F = V.T := by
      rw [ht]
      exact hF
    have hfT : f V.T = V.F ∨ f V.T = V.T := by
      rw [ht]
      exact hT
    rcases hfF with hfF | hfF <;> rcases hfT with hfT | hfT
    · -- (F, I, F) = f_min_not = x ∧ ¬x
      refine Set.mem_insert_iff.mpr (Or.inr ?_)
      refine Set.mem_insert_iff.mpr (Or.inr ?_)
      refine Set.mem_singleton_iff.mpr ?_
      apply funext
      intro x
      cases x with
      | F => rw [hfF]; rfl
      | I => rw [hfI]; rfl
      | T => rw [hfT]; rfl
    · -- (F, I, T) = f_id
      refine Set.mem_insert_iff.mpr (Or.inl ?_)
      apply funext
      intro x
      cases x with
      | F => rw [hfF]; rfl
      | I => rw [hfI]; rfl
      | T => rw [hfT]; rfl
    · -- (T, I, F) = f_not = ¬
      refine Set.mem_insert_iff.mpr (Or.inr ?_)
      refine Set.mem_insert_iff.mpr (Or.inl ?_)
      apply funext
      intro x
      cases x with
      | F => rw [hfF]; rfl
      | I => rw [hfI]; rfl
      | T => rw [hfT]; rfl
    · -- (T, I, T) = f_max_not = x ∨ ¬x
      refine Set.mem_insert_iff.mpr (Or.inr ?_)
      refine Set.mem_insert_iff.mpr (Or.inr ?_)
      refine Set.mem_singleton_iff.mpr ?_
      apply funext
      intro x
      cases x with
      | F => rw [hfF]; rfl
      | I => rw [hfI]; rfl
      | T => rw [hfT]; rfl
  · -- ⊇ : chacune des quatre fonctions est effectivement définissable.
    intro f hf
    simp only [Set.mem_insert_iff, Set.mem_singleton_iff] at hf
    have hd : Definissable f := by
      rcases hf with rfl | rfl | rfl | rfl
      · exact ⟨Term.var, fun _ => rfl⟩
      · exact ⟨Term.neg Term.var, fun _ => rfl⟩
      · exact ⟨Term.min Term.var (Term.neg Term.var), fun _ => rfl⟩
      · exact ⟨Term.max Term.var (Term.neg Term.var), fun _ => rfl⟩
    exact hd