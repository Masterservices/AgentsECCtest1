import Mathlib

/-!
# Corollaire 3.1 — Bits et Trits, chapitre 3

Énoncé fidèle au livre :
- p →_L p = 1 pour toute valeur : tautologie de Łukasiewicz.
- Cette tautologie (fonction constante 1) n'est pas exprimable dans le langage de Kleene.
- →_K est exprimable chez Łukasiewicz : ¬x ∨ y, où ∨ = (· →_L ·) →_L ·.
- Le max de Kleene est récupéré chez Łukasiewicz : x ∨ y = (x →_L y) →_L y.
-/

/-- Type à trois valeurs : 0, ½, 1 -/
inductive ThreeVal : Type where
  | zero : ThreeVal
  | half : ThreeVal
  | one  : ThreeVal
  deriving DecidableEq

/-- Négation : ¬x = 1 - x -/
def negTV : ThreeVal → ThreeVal
  | .zero => .one
  | .half => .half
  | .one  => .zero

/-- Maximum (∨ de Kleene fort) -/
def maxTV : ThreeVal → ThreeVal → ThreeVal
  | .zero, .zero => .zero
  | .zero, .half => .half
  | .zero, .one  => .one
  | .half, .zero => .half
  | .half, .half => .half
  | .half, .one  => .one
  | .one,  _     => .one

/-- Minimum (∧ de Kleene fort) -/
def minTV : ThreeVal → ThreeVal → ThreeVal
  | .zero, _     => .zero
  | .half, .zero => .zero
  | .half, .half => .half
  | .half, .one  => .half
  | .one,  y     => y

/-- Implication de Łukasiewicz : min(1, 1 - x + y) -/
def implL : ThreeVal → ThreeVal → ThreeVal
  | .zero, _     => .one
  | .half, .zero => .half
  | .half, .half => .one
  | .half, .one  => .one
  | .one,  .zero => .zero
  | .one,  .half => .half
  | .one,  .one  => .one

/-- Implication de Kleene fort : ¬x ∨ y -/
def implK (x y : ThreeVal) : ThreeVal := maxTV (negTV x) y

/-- Formules du langage de Kleene (clone engendré par ¬, ∧, ∨) -/
inductive KleeneForm : Nat → Type where
  | var {n : Nat} : Fin n → KleeneForm n
  | neg {n : Nat} : KleeneForm n → KleeneForm n
  | and {n : Nat} : KleeneForm n → KleeneForm n → KleeneForm n
  | or  {n : Nat} : KleeneForm n → KleeneForm n → KleeneForm n

/-- Sémantique d'une formule de Kleene -/
def evalK : {n : Nat} → KleeneForm n → (Fin n → ThreeVal) → ThreeVal
  | _, .var i,   env => env i
  | _, .neg f,   env => negTV (evalK f env)
  | _, .and f g, env => minTV (evalK f env) (evalK g env)
  | _, .or f g,  env => maxTV (evalK f env) (evalK g env)

/-- Propriété clé : toute formule de Kleene évaluée avec toutes les entrées à ½ donne ½.
    Le clone de Kleene préserve la valeur indéterminée. -/
theorem kleene_preserves_half {n : Nat} (f : KleeneForm n) :
    evalK f (fun _ => ThreeVal.half) = ThreeVal.half := by
  induction f with
  | var i => simp [evalK]
  | neg f ih => simp [evalK, ih, negTV]
  | and f g ih_f ih_g => simp [evalK, ih_f, ih_g, minTV]
  | or f g ih_f ih_g => simp [evalK, ih_f, ih_g, maxTV]

/-- Lemme : le max de Kleene est exprimable chez Łukasiewicz par (x →_L y) →_L y -/
theorem maxTV_eq_implL (x y : ThreeVal) : maxTV x y = implL (implL x y) y := by
  cases x <;> cases y <;> rfl

/-- Corollaire 3.1 (fidèle au livre) -/
theorem enonce :
    -- (1) p →_L p = 1 pour toute valeur : tautologie de Łukasiewicz
    (∀ p : ThreeVal, implL p p = ThreeVal.one) ∧
    -- (2) Cette tautologie n'est pas exprimable dans le langage de Kleene
    (¬ ∃ (n : Nat) (f : KleeneForm n), ∀ (p : ThreeVal),
        evalK f (fun _ => p) = implL p p) ∧
    -- (3) →_K est exprimable chez Łukasiewicz : implK x y = (¬x →_L y) →_L y
    (∀ x y : ThreeVal, implK x y = implL (implL (negTV x) y) y) ∧
    -- (4) Le max de Kleene est récupéré chez Łukasiewicz : max(x,y) = (x →_L y) →_L y
    (∀ x y : ThreeVal, maxTV x y = implL (implL x y) y) := by
  constructor
  · -- (1) Tautologie de Łukasiewicz : p →_L p = 1
    intro p; cases p <;> rfl
  · constructor
    · -- (2) Non-expressibilité de la tautologie p ↦ (p →_L p) = 1 dans le clone de Kleene
      intro h
      rcases h with ⟨n, f, hf⟩
      have h1 := hf ThreeVal.half
      have h2 := kleene_preserves_half f
      have h3 : implL ThreeVal.half ThreeVal.half = ThreeVal.one := rfl
      rw [h3] at h1
      rw [h2] at h1
      cases h1
    · constructor
      · -- (3) →_K exprimable chez Łukasiewicz via ¬x ∨ y et le lemme (4)
        intro x y
        rw [implK]
        exact maxTV_eq_implL (negTV x) y
      · -- (4) max(x,y) = (x →_L y) →_L y
        exact maxTV_eq_implL