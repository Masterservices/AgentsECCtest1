import Mathlib

/-!
# Lemme 6.2 — Portage et conjonction

Formalisation du lemme 6.2 du livre « Des Machines de Turing aux Réseaux de Neurones »,
chapitre 6. Ce lemme établit deux identités sur la fonction de portage σ (troncature à [0,1])
qui sont essentielles pour le câblage de la table de transition d'une machine de Turing
dans un réseau de neurones.

Pour u, v ∈ {0, 1} et z ∈ [0, 1] :
  • σ(u + v - 1) = u · v     (conjonction logique via le portage)
  • σ(z - 1 + u) = u · z     (multiplication conditionnelle)
-/

/-- La fonction de portage (clamp entre 0 et 1), notée σ dans le livre. -/
def σ (x : ℝ) : ℝ := max 0 (min 1 x)

theorem enonce :
  (∀ u v : ℝ, u ∈ ({0, 1} : Set ℝ) → v ∈ ({0, 1} : Set ℝ) → σ (u + v - 1) = u * v) ∧
  (∀ u z : ℝ, u ∈ ({0, 1} : Set ℝ) → z ∈ Set.Icc 0 1 → σ (z - 1 + u) = u * z) := by
  constructor
  · -- Premier cas : σ(u + v - 1) = u * v pour u, v ∈ {0, 1}
    intro u v hu hv
    have h_u : u = 0 ∨ u = 1 := by
      simp only [Set.mem_insert_iff, Set.mem_singleton_iff] at hu
      exact hu
    have h_v : v = 0 ∨ v = 1 := by
      simp only [Set.mem_insert_iff, Set.mem_singleton_iff] at hv
      exact hv
    rcases h_u with (rfl | rfl) <;> rcases h_v with (rfl | rfl)
    -- 4 cas : (0,0), (0,1), (1,0), (1,1). Les arguments de σ deviennent
    -- -1, 0, 0, 1 respectivement ; norm_num tranche max/min sur ces constantes.
    all_goals { simp only [σ]; norm_num }
  · -- Second cas : σ(z - 1 + u) = u * z pour u ∈ {0, 1}, z ∈ [0, 1]
    intro u z hu hz
    have h_u : u = 0 ∨ u = 1 := by
      simp only [Set.mem_insert_iff, Set.mem_singleton_iff] at hu
      exact hu
    rcases h_u with (rfl | rfl)
    · -- u = 0 : σ(z - 1) = 0 car z ≤ 1 implique z - 1 ≤ 0
      have hz_le   : z ≤ 1     := hz.2
      have hzm1_le0 : z - 1 ≤ 0 := by linarith
      have hzm1_le1 : z - 1 ≤ 1 := by linarith
      have h_min : min (1 : ℝ) (z - 1) = z - 1 := min_eq_right hzm1_le1
      have h_max : max (0 : ℝ) (z - 1) = 0     := max_eq_left  hzm1_le0
      simp only [σ, h_min, h_max, add_zero, zero_mul]
    · -- u = 1 : σ(z) = z car 0 ≤ z ≤ 1
      have hz_ge : 0 ≤ z := hz.1
      have hz_le : z ≤ 1 := hz.2
      have h_min : min (1 : ℝ) z = z := min_eq_right hz_le
      have h_max : max (0 : ℝ) z = z := max_eq_right hz_ge
      simp only [σ, h_min, h_max, sub_add_cancel, one_mul]