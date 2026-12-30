import Mathlib

open Finset

variable {n : ℕ}

noncomputable section

/-- Énergie de Hopfield : E(s) = -1/2 ∑_{i,j} w_{ij} s_i s_j + ∑_i θ_i s_i -/
def energy (w : Fin n → Fin n → ℝ) (θ : Fin n → ℝ) (s : Fin n → ℝ) : ℝ :=
  -(1/2 : ℝ) * ∑ i, ∑ j, w i j * s i * s j + ∑ i, θ i * s i

/-- Champ local h_i = ∑_j w_{ij} s_j -/
def localField (w : Fin n → Fin n → ℝ) (s : Fin n → ℝ) (i : Fin n) : ℝ :=
  ∑ j, w i j * s j

/-- État binaire : chaque neurone vaut +1 ou -1 -/
def IsBinary (s : Fin n → ℝ) : Prop := ∀ i, s i = 1 ∨ s i = -1

/-- Retournement d'un seul neurone : s' = s sauf s'_i = -s_i -/
def flipNeuron (s : Fin n → ℝ) (i : Fin n) : Fin n → ℝ :=
  fun j => if j = i then -s i else s j

@[simp] lemma flipNeuron_same (s : Fin n → ℝ) (i : Fin n) : flipNeuron s i i = -s i := by
  simp [flipNeuron]

@[simp] lemma flipNeuron_ne (s : Fin n → ℝ) {i j : Fin n} (h : j ≠ i) : flipNeuron s i j = s j := by
  simp [flipNeuron, h]

/-- État stable pour la dynamique asynchrone stricte de Hopfield :
    aucun neurone n'a intérêt à se retourner. -/
def HopfieldStable (w : Fin n → Fin n → ℝ) (θ : Fin n → ℝ) (s : Fin n → ℝ) : Prop :=
  ∀ i : Fin n, s i * (localField w s i - θ i) ≥ 0

/-- Lemme auxiliaire : si δ est nul partout sauf en i, ∑_j δ_j f_j = δ_i f_i -/
lemma sum_delta (δ : Fin n → ℝ) (f : Fin n → ℝ) (i : Fin n)
    (hδ : ∀ j, j ≠ i → δ j = 0) :
    ∑ j, δ j * f j = δ i * f i := by
  calc
    ∑ j : Fin n, δ j * f j = ∑ j in (univ : Finset (Fin n)), δ j * f j := by simp
    _ = δ i * f i := by
      apply sum_eq_single i
      · intro j hj hji
        rw [hδ j hji]
        simp
      · intro hi
        simp at hi

/-- Formule clé : ΔE = 2 s_i (h_i - θ_i) quand on retourne le neurone i.
    Preuve : on pose δ_j = s'_j - s_j (nul sauf δ_i = -2s_i), puis on décompose
    ΔQ = ∑_{j,k} w_{jk}(s'_j s'_k - s_j s_k) en trois termes via
    (s_j+δ_j)(s_k+δ_k) - s_j s_k = δ_j s_k + s_j δ_k + δ_j δ_k. -/
