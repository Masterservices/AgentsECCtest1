import Mathlib

/-- Un littéral sur un ensemble de variables `V`. -/
structure Literal (V : Type) where
  var : V
  is_pos : Bool

/-- Évalue un littéral sous un modèle (assignment). -/
def eval_lit {V : Type} (M : V → Bool) (l : Literal V) : Bool :=
  if l.is_pos then M l.var else !(M l.var)

/-- Une clause est satisfaite si au moins un littéral est vrai. -/
def clause_satisfied {V : Type} (M : V → Bool) (c : List (Literal V)) : Bool :=
  c.any (fun l ↦ eval_lit M l)

/-- 
  La cascade 3-SAT pour une clause longue.
  `cascade_clauses_aux` gère les clauses intermédiaires de la cascade.
-/
def cascade_clauses_aux (ls : List Bool) (z_prev : Bool) (zs : List Bool) : List (List Bool) :=
  match ls, zs with
  | l_curr :: l_next :: [], [] => [[!z_prev, l_curr, l_next]]
  | l_curr :: rest, z_curr :: z_rest =>
    [!z_prev, l_curr, z_curr] :: cascade_clauses_aux rest z_curr z_rest
  | _, _ => []

/-- 
  Génère les clauses de la cascade 3-SAT.
  `ls` sont les valeurs de vérité des littéraux originaux.
  `zs` sont les valeurs de vérité des variables auxiliaires.
-/
def cascade_clauses (ls : List Bool) (zs : List Bool) : List (List Bool) :=
  match ls, zs with
  | l1 :: l2 :: l3 :: [], [] => [[l1, l2, l3]]
  | l1 :: l2 :: rest, z1 :: z_rest =>
    [l1, l2, z1] :: cascade_clauses_aux rest z1 z_rest
  | _, _ => []

/-- La cascade est satisfaite si toutes ses clauses le sont. -/
def cascade_satisfied (ls : List Bool) (zs : List Bool) : Bool :=
  (cascade_clauses ls zs).all (fun c ↦ c.any id)

/-- Lemme auxiliaire : si les littéraux originaux sont tous faux, la cascade auxiliaire échoue. -/
lemma cascade_aux_unsatisfied_true (ls zs : List Bool)
  (h_len : ls.length = zs.length + 2) (h_ls_false : ∀ x ∈ ls, x = false) :
  (cascade_clauses_aux ls true zs).all (fun c ↦ c.any id) = false := by
  revert ls
  induction zs generalizing ls with
  | nil =>
    intro ls h_len h_ls_false
    cases ls with
    | nil => omega
    | cons l1 rest => cases rest with
      | nil => omega
      | cons l2 rest2 => cases rest2 with
        | nil =>
          have h1 := h_ls_false l1 (by simp)
          have h2 := h_ls_false l2 (by simp)
          simp [cascade_clauses_aux, h1, h2]
        | cons => omega
  | cons z_curr z_rest ih =>
    intro ls h_len h_ls_false
    cases ls with
    | nil => omega
    | cons l_curr rest =>
      have h_len' : rest.length = z_rest.length + 2 := by
        simp at h_len; omega
      have h_ls_false' : ∀ x ∈ rest, x = false := by
        intro x hx; apply h_ls_false; simp [hx]
      have hl_curr := h_ls_false l_curr (by simp)
      simp [cascade_clauses_aux, hl_curr]
      cases z_curr with
      | false => rfl
      | true =>
        simp
        exact ih rest h_len' h_ls_false'

/-- Lemme principal : si tous les littéraux originaux sont faux, la cascade 3-SAT n'est pas satisfaite. -/
lemma cascade_false_if_ls_false : ∀ (zs : List Bool) (ls : List Bool), 
  ls.length = zs.length + 3 → (∀ x ∈ ls, x = false) → cascade_satisfied ls zs = false := by
  intro zs
  induction zs generalizing ls with
  | nil =>
    intro ls h_len h_ls_false
    cases ls with
    | nil => omega
    | cons l1 ls' => cases ls' with
      | nil => omega
      | cons l2 ls'' => cases ls'' with
        | nil => omega
        | cons l3 ls''' => cases ls''' with
          | nil =>
            have h1 := h_ls_false l1 (by simp)
            have h2 := h_ls_false l2 (by simp)
            have h3 := h_ls_false l3 (by simp)
            simp [cascade_satisfied, cascade_clauses, h1, h2, h3]
          | cons => omega
  | cons z1 z_rest ih =>
    intro ls h_len h_ls_false
    cases ls with
    | nil => omega
    | cons l1 ls' => cases ls' with
      | nil => omega
      | cons l2 ls'' => cases ls'' with
        | nil => omega
        | cons l3 ls_rest =>
          have h_len' : ls_rest.length = z_rest.length + 1 := by
            simp at h_len; omega
          have hl1 := h_ls_false l1 (by simp)
          have hl2 := h_ls_false l2 (by simp)
          have h_len_aux : (l3 :: ls_rest).length = z_rest.length + 2 := by
            simp [h_len']
          have h_ls_false_aux : ∀ x ∈ l3 :: ls_rest, x = false := by
            intro x hx; apply h_ls_false; simp [hx]
          cases z1 with
          | false =>
            simp [cascade_satisfied, cascade_clauses, hl1, hl2]
          | true =>
            have h_aux := cascade_aux_unsatisfied_true (l3 :: ls_rest) z_rest h_len_aux h_ls_false_aux
            simp [cascade_satisfied, cascade_clauses, hl1, hl2, h_aux]

/-- 
  Théorème de reconstruction pour le découpage 3-SAT.
  Si une assignment cible (incluant les variables auxiliaires `zs`) satisfait la cascade 3-SAT,
  alors sa projection sur les variables originales (représentée par `ls`) satisfait la clause source.
  Cela justifie que la reconstruction du modèle source est triviale et s'obtient en temps O(n).
-/
theorem enonce (ls : List Bool) (zs : List Bool)
  (h_len : ls.length = zs.length + 3)
  (h_sat : cascade_satisfied ls zs = true) :
  ls.any id = true := by
  by_contra h_false
  have h_all_false : ∀ x ∈ ls, x = false := by
    intro x hx
    cases x with
    | false => rfl
    | true =>
      have h_any_true : ls.any id = true := by
        induction ls with
        | nil => simp at hx
        | cons hd tl ih =>
          cases hd with
          | false => 
            simp [List.any] at hx
            cases hx with
            | inl h_eq => contradiction
            | inr h_mem =>
              have h_tl := ih h_mem
              simp [List.any, h_tl]
          | true => simp [List.any]
      contradiction
  have h_unsat := cascade_false_if_ls_false zs ls h_len h_all_false
  simp [h_unsat] at h_sat