import Mathlib

/-!
# Théorème 2.5 — Unicité du type (Chapitre 2)
## « Du Lambda-calcul aux Preuves et à SAT »

**Énoncé :** Si Γ ⊢ M : A et Γ ⊢ M : B, alors A = B.
**Preuve :** Par induction sur la structure de M.

Note de modélisation : la recherche dans le contexte est assurée par
une fonction `lookup` déterministe, ce qui rend automatique l'unicité
du type pour les variables — l'hypothèse du livre « les variables sont
distinctes dans Γ » est donc implicitement satisfaite par construction.
-/

----------------------------------------------------------------------
-- Syntaxe des types
----------------------------------------------------------------------

/-- Types du lambda-calcul simplement typé. -/
inductive Ty : Type where
  | base  : Ty                 -- type atomique
  | arrow : Ty → Ty → Ty      -- type fonctionnel A → B
  deriving Repr

----------------------------------------------------------------------
-- Syntaxe des termes
----------------------------------------------------------------------

/-- Termes du lambda-calcul simplement typé.
    L'abstraction porte une annotation de type sur le lieur (λx:C. P). -/
inductive Tm : Type where
  | var : String → Tm               -- variable
  | abs : String → Ty → Tm → Tm    -- abstraction λx:C. P
  | app : Tm → Tm → Tm            -- application P Q
  deriving Repr

----------------------------------------------------------------------
-- Contexte de typage
----------------------------------------------------------------------

/-- Contexte de typage : liste de paires (nom de variable, type). -/
abbrev Ctx := List (String × Ty)

/-- Recherche du type d'une variable dans le contexte.
    Renvoie le type de la *première* occurrence de `x` (shadowing). -/
def lookup (Γ : Ctx) (x : String) : Option Ty :=
  match Γ with
  | []           => none
  | (y, A) :: Γ' => if x = y then some A else lookup Γ' x

----------------------------------------------------------------------
-- Relation de typage  Γ ⊢ M : A
----------------------------------------------------------------------

inductive HasType : Ctx → Tm → Ty → Prop where
  | var {Γ x A} :
      lookup Γ x = some A →
      HasType Γ (Tm.var x) A
  | abs {Γ x C P A'} :
      HasType ((x, C) :: Γ) P A' →
      HasType Γ (Tm.abs x C P) (Ty.arrow C A')
  | app {Γ P Q S T} :
      HasType Γ P (Ty.arrow S T) →
      HasType Γ Q S →
      HasType Γ (Tm.app P Q) T

----------------------------------------------------------------------
-- Lemmes auxiliaires sur les types
----------------------------------------------------------------------

/-- L'injectivité du constructeur `arrow` : deux types fonctionnels
    égaux ont même domaine et même codomaine. -/
theorem arrow_inj {A B C D : Ty} (h : Ty.arrow A B = Ty.arrow C D) :
    A = C ∧ B = D := by
  injection h with h₁ h₂
  exact ⟨h₁, h₂⟩

----------------------------------------------------------------------
-- Théorème 2.5 (Unicité du type)
----------------------------------------------------------------------

/-- **Théorème 2.5.** Si Γ ⊢ M : A et Γ ⊢ M : B, alors A = B. -/
theorem enonce : ∀ {Γ : Ctx} {M : Tm} {A B : Ty},
    HasType Γ M A → HasType Γ M B → A = B := by
  intro Γ M
  induction M generalizing Γ with
  | var x =>
      -- Cas M = x : seule la règle (Var) s'applique.
      intro A B hA hB
      cases hA with | var ha =>
      cases hB with | var hb =>
      -- ha : lookup Γ x = some A,  hb : lookup Γ x = some B
      -- Par déterminisme de lookup, some A = some B.
      have h : some A = some B := by rw [←ha, hb]
      -- injection résout directement le but A = B par injectivité de some
      injection h with h'
  | abs x C P ih =>
      -- Cas M = λx:C. P : seule la règle (Abs) s'applique.
      intro A B hA hB
      cases hA with | abs ha =>
      cases hB with | abs hb =>
      -- A = C → A',  B = C → B'
      -- ha : Γ,x:C ⊢ P : A',  hb : Γ,x:C ⊢ P : B'
      -- Par HI sur P dans le contexte étendu : A' = B'.
      -- ih infère le contexte (x,C)::Γ depuis les types de ha et hb
      exact congrArg (Ty.arrow C) (ih ha hb)
  | app P Q ihP _ihQ =>
      -- Cas M = P Q : seule la règle (App) s'applique.
      intro A B hA hB
      cases hA with | app hP _hQ =>
      cases hB with | app hP' _hQ' =>
      -- hP  : Γ ⊢ P : S₁ → A,  hP' : Γ ⊢ P : S₂ → B
      -- Par HI sur P : S₁ → A = S₂ → B,  donc A = B.
      -- ihP infère le contexte Γ depuis les types de hP et hP'
      have h := ihP hP hP'
      exact (arrow_inj h).2