import Mathlib

/-! ## Formule (arbre binaire) -/

inductive Formula (α : Type)
| leaf : α → Formula α
| gate : (Bool → Bool → Bool) → Formula α → Formula α → Formula α

def Formula.eval {α : Type} : Formula α → (α → Bool) → Bool
| Formula.leaf a, env => env a
| Formula.gate op l r, env => op (l.eval env) (r.eval env)

def Formula.leafCount {α : Type} : Formula α → ℕ
| Formula.leaf _ => 1
| Formula.gate _ l r => l.leafCount + r.leafCount

def Formula.nodeCount {α : Type} : Formula α → ℕ
| Formula.leaf _ => 1
| Formula.gate _ l r => 1 + l.nodeCount + r.nodeCount

@[simp] lemma Formula.eval_leaf {α} (a : α) (env) :
  (Formula.leaf a).eval env = env a := rfl
@[simp] lemma Formula.eval_gate {α} (op l r env) :
  (Formula.gate op l r : Formula α).eval env = op (l.eval env) (r.eval env) := rfl
@[simp] lemma Formula.leafCount_leaf {α} (a : α) :
  (Formula.leaf a : Formula α).leafCount = 1 := rfl
@[simp] lemma Formula.leafCount_gate {α} (op l r) :
  (Formula.gate op l r : Formula α).leafCount = l.leafCount + r.leafCount := rfl
@[simp] lemma Formula.nodeCount_leaf {α} (a : α) :
  (Formula.leaf a : Formula α).nodeCount = 1 := rfl
@[simp] lemma Formula.nodeCount_gate {α} (op l r) :
  (Formula.gate op l r : Formula α).nodeCount = 1 + l.nodeCount + r.nodeCount := rfl

/-! ## Circuit (DAG topologiquement ordonné, fan-in ≤ 2) -/

inductive CNode (n k : ℕ) : Type
| input : Fin n → CNode n k
| gate  : (Bool → Bool → Bool) → Fin k → Fin k → CNode n k

structure Circuit (n : ℕ) where
  k      : ℕ
  node   : Fin k → CNode n k
  output : Fin k
  topo   : ∀ (i : Fin k) (op i1 i2),
    node i = CNode.gate n k op i1 i2 → (i1 : ℕ) < (i : ℕ) ∧ (i2 : ℕ) < (i : ℕ)

variable {n : ℕ}

/-- Profondeur d'un nœud (longueur du plus long chemin vers une entrée) -/
def Circuit.depth_at (c : Circuit n) : (i : Fin c.k) → ℕ
| i => match h : c.node i with
  | CNode.input _    => 0
  | CNode.gate _ i1 i2 =>
    max (Circuit.depth_at c i1) (Circuit.depth_at c i2) + 1
termination_by i.val
decreasing_by
  · exact (c.topo i _ i1 i2 h).1
  · exact (c.topo i _ i1 i2 h).2

def Circuit.depth (c : Circuit n) : ℕ := c.depth_at c.output

/-- Dépliage d'un nœud en formule -/
def Circuit.unfold_at (c : Circuit n) : (i : Fin c.k) → Formula (Fin n)
| i => match h : c.node i with
  | CNode.input a    => Formula.leaf a
  | CNode.gate op i1 i2 =>
    Formula.gate op (Circuit.unfold_at c i1) (Circuit.unfold_at c i2)
termination_by i.val
decreasing_by
  · exact (c.topo i _ i1 i2 h).1
  · exact (c.topo i _ i1 i2 h).2

def Circuit.unfold (c : Circuit n) : Formula (Fin n) := c.unfold_at c.output

/-- Évaluation sémantique directe d'un nœud -/
def Circuit.eval_at (c : Circuit n) (env : Fin n → Bool) : (i : Fin c.k) → Bool
| i => match h : c.node i with
  | CNode.input a    => env a
  | CNode.gate op i1 i2 =>
    op (Circuit.eval_at c env i1) (Circuit.eval_at c env i2)
termination_by i.val
decreasing_by
  · exact (c.topo i _ i1 i2 h).1
  · exact (c.topo i _ i1 i2 h).2

def Circuit.eval (c : Circuit n) (env : Fin n → Bool) : Bool :=
  c.eval_at env c.output

/-! ## Lemmes de réduction -/

