import Mathlib

-- Définition des termes du lambda-calcul
inductive Term where
  | var : String → Term
  | app : Term → Term → Term
  | lam : String → Term → Term
  deriving Repr

open Term

-- Fonction de profondeur
@[simp]
def prof : Term → Nat
  | var _ => 1
  | app M₁ M₂ => 1 + max (prof M₁) (prof M₂)
  | lam _ M => 1 + prof M

-- Ensemble des variables libres
@[simp]
def fv : Term → Set String
  | var x => {x}
  | app M₁ M₂ => fv M₁ ∪ fv M₂
  | lam x M => (fv M) \ {x}

-- Ensemble des variables liées
@[simp]
def bv : Term → Set String
  | var _ => ∅
  | app M₁ M₂ => bv M₁ ∪ bv M₂
  | lam x M => bv M ∪ {x}

-- Substitution M[x:=N] avec hypothèse de fraîcheur des variables liées
@[simp]
def subst (M : Term) (x : String) (N : Term) : Term :=
  match M with
  | var y => if y = x then N else var y
  | app M₁ M₂ => app (subst M₁ x N) (subst M₂ x N)
  | lam y M₁ => if y = x then lam y M₁ else lam y (subst M₁ x N)

-- Lemme auxiliaire : la profondeur de N est au moins 1
lemma prof_pos (N : Term) : prof N ≥ 1 := by
  induction N with
  | var x => simp
  | app M₁ M₂ ih₁ ih₂ =>
    simp only [prof]
    omega
  | lam x M ih =>
    simp only [prof]
    omega

-- Lemme auxiliaire sur max
lemma max_add_sub (a b c : Nat) : max (a + c - 1) (b + c - 1) ≤ max a b + c - 1 := by
  cases le_total a b with h h
  · simp [max_eq_right (by omega), max_eq_right h]
  · simp [max_eq_left (by omega), max_eq_left h]

-- Théorème principal
theorem enonce (M N : Term) (x : String) 
  (h_fresh : ∀ y ∈ bv M, y ∉ fv N) :
  prof (subst M x N) ≤ prof M + prof N - 1 := by
  induction M generalizing N x with
  | var y =>
    by_cases h : y = x
    · subst h
      simp [subst, prof]
      have h_pos := prof_pos N
      omega
    · simp [subst, h, prof]
      have h_pos := prof_pos N
      omega
  | app M₁ M₂ ih₁ ih₂ =>
    simp only [subst, prof]
    have h₁ := ih₁ N x (fun y hy => h_fresh y (by simp [bv, hy]))
    have h₂ := ih₂ N x (fun y hy => h_fresh y (by simp [bv, hy]))
    have h_max : max (prof (subst M₁ x N)) (prof (subst M₂ x N)) ≤ 
                 max (prof M₁ + prof N - 1) (prof M₂ + prof N - 1) := by
      apply max_le_max
      · exact h₁
      · exact h₂
    have h_calc : max (prof M₁ + prof N - 1) (prof M₂ + prof N - 1) ≤ 
                  max (prof M₁) (prof M₂) + prof N - 1 := by
      apply max_add_sub
    have pM₁ := prof_pos M₁
    have pM₂ := prof_pos M₂
    have pN := prof_pos N
    omega
  | lam y M₁ ih =>
    by_cases h : y = x
    · subst h
      simp [subst, prof]
      have h_pos := prof_pos N
      omega
    · simp [subst, h, prof]
      have h₁ := ih N x (fun y_1 hy_1 => h_fresh y_1 (by simp [bv, hy_1]))
      have pM₁ := prof_pos M₁
      have pN := prof_pos N
      omega