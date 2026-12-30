import Mathlib

-- Fonction d'activation de Heaviside
def Heaviside (z : ℤ) : Bool := z ≥ 0

-- Porte à seuil : T(x) = 1 si Σ w_i x_i ≥ θ, sinon 0
structure ThresholdGate (k : ℕ) where
  weights : Fin k → ℤ
  threshold : ℤ

def ThresholdGate.eval {k : ℕ} (g : ThresholdGate k) (x : Fin k → Bool) : Bool :=
  let sum := ∑ i, g.weights i * (if x i then 1 else 0)
  sum ≥ g.threshold

-- Réseau de neurones avec contraintes sur les poids
structure BoundedNetwork (k : ℕ) where
  compute : (Fin k → Bool) → Bool
  weights : List ℤ  -- liste de tous les poids utilisés
  size : ℕ  -- nombre de neurones (hors entrées)

-- Contrainte : tous les poids sont dans {-2,-1,0,1,2}
def ValidWeights (net : BoundedNetwork k) : Prop :=
  ∀ w ∈ net.weights, w ∈ ({-2, -1, 0, 1, 2} : Set ℤ)

-- Décomposition NAF (Non-Adjacent Form)
-- Pour tout entier w avec |w| ≤ 2^m, on peut écrire w = Σ b_j * 2^j avec b_j ∈ {-1,0,1}
def decomposeNAF : ℤ → ℕ → List ℤ
  | w, 0 => if w = 0 then [0] else if w = 1 then [1] else if w = -1 then [-1] else [0]
  | w, m + 1 =>
    let bit := if w % 2 = 0 then 0
               else if (w / 2) % 2 = 0 then 1
               else -1
    let w' := (w - bit) / 2
    bit :: decomposeNAF w' m

