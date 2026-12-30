import Mathlib

/-!
# Bits et Trits, Chapitre 3 — Logique de Kleene forte (Théorème 3.1)

Formalisation du théorème 3.1 : dans le langage {¬, ∧, ∨, →_K},
toute formule φ(p₁,…,pₙ) vaut I quand toutes ses variables valent I.
Corollaire : la logique de Kleene forte n'a aucune tautologie.
-/

/-- Les trois valeurs de vérité de la logique de Kleene. -/
inductive Kleene : Type
  | T : Kleene  -- Vrai
  | I : Kleene  -- Indéterminé
  | F : Kleene  -- Faux

/-- Négation de Kleene forte : ¬T = F, ¬I = I, ¬F = T. -/
def Kleene.neg : Kleene → Kleene
  | T => F
  | I => I
  | F => T

/-- Conjonction de Kleene forte (min dans l'ordre F < I < T). -/
def Kleene.and : Kleene → Kleene → Kleene
  | T, T => T
  | T, I => I
  | T, F => F
  | I, T => I
  | I, I => I
  | I, F => F
  | F, T => F
  | F, I => F
  | F, F => F

/-- Disjonction de Kleene forte (max dans l'ordre F < I < T). -/
def Kleene.or : Kleene → Kleene → Kleene
  | T, T => T
  | T, I => T
  | T, F => T
  | I, T => T
  | I, I => I
  | I, F => I
  | F, T => T
  | F, I => I
  | F, F => F

/-- Implication de Kleene : p →_K q := ¬p ∨ q. -/
def Kleene.imp (p q : Kleene) : Kleene := Kleene.or (Kleene.neg p) q

/-- Formules propositionnelles du langage {¬, ∧, ∨, →_K}.
    Les variables sont indexées par ℕ. -/
inductive Formula : Type
  | var : Nat → Formula
  | neg : Formula → Formula
  | and : Formula → Formula → Formula
  | or  : Formula → Formula → Formula
  | imp : Formula → Formula → Formula

/-- Évaluation sémantique d'une formule sous une valuation v : ℕ → Kleene. -/
def Formula.eval (v : Nat → Kleene) : Formula → Kleene
  | var n   => v n
  | neg φ   => Kleene.neg (Formula.eval v φ)
  | and φ ψ => Kleene.and (Formula.eval v φ) (Formula.eval v ψ)
  | or  φ ψ => Kleene.or  (Formula.eval v φ) (Formula.eval v ψ)
  | imp φ ψ => Kleene.imp (Formula.eval v φ) (Formula.eval v ψ)

@[simp] lemma eval_var (v : Nat → Kleene) (n : Nat) :
  Formula.eval v (Formula.var n) = v n := rfl

@[simp] lemma eval_neg (v : Nat → Kleene) (φ : Formula) :
  Formula.eval v (Formula.neg φ) = Kleene.neg (Formula.eval v φ) := rfl

@[simp] lemma eval_and (v : Nat → Kleene) (φ ψ : Formula) :
  Formula.eval v (Formula.and φ ψ) = Kleene.and (Formula.eval v φ) (Formula.eval v ψ) := rfl

@[simp] lemma eval_or (v : Nat → Kleene) (φ ψ : Formula) :
  Formula.eval v (Formula.or φ ψ) = Kleene.or (Formula.eval v φ) (Formula.eval v ψ) := rfl

@[simp] lemma eval_imp (v : Nat → Kleene) (φ ψ : Formula) :
  Formula.eval v (Formula.imp φ ψ) = Kleene.imp (Formula.eval v φ) (Formula.eval v ψ) := rfl

@[simp] lemma neg_I : Kleene.neg Kleene.I = Kleene.I := rfl
@[simp] lemma and_I_I : Kleene.and Kleene.I Kleene.I = Kleene.I := rfl
@[simp] lemma or_I_I : Kleene.or Kleene.I Kleene.I = Kleene.I := rfl

/-- **Théorème 3.1** : Toute formule du langage de Kleene fort vaut I
    lorsque toutes ses variables valent I. -/
theorem enonce (φ : Formula) (v : Nat → Kleene) (h : ∀ n, v n = Kleene.I) :
  Formula.eval v φ = Kleene.I := by
  induction φ with
  | var n =>
    -- Variable : v n = I par hypothèse
    simp [h]
  | neg φ ih =>
    -- ¬I = I
    simp [ih]
  | and φ ψ ihφ ihψ =>
    -- min(I, I) = I
    simp [ihφ, ihψ]
  | or φ ψ ihφ ihψ =>
    -- max(I, I) = I
    simp [ihφ, ihψ]
  | imp φ ψ ihφ ihψ =>
    -- →_K se définit par ¬ et ∨ : ¬I ∨ I = I ∨ I = I
    simp [ihφ, ihψ, Kleene.imp]

/-- Une tautologie est une formule qui vaut T pour toute valuation. -/
def is_tautology (φ : Formula) : Prop :=
  ∀ v : Nat → Kleene, Formula.eval v φ = Kleene.T

/-- Les constructeurs I et T de Kleene sont distincts. -/
theorem I_ne_T : Kleene.I ≠ Kleene.T := by
  intro h
  let f : Kleene → Prop := fun k => match k with
    | Kleene.T => False
    | _ => True
  have hI : f Kleene.I := trivial
  have hT : f Kleene.T := h ▸ hI
  exact hT

/-- **Corollaire** : La logique de Kleene forte n'admet aucune tautologie. -/
theorem no_tautology (φ : Formula) : ¬ is_tautology φ := by
  intro ht
  let v₀ : Nat → Kleene := fun _ => Kleene.I
  have hI : Formula.eval v₀ φ = Kleene.I := enonce φ v₀ (fun _ => rfl)
  specialize ht v₀
  rw [hI] at ht
  exact I_ne_T ht