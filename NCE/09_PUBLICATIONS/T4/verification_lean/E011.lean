import Mathlib

namespace Normalisation

/-! ## Lemme auxiliaire : puissance stricte -/

lemma pow_lt_pow_strict {a b n : ℕ} (hab : a < b) (hn : 0 < n) (ha : 0 < a) :
    a ^ n < b ^ n := by
  induction n with
  | zero => contradiction
  | succ n ih =>
    cases n with
    | zero =>
      simp only [Nat.pow_one]
      exact hab
    | succ n =>
      simp only [Nat.pow_succ]
      have h1 : a ^ (n + 1) < b ^ (n + 1) := ih (Nat.succ_pos _) ha
      calc a * a ^ (n + 1)
        < b * a ^ (n + 1) := Nat.mul_lt_mul_of_pos_right hab (Nat.pow_pos ha)
        _ ≤ b * b ^ (n + 1) := Nat.mul_le_mul_left _ h1.le

/-! ## Définitions principales -/

/-- Dénominateur commun : produit de tous les dénominateurs (seuil + poids). -/
def Q (k : ℕ) (ws : Fin k → ℚ) (theta : ℚ) : ℕ :=
  theta.den * ∏ i : Fin k, (ws i).den

/-- Conversion d'un rationnel en entier via un multiple de son dénominateur. -/
def toInt (w : ℚ) (q : ℕ) : ℤ :=
  w.num * ↑(q / w.den)

/-- Un neurone s'active si la somme pondérée ≥ seuil (version rationnelle). -/
def fires (k : ℕ) (ws : Fin k → ℚ) (theta : ℚ) (xs : Fin k → Bool) : Prop :=
  (∑ i : Fin k, ws i * (if xs i then (1 : ℚ) else 0)) ≥ theta

/-- Version entière (poids et seuil entiers, comparés comme rationnels). -/
def firesInt (k : ℕ) (Ws : Fin k → ℤ) (Theta : ℤ) (xs : Fin k → Bool) : Prop :=
  (∑ i : Fin k, (Ws i : ℚ) * (if xs i then (1 : ℚ) else 0)) ≥ (Theta : ℚ)

/-! ## Propriétés de Q -/

lemma Q_pos (k : ℕ) (ws : Fin k → ℚ) (theta : ℚ) : 0 < Q k ws theta := by
  unfold Q
  apply Nat.mul_pos (Rat.den_pos theta)
  have h : ∏ i : Fin k, (ws i).den ≥ 1 := by
    calc (1 : ℕ)
      = ∏ _i : Fin k, (1 : ℕ) := by simp
      _ ≤ ∏ i : Fin k, (ws i).den := by
        apply Finset.prod_le_prod
        · intro i _; exact le_refl 1
        · intro i _; exact Nat.succ_le_of_lt (Rat.den_pos (ws i))
  exact lt_of_lt_of_le Nat.zero_lt_one h

lemma weight_den_dvd_Q (k : ℕ) (ws : Fin k → ℚ) (theta : ℚ) (i : Fin k) :
    (ws i).den ∣ Q k ws theta := by
  unfold Q
  have h1 : (ws i).den ∣ ∏ j : Fin k, (ws j).den :=
    Finset.dvd_prod_of_mem _ (Finset.mem_univ i)
  exact dvd_trans h1 (Nat.dvd_mul_left _ _)

lemma theta_den_dvd_Q (k : ℕ) (ws : Fin k → ℚ) (theta : ℚ) :
    theta.den ∣ Q k ws theta := by
  unfold Q
  exact Nat.dvd_mul_right __)

/-! ## Bornes sur les fractions irréductibles -/

structure Bornes (k : ℕ) (ws : Fin k → ℚ) (theta : ℚ) where
  b : ℕ
  num_bound : ∀ i, |(ws i).num| < 2 ^ b
  den_bound : ∀ i, (ws i).den < 2 ^ b
  theta_num_bound : |theta.num| < 2 ^ b
  theta_den_bound : theta.den < 2 ^ b

