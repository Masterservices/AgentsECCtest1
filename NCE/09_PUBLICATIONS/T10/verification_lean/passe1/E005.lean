import Mathlib

variable {V : Type}

def EdgeIn (E : V → V → Prop) (V_H : Set V) (u v : V) : Prop :=
  u ∈ V_H ∧ v ∈ V_H ∧ E u v

def ConnectedSubgraph (E : V → V → Prop) (V_H : Set V) : Prop :=
  ∀ x ∈ V_H, ∀ y ∈ V_H, Relation.ReflTransGen (EdgeIn E V_H) x y

structure PathDecomposition (E : V → V → Prop) (k : ℕ) where
  B : Fin k → Set V
  covers_vertices : ∀ v : V, ∃ i, v ∈ B i
  covers_edges : ∀ u v, E u v → ∃ i, u ∈ B i ∧ v ∈ B i
  interval_property : ∀ v : V, ∀ i j l : Fin k, i ≤ j → j ≤ l → v ∈ B i → v ∈ B l → v ∈ B j

theorem enonce {V : Type} {E : V → V → Prop} {k : ℕ}
    (PD : PathDecomposition E k) (V_H : Set V)
    (h_conn : ConnectedSubgraph E V_H)
    (p q r : Fin k) (hpq : p ≤ q) (hqr : q ≤ r)
    (hp : ∃ v ∈ V_H, v ∈ PD.B p)
    (hr : ∃ v ∈ V_H, v ∈ PD.B r) :
    ∃ v ∈ V_H, v ∈ PD.B q := by
  obtain ⟨x, hxV, hx⟩ := hp
  obtain ⟨y, hyV, hy⟩ := hr
  have hpath : Relation.ReflTransGen (EdgeIn E V_H) x y := h_conn x hxV y hyV
  -- Énoncé généralisé : tout sommet z accessible depuis x par un chemin dans H
  -- « voit » tout indice q compris entre les sacs extrêmes.
  suffices hgen : ∀ (z : V), Relation.ReflTransGen (EdgeIn E V_H) x z →
      ∀ (a b c : Fin k), a ≤ b → b ≤ c →
        x ∈ PD.B a → z ∈ PD.B c → ∃ v ∈ V_H, v ∈ PD.B b by
    exact hgen y hpath p q r hpq hqr hx hy
  intro z hz
  induction hz with
  | refl =>
    intro a b c hab hbc hx' hzc
    exact ⟨x, hxV, PD.interval_property x a b c hab hbc hx' hzc⟩
  | tail ih hwz w =>
    -- ih : ∀ a b c, a ≤ b → b ≤ c → x ∈ PD.B a → w ∈ PD.B c → ∃ v ∈ V_H, v ∈ PD.B b
    -- hwz : EdgeIn E V_H w z
    intro a b c hab hbc hx' hzc
    obtain ⟨s, hsw, hsz⟩ := PD.covers_edges w z hwz.2.2
    rcases le_total b s with hbs | hsb
    · obtain ⟨v, hvV, hvb⟩ := ih a b s hab hbs hx' hsw
      exact ⟨v, hvV, hvb⟩
    · have hzb : z ∈ PD.B b := PD.interval_property z s b c hsb hbc hsz hzc
      exact ⟨z, hwz.2.1, hzb⟩