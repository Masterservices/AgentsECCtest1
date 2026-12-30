import Mathlib

/-!
Formalisation de la Proposition 2.19 du livre
« Du Lambda-calcul aux Preuves et à SAT », chapitre 2.

On définit une famille de termes T_n par :
  T_0 = a  (une variable)
  T_{n+1} = a T_n T_n  (application curriifiée)

La taille en arbre |T_n|_t compte le nombre total de nœuds.
La taille en DAG |T_n|_d compte le nombre de sous-termes distincts.

Proposition 2.19 : |T_n|_t = 4·2^n - 3  et  |T_n|_d = 2n + 1
-/

inductive Term : Type
| var : ℕ → Term
| app : Term → Term → Term
deriving DecidableEq

namespace Term

/-- Taille en arbre (nombre de nœuds si on duplique les sous-termes partagés). -/
def size_tree : Term → ℕ
| .var _ => 1
| .app t₁ t₂ => 1 + size_tree t₁ + size_tree t₂

/-- Ensemble des sous-termes (nœuds du DAG). -/
def subterms : Term → Finset Term
| .var v => {.var v}
| .app t₁ t₂ => insert (.app t₁ t₂) (subterms t₁ ∪ subterms t₂)

/-- Taille en DAG : nombre de sous-termes distincts. -/
def size_dag (t : Term) : ℕ := (subterms t).card

lemma mem_subterms_size_le {t u : Term} (h : t ∈ subterms u) :
    size_tree t ≤ size_tree u := by
  induction u generalizing t with
  | var v =>
    simp [subterms] at h
    subst h
    simp [size_tree]
  | app u₁ u₂ ih₁ ih₂ =>
    simp only [subterms, Finset.mem_insert, Finset.mem_union] at h
    rcases h with h | h | h
    · subst h
      exact Nat.le_refl _
    · exact Nat.le_trans (ih₁ h) (by
        simp only [size_tree]
        omega)
    · exact Nat.le_trans (ih₂ h) (by
        simp only [size_tree]
        omega)

end Term

open Term

/-- La famille T_n du livre : T_0 = a, T_{n+1} = a T_n T_n. -/
def T : ℕ → Term
| 0 => .var 0
| n + 1 => .app (.app (.var 0) (T n)) (T n)

/-- Forme auxiliaire sans soustraction, suit la preuve du livre :
    |T_n|_t + 3 = 4·2^n. -/
theorem size_tree_T_aux : ∀ n, size_tree (T n) + 3 = 4 * 2^n
| 0 => by simp [T, size_tree]
| n + 1 => by
  have ih := size_tree_T_aux n
  have h : size_tree (T (n + 1)) + 3 = 2 * (size_tree (T n) + 3) := by
    show size_tree (app (app (.var 0) (T n)) (T n)) + 3 =
      2 * (size_tree (T n) + 3)
    simp only [size_tree]
    omega
  rw [h, ih]
  simp [pow_succ, Nat.mul_assoc, Nat.mul_comm]

theorem size_tree_T : ∀ n, size_tree (T n) = 4 * 2^n - 3 := by
  intro n
  have h := size_tree_T_aux n
  have hpow : 1 ≤ 2^n := by
    induction n with
    | zero => simp
    | succ n ih => simp [pow_succ]; omega
  have hpos : 3 ≤ 4 * 2^n := by omega
  omega

lemma var0_mem_subterms_T : ∀ n, var 0 ∈ subterms (T n)
| 0 => by simp [T, subterms]
| n + 1 => by
  have hT : T (n + 1) = app (app (.var 0) (T n)) (T n) := rfl
  rw [hT]
  simp only [subterms, Finset.mem_insert, Finset.mem_union]
  exact Or.inr (Or.inr (var0_mem_subterms_T n))

lemma subterms_T_succ (n : ℕ) :
    subterms (T (n + 1)) =
      insert (app (app (.var 0) (T n)) (T n))
        (insert (app (.var 0) (T n)) (subterms (T n))) := by
  have hvar : var 0 ∈ subterms (T n) := var0_mem_subterms_T n
  have hT : T (n + 1) = app (app (.var 0) (T n)) (T n) := rfl
  rw [hT]
  have h1 : subterms (app (app (.var 0) (T n)) (T n)) =
      insert (app (app (.var 0) (T n)) (T n))
        (subterms (app (.var 0) (T n)) ∪ subterms (T n)) := rfl
  rw [h1]
  have h2 : subterms (app (.var 0) (T n)) =
      insert (app (.var 0) (T n)) (subterms (.var 0) ∪ subterms (T n)) := rfl
  rw [h2]
  have h3 : subterms (.var 0) = {.var 0} := rfl
  rw [h3]
  have h4 : ({var 0} : Finset Term) ∪ subterms (T n) = subterms (T n) := by
    rw [Finset.union_eq_self_of_subset_left]
    intro x hx
    simp only [Finset.mem_singleton] at hx
    subst hx
    exact hvar
  rw [h4]
  rw [Finset.union_eq_self_of_subset_right (Finset.subset_insert _ _)]

lemma new_terms_not_in_subterms_T (n : ℕ) :
    app (app (.var 0) (T n)) (T n) ∉ subterms (T n) ∧
    app (.var 0) (T n) ∉ subterms (T n) := by
  constructor
  · intro h
    have hle := mem_subterms_size_le h
    simp only [size_tree] at hle
    omega
  · intro h
    have hle := mem_subterms_size_le h
    simp only [size_tree] at hle
    omega

lemma new_terms_distinct (n : ℕ) :
    app (app (.var 0) (T n)) (T n) ≠ app (.var 0) (T n) := by
  intro h
  have h1 : size_tree (app (app (.var 0) (T n)) (T n)) =
      size_tree (app (.var 0) (T n)) := by rw [h]
  simp only [size_tree] at h1
  omega

theorem size_dag_T : ∀ n, size_dag (T n) = 2 * n + 1 := by
  intro n
  induction n with
  | zero => simp [size_dag, T, subterms]
  | succ n ih =>
    simp only [size_dag]
    rw [subterms_T_succ n]
    have hA : app (app (.var 0) (T n)) (T n) ∉ subterms (T n) :=
      (new_terms_not_in_subterms_T n).1
    have hB : app (.var 0) (T n) ∉ subterms (T n) :=
      (new_terms_not_in_subterms_T n).2
    have hAB : app (app (.var 0) (T n)) (T n) ≠ app (.var 0) (T n) :=
      new_terms_distinct n
    have hA' : app (app (.var 0) (T n)) (T n) ∉
        insert (app (.var 0) (T n)) (subterms (T n)) := by
      simp only [Finset.mem_insert]
      rintro (h | h)
      · exact hAB h
      · exact hA h
    have key : Finset.card
        (insert (app (app (.var 0) (T n)) (T n))
          (insert (app (.var 0) (T n)) (subterms (T n)))) =
        Finset.card (subterms (T n)) + 2 := by
      simp only [Finset.card_insert]
      rw [if_neg hA', if_neg hB]
    rw [key]
    simp only [size_dag] at ih
    omega

theorem enonce : ∀ n : ℕ,
    size_tree (T n) = 4 * 2^n - 3 ∧ size_dag (T n) = 2 * n + 1 := by
  intro n
  exact ⟨size_tree_T n, size_dag_T n⟩