import Mathlib

/-- Un neurone à seuil à une entrée : sort 1 si w * x ≥ θ, sinon 0. -/
def neurone_seuil (w θ : ℤ) (x : ℤ) : ℕ :=
  if w * x ≥ θ then 1 else 0

/-- La fonction NON sur les valeurs booléennes représentées comme entiers 0 ou 1. -/
def NON : ℕ → ℕ
  | 0 => 1
  | _ => 0

/-- Proposition 9.3 : La fonction NON est réalisable par un neurone à seuil
    avec w₁ = -1 et θ = 0. -/
theorem enonce : ∀ x : ℕ, x ≤ 1 → neurone_seuil (-1) 0 (x : ℤ) = NON x := by
  intro x hx
  have h : x = 0 ∨ x = 1 := by omega
  rcases h with (rfl | rfl)
  · simp only [neurone_seuil, NON]
    norm_num
  · simp only [neurone_seuil, NON]
    norm_num