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

-- Convention de Barendregt : aucune variable liée dans M (différente de x)
-- n'appartient à FV(N). Cela permet d'éviter l'alpha-conversion dans la
-- définition de subst ; le lemme 1.15 du livre garantit que l'alpha-conversion
-- préserve la taille et le nombre d'occurrences libres.
inductive NoCapture (x : Nat) (N : Term) : Term → Prop where
  | var (y) : NoCapture x N (Term.var y)
  | app (M1 M2) : NoCapture x N M1 → NoCapture x N M2 → NoCapture x N (Term.app M1 M2)
  | lam_same (y M) : y = x → NoCapture x N (Term.lam y M)
  | lam_diff (y M) : y ≠ x → y ∉ fv N → NoCapture x N M → NoCapture x N (Term.lam y M)

def subst (x : Nat) (N : Term) : Term → Term
  | Term.var y => if y = x then N else Term.var y
  | Term.app M1 M2 => Term.app (subst x N M1) (subst x N M2)
  | Term.lam y M => if y = x then Term.lam y M else Term.lam y (subst x N M)

theorem size_pos (M : Term) : 1 ≤ size M := by
  induction M with
  | var _ => simp [size]
  | app M N ihM ihN => simp [size]; omega
  | lam _ M ih => simp [size]; omega

theorem enonce (M N : Term) (x : Nat) (hnc : NoCapture x N M) :
    size (subst x N M) = size M + countFree x M * (size N - 1) := by
  induction hnc with
  | var y =>
    by_cases h : y = x
    · subst h
      simp only [subst, size, countFree]
      have hpos := size_pos N
      omega
    · simp only [subst, size, countFree, h]
      omega
  | app M1 M2 ih1 ih2 =>
    simp only [subst, size, countFree] at *
    have h1 : size (subst x N M1) = size M1 + countFree x M1 * (size N - 1) := ih1
    have h2 : size (subst x N M2) = size M2 + countFree x M2 * (size N - 1) := ih2
    rw [h1, h2]
    ring
  | lam_same y M hy =>
    subst hy
    simp only [subst, size, countFree]
    ring
  | lam_diff y M hy hfv ih =>
    have hxne : x ≠ y := hy.symm
    simp only [subst, size, countFree, hy, hxne] at *
    have h : size (subst x N M) = size M + countFree x M * (size N - 1) := ih
    rw [h]
    ring