lemma Circuit.unfold_at_input (c : Circuit n) (i : Fin c.k) {a}
    (h : c.node i = CNode.input n c.k a) :
    c.unfold_at i = Formula.leaf a := by
  unfold Circuit.unfold_at; rw [h]; rfl

lemma Circuit.unfold_at_gate (c : Circuit n) (i : Fin c.k) {op i1 i2}
    (h : c.node i = CNode.gate n c.k op i1 i2) :
    c.unfold_at i = Formula.gate op (c.unfold_at i1) (c.unfold_at i2) := by
  unfold Circuit.unfold_at; rw [h]; rfl

lemma Circuit.depth_at_input (c : Circuit n) (i : Fin c.k) {a}
    (h : c.node i = CNode.input n c.k a) :
    c.depth_at i = 0 := by
  unfold Circuit.depth_at; rw [h]; rfl

lemma Circuit.depth_at_gate (c : Circuit n) (i : Fin c.k) {op i1 i2}
    (h : c.node i = CNode.gate n c.k op i1 i2) :
    c.depth_at i = max (c.depth_at i1) (c.depth_at i2) + 1 := by
  unfold Circuit.depth_at; rw [h]; rfl

lemma Circuit.eval_at_input (c : Circuit n) (i : Fin c.k) (env) {a}
    (h : c.node i = CNode.input n c.k a) :
    c.eval_at env i = env a := by
  unfold Circuit.eval_at; rw [h]; rfl

lemma Circuit.eval_at_gate (c : Circuit n) (i : Fin c.k) (env) {op i1 i2}
    (h : c.node i = CNode.gate n c.k op i1 i2) :
    c.eval_at env i = op (c.eval_at env i1) (c.eval_at env i2) := by
  unfold Circuit.eval_at; rw [h]; rfl

/-! ## Arithmétique auxiliaire -/

private lemma two_pow_add_self (d : ℕ) : 2^d + 2^d = 2^(d+1) := by
  rw [← two_mul, mul_comm, ← Nat.pow_succ]

private lemma node_arith (x : ℕ) (hx : 1 ≤ x) :
    1 + (x - 1) + (x - 1) = x + x - 1 := by
  have h1 : 1 + (x - 1) = x := by
    rw [Nat.add_comm, Nat.succ_pred_eq_of_pos (by omega)]
  rw [h1]
  obtain ⟨y, rfl⟩ : ∃ y, x = y + 1 :=
    ⟨x - 1, (Nat.sub_add_cancel hx).symm⟩
  simp [Nat.add_assoc, Nat.add_sub_cancel]

/-! ## Préservation de la sémantique -/

theorem Circuit.unfold_at_eval (c : Circuit n) (env : Fin n → Bool) (i : Fin c.k) :
    (c.unfold_at i).eval env = c.eval_at env i := by
  generalize hnode : c.node i = nd
  cases nd with
  | input a =>
    rw [Circuit.unfold_at_input c i hnode, Circuit.eval_at_input c i env hnode]
  | gate op i1 i2 =>
    have htopo := c.topo i op i1 i2 hnode
    rw [Circuit.unfold_at_gate c i hnode, Circuit.eval_at_gate c i env hnode]
    simp [Formula.eval]
    rw [Circuit.unfold_at_eval c env i1, Circuit.unfold_at_eval c env i2]
termination_by i.val
decreasing_by
  · exact htopo.1
  · exact htopo.2

theorem Circuit.unfold_eval (c : Circuit n) (env : Fin n → Bool) :
    c.eval env = (c.unfold).eval env := by
  rw [Circuit.eval, Circuit.unfold, ← Circuit.unfold_at_eval]

/-! ## Bornes sur la taille du dépliage -/

