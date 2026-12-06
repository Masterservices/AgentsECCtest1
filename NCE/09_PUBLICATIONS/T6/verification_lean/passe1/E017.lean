import Mathlib

open Finset

/-- Graphe simple non orienté sans boucle sur un type de sommets V. -/
structure UGraph (V : Type*) where
  Adj : V → V → Prop
  adj_symm : ∀ {u v : V}, Adj u v → Adj v u
  no_loop : ∀ {v : V}, ¬Adj v v

/-- Graphe éclaté : chaque sommet de G est remplacé par une clique de taille k.
    Les clones d'un même sommet sont tous reliés entre eux ; deux clones de
    sommets distincts sont reliés ssi les sommets originaux étaient adjacents. -/
def blownUp {V : Type*} (G : UGraph V) (k : ℕ) : UGraph (V × Fin k) where
  Adj p q := (p.1 = q.1 ∧ p.2 ≠ q.2) ∨ (p.1 ≠ q.1 ∧ G.Adj p.1 q.1)
  adj_symm := by
    intro p q h
    cases p with | mk u i =>
    cases q with | mk v j =>
    cases h with
    | inl h => left;  exact ⟨h.1.symm, h.2.symm⟩
    | inr h => right; exact ⟨h.1.symm, G.adj_symm h.2⟩
  no_loop := by
    intro p h
    cases p with | mk u i =>
    cases h with
    | inl h => exact h.2 rfl
    | inr h => exact h.1 rfl

/-- Décomposition en chemin de largeur ≤ w pour le graphe G. -/
structure PathDecomp (V : Type*) (G : UGraph V) (w : ℕ) where
  m : ℕ
  Bag : Fin m → Finset V
  cover      : ∀ v : V, ∃ i : Fin m, v ∈ Bag i
  edge_cover : ∀ u v, G.Adj u v → ∃ i : Fin m, u ∈ Bag i ∧ v ∈ Bag i
  interval   : ∀ (v : V) (i j : Fin m), i ≤ j → v ∈ Bag i → v ∈ Bag j →
                 ∀ k : Fin m, i ≤ k → k ≤ j → v ∈ Bag k
  width_bound : ∀ i : Fin m, (Bag i).card ≤ w + 1

/-- « G admet une décomposition en chemin de largeur ≤ w. » -/
def hasPathwidth {V : Type*} (G : UGraph V) (w : ℕ) : Prop :=
  Nonempty (PathDecomp V G w)

/-- Lemme d'éclatement en cliques (chap. 11) :
    si pw(G) ≤ w, alors pw(G') ≤ k·(w+1) - 1, où G' est obtenu en
    remplaçant chaque sommet de G par une clique de taille k. -/
theorem enonce {V : Type*} [DecidableEq V]
    (G : UGraph V) (k w : ℕ) (hk : 0 < k)
    (hpw : hasPathwidth G w) :
    hasPathwidth (blownUp G k) (k * (w + 1) - 1) := by
  obtain ⟨pd⟩ := hpw
  rcases pd with ⟨m, Bag, cover, edge_cover, interval, width_bound⟩
  let Bag' : Fin m → Finset (V × Fin k) := fun i =>
    (Bag i) ×ˢ (univ : Finset (Fin k))
  refine ⟨m, Bag', ?cover, ?edge, ?interval, ?width⟩
  · -- Couverture des sommets : tout clone (v, c) est couvert.
    rintro ⟨v, c⟩
    obtain ⟨i, hi⟩ := cover v
    use i
    dsimp [Bag']
    exact mem_product.mpr ⟨hi, mem_univ _⟩
  · -- Couverture des arêtes.
    rintro ⟨u, a⟩ ⟨v, b⟩ h
    cases h with
    | inl h =>
      -- Arête interne à une clique : u = v et a ≠ b.
      obtain ⟨rfl, hab⟩ := h
      obtain ⟨i, hi⟩ := cover u
      use i
      dsimp [Bag']
      exact ⟨mem_product.mpr ⟨hi, mem_univ _⟩, mem_product.mpr ⟨hi, mem_univ _⟩⟩
    | inr h =>
      -- Arête entre deux cliques de sommets adjacents dans G.
      obtain ⟨i, hi⟩ := edge_cover u v h.2
      use i
      dsimp [Bag']
      exact ⟨mem_product.mpr ⟨hi.1, mem_univ _⟩, mem_product.mpr ⟨hi.2, mem_univ _⟩⟩
  · -- Propriété d'intervalle : les clones de v héritent de l'intervalle de v.
    rintro ⟨v, c⟩ i j hij hi hj l hil hlj
    dsimp [Bag'] at hi hj ⊢
    have hi' : v ∈ Bag i := (mem_product.mp hi).1
    have hj' : v ∈ Bag j := (mem_product.mp hj).1
    have hl : v ∈ Bag l := interval v i j hij hi' hj' l hil hlj
    exact mem_product.mpr ⟨hl, mem_univ _⟩
  · -- Borne sur la largeur : |Bag' i| = |Bag i| · k ≤ k·(w+1).
    intro i
    dsimp [Bag']
    rw [card_product, card_univ, Fintype.card_fin]
    have hpos : 1 ≤ k * (w + 1) := by
      have h₁ : 0 < k := hk
      have h₂ : 0 < w + 1 := Nat.succ_pos _
      exact Nat.succ_le_of_lt (Nat.mul_pos h₁ h₂)
    rw [Nat.sub_add_cancel hpos]
    have hle : (Bag i).card ≤ w + 1 := width_bound i
    have h1 : (Bag i).card * k ≤ (w + 1) * k := Nat.mul_le_mul_right k hle
    rw [mul_comm (w + 1) k]
    exact h1