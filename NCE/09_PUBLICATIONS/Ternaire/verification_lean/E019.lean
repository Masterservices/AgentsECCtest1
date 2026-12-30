import Mathlib

/-- Les trois valeurs de vérité du calcul ternaire équilibré (chaîne F < I < T). -/
inductive V : Type
  | F : V  -- Faux
  | I : V  -- Indéterminé
  | T : V  -- Vrai
  deriving DecidableEq, Repr

namespace V

/-- Codage normalisé (sémantique du livre) : F ↦ 0, I ↦ 1/2, T ↦ 1. -/
def encode : V → ℚ
  | F => 0
  | I => 1/2
  | T => 1

/-- Négation : le complément t ↦ 1−t sur le codage normalisé.
    Équivalent à decode (1 − encode x) : F↦T, I↦I, T↦F. -/
def neg : V → V
  | F => T
  | I => I
  | T => F

/-- Conjonction : minimum sur la chaîne F < I < T
    (encode x ≤ encode y ⇔ x ≤ y dans l'ordre chaîne). -/
def conj : V → V → V
  | F, _ => F
  | I, F => F
  | I, I => I
  | I, T => I
  | T, y => y

/-- Disjonction : maximum sur la chaîne F < I < T. -/
def disj : V → V → V
  | T, _ => T
  | I, T => T
  | I, I => I
  | I, F => I
  | F, y => y

/-- Contrôle du livre : x = I, y = F. -/
example : neg (conj I F) = T ∧ disj (neg I) (neg F) = T := by
  constructor <;> rfl

/-- Loi 1 : ¬¬x = x (car 1−(1−x) = x sur le codage normalisé). -/
theorem neg_neg (x : V) : neg (neg x) = x := by
  cases x <;> rfl

/-- De Morgan (conjonction) : ¬(x ∧ y) = ¬x ∨ ¬y.
    1−min(x,y) = max(1−x,1−y) car t↦1−t est décroissante. -/
theorem neg_conj (x y : V) : neg (conj x y) = disj (neg x) (neg y) := by
  cases x <;> cases y <;> rfl

/-- De Morgan (disjonction) : ¬(x ∨ y) = ¬x ∧ ¬y (dual). -/
theorem neg_disj (x y : V) : neg (disj x y) = conj (neg x) (neg y) := by
  cases x <;> cases y <;> rfl

/-- Proposition 3.3 — double négation et De Morgan,
    valables dans les deux logiques du calcul ternaire équilibré,
    en codage normalisé. -/
theorem enonce : ∀ x y : V,
  neg (neg x) = x ∧
  neg (conj x y) = disj (neg x) (neg y) ∧
  neg (disj x y) = conj (neg x) (neg y) :=
  fun x y => ⟨neg_neg x, neg_conj x y, neg_disj x y⟩

end V