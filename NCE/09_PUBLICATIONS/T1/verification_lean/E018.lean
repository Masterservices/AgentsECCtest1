import Mathlib

/-- Termes du λ-calcul (variables représentées par des `Nat`). -/
inductive Term : Type
| var : Nat → Term
| app : Term → Term → Term
| lam : Nat → Term → Term

/-- Taille (nombre de nœuds) d'un terme. -/
def size : Term → Nat
| .var _ => 1
| .app P Q => size P + size Q
| .lam _ P => size P + 1

/-- Nombre d'occurrences (libres) de `x` dans un terme. -/
def occurrences (x : Nat) : Term → Nat
| .var y => if y = x then 1 else 0
| .app P Q => occurrences x P + occurrences x Q
| .lam y P => if y = x then 0 else occurrences x P

/-- Variables libres d'un terme. -/
def freeVars : Term → Finset Nat
| .var y => {y}
| .app P Q => freeVars P ∪ freeVars Q
| .lam y P => (freeVars P).erase y

/-- Termes linéaires : chaque variable est utilisée au plus une fois. -/
def linear : Term → Prop
| .var _ => True
| .app P Q => linear P ∧ linear Q ∧ Disjoint (freeVars P) (freeVars Q)
| .lam y P => linear P ∧ occurrences y P ≤ 1

/-- Substitution `[x := N]`. -/
def subst (x : Nat) (N : Term) : Term → Term
| .var y => if y = x then N else .var y
| .app P Q => .app (subst x N P) (subst x N Q)
| .lam y P => if y = x then .lam y P else .lam y (subst x N P)

lemma occ_le_size (x : Nat) (M : Term) : occurrences x M ≤ size M := by
  induction M with
  | var y =>
    simp only [occurrences, size]
    split_ifs <;> omega
  | app P Q ihP ihQ =>
    simp only [occurrences, size]
    omega
  | lam y P ihP =>
    simp only [occurrences, size]
    split_ifs <;> omega

/-- Version « en entiers » du lemme de taille : vaut pour tout terme, sans linéarité. -/
theorem subst_size_add (M N : Term) (x : Nat) :
    size (subst x N M) + occurrences x M = size M + occurrences x M * size N := by
  induction M generalizing x N with
  | var y =>
    simp only [subst, size, occurrences]
    split_ifs with h
    · simp only [h, if_true]
      omega
    · simp only [h, if_false]
      omega
  | app P Q ihP ihQ =>
    simp only [subst, size, occurrences]
    calc
      size (subst x N P) + size (subst x N Q) + (occurrences x P + occurrences x Q)
          = (size (subst x N P) + occurrences x P) + (size (subst x N Q) + occurrences x Q) := by omega
      _ = (size P + occurrences x P * size N) + (size Q + occurrences x Q * size N) := by
        rw [ihP N x, ihQ N x]
      _ = size P + size Q + (occurrences x P * size N + occurrences x Q * size N) := by omega
      _ = size P + size Q + (occurrences x P + occurrences x Q) * size N := by
        rw [← add_mul]
  | lam y P ihP =>
    simp only [subst, occurrences]
    split_ifs with h
    · simp [size]
    · simp only [size]
      calc
        size (subst x N P) + 1 + occurrences x P
            = (size (subst x N P) + occurrences x P) + 1 := by omega
        _ = (size P + occurrences x P * size N) + 1 := by rw [ihP N x]
        _ = size P + 1 + occurrences x P * size N := by omega

/-- Lemme (:) du chapitre 10 — taille de la substitution sur un terme linéaire. -/
theorem enonce (M N : Term) (x : Nat) (k : Nat)
    (_hlin : linear M)
    (hocc : occurrences x M = k) :
    size (subst x N M) = size M - k + k * size N := by
  have h_add := subst_size_add M N x
  rw [hocc] at h_add
  have h_k_le : k ≤ size M := by
    rw [← hocc]
    exact occ_le_size x M
  omega