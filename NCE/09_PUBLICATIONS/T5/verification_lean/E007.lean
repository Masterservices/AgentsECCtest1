import Mathlib

/-- Termes du lambda-calcul -/
inductive Term : Type
  | var : String → Term
  | app : Term → Term → Term
  | abs : String → Term → Term

/-- Nombre de liaisons (abstractions) dans un terme -/
def lia : Term → Nat
  | .var _ => 0
  | .app M₁ M₂ => lia M₁ + lia M₂
  | .abs _ M => 1 + lia M

/-- Substitution M[x:=N] -/
def subst (x : String) (N : Term) : Term → Term
  | .var y => if y = x then N else .var y
  | .app M₁ M₂ => .app (subst x N M₁) (subst x N M₂)
  | .abs y M => if y = x then .abs y M else .abs y (subst x N M)

/-- Nombre d'occurrences libres de x dans M -/
def freeOcc (x : String) : Term → Nat
  | .var y => if y = x then 1 else 0
  | .app M₁ M₂ => freeOcc x M₁ + freeOcc x M₂
  | .abs y M => if y = x then 0 else freeOcc x M

theorem enonce (M N : Term) (x : String) :
    lia (subst x N M) = lia M + freeOcc x M * lia N := by
  induction M with
  | var y =>
    by_cases h : y = x
    · simp [subst, lia, freeOcc, h]
    · simp [subst, lia, freeOcc, h]
  | app M₁ M₂ ih₁ ih₂ =>
    simp only [subst, lia, freeOcc]
    rw [ih₁, ih₂]
    ring
  | abs y M ih =>
    by_cases h : y = x
    · simp [subst, lia, freeOcc, h]
    · simp [subst, lia, freeOcc, h]
      rw [ih]
      ring