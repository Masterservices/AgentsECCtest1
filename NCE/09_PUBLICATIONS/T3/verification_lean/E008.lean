import Mathlib

open Finset

inductive Literal : Type
| pos : ℕ → Literal
| neg : ℕ → Literal
deriving DecidableEq

namespace Literal

def complement : Literal → Literal
| pos v => neg v
| neg v => pos v

@[simp] theorem complement_involutive (l : Literal) : complement (complement l) = l := by
  cases l <;> rfl

def var : Literal → ℕ
| pos v => v
| neg v => v

def eval (a : ℕ → Bool) : Literal → Bool
| pos v => a v
| neg v => !(a v)

end Literal

abbrev Clause := Finset Literal

def Clause.vars (C : Clause) : Finset ℕ := C.image Literal.var

def Clause.satisfied (a : ℕ → Bool) (C : Clause) : Prop :=
  ∃ l ∈ C, Literal.eval a l = true

def Formula.vars (F : Finset Clause) : Finset ℕ := F.biUnion Clause.vars

def Formula.satisfied (a : ℕ → Bool) (F : Finset Clause) : Prop :=
  ∀ C ∈ F, Clause.satisfied a C

def Unsatisfiable (F : Finset Clause) : Prop :=
  ∀ a : ℕ → Bool, ¬Formula.satisfied a F

inductive Derivable (F : Finset Clause) : Clause → Prop
| base (C) : C ∈ F → Derivable F C
| resolve (C₁ C₂ l) :
    l ∈ C₁ → l.complement ∈ C₂ →
    Derivable F C₁ → Derivable F C₂ →
    Derivable F ((C₁.erase l) ∪ (C₂.erase l.complement))

def HasRefutation (F : Finset Clause) : Prop := Derivable F ∅

theorem Derivable.monotone {F F' : Finset Clause} (hsub : F ⊆ F') :
    ∀ {C}, Derivable F C → Derivable F' C
| _, .base C hC => .base C (hsub hC)
| _, .resolve C₁ C₂ l h1 h2 d1 d2 =>
    .resolve C₁ C₂ l h1 h2 (monotone hsub d1) (monotone hsub d2)

