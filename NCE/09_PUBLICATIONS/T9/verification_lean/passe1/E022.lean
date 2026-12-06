import Mathlib

/-!
# Formalisation du Théorème 7.10
## « Des Machines de Turing aux Réseaux de Neurones », chapitre 7

L'énergie SAT est définie comme la somme des pénalités de chaque clause,
chaque pénalité de clause étant le produit des pénalités de ses littéraux.
Pour une affectation booléenne, chaque littéral a une pénalité de 0 s'il est
satisfait et 1 sinon. Ainsi, chaque pénalité de clause vaut 0 (satisfaite) ou
1 (non satisfaite), et l'énergie totale est le nombre de clauses non satisfaites.

Théorème 7.10 : min_x E_{SAT}(x) = 0 ssi la formule est satisfiable,
et les minimiseurs sont exactement les affectations satisfaisantes.
-/

variable {n : ℕ}

/-- Un littéral : variable positive ou négative. -/
inductive Literal (n : ℕ) where
  | pos : Fin n → Literal n
  | neg : Fin n → Literal n

/-- Une clause est une disjonction de littéraux. -/
abbrev Clause (n : ℕ) := List (Literal n)

/-- Une formule CNF est une conjonction de clauses. -/
abbrev Formula (n : ℕ) := List (Clause n)

/-- Une affectation de vérité pour `n` variables. -/
abbrev Assignment (n : ℕ) := Fin n → Bool

/-- Évaluation d'un littéral sous une affectation. -/
def evalLiteral (x : Assignment n) (l : Literal n) : Bool :=
  match l with
  | .pos i => x i
  | .neg i => !(x i)

/-- Une clause est satisfaite si au moins un de ses littéraux est vrai. -/
def clauseSatisfied (x : Assignment n) (c : Clause n) : Prop :=
  ∃ l ∈ c, evalLiteral x l = true

/-- Une formule est satisfaite si toutes ses clauses le sont. -/
def formulaSatisfied (x : Assignment n) (f : Formula n) : Prop :=
  ∀ c ∈ f, clauseSatisfied x c

/-- Une formule est satisfiable s'il existe une affectation la satisfaisant. -/
def isSatisfiable (f : Formula n) : Prop :=
  ∃ x, formulaSatisfied x f

/--
Pénalité d'un littéral : 0 si le littéral est satisfait, 1 sinon.
Correspond au facteur polynomial $(1 - x_i)$ pour un littéral positif $x_i$,
ou $x_i$ pour un littéral négatif $\lnot x_i$.
-/
def literalPenalty (x : Assignment n) (l : Literal n) : ℕ :=
  if evalLiteral x l then 0 else 1

/--
Pénalité d'une clause : produit des pénalités de ses littéraux.
Vaut 0 si la clause est satisfaite, 1 si elle ne l'est pas.
-/
def clausePenalty (x : Assignment n) (c : Clause n) : ℕ :=
  (c.map (literalPenalty x)).prod

/--
Énergie SAT : somme des pénalités de toutes les clauses.
Toujours ≥ 0 (somme de termes dans {0, 1}), nulle ssi toutes les clauses
sont satisfaites.
-/
def ESAT (f : Formula n) (x : Assignment n) : ℕ :=
  (f.map (clausePenalty x)).sum

-- ==================== Lemmes auxiliaires ====================

lemma literalPenalty_eq_zero (x : Assignment n) (l : Literal n) :
    literalPenalty x l = 0 ↔ evalLiteral x l = true := by
  unfold literalPenalty
  split <;> simp_all

