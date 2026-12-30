import Mathlib

inductive Trit where
  | T : Trit
  | Z : Trit
  | O : Trit
  deriving DecidableEq, Fintype

def Trit.min : Trit → Trit → Trit
  | .T, _ => .T
  | _, .T => .T
  | .Z, _ => .Z
  | _, .Z => .Z
  | .O, .O => .O

def Trit.neg : Trit → Trit
  | .T => .O
  | .Z => .Z
  | .O => .T

def Trit.sigma : Trit → Trit
  | .T => .Z
  | .Z => .O
  | .O => .T

def Trit.max (a b : Trit) : Trit :=
  match a, b with
  | .O, _ => .O
  | _, .O => .O
  | .Z, _ => .Z
  | _, .Z => .Z
  | .T, .T => .T

lemma max_eq_neg_min_neg (a b : Trit) : Trit.max a b = Trit.neg (Trit.min (Trit.neg a) (Trit.neg b)) := by
  cases a <;> cases b <;> rfl

lemma min_right_T (a : Trit) : Trit.min a .T = .T := by cases a <;> rfl

inductive Expr (n : Nat) where
  | proj : Fin n → Expr n
  | min : Expr n → Expr n → Expr n
  | neg : Expr n → Expr n
  | sigma : Expr n → Expr n

def Expr.eval {n : Nat} : Expr n → (Fin n → Trit) → Trit
  | .proj i, x => x i
  | .min e1 e2, x => Trit.min (e1.eval x) (e2.eval x)
  | .neg e, x => Trit.neg (e.eval x)
  | .sigma e, x => Trit.sigma (e.eval x)

inductive Expressible {n : Nat} : ((Fin n → Trit) → Trit) → Prop where
  | proj (i : Fin n) : Expressible (fun x => x i)
  | min {f g} : Expressible f → Expressible g → Expressible (fun x => Trit.min (f x) (g x))
  | neg {f} : Expressible f → Expressible (fun x => Trit.neg (f x))
  | sigma {f} : Expressible f → Expressible (fun x => Trit.sigma (f x))

lemma expr_const_T {n : Nat} (hn : 0 < n) : @Expressible n (fun _ => Trit.T) := by
  let v : Fin n := ⟨0, hn⟩
  have hv : Expressible (fun x : Fin n → Trit => x v) := .proj v
  have hneg : Expressible (fun x => Trit.neg (x v)) := .neg hv
  have hg : Expressible (fun x => Trit.min (x v) (Trit.neg (x v))) := .min hv hneg
  have hsig : Expressible (fun x => Trit.sigma (x v)) := .sigma hv
  have hneg_sig : Expressible (fun x => Trit.neg (Trit.sigma (x v))) := .neg hsig
  have hg_sig : Expressible (fun x => Trit.min (Trit.sigma (x v)) (Trit.neg (Trit.sigma (x v)))) := .min hsig hneg_sig
  exact .min hg hg_sig

lemma expr_const_Z {n : Nat} (hn : 0 < n) : @Expressible n (fun _ => Trit.Z) := .sigma (expr_const_T hn)
lemma expr_const_O {n : Nat} (hn : 0 < n) : @Expressible n (fun _ => Trit.O) := .sigma (expr_const_Z hn)

def mask_T (x : Trit) : Trit := if x = .T then .O else .T
def mask_Z (x : Trit) : Trit := if x = .Z then .O else .T
def mask_O (x : Trit) : Trit := if x = .O then .O else .T
def mask (a : Trit) (x : Trit) : Trit := match a with | .T => mask_T x | .Z => mask_Z x | .O => mask_O x

lemma expr_mask_T_i {n : Nat} (i : Fin n) : @Expressible n (fun x => mask_T (x i)) := by
  let e : Expr n := .neg (.sigma (.sigma (.min (.sigma (.proj i)) (.neg (.sigma (.proj i))))))
  have h : Expressible (e.eval) := .neg (.sigma (.sigma (.min (.sigma (.proj i)) (.neg (.sigma (.proj i))))))
  have heq : e.eval = (fun x => mask_T (x i)) := by
    funext x; cases hx : x i <;> simp [Expr.eval, Trit.min, Trit.neg, Trit.sigma, mask_T, hx]
  exact heq ▸ h

lemma expr_mask_Z_i {n : Nat} (i : Fin n) : @Expressible n (fun x => mask_Z (x i)) := by
  let e_inner : Expr n := .sigma (.sigma (.proj i))
  let e : Expr n := .neg (.sigma (.sigma (.min (.sigma e_inner) (.neg (.sigma e_inner)))))
  have h : Expressible (e.eval) := .neg (.sigma (.sigma (.min (.sigma (.sigma (.sigma (.proj i)))) (.neg (.sigma (.sigma (.sigma (.proj i))))))))
  have heq : e.eval = (fun x => mask_Z (x i)) := by
    funext x; cases hx : x i <;> simp [Expr.eval, Trit.min, Trit.neg, Trit.sigma, mask_Z, mask_T, hx]
  exact heq ▸ h

