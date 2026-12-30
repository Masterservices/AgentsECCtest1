import Mathlib

/-- Type des valeurs ternaires équilibrées -/
inductive Ternaire where
  | T : Ternaire
  | Zero : Ternaire
  | One : Ternaire
  deriving DecidableEq

namespace Ternaire

/-- Négation ternaire -/
def neg : Ternaire → Ternaire
  | T => One
  | Zero => Zero
  | One => T

/-- Minimum ternaire (ordre T < Zero < One) -/
def min : Ternaire → Ternaire → Ternaire
  | T, _ => T
  | _, T => T
  | Zero, Zero => Zero
  | Zero, One => Zero
  | One, Zero => Zero
  | One, One => One

/-- Maximum ternaire (ordre T < Zero < One) -/
def max : Ternaire → Ternaire → Ternaire
  | T, T => T
  | T, Zero => Zero
  | T, One => One
  | Zero, T => Zero
  | Zero, Zero => Zero
  | Zero, One => One
  | One, _ => One

/-- Lemme de stabilité de {Zero} -/
lemma stable_zero :
  neg Zero = Zero ∧
  min Zero Zero = Zero ∧
  max Zero Zero = Zero := by
  refine ⟨rfl, rfl, rfl⟩

/-- Lemme de stabilité de {T, One} -/
lemma stable_T_One :
  (neg T = One ∧ neg One = T) ∧
  (min T One = T ∧ min One T = T ∧ min T T = T ∧ min One One = One) ∧
  (max T One = One ∧ max One T = One ∧ max T T = T ∧ max One One = One) := by
  refine ⟨⟨rfl, rfl⟩, ⟨rfl, rfl, rfl, rfl⟩, ⟨rfl, rfl, rfl, rfl⟩⟩

/-- Circuit ternaire (expression construite avec les opérations) -/
inductive Circuit (n : Nat) where
  | Var : Fin n → Circuit n
  | Neg : Circuit n → Circuit n
  | Min : Circuit n → Circuit n → Circuit n
  | Max : Circuit n → Circuit n → Circuit n

/-- Évaluation d'un circuit -/
def eval {n : Nat} (c : Circuit n) (env : Fin n → Ternaire) : Ternaire :=
  match c with
  | Circuit.Var i => env i
  | Circuit.Neg c => neg (eval c env)
  | Circuit.Min c₁ c₂ => min (eval c₁ env) (eval c₂ env)
  | Circuit.Max c₁ c₂ => max (eval c₁ env) (eval c₂ env)

/-- Prédicat : toutes les variables sont dans un ensemble -/
def allIn {n : Nat} (s : Set Ternaire) (env : Fin n → Ternaire) : Prop :=
  ∀ i, env i ∈ s

/-- Théorème principal : stabilité par circuit -/
theorem enonce {n : Nat} (c : Circuit n) :
  (eval c (fun _ => Zero) = Zero) ∧
  (∀ env, allIn {T, One} env → eval c env ∈ ({T, One} : Set Ternaire)) := by
  induction c with
  | Var i =>
    constructor
    · rfl
    · intro env h
      exact h i
  | Neg c ih =>
    constructor
    · simp only [eval, ih.1, neg]
    · intro env h
      have h_eval := ih.2 env h
      simp only [eval, Set.mem_insert_iff, Set.mem_singleton_iff] at h_eval ⊢
      cases h_eval with
      | inl hT =>
        simp only [hT, neg]
        exact Or.inr rfl
      | inr hOne =>
        simp only [hOne, neg]
        exact Or.inl rfl
  | Min c₁ c₂ ih₁ ih₂ =>
    constructor
    · simp only [eval, ih₁.1, ih₂.1, min]
    · intro env h
      have h₁ := ih₁.2 env h
      have h₂ := ih₂.2 env h
      simp only [eval, Set.mem_insert_iff, Set.mem_singleton_iff] at h₁ h₂ ⊢
      rcases h₁ with (rfl | rfl) <;> rcases h₂ with (rfl | rfl) <;>
        simp [min]
  | Max c₁ c₂ ih₁ ih₂ =>
    constructor
    · simp only [eval, ih₁.1, ih₂.1, max]
    · intro env h
      have h₁ := ih₁.2 env h
      have h₂ := ih₂.2 env h
      simp only [eval, Set.mem_insert_iff, Set.mem_singleton_iff] at h₁ h₂ ⊢
      rcases h₁ with (rfl | rfl) <;> rcases h₂ with (rfl | rfl) <;>
        simp [max]

end Ternaire