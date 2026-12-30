import Mathlib

inductive Tree where
  | leaf : Tree
  | node : Tree → Tree → Tree

def Tree.size : Tree → ℕ
  | .leaf => 1
  | .node l r => 1 + l.size + r.size

inductive NodeChildren (Node : Type) where
  | zero : NodeChildren Node
  | one : Node → NodeChildren Node
  | two : Node → Node → NodeChildren Node

structure DAG (Node : Type) where
  root : Node
  children : Node → NodeChildren Node
  depth_of : Node → ℕ
  child_depth_lt : ∀ n,
    match children n with
    | .zero => True
    | .one l => depth_of l < depth_of n
    | .two l r => depth_of l < depth_of n ∧ depth_of r < depth_of n

def unfoldNode {Node : Type}
  (children : Node → NodeChildren Node)
  (depth_of : Node → ℕ)
  (child_depth_lt : ∀ n,
    match children n with
    | .zero => True
    | .one l => depth_of l < depth_of n
    | .two l r => depth_of l < depth_of n ∧ depth_of r < depth_of n)
  : ℕ → Node → Tree
  | 0, _ => .leaf
  | d' + 1, n =>
    match children n with
    | .zero => .leaf
    | .one l => .node (unfoldNode children depth_of child_depth_lt d' l) .leaf
    | .two l r => .node (unfoldNode children depth_of child_depth_lt d' l)
                        (unfoldNode children depth_of child_depth_lt d' r)

def DAG.unfold {Node : Type} (dag : DAG Node) : Tree :=
  unfoldNode dag.children dag.depth_of dag.child_depth_lt
    (dag.depth_of dag.root) dag.root

theorem unfoldNode_size_le {Node : Type}
  (children : Node → NodeChildren Node)
  (depth_of : Node → ℕ)
  (child_depth_lt : ∀ n,
    match children n with
    | .zero => True
    | .one l => depth_of l < depth_of n
    | .two l r => depth_of l < depth_of n ∧ depth_of r < depth_of n)
  : ∀ (d : ℕ) (n : Node), depth_of n ≤ d →
    (unfoldNode children depth_of child_depth_lt d n).size ≤ 2^(d+1) - 1 := by
  intro d
  induction d with
  | zero =>
    intro n hn
    simp [unfoldNode, Tree.size]
  | succ d' ih =>
    intro n hn
    simp only [unfoldNode]
    generalize h : children n = cn
    cases cn with
    | zero =>
      simp [Tree.size]
      have hpow : 2^(d'+2) ≥ 2 := by
        apply Nat.pow_le_pow_of_le_right <;> omega
      omega
    | one l =>
      simp [Tree.size]
      have hl : depth_of l < depth_of n := by
        have hcdl := child_depth_lt n
        rw [h] at hcdl
        exact hcdl
      have hl_le : depth_of l ≤ d' := by omega
      have h_l : (unfoldNode children depth_of child_depth_lt d' l).size ≤ 2^(d'+1) - 1 :=
        ih l hl_le
      have hpow : 2^(d'+2) = 2 * 2^(d'+1) := by
        rw [show d' + 2 = (d' + 1) + 1 by omega, Nat.pow_succ, mul_comm]
      have hpow2 : 2^(d'+1) ≥ 2 := by
        apply Nat.pow_le_pow_of_le_right <;> omega
      omega
    | two l r =>
      simp [Tree.size]
      have hlr : depth_of l < depth_of n ∧ depth_of r < depth_of n := by
        have hcdl := child_depth_lt n
        rw [h] at hcdl
        exact hcdl
      have hl_le : depth_of l ≤ d' := by omega
      have hr_le : depth_of r ≤ d' := by omega
      have h_l : (unfoldNode children depth_of child_depth_lt d' l).size ≤ 2^(d'+1) - 1 :=
        ih l hl_le
      have h_r : (unfoldNode children depth_of child_depth_lt d' r).size ≤ 2^(d'+1) - 1 :=
        ih r hr_le
      have hpow : 2^(d'+2) = 2 * 2^(d'+1) := by
        rw [show d' + 2 = (d' + 1) + 1 by omega, Nat.pow_succ, mul_comm]
      omega

theorem enonce {Node : Type} (dag : DAG Node) :
  (dag.unfold).size ≤ 2^(dag.depth_of dag.root + 1) - 1 := by
  unfold DAG.unfold
  exact unfoldNode_size_le dag.children dag.depth_of dag.child_depth_lt
    (dag.depth_of dag.root) dag.root (le_refl _)