lemma delta_energy (w : Fin n → Fin n → ℝ) (θ : Fin n → ℝ) (s : Fin n → ℝ) (i : Fin n)
    (hw_symm : ∀ i j, w i j = w j i)
    (hw_diag : ∀ i, w i i = 0) :
    energy w θ (flipNeuron s i) - energy w θ s = 2 * s i * (localField w s i - θ i) := by
  let s' := flipNeuron s i
  let δ : Fin n → ℝ := fun j => s' j - s j
  have hδ_i : δ i = -2 * s i := by
    dsimp [δ, s']
    simp
    ring
  have hδ_ne (j : Fin n) (hj : j ≠ i) : δ j = 0 := by
    dsimp [δ, s']
    simp [hj]

  -- Terme 1 : ∑_{j,k} w_{jk} δ_j s_k = δ_i ∑_k w_{ik} s_k = -2 s_i h_i
  have hT1 : ∑ j, ∑ k, w j k * δ j * s k = -2 * s i * localField w s i := by
    calc
      ∑ j, ∑ k, w j k * δ j * s k = ∑ j, δ j * ∑ k, w j k * s k := by
        apply sum_congr rfl; intro j _; rw [← mul_sum]
        apply sum_congr rfl; intro k _; ring
      _ = δ i * ∑ k, w i k * s k := by apply sum_delta; exact hδ_ne
      _ = -2 * s i * localField w s i := by rw [hδ_i]; unfold localField; ring

  -- Terme 2 : ∑_{j,k} w_{jk} s_j δ_k = δ_i ∑_j s_j w_{ji} = -2 s_i h_i (par symétrie)
  have hT2 : ∑ j, ∑ k, w j k * s j * δ k = -2 * s i * localField w s i := by
    calc
      ∑ j, ∑ k, w j k * s j * δ k = ∑ j, s j * ∑ k, w j k * δ k := by
        apply sum_congr rfl; intro j _; rw [← mul_sum]
        apply sum_congr rfl; intro k _; ring
      _ = ∑ j, s j * (w j i * δ i) := by
        apply sum_congr rfl; intro j _
        have h_inner : ∑ k, w j k * δ k = w j i * δ i := by
          have h_comm : ∑ k, w j k * δ k = ∑ k, δ k * w j k := by
            apply sum_congr rfl; intro k _; ring
          rw [h_comm]
          have : ∑ k, δ k * w j k = δ i * w j i := by apply sum_delta; exact hδ_ne
          rw [this]; ring
        rw [h_inner]
      _ = δ i * ∑ j, s j * w j i := by
        rw [← mul_sum]; apply sum_congr rfl; intro j _; ring
      _ = -2 * s i * ∑ j, w i j * s j := by
        rw [hδ_i]
        have h_sym : ∑ j, s j * w j i = ∑ j, w i j * s j := by
          apply sum_congr rfl; intro j _; rw [hw_symm]; ring
        rw [h_sym]; ring
      _ = -2 * s i * localField w s i := by unfold localField; ring

  -- Terme 3 : ∑_{j,k} w_{jk} δ_j δ_k = δ_i² w_{ii} = 0 (diagonale nulle)
  have hT3 : ∑ j, ∑ k, w j k * δ j * δ k = 0 := by
    calc
      ∑ j, ∑ k, w j k * δ j * δ k = ∑ j, δ j * ∑ k, w j k * δ k := by
        apply sum_congr rfl; intro j _; rw [← mul_sum]
        apply sum_congr rfl; intro k _; ring
      _ = ∑ j, δ j * (w j i * δ i) := by
        apply sum_congr rfl; intro j _
        have h_inner : ∑ k, w j k * δ k = w j i * δ i := by
          have h_comm : ∑ k, w j k * δ k = ∑ k, δ k * w j k := by
            apply sum_congr rfl; intro k _; ring
          rw [h_comm]
          have : ∑ k, δ k * w j k = δ i * w j i := by apply sum_delta; exact hδ_ne
          rw [this]; ring
        rw [h_inner]
      _ = δ i * ∑ j, δ j * w j i := by
        rw [← mul_sum]; apply sum_congr rfl; intro j _; ring
      _ = δ i * (δ i * w i i) := by
        have : ∑ j, δ j * w j i = δ i * w i i := by apply sum_delta; exact hδ_ne
        rw [this]; ring
      _ = 0 := by rw [hw_diag i]; ring

  -- ΔQ = T1 + T2 + T3 = -4 s_i h_i
  have h_deltaQ : (∑ j, ∑ k, w j k * s' j * s' k) - (∑ j, ∑ k, w j k * s j * s k) =
      -4 * s i * localField w s i := by
    calc
      (∑ j, ∑ k, w j k * s' j * s' k) - (∑ j, ∑ k, w j k * s j * s k) =
          ∑ j, (∑ k, w j k * s' j * s' k - ∑ k, w j k * s j * s k) := by
        rw [← sum_sub_distrib]
      _ = ∑ j, ∑ k, (w j k * s' j * s' k - w j k * s j * s k) := by
        apply sum_congr rfl; intro j _; rw [← sum_sub_distrib]
      _ = ∑ j, ∑ k, w j k * (s' j * s' k - s j * s k) := by
        apply sum_congr rfl; intro j _
        apply sum_congr rfl; intro k _; ring
      _ = ∑ j, ∑ k, (w j k * δ j * s k + w j k * s j * δ k + w j k * δ j * δ k) := by
        apply sum_congr rfl; intro j _
        apply sum_congr rfl; intro k _
        have hj : s' j = s j + δ j := by dsimp [δ]; ring
        have hk : s' k = s k + δ k := by dsimp [δ]; ring
        rw [hj, hk]; ring
      _ = ∑ j, ((∑ k, w j k * δ j * s k) + (∑ k, w j k * s j * δ k) + (∑ k, w j k * δ j * δ k)) := by
        apply sum_congr rfl; intro j _
        calc
          ∑ k, (w j k * δ j * s k + w j k * s j * δ k + w j k * δ j * δ k) =
              ∑ k, (w j k * δ j * s k + (w j k * s j * δ k + w j k * δ j * δ k)) := by
            apply sum_congr rfl; intro k _; ring
          _ = (∑ k, w j k * δ j * s k) + ∑ k, (w j k * s j * δ k + w j k * δ j * δ k) := by
            rw [sum_add_distrib]
          _ = (∑ k, w j k * δ j * s k) + ((∑ k, w j k * s j * δ k) + ∑ k, w j k * δ j * δ k) := by
            rw [sum_add_distrib]
          _ = (∑ k, w j k * δ j * s k) + (∑ k, w j k * s j * δ k) + (∑ k, w j k * δ j * δ k) := by
            rw [← add_assoc]
      _ = (∑ j, ∑ k, w j k * δ j * s k) +
          (∑ j, ∑ k, w j k * s j * δ k) +
          (∑ j, ∑ k, w j k * δ j * δ k) := by
        calc
          ∑ j, ((∑ k, w j k * δ j * s k) + (∑ k, w j k * s j * δ k) + (∑ k, w j k * δ j * δ k)) =
              ∑ j, ((∑ k, w j k * δ j * s k) + ((∑ k, w j k * s j * δ k) + (∑ k, w j k * δ j * δ k))) := by
            apply sum_congr rfl; intro j _; ring
          _ = (∑ j, ∑ k, w j k * δ j * s k) +
              ∑ j, ((∑ k, w j k * s j * δ k) + (∑ k, w j k * δ j * δ k)) := by
            rw [sum_add_distrib]
          _ = (∑ j, ∑ k, w j k * δ j * s k) +
              ((∑ j, ∑ k, w j k * s j * δ k) + ∑ j, ∑ k, w j k * δ j * δ k) := by
            rw [sum_add_distrib]
          _ = (∑ j, ∑ k, w j k * δ j * s k) +
              (∑ j, ∑ k, w j k * s j * δ k) +
              (∑ j, ∑ k, w j k * δ j * δ k) := by
            rw [← add_assoc]
      _ = -4 * s i * localField w s i := by rw [hT1, hT2, hT3]; ring

  -- ΔL = partie linéaire : ∑_j θ_j δ_j = θ_i (-2 s_i) = -2 θ_i s_i
  have h_lin : (∑ j, θ j * s' j) - (∑ j, θ j * s j) = -2 * θ i * s i := by
    calc
      (∑ j, θ j * s' j) - (∑ j, θ j * s j) = ∑ j, (θ j * s' j - θ j * s j) := by
        rw [← sum_sub_distrib]
      _ = ∑ j, θ j * δ j := by
        apply sum_congr rfl; intro j _; dsimp [δ]; ring
      _ = δ i * θ i := by apply sum_delta; exact hδ_ne
      _ = -2 * θ i * s i := by rw [hδ_i]; ring

  -- Assemblage : ΔE = -1/2 ΔQ + ΔL = -1/2(-4 s_i h_i) + (-2 θ_i s_i) = 2 s_i (h_i - θ_i)
  calc
    energy w θ s' - energy w θ s =
        (-(1/2 : ℝ) * ∑ j, ∑ k, w j k * s' j * s' k + ∑ j, θ j * s' j) -
        (-(1/2 : ℝ) * ∑ j, ∑ k, w j k * s j * s k + ∑ j, θ j * s j) := by
      dsimp [energy]
    _ = -(1/2 : ℝ) * ((∑ j, ∑ k, w j k * s' j * s' k) - ∑ j, ∑ k, w j k * s j * s k) +
        ((∑ j, θ j * s' j) - ∑ j, θ j * s j) := by ring
    _ = -(1/2 : ℝ) * (-4 * s i * localField w s i) + (-2 * θ i * s i) := by
      rw [h_deltaQ, h_lin]
    _ = 2 * s i * (localField w s i - θ i) := by ring

/-- Lemme 7.6 : Un état est stable ssi aucun retournement d'un seul neurone
    ne diminue strictement E. Immédiat par la formule ΔE = 2sᵢ(hᵢ - θᵢ). -/
theorem enonce (w : Fin n → Fin n → ℝ) (θ : Fin n → ℝ) (s : Fin n → ℝ)
    (hw_symm : ∀ i j, w i j = w j i)
    (hw_diag : ∀ i, w i i = 0)
    (_hs_bin : IsBinary s) :
    HopfieldStable w θ s ↔ ∀ i, energy w θ (flipNeuron s i) - energy w θ s ≥ 0 := by
  constructor
  · -- stable → minimum local
    intro h_stable i
    have hi := h_stable i
    rw [delta_energy w θ s i hw_symm hw_diag]
    have : (2 : ℝ) * s i * (localField w s i - θ i) = 2 * (s i * (localField w s i - θ i)) := by ring
    rw [this]
    exact mul_nonneg (by norm_num) hi
  · -- minimum local → stable
    intro h_min i
    specialize h_min i
    rw [delta_energy w θ s i hw_symm hw_diag] at h_min
    have : s i * (localField w s i - θ i) = (1/2 : ℝ) * (2 * s i * (localField w s i - θ i)) := by ring
    rw [this]
    exact mul_nonneg (by norm_num) h_min

end