import Mathlib

/-!
# Lemme L-03 : Compilation de circuits booléens en réseaux de neurones à seuil

Pour tout circuit booléen composé de portes ET (binaire), OU (binaire), NON (unaire),
il existe une compilation porte par porte en un réseau de neurones à seuil équivalent,
telle que chaque neurone calcule exactement la fonction de la porte correspondante,
avec des poids entiers dont la valeur absolue est au plus 2, et des seuils entiers
bornés (en valeur absolue par 2).
-/

/-- Circuit booléen avec portes ET binaire, OU binaire, NON unaire. -/
inductive BoolCircuit (n : ℕ)
  | var  : Fin n → BoolCircuit n
  | and2 : BoolCircuit n → BoolCircuit n → BoolCircuit n
  | or2  : BoolCircuit n → BoolCircuit n → BoolCircuit n
  | not1 : BoolCircuit n → BoolCircuit n

/-- Sémantique d'un circuit booléen. -/
def evalCircuit {n : ℕ} : BoolCircuit n → (Fin n → Bool) → Bool
  | .var i,    env => env i
  | .and2 a b, env => evalCircuit a env && evalCircuit b env
  | .or2  a b, env => evalCircuit a env || evalCircuit b env
  | .not1 a,   env => !(evalCircuit a env)

/-- Réseau de neurones à seuil (structure arborescente).
    `neuron2 w₁ n₁ w₂ n₂ θ` calcule `w₁·n₁ + w₂·n₂ ≥ θ`.
    `neuron1 w n θ` calcule `w·n ≥ θ`. -/
inductive ThresholdNet (n : ℕ)
  | input   : Fin n → ThresholdNet n
  | neuron2 : ℤ → ThresholdNet n → ℤ → ThresholdNet n → ℤ → ThresholdNet n
  | neuron1 : ℤ → ThresholdNet n → ℤ → ThresholdNet n

/-- Sémantique d'un réseau de neurones à seuil. -/
def evalNet {n : ℕ} : ThresholdNet n → (Fin n → Bool) → Bool
  | .input i, env => env i
  | .neuron2 w₁ net₁ w₂ net₂ θ, env =>
      decide (w₁ * (if evalNet net₁ env then (1 : ℤ) else 0) +
              w₂ * (if evalNet net₂ env then (1 : ℤ) else 0) ≥ θ)
  | .neuron1 w net θ, env =>
      decide (w * (if evalNet net env then (1 : ℤ) else 0) ≥ θ)

/-- Compilation porte par porte d'un circuit booléen en réseau de neurones à seuil.
    ET : poids = 1, seuil = 2 (somme ≥ 2 ssi les deux entrées sont à 1).
    OU : poids = 1, seuil = 1 (somme ≥ 1 ssi au moins une entrée est à 1).
    NON : poids = -1, seuil = 0 (-1·x ≥ 0 ssi x = 0). -/
def compile {n : ℕ} : BoolCircuit n → ThresholdNet n
  | .var i    => .input i
  | .and2 a b => .neuron2 1 (compile a) 1 (compile b) 2
  | .or2  a b => .neuron2 1 (compile a) 1 (compile b) 1
  | .not1 a   => .neuron1 (-1) (compile a) 0

/-- Prédicat : tous les poids du réseau ont |w| ≤ M. -/
def AllWeightsBounded (M : ℕ) {n : ℕ} : ThresholdNet n → Prop
  | .input _               => True
  | .neuron2 w₁ n₁ w₂ n₂ _ =>
      Int.natAbs w₁ ≤ M ∧ Int.natAbs w₂ ≤ M ∧
      AllWeightsBounded M n₁ ∧ AllWeightsBounded M n₂
  | .neuron1 w net _       =>
      Int.natAbs w ≤ M ∧ AllWeightsBounded M net

/-- Prédicat : tous les seuils du réseau ont |θ| ≤ M. -/
def AllThresholdsBounded (M : ℕ) {n : ℕ} : ThresholdNet n → Prop
  | .input _               => True
  | .neuron2 _ n₁ _ n₂ θ   =>
      Int.natAbs θ ≤ M ∧
      AllThresholdsBounded M n₁ ∧ AllThresholdsBounded M n₂
  | .neuron1 _ net θ       =>
      Int.natAbs θ ≤ M ∧ AllThresholdsBounded M net

-- Lemmes auxiliaires de sémantique pour chaque type de porte compilée
-- Forme normalisée (après simplification par `simp` de `w * (if b then 1 else 0) ≥ θ`).

private lemma and2_sem (a b : Bool) :
    decide (2 ≤ (if a = true then (1 : ℤ) else 0) + (if b = true then (1 : ℤ) else 0)) = (a && b) := by
  cases a <;> cases b <;> simp

private lemma or2_sem (a b : Bool) :
    decide (1 ≤ (if a = true then (1 : ℤ) else 0) + (if b = true then (1 : ℤ) else 0)) = (a || b) := by
  cases a <;> cases b <;> simp

private lemma not1_sem (a : Bool) :
    decide (0 ≤ if a = true then (-1 : ℤ) else 0) = !a := by
  cases a <;> simp

/-- Théorème de correction : le réseau compilé calcule la même fonction que le circuit. -/
theorem compile_correct {n : ℕ} (c : BoolCircuit n) (env : Fin n → Bool) :
    evalNet (compile c) env = evalCircuit c env := by
  induction c with
  | var i =>
      rfl
  | and2 a b iha ihb =>
      simp [compile, evalNet, evalCircuit, iha, ihb, and2_sem]
  | or2 a b iha ihb =>
      simp [compile, evalNet, evalCircuit, iha, ihb, or2_sem]
  | not1 a iha =>
      simp [compile, evalNet, evalCircuit, iha, not1_sem]

/-- Les poids de la compilation sont bornés par 2 en valeur absolue. -/
theorem compile_weights_bounded {n : ℕ} (c : BoolCircuit n) :
    AllWeightsBounded 2 (compile c) := by
  induction c with
  | var i =>
      simp [compile, AllWeightsBounded]
  | and2 a b iha ihb =>
      simp only [compile, AllWeightsBounded]
      exact ⟨by decide, by decide, iha, ihb⟩
  | or2 a b iha ihb =>
      simp only [compile, AllWeightsBounded]
      exact ⟨by decide, by decide, iha, ihb⟩
  | not1 a ih =>
      simp only [compile, AllWeightsBounded]
      exact ⟨by decide, ih⟩

/-- Les seuils de la compilation sont bornés par 2 en valeur absolue. -/
theorem compile_thresholds_bounded {n : ℕ} (c : BoolCircuit n) :
    AllThresholdsBounded 2 (compile c) := by
  induction c with
  | var i =>
      simp [compile, AllThresholdsBounded]
  | and2 a b iha ihb =>
      simp only [compile, AllThresholdsBounded]
      exact ⟨by decide, iha, ihb⟩
  | or2 a b iha ihb =>
      simp only [compile, AllThresholdsBounded]
      exact ⟨by decide, iha, ihb⟩
  | not1 a ih =>
      simp only [compile, AllThresholdsBounded]
      exact ⟨by decide, ih⟩

/-- Énoncé principal du Lemme L-03. -/
theorem enonce {n : ℕ} (c : BoolCircuit n) :
    ∃ net : ThresholdNet n,
      (∀ env : Fin n → Bool, evalNet net env = evalCircuit c env) ∧
      AllWeightsBounded 2 net ∧
      AllThresholdsBounded 2 net := by
  refine ⟨compile c, ?_, compile_weights_bounded c, compile_thresholds_bounded c⟩
  intro env
  exact compile_correct c env