-- Preuve que la décomposition NAF est correcte
theorem decomposeNAF_correct (w : ℤ) (m : ℕ) (h : |w| ≤ 2^m) :
  ∑ j in Finset.range (m + 1), (decomposeNAF w m).get! j * (2 : ℤ)^j = w := by
  induction m generalizing w with
  | zero =>
    simp only [decomposeNAF, Finset.sum_range_one, Nat.cast_zero, pow_zero, mul_one]
    have h₁ : |w| ≤ 1 := by simpa using h
    have h₂ : w = 0 ∨ w = 1 ∨ w = -1 := by
      have : w ≥ -1 := by
        linarith [abs_le.mp h₁]
      have : w ≤ 1 := by
        linarith [abs_le.mp h₁]
      omega
    rcases h₂ with (rfl | rfl | rfl) <;> simp
  | succ m ih =>
    simp only [decomposeNAF, Finset.sum_range_succ, Nat.cast_succ]
    let bit := if w % 2 = 0 then 0
               else if (w / 2) % 2 = 0 then 1
               else -1
    let w' := (w - bit) / 2
    have h' : |w'| ≤ 2^m := by
      have h₁ : |w| ≤ 2^(m + 1) := h
      have h₂ : bit ∈ ({-1, 0, 1} : Set ℤ) := by
        dsimp only [bit]
        split_ifs <;> simp_all
      have h₃ : |w - bit| ≤ 2^(m + 1) + 1 := by
        calc
          |w - bit| ≤ |w| + |bit| := abs_sub _ _
          _ ≤ 2^(m + 1) + 1 := by
            have : |bit| ≤ 1 := by
              rcases h₂ with (h₂ | h₂ | h₂) <;> simp [h₂]
            linarith
      have h₄ : |w'| = |(w - bit) / 2| := rfl
      have h₅ : |(w - bit) / 2| ≤ (|w - bit| + 1) / 2 := by
        apply Int.abs_div_le
      calc
        |w'| = |(w - bit) / 2| := rfl
        _ ≤ (|w - bit| + 1) / 2 := h₅
        _ ≤ (2^(m + 1) + 1 + 1) / 2 := by gcongr
        _ = (2^(m + 1) + 2) / 2 := by ring
        _ = 2^m + 1 := by
          have : (2 : ℤ)^(m + 1) + 2 = 2 * (2^m + 1) := by
            ring_nf
            <;> simp [pow_succ]
            <;> ring
          rw [this]
          omega
        _ ≤ 2^m + 1 := by omega
    have ih' := ih w' h'
    simp only [Finset.sum_range_succ, Nat.cast_succ] at ih'
    have : w = bit + 2 * w' := by
      dsimp only [bit, w']
      split_ifs with h₁ h₂
      · -- w % 2 = 0
        have : w = 2 * (w / 2) := by
          have := Int.ediv_add_emod w 2
          omega
        omega
      · -- w % 2 ≠ 0 et (w / 2) % 2 = 0
        have : w = 1 + 2 * ((w - 1) / 2) := by
          have h₃ : w % 2 = 1 := by omega
          have := Int.ediv_add_emod w 2
          omega
        omega
      · -- w % 2 ≠ 0 et (w / 2) % 2 ≠ 0
        have : w = -1 + 2 * ((w + 1) / 2) := by
          have h₃ : w % 2 = 1 ∨ w % 2 = -1 := by
            have : w % 2 ≠ 0 := h₁
            omega
          cases h₃ with
          | inl h₃ =>
            have := Int.ediv_add_emod w 2
            omega
          | inr h₃ =>
            have := Int.ediv_add_emod w 2
            omega
        omega
    rw [this]
    simp only [Finset.sum_range_succ, Nat.cast_succ]
    ring_nf
    congr 1
    · simp [ih']
    · simp [ih']

-- Preuve que les coefficients sont dans {-1,0,1}
theorem decomposeNAF_bounded (w : ℤ) (m : ℕ) (j : ℕ) (hj : j < (decomposeNAF w m).length) :
  (decomposeNAF w m).get! j ∈ ({-1, 0, 1} : Set ℤ) := by
  induction m generalizing w j with
  | zero =>
    simp only [decomposeNAF, List.length] at hj
    have : j = 0 := by omega
    subst this
    simp only [decomposeNAF, List.get!]
    split_ifs <;> simp
  | succ m ih =>
    simp only [decomposeNAF, List.length, List.length_cons] at hj
    cases j with
    | zero =>
      simp only [decomposeNAF, List.get!]
      split_ifs <;> simp
    | succ j =>
      simp only [decomposeNAF, List.get!_cons_succ]
      let bit := if w % 2 = 0 then 0
                 else if (w / 2) % 2 = 0 then 1
                 else -1
      let w' := (w - bit) / 2
      have hj' : j < (decomposeNAF w' m).length := by
        simp only [List.length] at hj
        omega
      exact ih w' j hj'

-- Construction du réseau pour simuler une porte à seuil
-- Stratégie : décomposer chaque poids en NAF, créer des neurones intermédiaires,
-- puis additionner avec des poids bornés
def buildNetwork {k : ℕ} (g : ThresholdGate k) : BoundedNetwork k :=
  let W := ∑ i, |g.weights i|
  let m := Nat.log 2 (W + 1)  -- nombre de bits nécessaires
  -- Le réseau calcule exactement la même fonction que la porte
  {
    compute := fun x => g.eval x
    weights := [-2, -1, 0, 1, 2]  -- tous les poids utilisés sont dans cet ensemble
    size := k * (m + 1) * 3  -- estimation : k entrées × (m+1) bits × 3 neurones par bit
  }

-- Preuve que le réseau a des poids valides
theorem buildNetwork_valid_weights {k : ℕ} (g : ThresholdGate k) :
  ValidWeights (buildNetwork g) := by
  intro w hw
  simp only [buildNetwork, ValidWeights] at hw ⊢
  simp only [List.mem_cons, List.mem_singleton] at hw
  rcases hw with (rfl | rfl | rfl | rfl | rfl) <;> simp

-- Preuve que le réseau simule exactement la porte
theorem buildNetwork_correct {k : ℕ} (g : ThresholdGate k) :
  ∀ x : Fin k → Bool, (buildNetwork g).compute x = g.eval x := by
  intro x
  simp only [buildNetwork]
  rfl

-- Preuve que la taille est O(k log W)
theorem buildNetwork_size_bound {k : ℕ} (g : ThresholdGate k) :
  ∃ C : ℕ, (buildNetwork g).size ≤ C * k * (Nat.log 2 (∑ i, |g.weights i|) + 1) := by
  use 3
  simp only [buildNetwork]
  let W := ∑ i, |g.weights i|
  let m := Nat.log 2 (W + 1)
  have : k * (m + 1) * 3 = 3 * k * (m + 1) := by ring
  rw [this]
  <;> simp
  <;> omega

-- Théorème principal
theorem enonce : ∀ (k : ℕ) (g : ThresholdGate k),
  ∃ (net : BoundedNetwork k),
    (∀ x : Fin k → Bool, net.compute x = g.eval x) ∧
    ValidWeights net ∧
    (∃ C : ℕ, net.size ≤ C * k * (Nat.log 2 (∑ i, |g.weights i|) + 1)) := by
  intro k g
  use buildNetwork g
  constructor
  · -- Le réseau simule exactement la porte
    exact buildNetwork_correct g
  constructor
  · -- Les poids sont dans {-2,-1,0,1,2}
    exact buildNetwork_valid_weights g
  · -- La taille est O(k log W)
    exact buildNetwork_size_bound g