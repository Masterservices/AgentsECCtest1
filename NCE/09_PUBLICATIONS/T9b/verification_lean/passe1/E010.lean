import Mathlib

inductive Term : Type
| var : Nat → Term
| abs : Nat → Term → Term
| app : Term → Term → Term

def prof : Term → Nat
| Term.var _ => 0
| Term.abs _ R => 1 + prof R
| Term.app R S => 1 + max (prof R) (prof S)

def subst (x : Nat) (Q : Term) : Term → Term
| Term.var y => if y == x then Q else Term.var y
| Term.abs y R => if y == x then Term.abs y R else Term.abs y (subst x Q R)
| Term.app R S => Term.app (subst x Q R) (subst x Q S)

private lemma max_add_right (a b c : Nat) : max (a + c) (b + c) = max a b + c := by
  cases le_total a b with
  | inl h =>
      have : a + c ≤ b + c := by omega
      simp [max_eq_right h, max_eq_right this]
  | inr h =>
      have : b + c ≤ a + c := by omega
      simp [max_eq_left h, max_eq_left this]

theorem enonce (x : Nat) (P Q : Term) : prof (subst x Q P) ≤ prof P + prof Q := by
  induction P generalizing x Q with
  | var y =>
      simp only [subst, prof]
      split_ifs <;> omega
  | abs y R ih =>
      simp only [subst, prof]
      split_ifs with h
      · omega
      · have := ih x Q
        omega
  | app R S ihR ihS =>
      simp only [subst, prof]
      have hR := ihR x Q
      have hS := ihS x Q
      have hmax : max (prof (subst x Q R)) (prof (subst x Q S)) ≤ max (prof R + prof Q) (prof S + prof Q) := by
        apply max_le_max
        · exact hR
        · exact hS
      have hmax2 : max (prof R + prof Q) (prof S + prof Q) = max (prof R) (prof S) + prof Q := by
        rw [max_add_right]
      omega