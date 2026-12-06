import Mathlib

-- Circuit booléen sur {∧, ∨, ¬} à fan-in ≤ 2
inductive Circuit (n : Nat) where
  | var : Fin n → Circuit n
  | and : Circuit n → Circuit n → Circuit n
  | or : Circuit n → Circuit n → Circuit n
  | not : Circuit n → Circuit n

-- Sémantique d'évaluation d'un circuit
def Circuit.eval {n : Nat} (c : Circuit n) (input : Fin n → Bool) : Bool :=
  match c with
  | var i => input i
  | and u v => (u.eval input) && (v.eval input)
  | or u v => (u.eval input) || (v.eval input)
  | not u => !(u.eval input)

-- Nombre de portes dans un circuit
def Circuit.size {n : Nat} : Circuit n → Nat
  | var _ => 0
  | and u v => 1 + u.size + v.size
  | or u v => 1 + u.size + v.size
  | not u => 1 + u.size

-- Profondeur d'un circuit
def Circuit.depth {n : Nat} : Circuit n → Nat
  | var _ => 0
  | and u v => 1 + max u.depth v.depth
  | or u v => 1 + max u.depth v.depth
  | not u => 1 + u.depth

-- Réseau de neurones à seuil avec poids dans {0,1} et seuils dans {1,2}
-- Les entrées sont indexées par Fin (2*n) : les n premières sont x_i, les n suivantes sont ¬x_i
inductive ThresholdNet (n : Nat) where
  | input : Fin (2 * n) → ThresholdNet n
  | threshold : ThresholdNet n → ThresholdNet n → Nat → ThresholdNet n
  -- threshold u v k calcule [u + v ≥ k] où k ∈ {1,2}

-- Sémantique d'évaluation d'un réseau de neurones
def ThresholdNet.eval {n : Nat} (net : ThresholdNet n) (input : Fin (2 * n) → Bool) : Bool :=
  match net with
  | input i => input i
  | threshold u v k =>
    let val := (if u.eval input then 1 else 0) + (if v.eval input then 1 else 0)
    val ≥ k

-- Nombre de neurones dans un réseau
def ThresholdNet.neuron_count {n : Nat} : ThresholdNet n → Nat
  | input _ => 0
  | threshold u v _ => 1 + u.neuron_count + v.neuron_count

-- Profondeur d'un réseau
def ThresholdNet.depth {n : Nat} : ThresholdNet n → Nat
  | input _ => 0
  | threshold u v _ => 1 + max u.depth v.depth

-- Transformation double rail : pour chaque porte g, produit (g⁺, g⁻)
def transform {n : Nat} : Circuit n → ThresholdNet n × ThresholdNet n
  | var i =>
    let pos := ThresholdNet.input ⟨i.val, by
      have h : i.val < n := i.isLt
      omega⟩
    let neg := ThresholdNet.input ⟨n + i.val, by
      have h : i.val < n := i.isLt
      omega⟩
    (pos, neg)
  | and u v =>
    let (u_pos, u_neg) := transform u
    let (v_pos, v_neg) := transform v
    let g_pos := ThresholdNet.threshold u_pos v_pos 2  -- [u⁺ + v⁺ ≥ 2]
    let g_neg := ThresholdNet.threshold u_neg v_neg 1  -- [u⁻ + v⁻ ≥ 1]
    (g_pos, g_neg)
  | or u v =>
    let (u_pos, u_neg) := transform u
    let (v_pos, v_neg) := transform v
    let g_pos := ThresholdNet.threshold u_pos v_pos 1  -- [u⁺ + v⁺ ≥ 1]
    let g_neg := ThresholdNet.threshold u_neg v_neg 2  -- [u⁻ + v⁻ ≥ 2]
    (g_pos, g_neg)
  | not u =>
    let (u_pos, u_neg) := transform u
    (u_neg, u_pos)  -- échange sans neurone

-- Entrée étendue : fournit x_i et ¬x_i
def extended_input {n : Nat} (input : Fin n → Bool) : Fin (2 * n) → Bool :=
  fun i => if i.val < n then input ⟨i.val, by omega⟩ else !input ⟨i.val - n, by omega⟩

-- Lemme auxiliaire : propriétés de l'entrée étendue
lemma extended_input_pos {n : Nat} (input : Fin n → Bool) (i : Fin n) :
    extended_input input ⟨i.val, by omega⟩ = input i := by
  simp [extended_input]
  have h : i.val < n := i.isLt
  simp [h]
  congr

lemma extended_input_neg {n : Nat} (input : Fin n → Bool) (i : Fin n) :
    extended_input input ⟨n + i.val, by omega⟩ = !input i := by
  simp [extended_input]
  have h : i.val < n := i.isLt
  have h1 : n + i.val ≥ n := by omega
  have h2 : ¬(n + i.val < n) := by omega
  simp [h2]
  congr
  omega

