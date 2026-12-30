import Mathlib

namespace SAT

/-- Un littéral est soit une variable positive, soit sa négation. -/
inductive Literal (α : Type*)
  | pos : α → Literal α
  | neg : α → Literal α
  deriving DecidableEq

/-- Une clause est un ensemble fini de littéraux (interprété comme leur disjonction). -/
abbrev Clause (α : Type*) := Finset (Literal α)

/-- Une formule est un ensemble fini de clauses (interprété comme leur conjonction). -/
abbrev Formula (α : Type*) := Finset (Clause α)

/-- Une valuation assigne un booléen à chaque variable. -/
def Valuation (α : Type*) := α → Bool

/-- Évaluation d'un littéral par une valuation. -/
def Literal.eval (v : Valuation α) : Literal α → Bool
  | .pos x => v x
  | .neg x => !v x

@[simp] lemma Literal.eval_pos (v : Valuation α) (x : α) : eval v (.pos x) = v x := rfl

@[simp] lemma Literal.eval_neg (v : Valuation α) (x : α) : eval v (.neg x) = !v x := rfl

/-- Une clause est satisfaite si au moins un de ses littéraux est vrai. -/
def Clause.eval (v : Valuation α) (c : Clause α) : Prop :=
  ∃ l ∈ c, Literal.eval v l = true

/-- Une formule est satisfaite si toutes ses clauses sont satisfaites. -/
def Formula.eval (v : Valuation α) (F : Formula α) : Prop :=
  ∀ C ∈ F, Clause.eval v C

/-- F ⊨ C : toute valuation qui satisfait F satisfait aussi C. -/
def models (F : Formula α) (C : Clause α) : Prop :=
  ∀ v : Valuation α, Formula.eval v F → Clause.eval v C

variable {α : Type*} [DecidableEq α]

/-- La résolvante de C₁ et C₂ sur la variable pivot x :
    (C₁ \ {pos x}) ∪ (C₂ \ {neg x}). -/
def resolvent (C₁ C₂ : Clause α) (x : α) : Clause α :=
  C₁.erase (.pos x) ∪ C₂.erase (.neg x)

/-- **Théorème 1 (Correction de la résolution)** :
Si F ⊨ C₁ et F ⊨ C₂, alors F ⊨ C, où C est la résolvante de C₁ et C₂ sur x. -/
theorem enonce (F : Formula α) (C₁ C₂ : Clause α) (x : α)
    (hpos : .pos x ∈ C₁)
    (hneg : .neg x ∈ C₂)
    (hF1 : models F C₁)
    (hF2 : models F C₂) :
    models F (resolvent C₁ C₂ x) := by
  intro v hF
  have hC1 : Clause.eval v C₁ := hF1 v hF
  have hC2 : Clause.eval v C₂ := hF2 v hF
  cases hv : v x with
  | true =>
    -- Cas 1 : v(x) = 1. Alors ¬x est faux, donc le littéral vrai de C₂
    -- doit appartenir à C₂ \ {¬x} ⊆ résolvante.
    obtain ⟨l, hl, hleval⟩ := hC2
    by_cases hl_eq : l = .neg x
    · subst hl_eq
      simp [hv] at hleval
    · refine ⟨l, ?_, hleval⟩
      rw [resolvent, Finset.mem_union]
      exact Or.inr (Finset.mem_erase.mpr ⟨hl_eq, hl⟩)
  | false =>
    -- Cas 2 : v(x) = 0. Alors x est faux, donc le littéral vrai de C₁
    -- doit appartenir à C₁ \ {x} ⊆ résolvante.
    obtain ⟨l, hl, hleval⟩ := hC1
    by_cases hl_eq : l = .pos x
    · subst hl_eq
      simp [hv] at hleval
    · refine ⟨l, ?_, hleval⟩
      rw [resolvent, Finset.mem_union]
      exact Or.inl (Finset.mem_erase.mpr ⟨hl_eq, hl⟩)

end SAT