import Mathlib

-- Termes du lambda-calcul (représentation nominale)
inductive Term : Type where
  | var : String → Term
  | app : Term → Term → Term
  | abs : String → Term → Term

-- Ensemble de toutes les variables (libres ou liées) apparaissant dans un terme
def allVars : Term → Set String
  | .var x => {x}
  | .app M N => allVars M ∪ allVars N
  | .abs x M => {x} ∪ allVars M

-- Substitution de variable M[x := y] (remplace les occurrences libres de x par y)
-- Correcte sous l'hypothèse que y n'apparaît pas dans M (pas de capture possible)
def substVar (x y : String) : Term → Term
  | .var z => if x = z then .var y else .var z
  | .app M N => .app (substVar x y M) (substVar x y N)
  | .abs z M => if x = z then .abs z M else .abs z (substVar x y M)

-- Alpha-équivalence : clôture réflexive, symétrique, transitive de l'axiome de
-- renommage, étendue à tous les contextes (application et abstraction)
inductive AlphaEq : Term → Term → Prop where
  | refl (M : Term) : AlphaEq M M
  | symm {M N : Term} : AlphaEq M N → AlphaEq N M
  | trans {M N P : Term} : AlphaEq M N → AlphaEq N P → AlphaEq M P
  | app_cong {M₁ M₂ N₁ N₂ : Term} :
      AlphaEq M₁ M₂ → AlphaEq N₁ N₂ → AlphaEq (.app M₁ N₁) (.app M₂ N₂)
  | abs_cong (x : String) {M₁ M₂ : Term} :
      AlphaEq M₁ M₂ → AlphaEq (.abs x M₁) (.abs x M₂)
  | alpha_rename (x y : String) (M : Term) :
      y ∉ allVars M →
      AlphaEq (.abs x M) (.abs y (substVar x y M))

-- Théorème : l'alpha-équivalence est une relation d'équivalence et une congruence
theorem enonce :
    -- 1. Réflexivité
    (∀ M, AlphaEq M M) ∧
    -- 2. Symétrie
    (∀ M N, AlphaEq M N → AlphaEq N M) ∧
    -- 3. Transitivité
    (∀ M N P, AlphaEq M N → AlphaEq N P → AlphaEq M P) ∧
    -- 4. Congruence pour l'application : M₁ =α M₂ et N₁ =α N₂ impliquent M₁ N₁ =α M₂ N₂
    (∀ M₁ M₂ N₁ N₂, AlphaEq M₁ M₂ → AlphaEq N₁ N₂ → AlphaEq (.app M₁ N₁) (.app M₂ N₂)) ∧
    -- 5. Congruence pour l'abstraction : M₁ =α M₂ implique λx.M₁ =α λx.M₂
    (∀ x M₁ M₂, AlphaEq M₁ M₂ → AlphaEq (.abs x M₁) (.abs x M₂)) ∧
    -- 6. Renommage compatible : M₁ =α M₂ et y frais impliquent λx.M₁ =α λy.M₂[y:=x]
    (∀ x y M₁ M₂, AlphaEq M₁ M₂ → y ∉ allVars M₂ →
      AlphaEq (.abs x M₁) (.abs y (substVar x y M₂))) := by
  refine ⟨?refl, ?symm, ?trans, ?app, ?abs, ?rename⟩
  · -- Réflexivité : immediate par le constructeur `refl`
    intro M
    exact AlphaEq.refl M
  · -- Symétrie : immediate par le constructeur `symm`
    intro M N h
    exact AlphaEq.symm h
  · -- Transitivité : immediate par le constructeur `trans`
    intro M N P h₁ h₂
    exact AlphaEq.trans h₁ h₂
  · -- Congruence pour l'application : immediate par `app_cong`
    intro M₁ M₂ N₁ N₂ hM hN
    exact AlphaEq.app_cong hM hN
  · -- Congruence pour l'abstraction : immediate par `abs_cong`
    intro x M₁ M₂ h
    exact AlphaEq.abs_cong x h
  · -- Renommage compatible avec l'alpha-équivalence
    intro x y M₁ M₂ h hfr
    -- Étape 1 : par congruence de l'abstraction, λx.M₁ =α λx.M₂
    have h₁ : AlphaEq (.abs x M₁) (.abs x M₂) := AlphaEq.abs_cong x h
    -- Étape 2 : par l'axiome de renommage (y est frais pour M₂), λx.M₂ =α λy.M₂[y:=x]
    have h₂ : AlphaEq (.abs x M₂) (.abs y (substVar x y M₂)) :=
      AlphaEq.alpha_rename x y M₂ hfr
    -- Étape 3 : par transitivité, λx.M₁ =α λy.M₂[y:=x]
    exact AlphaEq.trans h₁ h₂