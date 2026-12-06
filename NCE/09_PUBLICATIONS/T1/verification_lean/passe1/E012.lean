import Mathlib

-- Types du lambda-calcul simplement typé
inductive Ty : Type where
  | base : String → Ty
  | arrow : Ty → Ty → Ty
  deriving Repr, DecidableEq

-- Termes du lambda-calcul
inductive Tm : Type where
  | var : String → Tm
  | abs : String → Ty → Tm → Tm
  | app : Tm → Tm → Tm
  deriving Repr

-- Contexte de typage : liste de déclarations où l'ajout se fait à droite (snoc)
inductive Ctx : Type where
  | empty : Ctx
  | snoc : Ctx → String → Ty → Ctx

-- Concaténation de contextes (Γ₁ ++ Γ₂ ajoute Γ₂ à la droite de Γ₁)
def Ctx.append : Ctx → Ctx → Ctx
  | Γ, .empty => Γ
  | Γ, .snoc Δ y τ => .snoc (Ctx.append Γ Δ) y τ

-- Recherche d'une variable dans le contexte (la plus à droite / la plus récente shadow les autres)
inductive Lookup : Ctx → String → Ty → Prop where
  | here {Γ x τ} : Lookup (Ctx.snoc Γ x τ) x τ
  | there {Γ x y τ σ} : x ≠ y → Lookup Γ x τ → Lookup (Ctx.snoc Γ y σ) x τ

-- Appartenance d'une variable au contexte
def Ctx.contains (Γ : Ctx) (x : String) : Prop := ∃ τ, Lookup Γ x τ

lemma contains_snoc {Γ : Ctx} {x y : String} {τ : Ty} :
    (Γ.snoc y τ).contains x ↔ x = y ∨ Γ.contains x := by
  constructor
  · intro h
    rcases h with ⟨ρ, h_l⟩
    cases h_l with
    | here => left; rfl
    | there _ h_Γ => right; exact ⟨ρ, h_Γ⟩
  · intro h
    cases h with
    | inl h_eq => subst h_eq; exact ⟨τ, Lookup.here⟩
    | inr h_Γ => 
      rcases h_Γ with ⟨ρ, h_l⟩
      by_cases h_eq : x = y
      · subst h_eq; exact ⟨τ, Lookup.here⟩
      · exact ⟨ρ, Lookup.there h_eq h_l⟩

