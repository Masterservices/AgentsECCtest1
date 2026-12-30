import Mathlib

/-- Alphabet ternaire équilibré 𝕋 = {-1, 0, 1}. -/
inductive Trit where
  | T    : Trit   -- -1
  | zero : Trit   --  0
  | one  : Trit   -- +1
  deriving DecidableEq, Repr

namespace Trit

/-- Interprétation entière d'un trit. -/
def toInt : Trit → ℤ
  | T    => -1
  | zero => 0
  | one  => 1

/-- Négation (symétrie de signe). -/
def neg : Trit → Trit
  | T    => one
  | zero => zero
  | one  => T

/-- Construction (partielle, avec valeur par défaut) d'un trit à partir d'un entier.
    Correcte lorsque l'argument appartient à {-1, 0, 1}. -/
def tritOfIntOpt (n : ℤ) : Trit :=
  if n = -1 then T
  else if n = 0 then zero
  else if n = 1 then one
  else zero

@[simp] lemma toInt_tritOfIntOpt {n : ℤ} (h : n = -1 ∨ n = 0 ∨ n = 1) :
    toInt (tritOfIntOpt n) = n := by
  rcases h with (rfl | rfl | rfl) <;> simp [tritOfIntOpt, toInt]

@[simp] lemma toInt_neg (x : Trit) : toInt (neg x) = -toInt x := by
  cases x <;> rfl

@[simp] lemma neg_neg (x : Trit) : neg (neg x) = x := by
  cases x <;> rfl

lemma toInt_inj {x y : Trit} : toInt x = toInt y ↔ x = y := by
  cases x <;> cases y <;> simp [toInt]

/-- Décomposition unique u = 3·c + s avec s ∈ {-1, 0, 1}, pour u ∈ [-3, 3].
    Renvoie le couple (c, s).
    C'est la version calculatoire de c_out = ⌊(u+1)/3⌋, s = u - 3·c_out. -/
def decompose (u : ℤ) : ℤ × ℤ :=
  if u ≤ -2 then (-1, u + 3)
  else if u ≥ 2 then (1, u - 3)
  else (0, u)

/-- Formule du livre : c_out = ⌊(u+1)/3⌋ et s = u - 3·c_out. -/
lemma decompose_eq_floor (u : ℤ) (h : -3 ≤ u ∧ u ≤ 3) :
    decompose u = (Int.floor ((u + 1 : ℚ) / 3), u - 3 * Int.floor ((u + 1 : ℚ) / 3)) := by
  have hu : u = -3 ∨ u = -2 ∨ u = -1 ∨ u = 0 ∨ u = 1 ∨ u = 2 ∨ u = 3 := by omega
  rcases hu with (rfl | rfl | rfl | rfl | rfl | rfl | rfl)
  all_goals
    simp only [decompose]
    norm_num [Int.floor_eq_iff]
    <;> norm_num
    <;> constructor <;> norm_num

/-- Additionneur complet ternaire équilibré : (a, b, c_in) ↦ (s, c_out). -/
def fullAdder (a b c_in : Trit) : Trit × Trit :=
  let u : ℤ := toInt a + toInt b + toInt c_in
  let (c_int, s_int) := decompose u
  (tritOfIntOpt s_int, tritOfIntOpt c_int)

/-- Demi-additionneur : addition avec retenue d'entrée nulle. -/
def halfAdder (a b : Trit) : Trit × Trit :=
  fullAdder a b zero

/-! ## Théorème de clôture

Pour tous a, b, c_in ∈ 𝕋, en posant u = a + b + c_in (donc -3 ≤ u ≤ 3),
l'unique décomposition u = 3·c_out + s avec s ∈ 𝕋 vérifie c_out ∈ 𝕋.
L'additionneur complet est donc cascadeable : la retenue de sortie habite le
même alphabet que les entrées. La formule de calcul du livre
(c_out = ⌊(u+1)/3⌋, s = u - 3·c_out) est exactement `decompose u`, cf.
`decompose_eq_floor`. -/

theorem enonce (a b c_in : Trit) :
    let u : ℤ := toInt a + toInt b + toInt c_in
    let sc := fullAdder a b c_in
    let s := sc.1
    let c_out := sc.2
    (-3 ≤ u ∧ u ≤ 3) ∧
    u = 3 * toInt c_out + toInt s ∧
    toInt s ∈ ({-1, 0, 1} : Set ℤ) ∧
    toInt c_out ∈ ({-1, 0, 1} : Set ℤ) ∧
    (toInt c_out, toInt s) = decompose u := by
  cases a <;> cases b <;> cases c_in
  all_goals
    simp [fullAdder, decompose, toInt, tritOfIntOpt,
          Set.mem_insert_iff, Set.mem_singleton_iff] <;> decide

/-- Symétrie de négation : niée des entrées ⇒ niée des sorties.
    Les 27 lignes se rangent donc en 13 paires + le point fixe (0,0,0)↦(0,0). -/
theorem symetrie_negation (a b c_in : Trit) :
    let sc := fullAdder a b c_in
    let sc' := fullAdder (neg a) (neg b) (neg c_in)
    sc'.1 = neg sc.1 ∧ sc'.2 = neg sc.2 := by
  cases a <;> cases b <;> cases c_in
  all_goals
    simp [fullAdder, decompose, toInt, tritOfIntOpt, neg] <;> decide

/-- Décomposition en deux demi-additionneurs :
    (s₁, c₁) = HA(a, b), (s, c₂) = HA(s₁, c_in), alors
    c_out = c₁ + c₂ (somme toujours dans 𝕋, jamais de débordement). -/
theorem decomposition_demi_additionneurs (a b c_in : Trit) :
    let ha1 := halfAdder a b
    let s₁ := ha1.1
    let c₁ := ha1.2
    let ha2 := halfAdder s₁ c_in
    let s := ha2.1
    let c₂ := ha2.2
    let fa := fullAdder a b c_in
    let s_final := fa.1
    let c_out := fa.2
    s = s_final ∧ toInt c_out = toInt c₁ + toInt c₂ := by
  cases a <;> cases b <;> cases c_in
  all_goals
    simp [halfAdder, fullAdder, decompose, toInt, tritOfIntOpt] <;> decide

end Trit