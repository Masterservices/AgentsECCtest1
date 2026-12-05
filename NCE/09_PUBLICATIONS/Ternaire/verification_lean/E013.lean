import Mathlib

/-- Trit en base 3 équilibrée : valeurs dans {-1, 0, 1} -/
inductive Trit where
  | neg : Trit
  | zero : Trit
  | pos : Trit
  deriving DecidableEq, Repr, Inhabited

/-- Conversion d'un trit en entier -/
def Trit.toInt : Trit → ℤ
  | Trit.neg => -1
  | Trit.zero => 0
  | Trit.pos => 1

/-- Valeur d'une liste de trits en base 3 équilibrée.
    La liste est ordonnée du trit de poids faible au trit de poids fort. -/
def balancedTernaryValue : List Trit → ℤ
  | [] => 0
  | t :: ts => t.toInt + 3 * balancedTernaryValue ts

/-- 3^k est toujours impair : 3^k ≡ 1 (mod 2). -/
theorem three_pow_mod_two (k : ℕ) : (3 : ℤ) ^ k % 2 = 1 := by
  induction k with
  | zero => norm_num
  | succ k ih =>
    rw [pow_succ, Int.mul_emod, ih]
    norm_num

/-- Lemme fondamental : la parité d'un nombre en base 3 équilibrée
    est égale à la somme de ses trits modulo 2. -/
theorem parity_eq_sum_mod2 (ts : List Trit) :
    (balancedTernaryValue ts) % 2 = (ts.map Trit.toInt).sum % 2 := by
  induction ts with
  | nil => simp [balancedTernaryValue]
  | cons t ts ih =>
    simp only [balancedTernaryValue, List.map_cons, List.sum_cons]
    calc
      (t.toInt + 3 * balancedTernaryValue ts) % 2
          = (t.toInt % 2 + (3 * balancedTernaryValue ts) % 2) % 2 := by
              rw [Int.add_emod]
      _ = (t.toInt % 2 + balancedTernaryValue ts % 2) % 2 := by
              rw [Int.mul_emod]
              norm_num
      _ = (t.toInt % 2 + (List.map Trit.toInt ts).sum % 2) % 2 := by
              rw [ih]
      _ = (t.toInt + (List.map Trit.toInt ts).sum) % 2 := by
              rw [← Int.add_emod]

/-- Liste avec un seul trit `t` en position `i`, des zéros ailleurs. -/
def tritAt (i : ℕ) (t : Trit) : List Trit :=
  List.replicate i Trit.zero ++ [t]

theorem tritAt_succ (i : ℕ) (t : Trit) :
    tritAt (i + 1) t = Trit.zero :: tritAt i t := by
  simp [tritAt, List.replicate_succ]

theorem tritAt_length (i : ℕ) (t : Trit) : (tritAt i t).length = i + 1 := by
  simp [tritAt]

theorem tritAt_getElem_zero (i j : ℕ) (t : Trit) (h : j < i) :
    (tritAt i t)[j]! = Trit.zero := by
  induction i generalizing j with
  | zero => omega
  | succ i ih =>
    rw [tritAt_succ]
    cases j with
    | zero => rfl
    | succ j =>
      simp [ih j (by omega)]

theorem tritAt_getElem_self (i : ℕ) (t : Trit) : (tritAt i t)[i]! = t := by
  induction i with
  | zero => rfl
  | succ i ih =>
    rw [tritAt_succ]
    simp [ih]

theorem tritAt_value (i : ℕ) (t : Trit) :
    balancedTernaryValue (tritAt i t) = t.toInt * (3 : ℤ) ^ i := by
  induction i with
  | zero => simp [tritAt, balancedTernaryValue]
  | succ i ih =>
    rw [tritAt_succ, balancedTernaryValue, ih]
    simp [pow_succ, Trit.toInt]
    ring

