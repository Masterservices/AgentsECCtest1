import Mathlib

-- Type des valeurs normalisées {0, 1/2, 1} (codage « probability-like »)
inductive Normalized : Type where
  | zero : Normalized      -- 0   (Faux)
  | half : Normalized      -- 1/2 (Indéterminé)
  | one  : Normalized      -- 1   (Vrai)
  deriving DecidableEq

-- Type des trits {-1, 0, +1} (codage « balanced ternary »)
inductive Trit : Type where
  | neg  : Trit   -- -1
  | zero : Trit   --  0
  | pos  : Trit   -- +1
  deriving DecidableEq

/-- Transport affine τ : Normalized → Trit, τ(ν) = 2ν − 1. -/
def tau : Normalized → Trit
  | .zero => .neg    -- 2·0   − 1 = −1
  | .half => .zero   -- 2·1/2 − 1 =  0
  | .one  => .pos    -- 2·1   − 1 = +1

/-- Négation sur Normalized : ¬ν = 1 − ν. -/
def neg_N : Normalized → Normalized
  | .zero => .one
  | .half => .half
  | .one  => .zero

/-- Négation sur Trit : changement de signe −t. -/
def neg_T : Trit → Trit
  | .neg  => .pos
  | .zero => .zero
  | .pos  => .neg

/-- Minimum sur Normalized. -/
def min_N : Normalized → Normalized → Normalized
  | .zero, _    => .zero
  | _,    .zero => .zero
  | .half, .half => .half
  | .half, .one  => .half
  | .one,  .half => .half
  | .one,  .one  => .one

/-- Minimum sur Trit. -/
def min_T : Trit → Trit → Trit
  | .neg, _    => .neg
  | _,    .neg => .neg
  | .zero, .zero => .zero
  | .zero, .pos  => .zero
  | .pos,  .zero => .zero
  | .pos,  .pos  => .pos

/-- Maximum sur Normalized. -/
def max_N : Normalized → Normalized → Normalized
  | .one, _    => .one
  | _,    .one => .one
  | .half, .half => .half
  | .half, .zero => .half
  | .zero, .half => .half
  | .zero, .zero => .zero

/-- Maximum sur Trit. -/
def max_T : Trit → Trit → Trit
  | .pos, _    => .pos
  | _,    .pos => .pos
  | .zero, .zero => .zero
  | .zero, .neg  => .zero
  | .neg,  .zero => .zero
  | .neg,  .neg  => .neg

/-!
  **Proposition 3.8** du livre « Bits et Trits », chapitre 3 :
  « Le transport affine croissant commute à min et max, et transforme
     la négation en changement de signe. »

  Les formules sur l'implication de Łukasiewicz et le produit fort
  apparaissent dans le livre **après** la proposition, comme des
  « surprises agréables » du calcul, et ne font pas partie de
  l'énoncé de 3.8. Elles sont donc volontairement exclues du
  théorème `enonce` ci-dessous.
-/
theorem enonce :
    (∀ x,   tau (neg_N x)     = neg_T (tau x))                ∧
    (∀ x y, tau (min_N x y)   = min_T (tau x) (tau y))        ∧
    (∀ x y, tau (max_N x y)   = max_T (tau x) (tau y))        := by
  refine ⟨?_, ?_, ?_⟩
  · -- τ(¬x) = −τ(x)  :  2(1−ν)−1 = 1−2ν = −(2ν−1)
    intro x; cases x <;> rfl
  · -- τ commute à min  (toute application croissante commute à min)
    intro x y; cases x <;> cases y <;> rfl
  · -- τ commute à max  (toute application croissante commute à max)
    intro x y; cases x <;> cases y <;> rfl

/-! Exemples du livre, vérifiés séparément. -/

-- Exemple pas à pas (implication de Łukasiewicz, hors proposition 3.8) :
-- x = I (τ = 0), y = F (τ = −1) donne τ(x →_L y) = min(1, 1−0+(−1)) = 0 = I.
def lukas_T : Trit → Trit → Trit
  | .neg, _    => .pos
  | .zero, .neg  => .zero
  | .zero, .zero => .pos
  | .zero, .pos  => .pos
  | .pos,  .neg  => .neg
  | .pos,  .zero => .zero
  | .pos,  .pos  => .pos

example : lukas_T .zero .neg = .zero := by rfl