/-- Pour une liste de naturels, le produit est nul ssi un élément est nul. -/
lemma list_prod_eq_zero_iff (l : List ℕ) :
    l.prod = 0 ↔ ∃ a ∈ l, a = 0 := by
  induction l with
  | nil => simp
  | cons a as ih =>
    simp only [List.prod_cons, Nat.mul_eq_zero]
    constructor
    · intro h
      cases h with
      | inl ha =>
        subst ha
        exact ⟨0, List.mem_cons_self 0 as, rfl⟩
      | inr h =>
        obtain ⟨b, hb, hb0⟩ := ih.mp h
        exact ⟨b, List.mem_cons_of_mem a hb, hb0⟩
    · intro h
      obtain ⟨b, hb, hb0⟩ := h
      subst hb0
      cases hb with
      | inl ha =>
        subst ha
        simp
      | inr hb' =>
        exact Or.inr (ih.mpr ⟨0, hb', rfl⟩)

/-- Pour une liste de naturels, la somme est nulle ssi tous les éléments sont nuls. -/
lemma list_sum_eq_zero_iff (l : List ℕ) :
    l.sum = 0 ↔ ∀ a ∈ l, a = 0 := by
  induction l with
  | nil => simp
  | cons a as ih =>
    simp only [List.sum_cons, Nat.add_eq_zero_iff]
    constructor
    · intro h
      rcases h with ⟨ha, h⟩
      subst ha
      intro b hb
      cases hb with
      | inl hb0 =>
        subst hb0
        rfl
      | inr hb' =>
        exact ih.mp h b hb'
    · intro h
      have ha : a = 0 := h a (List.mem_cons_self a as)
      have has : as.sum = 0 := ih.mpr fun b hb => h b (List.mem_cons_of_mem a hb)
      exact ⟨ha, has⟩

/-- La pénalité d'une clause est nulle ssi la clause est satisfaite. -/
lemma clausePenalty_eq_zero (x : Assignment n) (c : Clause n) :
    clausePenalty x c = 0 ↔ clauseSatisfied x c := by
  unfold clausePenalty clauseSatisfied
  rw [list_prod_eq_zero_iff]
  constructor
  · rintro ⟨a, ha, ha0⟩
    obtain ⟨l, hl, rfl⟩ := List.mem_map.mp ha
    rw [literalPenalty_eq_zero] at ha0
    exact ⟨l, hl, ha0⟩
  · rintro ⟨l, hl, hl0⟩
    refine ⟨literalPenalty x l, List.mem_map.mpr ⟨l, hl, rfl⟩, ?_⟩
    rw [literalPenalty_eq_zero, hl0]

/-- L'énergie SAT est nulle ssi la formule est satisfaite. -/
lemma ESAT_eq_zero (f : Formula n) (x : Assignment n) :
    ESAT f x = 0 ↔ formulaSatisfied x f := by
  unfold ESAT formulaSatisfied
  rw [list_sum_eq_zero_iff]
  constructor
  · intro h c hc
    have := h (clausePenalty x c) (List.mem_map.mpr ⟨c, hc, rfl⟩)
    rwa [clausePenalty_eq_zero] at this
  · intro h a ha
    obtain ⟨c, hc, rfl⟩ := List.mem_map.mp ha
    rw [clausePenalty_eq_zero]
    exact h c hc

-- ==================== Théorème principal ====================

/--
**Théorème 7.10** : $\min_x E_{\mathrm{SAT}}(x) = 0$ ssi la formule est
satisfiable, et les minimiseurs sont alors exactement les affectations
satisfaisantes.

Puisque $E_{\mathrm{SAT}}(x) \ge 0$ pour toute affectation $x$ (c'est une
somme d'entiers naturels), $\min_x E_{\mathrm{SAT}}(x) = 0$ équivaut à
l'existence d'une affectation d'énergie nulle. La démonstration repose sur
le fait qu'une somme de termes non négatifs est nulle ssi chaque terme est
nul (et de même pour un produit de termes dans $\{0, 1\}$).
-/
theorem enonce (f : Formula n) :
    ((∃ x, ESAT f x = 0) ↔ isSatisfiable f) ∧
    (∀ x, ESAT f x = 0 ↔ formulaSatisfied x f) := by
  constructor
  · constructor
    · rintro ⟨x, hx⟩
      rw [ESAT_eq_zero] at hx
      exact ⟨x, hx⟩
    · rintro ⟨x, hx⟩
      exact ⟨x, (ESAT_eq_zero f x).mpr hx⟩
  · intro x
    exact ESAT_eq_zero f x