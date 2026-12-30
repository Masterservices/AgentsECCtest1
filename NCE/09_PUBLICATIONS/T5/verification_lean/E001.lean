import Mathlib

abbrev Var : Type := ℕ

inductive Term : Type where
  | var : Var → Term
  | app : Term → Term → Term
  | lam : Var → Term → Term

namespace Term

def size : Term → ℕ
  | .var _ => 1
  | .app t₁ t₂ => 1 + t₁.size + t₂.size
  | .lam _ t => 1 + t.size

def depth : Term → ℕ
  | .var _ => 0
  | .app t₁ t₂ => 1 + max t₁.depth t₂.depth
  | .lam _ t => 1 + t.depth

def width : Term → ℕ
  | .var _ => 1
  | .app t₁ t₂ => t₁.width + t₂.width
  | .lam _ t => t.width

def bindings : Term → ℕ
  | .var _ => 0
  | .app t₁ t₂ => t₁.bindings + t₂.bindings
  | .lam _ t => 1 + t.bindings

def allVars : Term → Finset Var
  | .var x => {x}
  | .app t₁ t₂ => t₁.allVars ∪ t₂.allVars
  | .lam x t => {x} ∪ t.allVars

/-- Substitution libre M[y := z] : on ne descend pas sous un binder égal à y. --/
def subst (y z : Var) : Term → Term
  | .var x => if x = y then .var z else .var x
  | .app t₁ t₂ => .app (t₁.subst y z) (t₂.subst y z)
  | .lam x t => if x = y then .lam x t else .lam x (t.subst y z)

def freeOccs (x : Var) : Term → ℕ
  | .var w => if w = x then 1 else 0
  | .app t₁ t₂ => t₁.freeOccs x + t₂.freeOccs x
  | .lam w t => if w = x then 0 else t.freeOccs x

/-- Arbre syntaxique sans étiquettes de feuilles (les liens de λ sont conservés). --/
inductive SyntaxTree : Type
  | leaf : SyntaxTree
  | app : SyntaxTree → SyntaxTree → SyntaxTree
  | lam : Var → SyntaxTree → SyntaxTree

def toTree : Term → SyntaxTree
  | .var _ => .leaf
  | .app t₁ t₂ => .app t₁.toTree t₂.toTree
  | .lam x t => .lam x t.toTree

end Term

open Term

/-- Lemme 1.15 — neutralité du renommage. --/
theorem enonce (M : Term) (y z : Var) (hz : z ∉ M.allVars) :
    (M.subst y z).toTree = M.toTree ∧
    (M.subst y z).size = M.size ∧
    (M.subst y z).depth = M.depth ∧
    (M.subst y z).width = M.width ∧
    (M.subst y z).bindings = M.bindings ∧
    ∀ x, x ≠ y → x ≠ z → (M.subst y z).freeOccs x = M.freeOccs x := by
  induction M with
  | var w =>
    by_cases h : w = y
    -- Feuille y remplacée par la feuille z : même arbre (étiquette de feuille ignorée)
    · have hsub : subst y z (var w) = var z := by simp [subst, h]
      rw [hsub]
      refine ⟨rfl, rfl, rfl, rfl, rfl, ?_⟩
      intro x hx hy
      simp only [freeOccs]
      have hwx : w ≠ x := fun he => hx (he.symm.trans h)
      simp [Ne.symm hy, hwx]
    -- Feuille w ≠ y : terme inchangé
    · have hsub : subst y z (var w) = var w := by simp [subst, h]
      rw [hsub]
      exact ⟨rfl, rfl, rfl, rfl, rfl, fun _ _ _ => rfl⟩
  | app t₁ t₂ ih₁ ih₂ =>
    have hz₁ : z ∉ t₁.allVars := fun h => hz (Finset.mem_union_left _ h)
    have hz₂ : z ∉ t₂.allVars := fun h => hz (Finset.mem_union_right _ h)
    obtain ⟨htr₁, hs₁, hd₁, hw₁, hb₁, hf₁⟩ := ih₁ hz₁
    obtain ⟨htr₂, hs₂, hd₂, hw₂, hb₂, hf₂⟩ := ih₂ hz₂
    refine ⟨?_, ?_, ?_, ?_, ?_, ?_⟩
    · simp [subst, toTree, htr₁, htr₂]
    · simp [subst, size, hs₁, hs₂]
    · simp [subst, depth, hd₁, hd₂]
    · simp [subst, width, hw₁, hw₂]
    · simp [subst, bindings, hb₁, hb₂]
    · intro x hx hy
      simp [subst, freeOccs, hf₁ x hx hy, hf₂ x hx hy]
  | lam w t ih =>
    have hzt : z ∉ t.allVars := fun h => hz (Finset.mem_union_right _ h)
    by_cases hw : w = y
    -- Le binder est y : le corps n'est pas renommé (y est lié)
    · have hsub : subst y z (lam w t) = lam w t := by simp [subst, hw]
      rw [hsub]
      exact ⟨rfl, rfl, rfl, rfl, rfl, fun _ _ _ => rfl⟩
    -- Le binder n'est pas y : on raisonne sur le corps
    · have hsub : subst y z (lam w t) = lam w (subst y z t) := by simp [subst, hw]
      rw [hsub]
      obtain ⟨htr, hs, hd, hwd, hb, hf⟩ := ih hzt
      refine ⟨?_, ?_, ?_, ?_, ?_, ?_⟩
      · simp [toTree, htr]
      · simp [size, hs]
      · simp [depth, hd]
      · simp [width, hwd]
      · simp [bindings, hb]
      · intro x hx hy
        by_cases hxw : w = x
        · simp [freeOccs, hxw]
        · simp [freeOccs, hxw, hf x hx hy]