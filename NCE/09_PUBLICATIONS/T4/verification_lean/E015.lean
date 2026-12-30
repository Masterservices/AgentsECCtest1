import Mathlib

noncomputable section

/-- Un vecteur booléen de dimension n. -/
abbrev BoolVec (n : ℕ) := Fin n → Bool

/-- Conversion d'un vecteur booléen en vecteur réel (0 et 1). -/
def boolVecToReal {n : ℕ} (x : BoolVec n) : Fin n → ℝ :=
  fun i => if x i then 1 else 0

/-- Conversion d'un booléen en réel. -/
def boolToReal (b : Bool) : ℝ := if b then 1 else 0

/-- Fonction de Heaviside avec seuil à 1/2. -/
def Heaviside (t : ℝ) : Bool := if t ≥ 1/2 then true else false

/--
Proposition (Passage par arrondi avec marge explicite) :
Soit f : {0,1}^n → {0,1} une fonction booléenne. S'il existe un réseau N et une
marge γ > 0 tels que pour tout x ∈ {0,1}^n, |N(x) - f(x)| ≤ 1/2 - γ, alors la
fonction composée H(N(x)), où H est la fonction de Heaviside (seuil à 1/2),
calcule f exactement sur {0,1}^n.
-/
theorem enonce {n : ℕ} (f : BoolVec n → Bool) (N : (Fin n → ℝ) → ℝ) (γ : ℝ)
    (hγ : 0 < γ)
    (hN : ∀ x : BoolVec n, |N (boolVecToReal x) - boolToReal (f x)| ≤ 1/2 - γ) :
    ∀ x : BoolVec n, Heaviside (N (boolVecToReal x)) = f x := by
  intro x
  -- Raisonnement par cas sur la valeur de f(x)
  cases hx : f x with
  | false =>
    -- Cas 1 : f(x) = 0
    -- boolToReal (f x) = 0
    have h0 : boolToReal (f x) = 0 := by simp [boolToReal, hx]
    have h := hN x
    rw [h0] at h
    -- |N(x) - 0| ≤ 1/2 - γ, donc |N(x)| ≤ 1/2 - γ
    simp only [sub_zero] at h
    have habs := abs_le.mp h
    -- En particulier, N(x) ≤ 1/2 - γ
    have hupper : N (boolVecToReal x) ≤ 1/2 - γ := habs.2
    -- Puisque γ > 0, on a N(x) < 1/2
    have hlt : N (boolVecToReal x) < 1/2 := by linarith
    -- Le seuillage donne 0
    unfold Heaviside
    split_ifs with hge
    · -- Si N(x) ≥ 1/2 : contradiction avec N(x) < 1/2
      exfalso
      linarith
    · -- Sinon : Heaviside renvoie false, ce qui correspond à f(x) = false
      rfl
  | true =>
    -- Cas 2 : f(x) = 1
    -- boolToReal (f x) = 1
    have h1 : boolToReal (f x) = 1 := by simp [boolToReal, hx]
    have h := hN x
    rw [h1] at h
    -- |N(x) - 1| ≤ 1/2 - γ
    have habs := abs_le.mp h
    -- En particulier, -(1/2 - γ) ≤ N(x) - 1, soit N(x) ≥ 1/2 + γ
    have hlower : -(1/2 - γ) ≤ N (boolVecToReal x) - 1 := habs.1
    -- Puisque γ > 0, on a N(x) > 1/2
    have hgt : N (boolVecToReal x) > 1/2 := by linarith
    -- Le seuillage donne 1
    unfold Heaviside
    split_ifs with hge
    · -- N(x) ≥ 1/2 est vérifié : Heaviside renvoie true, ce qui correspond à f(x) = true
      rfl
    · -- Si N(x) < 1/2 : contradiction avec N(x) > 1/2
      exfalso
      linarith