lemma lookup_append {Γ Δ : Ctx} {z : String} {ρ : Ty} :
    Lookup (Γ.append Δ) z ρ ↔ 
    (Lookup Δ z ρ) ∨ (¬ Δ.contains z ∧ Lookup Γ z ρ) := by
  induction Δ generalizing Γ z ρ with
  | empty =>
    simp [Ctx.append, Ctx.contains]
    constructor
    · intro h; exact Or.inr ⟨fun h' => nomatch h', h⟩
    · intro h; cases h with | inr h => exact h.2
  | snoc Δ' y τ ih =>
    simp only [Ctx.append]
    rw [ih]
    constructor
    · intro h
      cases h with
      | here =>
        left
        exact Lookup.here
      | there hzy h_rest =>
        cases h_rest with
        | inl h_Δ' =>
          left
          exact Lookup.there hzy h_Δ'
        | inr h_Γ =>
          right
          constructor
          · intro h_cont
            rw [contains_snoc] at h_cont
            cases h_cont with
            | inl h_eq => contradiction
            | inr h_Δ'_cont => exact h_Γ.1 h_Δ'_cont
          · exact h_Γ.2
    · intro h
      cases h with
      | inl h_Δ =>
        cases h_Δ with
        | here => exact Lookup.here
        | there hzy h_Δ' =>
          right
          exact Lookup.there hzy (ih.mpr (Or.inl h_Δ'))
      | inr h_Γ =>
        right
        have h_not_Δ' : ¬ Δ'.contains z := by
          intro h_cont
          have h_cont_Δ : (Δ'.snoc y τ).contains z := by
            rw [contains_snoc]
            right; exact h_cont
          exact h_Γ.1 h_cont_Δ
        have hzy : z ≠ y := by
          intro h_eq; subst h_eq
          have h_cont_Δ : (Δ'.snoc y τ).contains y := ⟨τ, Lookup.here⟩
          exact h_Γ.1 h_cont_Δ
        exact Lookup.there hzy (ih.mpr (Or.inr ⟨h_not_Δ', h_Γ.2⟩))

-- Lemme auxiliaire : l'échange de deux éléments adjacents préserve le lookup
lemma lookup_exchange {Γ Δ : Ctx} {x y : String} {σ τ ρ : Ty} {z : String}
    (hxy : x ≠ y) :
    Lookup (Γ.snoc x σ |>.snoc y τ |>.append Δ) z ρ ↔ 
    Lookup (Γ.snoc y τ |>.snoc x σ |>.append Δ) z ρ := by
  rw [lookup_append, lookup_append]
  let M1 := Γ.snoc x σ |>.snoc y τ
  let M2 := Γ.snoc y τ |>.snoc x σ
  by_cases hzΔ : Δ.contains z
  · constructor
    · intro h; cases h with | inl h => exact h | inr h => contradiction
    · intro h; cases h with | inl h => exact h | inr h => contradiction
  · simp [hzΔ]
    have hM1 : Lookup M1 z ρ ↔ (z = y ∧ ρ = τ) ∨ (z ≠ y ∧ ((z = x ∧ ρ = σ) ∨ (z ≠ x ∧ Lookup Γ z ρ))) := by
      constructor
      · intro h
        cases h with
        | here => left; constructor <;> rfl
        | there hzy h_rest =>
          right
          constructor
          · exact hzy
          · cases h_rest with
            | here => left; constructor <;> rfl
            | there hzx h_Γ => right; constructor <;> assumption
      · intro h
        cases h with
        | inl h_eq => rcases h_eq with ⟨rfl, rfl⟩; exact Lookup.here
        | inr h_ne =>
          rcases h_ne with ⟨hzy, h_rest⟩
          cases h_rest with
          | inl h_eq => rcases h_eq with ⟨rfl, rfl⟩; exact Lookup.there hzy Lookup.here
          | inr h_ne' => rcases h_ne' with ⟨hzx, h_Γ⟩; exact Lookup.there hzy (Lookup.there hzx h_Γ)
    have hM2 : Lookup M2 z ρ ↔ (z = x ∧ ρ = σ) ∨ (z ≠ x ∧ ((z = y ∧ ρ = τ) ∨ (z ≠ y ∧ Lookup Γ z ρ))) := by
      constructor
      · intro h
        cases h with
        | here => left; constructor <;> rfl
        | there hzx h_rest =>
          right
          constructor
          · exact hzx
          · cases h_rest with
            | here => left; constructor <;> rfl
            | there hzy h_Γ => right; constructor <;> assumption
      · intro h
        cases h with
        | inl h_eq => rcases h_eq with ⟨rfl, rfl⟩; exact Lookup.here
        | inr h_ne =>
          rcases h_ne with ⟨hzx, h_rest⟩
          cases h_rest with
          | inl h_eq => rcases h_eq with ⟨rfl, rfl⟩; exact Lookup.there hzx Lookup.here
          | inr h_ne' => rcases h_ne' with ⟨hzy, h_Γ⟩; exact Lookup.there hzx (Lookup.there hzy h_Γ)
    rw [hM1, hM2]
    tauto

-- Jugement de typage : Γ ⊢ M : τ
inductive Typing : Ctx → Tm → Ty → Prop where
  | var {Γ x τ} : Lookup Γ x τ → Typing Γ (Tm.var x) τ
  | app {Γ M₁ M₂ τ₁ τ₂} : Typing Γ M₁ (Ty.arrow τ₁ τ₂) → Typing Γ M₂ τ₁ → Typing Γ (Tm.app M₁ M₂) τ₂
  | abs {Γ x M τ₁ τ₂} : Typing (Γ.snoc x τ₁) M τ₂ → Typing Γ (Tm.abs x τ₁ M) (Ty.arrow τ₁ τ₂)

lemma append_snoc (Γ Δ : Ctx) (z : String) (τ : Ty) :
    Γ.append (Δ.snoc z τ) = (Γ.append Δ).snoc z τ := by
  induction Δ with
  | empty => rfl
  | snoc Δ' y σ ih => simp [Ctx.append, ih]

-- Lemme d'échange (énoncé principal)
theorem enonce {Γ₁ Γ₂ : Ctx} {x y : String} {σ τ ρ : Ty} {M : Tm} 
    (hxy : x ≠ y)
    (h : Typing (Γ₁.snoc x σ |>.snoc y τ |>.append Γ₂) M ρ) :
    Typing (Γ₁.snoc y τ |>.snoc x σ |>.append Γ₂) M ρ := by
  induction h generalizing Γ₁ Γ₂ with
  | var Γ z ρ' h_lookup =>
    have h_ex := lookup_exchange (Γ := Γ₁) (Δ := Γ₂) (x := x) (y := y) (σ := σ) (τ := τ) (z := z) (ρ := ρ') hxy
    exact Typing.var (h_ex.mp h_lookup)
  | app Γ M₁ M₂ τ₁ τ₂ hM₁ hM₂ ihM₁ ihM₂ =>
    exact Typing.app (ihM₁ hxy) (ihM₂ hxy)
  | abs Γ z M τ₁ τ₂ hM ihM =>
    have h_ctx : Γ.snoc z τ₁ = Γ₁.snoc x σ |>.snoc y τ |>.append (Γ₂.snoc z τ₁) := by
      simp [append_snoc]
    rw [h_ctx] at hM ihM
    have h_ctx' : (Γ₁.snoc y τ |>.snoc x σ |>.append Γ₂).snoc z τ₁ = Γ₁.snoc y τ |>.snoc x σ |>.append (Γ₂.snoc z τ₁) := by
      simp [append_snoc]
    rw [← h_ctx']
    exact Typing.abs (ihM hxy)