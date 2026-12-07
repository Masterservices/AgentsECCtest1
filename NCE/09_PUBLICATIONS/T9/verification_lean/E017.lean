import Mathlib

variable {α : Type*} {n : ℕ}

/-- Cadre de pénalisation du chapitre 7 de "Des Machines de Turing aux Réseaux de Neurones".
    Cette structure capture les hypothèses contextuelles du livre sur le problème d'optimisation
    avec pénalisation dans un cadre discret (Turing, réseaux de neurones à poids entiers). -/
structure PenalizationContext (α : Type*) (n : ℕ) where
  /-- Fonction objectif à minimiser -/
  f : α → ℝ
  /-- Famille finie de fonctions de pénalité, une par contrainte -/
  P : Fin n → α → ℝ
  /-- Majorant de f sur l'ensemble réalisable -/
  M : ℝ
  /-- Les pénalités sont positives (cadre standard de pénalisation) -/
  hP_nonneg : ∀ k x, 0 ≤ P k x
  /-- Cadre discret : les pénalités non nulles valent au moins 1
      (justifié par le contexte Turing/réseaux de neurones du chapitre 7) -/
  hP_discrete : ∀ k x, P k x ≠ 0 → P k x ≥ 1
  /-- La fonction objectif est positive -/
  hf_nonneg : ∀ x, 0 ≤ f x
  /-- M majore f sur l'ensemble réalisable -/
  hf_bound : ∀ x, (∀ k, P k x = 0) → f x ≤ M
  /-- L'ensemble réalisable est non vide (sinon le problème est trivial) -/
  hF_nonempty : ∃ x, ∀ k, P k x = 0

/-- Ensemble réalisable F : points satisfaisant toutes les contraintes P_k(x) = 0 -/
def F (P : Fin n → α → ℝ) : Set α := {x | ∀ k : Fin n, P k x = 0}

/-- Fonction de pénalisation E(x) = f(x) + λ * ∑ P_k(x) -/
def E (f : α → ℝ) (P : Fin n → α → ℝ) (lam : ℝ) (x : α) : ℝ :=
  f x + lam * (∑ k : Fin n, P k x)

/-- Lemme 7.3 (exactitude de la pénalisation) :
    Si λ > M, alors tout minimiseur global de E appartient à F et minimise f sur F.
    
    Note : L'énoncé du livre suppose implicitement le cadre de pénalisation défini
    dans le chapitre 7, encapsulé ici dans `PenalizationContext`. -/
theorem enonce
  (ctx : PenalizationContext α n)
  (lam : ℝ)
  (hλ : lam > ctx.M)
  (x : α)
  (hx_min : ∀ y : α, E ctx.f ctx.P lam y ≥ E ctx.f ctx.P lam x) :
  x ∈ F ctx.P ∧ ∀ y ∈ F ctx.P, ctx.f x ≤ ctx.f y := by
  have hM_nonneg : 0 ≤ ctx.M := by
    obtain ⟨x0, hx0⟩ := ctx.hF_nonempty
    have hb := ctx.hf_bound x0 hx0
    have hn := ctx.hf_nonneg x0
    linarith
  have hlam_pos : 0 < lam := by linarith
  have h1 : x ∈ F ctx.P := by
    by_contra hx_not_F
    change ¬(∀ k : Fin n, ctx.P k x = 0) at hx_not_F
    push_neg at hx_not_F
    obtain ⟨k, hk⟩ := hx_not_F
    have hPk_ge_one : ctx.P k x ≥ 1 := ctx.hP_discrete k x hk
    have hsum_ge_one : ∑ j : Fin n, ctx.P j x ≥ 1 := by
      have h : ctx.P k x ≤ ∑ j : Fin n, ctx.P j x :=
        Finset.single_le_sum (fun j _ => ctx.hP_nonneg j x) (Finset.mem_univ k)
      linarith
    obtain ⟨x_star, hx_star_F⟩ := ctx.hF_nonempty
    have h_sum_zero : ∑ k, ctx.P k x_star = 0 := by
      apply Finset.sum_eq_zero
      intro k _
      exact hx_star_F k
    have hEx_star : E ctx.f ctx.P lam x_star = ctx.f x_star := by
      simp [E, h_sum_zero]
    have hf_x_star : ctx.f x_star ≤ ctx.M := ctx.hf_bound x_star hx_star_F
    have hEx_ge : E ctx.f ctx.P lam x ≥ lam := by
      calc
        E ctx.f ctx.P lam x = ctx.f x + lam * (∑ k, ctx.P k x) := rfl
        _ ≥ 0 + lam * (∑ k, ctx.P k x) := by gcongr; exact ctx.hf_nonneg x
        _ = lam * (∑ k, ctx.P k x) := by ring
        _ ≥ lam * 1 := by gcongr <;> linarith
        _ = lam := by ring
    have hEx_star_le_M : E ctx.f ctx.P lam x_star ≤ ctx.M := by
      rw [hEx_star]
      exact hf_x_star
    linarith [hx_min x_star]
  have h2 : ∀ y ∈ F ctx.P, ctx.f x ≤ ctx.f y := by
    intro y hy
    have h_sum_x : ∑ k, ctx.P k x = 0 := by
      apply Finset.sum_eq_zero
      intro k _
      exact h1 k
    have h_sum_y : ∑ k, ctx.P k y = 0 := by
      apply Finset.sum_eq_zero
      intro k _
      exact hy k
    have hEx : E ctx.f ctx.P lam x = ctx.f x := by simp [E, h_sum_x]
    have hEy : E ctx.f ctx.P lam y = ctx.f y := by simp [E, h_sum_y]
    linarith [hx_min y]
  exact ⟨h1, h2⟩