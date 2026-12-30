import Mathlib

/-- Représentation d'un neurone à seuil avec des entrées indexées par un type α -/
structure ThresholdNeuron (α : Type) where
  weights : α → ℝ
  threshold : ℝ

/-- Évaluation d'un neurone à seuil -/
def evaluateNeuron {α : Type} [Fintype α] (neuron : ThresholdNeuron α) (input : α → ℝ) : ℝ :=
  if (∑ i, neuron.weights i * input i) ≥ neuron.threshold then 1 else 0

/-- Réseau de neurones à deux couches (une couche cachée et un neurone de sortie) -/
structure TwoLayerNetwork (n : ℕ) (Idx : Type) where
  hidden_layer : Idx → ThresholdNeuron (Fin n)
  output_neuron : ThresholdNeuron Idx

/-- Évaluation du réseau à deux couches -/
def evaluateNetwork {n : ℕ} [Fintype (Fin n)] {Idx : Type} [Fintype Idx] (net : TwoLayerNetwork n Idx) (input : Fin n → ℝ) : ℝ :=
  let hidden_outputs : Idx → ℝ := fun j => evaluateNeuron (net.hidden_layer j) input
  evaluateNeuron net.output_neuron hidden_outputs

/-- Conversion d'un booléen en réel (0 ou 1) -/
def toReal (b : Bool) : ℝ := if b then 1 else 0

/-- Conversion d'un booléen en signe (-1 ou 1) -/
def toSign (b : Bool) : ℝ := if b then 1 else -1

lemma toReal_eq (b : Bool) : toReal b = (toSign b + 1) / 2 := by
  cases b <;> simp [toReal, toSign]

lemma toSign_mul_le_one (a x : Bool) : toSign a * toSign x ≤ 1 := by
  cases a <;> cases x <;> simp [toSign] <;> norm_num

/-- Construction d'un neurone minterme pour une assignation a -/
def buildMintermNeuron (n : ℕ) (a : Fin n → Bool) : ThresholdNeuron (Fin n) :=
  { weights := fun i => toSign (a i),
    threshold := ∑ i, toReal (a i) }

/-- Construction du neurone de sortie (OU global) -/
def buildOutputNeuron (Idx : Type) [Fintype Idx] : ThresholdNeuron Idx :=
  { weights := fun _ => 1,
    threshold := 1 }

