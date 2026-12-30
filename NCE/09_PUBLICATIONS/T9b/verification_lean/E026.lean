import Mathlib

/-!
# Explosion de la distribution naïve

Formalisation du théorème du chapitre 8 :
La distribution naïve de φ_n = ⋁_{i=1}^{n}(p_i ∧ q_i) produit une CNF
contenant exactement 2^n clauses.
-/

/-- Variables propositionnelles indexées -/
inductive Var : Type
  | p : ℕ → Var
  | q : ℕ → Var
  deriving DecidableEq

/-- Littéraux -/
inductive Literal : Type
  | pos : Var → Literal
  | neg : Var → Literal
  deriving DecidableEq

/-- Une clause est un ensemble fini de littéraux -/
abbrev Clause := Finset Literal

/-- Une CNF est un ensemble fini de clauses -/
abbrev CNF := Finset Clause

/-- Teste si une variable est de la forme p -/
def Var.isP : Var → Bool
  | .p _ => true
  | .q _ => false

/-- Extrait l'index d'une variable -/
def Var.index : Var → ℕ
  | .p n => n
  | .q n => n

/-- p et q sont disjoints -/
lemma var_p_neq_q (n m : ℕ) : Var.p n ≠ Var.q m := by
  intro h
  have : (Var.p n).isP = (Var.q m).isP := by rw [h]
  simp [Var.isP] at this

/-- Injectivité de Var.p -/
lemma var_p_inj {n m : ℕ} (h : Var.p n = Var.p m) : n = m := by
  have := congrArg Var.index h
  simp [Var.index] at this
  exact this

/-- Extrait la variable d'un littéral -/
def Literal.var : Literal → Var
  | .pos v => v
  | .neg v => v

/--
Clause produite par un choix binaire f : pour chaque i < n,
on sélectionne p_i (f i = true) ou q_i (f i = false).
Cela modélise la distribution du ∨ sur les n conjonctions.
-/
def choiceToClause (n : ℕ) (f : Fin n → Bool) : Clause :=
  (Finset.univ : Finset (Fin n)).image fun i =>
    if f i then Literal.pos (Var.p i.val) else Literal.pos (Var.q i.val)

/--
CNF résultant de la distribution naïve de φ_n = ⋁_{i=1}^{n}(p_i ∧ q_i).
Chaque fonction f : Fin n → Bool encode un choix de littéral par conjonction.
-/
def naiveCNF (n : ℕ) : CNF :=
  (Finset.univ : Finset (Fin n → Bool)).image (choiceToClause n)

/--
Lemme clé : le littéral pos (Var.p i.val) appartient à choiceToClause n f
si et seulement si f i = true.
-/
lemma mem_choiceToClause_p_iff (n : ℕ) (f : Fin n → Bool) (i : Fin n) :
    Literal.pos (Var.p i.val) ∈ choiceToClause n f ↔ f i = true := by
  constructor
  · intro h
    rw [choiceToClause] at h
    rw [Finset.mem_image] at h
    rcases h with ⟨j, _, hj⟩
    cases hfj : f j
    · -- f j = false : le littéral en j est pos (Var.q j.val), incompatible avec pos (Var.p i.val)
      have h_lit : Literal.pos (Var.q j.val) = Literal.pos (Var.p i.val) := by
        rw [hfj] at hj
        simpa using hj
      have h_var : Var.q j.val = Var.p i.val := Literal.pos.inj h_lit
      exact False.elim (var_p_neq_q j.val i.val h_var)
    · -- f j = true : le littéral en j est pos (Var.p j.val), donc j = i
      have h_lit : Literal.pos (Var.p j.val) = Literal.pos (Var.p i.val) := by
        rw [hfj] at hj
        simpa using hj
      have h_var : Var.p j.val = Var.p i.val := Literal.pos.inj h_lit
      have h_val : j.val = i.val := var_p_inj h_var
      have h_ji : j = i := by ext; exact h_val
      subst h_ji
      exact hfj
  · intro h
    rw [choiceToClause]
    rw [Finset.mem_image]
    refine ⟨i, Finset.mem_univ i, ?_⟩
    simp [h]

/-- choiceToClause est injective : deux choix distincts produisent des clauses distinctes. -/
lemma choiceToClause_injective (n : ℕ) : Function.Injective (choiceToClause n) := by
  intro f g hfg
  funext i
  have h_iff : f i = true ↔ g i = true := by
    rw [← mem_choiceToClause_p_iff n f i, ← mem_choiceToClause_p_iff n g i]
    rw [hfg]
  by_cases hi : f i = true
  · have hg : g i = true := h_iff.mp hi
    rw [hi, hg]
  · have hg : g i ≠ true := fun hg_true => hi (h_iff.mpr hg_true)
    have hfi : f i = false := Bool.eq_false_of_ne_true hi
    have hgi : g i = false := Bool.eq_false_of_ne_true hg
    rw [hfi, hgi]

/--
**Théorème (Explosion de la distribution naïve)** :
La distribution naïve de φ_n = ⋁_{i=1}^{n}(p_i ∧ q_i) produit une CNF
contenant exactement 2^n clauses.
-/
theorem enonce (n : ℕ) : (naiveCNF n).card = 2 ^ n := by
  have h_inj : Function.Injective (choiceToClause n) := choiceToClause_injective n
  calc
    (naiveCNF n).card
      = ((Finset.univ : Finset (Fin n → Bool)).image (choiceToClause n)).card := rfl
    _ = (Finset.univ : Finset (Fin n → Bool)).card := by
        rw [Finset.card_image_of_injective _ h_inj]
    _ = Fintype.card (Fin n → Bool) := by simp
    _ = Fintype.card Bool ^ Fintype.card (Fin n) := by rw [Fintype.card_fun]
    _ = 2 ^ n := by rw [Fintype.card_bool, Fintype.card_fin]