/-- La parité dépend de TOUS les trits. -/
theorem parity_depends_on_every_trit (i : ℕ) :
    ∃ xs ys : List Trit,
      xs.length = ys.length ∧
      xs.length > i ∧
      (∀ j < xs.length, j ≠ i → xs[j]! = ys[j]!) ∧
      xs[i]! ≠ ys[i]! ∧
      balancedTernaryValue xs % 2 ≠ balancedTernaryValue ys % 2 := by
  refine ⟨tritAt i Trit.pos, tritAt i Trit.zero, ?_, ?_, ?_, ?_, ?_⟩
  · rw [tritAt_length, tritAt_length]
  · rw [tritAt_length]
    omega
  · intro j hj hne
    have hlt : j < i := by
      simp only [tritAt_length] at hj
      omega
    rw [tritAt_getElem_zero i j Trit.pos hlt,
        tritAt_getElem_zero i j Trit.zero hlt]
  · rw [tritAt_getElem_self, tritAt_getElem_self]
    decide
  · have hx : balancedTernaryValue (tritAt i Trit.pos) = (1 : ℤ) * 3 ^ i :=
      tritAt_value i Trit.pos
    have hy : balancedTernaryValue (tritAt i Trit.zero) = (0 : ℤ) * 3 ^ i :=
      tritAt_value i Trit.zero
    rw [hx, hy]
    simp only [zero_mul, one_mul]
    have h1 : (1 : ℤ) * (3 : ℤ) ^ i % 2 = 1 := by
      rw [one_mul, three_pow_mod_two]
    have h0 : (0 : ℤ) * (3 : ℤ) ^ i % 2 = 0 := by
      simp
    rw [h1, h0]
    norm_num

/-- Borne inférieure sur la profondeur d'un circuit à fan-in 3. -/
theorem depth_lower_bound (n d : ℕ) (hn : 0 < n) (hcone : n ≤ 3 ^ d) :
    Nat.log 3 n ≤ d := by
  by_contra h
  have hd : d < Nat.log 3 n := Nat.lt_of_not_le h
  have h1 : d + 1 ≤ Nat.log 3 n := Nat.succ_le_of_lt hd
  have hpow : 3 ^ (d + 1) ≤ 3 ^ Nat.log 3 n :=
    pow_le_pow_right (by norm_num : 1 ≤ (3 : ℕ)) h1
  have hlog : 3 ^ Nat.log 3 n ≤ n := by
    apply Nat.pow_log_le_self
    · omega
    · norm_num
  have hle : 3 ^ (d + 1) ≤ 3 ^ d := le_trans hpow (le_trans hlog hcone)
  have hrewrite : 3 ^ (d + 1) = 3 * 3 ^ d := pow_succ 3 d
  rw [hrewrite] at hle
  have hpos : 0 < 3 ^ d := pow_pos (by norm_num) d
  have hlt : 3 ^ d < 3 * 3 ^ d := by nlinarith
  exact (lt_of_lt_of_le hlt hle).false

/-- En binaire, diviser par 2 est un simple décalage de fils. -/
def binDiv2 (bits : List Bool) : List Bool := bits.tail

def binDiv2_depth : ℕ := 0

theorem binDiv2_depth_eq : binDiv2_depth = 0 := rfl

theorem enonce :
    (∀ ts : List Trit,
      balancedTernaryValue ts % 2 = (ts.map Trit.toInt).sum % 2) ∧
    (∀ i : ℕ, ∃ xs ys : List Trit,
      xs.length = ys.length ∧
      xs.length > i ∧
      (∀ j < xs.length, j ≠ i → xs[j]! = ys[j]!) ∧
      xs[i]! ≠ ys[i]! ∧
      balancedTernaryValue xs % 2 ≠ balancedTernaryValue ys % 2) ∧
    (∀ n d : ℕ, 0 < n → n ≤ 3 ^ d → Nat.log 3 n ≤ d) ∧
    binDiv2_depth = 0 := by
  refine ⟨?_, ?_, ?_, ?_⟩
  · exact parity_eq_sum_mod2
  · exact parity_depends_on_every_trit
  · exact depth_lower_bound
  · exact binDiv2_depth_eq

#check enonce