import Mathlib

/-!
# Proposition (étirement +1) — Cryptographie et Complexité, chapitre 3

Si f est une permutation et b un prédicat difficile pour f, alors
G₁(s) = f(s) ‖ b(s) est un générateur pseudo-aléatoire sûr (n → n+1).

La preuve repose sur la réduction de Yao : tout distingueur D pour G₁
se convertit en un prédicteur P pour b à partir de f, avec même avantage.
-/

namespace Crypto

open Finset BigOperators

/-- Mots de n bits modélisés par Fin (2^n). -/
abbrev Bits (n : ℕ) := Fin (2^n)

instance (n : ℕ) : Nonempty (Bits n) := ⟨⟨0, Nat.pos_pow_of_pos n (by decide)⟩⟩

/-- G₁ : étirement +1 par concaténation de l'image et du bit difficile. -/
def G₁ {n : ℕ} (f : Bits n → Bits n) (b : Bits n → Bool) (s : Bits n) : Bits n × Bool :=
  (f s, b s)

/-- Construction itérée G_k : k bits difficiles + état final. -/
def G_k {α : Type*} (k : ℕ) (f : α → α) (b : α → Bool) (s : α) : List Bool × α :=
  ((List.range k).map fun i => b (f^[i] s), f^[k] s)

/-! ## Exemple jouet (n=3) -/

/-- f(x) = (x + 3) mod 8 -/
def f_toy : Fin 8 → Fin 8 := fun x => x + 3

/-- b(s) = parité de s -/
def b_toy : Fin 8 → Bool := fun x =>
  let v := x.val; v.testBit 0 ≠ (v.testBit 1 ≠ v.testBit 2)

-- Exemples calculés du livre pour G₁
example : f_toy 2 = 5 := rfl
example : b_toy 2 = true := rfl
example : G₁ f_toy b_toy 2 = (5, true) := rfl

-- Exemples calculés du livre pour G_k (k=3, s=2)
example : f_toy 5 = 0 := rfl
example : f_toy 0 = 3 := rfl
example : b_toy 5 = false := rfl
example : b_toy 0 = false := rfl
example : G_k 3 f_toy b_toy 2 = ([true, false, false], 3) := by
  simp [G_k, Function.iterate, b_toy, f_toy]; native_decide

/-- f_toy est une bijection (permutation de {0,...,7}). -/
theorem f_toy_bijective : Function.Bijective f_toy := by
  have h : Function.Injective f_toy := fun x y hxy => add_right_cancel hxy
  exact ⟨h, Function.injective_iff_surjective.mp h⟩

/-! ## Cadre probabiliste (adversaires déterministes) -/

/-- Indicateur Bool → ℝ. -/
def ind (p : Bool) : ℝ := if p then 1 else 0

/-- Espérance sous distribution uniforme. -/
noncomputable def E {α : Type*} [Fintype α] (g : α → ℝ) : ℝ :=
  (∑ a : α, g a) / Fintype.card α

/-- Avantage d'un distingueur D pour G₁(f,b) contre l'uniforme. -/
noncomputable def distAdv {n : ℕ} (f : Bits n → Bits n) (b : Bits n → Bool)
    (D : Bits n × Bool → Bool) : ℝ :=
  let numG := ((univ : Finset (Bits n)).filter fun s => D (f s, b s)).card
  let numU := ((univ : Finset (Bits n × Bool)).filter fun p => D p).card
  (numG : ℝ) / (2^n : ℝ) - (numU : ℝ) / (2^(n+1) : ℝ)

/-- Avantage d'un prédicteur P pour b(s) à partir de f(s). -/
noncomputable def predAdv {n : ℕ} (f : Bits n → Bits n) (b : Bits n → Bool)
    (P : Bits n → Bool) : ℝ :=
  let numP := ((univ : Finset (Bits n)).filter fun s => P (f s) = b s).card
  (numP : ℝ) / (2^n : ℝ) - 1/2

/-- Prédicteur de Yao paramétré par un bit c. -/
def yaoPred {α : Type*} (D : α × Bool → Bool) (c : Bool) : α → Bool :=
  fun y => if D (y, c) then c else !c

/-! ## Lemmes auxiliaires sur E -/

lemma card_pos_real (α : Type*) [Fintype α] [Nonempty α] : (Fintype.card α : ℝ) ≠ 0 :=
  mod_cast ne_of_gt (Fintype.card_pos.mpr inferInstance)

lemma E_add {α : Type*} [Fintype α] [Nonempty α] (g h : α → ℝ) :
    E (fun a => g a + h a) = E g + E h := by
  simp [E, Finset.sum_add_distrib]
  field_simp [card_pos_real α]
  ring

