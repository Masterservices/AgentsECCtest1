import Mathlib

/-- Type des valeurs de vérité ternaires : Faux (0), Indéterminé (1/2), Vrai (1) -/
inductive Tri : Type
  | F : Tri
  | I : Tri
  | T : Tri
  deriving DecidableEq

/-- Valeur numérique rationnelle associée à chaque valeur ternaire -/
def Tri.val : Tri → ℚ
  | F => 0
  | I => 1/2
  | T => 1

/-- Produit de Łukasiewicz : x ⊙ y = max(0, x + y - 1) -/
def luk_mul (x y : Tri) : ℚ := max 0 (x.val + y.val - 1)

/-- Implication de Łukasiewicz : y →_L z = min(1, 1 - y + z) -/
def luk_imp (y z : Tri) : ℚ := min 1 (1 - y.val + z.val)

/-- Proposition 3.1 (résiduation) : pour tous x, y, z ∈ {0, 1/2, 1},
    x ⊙ y ≤ z ↔ x ≤ (y →_L z) -/
theorem enonce (x y z : Tri) : luk_mul x y ≤ z.val ↔ x.val ≤ luk_imp y z := by
  cases x <;> cases y <;> cases z <;>
    dsimp [luk_mul, luk_imp, Tri.val] <;>
    norm_num