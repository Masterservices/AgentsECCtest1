import Mathlib

/-!
# Le Lambda-calcul, Chapitre 9
## Corollaire : non-typabilité de Ω et de Y dans le lambda-calcul simplement typé

On formalise le lambda-calcul simplement typé (avec indices de de Bruijn) et l'on
prouve que Ω = (λx. x x)(λx. x x) et Y = λf. (λx. f(x x))(λx. f(x x)) ne sont
pas typables. La raison profonde est que l'auto-application x x impose la contrainte
impossible τ = τ → σ sur des types qui sont des arbres finis.
-/

/-- Types simples : un type de base et le connecteur flèche. -/
inductive Ty : Type
  | base : Ty
  | arrow : Ty → Ty → Ty

/-- Termes du lambda-calcul pur avec indices de de Bruijn. -/
inductive Tm : Type
  | var : Nat → Tm
  | app : Tm → Tm → Tm
  | lam : Tm → Tm

/-- Recherche du type de la variable de de Bruijn `i` dans le contexte `Γ`.
    On évite `List.get?` en définissant explicitement cette fonction de lookup. -/
def lookup : List Ty → Nat → Option Ty
  | [], _ => none
  | t :: _, 0 => some t
  | _ :: Γ, n + 1 => lookup Γ n

/-- Jugement de typage du lambda-calcul simplement typé.
    `HasType Γ t τ` signifie que le terme `t` admet le type `τ` dans le contexte `Γ`. -/
inductive HasType : List Ty → Tm → Ty → Prop
  | var {Γ i τ} :
      lookup Γ i = some τ → HasType Γ (Tm.var i) τ
  | app {Γ t₁ t₂ τ₁ τ₂} :
      HasType Γ t₁ (Ty.arrow τ₁ τ₂) →
      HasType Γ t₂ τ₁ →
      HasType Γ (Tm.app t₁ t₂) τ₂
  | lam {Γ t τ₁ τ₂} :
      HasType (τ₁ :: Γ) t τ₂ →
      HasType Γ (Tm.lam t) (Ty.arrow τ₁ τ₂)

/-! ### Lemme clé sur les types : aucune solution à τ = τ → σ -/

/-- Aucun type (arbre fini) ne vérifie τ = τ → σ.
    Preuve par induction sur τ en généralisant σ. -/
theorem Ty.neq_arrow_self (τ σ : Ty) : τ ≠ Ty.arrow τ σ := by
  revert σ
  induction τ with
  | base =>
      intro σ h
      cases h
  | arrow α β ihα _ihβ =>
      intro σ h
      injection h with h₁ h₂
      exact ihα β h₁

/-! ### Définitions des termes Ω et Y -/

/-- δ = λx. x x -/
def delta : Tm := Tm.lam (Tm.app (Tm.var 0) (Tm.var 0))

/-- Ω = (λx. x x)(λx. x x) -/
def Omega : Tm := Tm.app delta delta

/-- Y = λf. (λx. f(x x))(λx. f(x x))
    Sous λf (indice 1 pour f) et λx (indice 0 pour x) :
    f(x x) s'écrit app (var 1) (app (var 0) (var 0)). -/
def Y : Tm := Tm.lam (Tm.app
  (Tm.lam (Tm.app (Tm.var 1) (Tm.app (Tm.var 0) (Tm.var 0))))
  (Tm.lam (Tm.app (Tm.var 1) (Tm.app (Tm.var 0) (Tm.var 0)))))

/-! ### Lemmes d'inversion et d'unicité pour le typage -/

/-- Extraction de la preuve d'égalité pour une variable typée. -/
theorem HasType.var_proof {Γ i τ} (h : HasType Γ (Tm.var i) τ) : lookup Γ i = some τ :=
  match h with
  | .var e => e

/-- Unicité du type d'une variable dans un contexte donné.
    `injection` résout directement le but en substituant et en appliquant `rfl`. -/
