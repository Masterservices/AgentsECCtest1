import Mathlib

/-- Type des trits : valeurs ternaires {-1, 0, +1} -/
inductive Trit : Type where
  | neg  : Trit   -- -1 (faux)
  | zero : Trit   --  0 (valeur du milieu, indéterminé)
  | pos  : Trit   -- +1 (vrai)
  deriving DecidableEq

/-- Négation trinaire : opposition symétrique -/
def Trit.negate : Trit → Trit
  | neg  => pos
  | zero => zero
  | pos  => neg

/-- Disjonction trinaire : maximum pour l'ordre neg < zero < pos.
    Les alternatives sont ordonnées pour éviter toute redondance. -/
def Trit.max : Trit → Trit → Trit
  | pos, _   => pos
  | _,   pos => pos
  | zero, zero => zero
  | zero, neg  => zero
  | neg,  zero => zero
  | neg,  neg  => neg

/-- Conjonction trinaire : minimum pour l'ordre neg < zero < pos.
    Les alternatives sont ordonnées pour éviter toute redondance. -/
def Trit.min : Trit → Trit → Trit
  | neg, _   => neg
  | _,   neg => neg
  | zero, zero => zero
  | zero, pos  => zero
  | pos,  zero => zero
  | pos,  pos  => pos

/-- Théorème 3.2 : échec du tiers exclu et de la non-contradiction
    pour la valeur du milieu I = 0.

    I ∨ ¬I = max(0, -0) = max(0, 0) = 0 ≠ +1
    I ∧ ¬I = min(0, -0) = min(0, 0) = 0 ≠ -1
-/ntheorem enonce :
  let I := Trit.zero
  (Trit.max I (Trit.negate I) ≠ Trit.pos) ∧
  (Trit.min I (Trit.negate I) ≠ Trit.neg) := by
  constructor <;> decide

#check enonce