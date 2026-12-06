import Mathlib

/-!
# Lemme 1.24 — sd(M[x:=N]) ≤ sd(M) + sd(N)

Formalisation du lemme 1.24 du livre « Du Lambda-calcul aux Machines de Turing »,
chapitre 1.

On utilise une représentation "locally nameless" :
- Les variables libres sont représentées par des noms (Nat).
- Les variables liées sont représentées par des indices de de Bruijn (Nat).

Avec cette représentation, l'α-équivalence est l'égalité syntaxique,
ce qui simplifie la définition de sd (nombre de sous-termes distincts).
-/

/-- Termes du lambda-calcul (représentation locally nameless). -/
inductive Term : Type
  | fvar : Nat → Term    -- variable libre
  | bvar : Nat → Term    -- variable liée (indice de de Bruijn)
  | app  : Term → Term → Term
  | lam  : Term → Term   -- abstraction (lie `bvar 0`)
  deriving DecidableEq

/-- Substitution de la variable libre `x` par `N`. -/
def subst (x : Nat) (N : Term) : Term → Term
  | .fvar y  => if y = x then N else .fvar y
  | .bvar n  => .bvar n
  | .app M₁ M₂ => .app (subst x N M₁) (subst x N M₂)
  | .lam M   => .lam (subst x N M)

/-- Ensemble des sous-termes d'un terme (sans multiplicités). -/
def subterms : Term → Finset Term
  | .fvar x    => {.fvar x}
  | .bvar n    => {.bvar n}
  | .app M₁ M₂ => insert (.app M₁ M₂) (subterms M₁ ∪ subterms M₂)
  | .lam M     => insert (.lam M) (subterms M)

/-- `sd(M)` = nombre de sous-termes distincts de `M` (à α-éq. près, ici = éq. syntaxique). -/
def sd (M : Term) : Nat := (subterms M).card

/-!
**Lemme clé** (correspond à la première partie de la preuve du livre) :
tout sous-terme de `M[x:=N]` est soit de la forme `P[x:=N]` avec `P` sous-terme de `M`,
soit un sous-terme de `N`.
-/
lemma mem_subterms_subst {T M N : Term} {x : Nat} :
    T ∈ subterms (subst x N M) →
    (∃ P ∈ subterms M, T = subst x N P) ∨ T ∈ subterms N := by
  induction M generalizing T with
  | fvar y =>
    intro h
    by_cases hxy : y = x
    · simp only [subst, if_pos hxy] at h
      right
      exact h
    · simp only [subst, if_neg hxy] at h
      left
      refine ⟨.fvar y, Finset.mem_singleton.mpr rfl, ?_⟩
      rw [subst, if_neg hxy]
      exact Finset.mem_singleton.mp h
  | bvar n =>
    intro h
    left
    refine ⟨.bvar n, Finset.mem_singleton.mpr rfl, ?_⟩
    rw [subst]
    exact Finset.mem_singleton.mp h
  | app M₁ M₂ ih₁ ih₂ =>
    intro h
    simp only [subst] at h
    simp only [subterms, Finset.mem_insert, Finset.mem_union] at h
    rcases h with h | h | h
    · left
      refine ⟨.app M₁ M₂, Finset.mem_insert.mpr (Or.inl rfl), ?_⟩
      rw [subst]
      exact h
    · rcases ih₁ h with ⟨P, hP, rfl⟩ | hP
      · left
        exact ⟨P, Finset.mem_insert.mpr (Or.inr (Finset.mem_union_left _ hP)), rfl⟩
      · right
        exact hP
    · rcases ih₂ h with ⟨P, hP, rfl⟩ | hP
      · left
        exact ⟨P, Finset.mem_insert.mpr (Or.inr (Finset.mem_union_right _ hP)), rfl⟩
      · right
        exact hP
  | lam M ih =>
    intro h
    simp only [subst] at h
    simp only [subterms, Finset.mem_insert] at h
    rcases h with h | h
    · left
      refine ⟨.lam M, Finset.mem_insert.mpr (Or.inl rfl), ?_⟩
      rw [subst]
      exact h
    · rcases ih h with ⟨P, hP, rfl⟩ | hP
      · left
        exact ⟨P, Finset.mem_insert.mpr (Or.inr hP), rfl⟩
      · right
        exact hP

/-- **Lemme 1.24** : `sd(M[x:=N]) ≤ sd(M) + sd(N)` -/
theorem enonce (M N : Term) (x : Nat) : sd (subst x N M) ≤ sd M + sd N := by
  have h_sub : subterms (subst x N M) ⊆ (subterms M).image (subst x N) ∪ subterms N := by
    intro T hT
    rcases mem_subterms_subst hT with ⟨P, hP, rfl⟩ | hP
    · exact Finset.mem_union_left _ (Finset.mem_image.mpr ⟨P, hP, rfl⟩)
    · exact Finset.mem_union_right _ hP
  calc
    sd (subst x N M)
      = (subterms (subst x N M)).card := rfl
    _ ≤ ((subterms M).image (subst x N) ∪ subterms N).card :=
      Finset.card_le_card h_sub
    _ ≤ ((subterms M).image (subst x N)).card + (subterms N).card := by
      apply Finset.card_union_le
    _ ≤ (subterms M).card + (subterms N).card := by
      apply Nat.add_le_add_right
      exact Finset.card_image_le
    _ = sd M + sd N := rfl