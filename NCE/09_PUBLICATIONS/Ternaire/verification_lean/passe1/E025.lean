import Mathlib

inductive Ternary where
  | F : Ternary
  | I : Ternary
  | T : Ternary
  deriving DecidableEq, Repr

namespace Ternary

instance : LE Ternary where
  le a b := match a, b with
    | F, _ => True
    | I, F => False
    | I, _ => True
    | T, T => True
    | T, _ => False

instance : LT Ternary where
  lt a b := a ≤ b ∧ a ≠ b

instance decLe (a b : Ternary) : Decidable (a ≤ b) :=
  match a, b with
  | F, F => isTrue trivial
  | F, I => isTrue trivial
  | F, T => isTrue trivial
  | I, F => isFalse (fun h => h)
  | I, I => isTrue trivial
  | I, T => isTrue trivial
  | T, F => isFalse (fun h => h)
  | T, I => isFalse (fun h => h)
  | T, T => isTrue trivial

instance decLt (a b : Ternary) : Decidable (a < b) :=
  match a, b with
  | F, F => isFalse (fun h => h.2 rfl)
  | F, I => isTrue ⟨trivial, fun h => nomatch h⟩
  | F, T => isTrue ⟨trivial, fun h => nomatch h⟩
  | I, F => isFalse (fun h => h.1)
  | I, I => isFalse (fun h => h.2 rfl)
  | I, T => isTrue ⟨trivial, fun h => nomatch h⟩
  | T, F => isFalse (fun h => h.1)
  | T, I => isFalse (fun h => h.1)
  | T, T => isFalse (fun h => h.2 rfl)

def neg : Ternary → Ternary
  | F => T
  | I => I
  | T => F

def min : Ternary → Ternary → Ternary
  | F, _ => F
  | _, F => F
  | I, _ => I
  | _, I => I
  | T, T => T

def max : Ternary → Ternary → Ternary
  | T, _ => T
  | _, T => T
  | I, _ => I
  | _, I => I
  | F, F => F

lemma neg_I : neg I = I := rfl
lemma min_I_I : min I I = I := rfl
lemma max_I_I : max I I = I := rfl

inductive Expr : Type where
  | evar : ℕ → Expr
  | eneg : Expr → Expr
  | emin : Expr → Expr → Expr
  | emax : Expr → Expr → Expr
  deriving DecidableEq, Repr

def eval (e : Expr) (env : ℕ → Ternary) : Ternary :=
  match e with
  | Expr.evar n => env n
  | Expr.eneg e₁ => neg (eval e₁ env)
  | Expr.emin e₁ e₂ => min (eval e₁ env) (eval e₂ env)
  | Expr.emax e₁ e₂ => max (eval e₁ env) (eval e₂ env)

lemma eval_preserves_I (e : Expr) :
    eval e (fun _ => I) = I := by
  induction e with
  | evar n => rfl
  | eneg e₁ ih => simp [eval, ih, neg_I]
  | emin e₁ e₂ ih₁ ih₂ => simp [eval, ih₁, ih₂, min_I_I]
  | emax e₁ e₂ ih₁ ih₂ => simp [eval, ih₁, ih₂, max_I_I]

def Monotone (f : Ternary → Ternary) : Prop :=
  ∀ x y, x ≤ y → f x ≤ f y

def const_T : Ternary → Ternary := fun _ => T

lemma const_T_monotone : Monotone const_T := by
  intro x y _
  simp [const_T]

lemma const_T_not_expressible :
    ¬ ∃ e : Expr, ∀ env, eval e env = const_T (env 0) := by
  rintro ⟨e, he⟩
  have h1 : eval e (fun _ => I) = T := by
    simpa [const_T] using he (fun _ => I)
  have h2 : eval e (fun _ => I) = I := eval_preserves_I e
  exact absurd (h2.trans h1.symm) (by simp)

def J_T : Ternary → Ternary
  | T => T
  | _ => F

lemma J_T_monotone : Monotone J_T := by
  intro x y h
  cases x <;> cases y <;> simp [J_T, LE.le] at h ⊢

lemma J_T_not_expressible :
    ¬ ∃ e : Expr, ∀ env, eval e env = J_T (env 0) := by
  rintro ⟨e, he⟩
  have h1 : eval e (fun _ => I) = F := by
    simpa [J_T] using he (fun _ => I)
  have h2 : eval e (fun _ => I) = I := eval_preserves_I e
  exact absurd (h2.trans h1.symm) (by simp)

def impl_L : Ternary → Ternary → Ternary
  | F, _ => T
  | I, F => F
  | I, I => T
  | I, T => T
  | T, F => F
  | T, I => I
  | T, T => T

lemma impl_L_I_I : impl_L I I = T := rfl

lemma impl_L_not_expressible :
    ¬ ∃ e : Expr, ∀ env, eval e env = impl_L (env 0) (env 1) := by
  rintro ⟨e, he⟩
  have h1 : eval e (fun _ => I) = T := by
    simpa [impl_L_I_I] using he (fun _ => I)
  have h2 : eval e (fun _ => I) = I := eval_preserves_I e
  exact absurd (h2.trans h1.symm) (by simp)

def FunctionallyComplete (_ops : Set (Ternary → Ternary → Ternary)) : Prop :=
  ∀ f : Ternary → Ternary, Monotone f →
    ∃ e : Expr, ∀ env, eval e env = f (env 0)

theorem enonce_faux :
    ¬ (∀ f : Ternary → Ternary, Monotone f →
        ∃ e : Expr, ∀ env, eval e env = f (env 0)) := by
  intro h
  exact const_T_not_expressible (h const_T const_T_monotone)

end Ternary