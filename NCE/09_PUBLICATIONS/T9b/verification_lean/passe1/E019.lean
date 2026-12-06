import Mathlib

-- ==========================================================================
-- Types du lambda-calcul simplement typé
-- ==========================================================================

inductive Ty : Type where
  | base : String → Ty
  | arrow : Ty → Ty → Ty
  deriving DecidableEq

-- ==========================================================================
-- Termes avec indices de De Bruijn
-- ==========================================================================

inductive Term : Type where
  | var : Nat → Term
  | app : Term → Term → Term
  | lam : Ty → Term → Term

-- ==========================================================================
-- Contextes de typage (listes de types, variable 0 en tête)
-- ==========================================================================

abbrev Ctxt := List Ty

-- ==========================================================================
-- Jugement de typage  Γ ⊢ t : A
-- ==========================================================================

inductive HasType : Ctxt → Term → Ty → Prop where
  | var {Γ i A} : Γ[i]? = some A → HasType Γ (Term.var i) A
  | app {Γ t₁ t₂ A B} :
      HasType Γ t₁ (Ty.arrow A B) → HasType Γ t₂ A →
      HasType Γ (Term.app t₁ t₂) B
  | lam {Γ t A B} :
      HasType (A :: Γ) t B → HasType Γ (Term.lam A t) (Ty.arrow A B)

-- ==========================================================================
-- Insertion d'un type à une position dans un contexte
-- ==========================================================================

def insertAt : Nat → Ty → Ctxt → Ctxt
  | 0, C, Γ => C :: Γ
  | n + 1, C, A :: Γ => A :: insertAt n C Γ
  | _ + 1, _, [] => []

-- ==========================================================================
-- Affaiblissement (weaken) : incrémente les variables libres ≥ k
-- ==========================================================================

def weaken (k : Nat) : Term → Term
  | Term.var i => if i ≥ k then Term.var (i + 1) else Term.var i
  | Term.app t₁ t₂ => Term.app (weaken k t₁) (weaken k t₂)
  | Term.lam A t => Term.lam A (weaken (k + 1) t)

-- ==========================================================================
-- Substitution  substAt s k t  : remplace la variable k par s dans t,
-- décrémente les variables > k de 1 (substitution de De Bruijn correcte)
-- ==========================================================================

def substAt (s : Term) (k : Nat) : Term → Term
  | Term.var i => if i = k then s else if i > k then Term.var (i - 1) else Term.var i
  | Term.app t₁ t₂ => Term.app (substAt s k t₁) (substAt s k t₂)
  | Term.lam A t => Term.lam A (substAt (weaken 0 s) (k + 1) t)

-- ==========================================================================
-- Réduction small-step (β-réduction + congruence applicative)
-- ==========================================================================

inductive Step : Term → Term → Prop where
  | beta {A t s} : Step (Term.app (Term.lam A t) s) (substAt s 0 t)
  | app_left {t₁ t₁' t₂} : Step t₁ t₁' → Step (Term.app t₁ t₂) (Term.app t₁' t₂)
  | app_right {t₁ t₂ t₂'} : Step t₂ t₂' → Step (Term.app t₁ t₂) (Term.app t₁ t₂')

-- ==========================================================================
-- Lemme d'affaiblissement du typage
-- ==========================================================================

theorem weaken_preserves_type {Γ : Ctxt} {t : Term} {A B : Ty}
    (ht : HasType Γ t A) :
    HasType (B :: Γ) (weaken 0 t) A := by
  induction ht generalizing B with
  | var i h =>
      simp [weaken]
      split <;> rename_i hif
      · -- i ≥ 0 est toujours vrai pour Nat, donc ce cas est le seul possible
        apply HasType.var
        simpa [List.getElem?_cons_succ] using h
      · contradiction
  | app _ _ ih₁ ih₂ =>
      simp [weaken]
      exact HasType.app ih₁ ih₂
  | lam C _ ih =>
      simp [weaken]
      apply HasType.lam
      -- On doit montrer que weaken (0+1) t est bien typé dans C :: B :: Γ
      -- Par IH appliquée au contexte étendu par C
      have h_wk := @ih C B
      simpa using h_wk

-- ==========================================================================
-- Substitution préserve le typage
-- ==========================================================================

theorem subst_preserves_type {Γ : Ctxt} {s t : Term} {A B : Ty}
    (hs : HasType Γ s A)
    (ht : HasType (A :: Γ) t B) :
    HasType Γ (substAt s 0 t) B := by
  induction ht generalizing s with
  | var i h =>
      simp [substAt]
      split <;> rename_i hif
      · -- i = 0 : on substitue s, et hs donne Γ ⊢ s : A
        injection h with heq
        subst heq
        exact hs
      · split <;> rename_i hgt
        · -- i > 0 : variable décalée, on utilise getElem?_cons_succ
          apply HasType.var
          simpa [List.getElem?_cons_succ] using h
        · -- i < 0 impossible pour Nat, mais si i ≠ 0 et ¬(i > 0) alors faux
          cases i <;> simp_all
  | app _ _ ih₁ ih₂ =>
      simp [substAt]
      exact HasType.app (ih₁ hs) (ih₂ hs)
  | lam C _ ih =>
      simp [substAt]
      apply HasType.lam
      -- Dans le corps du lambda, on substitue (weaken 0 s) à l'indice 1
      -- Le contexte est C :: A :: Γ, et weaken 0 s a type A dans C :: Γ
      have hwk := weaken_preserves_type hs
      exact ih hwk

-- ==========================================================================
-- Théorème de préservation (Subject Reduction)
-- ==========================================================================

theorem enonce {Γ : Ctxt} {t t' : Term} {A : Ty}
    (ht : HasType Γ t A)
    (hstep : Step t t') :
    HasType Γ t' A := by
  induction hstep generalizing Γ A with
  | beta =>
      -- t = app (lam A₀ body) arg, t' = substAt arg 0 body
      -- De ht : HasType Γ (app (lam A₀ body) arg) A
      -- on obtient par inversion : HasType (A₀ :: Γ) body A et HasType Γ arg A₀
      cases ht with
      | app h_lam h_arg =>
          cases h_lam with
          | lam h_body =>
              exact subst_preserves_type h_arg h_body
  | app_left h_step ih =>
      cases ht with
      | app h₁ h₂ =>
          exact HasType.app (ih h₁) h₂
  | app_right h_step ih =>
      cases ht with
      | app h₁ h₂ =>
          exact HasType.app h₁ (ih h₂)