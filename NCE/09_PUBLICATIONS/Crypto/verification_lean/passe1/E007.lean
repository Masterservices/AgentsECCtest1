import Mathlib

open Finset

/-- Espace des graines (type fini non vide, distribution uniforme) -/
variable {S : Type*} [Fintype S] [Nonempty S]
/-- Espace de sortie de f -/
variable {Y : Type*}
/-- Fonction (à sens unique) -/
variable (f : S → Y)
/-- Bit difficile (hard-core bit) -/
variable (b : S → Bool)
/-- Distingueur déterministe D(y, c) -/
variable (D : Y → Bool → Bool)

/-- q_c(s) = 𝟙[D(f(s), c) = 1], indicateur à graine s fixée -/
noncomputable def q (s : S) (c : Bool) : ℝ :=
  if D (f s) c then (1 : ℝ) else (0 : ℝ)

/-- Pour tout s, q(s, b(s)) + q(s, ¬b(s)) = q(s, 0) + q(s, 1)
    car {b(s), ¬b(s)} = {0, 1} -/
lemma q_add_q_not (s : S) :
    q f D s (b s) + q f D s (not (b s)) = q f D s false + q f D s true := by
  cases h : b s
  · simp only [q, h, Bool.not_false]
  · simp only [q, h, Bool.not_true]

/-- p_b = 𝔼_s[q_{b(s)}(s)] : proba que D accepte (f(s), b(s)) -/
noncomputable def p_b : ℝ :=
  (∑ s : S, q f D s (b s)) / Fintype.card S

/-- p_u = 𝔼_s[(q₀(s) + q₁(s))/2] : proba que D accepte (f(s), u), u ← U₁ -/
noncomputable def p_u : ℝ :=
  (∑ s : S, (q f D s false + q f D s true) / 2) / Fintype.card S

/-- Pr_{s,u}[A(f(s), u) = b(s)] où A(y, u) = if D(y, u) then u else ¬u.
    Pour s fixé, la moyenne sur u ∈ {0,1} vaut
    (q(s, b(s)) + 1 − q(s, ¬b(s))) / 2. -/
noncomputable def prob_A_eq_b : ℝ :=
  (∑ s : S, (q f D s (b s) + 1 - q f D s (not (b s))) / 2) / Fintype.card S

/-- Lemme de réduction élémentaire : le prédicteur A atteint
    Pr[A(f(s)) = b(s)] = 1/2 + (p_b − p_u), soit le même avantage
    que le distingueur D entre f(s)‖b(s) et f(s)‖u. -/
theorem enonce : prob_A_eq_b f b D = 1 / 2 + p_b f b D - p_u f D := by
  dsimp only [prob_A_eq_b, p_b, p_u]
  set N := (Fintype.card S : ℝ) with hN_def
  have hN : N ≠ 0 := by
    rw [hN_def]
    have hpos : 0 < Fintype.card S := Fintype.card_pos
    exact fun h => Nat.ne_of_gt hpos (Nat.cast_eq_zero.mp h)
  -- Étape 1 : développer la somme de prob_A_eq_b
  have h1 : (∑ s : S, (q f D s (b s) + 1 - q f D s (not (b s))) / 2) =
      (∑ s : S, q f D s (b s) / 2) + (∑ s : S, (1 : ℝ) / 2) - (∑ s : S, q f D s (not (b s)) / 2) := by
    calc
      (∑ s : S, (q f D s (b s) + 1 - q f D s (not (b s))) / 2)
      = ∑ s : S, (q f D s (b s) / 2 + (1 : ℝ) / 2 - q f D s (not (b s)) / 2) := by
        apply Finset.sum_congr rfl
        intro s _
        ring
      _ = (∑ s : S, q f D s (b s) / 2 + (1 : ℝ) / 2) - ∑ s : S, q f D s (not (b s)) / 2 := by
        rw [Finset.sum_sub_distrib]
      _ = (∑ s : S, q f D s (b s) / 2) + (∑ s : S, (1 : ℝ) / 2) - ∑ s : S, q f D s (not (b s)) / 2 := by
        rw [Finset.sum_add_distrib]
  rw [h1]
  -- Étape 2 : somme constante
  have h2 : (∑ s : S, (1 : ℝ) / 2) = N / 2 := by
    rw [hN_def]
    simp only [Finset.sum_const, nsmul_eq_mul]
    <;> ring
  rw [h2]
  -- Étape 3 : factoriser 1/2 hors des sommes
  have h3 : (∑ s : S, q f D s (b s) / 2) = (∑ s : S, q f D s (b s)) / 2 := by
    have h : (∑ s : S, q f D s (b s) / 2) = ∑ s : S, q f D s (b s) * (1 / 2 : ℝ) := by
      apply Finset.sum_congr rfl
      intro s _
      ring
    rw [h, ← Finset.sum_mul]
    <;> ring
  have h4 : (∑ s : S, q f D s (not (b s)) / 2) = (∑ s : S, q f D s (not (b s))) / 2 := by
    have h : (∑ s : S, q f D s (not (b s)) / 2) = ∑ s : S, q f D s (not (b s)) * (1 / 2 : ℝ) := by
      apply Finset.sum_congr rfl
      intro s _
      ring
    rw [h, ← Finset.sum_mul]
    <;> ring
  rw [h3, h4]
  -- Étape 4 : utiliser q_add_q_not pour remplacer ∑ q(s, ¬b s)
  have h5 : (∑ s : S, q f D s (not (b s))) =
      (∑ s : S, q f D s false + q f D s true) - (∑ s : S, q f D s (b s)) := by
    have h : (∑ s : S, q f D s (b s)) + (∑ s : S, q f D s (not (b s))) =
        ∑ s : S, (q f D s false + q f D s true) := by
      rw [← Finset.sum_add_distrib]
      apply Finset.sum_congr rfl
      intro s _
      exact q_add_q_not f b D s
    linarith
  rw [h5]
  -- Étape 5 : simplification algébrique
  set B := (∑ s : S, q f D s (b s)) with hB_def
  set Q := (∑ s : S, q f D s false + q f D s true) with hQ_def
  have h6 : (B / 2 + N / 2 - (Q - B) / 2) / N = 1 / 2 + B / N - Q / (2 * N) := by
    field_simp [hN]
    ring
  rw [h6]
  -- Étape 6 : réécrire Q / (2*N) comme (∑ (q(0)+q(1))/2) / N
  have h7 : Q / (2 * N) = (∑ s : S, (q f D s false + q f D s true) / 2) / N := by
    have h : (∑ s : S, (q f D s false + q f D s true) / 2) = Q / 2 := by
      have h' : (∑ s : S, (q f D s false + q f D s true) / 2) =
          ∑ s : S, (q f D s false + q f D s true) * (1 / 2 : ℝ) := by
        apply Finset.sum_congr rfl
        intro s _
        ring
      rw [h', ← Finset.sum_mul, hQ_def]
      <;> ring
    rw [h]
    field_simp [hN]
    ring
  rw [h7]
  -- Étape 7 : remplacer B, Q, N par leurs définitions
  rw [hB_def, hQ_def, hN_def]