theorem Derivable.trans_lemma {F F' : Finset Clause} {C}
    (hd : Derivable F' C) (hF' : ∀ D ∈ F', Derivable F D) : Derivable F C := by
  induction hd with
  | base C hC => exact hF' C hC
  | resolve C₁ C₂ l h1 h2 d1 d2 ih1 ih2 =>
    exact .resolve C₁ C₂ l h1 h2 ih1 ih2

def dp_eliminate (F : Finset Clause) (x : ℕ) : Finset Clause :=
  (F.filter fun C => Literal.pos x ∉ C ∧ Literal.neg x ∉ C) ∪
  ((F.filter fun C => Literal.pos x ∈ C ∧ Literal.neg x ∉ C) ×ˢ
   (F.filter fun C => Literal.neg x ∈ C ∧ Literal.pos x ∉ C)).image
   fun p => (p.1.erase (Literal.pos x)) ∪ (p.2.erase (Literal.neg x))

lemma eval_update_false (a : ℕ → Bool) (x : ℕ) (l : Literal) (h : l.var ≠ x) :
    Literal.eval (fun y => if y = x then false else a y) l = Literal.eval a l := by
  cases l <;> simp only [Literal.eval, Literal.var] at h ⊢
  · simp [h]
  · simp [h]

lemma eval_update_true (a : ℕ → Bool) (x : ℕ) (l : Literal) (h : l.var ≠ x) :
    Literal.eval (fun y => if y = x then true else a y) l = Literal.eval a l := by
  cases l <;> simp only [Literal.eval, Literal.var] at h ⊢
  · simp [h]
  · simp [h]

lemma not_mem_erase_self {α : Type*} [DecidableEq α] (a : α) (s : Finset α) : a ∉ s.erase a := by
  simp

theorem dp_deriv (F : Finset Clause) (x : ℕ) :
    ∀ C ∈ dp_eliminate F x, Derivable F C := by
  intro C hC
  unfold dp_eliminate at hC; rw [mem_union] at hC; cases hC with
  | inl hOther => exact .base C (mem_filter.mp hOther).1
  | inr hRes =>
    rw [mem_image] at hRes; rcases hRes with ⟨p, hp, rfl⟩
    rw [mem_product] at hp
    refine .resolve p.1 p.2 (Literal.pos x) (mem_filter.mp hp.1).2.1 ?_
      (.base _ (mem_filter.mp hp.1).1) (.base _ (mem_filter.mp hp.2).1)
    simp only [Literal.complement]
    exact (mem_filter.mp hp.2).2.1

theorem dp_clause_no_x (F : Finset Clause) (x : ℕ) (C : Clause)
    (hC : C ∈ dp_eliminate F x) : Literal.pos x ∉ C ∧ Literal.neg x ∉ C := by
  unfold dp_eliminate at hC; rw [mem_union] at hC; cases hC with
  | inl hOther => exact (mem_filter.mp hOther).2
  | inr hRes =>
    rw [mem_image] at hRes; rcases hRes with ⟨p, hp, rfl⟩
    rw [mem_product] at hp
    constructor
    · intro h; rw [mem_union] at h; cases h with
      | inl h1 => exact (not_mem_erase_self (Literal.pos x) p.1) h1
      | inr h2 => exact (mem_filter.mp hp.2).2.2 (mem_of_mem_erase h2)
    · intro h; rw [mem_union] at h; cases h with
      | inl h1 => exact (mem_filter.mp hp.1).2.2 (mem_of_mem_erase h1)
      | inr h2 => exact (not_mem_erase_self (Literal.neg x) p.2) h2

theorem dp_no_var (F : Finset Clause) (x : ℕ) : x ∉ Formula.vars (dp_eliminate F x) := by
  intro hx; rw [Formula.vars, mem_biUnion] at hx
  rcases hx with ⟨C, hC, hxv⟩
  have hno := dp_clause_no_x F x C hC
  rw [Clause.vars, mem_image] at hxv; rcases hxv with ⟨l, hl, hvar⟩
  cases l <;> simp only [Literal.var] at hvar <;> subst hvar
  · exact hno.1 hl
  · exact hno.2 hl

theorem dp_vars_subset (F : Finset Clause) (x : ℕ) :
    Formula.vars (dp_eliminate F x) ⊆ Formula.vars F := by
  intro y hy; rw [Formula.vars, mem_biUnion] at hy ⊢
  rcases hy with ⟨C, hC, hyv⟩
  unfold dp_eliminate at hC; rw [mem_union] at hC; cases hC with
  | inl hOther => exact ⟨C, (mem_filter.mp hOther).1, hyv⟩
  | inr hRes =>
    rw [mem_image] at hRes; rcases hRes with ⟨p, hp, rfl⟩
    rw [mem_product] at hp
    rw [Clause.vars, mem_image] at hyv; rcases hyv with ⟨l, hl, hvar⟩
    rw [mem_union] at hl; cases hl with
    | inl hl1 => exact ⟨p.1, (mem_filter.mp hp.1).1,
        by rw [Clause.vars, mem_image]; exact ⟨l, mem_of_mem_erase hl1, hvar⟩⟩
    | inr hl2 => exact ⟨p.2, (mem_filter.mp hp.2).1,
        by rw [Clause.vars, mem_image]; exact ⟨l, mem_of_mem_erase hl2, hvar⟩⟩

theorem dp_card (F : Finset Clause) (x : ℕ) (hx : x ∈ Formula.vars F) :
    (Formula.vars (dp_eliminate F x)).card < (Formula.vars F).card := by
  have hsub : Formula.vars (dp_eliminate F x) ⊆ (Formula.vars F).erase x := by
    intro y hy
    refine mem_erase.mpr ⟨fun h => dp_no_var F x (h ▸ hy), dp_vars_subset F x hy⟩
  have hle : (Formula.vars (dp_eliminate F x)).card ≤ ((Formula.vars F).erase x).card :=
    card_le_card hsub
  have hcard_erase : ((Formula.vars F).erase x).card = (Formula.vars F).card - 1 :=
    card_erase_of_mem hx
  have hpos : 0 < (Formula.vars F).card := card_pos.mpr ⟨x, hx⟩
  have hlt : (Formula.vars F).card - 1 < (Formula.vars F).card := Nat.pred_lt hpos
  exact Nat.lt_of_le_of_lt (hle.trans (le_of_eq hcard_erase)) hlt

theorem dp_unsat (F : Finset Clause) (x : ℕ) (hunsat : Unsatisfiable F) :
    Unsatisfiable (dp_eliminate F x) := by
  intro a ha
  let a₀ : ℕ → Bool := fun y => if y = x then false else a y
  let a₁ : ℕ → Bool := fun y => if y = x then true else a y
  have h₀ : ∃ C, C ∈ F ∧ ¬Clause.satisfied a₀ C := by
    by_contra hcontra
    have h := hunsat a₀
    unfold Unsatisfiable Formula.satisfied at h
    have hforall : ∀ C, C ∈ F → Clause.satisfied a₀ C := by
      intro C hC
      by_contra hCunsat
      exact hcontra ⟨C, hC, hCunsat⟩
    exact h hforall
  have h₁ : ∃ C, C ∈ F ∧ ¬Clause.satisfied a₁ C := by
    by_contra hcontra
    have h := hunsat a₁
    unfold Unsatisfiable Formula.satisfied at h
    have hforall : ∀ C, C ∈ F → Clause.satisfied a₁ C := by
      intro C hC
      by_contra hCunsat
      exact hcontra ⟨C, hC, hCunsat⟩
    exact h hforall
  rcases h₀ with ⟨C₀, hC₀in, hf₀⟩
  rcases h₁ with ⟨C₁, hC₁in, hf₁⟩
  have hneg₀ : Literal.neg x ∉ C₀ := by
    intro h; refine hf₀ ⟨Literal.neg x, h, ?_⟩
    dsimp [a₀, Literal.eval]; simp
  have hpos₁ : Literal.pos x ∉ C₁ := by
    intro h; refine hf₁ ⟨Literal.pos x, h, ?_⟩
    dsimp [a₁, Literal.eval]; simp
  by_cases hpos₀ : Literal.pos x ∈ C₀
  · let A := C₀.erase (Literal.pos x)
    have hneg₁ : Literal.neg x ∈ C₁ := by
      by_contra hneg
      have hC₁other : C₁ ∈ F.filter (fun C => Literal.pos x ∉ C ∧ Literal.neg x ∉ C) := by
        rw [mem_filter]; exact ⟨hC₁in, hpos₁, hneg⟩
      have hC₁dp : C₁ ∈ dp_eliminate F x := by
        unfold dp_eliminate; rw [mem_union]; exact Or.inl hC₁other
      rcases ha C₁ hC₁dp with ⟨l, hl, heval⟩
      have hvar : l.var ≠ x := by
        intro hvar; cases l <;> simp only [Literal.var] at hvar <;> subst hvar
        · exact hpos₁ hl
        · exact hneg hl
      have heval₁ : Literal.eval a₁ l = Literal.eval a l := by
        dsimp [a₁]; exact eval_update_true a x l hvar
      have : Literal.eval a₁ l = true := by rw [heval₁]; exact heval
      exact hf₁ ⟨l, hl, this⟩
    let B := C₁.erase (Literal.neg x)
    have hfA : ∀ l ∈ A, Literal.eval a l = false := by
      intro l hl
      have hlC₀ : l ∈ C₀ := mem_of_mem_erase hl
      have hf₀' : Literal.eval a₀ l = false := by
        by_contra h
        have : Literal.eval a₀ l = true := by
          cases h' : Literal.eval a₀ l with
          | false => contradiction
          | true => rfl
        exact hf₀ ⟨l, hlC₀, this⟩
      have hvar : l.var ≠ x := by
        intro hvar; cases l <;> simp only [Literal.var] at hvar <;> subst hvar
        · exact (not_mem_erase_self (Literal.pos x) C₀) hl
        · exact hneg₀ (mem_of_mem_erase hl)
      dsimp [a₀] at hf₀'
      rw [eval_update_false a x l hvar] at hf₀'
      exact hf₀'
    have hfB : ∀ l ∈ B, Literal.eval a l = false := by
      intro l hl
      have hlC₁ : l ∈ C₁ := mem_of_mem_erase hl
      have hf₁' : Literal.eval a₁ l = false := by
        by_contra h
        have : Literal.eval a₁ l = true := by
          cases h' : Literal.eval a₁ l with
          | false => contradiction
          | true => rfl
        exact hf₁ ⟨l, hlC₁, this⟩
      have hvar : l.var ≠ x := by
        intro hvar; cases l <;> simp only [Literal.var] at hvar <;> subst hvar
        · exact hpos₁ (mem_of_mem_erase hl)
        · exact (not_mem_erase_self (Literal.neg x) C₁) hl
      dsimp [a₁] at hf₁'
      rw [eval_update_true a x l hvar] at hf₁'
      exact hf₁'
    have hAB : A ∪ B ∈ dp_eliminate F x := by
      unfold dp_eliminate; rw [mem_union]; refine Or.inr ?_
      rw [mem_image]; refine ⟨(C₀, C₁), ?_, rfl⟩
      rw [mem_product]; constructor
      · rw [mem_filter]; exact ⟨hC₀in, hpos₀, hneg₀⟩
      · rw [mem_filter]; exact ⟨hC₁in, hneg₁, hpos₁⟩
    have hsatAB := ha (A ∪ B) hAB
    unfold Clause.satisfied at hsatAB
    rcases hsatAB with ⟨l, hl, heval⟩
    have hfalse : Literal.eval a l = false := by
      rw [mem_union] at hl; cases hl with
      | inl hlA => exact hfA l hlA
      | inr hlB => exact hfB l hlB
    rw [hfalse] at heval
    simp at heval
  · have hC₀other : C₀ ∈ F.filter (fun C => Literal.pos x ∉ C ∧ Literal.neg x ∉ C) := by
      rw [mem_filter]; exact ⟨hC₀in, hpos₀, hneg₀⟩
    have hC₀dp : C₀ ∈ dp_eliminate F x := by
      unfold dp_eliminate; rw [mem_union]; exact Or.inl hC₀other
    rcases ha C₀ hC₀dp with ⟨l, hl, heval⟩
    have hvar : l.var ≠ x := by
      intro hvar; cases l <;> simp only [Literal.var] at hvar <;> subst hvar
      · exact hpos₀ hl
      · exact hneg₀ hl
    have heval₀ : Literal.eval a₀ l = Literal.eval a l := by
      dsimp [a₀]; exact eval_update_false a x l hvar
    have : Literal.eval a₀ l = true := by rw [heval₀]; exact heval
    exact hf₀ ⟨l, hl, this⟩

theorem enonce (F : Finset Clause) (h : Unsatisfiable F) : HasRefutation F := by
  have hmain : ∀ n, ∀ F : Finset Clause, (Formula.vars F).card ≤ n → Unsatisfiable F → HasRefutation F := by
    intro n
    induction n generalizing F with
    | zero =>
      intro hcard hunsat
      have hvars_empty : Formula.vars F = ∅ := by
        apply card_eq_zero.mp
        exact Nat.le_zero.mp hcard
      have hF_nonempty : F.Nonempty := by
        by_contra hF_empty
        have hsat : Formula.satisfied (fun _ => true) F := by
          intro C hC
          exact False.elim (hF_empty ⟨C, hC⟩)
        exact hunsat _ hsat
      rcases hF_nonempty with ⟨C, hC⟩
      have hC_empty : C = ∅ := by
        apply eq_empty_of_forall_not_mem
        intro l hl
        have : l.var ∈ Formula.vars F := by
          rw [Formula.vars, mem_biUnion]
          exact ⟨C, hC, by rw [Clause.vars, mem_image]; exact ⟨l, hl, rfl⟩⟩
        rw [hvars_empty] at this; exact not_mem_empty _ this
      exact .base ∅ (hC_empty ▸ hC)
    | succ n ih =>
      intro F hcard hunsat
      by_cases hvars_empty : Formula.vars F = ∅
      · have hcard_zero : (Formula.vars F).card = 0 := card_eq_zero.mpr hvars_empty
        have hcard_zero_le : (Formula.vars F).card ≤ 0 := le_of_eq hcard_zero
        exact ih F (by omega) hcard_zero_le hunsat
      · have hpos : 0 < (Formula.vars F).card :=
          card_pos.mpr (nonempty_iff_ne_empty.mpr hvars_empty)
        have hex : ∃ x, x ∈ Formula.vars F := card_pos.mp hpos
        rcases hex with ⟨x, hx⟩
        let F' := dp_eliminate F x
        have hcard_lt : (Formula.vars F').card < (Formula.vars F).card := dp_card F x hx
        have hcard_F_succ : (Formula.vars F).card ≤ n + 1 := hcard
        have hcard_F' : (Formula.vars F').card ≤ n := by
          have hlt : (Formula.vars F').card < n + 1 :=
            Nat.lt_of_lt_of_le hcard_lt hcard_F_succ
          exact Nat.le_of_lt_succ hlt
        have hunsat' : Unsatisfiable F' := dp_unsat F x hunsat
        have href' : HasRefutation F' := ih F' hcard_F' hunsat'
        exact Derivable.trans_lemma href' (dp_deriv F x)
  exact hmain (Formula.vars F).card F (le_rfl) h