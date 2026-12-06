import Mathlib

open BigOperators Finset

/-- Réseau de Hopfield avec N neurones, poids symétriques et diagonale nulle -/
structure HopfieldNetwork (N : ℕ) where
  w : Fin N → Fin N → ℤ
  θ : Fin N → ℤ
  symm : ∀ i j, w i j = w j i
  zero_diag : ∀ i, w i i = 0

abbrev State (N : ℕ) := Fin N → ℤ

def Valid (N : ℕ) (s : State N) : Prop := ∀ i, s i = 1 ∨ s i = -1

/-- Énergie (2× l'énergie standard de Hopfield pour rester dans ℤ).
    energy = -∑ᵢ∑ⱼ wᵢⱼ sᵢ sⱼ + 2∑ᵢ θᵢ sᵢ -/
noncomputable def energy (N : ℕ) (net : HopfieldNetwork N) (s : State N) : ℤ :=
  -(∑ i : Fin N, ∑ j : Fin N, net.w i j * s i * s j) + 2 * ∑ i : Fin N, net.θ i * s i

def localField (N : ℕ) (net : HopfieldNetwork N) (s : State N) (i : Fin N) : ℤ :=
  (∑ j : Fin N, net.w i j * s j) - net.θ i

def update (N : ℕ) (net : HopfieldNetwork N) (s : State N) (i : Fin N) : State N :=
  fun k => if k = i then
    (if localField N net s i > 0 then 1
     else if localField N net s i < 0 then -1
     else s i)
  else s k

def isEffective (N : ℕ) (net : HopfieldNetwork N) (s : State N) (i : Fin N) : Prop :=
  update N net s i ≠ s

def isStable (N : ℕ) (net : HopfieldNetwork N) (s : State N) : Prop :=
  ∀ i, ¬isEffective N net s i

inductive Reachable (N : ℕ) (net : HopfieldNetwork N) : State N → State N → ℕ → Prop
| refl (s) : Reachable N net s s 0
| step {s s' s'' i n} :
    Valid N s →
    isEffective N net s i →
    update N net s i = s' →
    Reachable N net s' s'' n →
    Reachable N net s s'' (n + 1)

theorem update_valid (N : ℕ) (net : HopfieldNetwork N) (s : State N) (i : Fin N)
    (hv : Valid N s) : Valid N (update N net s i) := by
  intro k
  by_cases hki : k = i
  · subst hki
    by_cases hh : localField N net s i > 0
    · unfold update; simp [hh]; left; rfl
    · by_cases hhneg : localField N net s i < 0
      · unfold update; simp [hh, hhneg]; right; rfl
      · unfold update; simp [hh, hhneg]; exact hv i
  · unfold update; simp [hki]; exact hv k

theorem update_diff (N : ℕ) (net : HopfieldNetwork N) (s : State N) (i k : Fin N)
    (hne : k ≠ i) : update N net s i k = s k := by
  unfold update; simp [hne]

lemma update_self (N : ℕ) (net : HopfieldNetwork N) (s : State N) (i : Fin N) :
    update N net s i i = (if localField N net s i > 0 then 1
                          else if localField N net s i < 0 then -1
                          else s i) := by
  unfold update; simp

theorem reachable_valid (N : ℕ) (net : HopfieldNetwork N)
    (s0 s_final : State N) (k : ℕ)
    (hv : Valid N s0) (hr : Reachable N net s0 s_final k) :
    Valid N s_final := by
  induction hr with
  | refl s => exact hv
  | step s s' s'' i n hv_s heff hupdate hr' ih =>
    have hv_s' : Valid N s' := by subst hupdate; exact update_valid N net s i hv_s
    exact ih hv_s'

/-- Lemme clé : variation de la somme double quand seul le neurone k change -/
lemma doubleSum_diff (N : ℕ) (w : Fin N → Fin N → ℤ) (s s' : Fin N → ℤ) (k : Fin N)
    (hw_symm : ∀ i j, w i j = w j i) (hw_diag : w k k = 0)
    (hdiff : ∀ j, j ≠ k → s' j = s j) :
    (∑ i : Fin N, ∑ j : Fin N, w i j * s' i * s' j) - (∑ i : Fin N, ∑ j : Fin N, w i j * s i * s j)
    = 2 * (s' k - s k) * (∑ j : Fin N, w k j * s j) := by
  have h1 : (∑ i, ∑ j, w i j * s' i * s' j) - (∑ i, ∑ j, w i j * s i * s j)
      = ∑ i : Fin N, ∑ j : Fin N, w i j * (s' i * s' j - s i * s j) := by
    rw [← Finset.sum_sub_distrib]
    congr; funext i; rw [← Finset.sum_sub_distrib]; congr; funext j; ring
  rw [h1]
  let f : Fin N → ℤ := fun i => ∑ j : Fin N, w i j * (s' i * s' j - s i * s j)
  rw [← add_sum_erase _ _ (mem_univ k)]
  have h3 : f k = ∑ j : Fin N, w k j * (s' k * s' j - s k * s j) := rfl
  rw [h3, ← add_sum_erase (univ : Finset (Fin N)) _ (mem_univ k)]
  simp [hw_diag]
  have h5 : ∑ j in (univ : Finset (Fin N)).erase k, w k j * (s' k * s' j - s k * s j)
      = (s' k - s k) * ∑ j in (univ : Finset (Fin N)).erase k, w k j * s j := by
    calc
      _ = ∑ j in (univ : Finset (Fin N)).erase k, w k j * ((s' k - s k) * s j) := by
        apply Finset.sum_congr rfl; intro j hj
        have hj_ne : j ≠ k := fun h => hj (by subst h; exact not_mem_erase _ _)
        have hsj : s' j = s j := hdiff j hj_ne
        calc
          w k j * (s' k * s' j - s k * s j) = w k j * (s' k * s j - s k * s j) := by rw [hsj]
          _ = w k j * ((s' k - s k) * s j) := by ring
      _ = (s' k - s k) * ∑ j in (univ : Finset (Fin N)).erase k, w k j * s j := by
        rw [← Finset.mul_sum]; congr; funext j; ring
  rw [h5]
  have h6 : ∑ i in (univ : Finset (Fin N)).erase k, f i
      = (s' k - s k) * ∑ i in (univ : Finset (Fin N)).erase k, w i k * s i := by
    calc
      _ = ∑ i in (univ : Finset (Fin N)).erase k, ∑ j, w i j * (s i * (s' j - s j)) := by
        apply Finset.sum_congr rfl; intro i hi
        have hi_ne : i ≠ k := fun h => hi (by subst h; exact not_mem_erase _ _)
        have hsi : s' i = s i := hdiff i hi_ne
        calc
          ∑ j, w i j * (s' i * s' j - s i * s j) = ∑ j, w i j * (s i * s' j - s i * s j) := by rw [hsi]
          _ = ∑ j, w i j * (s i * (s' j - s j)) := by congr; funext j; ring
      _ = ∑ i in (univ : Finset (Fin N)).erase k, w i k * s i * (s' k - s k) := by
        apply Finset.sum_congr rfl; intro i hi
        have hi_ne : i ≠ k := fun h => hi (by subst h; exact not_mem_erase _ _)
        calc
          ∑ j : Fin N, w i j * (s i * (s' j - s j))
          = w i k * (s i * (s' k - s k)) + ∑ j in (univ : Finset (Fin N)).erase k, w i j * (s i * (s' j - s j)) := by
            rw [← add_sum_erase _ _ (mem_univ k)]
          _ = w i k * s i * (s' k - s k) + 0 := by
            congr
            apply Finset.sum_eq_zero; intro j hj
            have hj_ne : j ≠ k := fun h => hj (by subst h; exact not_mem_erase _ _)
            simp [hdiff j hj_ne]
          _ = w i k * s i * (s' k - s k) := by ring
      _ = (s' k - s k) * ∑ i in (univ : Finset (Fin N)).erase k, w i k * s i := by
        rw [← Finset.mul_sum]; congr; funext i; ring
  rw [h6]
  have h7 : ∑ i in (univ : Finset (Fin N)).erase k, w i k * s i
      = ∑ j in (univ : Finset (Fin N)).erase k, w k j * s j := by
    calc
      _ = ∑ x in (univ : Finset (Fin N)).erase k, w x k * s x := rfl
      _ = ∑ x in (univ : Finset (Fin N)).erase k, w k x * s x := by
        apply Finset.sum_congr rfl; intro x _; rw [hw_symm x k]
      _ = ∑ j in (univ : Finset (Fin N)).erase k, w k j * s j := rfl
  rw [h7]
  have h8 : ∑ j in (univ : Finset (Fin N)).erase k, w k j * s j = ∑ j : Fin N, w k j * s j := by
    have := add_sum_erase (univ : Finset (Fin N)) (fun j => w k j * s j) (mem_univ k)
    simp [hw_diag] at this; linarith
  rw [h8]; ring

/-- Chaque mise à jour effective diminue l'énergie d'au moins 4 -/
theorem energy_decreases (N : ℕ) (net : HopfieldNetwork N) (s : State N) (i : Fin N)
    (hv : Valid N s) (heff : isEffective N net s i) :
    energy N net (update N net s i) ≤ energy N net s - 4 := by
  let s' := update N net s i
  have hdiff : ∀ j, j ≠ i → s' j = s j := fun j hj => update_diff N net s i j hj
  have hsi_ne : s' i ≠ s i := by
    intro h_eq; apply heff; funext k
    by_cases hki : k = i <;> (subst hki; exact h_eq) <;> (exact hdiff k ‹k ≠ i›)
  have hsi : s i = 1 ∨ s i = -1 := hv i
  have hv' := update_valid N net s i hv
  have hsi' : s' i = 1 ∨ s' i = -1 := hv' i
  let h := localField N net s i
  have h_cases : (s' i = 1 ∧ h > 0) ∨ (s' i = -1 ∧ h < 0) := by
    have h_s'i : s' i = (if h > 0 then 1 else if h < 0 then -1 else s i) := by
      unfold s'; rw [update_self]
    by_cases hh : h > 0
    · have hs' : s' i = 1 := by rw [h_s'i, if_pos hh]
      have hsi_val : s i = -1 := by
        cases hsi with | inl h1 => exfalso; apply hsi_ne; simp [h1, hs'] | inr h2 => exact h2
      left; constructor; exact hs'; exact hh
    · by_cases hhneg : h < 0
      · have hs' : s' i = -1 := by rw [h_s'i, if_neg hh, if_pos hhneg]
        have hsi_val : s i = 1 := by
          cases hsi with | inl h1 => exact h1 | inr h2 => exfalso; apply hsi_ne; simp [h2, hs']
        right; constructor; exact hs'; exact hhneg
      · have h_zero : h = 0 := by omega
        have hs' : s' i = s i := by rw [h_s'i, if_neg hh, if_neg hhneg]
        exfalso; apply hsi_ne; exact hs'
  have h_ediff : energy N net s' - energy N net s = -2 * (s' i - s i) * h := by
    have h_dsum := doubleSum_diff N net.w s s' i net.symm (net.zero_diag i) hdiff
    unfold energy
    have hW : (∑ i', ∑ j, net.w i' j * s' i' * s' j) - (∑ i', ∑ j, net.w i' j * s i' * s j)
        = 2 * (s' i - s i) * (∑ j, net.w i j * s j) := h_dsum
    have hT : (∑ j : Fin N, net.θ j * s' j) - (∑ j : Fin N, net.θ j * s j) = net.θ i * (s' i - s i) := by
      calc
        _ = ∑ j, net.θ j * (s' j - s j) := by
          rw [← Finset.sum_sub_distrib]; congr; funext j; ring
        _ = net.θ i * (s' i - s i) := by
          rw [← add_sum_erase (univ : Finset (Fin N)) _ (mem_univ i)]
          have h_zero : ∑ j in (univ : Finset (Fin N)).erase i, net.θ j * (s' j - s j) = 0 := by
            apply Finset.sum_eq_zero; intro j hj
            have hj_ne : j ≠ i := fun h => hj (by subst h; exact not_mem_erase _ _)
            simp [hdiff j hj_ne]
          rw [h_zero]; ring
    calc
      energy N net s' - energy N net s
      = -((∑ i', ∑ j, net.w i' j * s' i' * s' j) - (∑ i', ∑ j, net.w i' j * s i' * s j))
        + 2 * ((∑ j, net.θ j * s' j) - ∑ j, net.θ j * s j) := by ring
      _ = -(2 * (s' i - s i) * (∑ j, net.w i j * s j)) + 2 * (net.θ i * (s' i - s i)) := by rw [hW, hT]
      _ = -2 * (s' i - s i) * ((∑ j, net.w i j * s j) - net.θ i) := by ring
      _ = -2 * (s' i - s i) * h := by unfold h localField; ring
  cases h_cases with
  | inl ⟨hs', hh⟩ =>
    have hsi_val : s i = -1 := by
      cases hsi with | inl h1 => exfalso; apply hsi_ne; simp [h1, hs'] | inr h2 => exact h2
    have h_delta : s' i - s i = 2 := by simp [hs', hsi_val]
    have h_int : h ≥ 1 := by omega
    rw [h_ediff, h_delta]; linarith
  | inr ⟨hs', hh⟩ =>
    have hsi_val : s i = 1 := by
      cases hsi with | inl h1 => exact h1 | inr h2 => exfalso; apply hsi_ne; simp [h2, hs']
    have h_delta : s' i - s i = -2 := by simp [hs', hsi_val]
    have h_int : h ≤ -1 := by omega
    rw [h_ediff, h_delta]; linarith

lemma two_mul_choose_two (N : ℕ) : 2 * Nat.choose N 2 = N * (N - 1) := by
  induction N with
  | zero => simp
  | succ N ih =>
    calc
      2 * Nat.choose (N + 1) 2
      = 2 * (Nat.choose N 1 + Nat.choose N 2) := by rw [Nat.choose_succ_succ]
      _ = 2 * (N + Nat.choose N 2) := by rw [Nat.choose_one_right]
      _ = 2 * N + 2 * Nat.choose N 2 := by ring
      _ = 2 * N + N * (N - 1) := by rw [ih]
      _ = (N + 1) * ((N + 1) - 1) := by
        cases N with
        | zero => simp
        | succ M => simp [Nat.succ_eq_add_one, Nat.mul_add, Nat.add_mul]; ring

theorem energy_upper_bound (N : ℕ) (net : HopfieldNetwork N) (s : State N) (W : ℕ)
    (hw : ∀ i j, |net.w i j| ≤ W) (hθ : ∀ i, |net.θ i| ≤ W) (hv : Valid N s) :
    energy N net s ≤ (2 * (Nat.choose N 2 * W + N * W) : ℤ) := by
  unfold energy
  let Wsum := ∑ i : Fin N, ∑ j : Fin N, net.w i j * s i * s j
  let Tsum := ∑ i : Fin N, net.θ i * s i
  have hW : -Wsum ≤ ∑ i : Fin N, ∑ j : Fin N, |net.w i j| := by
    calc
      -Wsum = ∑ i, ∑ j, -(net.w i j * s i * s j) := by
        rw [Finset.sum_neg_distrib]; congr; funext i; rw [Finset.sum_neg_distrib]
      _ ≤ ∑ i, ∑ j, |net.w i j * s i * s j| := by
        apply Finset.sum_le_sum; intro i _
        apply Finset.sum_le_sum; intro j _; exact Int.neg_le_abs _
      _ = ∑ i, ∑ j, |net.w i j| := by
        apply Finset.sum_congr rfl; intro i _
        apply Finset.sum_congr rfl; intro j _
        calc
          |net.w i j * s i * s j| = |net.w i j| * |s i * s j| := by rw [abs_mul]
          _ = |net.w i j| * (|s i| * |s j|) := by rw [abs_mul]
          _ = |net.w i j| := by
            have hsi : s i = 1 ∨ s i = -1 := hv i
            have hsj : s j = 1 ∨ s j = -1 := hv j
            rcases hsi with (rfl | rfl) <;> rcases hsj with (rfl | rfl) <;>
            simp [abs_mul, show (0 : ℤ) ≤ 1 by norm_num]
  have hT : 2 * Tsum ≤ 2 * ∑ i : Fin N, |net.θ i| := by
    gcongr
    calc
      Tsum ≤ ∑ i, |net.θ i * s i| := by
        apply Finset.sum_le_sum; intro i _; exact Int.le_abs_self _
      _ = ∑ i, |net.θ i| := by
        apply Finset.sum_congr rfl; intro i _
        calc
          |net.θ i * s i| = |net.θ i| * |s i| := by rw [abs_mul]
          _ = |net.θ i| := by
            have hsi : s i = 1 ∨ s i = -1 := hv i
            rcases hsi with (rfl | rfl) <;> simp [show (0 : ℤ) ≤ 1 by norm_num]
  have hWbound : ∑ i : Fin N, ∑ j : Fin N, |net.w i j| ≤ ((N * (N - 1)) : ℤ) * W := by
    calc
      _ ≤ ∑ i : Fin N, ∑ j in (univ : Finset (Fin N)).erase i, |net.w i j| := by
        apply Finset.sum_le_sum; intro i _
        have := add_sum_erase (univ : Finset (Fin N)) (fun j => |net.w i j|) (mem_univ i)
        simp [net.zero_diag i] at this
        linarith
      _ ≤ ∑ i : Fin N, ∑ j in (univ : Finset (Fin N)).erase i, (W : ℤ) := by
        apply Finset.sum_le_sum; intro i _
        apply Finset.sum_le_sum; intro j _; exact hw i j
      _ = ∑ i : Fin N, ((univ : Finset (Fin N)).erase i).card * (W : ℤ) := by
        congr; funext i; rw [Finset.sum_const]; simp
      _ = ∑ i : Fin N, ((N - 1 : ℕ) : ℤ) * W := by
        congr; funext i; rw [Finset.card_erase_of_mem (mem_univ i)]; simp
      _ = ((N : ℤ) * ((N - 1 : ℕ) : ℤ)) * W := by
        rw [Finset.sum_const, Fintype.card_fin]; simp; ring
      _ = ((N * (N - 1)) : ℤ) * W := by
        cases N with | zero => simp | succ n => simp [Nat.succ_eq_add_one]; ring
  have hTbound : 2 * ∑ i : Fin N, |net.θ i| ≤ 2 * ((N : ℤ) * W) := by
    gcongr
    calc
      ∑ i : Fin N, |net.θ i| ≤ ∑ i : Fin N, (W : ℤ) := by
        apply Finset.sum_le_sum; intro i _; exact hθ i
      _ = (N : ℤ) * W := by rw [Finset.sum_const, Fintype.card_fin]; simp
  calc
    energy N net s = -Wsum + 2 * Tsum := rfl
    _ ≤ ∑ i, ∑ j, |net.w i j| + 2 * ∑ i, |net.θ i| := add_le_add hW hT
    _ ≤ ((N * (N - 1)) : ℤ) * W + 2 * ((N : ℤ) * W) := add_le_add hWbound hTbound
    _ = 2 * ((Nat.choose N 2 : ℤ) * W + (N : ℤ) * W) := by
      have : ((N * (N - 1)) : ℤ) = 2 * (Nat.choose N 2 : ℤ) := by
        norm_cast; rw [two_mul_choose_two]
      rw [this]; ring

theorem energy_lower_bound (N : ℕ) (net : HopfieldNetwork N) (s : State N) (W : ℕ)
    (hw : ∀ i j, |net.w i j| ≤ W) (hθ : ∀ i, |net.θ i| ≤ W) (hv : Valid N s) :
    -(2 * (Nat.choose N 2 * W + N * W) : ℤ) ≤ energy N net s := by
  unfold energy
  let Wsum := ∑ i : Fin N, ∑ j : Fin N, net.w i j * s i * s j
  let Tsum := ∑ i : Fin N, net.θ i * s i
  have hW : -(∑ i : Fin N, ∑ j : Fin N, |net.w i j|) ≤ -Wsum := by
    have : Wsum ≤ ∑ i : Fin N, ∑ j : Fin N, |net.w i j| := by
      calc
        Wsum ≤ ∑ i, ∑ j, |net.w i j * s i * s j| := by
          apply Finset.sum_le_sum; intro i _
          apply Finset.sum_le_sum; intro j _; exact Int.le_abs_self _
        _ = ∑ i, ∑ j, |net.w i j| := by
          apply Finset.sum_congr rfl; intro i _
          apply Finset.sum_congr rfl; intro j _
          calc
            |net.w i j * s i * s j| = |net.w i j| * |s i * s j| := by rw [abs_mul]
            _ = |net.w i j| * (|s i| * |s j|) := by rw [abs_mul]
            _ = |net.w i j| := by
              have hsi : s i = 1 ∨ s i = -1 := hv i
              have hsj : s j = 1 ∨ s j = -1 := hv j
              rcases hsi with (rfl | rfl) <;> rcases hsj with (rfl | rfl) <;>
              simp [abs_mul, show (0 : ℤ) ≤ 1 by norm_num]
    linarith
  have hT : -(2 * ∑ i : Fin N, |net.θ i|) ≤ 2 * Tsum := by
    have : -Tsum ≤ ∑ i : Fin N, |net.θ i| := by
      calc
        -Tsum = ∑ i, -(net.θ i * s i) := by rw [Finset.sum_neg_distrib]
        _ ≤ ∑ i, |net.θ i * s i| := by
          apply Finset.sum_le_sum; intro i _; exact Int.neg_le_abs _
        _ = ∑ i, |net.θ i| := by
          apply Finset.sum_congr rfl; intro i _
          calc
            |net.θ i * s i| = |net.θ i| * |s i| := by rw [abs_mul]
            _ = |net.θ i| := by
              have hsi : s i = 1 ∨ s i = -1 := hv i
              rcases hsi with (rfl | rfl) <;> simp [show (0 : ℤ) ≤ 1 by norm_num]
    linarith
  have hWbound : ∑ i : Fin N, ∑ j : Fin N, |net.w i j| ≤ ((N * (N - 1)) : ℤ) * W := by
    calc
      _ ≤ ∑ i : Fin N, ∑ j in (univ : Finset (Fin N)).erase i, |net.w i j| := by
        apply Finset.sum_le_sum; intro i _
        have := add_sum_erase (univ : Finset (Fin N)) (fun j => |net.w i j|) (mem_univ i)
        simp [net.zero_diag i] at this; linarith
      _ ≤ ∑ i : Fin N, ∑ j in (univ : Finset (Fin N)).erase i, (W : ℤ) := by
        apply Finset.sum_le_sum; intro i _
        apply Finset.sum_le_sum; intro j _; exact hw i j
      _ = ∑ i : Fin N, ((univ : Finset (Fin N)).erase i).card * (W : ℤ) := by
        congr; funext i; rw [Finset.sum_const]; simp
      _ = ∑ i : Fin N, ((N - 1 : ℕ) : ℤ) * W := by
        congr; funext i; rw [Finset.card_erase_of_mem (mem_univ i)]; simp
      _ = ((N : ℤ) * ((N - 1 : ℕ) : ℤ)) * W := by
        rw [Finset.sum_const, Fintype.card_fin]; simp; ring
      _ = ((N * (N - 1)) : ℤ) * W := by
        cases N with | zero => simp | succ n => simp [Nat.succ_eq_add_one]; ring
  have hTbound : 2 * ∑ i : Fin N, |net.θ i| ≤ 2 * ((N : ℤ) * W) := by
    gcongr
    calc
      ∑ i : Fin N, |net.θ i| ≤ ∑ i : Fin N, (W : ℤ) := by
        apply Finset.sum_le_sum; intro i _; exact hθ i
      _ = (N : ℤ) * W := by rw [Finset.sum_const, Fintype.card_fin]; simp
  calc
    energy N net s = -Wsum + 2 * Tsum := rfl
    _ ≥ -(∑ i, ∑ j, |net.w i j|) + (-(2 * ∑ i, |net.θ i|)) := add_le_add hW hT
    _ ≥ -(((N * (N - 1)) : ℤ) * W) + (-(2 * ((N : ℤ) * W))) := by linarith [hWbound, hTbound]
    _ = -(2 * ((Nat.choose N 2 : ℤ) * W + (N : ℤ) * W)) := by
      have : ((N * (N - 1)) : ℤ) = 2 * (Nat.choose N 2 : ℤ) := by
        norm_cast; rw [two_mul_choose_two]
      rw [this]; ring

theorem reachable_energy_decrease (N : ℕ) (net : HopfieldNetwork N)
    (s0 s_final : State N) (k : ℕ)
    (hr : Reachable N net s0 s_final k) :
    Valid N s0 → energy N net s_final ≤ energy N net s0 - 4 * (k : ℤ) := by
  induction hr with
  | refl s => intro _; simp
  | step s s' s'' i n hv_s heff hupdate hr' ih =>
    intro _
    have hv_s' : Valid N s' := by subst hupdate; exact update_valid N net s i hv_s
    have h_decr : energy N net s' ≤ energy N net s - 4 := by
      subst hupdate; exact energy_decreases N net s i hv_s heff
    have h_ih := ih hv_s'
    calc
      energy N net s'' ≤ energy N net s' - 4 * (n : ℤ) := h_ih
      _ ≤ (energy N net s - 4) - 4 * (n : ℤ) := by linarith
      _ = energy N net s - 4 * ((n + 1) : ℤ) := by ring

theorem enonce (N : ℕ) (W : ℕ) (net : HopfieldNetwork N)
    (hw : ∀ i j, |net.w i j| ≤ W) (hθ : ∀ i, |net.θ i| ≤ W) :
    ∀ (s0 s_final : State N) (k : ℕ),
      Valid N s0 →
      Reachable N net s0 s_final k →
      k ≤ Nat.choose N 2 * W + N * W := by
  intro s0 s_final k hv hr
  let B := Nat.choose N 2 * W + N * W
  have h_decr := reachable_energy_decrease N net s0 s_final k hr hv
  have hv_final := reachable_valid N net s0 s_final k hv hr
  have h_upper := energy_upper_bound N net s0 W hw hθ hv
  have h_lower := energy_lower_bound N net s_final W hw hθ hv_final
  have h_k : (4 : ℤ) * (k : ℤ) ≤ 4 * (B : ℤ) := by linarith [h_decr, h_upper, h_lower]
  have h_k' : (k : ℤ) ≤ (B : ℤ) := by linarith
  exact Nat.cast_le.mp h_k'