import Mathlib

inductive Trit where
  | F | I | T
  deriving DecidableEq, Fintype

def Trit.neg : Trit → Trit
  | F => T
  | I => I
  | T => F

def Trit.min : Trit → Trit → Trit
  | F, _ => F
  | _, F => F
  | I, _ => I
  | _, I => I
  | T, T => T

def Trit.max : Trit → Trit → Trit
  | T, _ => T
  | _, T => T
  | I, _ => I
  | _, I => I
  | F, F => F

def Trit.J_T : Trit → Trit
  | T => T
  | _ => F

def Trit.J_I : Trit → Trit
  | I => T
  | _ => F

inductive Term (n : Nat) where
  | var (i : Fin n)
  | neg (t : Term n)
  | min (t1 t2 : Term n)
  | max (t1 t2 : Term n)
  | j_T (t : Term n)
  | j_I (t : Term n)

def Term.eval {n : Nat} : Term n → (Fin n → Trit) → Trit
  | var i, env => env i
  | neg t, env => Trit.neg (t.eval env)
  | min t1 t2, env => Trit.min (t1.eval env) (t2.eval env)
  | max t1 t2, env => Trit.max (t1.eval env) (t2.eval env)
  | j_T t, env => Trit.J_T (t.eval env)
  | j_I t, env => Trit.J_I (t.eval env)

def is_classical_closed {n : Nat} (f : (Fin n → Trit) → Trit) : Prop :=
  ∀ x, f x = Trit.I → ∃ i, x i = Trit.I

def J_for {n : Nat} (v : Trit) (t : Term n) : Term n :=
  match v with
  | Trit.F => Term.j_T (Term.neg t)
  | Trit.I => Term.j_I t
  | Trit.T => Term.j_T t

lemma eval_J_for {n : Nat} (v : Trit) (t : Term n) (x : Fin n → Trit) :
    (J_for v t).eval x = if t.eval x = v then Trit.T else Trit.F := by
  cases v <;> simp [J_for, Term.eval, Trit.neg, Trit.J_T, Trit.J_I] <;>
  cases t.eval x <;> simp [Trit.J_T, Trit.J_I, Trit.neg]

def list_of_fin (n : Nat) : List (Fin n) :=
  List.map (fun i => ⟨i, by omega⟩) (List.range n)

lemma list_of_fin_mem {n : Nat} (i : Fin n) : i ∈ list_of_fin n := by
  simp [list_of_fin, List.mem_map]
  exact ⟨i.val, by simp [List.mem_range], rfl⟩

def build_indicator {n : Nat} (hn : n > 0) (a : Fin n → Trit) : List (Fin n) → Term n
  | [] => Term.var ⟨0, hn⟩
  | [i] => J_for (a i) (Term.var i)
  | i :: is => Term.min (J_for (a i) (Term.var i)) (build_indicator hn a is)

lemma min_if_and {P Q : Prop} [Decidable P] [Decidable Q] :
    Trit.min (if P then Trit.T else Trit.F) (if Q then Trit.T else Trit.F) =
    if P ∧ Q then Trit.T else Trit.F := by
  by_cases hP : P <;> by_cases hQ : Q <;> simp [hP, hQ, Trit.min]

