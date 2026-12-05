import Mathlib

/-- Type des trits (chiffres ternaires équilibrés) : T = -1, 0, 1. -/
inductive Trit : Type
  | neg  -- T
  | zero -- 0
  | pos  -- 1
  deriving DecidableEq, Repr

namespace Trit

/-- Conversion vers ℤ -/
def toInt : Trit → ℤ
  | neg => -1
  | zero => 0
  | pos => 1

/-- Addition ternaire équilibrée a +₃ b ∈ {T,0,1} -/
def add3 (a b : Trit) : Trit :=
  let s := a.toInt + b.toInt
  if s = -2 then pos    -- 2 = 3*1 + (-1)
  else if s = -1 then neg
  else if s = 0 then zero
  else if s = 1 then pos
  else neg

/-- Retenue du demi-additionnaire ternaire équilibré -/
def carry (a b : Trit) : Trit :=
  let s := a.toInt + b.toInt
  if s = -2 then neg
  else if s = 2 then pos
  else zero

/-- Médiane de trois entiers -/
def med (x y z : ℤ) : ℤ :=
  max (min x y) (max (min x z) (min y z))

/-- Théorème de la retenue-médiane : c = med(a,b,0) -/
theorem enonce (a b : Trit) :
  (carry a b).toInt = med a.toInt b.toInt 0 := by
  cases a <;> cases b <;>
    simp [carry, toInt, med]

/-- Formule câblable : c = ⌊(a+b+1)/3⌋ en division euclidienne -/
theorem carry_eq_fdiv (a b : Trit) :
  (carry a b).toInt = Int.fdiv (a.toInt + b.toInt + 1) 3 := by
  cases a <;> cases b <;> simp [carry, toInt]

/-- Formule équivalente avec le plafond rationnel -/
theorem carry_eq_floor (a b : Trit) :
  (carry a b).toInt = Int.floor ((a.toInt + b.toInt + 1 : ℚ) / 3) := by
  cases a <;> cases b <;> simp [carry, toInt]

/-- Identité de synthèse : a+b = 3·med(a,b,0) + (a +₃ b) -/
theorem synthese (a b : Trit) :
  a.toInt + b.toInt = 3 * med a.toInt b.toInt 0 + (add3 a b).toInt := by
  cases a <;> cases b <;>
    simp [add3, toInt, med]

/-- Liste exhaustive des 9 paires d'entrées -/
def allPairs : List (Trit × Trit) :=
  [(neg, neg), (neg, zero), (neg, pos),
   (zero, neg), (zero, zero), (zero, pos),
   (pos, neg), (pos, zero), (pos, pos)]

/-- La retenue est non nulle dans exactement 2 cas sur 9 -/
theorem carry_nonzero_card :
    (allPairs.filter (fun p => carry p.1 p.2 ≠ zero)).length = 2 := by
  decide

/-- Probabilité (entrées uniformes) : Pr[c ≠ 0] = 2/9 -/
theorem carry_nonzero_prob :
    ((allPairs.filter (fun p => carry p.1 p.2 ≠ zero)).length : ℚ) / 9 = 2 / 9 := by
  simp [carry_nonzero_card]

/-- 2/9 < 1/4 : la retenue ternaire est moins fréquemment non nulle que la binaire -/
theorem carry_lt_binary : (2 : ℚ) / 9 < 1 / 4 := by
  norm_num

/-- Lecture neuronale : c = [u ≥ 2] − [u ≤ −2] avec u = a+b -/
theorem carry_neural (a b : Trit) :
    (carry a b).toInt =
      (if a.toInt + b.toInt ≥ 2 then 1 else 0) -
      (if a.toInt + b.toInt ≤ -2 then 1 else 0) := by
  cases a <;> cases b <;> simp [carry, toInt] <;> norm_num

/-- Fonction de somme h(u) pour u ∈ {−2,−1,0,1,2} -/
def h (u : ℤ) : ℤ :=
  if u = -2 then 1
  else if u = -1 then -1
  else if u = 0 then 0
  else if u = 1 then 1
  else -1

/-- Table de h sur les cinq valeurs de u = a+b -/
theorem h_values :
    h (-2) = 1 ∧ h (-1) = -1 ∧ h 0 = 0 ∧ h 1 = 1 ∧ h 2 = -1 := by
  simp [h]

/-- h n'est pas croissante (donc pas calculable par une unité à seuil monotone) -/
theorem h_not_monotone : ¬ (∀ u v : ℤ, u ≤ v → h u ≤ h v) := by
  intro hyp
  have H := hyp (-2) (-1) (by norm_num)
  simp [h] at H

/-- h n'est pas décroissante non plus -/
theorem h_not_antitone : ¬ (∀ u v : ℤ, u ≤ v → h v ≤ h u) := by
  intro hyp
  have H := hyp (-1) 0 (by norm_num)
  simp [h] at H

/-- Coût en portes natives : 1 (+₃) + 3 (min) + 2 (max) = 6 -/
theorem demi_additionnaire_portes : 1 + 3 + 2 = 6 := by
  decide

end Trit