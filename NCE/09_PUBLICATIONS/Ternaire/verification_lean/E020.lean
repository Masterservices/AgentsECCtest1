import Mathlib

/-- Les trits : trois valeurs F (faux/minimum), I (indéterminé/milieu), T (vrai/maximum).
    Treillis à trois éléments du livre « Bits et Trits », chapitre 3. -/
inductive Trit : Type where
  | F : Trit  -- False / minimum
  | I : Trit  -- Indéterminé / milieu
  | T : Trit  -- True / maximum
  deriving DecidableEq

namespace Trit

/-- Plongement dans ℕ pour définir l'ordre total F ≤ I ≤ T -/
def toNat : Trit → Nat
  | F => 0
  | I => 1
  | T => 2

/-- Jointure (maximum pour l'ordre F ≤ I ≤ T) — notée ∨ dans le livre -/
def sup (x y : Trit) : Trit := if toNat x ≤ toNat y then y else x

/-- Rencontre (minimum pour l'ordre F ≤ I ≤ T) — notée ∧ dans le livre -/
def inf (x y : Trit) : Trit := if toNat x ≤ toNat y then x else y

/-- Première loi de distributivité : x ∧ (y ∨ z) = (x ∧ y) ∨ (x ∧ z) -/
theorem distrib_inf_sup (x y z : Trit) : inf x (sup y z) = sup (inf x y) (inf x z) := by
  cases x <;> cases y <;> cases z <;> rfl

/-- Seconde loi de distributivité : x ∨ (y ∧ z) = (x ∨ y) ∧ (x ∨ z) -/
theorem distrib_sup_inf (x y z : Trit) : sup x (inf y z) = inf (sup x y) (sup x z) := by
  cases x <;> cases y <;> cases z <;> rfl

/-- Proposition 3.4 du livre : les deux lois de distributivité du treillis des trits.
    (V, ∧, ∨) est un treillis distributif à trois éléments. -/
theorem enonce : (∀ x y z : Trit, inf x (sup y z) = sup (inf x y) (inf x z)) ∧
                 (∀ x y z : Trit, sup x (inf y z) = inf (sup x y) (sup x z)) := by
  exact ⟨distrib_inf_sup, distrib_sup_inf⟩

end Trit