lemma expr_mask_O_i {n : Nat} (i : Fin n) : @Expressible n (fun x => mask_O (x i)) := by
  let e_inner : Expr n := .sigma (.proj i)
  let e : Expr n := .neg (.sigma (.sigma (.min (.sigma e_inner) (.neg (.sigma e_inner)))))
  have h : Expressible (e.eval) := .neg (.sigma (.sigma (.min (.sigma (.sigma (.proj i))) (.neg (.sigma (.sigma (.proj i)))))))
  have heq : e.eval = (fun x => mask_O (x i)) := by
    funext x; cases hx : x i <;> simp [Expr.eval, Trit.min, Trit.neg, Trit.sigma, mask_O, mask_T, hx]
  exact heq ▸ h

lemma expr_mask_i {n : Nat} (i : Fin n) (a : Trit) : @Expressible n (fun x => mask a (x i)) := by
  cases a with
  | T => simpa [mask, mask_T] using expr_mask_T_i i
  | Z => simpa [mask, mask_Z] using expr_mask_Z_i i
  | O => simpa [mask, mask_O] using expr_mask_O_i i

def min_list {n : Nat} (l : List ((Fin n → Trit) → Trit)) (x : Fin n → Trit) : Trit :=
  match l with
  | [] => Trit.O
  | f :: fs => Trit.min (f x) (min_list fs x)

lemma expr_min_list {n : Nat} (hn : 0 < n) : ∀ (l : List ((Fin n → Trit) → Trit)),
    (∀ f ∈ l, Expressible f) → Expressible (fun x => min_list l x)
  | [], _ => by simp [min_list]; exact expr_const_O hn
  | f :: fs, h => by
    simp [min_list]
    exact .min (h f (List.mem_cons_self f fs)) (expr_min_list hn fs (fun g hg => h g (List.mem_cons_of_mem f hg)))

def max_list {n : Nat} (l : List ((Fin n → Trit) → Trit)) (x : Fin n → Trit) : Trit :=
  match l with
  | [] => Trit.T
  | f :: fs => Trit.neg (Trit.min (Trit.neg (f x)) (Trit.neg (max_list fs x)))

lemma expr_max_list {n : Nat} (hn : 0 < n) : ∀ (l : List ((Fin n → Trit) → Trit)),
    (∀ f ∈ l, Expressible f) → Expressible (fun x => max_list l x)
  | [], _ => by simp [max_list]; exact expr_const_T hn
  | f :: fs, h => by
    simp [max_list]
    exact .neg (.min (.neg (h f (List.mem_cons_self f fs))) (.neg (expr_max_list hn fs (fun g hg => h g (List.mem_cons_of_mem f hg)))))

def inner_term {n : Nat} (f : (Fin n → Trit) → Trit) (a : Fin n → Trit) (x : Fin n → Trit) : Trit :=
  min_list ((fun _ => f a) :: List.map (fun i : Fin n => fun y : Fin n → Trit => mask (a i) (y i)) (List.finRange n)) x

lemma expr_const_f_a {n : Nat} (hn : 0 < n) (f : (Fin n → Trit) → Trit) (a : Fin n → Trit) :
    @Expressible n (fun _ => f a) := by
  cases h : f a with
  | T => simpa [h] using expr_const_T hn
  | Z => simpa [h] using expr_const_Z hn
  | O => simpa [h] using expr_const_O hn

lemma expr_inner_term {n : Nat} (hn : 0 < n) (f : (Fin n → Trit) → Trit) (a : Fin n → Trit) :
    @Expressible n (fun x => inner_term f a x) := by
  apply expr_min_list hn
  intro g hg
  simp [inner_term] at hg
  rcases hg with (rfl | h)
  · exact expr_const_f_a hn f a
  · rcases List.mem_map.1 h with ⟨i, _, rfl⟩
    exact expr_mask_i i (a i)

def normal_form {n : Nat} (f : (Fin n → Trit) → Trit) (x : Fin n → Trit) : Trit :=
  max_list (List.map (fun a : Fin n → Trit => inner_term f a) (Finset.univ.toList : List (Fin n → Trit))) x

lemma expr_normal_form {n : Nat} (hn : 0 < n) (f : (Fin n → Trit) → Trit) :
    @Expressible n (fun x => normal_form f x) := by
  apply expr_max_list hn
  intro g hg
  simp [normal_form] at hg
  rcases List.mem_map.1 hg with ⟨a, _, rfl⟩
  exact expr_inner_term hn f a