lemma eval_build_indicator_aux {n : Nat} (hn : n > 0) (a : Fin n → Trit) (l : List (Fin n)) (x : Fin n → Trit)
    (h_nonempty : l ≠ []) :
    (build_indicator hn a l).eval x = if (∀ i ∈ l, x i = a i) then Trit.T else Trit.F := by
  induction l with
  | nil => contradiction
  | cons i is ih =>
    cases is with
    | nil =>
      simp [build_indicator, eval_J_for]
      congr
      funext j
      simp
    | cons j is' =>
      simp [build_indicator, eval_J_for]
      have h_nonempty_is : is ≠ [] := by intro h; simp [h] at *
      have ih' := ih h_nonempty_is
      rw [ih']
      rw [min_if_and]
      congr
      constructor
      · rintro ⟨hi, hrest⟩ k hk
        simp at hk
        cases hk with
        | inl h => rw [h]; exact hi
        | inr h => exact hrest k h
      · intro hall
        constructor
        · exact hall i (by simp)
        · intro k hk
          exact hall k (by simp [hk])

lemma eval_build_indicator {n : Nat} (hn : n > 0) (a : Fin n → Trit) (x : Fin n → Trit) :
    (build_indicator hn a (list_of_fin n)).eval x = if x = a then Trit.T else Trit.F := by
  have h_nonempty : list_of_fin n ≠ [] := by
    intro h
    have h_len := List.length_eq_zero.mpr h
    simp [list_of_fin] at h_len
    omega
  have h_aux := eval_build_indicator_aux hn a (list_of_fin n) x h_nonempty
  rw [h_aux]
  congr
  funext i
  have hi : i ∈ list_of_fin n := list_of_fin_mem i
  simp [hi]

def term_for {n : Nat} (f : (Fin n → Trit) → Trit) (a : Fin n → Trit) (hn : n > 0)
    (hfc : is_classical_closed f) : Term n :=
  let ind := build_indicator hn a (list_of_fin n)
  match f a with
  | Trit.T => ind
  | Trit.F => Term.min ind (Term.neg ind)
  | Trit.I =>
    let j := Classical.choose (hfc a rfl)
    Term.min ind (Term.var j)

lemma eval_term_for {n : Nat} (f : (Fin n → Trit) → Trit) (a : Fin n → Trit) (hn : n > 0)
    (hfc : is_classical_closed f) (x : Fin n → Trit) :
    (term_for f a hn hfc).eval x = if x = a then f a else Trit.F := by
  simp [term_for]
  have h_ind : (build_indicator hn a (list_of_fin n)).eval x = if x = a then Trit.T else Trit.F := by
    apply eval_build_indicator
  split
  · rw [h_ind]
    by_cases hxa : x = a <;> simp [hxa]
  · rw [h_ind]
    by_cases hxa : x = a <;> simp [hxa, Trit.min, Trit.neg]
  · rw [h_ind]
    by_cases hxa : x = a
    · simp [hxa]
      have hj : a (Classical.choose (hfc a rfl)) = Trit.I := Classical.choose_spec (hfc a rfl)
      rw [hxa] at hj
      simp [hj, Trit.min]
    · simp [hxa, Trit.min]

def build_dnf {n : Nat} (f : (Fin n → Trit) → Trit) (hn : n > 0)
    (hfc : is_classical_closed f) : List (Fin n → Trit) → Term n
  | [] => Term.var ⟨0, hn⟩
  | [a] => term_for f a hn hfc
  | a :: as => Term.max (term_for f a hn hfc) (build_dnf f hn hfc as)

lemma max_F_left (v : Trit) : Trit.max Trit.F v = v := by
  cases v <;> simp [Trit.max]

lemma eval_build_dnf_aux {n : Nat} (f : (Fin n → Trit) → Trit) (hn : n > 0)
    (hfc : is_classical_closed f) (l : List (Fin n → Trit)) (x : Fin n → Trit)
    (h_nonempty : l ≠ []) :
    (build_dnf f hn hfc l).eval x = if x ∈ l then f x else Trit.F := by
  induction l with
  | nil => contradiction
  | cons a as ih =>
    cases as with
    | nil =>
      simp [build_dnf, Term.eval, eval_term_for]
      by_cases hxa : x = a <;> simp [hxa]
      · rw [hxa]
      · simp [hxa]
    | cons b bs =>
      simp [build_dnf, Term.eval, eval_term_for]
      have h_nonempty_as : b :: bs ≠ [] := by intro h; simp [h] at *
      have ih' := ih h_nonempty_as
      rw [ih']
      by_cases hxa : x = a
      · simp [hxa]
        by_cases hxb : x ∈ b :: bs <;> simp [hxb] <;> cases f x <;> simp [Trit.max]
      · simp [hxa]
        rw [max_F_left]

lemma eval_classical_closed {n : Nat} (t : Term n) (x : Fin n → Trit) :
    t.eval x = Trit.I → ∃ i, x i = Trit.I := by
  induction t generalizing x with
  | var i => intro h; use i; exact h
  | neg t ih =>
    intro h
    simp [Term.eval, Trit.neg] at h
    exact ih x h
  | min t1 t2 ih1 ih2 =>
    intro h
    cases h1 : t1.eval x <;> cases h2 : t2.eval x <;> simp [Term.eval, Trit.min, h1, h2] at h <;>
    (try contradiction) <;> (try { exact ih1 x h1 }) <;> (try { exact ih2 x h2 })
  | max t1 t2 ih1 ih2 =>
    intro h
    cases h1 : t1.eval x <;> cases h2 : t2.eval x <;> simp [Term.eval, Trit.max, h1, h2] at h <;>
    (try contradiction) <;> (try { exact ih1 x h1 }) <;> (try { exact ih2 x h2 })
  | j_T t ih =>
    intro h
    cases h1 : t.eval x <;> simp [Term.eval, Trit.J_T, h1] at h
  | j_I t ih =>
    intro h
    cases h1 : t.eval x <;> simp [Term.eval, Trit.J_I, h1] at h

theorem enonce {n : Nat} (hn : n > 0) (f : (Fin n → Trit) → Trit) :
    is_classical_closed f ↔ ∃ t : Term n, ∀ x, t.eval x = f x := by
  constructor
  · intro hfc
    use build_dnf f hn hfc ((Finset.univ : Finset (Fin n → Trit)).toList)
    intro x
    have h_nonempty : ((Finset.univ : Finset (Fin n → Trit)).toList) ≠ [] := by
      intro h
      have h_mem : (fun _ => Trit.F) ∈ (Finset.univ : Finset (Fin n → Trit)).toList := by simp
      rw [h] at h_mem
      simp at h_mem
    have h_aux := eval_build_dnf_aux f hn hfc ((Finset.univ : Finset (Fin n → Trit)).toList) x h_nonempty
    rw [h_aux]
    simp
  · intro h
    rcases h with ⟨t, ht⟩
    intro x hx
    have hx' : t.eval x = Trit.I := by rw [← ht x]; exact hx
    exact eval_classical_closed t x hx'