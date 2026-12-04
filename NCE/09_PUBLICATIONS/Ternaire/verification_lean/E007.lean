import Mathlib

/-- Reste centré de la division par 3 : ρ₃(m) ∈ {-1, 0, 1} -/
def rho3 (m : Int) : Int :=
  if m % 3 = 2 then -1 else m % 3

/-- Quotient de la division euclidienne centrée par 3 -/
def kappa (m : Int) : Int :=
  if m % 3 = 2 then m / 3 + 1 else m / 3

lemma int_trit_iff (x : Int) : x ∈ ({-1, 0, 1} : Set Int) ↔ -1 ≤ x ∧ x ≤ 1 := by
  constructor
  · intro hx
    simp only [Set.mem_insert_iff, Set.mem_singleton_iff] at hx
    rcases hx with (rfl | rfl | rfl) <;> norm_num
  · intro ⟨h1, h2⟩
    have : x = -1 ∨ x = 0 ∨ x = 1 := by omega
    simpa [Set.mem_insert_iff, Set.mem_singleton_iff]

lemma rho3_mem (m : Int) : rho3 m ∈ ({-1, 0, 1} : Set Int) := by
  rw [int_trit_iff]
  unfold rho3
  by_cases h : m % 3 = 2
  · simp [h]
  · simp [h]
    have h1 : 0 ≤ m % 3 := Int.emod_nonneg m (by norm_num)
    have h2 : m % 3 < 3 := Int.emod_lt_of_pos m (by norm_num)
    omega

lemma kappa_rho3_eq (m : Int) : m = 3 * kappa m + rho3 m := by
  unfold kappa rho3
  by_cases h : m % 3 = 2
  · rw [if_pos h, if_pos h]
    omega
  · rw [if_neg h, if_neg h]
    omega

lemma trit_bounds (x : Int) (hx : x ∈ ({-1, 0, 1} : Set Int)) : -1 ≤ x ∧ x ≤ 1 :=
  (int_trit_iff x).mp hx

theorem enonce (m : Int) (hm : -3 ≤ m ∧ m ≤ 3) :
    ∃! (p : Int × Int),
      p.1 ∈ ({-1, 0, 1} : Set Int) ∧ p.2 ∈ ({-1, 0, 1} : Set Int) ∧ m = 3 * p.1 + p.2 := by
  use (kappa m, rho3 m)
  constructor
  · constructor
    · -- Appartenance de κ(m) : m ∈ {-3,…,3} force κ(m) ∈ {-1,0,1}
      have hex : m = -3 ∨ m = -2 ∨ m = -1 ∨ m = 0 ∨ m = 1 ∨ m = 2 ∨ m = 3 := by omega
      rcases hex with (rfl | rfl | rfl | rfl | rfl | rfl | rfl)
      all_goals
        rw [int_trit_iff]
        unfold kappa
        norm_num
    · exact ⟨rho3_mem m, kappa_rho3_eq m⟩
  -- Unicité : argument du livre — 3(c−c′) = d′−d ∈ [−2,2] ⇒ c = c′ puis d = d′
  · rintro ⟨c, d⟩ ⟨_hc, hd, hcd⟩
    have h_eq : 3 * (kappa m - c) = d - rho3 m := by
      linarith [kappa_rho3_eq m]
    have h_d_bound : -2 ≤ d - rho3 m ∧ d - rho3 m ≤ 2 := by
      have hd_b : -1 ≤ d ∧ d ≤ 1 := trit_bounds d hd
      have hrho_b : -1 ≤ rho3 m ∧ rho3 m ≤ 1 := trit_bounds (rho3 m) (rho3_mem m)
      constructor <;> linarith
    have h_zero : kappa m - c = 0 := by
      have h3 : -2 ≤ 3 * (kappa m - c) ∧ 3 * (kappa m - c) ≤ 2 := by
        rw [h_eq]
        exact h_d_bound
      omega
    have h_c : c = kappa m := by linarith
    have h_d : d = rho3 m := by
      rw [h_c] at hcd
      linarith [kappa_rho3_eq m]
    exact Prod.ext h_c h_d