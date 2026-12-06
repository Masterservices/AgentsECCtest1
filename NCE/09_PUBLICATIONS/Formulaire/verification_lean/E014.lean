import Mathlib

/-!
# Chapitre 7 — Propriété de préservation
# Si B ≤ₚ A et A ∈ P, alors B ∈ P.

## Modélisation

L'énoncé du livre est un théorème de complexité. On le formalise à un niveau
d'abstraction où le modèle de calcul n'est pas encore fixé (TM, machine à
registres, …) :

* `Word` : type des mots (entrées/sorties) ;
* `sz` : fonction de taille des mots ;
* `IsPoly f` : `f` est à croissance polynomiale (∃ k c, ∀ n, f n ≤ c*(n+1)^k) ;
* `PolyFunc sz` : fonction `Word → Word` calculable en temps polynomial ;
* `PolyDecider sz L` : décideur polynomial du langage `L` ;
* `InP sz L` : `L ∈ P` ;
* `PolyRed sz B A` : `B ≤ₚ A`.

Le contenu mathématique du théorème est la **clôture des bornes polynomiales
par addition et composition**, puis la composition d'une réduction et d'un
décideur.

Les parties « tableau de configuration » et « encodage SAT » du chapitre 7 ne
sont pas formalisées ici : l'extrait fourni est incomplet (la preuve est coupée
au milieu) et demanderait toute la sémantique des machines de Turing de Cook.
-/

/-! ### Croissance polynomiale -/

/-- Une fonction `ℕ → ℕ` est à croissance polynomiale. -/
def IsPoly (f : ℕ → ℕ) : Prop :=
  ∃ k c : ℕ, ∀ n : ℕ, f n ≤ c * (n + 1) ^ k

/-- `1 ≤ a ^ d` dès que `1 ≤ a`. -/
lemma one_le_pow_self {a : ℕ} (ha : 1 ≤ a) : ∀ d : ℕ, 1 ≤ a ^ d := by
  intro d
  induction d with
  | zero => simp
  | succ d ih =>
    calc
      1 ≤ a ^ d := ih
      _ = a ^ d * 1 := (Nat.mul_one _).symm
      _ ≤ a ^ d * a := Nat.mul_le_mul (le_refl _) ha
      _ = a ^ (d + 1) := (Nat.pow_succ a d).symm

/-- Les puissances sont monotones en la base. -/
lemma pow_mono_base {a b : ℕ} (h : a ≤ b) : ∀ n : ℕ, a ^ n ≤ b ^ n := by
  intro n
  induction n with
  | zero => simp
  | succ n ih =>
    calc
      a ^ (n + 1) = a ^ n * a := (Nat.pow_succ a n).symm
      _ ≤ b ^ n * b := Nat.mul_le_mul ih h
      _ = b ^ (n + 1) := (Nat.pow_succ b n).symm

