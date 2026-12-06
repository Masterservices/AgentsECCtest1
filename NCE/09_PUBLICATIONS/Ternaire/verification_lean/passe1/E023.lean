import Mathlib

/-- Les trois valeurs de vérité de la logique de Łukasiewicz à 3 valeurs (Ł3). -/
inductive TriVal : Type
  | F : TriVal  -- Faux (0)
  | I : TriVal  -- Indéterminé (1/2)
  | T : TriVal  -- Vrai (1)
  deriving DecidableEq

namespace TriVal

/-- Négation de Łukasiewicz : ¬x = 1 - x -/
def neg : TriVal → TriVal
  | F => T
  | I => I
  | T => F

/-- Conjonction de Łukasiewicz : x ∧ y = min(x, y) -/
def conj : TriVal → TriVal → TriVal
  | T, T => T | T, I => I | T, F => F
  | I, T => I | I, I => I | I, F => F
  | F, T => F | F, I => F | F, F => F

/-- Disjonction de Łukasiewicz : x ∨ y = max(x, y) -/
def disj : TriVal → TriVal → TriVal
  | T, T => T | T, I => T | T, F => T
  | I, T => T | I, I => I | I, F => I
  | F, T => T | F, I => I | F, F => F

/-- Implication de Łukasiewicz : x →_L y = min(1, 1 - x + y) -/
def impl : TriVal → TriVal → TriVal
  | T, T => T | T, I => I | T, F => F
  | I, T => T | I, I => T | I, F => I
  | F, T => T | F, I => T | F, F => T

end TriVal

/-- Formules propositionnelles dans le langage {¬, ∧, ∨, →_L}. -/
inductive Formula : Type
  | var : Nat → Formula
  | neg : Formula → Formula
  | conj : Formula → Formula → Formula
  | disj : Formula → Formula → Formula
  | impl : Formula → Formula → Formula

/-- Valuation pour Ł3 : assigne une valeur de vérité à chaque variable propositionnelle. -/
def L3Valuation : Type := Nat → TriVal

/-- Évaluation d'une formule selon la sémantique de Ł3. -/
def evalL3 : Formula → L3Valuation → TriVal
  | Formula.var n, v => v n
  | Formula.neg φ, v => TriVal.neg (evalL3 φ v)
  | Formula.conj φ ψ, v => TriVal.conj (evalL3 φ v) (evalL3 ψ v)
  | Formula.disj φ ψ, v => TriVal.disj (evalL3 φ v) (evalL3 ψ v)
  | Formula.impl φ ψ, v => TriVal.impl (evalL3 φ v) (evalL3 ψ v)

/-- Une valuation est classique si elle ne prend que les valeurs F et T. -/
def isClassical : L3Valuation → Prop := fun v => ∀ n, v n = TriVal.F ∨ v n = TriVal.T

/-- Tautologie de Ł3 : formule évaluée à T pour toute valuation. -/
def IsL3Tautology (φ : Formula) : Prop := ∀ v : L3Valuation, evalL3 φ v = TriVal.T

/-- Tautologie classique : formule évaluée à T pour toute valuation classique. -/
def IsClassicalTautology (φ : Formula) : Prop :=
  ∀ v : L3Valuation, isClassical v → evalL3 φ v = TriVal.T

/-- Lemme : sur une valuation classique, l'évaluation ne produit jamais I.
    Formalise le fait que les tables de Ł3 restreintes à {F,T} coïncident
    avec les tables booléennes. -/
lemma eval_classical_bool (φ : Formula) (v : L3Valuation) (hv : isClassical v) :
    evalL3 φ v = TriVal.F ∨ evalL3 φ v = TriVal.T := by
  induction φ with
  | var n => exact hv n
  | neg φ ih =>
    rcases ih with h | h
    · right; dsimp [evalL3]; rw [h]; rfl
    · left; dsimp [evalL3]; rw [h]; rfl
  | conj φ ψ ihφ ihψ =>
    rcases ihφ with hφ | hφ <;> rcases ihψ with hψ | hψ
    · left; dsimp [evalL3]; rw [hφ, hψ]; rfl
    · left; dsimp [evalL3]; rw [hφ, hψ]; rfl
    · left; dsimp [evalL3]; rw [hφ, hψ]; rfl
    · right; dsimp [evalL3]; rw [hφ, hψ]; rfl
  | disj φ ψ ihφ ihψ =>
    rcases ihφ with hφ | hφ <;> rcases ihψ with hψ | hψ
    · left; dsimp [evalL3]; rw [hφ, hψ]; rfl
    · right; dsimp [evalL3]; rw [hφ, hψ]; rfl
    · right; dsimp [evalL3]; rw [hφ, hψ]; rfl
    · right; dsimp [evalL3]; rw [hφ, hψ]; rfl
  | impl φ ψ ihφ ihψ =>
    rcases ihφ with hφ | hφ <;> rcases ihψ with hψ | hψ
    · right; dsimp [evalL3]; rw [hφ, hψ]; rfl
    · right; dsimp [evalL3]; rw [hφ, hψ]; rfl
    · left; dsimp [evalL3]; rw [hφ, hψ]; rfl
    · right; dsimp [evalL3]; rw [hφ, hψ]; rfl

/-- Proposition 3.6 : Toute tautologie de Łukasiewicz est une tautologie classique,
    et la réciproque est fausse. -/
theorem enonce :
    (∀ φ : Formula, IsL3Tautology φ → IsClassicalTautology φ) ∧
    (∃ φ : Formula, IsClassicalTautology φ ∧ ¬ IsL3Tautology φ) := by
  constructor
  · -- Inclusion : toute tautologie Ł3 est une tautologie classique.
    intro φ hφ v hv
    exact hφ v
  · -- Inclusion stricte : le tiers exclu est classique mais échoue en I.
    let em : Formula := Formula.disj (Formula.var 0) (Formula.neg (Formula.var 0))
    use em
    constructor
    · -- em est une tautologie classique
      intro v hv
      dsimp [em, evalL3]
      rcases hv 0 with h0 | h0
      · rw [h0]; rw [h0]; rfl  -- disj F (neg F) = disj F T = T
      · rw [h0]; rw [h0]; rfl  -- disj T (neg T) = disj T F = T
    · -- em n'est pas une tautologie Ł3 (la valuation constante I donne I ≠ T)
      intro h
      let v : L3Valuation := fun _ => TriVal.I
      have hI : evalL3 em v = TriVal.T := h v
      dsimp [em, evalL3, v] at hI
      -- evalL3 em v = disj I (neg I) = disj I I = I
      have hne : TriVal.I ≠ TriVal.T := by decide
      exact hne hI