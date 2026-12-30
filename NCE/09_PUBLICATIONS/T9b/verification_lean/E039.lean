import Mathlib

/-- Un littéral propositionnel : soit une variable positive, soit sa négation. -/
inductive Literal (Var : Type) where
  | pos : Var → Literal Var
  | neg : Var → Literal Var
  deriving DecidableEq

variable {Var : Type} [DecidableEq Var]

/-- Satisfaction d'un littéral par une assignation de vérité. -/
def sat_lit (I : Var → Bool) : Literal Var → Prop
  | .pos x => I x = true
  | .neg x => I x = false

/-- Satisfaction d'une clause (disjonction de littéraux) : au moins un littéral est vrai. -/
def sat_clause (I : Var → Bool) (C : Finset (Literal Var)) : Prop :=
  ∃ l ∈ C, sat_lit I l

/-- **Théorème (Correction de la résolution).**
Si les prémisses `C₁ = A ∨ x` et `C₂ = B ∨ ¬x` sont satisfaites par une assignation `I`,
alors la résolvante `C = A ∨ B` est satisfaite par `I`.

Ici, `A` est modélisé par `C₁.erase (pos x)` et `B` par `C₂.erase (neg x)`,
et la résolvante par leur union. -/
theorem enonce (x : Var) (C₁ C₂ : Finset (Literal Var))
    (hx₁ : Literal.pos x ∈ C₁) (hx₂ : Literal.neg x ∈ C₂)
    (I : Var → Bool)
    (h₁ : sat_clause I C₁) (h₂ : sat_clause I C₂) :
    sat_clause I ((C₁.erase (Literal.pos x)) ∪ (C₂.erase (Literal.neg x))) := by
  -- On raisonne par cas sur la valeur de vérité de x sous I
  by_cases hx : I x = true
  · -- Cas 1 : I(x) = 1. Puisque I ⊨ C₂ = B ∨ ¬x et que ¬x est faux,
    -- I doit satisfaire au moins un littéral de B.
    obtain ⟨l, hlC₂, hlsat⟩ := h₂
    by_cases hl : l = Literal.neg x
    · -- Le littéral témoin est ¬x : impossible car I(x) = true
      subst hl
      simp only [sat_lit] at hlsat
      -- hlsat : I x = false, mais hx : I x = true
      rw [hx] at hlsat
      contradiction
    · -- Le littéral témoin est dans B = C₂ \ {¬x}
      refine ⟨l, ?_, hlsat⟩
      rw [Finset.mem_union]
      right
      rw [Finset.mem_erase]
      exact ⟨hl, hlC₂⟩
  · -- Cas 2 : I(x) = 0. Puisque I ⊨ C₁ = A ∨ x et que x est faux,
    -- I doit satisfaire au moins un littéral de A.
    obtain ⟨l, hlC₁, hlsat⟩ := h₁
    by_cases hl : l = Literal.pos x
    · -- Le littéral témoin est x : impossible car I(x) = false
      subst hl
      simp only [sat_lit] at hlsat
      -- hlsat : I x = true, mais hx : I x ≠ true
      exfalso
      exact hx hlsat
    · -- Le littéral témoin est dans A = C₁ \ {x}
      refine ⟨l, ?_, hlsat⟩
      rw [Finset.mem_union]
      left
      rw [Finset.mem_erase]
      exact ⟨hl, hlC₁⟩