import Mathlib

open Finset

/-!
# Lemme de télescopage (Cryptographie et Complexité, chapitre 3)

L'écart global |Pr[D(H₀)=1] - Pr[D(H_k)=1]| est majoré par la somme des
écarts |Pr[D(H_i)=1] - Pr[D(H_{i+1})=1]| entre hybrides consécutifs.

On modélise la suite des probabilités Pr[D(H_i)=1] par une fonction
`p : ℕ → ℝ`. L'inégalité est vraie pour toute suite réelle.
-/

/-- **Lemme de télescopage** (hybrid argument) :
l'écart entre les extrémités d'une suite finie de réels est majoré
par la somme des écarts entre termes consécutifs. -/
theorem enonce (k : ℕ) (p : ℕ → ℝ) :
    |p 0 - p k| ≤ ∑ i ∈ Finset.range k, |p i - p (i + 1)| := by
  induction k with
  | zero => simp
  | succ k ih =>
    calc
      |p 0 - p (k + 1)| = |(p 0 - p k) + (p k - p (k + 1))| := by ring
      _ ≤ |p 0 - p k| + |p k - p (k + 1)| := abs_add _ _
      _ ≤ ∑ i ∈ Finset.range k, |p i - p (i + 1)| + |p k - p (k + 1)| :=
        add_le_add_right ih _
      _ = ∑ i ∈ Finset.range (k + 1), |p i - p (i + 1)| := by rw [Finset.sum_range_succ]

/-- Exemple numérique du livre : k = 3, écarts locaux 0,02 ; 0,01 ; 0,03,
écart global majoré par 0,06. -/
example (p : ℕ → ℝ) (h0 : p 0 = 0.5) (h1 : p 1 = 0.48) (h2 : p 2 = 0.47) (h3 : p 3 = 0.44) :
    |p 0 - p 3| ≤ (0.06 : ℝ) := by
  have h := enonce 3 p
  simp only [Finset.sum_range_succ, h0, h1, h2, h3] at h
  norm_num at h
  exact h