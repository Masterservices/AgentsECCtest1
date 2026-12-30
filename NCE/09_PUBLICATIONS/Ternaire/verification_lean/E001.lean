import Mathlib

open Finset BigOperators

/-- Un trit (chiffre ternaire équilibré). -/
inductive Trit where
  | T    : Trit  -- valeur -1
  | zero : Trit  -- valeur  0
  | one  : Trit  -- valeur +1
  deriving DecidableEq, Fintype

instance : Inhabited Trit := ⟨Trit.zero⟩

/-- Valeur entière d'un trit. -/
def Trit.val : Trit → ℤ
  | .T    => -1
  | .zero => 0
  | .one  => 1

@[simp] lemma Trit.val_T    : Trit.val .T    = -1 := rfl
@[simp] lemma Trit.val_zero : Trit.val .zero =  0 := rfl
@[simp] lemma Trit.val_one  : Trit.val .one  =  1 := rfl

lemma Trit.val_injective : Function.Injective Trit.val := by
  intro x y h
  cases x <;> cases y <;> simp [Trit.val] at h <;> try contradiction
  all_goals rfl

lemma Trit.val_mem (d : Trit) : Trit.val d ∈ ({-1, 0, 1} : Set ℤ) := by
  cases d <;> simp [Trit.val]

/-- M_k = (3^k - 1)/2 : valeur maximale représentable avec k trits. -/
def M (k : ℕ) : ℤ := ((3 : ℤ)^k - 1) / 2

lemma two_mul_M (k : ℕ) : 2 * M k = (3 : ℤ)^k - 1 := by
  have hmod : ((3 : ℤ)^k - 1) % 2 = 0 := by
    have h : ∀ n : ℕ, ((3 : ℤ)^n : ℤ) % 2 = 1 := by
      intro n; induction n with
      | zero => norm_num
      | succ n ih => simp [pow_succ, Int.mul_emod, ih]
    omega
  rw [M, mul_comm, Int.ediv_mul_cancel (Int.dvd_of_emod_eq_zero hmod)]

lemma M_succ (k : ℕ) : M (k + 1) = M k + (3 : ℤ)^k := by
  have h1 : 2 * M (k + 1) = (3 : ℤ)^(k + 1) - 1 := two_mul_M (k + 1)
  have h2 : 2 * (M k + (3 : ℤ)^k) = (3 : ℤ)^(k + 1) - 1 := by
    have h3 : 2 * M k = (3 : ℤ)^k - 1 := two_mul_M k
    have h4 : (3 : ℤ)^(k + 1) = 3 * (3 : ℤ)^k := by simp [pow_succ]
    linarith
  linarith

/-- Valeur d'un mot de k trits : V(w) = Σ v(w_i) · 3^i. -/
def V (k : ℕ) (w : Fin k → Trit) : ℤ :=
  ∑ i : Fin k, Trit.val (w i) * (3 : ℤ)^(i : ℕ)

/-- Décomposition : init et last pour Fin (k+1) → Trit. -/
def init {k : ℕ} (w : Fin (k + 1) → Trit) : Fin k → Trit := fun i => w (Fin.castSucc i)
def last {k : ℕ} (w : Fin (k + 1) → Trit) : Trit := w (Fin.last k)

