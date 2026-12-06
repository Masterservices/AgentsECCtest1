import Mathlib

/-!
# Formulaire des Traductions du Calcul, Chapitre 7
## Théorème 7.3 : Transitivité des réductions polynomiales

Si C ≤ₚ B et B ≤ₚ A, alors C ≤ₚ A.
-/

section Transitivite

variable {α : Type}

/-- Un langage formel sur un alphabet α. -/
def Language := Set (List α)

/--
Modèle abstrait de temps de calcul.
`TimeBound f p` signifie que la fonction `f` peut être calculée en temps
au plus `p(n)` sur toute entrée de taille `n`.
-/
variable {TimeBound : (List α → List α) → (ℕ → ℕ) → Prop}

/--
Hypothèse ajoutée : la composition des bornes de temps.
Si `f` se calcule en temps `p(n)` et `g` en temps `q(n)`,
alors `g ∘ f` se calcule en temps `p(n) + q(p(n))`.
-/
variable {time_comp : ∀ (f g : List α → List α) (p q : ℕ → ℕ),
    TimeBound f p → TimeBound g q →
    TimeBound (g ∘ f) (fun n => p n + q (p n))}

/-- Une fonction ℕ → ℕ est polynomiale si elle peut être construite
à partir de constantes, de l'identité, de l'addition et de la multiplication.
Cela correspond exactement aux polynômes à coefficients naturels. -/
inductive IsPolynomial : (ℕ → ℕ) → Prop
  | const (c : ℕ) : IsPolynomial (fun _ => c)
  | id : IsPolynomial id
  | add {f g} : IsPolynomial f → IsPolynomial g → IsPolynomial (f + g)
  | mul {f g} : IsPolynomial f → IsPolynomial g → IsPolynomial (f * g)

/-- Toute fonction polynomiale (sur ℕ) est monotone. -/
lemma IsPolynomial.mono {f : ℕ → ℕ} (hf : IsPolynomial f) : Monotone f := by
  induction hf with
  | const c => intro n m _; simp
  | id => intro n m h; exact h
  | add f g _ _ ihf ihg =>
    intro n m h
    change f n + g n ≤ f m + g m
    exact Nat.add_le_add (ihf h) (ihg h)
  | mul f g _ _ ihf ihg =>
    intro n m h
    change f n * g n ≤ f m * g m
    exact Nat.mul_le_mul (ihf h) (ihg h)

/-- La composition de deux fonctions polynomiales est polynomiale. -/
lemma IsPolynomial.comp {f g : ℕ → ℕ} (hf : IsPolynomial f) (hg : IsPolynomial g) :
    IsPolynomial (g ∘ f) := by
  induction hg with
  | const c =>
    have : g ∘ f = fun _ => c := by ext n; simp
    rw [this]
    exact IsPolynomial.const c
  | id =>
    have : g ∘ f = f := by ext n; simp
    rw [this]
    exact hf
  | add g₁ g₂ _ _ ih₁ ih₂ =>
    have : (g₁ + g₂) ∘ f = (g₁ ∘ f) + (g₂ ∘ f) := by ext n; simp
    rw [this]
    exact IsPolynomial.add ih₁ ih₂
  | mul g₁ g₂ _ _ ih₁ ih₂ =>
    have : (g₁ * g₂) ∘ f = (g₁ ∘ f) * (g₂ ∘ f) := by ext n; simp
    rw [this]
    exact IsPolynomial.mul ih₁ ih₂

/-- Réduction polynomiale (Karp) d'un langage C à un langage B.
Contient les données de la réduction (fonction, polynôme, preuves). -/
structure PolyReduction (C B : Language α) where
  /-- La fonction de réduction -/
  f : List α → List α
  /-- Le polynôme bornant le temps de calcul et la taille de sortie -/
  p : ℕ → ℕ
  /-- p est polynomial -/
  poly : IsPolynomial p
  /-- f est calculable en temps p(n) sur entrée de taille n -/
  time_bound : TimeBound f p
  /-- La taille de la sortie est bornée par p(|w|) -/
  output_bound : ∀ w, (f w).length ≤ p w.length
  /-- Correction : w ∈ C ↔ f(w) ∈ B -/
  correct : ∀ w, w ∈ C ↔ f w ∈ B

/-- La relation de réduction polynomiale C ≤ₚ B, en tant que proposition. -/
def LeP (C B : Language α) : Prop := Nonempty (PolyReduction C B)

/-- **Théorème 7.3 (Transitivité)** : Si C ≤ₚ B et B ≤ₚ A, alors C ≤ₚ A.

Preuve : on compose les réductions f (de C à B) et g (de B à A).
La composition g ∘ f réduit C à A. Son temps est p(n) + q(p(n)),
polynomial car somme et composition de polynômes sont polynomiales.
La correction suit par transitivité de ↔. -/
theorem enonce {C B A : Language α} (hCB : LeP C B) (hBA : LeP B A) : LeP C A :=
  let rCB := Classical.choice hCB
  let rBA := Classical.choice hBA
  let fg : List α → List α := rBA.f ∘ rCB.f
  let pq : ℕ → ℕ := fun n => rCB.p n + rBA.p (rCB.p n)
  have h_poly : IsPolynomial pq := by
    dsimp only [pq]
    have h_eq : (fun n => rCB.p n + rBA.p (rCB.p n)) = rCB.p + rBA.p ∘ rCB.p := by ext n; simp
    rw [h_eq]
    exact IsPolynomial.add rCB.poly (IsPolynomial.comp rCB.poly rBA.poly)
  have h_time : TimeBound fg pq := by
    dsimp only [fg, pq]
    exact time_comp rCB.f rBA.f rCB.p rBA.p rCB.time_bound rBA.time_bound
  have h_output : ∀ w, (fg w).length ≤ pq w.length := by
    intro w
    dsimp only [fg, pq]
    calc
      (rBA.f (rCB.f w)).length ≤ rBA.p (rCB.f w).length := rBA.output_bound (rCB.f w)
      _ ≤ rBA.p (rCB.p w.length) := by
        apply IsPolynomial.mono rBA.poly
        exact rCB.output_bound w
      _ ≤ rCB.p w.length + rBA.p (rCB.p w.length) := Nat.le_add_left _ _
  have h_correct : ∀ w, w ∈ C ↔ fg w ∈ A := by
    intro w
    dsimp only [fg]
    calc
      (w ∈ C) ↔ (rCB.f w ∈ B) := rCB.correct w
      _ ↔ (rBA.f (rCB.f w) ∈ A) := rBA.correct (rCB.f w)
  Nonempty.intro {
    f := fg
    p := pq
    poly := h_poly
    time_bound := h_time
    output_bound := h_output
    correct := h_correct
  }

end Transitivite