/-- Construction du réseau complet pour une fonction f -/
def buildNetwork (n : ℕ) (f : (Fin n → Bool) → Bool) : TwoLayerNetwork n {x : Fin n → Bool // f x = true} :=
  let S := {x : Fin n → Bool // f x = true}
  let hidden_layer : S → ThresholdNeuron (Fin n) := fun a => buildMintermNeuron n a.val
  let output_neuron : ThresholdNeuron S := buildOutputNeuron S
  { hidden_layer, output_neuron }

/-- Lemme : un neurone minterme s'active ssi l'entrée correspond exactement à a -/
lemma minterm_neuron_correct (n : ℕ) (a x : Fin n → Bool) :
  evaluateNeuron (buildMintermNeuron n a) (fun i => toReal (x i)) = if (∀ i, x i = a i) then 1 else 0 := by
  simp only [evaluateNeuron, buildMintermNeuron]
  let S_sum := ∑ i : Fin n, toSign (a i) * toSign (x i)
  have h_sum_expr : ∑ i : Fin n, toSign (a i) * toReal (x i) = (S_sum + ∑ i : Fin n, toSign (a i)) / 2 := by
    calc
      _ = ∑ i : Fin n, toSign (a i) * ((toSign (x i) + 1) / 2) := by congr; ext i; rw [toReal_eq]
      _ = ∑ i : Fin n, (toSign (a i) * toSign (x i) + toSign (a i)) / 2 := by congr; ext i; ring
      _ = (∑ i : Fin n, (toSign (a i) * toSign (x i) + toSign (a i))) / 2 := by rw [Finset.sum_div]
      _ = (S_sum + ∑ i : Fin n, toSign (a i)) / 2 := by congr; rw [Finset.sum_add_distrib]
  have h_thresh_expr : ∑ i : Fin n, toReal (a i) = (n + ∑ i : Fin n, toSign (a i)) / 2 := by
    calc
      _ = ∑ i : Fin n, (toSign (a i) + 1) / 2 := by congr; ext i; rw [toReal_eq]
      _ = (∑ i : Fin n, (toSign (a i) + 1)) / 2 := by rw [Finset.sum_div]
      _ = (∑ i : Fin n, toSign (a i) + ∑ i : Fin n, (1 : ℝ)) / 2 := by congr; rw [Finset.sum_add_distrib]
      _ = (n + ∑ i : Fin n, toSign (a i)) / 2 := by congr; simp [Finset.sum_const, Finset.card_fin]; ring
  rw [h_sum_expr, h_thresh_expr]
  have h_bound : S_sum ≤ n := by
    calc
      S_sum = ∑ i : Fin n, toSign (a i) * toSign (x i) := rfl
      _ ≤ ∑ i : Fin n, (1 : ℝ) := by
        apply Finset.sum_le_sum
        intro i _
        exact toSign_mul_le_one (a i) (x i)
      _ = n := by simp [Finset.sum_const, Finset.card_fin]
  split_ifs with h_ge
  · have h_S_sum : S_sum ≥ n := by linarith
    have h_S_sum_eq : S_sum = n := by linarith
    have h_eq : ∀ i, x i = a i := by
      intro i
      have h_i : toSign (a i) * toSign (x i) = 1 := by
        by_contra h_neq
        have h_lt : toSign (a i) * toSign (x i) < 1 := by
          cases a i <;> cases x i <;> simp [toSign] at h_neq ⊢ <;> norm_num <;> linarith
        have h_sum_lt : S_sum < n := by
          calc
            S_sum = ∑ j : Fin n, toSign (a j) * toSign (x j) := rfl
            _ = (∑ j in (Finset.univ \ {i}), toSign (a j) * toSign (x j)) + toSign (a i) * toSign (x i) := by
              rw [← Finset.insert_erase (Finset.mem_univ i)]
              rw [Finset.sum_insert (Finset.not_mem_erase i _)]
              ring
            _ < (∑ j in (Finset.univ \ {i}), (1 : ℝ)) + 1 := by
              apply add_lt_add_of_le_of_lt
              · apply Finset.sum_le_sum; intro j _; exact toSign_mul_le_one (a j) (x j)
              · exact h_lt
            _ = (n - 1) + 1 := by
              simp [Finset.sum_const, Finset.card_erase_of_mem (Finset.mem_univ i)]
              <;> ring_nf <;> norm_cast <;> ring
            _ = n := by ring
        linarith
      cases a i <;> cases x i <;> simp [toSign] at h_i ⊢ <;> norm_num at h_i
    simp [h_eq]
  · have h_S_sum : S_sum < n := by linarith
    have h_neq : ¬ (∀ i, x i = a i) := by
      intro h_eq
      have h_S_sum_eq : S_sum = n := by
        calc
          S_sum = ∑ i : Fin n, toSign (a i) * toSign (x i) := rfl
          _ = ∑ i : Fin n, 1 := by congr; ext i; rw [h_eq i]; simp [toSign]; cases a i <;> simp <;> norm_num
          _ = n := by simp [Finset.sum_const, Finset.card_fin]
      linarith
    simp [h_neq]

/-- Lemme : le neurone de sortie fait un OU global -/
lemma output_neuron_correct {Idx : Type} [Fintype Idx] (hidden_outputs : Idx → ℝ) 
  (h_range : ∀ j, hidden_outputs j = 0 ∨ hidden_outputs j = 1) :
  evaluateNeuron (buildOutputNeuron Idx) hidden_outputs = if (∃ j, hidden_outputs j = 1) then 1 else 0 := by
  simp only [evaluateNeuron, buildOutputNeuron]
  split_ifs with h_sum
  · have h_exists : ∃ j, hidden_outputs j = 1 := by
      by_contra h_none
      push_neg at h_none
      have h_all_zero : ∀ j, hidden_outputs j = 0 := by
        intro j
        cases h_range j with
        | inl h0 => exact h0
        | inr h1 => contradiction
      have h_sum_zero : ∑ j : Idx, 1 * hidden_outputs j = 0 := by
        simp [h_all_zero]
      linarith
    simp [h_exists]
  · have h_none : ¬ (∃ j, hidden_outputs j = 1) := by
      intro h_exists
      obtain ⟨j, hj⟩ := h_exists
      have h_nonneg : ∀ k, 0 ≤ 1 * hidden_outputs k := by
        intro k
        cases h_range k <;> simp_all <;> linarith
      have h_sum_ge : ∑ k : Idx, 1 * hidden_outputs k ≥ 1 * hidden_outputs j := by
        apply Finset.single_le_sum (fun k _ => h_nonneg k) (Finset.mem_univ j)
      have h_final : ∑ k : Idx, 1 * hidden_outputs k ≥ 1 := by
        simpa [hj] using h_sum_ge
      linarith
    simp [h_none]

/-- Théorème principal : Universalité de la profondeur 2 avec largeur exponentielle -/
theorem enonce (n : ℕ) (f : (Fin n → Bool) → Bool) :
  ∃ (Idx : Type) (_ : Fintype Idx) (net : TwoLayerNetwork n Idx), 
    (∀ x : Fin n → Bool, 
      evaluateNetwork net (fun i => toReal (x i)) = toReal (f x)) ∧
    Fintype.card Idx ≤ 2^n := by
  let Idx := {x : Fin n → Bool // f x = true}
  use Idx, inferInstance
  use buildNetwork n f
  constructor
  · intro x
    simp only [evaluateNetwork, buildNetwork]
    let hidden_outputs : Idx → ℝ := fun a => evaluateNeuron (buildMintermNeuron n a.val) (fun i => toReal (x i))
    have h_hidden : ∀ a : Idx, hidden_outputs a = if (∀ i, x i = a.val i) then 1 else 0 := by
      intro a
      simp only [hidden_outputs]
      exact minterm_neuron_correct n a.val x
    have h_range : ∀ a : Idx, hidden_outputs a = 0 ∨ hidden_outputs a = 1 := by
      intro a
      rw [h_hidden a]
      split_ifs <;> simp
    rw [output_neuron_correct hidden_outputs h_range]
    have h_equiv : (∃ a : Idx, hidden_outputs a = 1) ↔ f x = true := by
      constructor
      · rintro ⟨a, ha⟩
        rw [h_hidden a] at ha
        split_ifs at ha with h_eq
        · have h_x_eq : x = a.val := by ext i; exact h_eq i
          rw [h_x_eq]
          exact a.property
        · contradiction
      · intro hf
        use ⟨x, hf⟩
        rw [h_hidden ⟨x, hf⟩]
        split_ifs with h_eq
        · rfl
        · contradiction
    simp [toReal, h_equiv]
  · simp only
    let incl : {x : Fin n → Bool // f x = true} → (Fin n → Bool) := fun a => a.val
    have h_inj : Function.Injective incl := fun a b h => Subtype.ext h
    have h_card : Fintype.card {x : Fin n → Bool // f x = true} ≤ Fintype.card (Fin n → Bool) := 
      Fintype.card_le_of_injective incl h_inj
    have h_total : Fintype.card (Fin n → Bool) = 2^n := by
      simp [Fintype.card_fun, Fintype.card_fin, Fintype.card_bool]
    linarith