/-- Les puissances sont monotones en l'exposant (base ≥ 1). -/
lemma pow_mono_exp {a : ℕ} (ha : 1 ≤ a) {n m : ℕ} (h : n ≤ m) : a ^ n ≤ a ^ m := by
  have heq : m = n + (m - n) := (Nat.add_sub_cancel' h).symm
  rw [heq, Nat.pow_add]
  calc
    a ^ n = a ^ n * 1 := (Nat.mul_one _).symm
    _ ≤ a ^ n * a ^ (m - n) :=
      Nat.mul_le_mul (le_refl _) (one_le_pow_self ha (m - n))

/-- La somme de deux fonctions polynomiales est polynomiale. -/
lemma isPoly_add {f g : ℕ → ℕ} (hf : IsPoly f) (hg : IsPoly g) :
    IsPoly (fun n => f n + g n) := by
  obtain ⟨k₁, c₁, h₁⟩ := hf
  obtain ⟨k₂, c₂, h₂⟩ := hg
  refine ⟨max k₁ k₂, c₁ + c₂, ?_⟩
  intro n
  have h1 : 1 ≤ n + 1 := Nat.succ_le_succ (Nat.zero_le n)
  have hk₁ : (n + 1) ^ k₁ ≤ (n + 1) ^ max k₁ k₂ :=
    pow_mono_exp h1 (le_max_left k₁ k₂)
  have hk₂ : (n + 1) ^ k₂ ≤ (n + 1) ^ max k₁ k₂ :=
    pow_mono_exp h1 (le_max_right k₁ k₂)
  calc
    f n + g n ≤ c₁ * (n + 1) ^ k₁ + c₂ * (n + 1) ^ k₂ :=
      Nat.add_le_add (h₁ n) (h₂ n)
    _ ≤ c₁ * (n + 1) ^ max k₁ k₂ + c₂ * (n + 1) ^ max k₁ k₂ :=
      Nat.add_le_add (Nat.mul_le_mul (le_refl _) hk₁)
        (Nat.mul_le_mul (le_refl _) hk₂)
    _ = (c₁ + c₂) * (n + 1) ^ max k₁ k₂ := by ring

/-- La composée de deux fonctions polynomiales est polynomiale. -/
lemma isPoly_comp {f g : ℕ → ℕ} (hf : IsPoly f) (hg : IsPoly g) :
    IsPoly (fun n => g (f n)) := by
  obtain ⟨k₁, c₁, h₁⟩ := hf
  obtain ⟨k₂, c₂, h₂⟩ := hg
  refine ⟨k₁ * k₂, c₂ * (c₁ + 1) ^ k₂, ?_⟩
  intro n
  have hfn : f n ≤ c₁ * (n + 1) ^ k₁ := h₁ n
  have h1 : 1 ≤ (n + 1) ^ k₁ :=
    one_le_pow_self (Nat.succ_le_succ (Nat.zero_le n)) k₁
  have h_bound : f n + 1 ≤ (c₁ + 1) * (n + 1) ^ k₁ := by
    calc
      f n + 1 ≤ c₁ * (n + 1) ^ k₁ + 1 := Nat.add_le_add_right hfn 1
      _ ≤ c₁ * (n + 1) ^ k₁ + (n + 1) ^ k₁ := Nat.add_le_add_left h1 _
      _ = (c₁ + 1) * (n + 1) ^ k₁ := by ring
  have h_pow : (f n + 1) ^ k₂ ≤ ((c₁ + 1) * (n + 1) ^ k₁) ^ k₂ :=
    pow_mono_base h_bound k₂
  calc
    g (f n) ≤ c₂ * (f n + 1) ^ k₂ := h₂ (f n)
    _ ≤ c₂ * ((c₁ + 1) * (n + 1) ^ k₁) ^ k₂ :=
      Nat.mul_le_mul (le_refl _) h_pow
    _ = c₂ * ((c₁ + 1) ^ k₂ * ((n + 1) ^ k₁) ^ k₂) := by
      rw [← Nat.mul_pow]
    _ = c₂ * ((c₁ + 1) ^ k₂ * (n + 1) ^ (k₁ * k₂)) := by
      rw [← Nat.pow_mul]
    _ = c₂ * (c₁ + 1) ^ k₂ * (n + 1) ^ (k₁ * k₂) := by ring

/-! ### Fonctions et réductions polynomiales -/

/-- Fonction `Word → Word` calculable en temps polynomial (abstraction). -/
structure PolyFunc (Word : Type) (sz : Word → ℕ) where
  /-- La fonction calculée -/
  f : Word → Word
  /-- Borne sur le temps de calcul en fonction de la taille de l'entrée -/
  time : ℕ → ℕ
  /-- Borne sur la taille de sortie en fonction de la taille de l'entrée -/
  outSize : ℕ → ℕ
  time_poly : IsPoly time
  outSize_poly : IsPoly outSize
  time_mono : Monotone time
  outSize_mono : Monotone outSize
  /-- La borne de taille de sortie est correcte -/
  outSize_correct : ∀ w, sz (f w) ≤ outSize (sz w)

/-- Décideur polynomial pour un langage. -/
structure PolyDecider (Word : Type) (sz : Word → ℕ) (L : Set Word) where
  /-- La fonction de décision -/
  decide : Word → Bool
  /-- Borne sur le temps de calcul (fonction de la taille de l'entrée) -/
  time : ℕ → ℕ
  time_poly : IsPoly time
  time_mono : Monotone time
  /-- Correction : `decide w = true ↔ w ∈ L` -/
  correct : ∀ w, (decide w = true) ↔ w ∈ L

/-- Un langage est dans `P` s'il admet un décideur polynomial. -/
def InP (Word : Type) (sz : Word → ℕ) (L : Set Word) : Prop :=
  Nonempty (PolyDecider Word sz L)

/-- Réduction polynomiale de `B` vers `A`. -/
def PolyRed (Word : Type) (sz : Word → ℕ) (B A : Set Word) : Prop :=
  ∃ F : PolyFunc Word sz, ∀ w, w ∈ B ↔ F.f w ∈ A

/-! ### Composition réduction × décideur -/

/-- Décideur composé : on calcule `F.f w`, puis on décide `F.f w ∈ A`.

Le temps total est `F.time n + D.time (F.outSize n)`, polynomial car somme
et composition de polynômes sont polynomiales. -/
def composeDecider (Word : Type) {sz : Word → ℕ} {B A : Set Word}
    (F : PolyFunc Word sz) (D : PolyDecider Word sz A)
    (hred : ∀ w, w ∈ B ↔ F.f w ∈ A) : PolyDecider Word sz B where
  decide w := D.decide (F.f w)
  time n := F.time n + D.time (F.outSize n)
  time_poly :=
    isPoly_add F.time_poly
      (isPoly_comp F.outSize_poly D.time_poly)
  time_mono := fun _ _ hnm =>
    Nat.add_le_add (F.time_mono hnm) (D.time_mono (F.outSize_mono hnm))
  correct w := (D.correct (F.f w)).trans (hred w).symm

/-! ### Énoncé principal -/

/-- **Propriété de préservation (chap. 7)** : si `B ≤ₚ A` et `A ∈ P`, alors `B ∈ P`.

Preuve : on compose la réduction `F : B ≤ₚ A` avec le décideur `D` de `A`. -/
theorem enonce (Word : Type) {sz : Word → ℕ} {B A : Set Word}
    (hred : PolyRed Word sz B A) (hA : InP Word sz A) : InP Word sz B := by
  obtain ⟨F, hF⟩ := hred
  obtain ⟨D⟩ := hA
  exact ⟨composeDecider Word F D hF⟩

/-- Contraposée : si `B ≤ₚ A` et `B ∉ P`, alors `A ∉ P`. -/
theorem enonce_contrapositive (Word : Type) {sz : Word → ℕ} {B A : Set Word}
    (hred : PolyRed Word sz B A) : ¬InP Word sz B → ¬InP Word sz A := by
  intro hB hA
  exact hB (enonce Word hred hA)