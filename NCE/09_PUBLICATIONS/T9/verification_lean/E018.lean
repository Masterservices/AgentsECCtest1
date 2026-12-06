import Mathlib

open BigOperators Finset

variable {N : ℕ}

/-- Poids synaptiques : matrice symétrique, diagonale nulle -/
structure HopfieldWeights (N : ℕ) where
  W : Matrix (Fin N) (Fin N) ℝ
  symm : W.IsSymm
  diag_zero : ∀ i, W i i = 0

/-- Champ local sur le neurone i : h_i = Σ_j W_{ij} s_j -/
noncomputable def h (W : HopfieldWeights N) (s : Fin N → ℝ) (i : Fin N) : ℝ :=
  ∑ j, W.W i j * s j

/-- Énergie de Hopfield : E(s) = -(1/2) Σ_{i,j} W_{ij} s_i s_j + Σ_i θ_i s_i -/
noncomputable def E (W : HopfieldWeights N) (θ : Fin N → ℝ) (s : Fin N → ℝ) : ℝ :=
  -(1/2 : ℝ) * ∑ i, ∑ j, W.W i j * s i * s j + ∑ i, θ i * s i

/-- État binaire : chaque neurone vaut 0 ou 1 -/
def IsBinary (s : Fin N → ℝ) : Prop := ∀ i, s i = 0 ∨ s i = 1

/-- Mise à jour asynchrone du neurone i selon la règle de seuil -/
noncomputable def update (W : HopfieldWeights N) (θ : Fin N → ℝ) (i : Fin N) (s : Fin N → ℝ) : Fin N → ℝ :=
  Function.update s i (if h W s i > θ i then 1 else if h W s i < θ i then 0 else s i)

/-- État stable : aucun neurone ne change par mise à jour -/
def IsStable (W : HopfieldWeights N) (θ : Fin N → ℝ) (s : Fin N → ℝ) : Prop :=
  ∀ i, update W θ i s = s

/-- Partie de l'énergie indépendante de s_i -/
noncomputable def E_rest (W : HopfieldWeights N) (θ : Fin N → ℝ) (i : Fin N) (s : Fin N → ℝ) : ℝ :=
  -(1/2 : ℝ) * ∑ j ∈ (univ : Finset (Fin N)).erase i,
             ∑ k ∈ (univ : Finset (Fin N)).erase i,
             W.W j k * s j * s k
  + ∑ j ∈ (univ : Finset (Fin N)).erase i, θ j * s j

namespace Hopfield

variable {W : HopfieldWeights N} {θ : Fin N → ℝ}