lemma min_list_eval_T {n : Nat} (l : List ((Fin n → Trit) → Trit)) (x : Fin n → Trit) :
    (∃ g ∈ l, g x = .T) → min_list l x = .T := by
  induction l with
  | nil => simp [min_list]
  | cons g l ih =>
    intro h
    simp [min_list] at h ⊢
    rcases h with (rfl | h)
    · simp [min_right_T]
    · have ih' := ih h
      cases hg : g x <;> simp [hg, ih', min_right_T]

lemma mask_neq_T {a x : Trit} (h : a ≠ x) : mask a x = .T := by
  cases a <;> cases x <;> simp [mask, mask_T, mask_Z, mask_O] at h ⊢ <;> try contradiction

lemma inner_term_eval {n : Nat} (f : (Fin n → Trit) → Trit) (a x : Fin n → Trit) :
    inner_term f a x = if a = x then f x else .T := by
  by_cases h : a = x
  · subst h
    have hO : ∀ g ∈ List.map (fun i : Fin n => fun y : Fin n → Trit => mask (x i) (y i)) (List.finRange n), g x = .O := by
      intro g hg
      rcases List.mem_map.1 hg with ⟨i, _, rfl⟩
      cases x i <;> simp [mask, mask_T, mask_Z, mask_O]
    have h_tail : min_list (List.map (fun i : Fin n => fun y : Fin n → Trit => mask (x i) (y i)) (List.finRange n)) x = .O := by
      induction (List.map (fun i : Fin n => fun y : Fin n → Trit => mask (x i) (y i)) (List.finRange n)) with
      | nil => simp [min_list]
      | cons g l ih =>
        simp [min_list]
        have hg := hO g (List.mem_cons_self g l)
        have hl := ih (fun g' hg' => hO g' (List.mem_cons_of_mem g hg'))
        simp [hg, hl]
    simp [inner_term, min_list, h_tail]
  · have hneq : ∃ i, a i ≠ x i := by
      intro h_eq
      apply h
      funext i
      exact h_eq i
    rcases hneq with ⟨i, hi⟩
    have hT : ∃ g ∈ (fun _ => f a) :: List.map (fun i : Fin n => fun y : Fin n → Trit => mask (a i) (y i)) (List.finRange n), g x = .T := by
      refine ⟨fun y => mask (a i) (y i), ?_, ?_⟩
      · simp; exact ⟨i, List.mem_finRange i, rfl⟩
      · simp [mask_neq_T hi]
    have hmin := min_list_eval_T _ x hT
    simp [inner_term, hmin]

lemma max_list_eval {n : Nat} (l : List ((Fin n → Trit) → Trit)) (x : Fin n → Trit) (v : Trit) :
    (∃ g ∈ l, g x = v) → (∀ g ∈ l, g x = v ∨ g x = .T) → max_list l x = v := by
  induction l with
  | nil => intro h1 h2; simp at h1
  | cons g l ih =>
    intro h1 h2
    have hg := h2 g (List.mem_cons_self g l)
    have ih_hyp : ∀ g' ∈ l, g' x = v ∨ g' x = .T := fun g' hg' => h2 g' (List.mem_cons_of_mem g hg')
    simp [max_list] at hg h1 ⊢
    rcases hg with (hgv | hgT)
    · subst hgv
      rcases h1 with (h1_eq | h1')
      · subst h1_eq; cases v <;> simp [max_eq_neg_min_neg, Trit.neg, Trit.min]
      · have ih' := ih h1' ih_hyp
        cases v <;> simp [max_eq_neg_min_neg, Trit.neg, Trit.min, ih']
    · subst hgT
      rcases h1 with (h1_eq | h1')
      · subst h1_eq; cases v <;> simp [max_eq_neg_min_neg, Trit.neg, Trit.min]
      · have ih' := ih h1' ih_hyp
        cases v <;> simp [max_eq_neg_min_neg, Trit.neg, Trit.min, ih']

lemma normal_form_eq {n : Nat} (f : (Fin n → Trit) → Trit) (x : Fin n → Trit) :
    normal_form f x = f x := by
  let l := List.map (fun a : Fin n → Trit => inner_term f a) (Finset.univ.toList : List (Fin n → Trit))
  have h1 : ∃ g ∈ l, g x = f x := by
    refine ⟨inner_term f x, ?_, ?_⟩
    · simp [l]; exact List.mem_map.2 ⟨x, by simp, rfl⟩
    · simp [inner_term_eval]
  have h2 : ∀ g ∈ l, g x = f x ∨ g x = .T := by
    intro g hg
    rcases List.mem_map.1 hg with ⟨a, _, rfl⟩
    by_cases h : a = x
    · subst h; simp [inner_term_eval]; exact Or.inl rfl
    · simp [inner_term_eval, h]; exact Or.inr rfl
  have hmax := max_list_eval l x (f x) h1 h2
  simp [normal_form] at hmax
  exact hmax

theorem enonce : ∀ (n : Nat) (hn : 0 < n) (f : (Fin n → Trit) → Trit), @Expressible n f := by
  intro n hn f
  have h_expr := expr_normal_form hn f
  have h_eq : (fun x => normal_form f x) = f := by
    funext x
    exact normal_form_eq f x
  exact h_eq ▸ h_expr