/-! ## Lemmes de borne -/

lemma Q_le (k : ℕ) (ws : Fin k → ℚ) (theta : ℚ) (hb : Bornes k ws theta) :
    Q k ws theta < 2 ^ (hb.b * (k + 1)) := by
  unfold Q
  have h_theta : theta.den < 2 ^ hb.b := hb.theta_den_bound
  have h_prod : ∏ i : Fin k, (ws i).den < 2 ^ (hb.b * k) := by
    calc ∏ i : Fin k, (ws i).den
      ≤ ∏ i : Fin k, (2 ^ hb.b - 1) := by
        apply Finset.prod_le_prod
        · intro i _; exact Nat.zero_le _
        · intro i _; exact Nat.le_pred_of_lt (hb.den_bound i)
      _ < ∏ i : Fin k, (2 ^ hb.b : ℕ) := by
        apply Finset.prod_lt_prod
        · intro i _; exact Nat.zero_le _
        · intro i _; exact Nat.lt_of_le_of_lt (Nat.le_pred_of_lt (hb.den_bound i)) (hb.den_bound i)
        · exact Finset.nonempty_univ
      _ = (2 ^ hb.b) ^ k := by simp [Finset.card_fin]
      _ = 2 ^ (hb.b * k) := by rw [← Nat.pow_mul]
  calc theta.den * ∏ i : Fin k, (ws i).den
    < 2 ^ hb.b * 2 ^ (hb.b * k) := Nat.mul_lt_mul_of_pos_right h_prod (pow_pos (by decide) _)
    _ = 2 ^ (hb.b + hb.b * k) := by rw [← Nat.pow_add]
    _ = 2 ^ (hb.b * (k + 1)) := by congr 1; ring

lemma W_bound (k : ℕ) (ws : Fin k → ℚ) (theta : ℚ) (hb : Bornes k ws theta)
    (i : Fin k) : |toInt (ws i) (Q k ws theta)| < 2 ^ (hb.b * (k + 2)) := by
  unfold toInt
  have h_num : |(ws i).num| < 2 ^ hb.b := hb.num_bound i
  have h_Q : Q k ws theta < 2 ^ (hb.b * (k + 1)) := Q_le k ws theta hb
  have h_div : (Q k ws theta / (ws i).den : ℕ) ≤ Q k ws theta := Nat.div_le_self _ _
  calc |(ws i).num * ↑(Q k ws theta / (ws i).den)|
    = |(ws i).num| * ↑(Q k ws theta / (ws i).den) := by simp [abs_mul]
    _ < 2 ^ hb.b * ↑(Q k ws theta / (ws i).den) := by
      gcongr; exact_mod_cast h_num
    _ ≤ 2 ^ hb.b * ↑(Q k ws theta) := by
      gcongr; exact_mod_cast h_div
    _ < 2 ^ hb.b * 2 ^ (hb.b * (k + 1)) := by
      gcongr; exact_mod_cast h_Q
    _ = 2 ^ (hb.b + hb.b * (k + 1)) := by rw [← Nat.pow_add]
    _ = 2 ^ (hb.b * (k + 2)) := by congr 1; ring

/-! ## Équivalence rationnel / entier -/

