import Mathlib

noncomputable section

/-- La fonction sigmoïde standard σ(x) = 1/(1 + e^{-x}). -/
def sigmoid (x : ℝ) : ℝ := 1 / (1 + Real.exp (-x))

lemma sigmoid_continuous : Continuous sigmoid := by
  have hcont_denom : Continuous (fun x : ℝ => 1 + Real.exp (-x)) :=
    Continuous.add continuous_const (Continuous.comp continuous_exp continuous_neg)
  have hdenom_ne_zero : ∀ x : ℝ, 1 + Real.exp (-x) ≠ 0 := by
    intro x
    have hpos : 0 < Real.exp (-x) := Real.exp_pos (-x)
    linarith
  unfold sigmoid
  exact Continuous.div continuous_const hcont_denom hdenom_ne_zero

/-- La fonction échelon H : H(x) = 1 si x ≥ 1/2, 0 sinon. -/
def H (x : ℝ) : ℝ := if x ≥ (1 : ℝ) / 2 then 1 else 0

/-- Paramètres d'un réseau à une couche cachée de N neurones sigmoïdes.
    Le réseau calcule G(x) = Σᵢ cᵢ σ(aᵢx + bᵢ) + c₀. -/
structure SigmoidNet where
  N : ℕ
  a : Fin N → ℝ
  b : Fin N → ℝ
  c : Fin N → ℝ
  c₀ : ℝ

/-- Fonction calculée par le réseau. -/
def SigmoidNet.eval (net : SigmoidNet) (x : ℝ) : ℝ :=
  (∑ i : Fin net.N, net.c i * sigmoid (net.a i * x + net.b i)) + net.c₀

/-- Un réseau sigmoïde fini calcule une fonction continue. -/
lemma SigmoidNet.continuous_eval (net : SigmoidNet) : Continuous (net.eval) := by
  unfold eval
  refine Continuous.add ?_ continuous_const
  apply continuous_finset_sum
  intro i _
  refine Continuous.mul continuous_const ?_
  refine Continuous.comp sigmoid_continuous ?_
  refine Continuous.add ?_ continuous_const
  exact Continuous.mul continuous_const continuous_id

/-- Proposition (chap. 10) : La fonction échelon H ne peut être représentée exactement
    sur [0,1] par un réseau fini à activations sigmoïdes strictes. -/
theorem enonce : ¬ ∃ (net : SigmoidNet), ∀ x ∈ Set.Icc (0 : ℝ) 1, net.eval x = H x := by
  rintro ⟨net, hnet⟩
  -- Si un tel réseau existait, H serait continue sur [0,1] car égale à net.eval (continue).
  have hnet_cont : ContinuousOn net.eval (Set.Icc (0 : ℝ) 1) :=
    net.continuous_eval.continuousOn
  have hH_cont : ContinuousOn H (Set.Icc (0 : ℝ) 1) := by
    refine ContinuousOn.congr hnet_cont ?_
    intro x hx
    exact (hnet x hx).symm
  -- Or H n'est pas continue en x = 1/2 dans [0,1].
  have h_half : (1 : ℝ) / 2 ∈ Set.Icc (0 : ℝ) 1 := ⟨by norm_num, by norm_num⟩
  have hH_within : ContinuousWithinAt H (Set.Icc (0 : ℝ) 1) ((1 : ℝ) / 2) :=
    hH_cont _ h_half
  -- Contradiction par la définition ε-δ de la continuité.
  have hε : (1 : ℝ) / 2 > 0 := by norm_num
  have := Metric.continuousWithinAt_iff.mp hH_within ((1 : ℝ) / 2) hε
  obtain ⟨δ, δpos, hδ⟩ := this
  -- Point témoin x = 1/2 - min(δ, 1) / 2, dans [0,1] et à distance < δ de 1/2.
  let δ' : ℝ := min δ 1
  have δ'pos : 0 < δ' := lt_min δpos (by norm_num)
  have δ'leδ : δ' ≤ δ := min_le_left _ _
  have δ'le1 : δ' ≤ 1 := min_le_right _ _
  let x : ℝ := (1 : ℝ) / 2 - δ' / 2
  have hx_ge : 0 ≤ x := by dsimp [x]; linarith [δ'le1]
  have hx_le : x ≤ 1 := by dsimp [x]; linarith [δ'pos]
  have hx_lt : x < (1 : ℝ) / 2 := by dsimp [x]; linarith [δ'pos]
  have hx_in : x ∈ Set.Icc (0 : ℝ) 1 := ⟨hx_ge, hx_le⟩
  have hx_dist : dist x ((1 : ℝ) / 2) < δ := by
    have hdist : dist x ((1 : ℝ) / 2) = δ' / 2 := by
      rw [Real.dist_eq, abs_of_nonpos]
      · dsimp [x]; ring
      · dsimp [x]; linarith
    rw [hdist]
    linarith [δ'leδ, δ'pos]
  -- H(x) = 0 car x < 1/2 ; H(1/2) = 1.
  have hHx : H x = 0 := by
    rw [H]
    split_ifs with h
    · exfalso; linarith [hx_lt]
    · rfl
  have hH_half : H ((1 : ℝ) / 2) = 1 := by
    rw [H]
    norm_num
  -- La continuité imposerait dist (H x) (H (1/2)) < 1/2, soit 1 < 1/2 : absurde.
  have h_contra := hδ hx_in hx_dist
  rw [hHx, hH_half, Real.dist_eq] at h_contra
  norm_num at h_contra
  linarith