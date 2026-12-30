import Mathlib

noncomputable section

/-- Fonction d'activation seuil (Heaviside) : vaut 1 si z ≥ 0, 0 sinon. -/
def step (z : ℝ) : ℝ := if z ≥ 0 then 1 else 0

/-- Évaluation d'une couche d'un réseau à seuil.
    ι : type (fini) des indices des neurones d'entrée.
    m : type (fini) des indices des neurones de sortie.
    V : matrice de poids (m × ι).
    b : vecteur de biais des neurones de sortie.
    a : activations d'entrée. -/
def layer_eval {ι : Type*} [Fintype ι] [DecidableEq ι] {m : Type*} [Fintype m]
    (V : m → ι → ℝ) (b : m → ℝ) (a : ι → ℝ) : m → ℝ :=
  fun k => step ((∑ i : ι, V k i * a i) + b k)

/-- Évaluation de la couche après suppression du neurone d'indice j,
    supposé constant égal à c sur le domaine considéré.
    Le neurone j est retiré de la somme et V k j * c est ajouté au biais de chaque neurone k. -/
def layer_eval_reduced {ι : Type*} [Fintype ι] [DecidableEq ι] {m : Type*} [Fintype m]
    (V : m → ι → ℝ) (b : m → ℝ) (j : ι) (c : ℝ) (a : ι → ℝ) : m → ℝ :=
  fun k => step ((∑ i ∈ (Finset.univ : Finset ι).erase j, V k i * a i) + (b k + V k j * c))

/-- Lemme 11.1 (élimination d'un neurone constant) :
    Soit un réseau à seuil dont un neurone caché h_j vérifie h_j(x) = c pour toute entrée x
    d'un domaine D. Alors la couche obtenue en supprimant h_j et en ajoutant V_{kj}·c au biais
    de chaque neurone k de la couche suivante calcule la même fonction sur D.
    (L'extension au réseau complet s'obtient couche par couche, cf. preuve du livre.) -/
theorem enonce {ι : Type*} [Fintype ι] [DecidableEq ι] {m : Type*} [Fintype m]
    (V : m → ι → ℝ) (b : m → ℝ) (j : ι) (c : ℝ) (_hc : c = 0 ∨ c = 1)
    (D : Set (ι → ℝ))
    (h_const : ∀ a ∈ D, a j = c) :
    ∀ a ∈ D, layer_eval V b a = layer_eval_reduced V b j c a := by
  intro a ha
  funext k
  have h_preact : (∑ i : ι, V k i * a i) + b k =
      (∑ i ∈ (Finset.univ : Finset ι).erase j, V k i * a i) + (b k + V k j * c) := by
    have h_eq : (Finset.univ : Finset ι) = insert j ((Finset.univ : Finset ι).erase j) := by
      ext i; by_cases h : i = j <;> simp [h]
    have h_split : (∑ i : ι, V k i * a i) =
        V k j * a j + ∑ i ∈ (Finset.univ : Finset ι).erase j, V k i * a i := by
      rw [h_eq]
      rw [Finset.sum_insert (Finset.not_mem_erase j (Finset.univ : Finset ι))]
    calc
      (∑ i : ι, V k i * a i) + b k
      = (V k j * a j + ∑ i ∈ (Finset.univ : Finset ι).erase j, V k i * a i) + b k := by
          rw [h_split]
      _ = (V k j * c + ∑ i ∈ (Finset.univ : Finset ι).erase j, V k i * a i) + b k := by
          rw [h_const a ha]
      _ = (∑ i ∈ (Finset.univ : Finset ι).erase j, V k i * a i) + (b k + V k j * c) := by
          abel
  simp only [layer_eval, layer_eval_reduced]
  rw [h_preact]

end