lemma fires_iff_firesInt (k : ℕ) (ws : Fin k → ℚ) (theta : ℚ) (xs : Fin k → Bool) :
    fires k ws theta xs ↔ firesInt k (fun i => toInt (ws i) (Q k ws theta))
      (toInt theta (Q k ws theta)) xs := by
  unfold fires firesInt toInt Q
  let q := theta.den * ∏ j : Fin k, (ws j).den
  have hq_pos : 0 < q := by
    apply Nat.mul_pos (Rat.den_pos theta)
    apply Finset.prod_pos
    intro i _; exact Rat.den_pos (ws i)
  have h_eq_sum : (∑ i : Fin k, ws i * (if xs i then (1 : ℚ) else 0)) =
      (∑ i : Fin k, ((ws i).num * ↑(q / (ws i).den) : ℚ) * (if xs i then (1 : ℚ) else 0)) / q := by
    calc (∑ i : Fin k, ws i * (if xs i then (1 : ℚ) else 0))
      = ∑ i : Fin k, ((ws i).num / (ws i).den : ℚ) * (if xs i then (1 : ℚ) else 0) := by
        simp [Rat.num_div_den]
      _ = ∑ i : Fin k, ((ws i).num * ↑(q / (ws i).den) : ℚ) / q * (if xs i then (1 : ℚ) else 0) := by
        apply Finset.sum_congr rfl
        intro i _
        have h_dvd : (ws i).den ∣ q := by
          have : (ws i).den ∣ ∏ j : Fin k, (ws j).den :=
            Finset.dvd_prod_of_mem _ (Finset.mem_univ i)
          exact dvd_trans this (Nat.dvd_mul_left _ _)
        have h_cancel : ((ws i).den : ℚ) * (q / (ws i).den : ℚ) = q := by
          norm_cast
          rw [Nat.mul_div_cancel' h_dvd]
        field_simp [hq_pos.ne', Rat.den_ne_zero]
        rw [← h_cancel]
        ring
      _ = (∑ i : Fin k, ((ws i).num * ↑(q / (ws i).den) : ℚ) * (if xs i then (1 : ℚ) else 0)) / q := by
        rw [Finset.sum_div]
  have h_eq_theta : (theta : ℚ) = (theta.num * ↑(q / theta.den) : ℚ) / q := by
    have h_dvd : theta.den ∣ q := Nat.dvd_mul_right _ _
    have h_cancel : (theta.den : ℚ) * (q / theta.den : ℚ) = q := by
      norm_cast
      rw [Nat.mul_div_cancel' h_dvd]
    field_simp [hq_pos.ne', Rat.den_ne_zero]
    rw [← h_cancel, Rat.num_div_den]
    ring
  rw [h_eq_sum, h_eq_theta]
  have hq_pos_rat : (0 : ℚ) < q := Nat.cast_pos.mpr hq_pos
  rw [div_le_div_iff_of_pos_right hq_pos_rat]
  simp [Int.cast_sum]
  rfl

/-! ## Théorème principal -/

theorem enonce (k : ℕ) (ws : Fin k → ℚ) (theta : ℚ) (hb : Bornes k ws theta) :
    ∃ (Ws : Fin k → ℤ) (Theta : ℤ),
      (∀ xs : Fin k → Bool, fires k ws theta xs ↔ firesInt k Ws Theta xs)
      ∧ (∀ i, |Ws i| < 2 ^ (hb.b * (k + 2)))
      ∧ |Theta| < 2 ^ (hb.b * (k + 2)) := by
  use fun i => toInt (ws i) (Q k ws theta)
  use toInt theta (Q k ws theta)
  constructor
  · intro xs
    exact fires_iff_firesInt k ws theta xs
  constructor
  · intro i
    exact W_bound k ws theta hb i
  · unfold toInt
    have h_num : |theta.num| < 2 ^ hb.b := hb.theta_num_bound
    have h_Q : Q k ws theta < 2 ^ (hb.b * (k + 1)) := Q_le k ws theta hb
    have h_div : (Q k ws theta / theta.den : ℕ) ≤ Q k ws theta := Nat.div_le_self _ _
    calc |theta.num * ↑(Q k ws theta / theta.den)|
      = |theta.num| * ↑(Q k ws theta / theta.den) := by simp [abs_mul]
      _ < 2 ^ hb.b * ↑(Q k ws theta / theta.den) := by gcongr; exact_mod_cast h_num
      _ ≤ 2 ^ hb.b * ↑(Q k ws theta) := by gcongr; exact_mod_cast h_div
      _ < 2 ^ hb.b * 2 ^ (hb.b * (k + 1)) := by gcongr; exact_mod_cast h_Q
      _ = 2 ^ (hb.b + hb.b * (k + 1)) := by rw [← Nat.pow_add]
      _ = 2 ^ (hb.b * (k + 2)) := by congr 1; ring

end Normalisation