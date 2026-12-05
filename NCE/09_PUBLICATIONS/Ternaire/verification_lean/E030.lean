import Mathlib

/-- Type des trits : l'ensemble 𝕋 = {T, 0, 1} avec T = -1. -/
inductive Trit : Type where
  | T    : Trit
  | zero : Trit
  | one  : Trit
  deriving DecidableEq

namespace Trit

/-- Négation ternaire équilibrée : ¬T = 1, ¬0 = 0, ¬1 = T.
    Lecture algébrique : ¬x = -x dans ℤ, et 𝕋 est stable par x ↦ -x.
    Lecture modulaire (livre, §4) : ¬x = 2x mod 3, car 2 ≡ -1 (mod 3). -/
def neg : Trit → Trit
  | T    => one
  | zero => zero
  | one  => T

/-- Propriété (chapitre 4) : la négation est une involution sur 𝕋,
    c'est-à-dire ¬(¬x) = x pour tout x ∈ 𝕋.
    Preuve du livre : ¬(¬x) = -(-x) = x dans ℤ ; vérification ligne à ligne
    ¬(¬T) = ¬1 = T, ¬(¬0) = 0, ¬(¬1) = ¬T = 1. -/
theorem enonce : ∀ x : Trit, neg (neg x) = x := by
  intro x
  rcases x with (_ | _ | _) <;> rfl

#check enonce

end Trit