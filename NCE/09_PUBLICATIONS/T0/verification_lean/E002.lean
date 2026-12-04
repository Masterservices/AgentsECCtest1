import Mathlib

open Finset

section Formalization

variable {α : Type*}

inductive ReachableIn (adj : α → α → Prop) (P : α → Prop) : α → α → Prop
  | refl {a : α} (ha : P a) : ReachableIn adj P a a
  | step {src mid dst : α} (hpath : ReachableIn adj P src mid)
    (hedge : adj mid dst) (hdst : P dst) : ReachableIn adj P src dst

namespace ReachableIn

variable {adj : α → α → Prop} {P Q : α → Prop} {a b c : α}

protected lemma mono (hPQ : ∀ x, P x → Q x) (hab : ReachableIn adj P a b) :
    ReachableIn adj Q a b := by
  induction hab with
  | refl ha => exact .refl (hPQ _ ha)
  | step hpath hedge hdst ih => exact .step ih hedge (hPQ _ hdst)

protected lemma trans (hab : ReachableIn adj P a b) (hbc : ReachableIn adj P b c) :
    ReachableIn adj P a c := by
  induction hbc with
  | refl _ => exact hab
  | step hpath hedge hdst ih => exact .step (ih hab) hedge hdst

lemma prepend (ha : P a) (hab : adj a b) (hbc : ReachableIn adj P b c) :
    ReachableIn adj P a c := by
  induction hbc with
  | refl hb => exact .step (.refl ha) hab hb
  | step hpath hedge hdst ih => exact .step ih hedge hdst

lemma symm (hsym : ∀ x y, adj x y → adj y x) (hab : ReachableIn adj P a b) :
    ReachableIn adj P b a := by
  induction hab with
  | refl ha => exact .refl ha
  | step hpath hedge hdst ih =>
    exact ih.prepend hdst (hsym _ _ hedge)

end ReachableIn

structure Circuit (V : Type*) where
  inputs : V → Finset V
  k : ℕ
  max_inputs : ∀ v, (inputs v).card ≤ k
  no_self_loop : ∀ v, v ∉ inputs v

namespace Circuit

variable {V : Type*} [DecidableEq V]

def graph (C : Circuit V) : SimpleGraph V where
  Adj u v := u ∈ C.inputs v ∨ v ∈ C.inputs u
  symm _ _ h := h.symm
  loopless u h := by
    cases h with
    | inl h => exact C.no_self_loop u h
    | inr h => exact C.no_self_loop u h

def tseitinPrimal (C : Circuit V) : SimpleGraph V where
  Adj u v := u ≠ v ∧ ∃ g : V, (u = g ∨ u ∈ C.inputs g) ∧ (v = g ∨ v ∈ C.inputs g)
  symm _ _ h := ⟨h.1.symm, h.2.imp fun g hg => ⟨hg.2, hg.1⟩⟩
  loopless u h := h.1 rfl

end Circuit

structure TreeDecomp (V : Type*) (G : SimpleGraph V) where
  T : Type*
  fintype_T : Fintype T
  decEq_T : DecidableEq T
  treeAdj : T → T → Prop
  treeAdj_symm : ∀ a b, treeAdj a b ↔ treeAdj b a
  bag : T → Finset V
  covers_vertices : ∀ v : V, ∃ t : T, v ∈ bag t
  covers_edges : ∀ u v : V, G.Adj u v → ∃ t : T, u ∈ bag t ∧ v ∈ bag t
  connected : ∀ v : V, ∀ t₁ t₂ : T, v ∈ bag t₁ → v ∈ bag t₂ →
    ReachableIn treeAdj (fun t => v ∈ bag t) t₁ t₂
  width : ℕ
  width_bound : ∀ t : T, (bag t).card ≤ width + 1

