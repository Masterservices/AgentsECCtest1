import Mathlib

open BigOperators

open Lean.Parser.Tactic in
macro "push_neg" cfg:optConfig loc:(location)? : tactic =>
  `(tactic| push $cfg:optConfig Not $[$loc]?)

/-!
Lemme de moyennage (chapitre 3, « Cryptographie et Complexité »).
Si la somme de k écarts locaux δ_i (tous ≥ 0) est au moins ε, alors
au moins un écart local est ≥ ε / k.
-/

theorem enonce {k : ℕ} (hk : 0 < k) {ε : ℝ} {δ : Fin k → ℝ}
    (hδ : ∀ i, 0 ≤ δ i) (hsum : ε ≤ ∑ i : Fin k, δ i) :
    ∃ i, ε / (k : ℝ) ≤ δ i := by
  -- Preuve par l'absurde : si tous les δ_i étaient strictement < ε/k,
  -- la somme serait strictement < k * (ε/k) = ε, contradiction.
  by_contra h
  push_neg at h
  -- h : ∀ i, δ i < ε / k
  have hlt : ∑ i : Fin k, δ i < ∑ i : Fin k, (ε / (k : ℝ)) := by
    let i : Fin k := ⟨0, by omega⟩
    refine Finset.sum_lt_sum (fun j _ => le_of_lt (h j)) ⟨i, Finset.mem_univ i, h i⟩
  -- La somme de la constante ε/k sur Fin k vaut k * (ε/k).
  have hcard : ∑ i : Fin k, (ε / (k : ℝ)) = (k : ℝ) * (ε / (k : ℝ)) := by
    simp [Finset.sum_const, Finset.card_univ, Fintype.card_fin, nsmul_eq_mul]
  -- k ≥ 1 donc (k : ℝ) ≠ 0, on peut simplifier.
  have hcast_ne : (k : ℝ) ≠ 0 := by
    exact mod_cast hk.ne.symm
  have heq : (k : ℝ) * (ε / (k : ℝ)) = ε := by
    field_simp [hcast_ne]
  -- On conclut : la somme serait < ε, en contradiction avec hsum.
  have hlt_eps : ∑ i : Fin k, δ i < ε := by
    simpa [hcard, heq] using hlt
  exact (not_lt.mpr hsum) hlt_eps

/- Exemple calculé du livre : ε = 0.06, k = 3 ⇒ au moins un δ_i ≥ 0.02. -/
example (δ : Fin 3 → ℝ) (hδ : ∀ i, 0 ≤ δ i)
    (hsum : (0.06 : ℝ) ≤ ∑ i : Fin 3, δ i) :
    ∃ i, (0.02 : ℝ) ≤ δ i := by
  have h : ∃ i, (0.06 : ℝ) / (3 : ℝ) ≤ δ i :=
    enonce (by decide) hδ hsum
  obtain ⟨i, hi⟩ := h
  have : (0.06 : ℝ) / 3 = (0.02 : ℝ) := by norm_num
  exact ⟨i, by simpa [this] using hi⟩