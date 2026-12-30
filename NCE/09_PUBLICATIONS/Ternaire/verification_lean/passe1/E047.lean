import Mathlib

open Finset

/-- Neurone à seuil : la sortie est `true` ssi ∑ᵢ wᵢ · xᵢ ≥ θ,
    où les entrées booléennes sont interprétées comme 0 ou 1. -/
def neurone_seuil {k : ℕ} (w : Fin k → ℤ) (θ : ℤ) (x : Fin k → Bool) : Bool :=
  decide (∑ i : Fin k, w i * (if x i then (1 : ℤ) else 0) ≥ θ)

/-- Fonction ET à k entrées : `true` ssi toutes les entrées valent `true`. -/
def et_k {k : ℕ} (x : Fin k → Bool) : Bool :=
  decide (∀ i : Fin k, x i = true)

/-- Proposition 9.1 : La fonction ET_k est réalisable par un neurone à seuil
    avec w_i = 1 pour tout i et θ = k. Les poids appartiennent à {-1, 0, 1}. -/
theorem enonce (k : ℕ) :
  let w : Fin k → ℤ := fun _ => 1
  let θ : ℤ := ↑k
  (∀ x : Fin k → Bool, neurone_seuil w θ x = et_k x) ∧
  (∀ i : Fin k, w i ∈ ({-1, 0, 1} : Set ℤ)) := by
  intro w θ
  constructor
  · intro x
    dsimp [w, θ, neurone_seuil, et_k]
    simp only [one_mul]
    have h_iff : (∑ i : Fin k, (if x i then (1 : ℤ) else 0) ≥ ↑k) ↔ (∀ i : Fin k, x i = true) := by
      constructor
      · intro h_ge i
        have h_eq : ∑ j : Fin k, (if x j then (1 : ℤ) else 0) = ↑k := by
          have h_sum_le : ∑ i : Fin k, (if x i then (1 : ℤ) else 0) ≤ ↑k := by
            calc
              ∑ i : Fin k, (if x i then (1 : ℤ) else 0) ≤ ∑ i : Fin k, (1 : ℤ) := by
                apply Finset.sum_le_sum
                intro i _
                split <;> norm_num
              _ = ↑k := by simp
          linarith
        have h_term : (if x i then (1 : ℤ) else 0) = 1 := by
          by_contra h_ne
          have h_lt_1 : (if x i then (1 : ℤ) else 0) < 1 := by
            cases hxi : x i
            · simp [hxi]
            · simp [hxi] at h_ne
          have h_sum_lt : ∑ j : Fin k, (if x j then (1 : ℤ) else 0) < ↑k := by
            calc
              ∑ j : Fin k, (if x j then (1 : ℤ) else 0)
                = (if x i then (1 : ℤ) else 0) + ∑ j in Finset.univ.erase i, (if x j then (1 : ℤ) else 0) := by
                  rw [← Finset.insert_erase (Finset.mem_univ i), Finset.sum_insert (by simp)]
              _ < 1 + ∑ j in Finset.univ.erase i, (1 : ℤ) := by
                have h1 : (if x i then (1 : ℤ) else 0) < 1 := h_lt_1
                have h2 : ∑ j in Finset.univ.erase i, (if x j then (1 : ℤ) else 0) ≤ ∑ j in Finset.univ.erase i, (1 : ℤ) := by
                  apply Finset.sum_le_sum
                  intro j _; split <;> norm_num
                linarith
              _ = 1 + ↑(Finset.univ.erase i).card := by simp
              _ = 1 + ↑(k - 1) := by simp [Finset.card_erase_of_mem (Finset.mem_univ i)]
              _ = ↑k := by
                cases k with
                | zero => cases i
                | succ k' => simp
          linarith
        cases hxi : x i
        · simp [hxi] at h_term
        · exact hxi
      · intro h_all
        have h_fun_eq : (fun i : Fin k => (if x i then (1 : ℤ) else 0)) = fun _ => (1 : ℤ) := by
          funext i
          simp [h_all i]
        have h_sum : ∑ i : Fin k, (if x i then (1 : ℤ) else 0) = ↑k := by
          rw [h_fun_eq]
          simp
        rw [h_sum]
    apply congr_arg decide
    exact propext h_iff
  · intro i
    dsimp [w]
    simp