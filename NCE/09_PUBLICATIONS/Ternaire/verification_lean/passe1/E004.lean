import Mathlib

/-- Troncation à k trits : arrondi au plus proche multiple de 3^k.
    T_k(n) = 3^k · ⌊n / 3^k⌉ où ⌊·⌉ est l'entier le plus proche.
    Comme 3^k est impair, il n'y a jamais d'ex æquo. -/
def T_k (n : ℤ) (k : ℕ) : ℤ :=
  let q : ℤ := 3 ^ k
  if 2 * (n % q) < q then (n / q) * q else (n / q + 1) * q

theorem enonce (n : ℤ) (k : ℕ) (hk : k ≥ 1) :
  abs (n - T_k n k) ≤ ((3 : ℤ) ^ k - 1) / 2 ∧
  (((3 : ℤ) ^ k - 1 : ℚ) / 2 < ((3 : ℤ) ^ k : ℚ) / 2) := by
  set q : ℤ := (3 : ℤ) ^ k with hq_def
  have hq_pos : q > 0 := by
    rw [hq_def]; exact pow_pos (by norm_num) k
  -- 3^k est impair pour tout k : 3 ≡ 1 (mod 2) donc 3^k ≡ 1 (mod 2)
  have hq_odd : q % 2 = 1 := by
    rw [hq_def]
    have h₁ : (3 : ℤ) ≡ 1 [ZMOD 2] := by rw [Int.ModEq]; norm_num
    have h₂ : (3 : ℤ) ^ k ≡ (1 : ℤ) ^ k [ZMOD 2] := h₁.pow k
    have h₃ : (1 : ℤ) ^ k = 1 := by simp
    rw [h₃] at h₂
    rw [Int.ModEq] at h₂
    norm_num at h₂
    exact h₂
  -- q impair ⟹ q-1 pair ⟹ (q-1)/2 est exact
  have h_even : (q - 1) % 2 = 0 := by omega
  have h_div_exact : (q - 1) / 2 * 2 = q - 1 := by
    have h₂ : (2 : ℤ) ∣ q - 1 := by
      rw [Int.dvd_iff_emod_eq_zero]; exact h_even
    exact Int.ediv_mul_cancel h₂
  -- Déplier T_k avec notre q local
  have h_tk : T_k n k = if 2 * (n % q) < q then (n / q) * q else (n / q + 1) * q := by
    dsimp [T_k]; simp only [hq_def]
  rw [h_tk]
  -- Propriétés de la division euclidienne (omega connaît les axiomes de div/mod)
  have h_div : n = (n / q) * q + n % q := by omega
  have hr_nonneg : 0 ≤ n % q := by omega
  have hr_lt : n % q < q := by omega
  constructor
  · -- |n - T_k(n)| ≤ (q-1)/2
    split_ifs with h_cond
    · -- Cas 2·(n%q) < q : on garde le quotient, erreur = n%q
      have h_sub : n - (n / q) * q = n % q := by linarith
      rw [h_sub]
      rw [abs_of_nonneg hr_nonneg]
      omega
    · -- Cas 2·(n%q) ≥ q : on incrémente, erreur = q - n%q
      have h_sub : n - (n / q + 1) * q = n % q - q := by linarith
      rw [h_sub]
      have h_neg : n % q - q < 0 := by linarith
      rw [abs_of_neg h_neg, neg_sub]
      have h_ge : 2 * (n % q) ≥ q := by omega
      -- 2·(n%q) est pair, q est impair ⟹ 2·(n%q) ≠ q ⟹ inégalité stricte
      have h_strict : 2 * (n % q) > q := by
        by_contra h
        have h_eq : 2 * (n % q) = q := by omega
        have h_left : (2 * (n % q)) % 2 = 0 := by
          apply Int.emod_eq_zero_of_dvd
          exact ⟨n % q, by ring⟩
        omega
      omega
  · -- (q-1)/2 < q/2 dans ℚ
    have hq_pos_rat : (0 : ℚ) < q := by exact_mod_cast hq_pos
    linarith