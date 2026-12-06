import Mathlib

/-- Structure représentant le système de calcul avec décisions binaires basées sur des seuils -/
structure Systeme where
  /-- Nombre de décisions β_j -/
  n : ℕ
  /-- Seuils pour chaque décision -/
  seuils : Fin n → ℝ
  /-- Ordonnée à l'origine dépendant des décisions -/
  c : (Fin n → Bool) → ℝ
  /-- Pente constante sur chaque morceau -/
  b : ℝ

/-- Les décisions β_j sont des fonctions de seuil : vrai si R > seuil -/
def decision (S : Systeme) (R : ℝ) (j : Fin S.n) : Bool :=
  R > S.seuils j

/-- La fonction rest est affine de pente b, avec une constante qui dépend des décisions -/
def rest (S : Systeme) (R : ℝ) : ℝ :=
  S.b * R + S.c (fun j => decision S R j)

/-- Lemme 6.3 (amplification des erreurs) : Si l'on remplace R par R+ε sans changer 
    les décisions β_j, alors rest(R+ε) = rest(R) + bε -/
theorem enonce (S : Systeme) (R ε : ℝ) 
    (h_sans_changement : ∀ j : Fin S.n, decision S (R + ε) j = decision S R j) :
    rest S (R + ε) = rest S R + S.b * ε := by
  simp only [rest]
  have h_dec_eq : (fun j => decision S (R + ε) j) = (fun j => decision S R j) := by
    funext j
    exact h_sans_changement j
  rw [h_dec_eq]
  ring