lemma E_rest_indep (i : Fin N) (s s' : Fin N → ℝ)
    (h_eq : ∀ j, j ≠ i → s' j = s j) :
    E_rest W θ i s' = E_rest W θ i s := by
  simp only [E_rest]
  congr 1
  · apply sum_congr rfl
    intro j hj
    apply sum_congr rfl
    intro k hk
    have hj_ne : j ≠ i := fun h => by simp [h] at hj
    have hk_ne : k ≠ i := fun h => by simp [h] at hk
    rw [h_eq _ hj_ne, h_eq _ hk_ne]
  · apply sum_congr rfl
    intro j hj
    have hj_ne : j ≠ i := fun h => by simp [h] at hj
    rw [h_eq _ hj_ne]

lemma h_indep (s s' : Fin N → ℝ) (i : Fin N)
    (h_eq : ∀ j, j ≠ i → s' j = s j) :
    h W s' i = h W s i := by
  simp only [h]
  apply Finset.sum_congr rfl
  intro j _
  by_cases hj : j = i
  · subst hj
    simp [W.diag_zero]
  · rw [h_eq j hj]

/-- Décomposition de E isolant la dépendance en s_i : E(s) = s_i(θ_i - h_i) + E_{-i} -/
lemma E_decomp (i : Fin N) (s : Fin N → ℝ) :
    E W θ s = s i * (θ i - h W s i) + E_rest W θ i s := by
  let U : Finset (Fin N) := univ
  let U' := U.erase i
  have hU : U = insert i U' := by simp [U, U']
  have hsum : ∑ j, ∑ k, W.W j k * s j * s k
      = 2 * s i * h W s i + ∑ j ∈ U', ∑ k ∈ U', W.W j k * s j * s k := by
    calc
      ∑ j, ∑ k, W.W j k * s j * s k
        = ∑ j ∈ U, ∑ k ∈ U, W.W j k * s j * s k := by simp [U]
      _ = ∑ k ∈ U, W.W i k * s i * s k
            + ∑ j ∈ U', ∑ k ∈ U, W.W j k * s j * s k := by
          rw [hU, sum_insert (by simp [U'])]
          simp
      _ = ∑ k ∈ U, W.W i k * s i * s k
            + ∑ j ∈ U', (W.W j i * s j * s i + ∑ k ∈ U', W.W j k * s j * s k) := by
          congr 1; apply sum_congr rfl; intro j hj
          rw [hU, sum_insert (by simp [U'])]
          simp; ring
      _ = ∑ k ∈ U, W.W i k * s i * s k
            + ∑ j ∈ U', W.W j i * s j * s i
            + ∑ j ∈ U', ∑ k ∈ U', W.W j k * s j * s k := by
          rw [sum_add_distrib]
      _ = s i * ∑ k ∈ U, W.W i k * s k
            + s i * ∑ j ∈ U', W.W j i * s j
            + ∑ j ∈ U', ∑ k ∈ U', W.W j k * s j * s k := by
          have h1 : ∑ k ∈ U, W.W i k * s i * s k = s i * ∑ k ∈ U, W.W i k * s k := by
            calc
              _ = ∑ k ∈ U, s i * (W.W i k * s k) := by apply sum_congr rfl; intro k _; ring
              _ = s i * ∑ k ∈ U, W.W i k * s k := by rw [mul_sum]
          have h2 : ∑ j ∈ U', W.W j i * s j * s i = s i * ∑ j ∈ U', W.W j i * s j := by
            calc
              _ = ∑ j ∈ U', s i * (W.W j i * s j) := by apply sum_congr rfl; intro j _; ring
              _ = s i * ∑ j ∈ U', W.W j i * s j := by rw [mul_sum]
          rw [h1, h2]
      _ = s i * h W s i + s i * ∑ j ∈ U', W.W j i * s j
            + ∑ j ∈ U', ∑ k ∈ U', W.W j k * s j * s k := by
          have : ∑ k ∈ U, W.W i k * s k = h W s i := by simp [h, U]
          rw [this]
      _ = s i * h W s i + s i * ∑ j ∈ U', W.W i j * s j
            + ∑ j ∈ U', ∑ k ∈ U', W.W j k * s j * s k := by
          congr 1; congr 1; apply sum_congr rfl
          intro j hj
          have hj_ne : j ≠ i := fun h => by simp [h] at hj
          rw [W.symm j i]
      _ = s i * h W s i + s i * (h W s i - W.W i i * s i)
            + ∑ j ∈ U', ∑ k ∈ U', W.W j k * s j * s k := by
          have : ∑ j ∈ U', W.W i j * s j = h W s i - W.W i i * s i := by
            have : h W s i = ∑ j ∈ U, W.W i j * s j := by simp [h, U]
            rw [this, hU, sum_insert (by simp [U'])]
            simp; ring
          rw [this]
      _ = 2 * s i * h W s i + ∑ j ∈ U', ∑ k ∈ U', W.W j k * s j * s k := by
        simp [W.diag_zero i]; ring
  calc
    E W θ s = -(1/2 : ℝ) * ∑ j, ∑ k, W.W j k * s j * s k + ∑ j, θ j * s j := by rfl
    _ = -(1/2 : ℝ) * (2 * s i * h W s i + ∑ j ∈ U', ∑ k ∈ U', W.W j k * s j * s k)
          + ∑ j ∈ U, θ j * s j := by rw [hsum]; simp [U]
    _ = -(1/2 : ℝ) * (2 * s i * h W s i) - (1/2 : ℝ) * ∑ j ∈ U', ∑ k ∈ U', W.W j k * s j * s k
          + ∑ j ∈ U, θ j * s j := by ring
    _ = -s i * h W s i - (1/2 : ℝ) * ∑ j ∈ U', ∑ k ∈ U', W.W j k * s j * s k
          + ∑ j ∈ U, θ j * s j := by ring
    _ = -s i * h W s i - (1/2 : ℝ) * ∑ j ∈ U', ∑ k ∈ U', W.W j k * s j * s k
          + θ i * s i + ∑ j ∈ U', θ j * s j := by
        rw [hU, sum_insert (by simp [U'])]
        simp; ring
    _ = s i * (θ i - h W s i) + E_rest W θ i s := by
        simp [E_rest, U']; ring

/-- Théorème de descente : toute mise à jour qui change l'état fait strictement décroître E -/
theorem descent (s : Fin N → ℝ) (hs : IsBinary s) (i : Fin N)
    (hchange : update W θ i s ≠ s) :
    E W θ (update W θ i s) < E W θ s := by
  let s' := update W θ i s
  have h_other : ∀ j, j ≠ i → s' j = s j := by
    intro j hj; simp [s', update, hj]
  have h_ne : s' i ≠ s i := by
    intro h_eq
    have : s' = s := by
      funext j
      by_cases hj : j = i
      · subst hj; exact h_eq
      · exact h_other j hj
    exact hchange this
  have hi := hs i
  have h_delta : E W θ s' - E W θ s = (s' i - s i) * (θ i - h W s i) := by
    have h1 : E W θ s' = s' i * (θ i - h W s' i) + E_rest W θ i s' := E_decomp i s'
    have h2 : E W θ s = s i * (θ i - h W s i) + E_rest W θ i s := E_decomp i s
    have h3 : h W s' i = h W s i := h_indep s s' i h_other
    have h4 : E_rest W θ i s' = E_rest W θ i s := E_rest_indep i s s' h_other
    rw [h1, h2, h3, h4]
    ring
  have h_goal : E W θ s' < E W θ s := by
    rw [← sub_pos]
    rw [h_delta]
    cases hi with
    | inl h_s0 =>
      have h_gt : h W s i > θ i := by
        by_contra h_not_gt
        push_neg at h_not_gt
        by_cases h_eq : h W s i = θ i
        · have : s' i = s i := by
            simp only [s', update, Function.update]
            simp [h_eq]
          exact h_ne this
        · have h_lt : h W s i < θ i := lt_of_le_of_ne h_not_gt h_eq
          have : s' i = 0 := by
            simp only [s', update, Function.update]
            simp [h_lt]
          exact h_ne (by rw [this, h_s0])
      have h_s'1 : s' i = 1 := by
        simp only [s', update, Function.update]
        simp [h_gt]
      rw [h_s'1, h_s0]
      norm_num
      linarith
    | inr h_s1 =>
      have h_lt : h W s i < θ i := by
        by_contra h_not_lt
        push_neg at h_not_lt
        by_cases h_eq : h W s i = θ i
        · have : s' i = s i := by
            simp only [s', update, Function.update]
            simp [h_eq]
          exact h_ne this
        · have h_gt : h W s i > θ i := lt_of_le_of_ne h_not_lt (Ne.symm h_eq)
          have : s' i = 1 := by
            simp only [s', update, Function.update]
            simp [h_gt]
          exact h_ne (by rw [this, h_s1])
      have h_s'0 : s' i = 0 := by
        simp only [s', update, Function.update]
        simp [h_lt]
      rw [h_s'0, h_s1]
      norm_num
      linarith
  dsimp [s'] at h_goal
  exact h_goal

/-- Terminaison : aucune suite infinie de mises à jour changeant l'état n'existe -/
theorem termination :
    ¬ ∃ (seq : ℕ → (Fin N → ℝ)),
      (∀ t, IsBinary (seq t)) ∧
      (∀ t, ∃ j, seq (t + 1) = update W θ j (seq t) ∧ seq (t + 1) ≠ seq t) := by
  rintro ⟨seq, hbin, hstep⟩
  have h_desc_gen : ∀ a n, E W θ (seq (a + n + 1)) < E W θ (seq a) := by
    intro a n
    induction n with
    | zero =>
      rcases hstep a with ⟨j, hupd, hch⟩
      have hch' : update W θ j (seq a) ≠ seq a := by
        intro h_eq; apply hch; rw [hupd, h_eq]
      rw [hupd]
      exact descent (seq a) (hbin a) j hch'
    | succ n ih =>
      have h1 : E W θ (seq (a + n + 1 + 1)) < E W θ (seq (a + n + 1)) := by
        rcases hstep (a + n + 1) with ⟨j, hupd, hch⟩
        have hch' : update W θ j (seq (a + n + 1)) ≠ seq (a + n + 1) := by
          intro h_eq; apply hch; rw [hupd, h_eq]
        rw [hupd]
        exact descent (seq (a + n + 1)) (hbin (a + n + 1)) j hch'
      exact lt_trans h1 ih
  have h_inj : Function.Injective seq := by
    intro a b hab
    by_contra h_ne
    cases lt_or_gt_of_ne h_ne with
    | inl hlt =>
      have : ∃ n, b = a + n + 1 := by use b - a - 1; omega
      rcases this with ⟨n, rfl⟩
      have h_desc := h_desc_gen a n
      exact lt_irrefl _ (hab ▸ h_desc)
    | inr hgt =>
      have : ∃ n, a = b + n + 1 := by use a - b - 1; omega
      rcases this with ⟨n, rfl⟩
      have h_desc := h_desc_gen b n
      exact lt_irrefl _ (hab.symm ▸ h_desc)
  let S := {s : Fin N → ℝ | IsBinary s}
  have h_finite : Set.Finite S := by
    let f : (Fin N → Bool) → (Fin N → ℝ) := fun s i => if s i then 1 else 0
    have h_sub : S ⊆ Set.range f := by
      intro s hs
      classical
      let b : Fin N → Bool := fun i => if s i = 1 then true else false
      refine ⟨b, ?_⟩
      funext i
      have := hs i
      cases this with
      | inl h0 => dsimp [b, f]; simp [h0]
      | inr h1 => dsimp [b, f]; simp [h1]
    have h_dom_fin : Finite (Fin N → Bool) := inferInstance
    have h_range_fin : Set.Finite (Set.range f) := Set.finite_range f
    exact Set.Finite.subset h_range_fin h_sub
  have h_range : Set.range seq ⊆ S := by
    intro x hx
    rcases hx with ⟨t, rfl⟩
    exact hbin t
  have h_fin : Set.Finite (Set.range seq) := Set.Finite.subset h_finite h_range
  have h_inf : Set.Infinite (Set.range seq) := Set.infinite_range_of_injective h_inj
  exact h_inf h_fin

end Hopfield

open Hopfield

/-- Théorème 7.5 (descente) : toute mise à jour qui change l'état d'un neurone fait strictement
    décroître E. La dynamique atteint donc un état stable en un nombre fini de pas. -/
theorem enonce (N : ℕ) (W : HopfieldWeights N) (θ : Fin N → ℝ) :
  (∀ (s : Fin N → ℝ), IsBinary s → ∀ i, update W θ i s ≠ s → E W θ (update W θ i s) < E W θ s)
  ∧ (¬ ∃ (seq : ℕ → (Fin N → ℝ)),
      (∀ t, IsBinary (seq t)) ∧
      (∀ t, ∃ j, seq (t + 1) = update W θ j (seq t) ∧ seq (t + 1) ≠ seq t)) := by
  constructor
  · intro s hs i hchange
    exact descent s hs i hchange
  · exact termination (W := W) (θ := θ)