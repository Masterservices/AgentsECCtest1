import Mathlib

/-!
# Chapitre 5 — Théorème de progrès

Si `∅ ⊢ t : A` (t clos et bien typé), alors `t` est une valeur,
ou il existe `t'` tel que `t → t'`.

Formalisation en indices de de Bruijn. Les valeurs sont les abstractions.
La réduction est la réduction β complète (β + congruences sous λ et dans
les sous-termes d'application).
-/}

namespace Chapitre5

/-- Types du λ-calcul simplement typé. -/}
inductive Ty where
  | base : Ty
  | arr  : Ty → Ty → Ty

/-- Termes (indices de de Bruijn). -/}
inductive Tm where
  | var : Nat → Tm
  | lam : Tm → Tm
  | app : Tm → Tm → Tm

/-- Une valeur est une abstraction λ. -/}
def Value : Tm → Prop
  | .lam _ => True
  | _      => False

/-- Décalage des variables libres de `c` à partir du seuil `d`. -/}
def shift (c d : Nat) (t : Tm) : Tm :=
  match t with
  | .var k     => .var (if k < d then k else k + c)
  | .lam t     => .lam (shift c (d + 1) t)
  | .app t1 t2 => .app (shift c d t1) (shift c d t2)

/-- Substitution de tête : `[N]M`, i.e. remplace l'index 0 par `N`
    et décrémente les variables libres supérieures (élimination du binders). -/}
def betaSubst (N : Tm) (M : Tm) : Tm :=
  match M with
  | .var 0     => N
  | .var (k+1) => .var k
  | .lam t     => .lam (betaSubst (shift 1 0 N) t)
  | .app t1 t2 => .app (betaSubst N t1) (betaSubst N t2)

/-- Réduction (β complète). -/}
inductive Step : Tm → Tm → Prop where
  | beta {M N : Tm} :
      Step (.app (.lam M) N) (betaSubst N M)
  | app₁ {t₁ t₁' t₂ : Tm} :
      Step t₁ t₁' → Step (.app t₁ t₂) (.app t₁' t₂)
  | app₂ {t₁ t₂ t₂' : Tm} :
      Step t₂ t₂' → Step (.app t₁ t₂) (.app t₁ t₂')
  | underLam {t t' : Tm} :
      Step t t' → Step (.lam t) (.lam t')

/-- Lookup dans un contexte de typage. -/}
def lookup (Γ : List Ty) (i : Nat) : Option Ty :=
  match Γ, i with
  | [], _ => none
  | A :: _, 0 => some A
  | _ :: Γ', i+1 => lookup Γ' i

/-- Jugement de typage `Γ ⊢ t : A`. -/}
inductive OfTy : List Ty → Tm → Ty → Prop where
  | var {Γ : List Ty} {i : Nat} {A : Ty} :
      lookup Γ i = some A → OfTy Γ (.var i) A
  | lam {Γ : List Ty} {A B : Ty} {M : Tm} :
      OfTy (A :: Γ) M B → OfTy Γ (.lam M) (.arr A B)
  | app {Γ : List Ty} {A B : Ty} {t₁ t₂ : Tm} :
      OfTy Γ t₁ (.arr A B) → OfTy Γ t₂ A → OfTy Γ (.app t₁ t₂) B

/-- Toute valeur est une abstraction. -/}
lemma value_is_lam {t : Tm} (h : Value t) : ∃ M, t = Tm.lam M := by
  cases t with
  | var k   => simp [Value] at h
  | lam M   => exact ⟨M, rfl⟩
  | app _ _ => simp [Value] at h

/-- Lookup dans une liste vide retourne toujours `none`. -/}
lemma lookup_nil (i : Nat) : lookup [] i = none := by
  cases i <;> rfl

/-- **Théorème de progrès** : un terme clos bien typé est une valeur
    ou admet au moins un pas de réduction. -/}
theorem enonce {t : Tm} {A : Ty} (h : OfTy [] t A) :
    Value t ∨ ∃ t', Step t t' := by
  induction h with
  | var hvar =>
      -- Contexte vide : impossible d'avoir une variable bien typée
      rw [lookup_nil] at hvar
      simp at hvar
  | lam _hbody _ih =>
      -- Une abstraction est une valeur
      exact Or.inl trivial
  | app _ht₁ _ht₂ ih₁ ih₂ =>
      cases ih₁ with
      | inr hstep =>
          -- t₁ réduit : réduction dans la position gauche
          exact Or.inr ⟨_, Step.app₁ hstep⟩
      | inl hval₁ =>
          -- t₁ est une valeur, donc une abstraction λ
          obtain ⟨M, hm⟩ := value_is_lam hval₁
          subst hm
          cases ih₂ with
          | inr hstep =>
              -- t₂ réduit : réduction dans la position droite
              exact Or.inr ⟨_, Step.app₂ hstep⟩
          | inl _hval₂ =>
              -- les deux sont des valeurs, t₁ = λM : règle β
              exact Or.inr ⟨_, Step.beta⟩

end Chapitre5
```