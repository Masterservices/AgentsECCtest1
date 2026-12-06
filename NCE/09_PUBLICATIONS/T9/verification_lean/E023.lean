import Mathlib

-- Contexte : Réduction de degré polynomial via variables auxiliaires
-- Les littéraux v₁, v₂, v₃ sont des fonctions de x à valeurs dans {0, 1}

-- Pénalité pour l'égalité z = v₁ * v₂
def P_and (v₁ v₂ z : ℤ) : ℤ :=
  if z = v₁ * v₂ then 0 else 1

-- Polynôme quadratisé avec variable auxiliaire z
def Q_C (μ : ℤ) (P_C : ℤ) (v₁ v₂ v₃ z : ℤ) : ℤ :=
  P_C + (v₁ * v₂ - z) * v₃ + μ * P_and v₁ v₂ z

theorem enonce (μ : ℤ) (hμ : μ ≥ 2) :
  ∀ (P_C v₁ v₂ v₃ : ℤ),
  v₁ ∈ ({0, 1} : Set ℤ) →
  v₂ ∈ ({0, 1} : Set ℤ) →
  v₃ ∈ ({0, 1} : Set ℤ) →
  ∃ z ∈ ({0, 1} : Set ℤ), Q_C μ P_C v₁ v₂ v₃ z = P_C ∧
    ∀ z' ∈ ({0, 1} : Set ℤ), Q_C μ P_C v₁ v₂ v₃ z' ≥ P_C := by
  intro P_C v₁ v₂ v₃ hv₁ hv₂ hv₃
  use v₁ * v₂
  constructor
  · -- z = v₁ * v₂ ∈ {0, 1}
    have h₁ : v₁ = 0 ∨ v₁ = 1 := by simpa using hv₁
    have h₂ : v₂ = 0 ∨ v₂ = 1 := by simpa using hv₂
    rcases h₁ with (h₁ | h₁) <;> rcases h₂ with (h₂ | h₂) <;>
      simp [h₁, h₂, Set.mem_insert_iff, Set.mem_singleton_iff]
  constructor
  · -- Quand z = v₁ * v₂, Q_C = P_C
    simp [Q_C, P_and]
  · -- Pour tout z' ∈ {0, 1}, Q_C ≥ P_C
    intro z' hz'
    by_cases h : z' = v₁ * v₂
    · -- Si z' = v₁ * v₂, alors Q_C = P_C
      simp [Q_C, P_and, h]
    · -- Si z' ≠ v₁ * v₂, alors Q_C ≥ P_C + 1
      have h₁ : P_and v₁ v₂ z' = 1 := by
        simp [P_and, h]
      have h₂ : (v₁ * v₂ - z') * v₃ ≥ -1 := by
        have hv₁' : v₁ = 0 ∨ v₁ = 1 := by simpa using hv₁
        have hv₂' : v₂ = 0 ∨ v₂ = 1 := by simpa using hv₂
        have hv₃' : v₃ = 0 ∨ v₃ = 1 := by simpa using hv₃
        have hz'' : z' = 0 ∨ z' = 1 := by simpa using hz'
        rcases hv₁' with (hv₁' | hv₁') <;>
          rcases hv₂' with (hv₂' | hv₂') <;>
            rcases hv₃' with (hv₃' | hv₃') <;>
              rcases hz'' with (hz'' | hz'') <;>
                simp [hv₁', hv₂', hv₃', hz''] at h ⊢ <;>
                  (try omega) <;> (try linarith)
      have h₃ : Q_C μ P_C v₁ v₂ v₃ z' = P_C + (v₁ * v₂ - z') * v₃ + μ * 1 := by
        simp [Q_C, P_and, h]
      have h₄ : P_C + (v₁ * v₂ - z') * v₃ + μ ≥ P_C - 1 + μ := by
        linarith
      have h₅ : P_C - 1 + μ ≥ P_C + 1 := by
        linarith
      linarith