import Mathlib

/-- Trit équilibré : T = -1, Z = 0, O = +1. -/
inductive Trit where
  | T : Trit
  | Z : Trit
  | O : Trit
  deriving DecidableEq

/-- Valuation d'un trit dans ℤ. -/
def v : Trit → ℤ
  | Trit.T => -1
  | Trit.Z => 0
  | Trit.O => 1

/-- Négation locale d'un trit (table appliquée à chaque position). -/
def neg_trit : Trit → Trit
  | Trit.T => Trit.O
  | Trit.Z => Trit.Z
  | Trit.O => Trit.T

lemma v_neg_trit (t : Trit) : v (neg_trit t) = - v t := by
  cases t <;> simp [v, neg_trit]

/-- Valuation d'un mot de longueur k : V(w) = ∑ v(d_i) · 3^i. -/
def V {k : ℕ} (w : Fin k → Trit) : ℤ :=
  ∑ i : Fin k, v (w i) * (3 : ℤ) ^ (i : ℕ)

/-- Négation locale d'un mot : application de neg_trit à chaque position. -/
def neg_word {k : ℕ} (w : Fin k → Trit) : Fin k → Trit :=
  fun i => neg_trit (w i)

/-- Théorème (négation locale) : V(\overline{w}) = -V(w). -/
theorem enonce (k : ℕ) (w : Fin k → Trit) :
    V (neg_word w) = - V w := by
  simp only [V, neg_word]
  calc
    ∑ i : Fin k, v (neg_trit (w i)) * (3 : ℤ) ^ (i : ℕ)
        = ∑ i : Fin k, (-v (w i)) * (3 : ℤ) ^ (i : ℕ) := by
          apply Finset.sum_congr rfl
          intro i _
          rw [v_neg_trit]
    _ = ∑ i : Fin k, -(v (w i) * (3 : ℤ) ^ (i : ℕ)) := by
          apply Finset.sum_congr rfl
          intro i _
          ring
    _ = - ∑ i : Fin k, v (w i) * (3 : ℤ) ^ (i : ℕ) := by
          rw [Finset.sum_neg_distrib]