theorem Circuit.unfold_at_leafCount_le (c : Circuit n) (i : Fin c.k) (d : ℕ)
    (hd : c.depth_at i ≤ d) : (c.unfold_at i).leafCount ≤ 2^d := by
  induction d generalizing i with
  | zero =>
    have h_eq : c.depth_at i = 0 := Nat.le_antisymm hd (Nat.zero_le _)
    generalize hnode : c.node i = nd
    cases nd with
    | input a =>
      rw [Circuit.unfold_at_input c i hnode]
      simp
    | gate op i1 i2 =>
      have : c.depth_at i = max (c.depth_at i1) (c.depth_at i2) + 1 :=
        Circuit.depth_at_gate c i hnode
      omega
  | succ d' ih =>
    generalize hnode : c.node i = nd
    cases nd with
    | input a =>
      rw [Circuit.unfold_at_input c i hnode]
      simp
      exact Nat.one_le_pow _ 2 (by norm_num)
    | gate op i1 i2 =>
      rw [Circuit.unfold_at_gate c i hnode]
      simp
      have hdepth : c.depth_at i = max (c.depth_at i1) (c.depth_at i2) + 1 :=
        Circuit.depth_at_gate c i hnode
      rw [hdepth] at hd
      have hmax : max (c.depth_at i1) (c.depth_at i2) ≤ d' :=
        Nat.le_of_succ_le_succ hd
      have hd1 : c.depth_at i1 ≤ d' :=
        Nat.le_trans (Nat.le_max_left _ _) hmax
      have hd2 : c.depth_at i2 ≤ d' :=
        Nat.le_trans (Nat.le_max_right _ _) hmax
      calc
        (c.unfold_at i1).leafCount + (c.unfold_at i2).leafCount
          ≤ 2^d' + 2^d' := Nat.add_le_add (ih i1 hd1) (ih i2 hd2)
        _ = 2^(d'+1) := two_pow_add_self d'

theorem Circuit.unfold_at_nodeCount_le (c : Circuit n) (i : Fin c.k) (d : ℕ)
    (hd : c.depth_at i ≤ d) : (c.unfold_at i).nodeCount ≤ 2^(d+1) - 1 := by
  induction d generalizing i with
  | zero =>
    have h_eq : c.depth_at i = 0 := Nat.le_antisymm hd (Nat.zero_le _)
    generalize hnode : c.node i = nd
    cases nd with
    | input a =>
      rw [Circuit.unfold_at_input c i hnode]
      simp
    | gate op i1 i2 =>
      have : c.depth_at i = max (c.depth_at i1) (c.depth_at i2) + 1 :=
        Circuit.depth_at_gate c i hnode
      omega
  | succ d' ih =>
    generalize hnode : c.node i = nd
    cases nd with
    | input a =>
      rw [Circuit.unfold_at_input c i hnode]
      simp
      have : 2 ≤ 2^(d'+2) := by
        calc 2 = 2^1 := by rfl
             _ ≤ 2^(d'+2) := Nat.pow_le_pow_of_le_right (by norm_num) (by omega)
      omega
    | gate op i1 i2 =>
      rw [Circuit.unfold_at_gate c i hnode]
      simp
      have hdepth : c.depth_at i = max (c.depth_at i1) (c.depth_at i2) + 1 :=
        Circuit.depth_at_gate c i hnode
      rw [hdepth] at hd
      have hmax : max (c.depth_at i1) (c.depth_at i2) ≤ d' :=
        Nat.le_of_succ_le_succ hd
      have hd1 : c.depth_at i1 ≤ d' :=
        Nat.le_trans (Nat.le_max_left _ _) hmax
      have hd2 : c.depth_at i2 ≤ d' :=
        Nat.le_trans (Nat.le_max_right _ _) hmax
      have h1 := ih i1 hd1
      have h2 := ih i2 hd2
      have hle : 1 ≤ 2^(d'+1) :=
        Nat.succ_le_of_lt (Nat.pow_pos (by norm_num))
      calc
        1 + (c.unfold_at i1).nodeCount + (c.unfold_at i2).nodeCount
          ≤ 1 + (2^(d'+1) - 1) + (2^(d'+1) - 1) := by
            exact Nat.add_le_add (Nat.add_le_add (Nat.le_refl 1) h1) h2
        _ = 2^(d'+1) + 2^(d'+1) - 1 := node_arith _ hle
        _ = 2^(d'+2) - 1 := by rw [two_pow_add_self]

/-! ## Théorème principal (Proposition 16.3) -/

theorem enonce {n : ℕ} (c : Circuit n) (d : ℕ) (hd : c.depth ≤ d) :
    (c.unfold).leafCount ≤ 2^d ∧
    (c.unfold).nodeCount ≤ 2^(d+1) - 1 ∧
    ∀ env : Fin n → Bool, c.eval env = (c.unfold).eval env := by
  have hd' : c.depth_at c.output ≤ d := by
    simpa [Circuit.depth] using hd
  exact ⟨
    c.unfold_at_leafCount_le c.output d hd',
    c.unfold_at_nodeCount_le c.output d hd',
    fun env => c.unfold_eval env⟩