-- Lemme de correction de la transformation
theorem transform_correct {n : Nat} (c : Circuit n) (input : Fin n → Bool) :
    (transform c).1.eval (extended_input input) = c.eval input ∧
    (transform c).2.eval (extended_input input) = !(c.eval input) := by
  induction c with
  | var i =>
    simp [transform, ThresholdNet.eval, Circuit.eval]
    constructor
    · rw [extended_input_pos]
    · rw [extended_input_neg]
  | and u v ih_u ih_v =>
    simp [transform, ThresholdNet.eval, Circuit.eval] at *
    obtain ⟨ih_u_pos, ih_u_neg⟩ := ih_u
    obtain ⟨ih_v_pos, ih_v_neg⟩ := ih_v
    constructor
    · -- Preuve pour g⁺ = [u⁺ + v⁺ ≥ 2]
      have h1 : (if u.eval input then 1 else 0) + (if v.eval input then 1 else 0) ≥ 2 ↔
                u.eval input ∧ v.eval input := by
        cases u.eval input <;> cases v.eval input <;> simp
      simp [ih_u_pos, ih_v_pos, h1]
    · -- Preuve pour g⁻ = [u⁻ + v⁻ ≥ 1]
      have h2 : (if !u.eval input then 1 else 0) + (if !v.eval input then 1 else 0) ≥ 1 ↔
                !u.eval input ∨ !v.eval input := by
        cases u.eval input <;> cases v.eval input <;> simp
      simp [ih_u_neg, ih_v_neg, h2]
      -- Utilise De Morgan : ¬(u ∧ v) = ¬u ∨ ¬v
      simp [Bool.not_and]
  | or u v ih_u ih_v =>
    simp [transform, ThresholdNet.eval, Circuit.eval] at *
    obtain ⟨ih_u_pos, ih_u_neg⟩ := ih_u
    obtain ⟨ih_v_pos, ih_v_neg⟩ := ih_v
    constructor
    · -- Preuve pour g⁺ = [u⁺ + v⁺ ≥ 1]
      have h1 : (if u.eval input then 1 else 0) + (if v.eval input then 1 else 0) ≥ 1 ↔
                u.eval input ∨ v.eval input := by
        cases u.eval input <;> cases v.eval input <;> simp
      simp [ih_u_pos, ih_v_pos, h1]
    · -- Preuve pour g⁻ = [u⁻ + v⁻ ≥ 2]
      have h2 : (if !u.eval input then 1 else 0) + (if !v.eval input then 1 else 0) ≥ 2 ↔
                !u.eval input ∧ !v.eval input := by
        cases u.eval input <;> cases v.eval input <;> simp
      simp [ih_u_neg, ih_v_neg, h2]
      -- Utilise De Morgan : ¬(u ∨ v) = ¬u ∧ ¬v
      simp [Bool.not_or]
  | not u ih_u =>
    simp [transform, ThresholdNet.eval, Circuit.eval] at *
    obtain ⟨ih_u_pos, ih_u_neg⟩ := ih_u
    constructor
    · exact ih_u_neg
    · simp [ih_u_pos]

-- Lemme sur le nombre de neurones
theorem transform_neuron_count {n : Nat} (c : Circuit n) :
    (transform c).1.neuron_count + (transform c).2.neuron_count ≤ 2 * c.size := by
  induction c with
  | var i =>
    simp [transform, Circuit.size, ThresholdNet.neuron_count]
  | and u v ih_u ih_v =>
    simp [transform, Circuit.size, ThresholdNet.neuron_count] at *
    omega
  | or u v ih_u ih_v =>
    simp [transform, Circuit.size, ThresholdNet.neuron_count] at *
    omega
  | not u ih_u =>
    simp [transform, Circuit.size, ThresholdNet.neuron_count] at *
    omega

-- Lemme sur la profondeur
theorem transform_depth {n : Nat} (c : Circuit n) :
    max (transform c).1.depth (transform c).2.depth = c.depth := by
  induction c with
  | var i =>
    simp [transform, Circuit.depth, ThresholdNet.depth]
  | and u v ih_u ih_v =>
    simp [transform, Circuit.depth, ThresholdNet.depth] at *
    simp [ih_u, ih_v]
    omega
  | or u v ih_u ih_v =>
    simp [transform, Circuit.depth, ThresholdNet.depth] at *
    simp [ih_u, ih_v]
    omega
  | not u ih_u =>
    simp [transform, Circuit.depth, ThresholdNet.depth] at *
    simp [ih_u]
    omega

-- Énoncé principal de la proposition 16.5
theorem enonce {n : Nat} (c : Circuit n) :
    ∃ (g_pos g_neg : ThresholdNet n),
      -- Correction : calcule la même fonction et sa négation
      (∀ input, g_pos.eval (extended_input input) = c.eval input) ∧
      (∀ input, g_neg.eval (extended_input input) = !(c.eval input)) ∧
      -- Bornes structurelles
      g_pos.neuron_count + g_neg.neuron_count ≤ 2 * c.size ∧
      max g_pos.depth g_neg.depth = c.depth := by
  use (transform c).1, (transform c).2
  constructor
  · intro input
    have h := transform_correct c input
    exact h.1
  constructor
  · intro input
    have h := transform_correct c input
    exact h.2
  constructor
  · exact transform_neuron_count c
  · exact transform_depth c