lemma E_sub {α : Type*} [Fintype α] [Nonempty α] (g h : α → ℝ) :
    E (fun a => g a - h a) = E g - E h := by
  simp [E, Finset.sum_sub_distrib]
  field_simp [card_pos_real α]
  ring

lemma E_mul {α : Type*} [Fintype α] [Nonempty α] (c : ℝ) (g : α → ℝ) :
    E (fun a => c * g a) = c * E g := by
  simp [E, Finset.mul_sum]
  field_simp [card_pos_real α]
  ring

lemma E_const {α : Type*} [Fintype α] [Nonempty α] (c : ℝ) :
    E (fun _ : α => c) = c := by
  simp [E, Finset.sum_const, nsmul_eq_mul]
  field_simp [card_pos_real α]
  ring

lemma filter_card_sum {α : Type*} [Fintype α] (p : α → Bool) :
    ((univ : Finset α).filter fun a => p a).card = ∑ a : α, (if p a then 1 else 0 : ℕ) := by
  rw [← Finset.sum_filter]
  simp [Finset.card_eq_sum_ones]

/-! ## Identité point par point (cœur de la réduction de Yao) -/

lemma yao_pointwise (d0 d1 β : Bool) :
    ind (if β then d1 else d0) - (ind d0 + ind d1) / 2
    = (ind (d1 = β) + ind (d0 ≠ β)) / 2 - 1/2 := by
  cases d0 <;> cases d1 <;> cases β <;> simp [ind] <;> norm_num

/-! ## Lemme de Yao : distAdv = (predAdv_true + predAdv_false) / 2 -/

