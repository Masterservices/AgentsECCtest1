import Mathlib

open BigOperators

noncomputable section

/-- Terme de la somme d'information mutuelle : p * log₂(p / (p₁ * p₂)), avec convention 0 log 0 = 0 -/
def miTerm (p p₁ p₂ : ℝ) : ℝ :=
  if p = 0 then 0 else p * Real.logb 2 (p / (p₁ * p₂))

/-- Terme de la somme d'information mutuelle conditionnelle -/
def cmiTerm (p_xyz p_z p_xz p_yz : ℝ) : ℝ :=
  if p_xyz = 0 then 0 else p_xyz * Real.logb 2 (p_xyz * p_z / (p_xz * p_yz))

/-- Distribution jointe P(X,Y,Z) du paradoxe de Simpson informationnel : 
    Z ∈ {0,1} équiprobable ; conditionnellement à Z=0, X et Y sont iid Bernoulli(1/2) ;
    conditionnellement à Z=1, Y = 1 - X avec X ~ Bernoulli(1/2). -/
def pXYZ : Bool → Bool → Bool → ℝ
  | false, false, false => 1/8
  | false, true,  false => 1/8
  | true,  false, false => 1/8
  | true,  true,  false => 1/8
  | false, false, true  => 0
  | false, true,  true  => 1/4
  | true,  false, true  => 1/4
  | true,  true,  true  => 0

/-- Marginales -/
def pXY (x y : Bool) : ℝ := ∑ z : Bool, pXYZ x y z
def pXZ (x z : Bool) : ℝ := ∑ y : Bool, pXYZ x y z
def pYZ (y z : Bool) : ℝ := ∑ x : Bool, pXYZ x y z
def pX  (x : Bool) : ℝ := ∑ y : Bool, pXY x y
def pY  (y : Bool) : ℝ := ∑ x : Bool, pXY x y
def pZ  (z : Bool) : ℝ := ∑ x : Bool, pXZ x z

/-- Information mutuelle I(X;Y) -/
def IXY : ℝ := ∑ x : Bool, ∑ y : Bool, miTerm (pXY x y) (pX x) (pY y)

/-- Information mutuelle conditionnelle I(X;Y|Z) -/
def IXYgZ : ℝ := ∑ x : Bool, ∑ y : Bool, ∑ z : Bool,
  cmiTerm (pXYZ x y z) (pZ z) (pXZ x z) (pYZ y z)

-- Lemme pour développer une somme sur Bool
private lemma sum_bool {α : Type*} [AddCommMonoid α] (f : Bool → α) :
    ∑ b : Bool, f b = f false + f true := by
  have h : (Finset.univ : Finset Bool) = {false, true} := by
    ext b; cases b <;> simp
  rw [h]
  rw [Finset.sum_insert (by simp : false ∉ ({true} : Finset Bool))]
  rw [Finset.sum_singleton]

-- Lemmes sur le logarithme en base 2
private lemma log2_ne_zero : Real.log 2 ≠ 0 :=
  ne_of_gt (Real.log_pos (by norm_num))

private lemma logb2_one : Real.logb 2 (1 : ℝ) = 0 := by
  simp [Real.logb]

private lemma logb2_two : Real.logb 2 (2 : ℝ) = 1 := by
  rw [Real.logb, div_self log2_ne_zero]

private lemma logb2_half : Real.logb 2 (1/2 : ℝ) = -1 := by
  rw [Real.logb]
  have h : Real.log (1/2 : ℝ) = -Real.log 2 := by
    rw [show (1/2 : ℝ) = (2 : ℝ)⁻¹ by norm_num, Real.log_inv]
  rw [h]
  field_simp [ne_of_gt (Real.log_pos (by norm_num : 1 < (2:ℝ)))]

private lemma logb2_div (x y : ℝ) (hx : x > 0) (hy : y > 0) :
    Real.logb 2 (x / y) = Real.logb 2 x - Real.logb 2 y := by
  simp only [Real.logb, Real.log_div (ne_of_gt hx) (ne_of_gt hy)]
  rw [sub_div]

-- Évaluation des termes miTerm
private lemma miTerm_eighth : miTerm (1/8 : ℝ) (1/2) (1/2) = -1/8 := by
  dsimp [miTerm]
  have h : (1/8 : ℝ) / (1/2 * 1/2) = 1/2 := by norm_num
  rw [h]
  simp [show (1/8 : ℝ) ≠ 0 by norm_num]
  rw [logb2_half]
  norm_num

private lemma miTerm_three_eighths :
    miTerm (3/8 : ℝ) (1/2) (1/2) = 3/8 * (Real.logb 2 3 - 1) := by
  dsimp [miTerm]
  have h : (3/8 : ℝ) / (1/2 * 1/2) = 3/2 := by norm_num
  rw [h]
  simp [show (3/8 : ℝ) ≠ 0 by norm_num]
  have h3 : Real.logb 2 (3/2 : ℝ) = Real.logb 2 3 - Real.logb 2 2 := by
    rw [logb2_div 3 2 (by norm_num) (by norm_num)]
  rw [h3, logb2_two]
  ring

-- Évaluation des termes cmiTerm
private lemma cmiTerm_zero (pz pxz pyz : ℝ) : cmiTerm 0 pz pxz pyz = 0 := by
  unfold cmiTerm; simp

