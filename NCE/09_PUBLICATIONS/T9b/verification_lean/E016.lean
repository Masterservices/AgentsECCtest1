import Mathlib

namespace Peirce

-- ============ Syntaxe du lambda-calcul simplement typé (fragment implicatif) ============

inductive Ty : Type where
  | base : Nat → Ty
  | arrow : Ty → Ty → Ty

inductive Tm : Type where
  | var : Nat → Tm
  | app : Tm → Tm → Tm
  | lam : Ty → Tm → Tm

def lookup : List Ty → Nat → Option Ty
  | [], _ => none
  | T :: _, 0 => some T
  | _ :: Γ, i+1 => lookup Γ i

inductive HasType : List Ty → Tm → Ty → Prop where
  | var {Γ i A} : lookup Γ i = some A → HasType Γ (Tm.var i) A
  | app {Γ f x A B} : HasType Γ f (Ty.arrow A B) → HasType Γ x A → HasType Γ (Tm.app f x) B
  | lam {Γ u A B} : HasType (A :: Γ) u B → HasType Γ (Tm.lam A u) (Ty.arrow A B)

def peirce (A B : Ty) : Ty :=
  Ty.arrow (Ty.arrow (Ty.arrow A B) A) A

-- ============ Lemmes auxiliaires ============

theorem none_ne_some {α : Type} (a : α) : (none : Option α) ≠ some a := by
  intro h
  have h₁ : Option.isSome none = Option.isSome (some a) := by rw [h]
  simp [Option.isSome] at h₁
  cases h₁

-- ============ Modèle de Kripke à deux mondes ============

inductive World : Type where | w0 | w1
  deriving DecidableEq

def World.le (w w' : World) : Prop :=
  match w, w' with
  | .w0, _ => True
  | .w1, .w0 => False
  | .w1, .w1 => True

instance : LE World := ⟨World.le⟩

theorem World.le_refl (w : World) : w ≤ w := by
  cases w <;> dsimp [World.le] <;> trivial

theorem World.le_trans {w₁ w₂ w₃ : World} (h₁ : w₁ ≤ w₂) (h₂ : w₂ ≤ w₃) : w₁ ≤ w₃ := by
  cases w₁
  · dsimp [World.le]; trivial
  · cases w₂
    · dsimp [World.le] at h₁; exact False.elim h₁
    · cases w₃
      · dsimp [World.le] at h₂; exact False.elim h₂
      · dsimp [World.le]; trivial

def IsUpClosed (s : Set World) : Prop :=
  ∀ {w w'}, w ∈ s → w ≤ w' → w' ∈ s

def Valuation := Nat → Set World

def ValidValuation (v : Valuation) : Prop :=
  ∀ i, IsUpClosed (v i)

def interp : Ty → Valuation → Set World
  | .base i, v => v i
  | .arrow S T, v => {w | ∀ w', w ≤ w' → w' ∈ interp S v → w' ∈ interp T v}

theorem interp_up_closed (T : Ty) (v : Valuation) (hv : ValidValuation v) :
    IsUpClosed (interp T v) := by
  induction T with
  | base i => exact hv i
  | arrow S T _ihS _ihT =>
      intros w w' hw hwle
      dsimp [interp] at hw ⊢
      intros w'' hw'' hs
      exact hw w'' (World.le_trans hwle hw'') hs

-- ============ Correction (Soundness) ============

theorem soundness {Γ : List Ty} {t : Tm} {T : Ty} :
    HasType Γ t T →
    ∀ (v : Valuation) (hv : ValidValuation v) (w : World)
    (hctx : ∀ (i : Nat) (S : Ty), lookup Γ i = some S → w ∈ interp S v) →
    w ∈ interp T v
  | .var h, v, _hv, w, hctx => hctx _ _ h
  | .app hf hx, v, hv, w, hctx => by
      have IHf := soundness hf v hv w hctx
      have IHx := soundness hx v hv w hctx
      dsimp [interp] at IHf
      exact IHf w (World.le_refl w) IHx
  | .lam hu, v, hv, w, hctx => by
      dsimp [interp]
      intros w' hw' hs
      apply soundness hu v hv w'
      intros i C hi
      cases i with
      | zero =>
          dsimp [lookup] at hi
          injection hi with hC
          subst hC
          exact hs
      | succ j =>
          dsimp [lookup] at hi
          have h_up : IsUpClosed (interp C v) := interp_up_closed C v hv
          exact h_up (hctx j C hi) hw'

-- ============ Contre-modèle de Kripke ============

def v_counter : Valuation
  | 0 => {World.w1}
  | _ + 1 => ∅

theorem v_counter_valid : ValidValuation v_counter := by
  intro i
  cases i with
  | zero =>
      intros w w' hw hwle
      simp only [Set.mem_singleton_iff] at hw ⊢
      subst hw
      cases w' with
      | w0 =>
          dsimp [World.le] at hwle
          exact False.elim hwle
      | w1 => rfl
  | succ _i =>
      intros w w' hw _hwle
      simp at hw
      exact False.elim hw

-- ============ Calcul dans le contre-modèle ============

theorem interp_arrow_base0_base1_empty :
    interp (.arrow (.base 0) (.base 1)) v_counter = ∅ := by
  ext w
  dsimp [interp, v_counter]
  simp only [Set.mem_setOf_eq, Set.mem_empty_iff_false, Set.mem_singleton_iff]
  constructor
  · intro h
    have hw1 : w ≤ World.w1 := by cases w <;> (dsimp [World.le]; trivial)
    exact h World.w1 hw1 rfl
  · intro h
    exact False.elim h

theorem interp_arrow_arrow_base0_base1_base0_univ :
    interp (.arrow (.arrow (.base 0) (.base 1)) (.base 0)) v_counter = Set.univ := by
  apply Set.eq_univ_of_forall
  intro w
  dsimp [interp]
  intro w' _hw' h
  rw [interp_arrow_base0_base1_empty] at h
  cases h

theorem w0_notin_peirce :
    World.w0 ∉ interp (peirce (.base 0) (.base 1)) v_counter := by
  intro h
  dsimp [peirce, interp] at h
  have h1 : World.w0 ∈ interp (.arrow (.arrow (.base 0) (.base 1)) (.base 0)) v_counter := by
    rw [interp_arrow_arrow_base0_base1_base0_univ]
    trivial
  have h2 : World.w0 ∈ interp (.base 0) v_counter := h World.w0 (World.le_refl World.w0) h1
  dsimp [interp, v_counter] at h2
  simp only [Set.mem_singleton_iff] at h2
  have hne : World.w0 ≠ World.w1 := by decide
  exact hne h2

-- ============ Théorème principal ============

theorem enonce : ¬ ∃ (t : Tm), HasType [] t (peirce (.base 0) (.base 1)) := by
  intro ⟨t, ht⟩
  have hs := soundness ht v_counter v_counter_valid World.w0
  have hctx : ∀ (i : Nat) (S : Ty), lookup [] i = some S → World.w0 ∈ interp S v_counter := by
    intro i S h
    have hnone : lookup [] i = none := rfl
    rw [hnone] at h
    exact (none_ne_some S) h
  exact w0_notin_peirce (hs hctx)

end Peirce