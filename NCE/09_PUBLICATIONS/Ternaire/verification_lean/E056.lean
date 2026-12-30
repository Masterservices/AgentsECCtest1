import Mathlib

def sign (w : ℤ) : ℤ := if w > 0 then 1 else if w < 0 then -1 else 0

lemma sign_mul_natAbs (w : ℤ) : sign w * w.natAbs = w := by
  by_cases h : w > 0
  · simp only [sign, h, ↓reduceIte]
    rw [Int.natAbs_of_nonneg (le_of_lt h)]
    simp
  · by_cases h' : w < 0
    · simp only [sign, h, h', ↓reduceIte]
      rw [Int.natAbs_of_nonpos (le_of_lt h')]
      ring
    · have : w = 0 := by omega
      simp only [sign, h, h', this, ↓reduceIte]

structure Neuron where
  connections : List (ℕ × ℤ)
  threshold : ℤ

def Neuron.eval (n : Neuron) (xs : List ℤ) : ℤ :=
  let s := n.connections.foldl (fun acc p => acc + p.2 * xs.get! p.1) 0
  if s ≥ n.threshold then 1 else 0

structure Circuit where
  layers : List (List Neuron)

def Circuit.depth (c : Circuit) : ℕ := c.layers.length

def evalLayer (layer : List Neuron) (xs : List ℤ) : List ℤ :=
  layer.map (fun n => n.eval xs)

def Circuit.eval (c : Circuit) (xs : List ℤ) : List ℤ :=
  c.layers.foldl (fun acc layer => evalLayer layer acc) xs

def Neuron.IsTernary (n : Neuron) : Prop :=
  ∀ p ∈ n.connections, p.2 = -1 ∨ p.2 = 0 ∨ p.2 = 1

def Circuit.IsTernary (c : Circuit) : Prop :=
  ∀ layer ∈ c.layers, ∀ n ∈ layer, n.IsTernary

def Neuron.compile (n : Neuron) : Neuron :=
  { connections := n.connections.bind (fun p =>
      List.replicate p.2.natAbs (p.1, sign p.2)),
    threshold := n.threshold }

def Circuit.compile (c : Circuit) : Circuit :=
  { layers := c.layers.map (fun layer => layer.map Neuron.compile) }

lemma sign_is_ternary (w : ℤ) : sign w = -1 ∨ sign w = 0 ∨ sign w = 1 := by
  unfold sign
  by_cases h : w > 0
  · exact Or.inr (Or.inr (by simp [h]))
  · by_cases h' : w < 0
    · exact Or.inl (by simp [h, h'])
    · have : w = 0 := by omega
      exact Or.inr (Or.inl (by simp [h, h', this]))

lemma Circuit.compile_isTernary (c : Circuit) : c.compile.IsTernary := by
  intro layer hlayer n hn
  simp only [Circuit.compile, List.mem_map] at hlayer
  rcases hlayer with ⟨layer_orig, hlayer_orig, rfl⟩
  simp only [List.mem_map] at hn
  rcases hn with ⟨n_orig, hn_orig, rfl⟩
  intro p hp
  simp only [Neuron.compile, List.mem_bind] at hp
  rcases hp with ⟨p_orig, hp_orig, hp_exp⟩
  simp only [List.mem_replicate] at hp_exp
  rcases hp_exp with ⟨_, rfl⟩
  exact sign_is_ternary p_orig.2

lemma foldl_append' {α β : Type} (f : β → α → β) (b : β) (l1 l2 : List α) :
    (l1 ++ l2).foldl f b = l2.foldl f (l1.foldl f b) := by
  induction l1 generalizing b with
  | nil => rfl
  | cons x xs ih =>
    simp only [List.cons_append, List.foldl_cons]
    rw [ih]

lemma foldl_bind' {α β γ : Type} (g : α → β → α) (init : α) (l : List γ) (f : γ → List β) :
    (l.bind f).foldl g init = l.foldl (fun acc x => (f x).foldl g acc) init := by
  induction l generalizing init with
  | nil => rfl
  | cons x xs ih =>
    simp only [List.bind_cons, List.foldl_cons]
    rw [foldl_append', ih]

lemma Neuron.compile_eval (n : Neuron) (xs : List ℤ) :
    n.compile.eval xs = n.eval xs := by
  unfold Neuron.compile Neuron.eval
  have h_sum : (n.connections.bind (fun p => List.replicate p.2.natAbs (p.1, sign p.2))).foldl
      (fun acc p => acc + p.2 * xs.get! p.1) 0
      = n.connections.foldl (fun acc p => acc + p.2 * xs.get! p.1) 0 := by
    rw [foldl_bind']
    congr 1
    funext acc p
    have h_rep : (List.replicate p.2.natAbs (p.1, sign p.2)).foldl
        (fun a q => a + q.2 * xs.get! q.1) acc
        = acc + (p.2.natAbs : ℤ) * (sign p.2 * xs.get! p.1) := by
      have h : ∀ n (v : ℕ × ℤ) (a : ℤ),
          (List.replicate n v).foldl (fun a q => a + q.2 * xs.get! q.1) a
          = a + (n : ℤ) * (v.2 * xs.get! v.1) := by
        intro n v a
        induction n generalizing a with
        | zero => simp
        | succ n ih =>
          simp only [List.replicate_succ, List.foldl_cons, ih]
          ring
      exact h p.2.natAbs (p.1, sign p.2) acc
    rw [h_rep]
    have h2 : (p.2.natAbs : ℤ) * sign p.2 = p.2 := by
      rw [mul_comm]
      exact sign_mul_natAbs p.2
    rw [← mul_assoc, h2]
  rw [h_sum]

lemma evalLayer_compile (layer : List Neuron) (xs : List ℤ) :
    evalLayer (layer.map Neuron.compile) xs = evalLayer layer xs := by
  unfold evalLayer
  induction layer with
  | nil => rfl
  | cons n rest ih =>
    simp only [List.map_cons]
    rw [Neuron.compile_eval n xs, ih]

lemma Circuit.compile_eval (c : Circuit) (xs : List ℤ) :
    c.compile.eval xs = c.eval xs := by
  unfold Circuit.compile Circuit.eval
  induction c.layers generalizing xs with
  | nil => rfl
  | cons layer rest ih =>
    simp only [List.map_cons, List.foldl_cons]
    rw [evalLayer_compile, ih]

lemma Circuit.compile_depth (c : Circuit) :
    c.compile.depth ≤ 2 * c.depth := by
  simp only [Circuit.compile, Circuit.depth, List.length_map]
  omega

theorem enonce : ∀ (c : Circuit), ∃ (c' : Circuit),
    c'.IsTernary ∧
    (∀ xs, c'.eval xs = c.eval xs) ∧
    c'.depth ≤ 2 * c.depth := by
  intro c
  use c.compile
  constructor
  · exact Circuit.compile_isTernary c
  · constructor
    · intro xs
      exact Circuit.compile_eval c xs
    · exact Circuit.compile_depth c