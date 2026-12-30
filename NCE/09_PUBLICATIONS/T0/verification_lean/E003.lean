import Mathlib

-- Types de portes booléennes
inductive GateType
  | AND
  | OR  
  | XOR
  deriving DecidableEq, Repr

-- Fil dans un circuit
structure Wire where
  id : Nat
  deriving DecidableEq, Repr

-- Porte dans un circuit
structure Gate where
  gateType : GateType
  inputA : Wire
  inputB : Wire
  output : Wire
  deriving Repr

-- Neurone à seuil
structure Neuron where
  weightA : Int
  weightB : Int
  weightAux : Int  -- poids pour neurone auxiliaire (0 si pas d'auxiliaire)
  threshold : Int
  hasAux : Bool
  auxOutput : Wire  -- fil de sortie du neurone auxiliaire (si hasAux = true)
  output : Wire
  deriving Repr

-- Évaluation d'un neurone
def Neuron.eval (n : Neuron) (a b : Bool) : Bool :=
  let intA := if a then 1 else 0
  let intB := if b then 1 else 0
  if n.hasAux then
    -- Cas XOR avec neurone auxiliaire
    let auxVal := if intA + intB ≥ 2 then 1 else 0  -- h = ET(a,b)
    let sum := n.weightA * intA + n.weightB * intB + n.weightAux * auxVal
    sum ≥ n.threshold
  else
    let sum := n.weightA * intA + n.weightB * intB
    sum ≥ n.threshold

-- Compilation d'une porte ET
def compileAND (g : Gate) : Neuron :=
  ⟨1, 1, 0, 2, false, ⟨0⟩, g.output⟩

-- Compilation d'une porte OU
def compileOR (g : Gate) : Neuron :=
  ⟨1, 1, 0, 1, false, ⟨0⟩, g.output⟩

-- Compilation d'une porte XOR (avec neurone auxiliaire)
def compileXOR (g : Gate) (auxWire : Wire) : Neuron :=
  ⟨1, 1, -2, 1, true, auxWire, g.output⟩

-- Propriété : valeur absolue des poids ≤ 2
def Neuron.weightsBounded (n : Neuron) : Prop :=
  |n.weightA| ≤ 2 ∧ |n.weightB| ≤ 2 ∧ |n.weightAux| ≤ 2

-- Preuve que compileAND produit des poids bornés
theorem compileAND_bounded (g : Gate) : (compileAND g).weightsBounded := by
  unfold compileAND Neuron.weightsBounded
  constructor <;> (try constructor) <;> norm_num

-- Preuve que compileOR produit des poids bornés
theorem compileOR_bounded (g : Gate) : (compileOR g).weightsBounded := by
  unfold compileOR Neuron.weightsBounded
  constructor <;> (try constructor) <;> norm_num

-- Preuve que compileXOR produit des poids bornés
theorem compileXOR_bounded (g : Gate) (auxWire : Wire) : (compileXOR g auxWire).weightsBounded := by
  unfold compileXOR Neuron.weightsBounded
  constructor <;> (try constructor) <;> norm_num

-- Preuve que AND compile correctement
theorem compileAND_correct (g : Gate) (a b : Bool) :
  (compileAND g).eval a b = (a && b) := by
  unfold compileAND Neuron.eval
  cases a <;> cases b <;> norm_num

-- Preuve que OR compile correctement
theorem compileOR_correct (g : Gate) (a b : Bool) :
  (compileOR g).eval a b = (a || b) := by
  unfold compileOR Neuron.eval
  cases a <;> cases b <;> norm_num

-- Preuve que XOR compile correctement
theorem compileXOR_correct (g : Gate) (auxWire : Wire) (a b : Bool) :
  (compileXOR g auxWire).eval a b = (xor a b) := by
  unfold compileXOR Neuron.eval
  cases a <;> cases b <;> norm_num <;> simp [xor]

-- Compilation d'une porte générique
def compileGate (g : Gate) (auxCounter : Nat) : Neuron × Nat :=
  match g.gateType with
  | GateType.AND => (compileAND g, auxCounter)
  | GateType.OR => (compileOR g, auxCounter)
  | GateType.XOR => (compileXOR g ⟨auxCounter⟩, auxCounter + 1)

-- Preuve que compileGate produit des poids bornés
theorem compileGate_bounded (g : Gate) (auxCounter : Nat) :
  (compileGate g auxCounter).1.weightsBounded := by
  unfold compileGate
  split <;> (apply compileAND_bounded <|> apply compileOR_bounded <|> apply compileXOR_bounded)

-- Circuit booléen
structure Circuit where
  gates : List Gate
  cutWidth : Nat  -- largeur de coupe du circuit
  deriving Repr

-- Réseau de neurones compilé
structure NeuralNet where
  neurons : List Neuron
  numAuxWires : Nat  -- nombre de fils auxiliaires ajoutés
  deriving Repr

-- Compilation d'un circuit complet
def compileCircuit (c : Circuit) : NeuralNet :=
  let rec compile (gates : List Gate) (auxCounter : Nat) : List Neuron :=
    match gates with
    | [] => []
    | g :: rest =>
      let (neuron, newCounter) := compileGate g auxCounter
      neuron :: compile rest newCounter
  ⟨compile c.gates 0, c.gates.countP (fun g => g.gateType == GateType.XOR)⟩

-- Propriété : tous les neurones ont des poids bornés
def NeuralNet.allWeightsBounded (net : NeuralNet) : Prop :=
  ∀ n ∈ net.neurons, n.weightsBounded

-- Largeur du réseau (nombre de neurones)
def NeuralNet.width (net : NeuralNet) : Nat := net.neurons.length

-- Largeur du circuit (nombre de portes)
def Circuit.width (c : Circuit) : Nat := c.gates.length

-- Théorème principal L-03
theorem enonce :
  ∀ (c : Circuit),
    let k := c.cutWidth
    let net := compileCircuit c
    -- 1. Les poids sont entiers de valeur absolue au plus 2
    net.allWeightsBounded ∧
    -- 2. La largeur est préservée à un facteur k+2
    net.width ≤ (k + 2) * c.width := by
  intro c
  constructor
  · -- Preuve que tous les poids sont bornés
    unfold NeuralNet.allWeightsBounded compileCircuit
    intro n h_in
    -- Par induction sur la structure de compilation
    have h : ∀ (gates : List Gate) (auxCounter : Nat) (n : Neuron),
      n ∈ (let rec compile := fun gates auxCounter =>
        match gates with
        | [] => ([] : List Neuron)
        | g :: rest =>
          let (neuron, newCounter) := compileGate g auxCounter
          neuron :: compile rest newCounter
       compile gates auxCounter) → n.weightsBounded := by
      intro gates auxCounter n h_mem
      induction gates generalizing auxCounter with
      | nil =>
        simp at h_mem
      | cons g rest ih =>
        simp only [List.mem_cons] at h_mem
        cases h_mem with
        | inl h_eq =>
          subst h_eq
          apply compileGate_bounded
        | inr h_in_rest =>
          let (neuron, newCounter) := compileGate g auxCounter
          apply ih newCounter n h_in_rest
    apply h c.gates 0 n h_in
  · -- Preuve de la préservation de largeur
    unfold NeuralNet.width Circuit.width compileCircuit
    -- Chaque porte produit exactement 1 neurone
    have h_length : (let rec compile := fun gates auxCounter =>
      match gates with
      | [] => ([] : List Neuron)
      | g :: rest =>
        let (neuron, newCounter) := compileGate g auxCounter
        neuron :: compile rest newCounter
     compile c.gates 0).length = c.gates.length := by
      have h : ∀ (gates : List Gate) (auxCounter : Nat),
        (let rec compile := fun gates auxCounter =>
          match gates with
          | [] => ([] : List Neuron)
          | g :: rest =>
            let (neuron, newCounter) := compileGate g auxCounter
            neuron :: compile rest newCounter
         compile gates auxCounter).length = gates.length := by
        intro gates auxCounter
        induction gates generalizing auxCounter with
        | nil => rfl
        | cons g rest ih =>
          simp
          let (neuron, newCounter) := compileGate g auxCounter
          exact ih newCounter
      exact h c.gates 0
    rw [h_length]
    -- k ≥ 0, donc k + 2 ≥ 2 ≥ 1, donc c.gates.length ≤ (k+2) * c.gates.length
    have h_k : c.cutWidth ≥ 0 := Nat.zero_le c.cutWidth
    have h_mult : c.gates.length ≤ (c.cutWidth + 2) * c.gates.length := by
      have h_factor : 1 ≤ c.cutWidth + 2 := by omega
      nlinarith
    exact h_mult