theorem enonce (V : Type*) [Fintype V] [DecidableEq V] (C : Circuit V) (td : TreeDecomp V C.graph) :
    ∃ td' : TreeDecomp V C.tseitinPrimal,
      td'.width ≤ (C.k + 1) * (td.width + 1) - 1 := by

  let newBag (t : td.T) : Finset V :=
    (td.bag t).biUnion (fun x => insert x (C.inputs x))

  have h_subset {t : td.T} {x : V} (hx : x ∈ td.bag t) :
      insert x (C.inputs x) ⊆ newBag t := by
    rw [newBag]
    exact Finset.subset_biUnion_of_mem hx

  have h_mem_of_input {t : td.T} {x v : V} (hx : x ∈ td.bag t) (hv : v ∈ C.inputs x) :
      v ∈ newBag t :=
    h_subset hx (Finset.mem_insert.mpr (Or.inr hv))

  have h_mem_self {t : td.T} {x : V} (hx : x ∈ td.bag t) :
      x ∈ newBag t :=
    h_subset hx (Finset.mem_insert_self x (C.inputs x))

  have h_cov_v : ∀ v : V, ∃ t : td.T, v ∈ newBag t := by
    intro v
    obtain ⟨t, ht⟩ := td.covers_vertices v
    exact ⟨t, h_mem_self ht⟩

  have h_cov_e : ∀ u v : V, C.tseitinPrimal.Adj u v →
      ∃ t : td.T, u ∈ newBag t ∧ v ∈ newBag t := by
    intro u v huv
    obtain ⟨hne, g, hu, hv⟩ := huv
    obtain ⟨t, ht⟩ := td.covers_vertices g
    refine ⟨t, ?_, ?_⟩
    · cases hu with
      | inl hg => rw [hg]; exact h_mem_self ht
      | inr hg => exact h_mem_of_input ht hg
    · cases hv with
      | inl hg => rw [hg]; exact h_mem_self ht
      | inr hg => exact h_mem_of_input ht hg

  have h_conn : ∀ v : V, ∀ t₁ t₂ : td.T, v ∈ newBag t₁ → v ∈ newBag t₂ →
      ReachableIn td.treeAdj (fun t => v ∈ newBag t) t₁ t₂ := by
    intro v t₁ t₂ hv₁ hv₂

    have h_to_core : ∀ t : td.T, v ∈ newBag t →
        ∃ t' : td.T, v ∈ td.bag t' ∧
          ReachableIn td.treeAdj (fun s => v ∈ newBag s) t t' := by
      intro t hvt
      by_cases hvt' : v ∈ td.bag t
      · exact ⟨t, hvt', .refl hvt⟩
      · 
        have h_ex : ∃ x ∈ td.bag t, v ∈ C.inputs x := by
          dsimp [newBag] at hvt
          simp only [Finset.mem_biUnion] at hvt
          obtain ⟨x, hx, hvx⟩ := hvt
          have hvx_cases : v = x ∨ v ∈ C.inputs x := Finset.mem_insert.mp hvx
          cases hvx_cases with
          | inl hv_eq =>
            subst hv_eq
            exfalso
            exact hvt' hx
          | inr hv_in =>
            exact ⟨x, hx, hv_in⟩
        obtain ⟨x, hx_bag, hvx⟩ := h_ex
        have h_edge : C.graph.Adj v x := Or.inl hvx
        obtain ⟨t_x, hv_tx, hx_tx⟩ := td.covers_edges v x h_edge
        have h_path_x : ReachableIn td.treeAdj (fun s => x ∈ td.bag s) t t_x :=
          td.connected x t t_x hx_bag hx_tx
        have h_mono : ∀ s, x ∈ td.bag s → v ∈ newBag s := fun s hs =>
          h_mem_of_input hs hvx
        exact ⟨t_x, hv_tx, h_path_x.mono h_mono⟩

    obtain ⟨t₁', hv₁', hreach₁⟩ := h_to_core t₁ hv₁
    obtain ⟨t₂', hv₂', hreach₂⟩ := h_to_core t₂ hv₂

    have h_core : ReachableIn td.treeAdj (fun s => v ∈ td.bag s) t₁' t₂' :=
      td.connected v t₁' t₂' hv₁' hv₂'

    have h_core' : ReachableIn td.treeAdj (fun s => v ∈ newBag s) t₁' t₂' :=
      h_core.mono (fun s hs => h_mem_self hs)

    have hsymm : ∀ a b, td.treeAdj a b → td.treeAdj b a := fun a b =>
      (td.treeAdj_symm a b).mp
    have hreach₂_rev : ReachableIn td.treeAdj (fun s => v ∈ newBag s) t₂' t₂ :=
      hreach₂.symm hsymm

    exact (hreach₁.trans h_core').trans hreach₂_rev

  have h_width : ∀ t : td.T, (newBag t).card ≤ (C.k + 1) * (td.width + 1) := by
    intro t
    calc
      (newBag t).card ≤ (td.bag t).sum (fun x => (insert x (C.inputs x)).card) :=
        Finset.card_biUnion_le
      _ ≤ (td.bag t).sum (fun x => C.k + 1) := by
        apply Finset.sum_le_sum
        intro x _
        calc
          (insert x (C.inputs x)).card ≤ (C.inputs x).card + 1 := Finset.card_insert_le x (C.inputs x)
          _ ≤ C.k + 1 := by
            have h := C.max_inputs x
            rw [add_comm] at h
            rw [add_comm]
            exact add_le_add_right h 1
      _ = (td.bag t).card * (C.k + 1) := by
        simp [Finset.sum_const, nsmul_eq_mul]
      _ ≤ (td.width + 1) * (C.k + 1) :=
        Nat.mul_le_mul_right (C.k + 1) (td.width_bound t)
      _ = (C.k + 1) * (td.width + 1) := by ring

  let w' := (C.k + 1) * (td.width + 1) - 1

  have hw'_succ : (C.k + 1) * (td.width + 1) = w' + 1 := by
    have hpos : 0 < (C.k + 1) * (td.width + 1) := by
      apply Nat.mul_pos <;> omega
    omega

  let td' : TreeDecomp V C.tseitinPrimal := {
    T := td.T
    fintype_T := td.fintype_T
    decEq_T := td.decEq_T
    treeAdj := td.treeAdj
    treeAdj_symm := td.treeAdj_symm
    bag := newBag
    covers_vertices := h_cov_v
    covers_edges := h_cov_e
    connected := h_conn
    width := w'
    width_bound := by
      intro t
      have h := h_width t
      rw [hw'_succ] at h
      exact h
  }

  exact ⟨td', le_refl _⟩

end Formalization