theorem HasType.var_eq {Γ i τ₁ τ₂}
    (h₁ : HasType Γ (Tm.var i) τ₁) (h₂ : HasType Γ (Tm.var i) τ₂) : τ₁ = τ₂ := by
  have e₁ := HasType.var_proof h₁
  have e₂ := HasType.var_proof h₂
  have : some τ₁ = some τ₂ := by rw [← e₁, e₂]
  injection this

/-- Inversion du typage pour les abstractions.
    Le constructeur `lam` n'a qu'un seul argument explicite (la prémisse),
    les types τ₁ et τ₂ sont des paramètres implicites unifiés automatiquement. -/
theorem HasType.lam_inv {Γ t τ} (h : HasType Γ (Tm.lam t) τ) :
    ∃ τ₁ τ₂, τ = Ty.arrow τ₁ τ₂ ∧ HasType (τ₁ :: Γ) t τ₂ := by
  cases h with
  | lam h' => exact ⟨_, _, rfl, h'⟩

/-- Inversion du typage pour les applications.
    Le constructeur `app` a deux arguments explicites (les deux prémisses). -/
theorem HasType.app_inv {Γ t₁ t₂ τ} (h : HasType Γ (Tm.app t₁ t₂) τ) :
    ∃ τ₁, HasType Γ t₁ (Ty.arrow τ₁ τ) ∧ HasType Γ t₂ τ₁ := by
  cases h with
  | app h₁ h₂ => exact ⟨_, h₁, h₂⟩

/-! ### Preuves de non-typabilité -/

/-- Le sous-terme x x (auto-application) n'est typable dans aucun contexte.
    Preuve : si var 0 a le type τ₁ → τ (pour être appliqué) et aussi le type τ₁
    (pour être l'argument), alors τ₁ = τ₁ → τ, ce qui contredit `Ty.neq_arrow_self`. -/
theorem not_typable_xx {Γ τ} : ¬ HasType Γ (Tm.app (Tm.var 0) (Tm.var 0)) τ := by
  intro h
  rcases HasType.app_inv h with ⟨τ₁, h₁, h₂⟩
  have h_eq : Ty.arrow τ₁ τ = τ₁ := HasType.var_eq h₁ h₂
  exact Ty.neq_arrow_self τ₁ τ h_eq.symm

/-- δ = λx. x x n'est pas typable. -/
theorem not_typable_delta {Γ τ} : ¬ HasType Γ delta τ := by
  intro h
  rcases HasType.lam_inv h with ⟨_τ₁, _τ₂, rfl, h_inner⟩
  exact not_typable_xx h_inner

/-- Ω = (λx. x x)(λx. x x) n'est pas typable.
    Si Ω l'était, le terme fonction δ = λx. x x devrait être typable. -/
theorem not_typable_Omega {Γ τ} : ¬ HasType Γ Omega τ := by
  intro h
  rcases HasType.app_inv h with ⟨_τ₁, h₁, _⟩
  exact not_typable_delta h₁

/-- Y = λf. (λx. f(x x))(λx. f(x x)) n'est pas typable.
    En déroulant les inversions de typage, on retombe sur le sous-terme
    x x (var 0 appliqué à var 0) qui doit être typable dans un certain contexte,
    ce qui contredit `not_typable_xx`. -/
theorem not_typable_Y {Γ τ} : ¬ HasType Γ Y τ := by
  intro h
  rcases HasType.lam_inv h with ⟨_τ_f, _, rfl, h_body⟩
  rcases HasType.app_inv h_body with ⟨_τ_arg, h₁, _⟩
  rcases HasType.lam_inv h₁ with ⟨_, _, rfl, h_inner⟩
  rcases HasType.app_inv h_inner with ⟨_, _, h₄⟩
  exact not_typable_xx h₄

/-- **Énoncé principal du corollaire** : Ω et Y ne sont pas typables
    dans le lambda-calcul simplement typé. -/
theorem enonce :
    (∀ Γ τ, ¬ HasType Γ Omega τ) ∧ (∀ Γ τ, ¬ HasType Γ Y τ) := by
  constructor
  · intro Γ τ
    exact not_typable_Omega
  · intro Γ τ
    exact not_typable_Y