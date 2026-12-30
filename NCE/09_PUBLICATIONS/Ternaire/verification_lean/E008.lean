import Mathlib

/-- Fonction de transfert de la retenue pour l'additionneur ternaire équilibré.
    Pour u = aᵢ + bᵢ ∈ {-2,-1,0,1,2} et c ∈ {-1,0,1}, retourne la nouvelle retenue c'.
    Table du livre §2.2. -/
def f_carry (u : ℤ) (c : ℤ) : ℤ :=
  if u = -2 then
    if c = -1 then -1 else if c = 0 then -1 else 0
  else if u = -1 then
    if c = -1 then -1 else 0
  else if u = 0 then
    0
  else if u = 1 then
    if c = 1 then 1 else 0
  else if u = 2 then
    if c = -1 then 0 else 1
  else 0

/-- Valeur d'un nombre en base 3 équilibrée, little-endian :
    numVal [d₀, d₁, …, dₙ₋₁] = d₀ + 3·d₁ + … + 3ⁿ⁻¹·dₙ₋₁ -/
def numVal : List ℤ → ℤ
| [] => 0
| a :: as => a + 3 * numVal as

/-- Additionneur ternaire équilibré.
    `adder A B c₀` retourne `(D, cₙ)` où D = [d₀,…,dₙ₋₁] et cₙ est la retenue sortante,
    définis par l'identité locale aᵢ + bᵢ + cᵢ = 3·cᵢ₊₁ + dᵢ. -/
def adder : List ℤ → List ℤ → ℤ → List ℤ × ℤ
| [], [], c => ([], c)
| a :: as, b :: bs, c =>
    let u := a + b
    let c' := f_carry u c
    let d := u + c - 3 * c'
    let result := adder as bs c'
    (d :: result.1, result.2)
| _, _, c => ([], c)

/-- Lemme général avec retenue entrante c quelconque :
    numVal A + numVal B + c = numVal D + cₙ · 3ⁿ
    Le télescopage donne -c₀ + 3ⁿ·cₙ, et avec c₀ = 0 on obtient l'énoncé du livre. -/
theorem adder_general (A B : List ℤ) (c : ℤ) (hLen : A.length = B.length) :
    numVal A + numVal B + c = numVal (adder A B c).1 + (adder A B c).2 * (3 ^ A.length : ℤ) := by
  revert hLen B c
  induction A with
  | nil =>
      intro B c hLen
      cases B with
      | nil => simp [adder, numVal]
      | cons b bs =>
          exfalso
          simp at hLen
          omega
  | cons a as ih =>
      intro B c hLen
      cases B with
      | nil =>
          exfalso
          simp at hLen
          omega
      | cons b bs =>
          simp only [List.length_cons] at hLen
          have hlen' : as.length = bs.length := by omega
          specialize ih bs (f_carry (a + b) c) hlen'
          simp only [List.length_cons, adder, numVal] at ih ⊢
          have hpow : (3 : ℤ) * 3 ^ as.length = 3 ^ (as.length + 1) := by
            rw [pow_succ]
            ring
          calc
            a + 3 * numVal as + (b + 3 * numVal bs) + c
                = (a + b + c) + 3 * (numVal as + numVal bs) := by ring
            _ = (a + b + c - 3 * f_carry (a + b) c)
                + 3 * (numVal as + numVal bs + f_carry (a + b) c) := by ring
            _ = (a + b + c - 3 * f_carry (a + b) c)
                + 3 * (numVal (adder as bs (f_carry (a + b) c)).1
                    + (adder as bs (f_carry (a + b) c)).2 * 3 ^ as.length) := by
              rw [ih]
            _ = (a + b + c - 3 * f_carry (a + b) c)
                + 3 * numVal (adder as bs (f_carry (a + b) c)).1
                + (adder as bs (f_carry (a + b) c)).2 * (3 * 3 ^ as.length) := by ring
            _ = (a + b + c - 3 * f_carry (a + b) c)
                + 3 * numVal (adder as bs (f_carry (a + b) c)).1
                + (adder as bs (f_carry (a + b) c)).2 * 3 ^ (as.length + 1) := by
              rw [hpow]

/-- Lemme 2.2 du livre (correction de l'additionneur) :
    A + B = v(D) + 3ⁿ · cₙ, avec c₀ = 0. -/
theorem enonce (A B : List ℤ) (hLen : A.length = B.length) :
    numVal A + numVal B = numVal (adder A B 0).1 + (adder A B 0).2 * (3 ^ A.length : ℤ) := by
  simpa using adder_general A B 0 hLen