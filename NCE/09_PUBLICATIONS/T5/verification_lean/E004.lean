import Mathlib

inductive Term
| var : ℕ → Term
| app : Term → Term → Term
| lam : Term → Term

def Term.size : Term → ℕ
| var _ => 1
| app M N => 1 + M.size + N.size
| lam M => 1 + M.size

def Term.lift (k : ℕ) : Term → Term
| var i => if i < k then var i else var (i + 1)
| app M N => app (M.lift k) (N.lift k)
| lam M => lam (M.lift (k + 1))

def Term.subst (N : Term) : Term → Term
| var 0 => N
| var (i + 1) => var i
| app M₁ M₂ => app (M₁.subst N) (M₂.subst N)
| lam M => lam (M.subst (N.lift 0))

/-- x^n : application associée à gauche de n copies de la variable 0. -/
def pow_var : ℕ → Term
| 0 => var 0
| 1 => var 0
| n + 2 => app (pow_var (n + 1)) (var 0)

/-- T_n = (λx. x^n) (λy. y^n). En De Bruijn, les deux abstractions lient l'indice 0. -/
def T (n : ℕ) : Term := app (lam (pow_var n)) (lam (pow_var n))

/-- T'_n : résultat du pas de β-réduction en tête de T_n. -/
def T' (n : ℕ) : Term := (pow_var n).subst (lam (pow_var n))

lemma size_pow_var : ∀ n : ℕ, n ≥ 1 → (pow_var n).size = 2 * n - 1
| 0, hn => by omega
| 1, _ => by rfl
| n + 2, _ => by
  have ih := size_pow_var (n + 1) (by omega)
  calc
    (pow_var (n + 2)).size
      = (app (pow_var (n + 1)) (var 0)).size := by rfl
    _ = 1 + (pow_var (n + 1)).size + (var 0).size := by rfl
    _ = 1 + (2 * (n + 1) - 1) + 1 := by rw [ih]
    _ = 2 * (n + 2) - 1 := by
      have h : 2 * (n + 1) ≥ 1 := by omega
      omega

lemma size_lam_pow_var (n : ℕ) (hn : n ≥ 1) : (lam (pow_var n)).size = 2 * n := by
  calc
    (lam (pow_var n)).size = 1 + (pow_var n).size := by rfl
    _ = 1 + (2 * n - 1) := by rw [size_pow_var n hn]
    _ = 2 * n := by
      have h : 2 * n ≥ 1 := by omega
      omega

lemma size_subst_pow_var (N : Term) (s : ℕ) (hs : N.size = s) :
  ∀ n : ℕ, n ≥ 1 → ((pow_var n).subst N).size = s + (n - 1) * (s + 1)
| 0, hn => by omega
| 1, _ => by
  calc
    ((pow_var 1).subst N).size
      = ((var 0).subst N).size := by rfl
    _ = N.size := by rfl
    _ = s := hs
    _ = s + (1 - 1) * (s + 1) := by omega
| n + 2, _ => by
  have ih := size_subst_pow_var N s hs (n + 1) (by omega)
  calc
    ((pow_var (n + 2)).subst N).size
      = (app ((pow_var (n + 1)).subst N) ((var 0).subst N)).size := by rfl
    _ = (app ((pow_var (n + 1)).subst N) N).size := by rfl
    _ = 1 + ((pow_var (n + 1)).subst N).size + N.size := by rfl
    _ = 1 + (s + n * (s + 1)) + s := by rw [ih, hs]
    _ = s + (n + 1) * (s + 1) := by ring
    _ = s + (n + 2 - 1) * (s + 1) := by
      have h : n + 2 - 1 = n + 1 := by omega
      rw [h]

lemma size_T (n : ℕ) (hn : n ≥ 1) : (T n).size = 4 * n + 1 := by
  calc
    (T n).size = (app (lam (pow_var n)) (lam (pow_var n))).size := by rfl
    _ = 1 + (lam (pow_var n)).size + (lam (pow_var n)).size := by rfl
    _ = 1 + 2 * n + 2 * n := by rw [size_lam_pow_var n hn, size_lam_pow_var n hn]
    _ = 4 * n + 1 := by ring

lemma size_T' (n : ℕ) (hn : n ≥ 1) : (T' n).size = 2 * n ^ 2 + n - 1 := by
  have hs : (lam (pow_var n)).size = 2 * n := size_lam_pow_var n hn
  have h := size_subst_pow_var (lam (pow_var n)) (2 * n) hs n hn
  simp only [T']
  rw [h]
  cases n with
  | zero => omega
  | succ m =>
    simp only [Nat.succ_eq_add_one]
    have h₁ : 2 * (m + 1) + m * (2 * (m + 1) + 1) = 2 * m ^ 2 + 5 * m + 2 := by ring
    have h₂ : 2 * (m + 1) ^ 2 + (m + 1) = 2 * m ^ 2 + 5 * m + 3 := by ring
    omega

theorem enonce (n : ℕ) (hn : n ≥ 2) :
  (T n).size = 4 * n + 1 ∧
  (T' n).size = 2 * n ^ 2 + n - 1 ∧
  9 * (T' n).size ≥ ((T n).size) ^ 2 := by
  have hn1 : n ≥ 1 := by omega
  refine ⟨size_T n hn1, size_T' n hn1, ?_⟩
  rw [size_T' n hn1, size_T n hn1]
  obtain ⟨m, rfl⟩ : ∃ m, n = m + 2 := by exists n - 2; omega
  have h1 : 2 * (m + 2) ^ 2 + (m + 2) - 1 = 2 * m ^ 2 + 9 * m + 9 := by
    have h : 2 * (m + 2) ^ 2 + (m + 2) = 2 * m ^ 2 + 9 * m + 10 := by ring
    rw [h]
    omega
  rw [h1]
  have h2 : 9 * (2 * m ^ 2 + 9 * m + 9) = (4 * (m + 2) + 1) ^ 2 + 2 * m ^ 2 + 9 * m := by ring
  rw [h2]
  omega