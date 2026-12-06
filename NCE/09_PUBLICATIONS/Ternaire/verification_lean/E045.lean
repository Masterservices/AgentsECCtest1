import Mathlib

/-!
# Bits et Trits — Chapitre 6 : la multiplication ternaire équilibrée

Formalisation de :
1. La propriété remarquable : un produit de deux trits ne génère jamais de retenue
   (max |a×b| = 1, donc le résultat reste dans {-1,0,+1}).
2. Le décompte de portes du multiplieur n trits : P_MUL(n) = 15n² − 14n.
3. La loi expérimentale INV-02 : P_add(d) = 5d − 3 (ternaire et binaire).
-/

/-- Trits en ternaire équilibré : -1, 0, +1. -/
inductive Trit where
  | neg : Trit
  | zer : Trit
  | pos : Trit
deriving DecidableEq, Repr

/-- Interprétation entière d'un trit. -/
def Trit.toInt : Trit → Int
  | .neg => -1
  | .zer => 0
  | .pos => 1

/-- Produit partiel de deux trits (valeur entière, hors retenue). -/
def tritMul (a b : Trit) : Int := a.toInt * b.toInt

/-! ## Propriété remarquable : jamais de retenue -/

/-- Le produit de deux trits reste dans {-1, 0, +1}. -/
theorem trit_mul_no_carry (a b : Trit) :
    tritMul a b = -1 ∨ tritMul a b = 0 ∨ tritMul a b = 1 := by
  cases a <;> cases b <;> simp [tritMul, Trit.toInt]

/-- Forme absolue : toute valeur absolue de produit partiel est ≤ 1. -/
theorem abs_tritMul_le_one (a b : Trit) : |tritMul a b| ≤ 1 := by
  cases a <;> cases b <;> simp [tritMul, Trit.toInt]

/-- Le maximum de |a×b| sur tous les trits vaut exactement 1. -/
theorem max_abs_trit_mul :
    (∃ a b : Trit, |tritMul a b| = 1) ∧
    (∀ a b : Trit, |tritMul a b| ≤ 1) := by
  constructor
  · exact ⟨Trit.pos, Trit.pos, by simp [tritMul, Trit.toInt]⟩
  · exact abs_tritMul_le_one

/-! ## Modèle de coût et décompte de portes

Le livre suppose :
- 1 porte ternaire par produit partiel de trits ;
- un additionneur à retenue propagée (RCA) sur `len` trits coûte `7 × len` portes.
-/

/-- Coût d'un unique produit de trits (porte MUL ternaire). -/
def gateMul : ℕ := 1

/-- Étape 1 : n² produits partiels. -/
def P_PP (n : ℕ) : ℕ := n ^ 2 * gateMul

/-- Coût d'un RCA ternaire sur `len` trits (7 portes par trit). -/
def gateRCA (len : ℕ) : ℕ := len * 7

/-- Étape 2 : (n−1) additions successives de nombres sur 2n trits. -/
def P_SUM (n : ℕ) : ℕ := (n - 1) * gateRCA (2 * n)

/-- Nombre total de portes ternaires du multiplieur. -/
def P_MUL (n : ℕ) : ℕ := P_PP n + P_SUM n

lemma P_PP_eq (n : ℕ) : P_PP n = n ^ 2 := by
  simp [P_PP, gateMul]

lemma P_SUM_eq (n : ℕ) : P_SUM n = 14 * n * (n - 1) := by
  cases n with
  | zero => rfl
  | succ k =>
    have hk : k + 1 - 1 = k := Nat.add_sub_cancel k 1
    simp [P_SUM, gateRCA, hk]
    ring

lemma P_MUL_closed (n : ℕ) : P_MUL n = n ^ 2 + 14 * n * (n - 1) := by
  simp [P_MUL, P_PP_eq, P_SUM_eq]

/-- **Énoncé principal** : P_MUL(n) = 15n² − 14n. -/
theorem enonce : ∀ n : ℕ, P_MUL n = 15 * n ^ 2 - 14 * n := by
  intro n
  cases n with
  | zero =>
    simp [P_MUL, P_PP, P_SUM, gateMul, gateRCA]
  | succ k =>
    have hk : k + 1 - 1 = k := Nat.add_sub_cancel k 1
    have hL : P_MUL (k + 1) = (k + 1) ^ 2 + 14 * (k + 1) * k := by
      simp [P_MUL, P_PP, P_SUM, gateMul, gateRCA, hk]
      ring
    rw [hL]
    have hge : 14 * (k + 1) ≤ 15 * (k + 1) ^ 2 := by
      have h2 : 14 ≤ 15 * (k + 1) := by omega
      have h3 : 14 * (k + 1) ≤ 15 * (k + 1) * (k + 1) :=
        Nat.mul_le_mul_right (k + 1) h2
      simpa [pow_two] using h3
    rw [eq_comm, Nat.sub_eq_iff_eq_add hge]
    ring

/-- Exemple numérique du livre : multiplieur 4 trits → 184 portes. -/
example : P_MUL 4 = 184 := by decide

example : 15 * 4 ^ 2 - 14 * 4 = 184 := by decide

/-! ## Loi d'addition (INV-02)

Les mesures du livre suivent P_add(d) = 5d − 3 pour les deux familles.
-/

/-- Loi des additionneurs (ternaire et binaire) : 5×(nb de chiffres) − 3. -/
def P_add (d : ℕ) : ℕ := 5 * d - 3

/-- Table ternaire : (m trits, portes natives). -/
theorem table_tern :
    [(2, 7), (3, 12), (4, 17), (6, 27), (8, 37), (12, 57), (16, 77)].all
      (fun p => P_add p.1 = p.2) := by
  simp [P_add]
  decide

/-- Table binaire : (n bits, portes binaires). -/
theorem table_bin :
    [(4, 17), (5, 22), (7, 32), (10, 47), (13, 62), (20, 97), (26, 127)].all
      (fun p => P_add p.1 = p.2) := by
  simp [P_add]
  decide