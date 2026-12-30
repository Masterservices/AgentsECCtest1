import Mathlib

/-!
# Proposition 3.5 — Inégalité de Kleene

Formalisation de la proposition 3.5 du livre « Bits et Trits : le Calcul Ternaire Équilibré »,
chapitre 3.

L'algèbre de Kleene sur [0,1] est munie de :
  - la négation ¬x = 1 - x
  - la conjonction x ∧ y = min x y
  - la disjonction x ∨ y = max x y

L'inégalité de Kleene affirme que x ∧ ¬x ≤ y ∨ ¬y pour tous x, y ∈ [0,1].
C'est cette propriété qui distingue les algèbres de Kleene des algèbres de De Morgan générales.
-/

/-- **Proposition 3.5** (inégalité de Kleene).
Dans l'algèbre de Kleene sur [0,1], pour tous x, y ∈ [0,1],
on a x ∧ ¬x ≤ y ∨ ¬y, c'est-à-dire min(x, 1-x) ≤ max(y, 1-y). -/
theorem enonce : ∀ (x y : ℝ), 0 ≤ x → x ≤ 1 → 0 ≤ y → y ≤ 1 →
    min x (1 - x) ≤ max y (1 - y) := by
  intro x y hx0 hx1 hy0 hy1
  -- Étape 1 : min x (1-x) ≤ 1/2
  have h_min : min x (1 - x) ≤ (1 : ℝ) / 2 := by
    by_cases h : x ≤ (1 : ℝ) / 2
    · -- Cas x ≤ 1/2 : le min vaut x
      calc
        min x (1 - x) ≤ x := min_le_left x (1 - x)
        _ ≤ (1 : ℝ) / 2 := h
    · -- Cas x > 1/2 : le min vaut 1-x ≤ 1/2
      have hx' : 1 - x ≤ (1 : ℝ) / 2 := by linarith
      calc
        min x (1 - x) ≤ 1 - x := min_le_right x (1 - x)
        _ ≤ (1 : ℝ) / 2 := hx'
  -- Étape 2 : 1/2 ≤ max y (1-y) (symétrique)
  have h_max : (1 : ℝ) / 2 ≤ max y (1 - y) := by
    by_cases h : (1 : ℝ) / 2 ≤ y
    · -- Cas y ≥ 1/2 : le max vaut y
      calc
        (1 : ℝ) / 2 ≤ y := h
        _ ≤ max y (1 - y) := le_max_left y (1 - y)
    · -- Cas y < 1/2 : le max vaut 1-y ≥ 1/2
      have hy' : (1 : ℝ) / 2 ≤ 1 - y := by linarith
      calc
        (1 : ℝ) / 2 ≤ 1 - y := hy'
        _ ≤ max y (1 - y) := le_max_right y (1 - y)
  -- Conclusion par transitivité
  linarith