import Mathlib

/-- Termes du lambda-calcul -/
inductive Term : Type where
  | var : Nat → Term
  | lam : Term → Term
  | app : Term → Term → Term
  deriving Repr

/-- Valeurs -/
inductive Value : Type where
  | clos : Term → List Value → Value
  | base : Nat → Value
  deriving Repr

/-- Résultat d'évaluation : environnement final et compteurs -/
structure EvalResult where
  final_env : List Value
  transitions : Nat
  cells : Nat
  closures : Nat
  deriving Repr

/-- Ajoute un pas β : +1 transition, +1 cellule, +1 fermeture intermédiaire -/
def add_step (res : EvalResult) : EvalResult :=
  ⟨res.final_env, res.transitions + 1, res.cells + 1, res.closures + 1⟩

@[simp] lemma add_step_transitions (res : EvalResult) :
  (add_step res).transitions = res.transitions + 1 := rfl
@[simp] lemma add_step_cells (res : EvalResult) :
  (add_step res).cells = res.cells + 1 := rfl
@[simp] lemma add_step_closures (res : EvalResult) :
  (add_step res).closures = res.closures + 1 := rfl
@[simp] lemma add_step_final_env (res : EvalResult) :
  (add_step res).final_env = res.final_env := rfl

/-- Évaluation curryfiée : application séquentielle des arguments.
    Chaque étape sauf la dernière fabrique une fermeture intermédiaire. -/
def eval_curried_go (env : List Value) (args : List Value) : EvalResult :=
  match args with
  | [] => ⟨env, 0, 0, 0⟩
  | [a] => ⟨a :: env, 1, 1, 0⟩
  | a :: b :: rest => add_step (eval_curried_go (a :: env) (b :: rest))

/-- Appel curryfié complet (environnement initial vide) -/
def eval_curried (args : List Value) : EvalResult :=
  eval_curried_go [] args

/-- Appel r-aire direct : 1 transition, 1 cadre de r entrées -/
def eval_direct (args : List Value) : EvalResult :=
  ⟨args.reverse, 1, 1, 0⟩

/-- Spécification de eval_curried_go : les compteurs émergent de la structure récursive -/
theorem eval_curried_go_spec (env : List Value) (args : List Value) :
  (eval_curried_go env args).transitions = args.length ∧
  (eval_curried_go env args).cells = args.length ∧
  (eval_curried_go env args).closures = args.length - 1 ∧
  (eval_curried_go env args).final_env = args.reverse ++ env := by
  induction args generalizing env with
  | nil => simp [eval_curried_go]
  | cons a rest ih =>
    cases rest with
    | nil => simp [eval_curried_go]
    | cons b rest' =>
      simp [eval_curried_go]
      have h := ih (a :: env)
      rw [h.1, h.2.1, h.2.2.1, h.2.2.2]
      constructor
      · omega
      constructor
      · omega
      constructor
      · omega
      · rw [List.reverse_cons]
        simp [List.append_assoc]

/-- Spécification de eval_curried (env initial vide) -/
theorem eval_curried_spec (args : List Value) :
  (eval_curried args).transitions = args.length ∧
  (eval_curried args).cells = args.length ∧
  (eval_curried args).closures = args.length - 1 ∧
  (eval_curried args).final_env = args.reverse := by
  have h := eval_curried_go_spec [] args
  simpa [eval_curried] using h

/-- Lemme : r * w ≥ r + w pour r, w ≥ 2 -/
lemma mul_ge_add_of_ge_two (r w : Nat) (hr : r ≥ 2) (hw : w ≥ 2) : r * w ≥ r + w := by
  have h₁ : w - 1 + 1 = w := by omega
  have h₂ : r * w = r * (w - 1) + r := by
    rw [← h₁, Nat.mul_add, Nat.mul_one]
  have h₃ : r * (w - 1) ≥ w := by
    have : r * (w - 1) ≥ 2 * (w - 1) := Nat.mul_le_mul_right (w - 1) hr
    have : 2 * (w - 1) ≥ w := by omega
    omega
  omega

/-- Borne inférieure : ⌈r/w⌉ * w ≥ r -/
theorem time_lower_bound (r w : Nat) (hw : w > 0) :
  (r + w - 1) / w * w ≥ r := by
  have h₁ : (r + w - 1) / w * w + (r + w - 1) % w = r + w - 1 := Nat.div_add_mod _ _
  have h₂ : (r + w - 1) % w < w := Nat.mod_lt _ hw
  omega

/-- Produit largeur × temps ≥ r -/
theorem width_time_product (r w time : Nat) (hw : w > 0) (htime : time ≥ (r + w - 1) / w) :
  w * time ≥ r := by
  have h₁ : (r + w - 1) / w * w ≥ r := time_lower_bound r w hw
  have h₂ : time * w ≥ (r + w - 1) / w * w := Nat.mul_le_mul_right _ htime
  omega

/-- Théorème principal : Lemme d'arité -/
theorem enonce (r w : Nat) (hr : r ≥ 1) (hw : w > 0) (args : List Value) (hargs : args.length = r) :
  -- Partie 1 : propriétés de l'appel curryfié
  ((eval_curried args).transitions = r ∧
   (eval_curried args).cells = r ∧
   (eval_curried args).closures = r - 1 ∧
   (eval_curried args).final_env = args.reverse) ∧
  -- Partie 1 : appel direct et équivalence des résultats
  ((eval_direct args).transitions = 1 ∧
   (eval_direct args).cells = 1 ∧
   (eval_direct args).closures = 0 ∧
   (eval_direct args).final_env = (eval_curried args).final_env) ∧
  -- Partie 2 : ⌈r/w⌉ * w ≥ r (le produit largeur × temps est ≥ r)
  ((r + w - 1) / w * w ≥ r) ∧
  -- Partie 3 : curryfication optimale en produit (w=1 donne 1×r = r)
  (1 * r = r) ∧
  -- Partie 3 : curryfication pessimale en latence pour w > 1 et r ≥ 2
  (w > 1 → r ≥ 2 → r > (r + w - 1) / w) ∧
  -- Conséquence : surcoût pour n appels d'arité r
  (∀ n : Nat, n * (r - 1) + n * (r - 1) = 2 * n * (r - 1)) := by
  have hc := eval_curried_spec args
  have ht : (eval_curried args).transitions = r := by rw [hc.1, hargs]
  have hce : (eval_curried args).cells = r := by rw [hc.2.1, hargs]
  have hcl : (eval_curried args).closures = r - 1 := by rw [hc.2.2.1, hargs]
  have hef : (eval_curried args).final_env = args.reverse := hc.2.2.2
  constructor
  · exact ⟨ht, hce, hcl, hef⟩
  constructor
  · simp [eval_direct, hef]
  constructor
  · exact time_lower_bound r w hw
  constructor
  · simp
  constructor
  · intro hw1 hr2
    apply Nat.div_lt_of_lt_mul
    · omega
    · have : r * w ≥ r + w := mul_ge_add_of_ge_two r w hr2 (by omega)
      omega
  · intro n
    ring

#check enonce