private lemma cmiTerm_eighth : cmiTerm (1/8 : ℝ) (1/2) (1/4) (1/4) = 0 := by
  dsimp [cmiTerm]
  have h : (1/8 : ℝ) * (1/2) / (1/4 * 1/4) = 1 := by norm_num
  rw [h]
  simp [show (1/8 : ℝ) ≠ 0 by norm_num]
  rw [logb2_one]
  norm_num

private lemma cmiTerm_quarter : cmiTerm (1/4 : ℝ) (1/2) (1/4) (1/4) = 1/4 := by
  dsimp [cmiTerm]
  have h : (1/4 : ℝ) * (1/2) / (1/4 * 1/4) = 2 := by norm_num
  rw [h]
  simp [show (1/4 : ℝ) ≠ 0 by norm_num]
  rw [logb2_two]
  norm_num

-- Valeurs des marginales
private lemma pXY_vals :
    pXY false false = 1/8 ∧ pXY false true = 3/8 ∧
    pXY true false = 3/8 ∧ pXY true true = 1/8 := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;>
  (dsimp [pXY, pXYZ]; rw [sum_bool]; norm_num)

private lemma pXZ_vals :
    pXZ false false = 1/4 ∧ pXZ false true = 1/4 ∧
    pXZ true false = 1/4 ∧ pXZ true true = 1/4 := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;>
  (dsimp [pXZ, pXYZ]; rw [sum_bool]; norm_num)

private lemma pYZ_vals :
    pYZ false false = 1/4 ∧ pYZ false true = 1/4 ∧
    pYZ true false = 1/4 ∧ pYZ true true = 1/4 := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;>
  (dsimp [pYZ, pXYZ]; rw [sum_bool]; norm_num)

private lemma pX_vals : pX false = 1/2 ∧ pX true = 1/2 := by
  refine ⟨?_, ?_⟩ <;>
  (dsimp [pX, pXY, pXYZ]; rw [sum_bool, sum_bool]; norm_num)

private lemma pY_vals : pY false = 1/2 ∧ pY true = 1/2 := by
  refine ⟨?_, ?_⟩ <;>
  (dsimp [pY, pXY, pXYZ]; rw [sum_bool, sum_bool]; norm_num)

private lemma pZ_vals : pZ false = 1/2 ∧ pZ true = 1/2 := by
  refine ⟨?_, ?_⟩ <;>
  (dsimp [pZ, pXZ, pXYZ]; rw [sum_bool, sum_bool]; norm_num)

-- Calcul de I(X;Y)
private lemma IXY_val : IXY = 3/4 * Real.logb 2 3 - 1 := by
  dsimp [IXY]
  simp only [sum_bool]
  rw [pXY_vals.1, pXY_vals.2.1, pXY_vals.2.2.1, pXY_vals.2.2.2]
  rw [pX_vals.1, pX_vals.2]
  rw [pY_vals.1, pY_vals.2]
  rw [miTerm_eighth, miTerm_three_eighths]
  ring

-- Calcul de I(X;Y|Z)
private lemma IXYgZ_val : IXYgZ = 1/2 := by
  dsimp [IXYgZ]
  simp only [sum_bool]
  rw [show pXYZ false false false = 1/8 by rfl,
      show pXYZ false false true  = 0   by rfl,
      show pXYZ false true  false = 1/8 by rfl,
      show pXYZ false true  true  = 1/4 by rfl,
      show pXYZ true  false false = 1/8 by rfl,
      show pXYZ true  false true  = 1/4 by rfl,
      show pXYZ true  true  false = 1/8 by rfl,
      show pXYZ true  true  true  = 0   by rfl]
  rw [pZ_vals.1, pZ_vals.2]
  rw [pXZ_vals.1, pXZ_vals.2.1, pXZ_vals.2.2.1, pXZ_vals.2.2.2]
  rw [pYZ_vals.1, pYZ_vals.2.1, pYZ_vals.2.2.1, pYZ_vals.2.2.2]
  have h1 : cmiTerm (1/8 : ℝ) (1/2) (1/4) (1/4) = 0 := cmiTerm_eighth
  have h2 : cmiTerm (1/4 : ℝ) (1/2) (1/4) (1/4) = 1/4 := cmiTerm_quarter
  rw [cmiTerm_zero]
  rw [h1]
  rw [h2]
  norm_num

-- log₂(3) < 2 (car 3 < 4 = 2²)
private lemma logb2_3_lt_2 : Real.logb 2 3 < 2 := by
  have h : Real.logb 2 3 < Real.logb 2 4 := by
    apply Real.logb_lt_logb (by norm_num) (by norm_num) (by norm_num)
  have h4 : Real.logb 2 4 = 2 := by
    rw [Real.logb]
    have : Real.log 4 = 2 * Real.log 2 := by
      rw [show (4:ℝ) = 2^2 by norm_num, Real.log_pow]
      ring
    rw [this]
    field_simp [ne_of_gt (Real.log_pos (by norm_num : 1 < (2:ℝ)))]
  rw [h4] at h
  exact h

/-- Théorème principal : l'information mutuelle conditionnelle peut dépasser
    l'information mutuelle marginale (phénomène d'interaction informationnelle /
    paradoxe de Simpson informationnel). -/
theorem enonce : IXYgZ > IXY := by
  rw [IXYgZ_val, IXY_val]
  have hlt : Real.logb 2 3 < 2 := logb2_3_lt_2
  have hmul : (3 : ℝ) / 4 * Real.logb 2 3 < (3 : ℝ) / 4 * 2 := by
    apply mul_lt_mul_of_pos_left hlt
    norm_num
  norm_num at hmul
  linarith