theorem yao_lemma {n : ℕ} (f : Bits n → Bits n) (hf : Function.Bijective f)
    (b : Bits n → Bool) (D : Bits n × Bool → Bool) :
    distAdv f b D = (predAdv f b (yaoPred D true) + predAdv f b (yaoPred D false)) / 2 := by
  let e : Bits n ≃ Bits n := Equiv.ofBijective f hf
  let β : Bits n → Bool := fun y => b (e.symm y)
  have hβ : ∀ s, β (e s) = b s := fun s => by simp

  -- Étape 1 : distAdv réécrit en termes de E et β
  have h_dist : distAdv f b D
      = E (fun y : Bits n => ind (D (y, β y)))
        - (E (fun y : Bits n => ind (D (y, false)))
           + E (fun y : Bits n => ind (D (y, true)))) / 2 := by
    simp only [distAdv, E, Fintype.card_fin]
    rw [filter_card_sum, filter_card_sum]
    -- Substitution y = f(s) via bijection
    have hG : ∑ s : Bits n, (if D (f s, b s) then (1 : ℝ) else 0)
        = ∑ y : Bits n, (if D (y, β y) then (1 : ℝ) else 0) := by
      refine Finset.sum_bij (fun s _ => e s) (fun _ _ => by simp)
        (fun _ _ _ _ h => e.injective h)
        (fun y _ => ⟨e.symm y, by simp, ?_⟩) (fun s _ => ?_)
      · simp
      · simp [hβ]
    rw [hG]
    -- Décomposition de la somme sur Bits n × Bool
    have hU : ∑ p : Bits n × Bool, (if D p then (1 : ℝ) else 0)
        = ∑ y : Bits n, (if D (y, false) then (1 : ℝ) else 0)
          + ∑ y : Bits n, (if D (y, true) then (1 : ℝ) else 0) := by
      rw [Fintype.sum_prod_type]
      have hc : ∀ y, ∑ c : Bool, (if D (y, c) then (1 : ℝ) else 0)
          = (if D (y, false) then (1 : ℝ) else 0) + (if D (y, true) then (1 : ℝ) else 0) := by
        intro y; simp [Fintype.sum_bool]
      simp [hc, Finset.sum_add_distrib]
    rw [hU]
    have hpow : (2 : ℝ) ^ (n + 1) = (2 : ℝ) ^ n * 2 := by rw [pow_succ]; ring
    simp [hpow]
    field_simp [card_pos_real (Bits n)]
    ring

  -- Étape 2 : predAdv_c réécrit en termes de E et β
  have h_pred (c : Bool) : predAdv f b (yaoPred D c)
      = E (fun y : Bits n => ind (yaoPred D c y = β y)) - 1/2 := by
    simp only [predAdv, E, Fintype.card_fin]
    rw [filter_card_sum]
    have hP : ∑ s : Bits n, (if yaoPred D c (f s) = b s then (1 : ℝ) else 0)
        = ∑ y : Bits n, (if yaoPred D c y = β y then (1 : ℝ) else 0) := by
      refine Finset.sum_bij (fun s _ => e s) (fun _ _ => by simp)
        (fun _ _ _ _ h => e.injective h)
        (fun y _ => ⟨e.symm y, by simp, ?_⟩) (fun s _ => ?_)
      · simp [hβ]
      · simp [hβ]
    rw [hP]
    field_simp [card_pos_real (Bits n)]
    ring

  -- Étape 3 : assembler les deux côtés
  rw [h_dist, h_pred true, h_pred false]

  -- Appliquer l'identité point par point sous E
  have h_point : ∀ y : Bits n,
      ind (D (y, β y)) - (ind (D (y, false)) + ind (D (y, true))) / 2
      = (ind (D (y, true) = β y) + ind (D (y, false) ≠ β y)) / 2 - 1/2 := by
    intro y
    have := yao_pointwise (D (y, false)) (D (y, true)) (β y)
    have hif : (if β y then D (y, true) else D (y, false)) = D (y, β y) := by
      cases β y <;> simp
    simpa [hif]

  -- Côté gauche : linéarité de E
  have hE_left : E (fun y : Bits n => ind (D (y, β y))
      - (ind (D (y, false)) + ind (D (y, true))) / 2)
      = E (fun y : Bits n => ind (D (y, β y)))
        - (E (fun y : Bits n => ind (D (y, false)))
           + E (fun y : Bits n => ind (D (y, true)))) / 2 := by
    have h1 : (fun y : Bits n => ind (D (y, β y))
        - (ind (D (y, false)) + ind (D (y, true))) / 2)
        = (fun y : Bits n => ind (D (y, β y))
          - (1/2 : ℝ) * (ind (D (y, false)) + ind (D (y, true)))) := by
      funext y; ring
    rw [h1, E_sub, E_mul, E_add]
    ring

  -- Côté droit : réarrangement algébrique
  have hE_right : (E (fun y : Bits n => ind (yaoPred D true y = β y)) - 1/2
      + (E (fun y : Bits n => ind (yaoPred D false y = β y)) - 1/2)) / 2
      = (E (fun y : Bits n => ind (yaoPred D true y = β y))
         + E (fun y : Bits n => ind (yaoPred D false y = β y))) / 2 - 1/2 := by
    ring

  -- Substituer l'identité point par point dans E
  have h_mid : E (fun y : Bits n => ind (D (y, β y))
      - (ind (D (y, false)) + ind (D (y, true))) / 2)
      = E (fun y : Bits n => (ind (D (y, true) = β y)
        + ind (D (y, false) ≠ β y)) / 2 - 1/2) := by
    congr; funext y; apply h_point

  -- Identifier yaoPred avec les conditions sur D
  have hyao1 : ∀ y, (yaoPred D true y = β y) = (D (y, true) = β y) := by
    intro y; simp [yaoPred]; cases D (y, true) <;> simp
  have hyao0 : ∀ y, (yaoPred D false y = β y) = (D (y, false) ≠ β y) := by
    intro y; simp [yaoPred]; cases D (y, false) <;> simp

  -- Linéarité côté droit
  have h_subst : E (fun y : Bits n => (ind (D (y, true) = β y)
      + ind (D (y, false) ≠ β y)) / 2 - 1/2)
      = (E (fun y : Bits n => ind (yaoPred D true y = β y))
         + E (fun y : Bits n => ind (yaoPred D false y = β y))) / 2 - 1/2 := by
    have h1 : (fun y : Bits n => (ind (D (y, true) = β y)
        + ind (D (y, false) ≠ β y)) / 2 - 1/2)
        = (fun y : Bits n => (ind (yaoPred D true y = β y)
          + ind (yaoPred D false y = β y)) / 2 - 1/2) := by
      funext y; rw [hyao1 y, hyao0 y]
    rw [h1]
    have h2 : (fun y : Bits n => (ind (yaoPred D true y = β y)
        + ind (yaoPred D false y = β y)) / 2 - 1/2)
        = (fun y : Bits n => (1/2 : ℝ) * (ind (yaoPred D true y = β y)
          + ind (yaoPred D false y = β y)) - 1/2) := by
      funext y; ring
    rw [h2, E_sub, E_mul, E_add, E_const]
    ring

  -- Assembler toutes les réécritures
  rw [← hE_left, h_mid, h_subst, ← hE_right]

/-! ## Théorème principal -/

/-- Si f est une permutation et b un prédicat difficile pour f
(avantage de tout prédicteur = 0), alors tout distingueur pour G₁
a un avantage nul. -/
theorem enonce {n : ℕ} (f : Bits n → Bits n) (hf : Function.Bijective f)
    (b : Bits n → Bool)
    (h_hardcore : ∀ P : Bits n → Bool, predAdv f b P = 0)
    (D : Bits n × Bool → Bool) :
    distAdv f b D = 0 := by
  have h := yao_lemma f hf b D
  rw [h_hardcore (yaoPred D true), h_hardcore (yaoPred D false)] at h
  norm_num at h
  exact h

end Crypto