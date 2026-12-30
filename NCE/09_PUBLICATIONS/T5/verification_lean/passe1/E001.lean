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

def subst (y z : Var) : Term → Term
  | .var x => if x = y then .var z else .var x
  | .app t₁ t₂ => .app (t₁.subst y z) (t₂.subst y z)
  | .lam x t => if x = y then .lam x t else .lam x (t.subst y z)

def freeOccs (x : Var) : Term → ℕ
  | .var w => if w = x then 1 else 0
  | .app t₁ t₂ => t₁.freeOccs x + t₂.freeOccs x
  | .lam w t => if w = x then 0 else t.freeOccs x

end Term

open Term

theorem enonce (M : Term) (y z : Var) (hz : z ∉ M.allVars) :
    (M.subst y z).size = M.size ∧
    (M.subst y z).depth = M.depth ∧
    (M.subst y z).width = M.width ∧
    (M.subst y z).bindings = M.bindings ∧
    ∀ x, x ≠ y → x ≠ z → (M.subst y z).freeOccs x = M.freeOccs x := by
  induction M with
  | var w =>
    by_cases h : w = y
    · -- M = y : une feuille remplace une feuille
      have hsub : subst y z (var w) = var z := if_pos h
      rw [hsub]
      refine ⟨rfl, rfl, rfl, rfl, ?_⟩
      intro x hx hy
      simp only [freeOccs]
      have hwx : w ≠ x := fun he => hx (he.symm.trans h)
      rw [if_neg (Ne.symm hy), if_neg hwx]
    -- M = w ≠ y : terme inchangé
    · have hsub : subst y z (var w) = var w := if_neg h
      rw [hsub]
      exact ⟨rfl, rfl, rfl, rfl, fun _ _ _ => rfl⟩
  | app t₁ t₂ ih₁ ih₂ =>
    have hzu : z ∉ t₁.allVars ∪ t₂.allVars := fun h => hz (by simpa [allVars] using h)
    obtain ⟨hz₁, hz₂⟩ := Finset.not_mem_union.mp hzu
    obtain ⟨hs₁, hd₁, hw₁, hb₁, hf₁⟩ := ih₁ hz₁
    obtain ⟨hs₂, hd₂, hw₂, hb₂, hf₂⟩ := ih₂ hz₂
    refine ⟨?_, ?_, ?_, ?_, ?_⟩
    · simp [subst, size, hs₁, hs₂]
    · simp [subst, depth, hd₁, hd₂]
    · simp [subst, width, hw₁, hw₂]
    · simp [subst, bindings, hb₁, hb₂]
    · intro x hx hy
      simp [subst, freeOccs, hf₁ x hx hy, hf₂ x hx hy]
  | lam w t ih =>
    have hzu : z ∉ ({w} : Finset Var) ∪ t.allVars := fun h => hz (by simpa [allVars] using h)
    obtain ⟨hz_w, hz_t⟩ := Finset.not_mem_union.mp hzu
    by_cases h : w = y
    -- λy.P : la liaison fait écran, le terme est inchangé
    · have hsub : subst y z (lam w t) = lam w t := if_pos h
      rw [hsub]
      exact ⟨rfl, rfl, rfl, rfl, fun _ _ _ => rfl⟩
    -- λw.P avec w ≠ y : w ≠ z car z n'apparaît pas dans M ;
    -- la clause de renommage ne se déclenche pas
    · have hsub : subst y z (lam w t) = lam w (t.subst y z) := if_neg h
      obtain ⟨hs, hd, hw, hb, hf⟩ := ih hz_t
      rw [hsub]
      refine ⟨?_, ?_, ?_, ?_, ?_⟩
      · simp [size, hs]
      · simp [depth, hd]
      · simp [width, hw]
      · simp [bindings, hb]
      · intro x hx hy
        by_cases hxw : w = x
        · simp [freeOccs, hxw]
        · simp [freeOccs, hxw, hf x hx hy]