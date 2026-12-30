import Mathlib

/-- Termes du λ-calcul avec variables nommées (String). -/
inductive Term : Type where
  | var : String → Term
  | app : Term → Term → Term
  | lam : String → Term → Term

/-- Taille d'un terme : chaque nœud (var, app, lam) compte pour 1. -/
def size : Term → Nat
  | .var _ => 1
  | .app M N => 1 + size M + size N
  | .lam _ M => 1 + size M

/-- Nombre d'occurrences libres de la variable x dans un terme. -/
def freeOcc (x : String) : Term → Nat
  | .var y => if x = y then 1 else 0
  | .app M N => freeOcc x M + freeOcc x N
  | .lam y M => if x = y then 0 else freeOcc x M

/-- Substitution M[x:=N], définie naïvement (pas d'α-conversion). -/
def subst (x : String) (N : Term) : Term → Term
  | .var y => if x = y then N else .var y
  | .app M1 M2 => .app (subst x N M1) (subst x N M2)
  | .lam y M => if x = y then .lam y M else .lam y (subst x N M)

/-- Lemme 1.16 : taille après substitution. -/
theorem lemme_1_16 (x : String) (N M : Term) :
  (size (subst x N M) : ℤ) = (size M : ℤ) + (freeOcc x M : ℤ) * ((size N : ℤ) - 1) := by
  induction M generalizing x N with
  | var y =>
    by_cases h : x = y
    · simp [h, subst, size, freeOcc, Nat.cast_add, Nat.cast_one]
      ring
    · simp [h, subst, size, freeOcc, Nat.cast_add, Nat.cast_one]
  | app M1 M2 ih1 ih2 =>
    simp only [subst, size, freeOcc, Nat.cast_add, Nat.cast_one]
    rw [ih1, ih2]
    ring
  | lam y M' ih =>
    by_cases h : x = y
    · simp [h, subst, size, freeOcc, Nat.cast_add, Nat.cast_one]
    · simp [h, subst, size, freeOcc, Nat.cast_add, Nat.cast_one]
      rw [ih]
      ring

/-- Corollaire 1.17 (variation de taille par pas β). -/
theorem enonce (x : String) (M N : Term) :
  let T := Term.app (Term.lam x M) N
  let T' := subst x N M
  let k := freeOcc x M
  (size T' : ℤ) - (size T : ℤ) = ((k : ℤ) - 1) * (size N : ℤ) - (k : ℤ) - 2 := by
  dsimp only
  have hT : (size (Term.app (Term.lam x M) N) : ℤ) = (size M : ℤ) + (size N : ℤ) + 2 := by
    simp only [size, Nat.cast_add, Nat.cast_one]
    ring
  rw [hT]
  rw [lemme_1_16]
  ring