def cons {k : ℕ} (w' : Fin k → Trit) (d : Trit) : Fin (k + 1) → Trit := fun i =>
  if h : (i : ℕ) < k then w' ⟨i, h⟩ else d

lemma init_cons {k : ℕ} (w' : Fin k → Trit) (d : Trit) : init (cons w' d) = w' := by
  funext i
  simp only [init, cons]
  have hcast : (Fin.castSucc i : ℕ) = (i : ℕ) := Fin.coe_castSucc i
  have hlt : (Fin.castSucc i : ℕ) < k := by rw [hcast]; exact i.2
  simp [hlt, hcast]

lemma last_cons {k : ℕ} (w' : Fin k → Trit) (d : Trit) : last (cons w' d) = d := by
  simp only [last, cons]
  have hnot_lt : ¬((Fin.last k : ℕ) < k) := by simp [Fin.last_val]
  simp [hnot_lt]

lemma V_succ (k : ℕ) (w : Fin (k + 1) → Trit) :
    V (k + 1) w = V k (init w) + Trit.val (last w) * (3 : ℤ)^k := by
  simp only [V]
  rw [Fin.sum_univ_succ]
  have h1 : Trit.val (w (Fin.last k)) * (3 : ℤ) ^ (Fin.last k : ℕ) = Trit.val (last w) * (3 : ℤ) ^ k := by
    simp [last, Fin.last_val]
  have h2 : ∑ (i : Fin k), Trit.val (w (Fin.castSucc i)) * (3 : ℤ) ^ (Fin.castSucc i : ℕ) = V k (init w) := by
    simp only [V, init]
    apply Finset.sum_congr rfl
    intro i _
    congr 1
    exact Fin.coe_castSucc i
  rw [h1, h2]
  ring

/-- V(w) ∈ [-M_k, M_k]. -/
lemma V_mem_Icc (k : ℕ) (w : Fin k → Trit) : V k w ∈ Set.Icc (-M k) (M k) := by
  induction k with
  | zero =>
    have h : V 0 w = 0 := by
      unfold V
      simp
    simp [h, M]
  | succ k ih =>
    rw [V_succ]
    have hinit := ih (init w)
    rw [M_succ]
    have h3 : (0 : ℤ) ≤ (3 : ℤ)^k := by positivity
    have hval : Trit.val (last w) = -1 ∨ Trit.val (last w) = 0 ∨ Trit.val (last w) = 1 := by
      cases last w
      · exact Or.inl rfl
      · exact Or.inr (Or.inl rfl)
      · exact Or.inr (Or.inr rfl)
    rcases hval with (hval | hval | hval)
    · rw [hval]; constructor <;> linarith
    · rw [hval]; constructor <;> linarith
    · rw [hval]; constructor <;> linarith

/-- V est injective. -/
lemma V_injective (k : ℕ) : Function.Injective (V k) := by
  induction k with
  | zero =>
    intro a b _
    funext i
    exact i.elim0
  | succ k ih =>
    intro a b h
    have ha : V (k + 1) a = V k (init a) + Trit.val (last a) * (3 : ℤ)^k := V_succ k a
    have hb : V (k + 1) b = V k (init b) + Trit.val (last b) * (3 : ℤ)^k := V_succ k b
    rw [ha, hb] at h
    let d := Trit.val (last b) - Trit.val (last a)
    have hdiff : V k (init a) - V k (init b) = d * (3 : ℤ)^k := by dsimp [d]; linarith
    have ha_mem := V_mem_Icc k (init a)
    have hb_mem := V_mem_Icc k (init b)
    have hbound : V k (init a) - V k (init b) ∈ Set.Icc (-(2 * M k)) (2 * M k) := by
      constructor <;> linarith [ha_mem.1, ha_mem.2, hb_mem.1, hb_mem.2]
    have htwoM : 2 * M k = (3 : ℤ)^k - 1 := two_mul_M k
    rw [htwoM] at hbound
    rw [hdiff] at hbound
    have hd_val : d ∈ ({-2, -1, 0, 1, 2} : Set ℤ) := by
      dsimp only [d]
      have ha_val := Trit.val_mem (last a)
      have hb_val := Trit.val_mem (last b)
      rcases ha_val with (ha | ha | ha) <;> rcases hb_val with (hb | hb | hb) <;>
        simp only [ha, hb, Set.mem_insert_iff, Set.mem_singleton_iff] <;> norm_num
    have hd_val' : d = -2 ∨ d = -1 ∨ d = 0 ∨ d = 1 ∨ d = 2 := by
      simpa [Set.mem_insert_iff, Set.mem_singleton_iff] using hd_val
    have hd_zero : d = 0 := by
      rcases hd_val' with (hd2 | hd1 | hd0 | hd1' | hd2')
      · rw [hd2] at hbound
        simp only [Set.mem_Icc] at hbound
        have : (0 : ℤ) < (3 : ℤ)^k := by positivity
        omega
      · rw [hd1] at hbound
        simp only [Set.mem_Icc] at hbound
        omega
      · exact hd0
      · rw [hd1'] at hbound
        simp only [Set.mem_Icc] at hbound
        omega
      · rw [hd2'] at hbound
        simp only [Set.mem_Icc] at hbound
        have : (0 : ℤ) < (3 : ℤ)^k := by positivity
        omega
    have hlast_eq : Trit.val (last a) = Trit.val (last b) := by
      dsimp [d] at hd_zero
      linarith
    have hlast : last a = last b := Trit.val_injective hlast_eq
    have hV_eq : V k (init a) = V k (init b) := by
      have : Trit.val (last a) * (3 : ℤ)^k = Trit.val (last b) * (3 : ℤ)^k := by rw [hlast_eq]
      linarith
    have hinit : init a = init b := ih hV_eq
    funext i
    by_cases hi : (i : ℕ) < k
    · have hji : Fin.castSucc ⟨i.val, hi⟩ = i := by apply Fin.ext; simp
      rw [← hji]
      have := congrFun hinit ⟨i.val, hi⟩
      simpa [init] using this
    · have hi_last : i = Fin.last k := by
        apply Fin.ext
        have h1 : (i : ℕ) < k + 1 := i.2
        have h2 : ¬((i : ℕ) < k) := hi
        omega
      rw [hi_last]
      simp only [last] at hlast
      exact hlast

/-- V est surjective sur [-M_k, M_k]. -/
lemma V_surjective (k : ℕ) :
    Set.SurjOn (V k) Set.univ (Set.Icc (-M k) (M k)) := by
  induction k with
  | zero =>
    intro n hn
    have hn0 : n = 0 := by
      simp only [M, Set.mem_Icc] at hn
      norm_num at hn
      linarith
    let w : Fin 0 → Trit := fun i => i.elim0
    use w
    constructor
    · exact Set.mem_univ _
    · have h : V 0 w = 0 := by
        unfold V
        simp
      rw [h, hn0]
  | succ k ih =>
    intro n hn
    have hn' : n ∈ Set.Icc (-(M k + (3 : ℤ)^k)) (M k + (3 : ℤ)^k) := by
      simpa [M_succ] using hn
    by_cases h1 : n > M k
    · let m : ℤ := n - (3 : ℤ)^k
      have hm : m ∈ Set.Icc (-M k) (M k) := by
        constructor
        · have h_lower : M k + 1 ≤ n := by omega
          have hM : 2 * M k = (3 : ℤ)^k - 1 := two_mul_M k
          linarith
        · linarith [hn'.2]
      have hih := @ih m hm
      rcases hih with ⟨w', _, hw'⟩
      use cons w' Trit.one
      constructor
      · exact Set.mem_univ _
      · rw [V_succ, init_cons, last_cons, hw']
        dsimp [m]
        simp [Trit.val_one]
        ring
    · by_cases h2 : n < -M k
      · let m : ℤ := n + (3 : ℤ)^k
        have hm : m ∈ Set.Icc (-M k) (M k) := by
          constructor
          · linarith [hn'.1]
          · have h_upper : n ≤ -M k - 1 := by omega
            have hM : 2 * M k = (3 : ℤ)^k - 1 := two_mul_M k
            linarith
        have hih := @ih m hm
        rcases hih with ⟨w', _, hw'⟩
        use cons w' Trit.T
        constructor
        · exact Set.mem_univ _
        · rw [V_succ, init_cons, last_cons, hw']
          dsimp [m]
          simp [Trit.val_T]
          ring
      · have h_lower : -M k ≤ n := le_of_not_gt h2
        have h_upper : n ≤ M k := le_of_not_gt h1
        have hih := @ih n ⟨h_lower, h_upper⟩
        rcases hih with ⟨w', _, hw'⟩
        use cons w' Trit.zero
        constructor
        · exact Set.mem_univ _
        · rw [V_succ, init_cons, last_cons, hw']
          simp [Trit.val_zero]
          ring

/-- Théorème principal : V est une bijection de T^k vers [-M_k, M_k]. -/
theorem enonce (k : ℕ) (_hk : k ≥ 1) :
    Set.BijOn (V k) Set.univ (Set.Icc (-M k) (M k)) := by
  refine ⟨?_, ?_, ?_⟩
  · intro x _; exact V_mem_Icc k x
  · intro x _ y _ h; exact V_injective k h
  · exact V_surjective k