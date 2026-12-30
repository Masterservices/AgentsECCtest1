import Mathlib

open BigOperators Finset

/-- Un trit est un chiffre de l'alphabet ternaire équilibré {-1, 0, 1}. -/
def IsTrit (b : ℤ) : Prop := b ∈ ({-1, 0, 1} : Set ℤ)

/-- Lemme 2.7 (produits triviaux).

Pour A entier et B = (b_{m-1} ... b_0)_3 avec chaque bⱼ ∈ {-1, 0, 1} :
1. A · B = ∑ⱼ bⱼ · 3^j · A  (distributivité)
2. Cette somme se décompose en ∑_{bⱼ=1} 3^j A  −  ∑_{bⱼ=-1} 3^j A
3. Chaque ligne partielle bⱼ · 3^j · A appartient à {0, 3^j A, −3^j A}
-/
theorem enonce (A : ℤ) (m : ℕ) (b : ℕ → ℤ)
    (hb : ∀ j, j ∈ Finset.range m → IsTrit (b j)) :
    (A * (∑ j in Finset.range m, b j * (3 : ℤ)^j) = ∑ j in Finset.range m, b j * (3 : ℤ)^j * A) ∧
    (∑ j in Finset.range m, b j * (3 : ℤ)^j * A =
      ∑ j in (Finset.range m).filter (fun j => b j = 1), (3 : ℤ)^j * A -
      ∑ j in (Finset.range m).filter (fun j => b j = -1), (3 : ℤ)^j * A) ∧
    (∀ j, j ∈ Finset.range m → b j * (3 : ℤ)^j * A ∈ ({0, (3 : ℤ)^j * A, -((3 : ℤ)^j * A)} : Set ℤ)) := by
  -- Partie 1 : distributivité de la multiplication sur la somme
  have h1 : A * (∑ j in Finset.range m, b j * (3 : ℤ)^j) = ∑ j in Finset.range m, b j * (3 : ℤ)^j * A := by
    rw [mul_sum]
    apply Finset.sum_congr rfl
    intro j _
    ring
  -- Partie 2 : décomposition en sommes filtrées selon bⱼ = 1 et bⱼ = -1
  have h2 : ∑ j in Finset.range m, b j * (3 : ℤ)^j * A =
      ∑ j in (Finset.range m).filter (fun j => b j = 1), (3 : ℤ)^j * A -
      ∑ j in (Finset.range m).filter (fun j => b j = -1), (3 : ℤ)^j * A := by
    have h_eq : ∀ j, j ∈ Finset.range m → b j * (3 : ℤ)^j * A =
        (if b j = 1 then (3 : ℤ)^j * A else 0) - (if b j = -1 then (3 : ℤ)^j * A else 0) := by
      intro j hj
      have hj' := hb j hj
      simp only [IsTrit, Set.mem_insert_iff, Set.mem_singleton_iff] at hj'
      rcases hj' with (h | h | h)
      · -- cas bⱼ = -1 : ligne = 0 - 3^j A
        rw [h]; simp; ring
      · -- cas bⱼ = 0 : ligne = 0 - 0
        rw [h]; simp; ring
      · -- cas bⱼ = 1 : ligne = 3^j A - 0
        rw [h]; simp; ring
    calc
      ∑ j in Finset.range m, b j * (3 : ℤ)^j * A
        = ∑ j in Finset.range m, ((if b j = 1 then (3 : ℤ)^j * A else 0) -
                           (if b j = -1 then (3 : ℤ)^j * A else 0)) := by
          apply Finset.sum_congr rfl
          intro j hj
          exact h_eq j hj
      _ = ∑ j in Finset.range m, (if b j = 1 then (3 : ℤ)^j * A else 0) -
          ∑ j in Finset.range m, (if b j = -1 then (3 : ℤ)^j * A else 0) := by
          rw [Finset.sum_sub_distrib]
      _ = ∑ j in (Finset.range m).filter (fun j => b j = 1), (3 : ℤ)^j * A -
          ∑ j in (Finset.range m).filter (fun j => b j = -1), (3 : ℤ)^j * A := by
          congr 1
          · rw [← Finset.sum_filter]
          · rw [← Finset.sum_filter]
  -- Partie 3 : chaque ligne partielle est dans {0, 3^j A, −3^j A}
  have h3 : ∀ j, j ∈ Finset.range m →
      b j * (3 : ℤ)^j * A ∈ ({0, (3 : ℤ)^j * A, -((3 : ℤ)^j * A)} : Set ℤ) := by
    intro j hj
    have hj' := hb j hj
    simp only [IsTrit, Set.mem_insert_iff, Set.mem_singleton_iff] at hj'
    rcases hj' with (h | h | h)
    · -- bⱼ = -1 ⇒ ligne = −3^j A
      rw [h]
      have : (-1 : ℤ) * (3 : ℤ)^j * A = -((3 : ℤ)^j * A) := by ring
      rw [this]
      simp only [Set.mem_insert_iff, Set.mem_singleton_iff]
      exact Or.inr (Or.inr rfl)
    · -- bⱼ = 0 ⇒ ligne = 0
      rw [h]
      have : (0 : ℤ) * (3 : ℤ)^j * A = 0 := by ring
      rw [this]
      simp only [Set.mem_insert_iff, Set.mem_singleton_iff]
      exact Or.inl rfl
    · -- bⱼ = 1 ⇒ ligne = 3^j A
      rw [h]
      have : (1 : ℤ) * (3 : ℤ)^j * A = (3 : ℤ)^j * A := by ring
      rw [this]
      simp only [Set.mem_insert_iff, Set.mem_singleton_iff]
      exact Or.inr (Or.inl rfl)
  exact ⟨h1, h2, h3⟩