import Mathlib

inductive Term where
  | var : Nat → Term
  | app : Term → Term → Term
  | lam : Nat → Term → Term
  deriving Repr

def size : Term → Nat
  | Term.var _ => 1
  | Term.app M N => 1 + size M + size N
  | Term.lam _ M => 1 + size M

def fv : Term → Finset Nat
  | Term.var x => {x}
  | Term.app M N => fv M ∪ fv N
  | Term.lam x M => (fv M).erase x

def countFree (x : Nat) : Term → Nat
  | Term.var y => if x = y then 1 else 0
  | Term.app M N => countFree x M + countFree x N
  | Term.lam y M => if x = y then 0 else countFree x M

def subst (x : Nat) (N : Term) : Term → Term
  | Term.var y => if y = x then N else Term.var y
  | Term.app M1 M2 => Term.app (subst x N M1) (subst x N M2)
  | Term.lam y M => if y = x then Term.lam y M else Term.lam y (subst x N M)

theorem size_pos (M : Term) : 1 ≤ size M := by
  cases M with
  | var _ => simp [size]
  | app M1 M2 => simp only [size]; omega
  | lam _ M => simp only [size]; omega

-- Lemme 1.16 : comptage exact de la taille de la substitution.
-- k = countFree x M est le nombre d'occurrences libres de x dans M.
-- Pas besoin de condition de non-capture pour la taille.
theorem enonce (M N : Term) (x : Nat) :
    size (subst x N M) = size M + countFree x M * (size N - 1) := by
  induction M with
  | var y =>
    simp only [subst, countFree, size]
    by_cases h : x = y
    · subst h
      have hpos : 1 ≤ size N := size_pos N
      simp
      omega
    · have hne : y ≠ x := fun he => h he.symm
      simp [h, hne]
  | app M1 M2 ih1 ih2 =>
    simp only [subst, countFree, size]
    rw [ih1, ih2]
    ring
  | lam y M ih =>
    by_cases h : y = x
    · simp [subst, countFree, size, h]
    · have hne : x ≠ y := fun he => h he.symm
      simp only [subst, countFree, size, h, hne]
      rw [ih]
      ring