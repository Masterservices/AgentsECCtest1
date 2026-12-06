import Mathlib

open Classical

variable {Configuration : Type} [Fintype Configuration]
variable {Valeur : Type}
variable {Continuant : Type}
variable (δ : Configuration → Option Valeur)
variable (reseau : Configuration → Continuant → Option Valeur)
variable (comportement : Valeur → Continuant → Option Valeur)

/-- Deux valeurs sont comportementalement équivalentes si elles répondent
    de même sur tout continuant de test. -/
def equiv_comportementale (v v' : Valeur) : Prop :=
  ∀ k : Continuant, comportement v k = comportement v' k

/-- Théorème (comptage des fermetures) : le nombre de fermetures
    deux à deux comportementalement distinctes représentables est au plus C. -/
theorem enonce (S : Finset Valeur)
    (h_distinctes : ∀ v ∈ S, ∀ v' ∈ S, v ≠ v' → ¬ equiv_comportementale comportement v v')
    (h_reprenable : ∀ v ∈ S, ∃ s : Configuration, δ s = some v ∧ ∀ k : Continuant, reseau s k = comportement v k) :
    S.card ≤ Fintype.card Configuration := by
  classical
  -- Extraire une fonction de choix : pour chaque v ∈ S, une configuration témoin s_v
  choose f hf using fun v (hv : v ∈ S) => h_reprenable v hv
  -- hf : ∀ v (hv : v ∈ S), δ (f v hv) = some v ∧ ∀ k, reseau (f v hv) k = comportement v k
  -- Restriction de f aux éléments de S (sous-type)
  let φ : ↥S → Configuration := fun v => f v.1 v.2
  -- L'injection v ↦ s_v sur S
  have hinj : Function.Injective φ := by
    rintro ⟨v, hv⟩ ⟨v', hv'⟩ h
    -- h : φ ⟨v, hv⟩ = φ ⟨v', hv'⟩, c.-à-d. f v hv = f v' hv'
    have h' : f v hv = f v' hv' := h
    -- Déterminisme : même configuration ⇒ même réponse sur tout continuant.
    -- Comme le réseau reproduit le calcul depuis s_v et s_v', les deux valeurs
    -- ont donc le même comportement sur tout continuant de test.
    have hcomport : equiv_comportementale comportement v v' := by
      intro k
      have e1 := (hf v hv).2 k
      have e2 := (hf v' hv').2 k
      rw [← h'] at e2
      exact e1.symm.trans e2
    -- Les valeurs de S sont deux à deux comportementalement distinctes :
    -- d'où v = v', et par conséquent l'égalité des sous-types.
    have hveq : v = v' := by
      by_contra hne
      exact h_distinctes v hv v' hv' hne hcomport
    exact Subtype.eq hveq
  -- Cardinalité de l'image = cardinalité de S.attach (injectivité)
  have hcard : (S.attach.image φ).card = S.attach.card :=
    Finset.card_image_of_injective S.attach hinj
  -- S.attach.card = S.card
  have hattach : S.attach.card = S.card := Finset.card_attach
  -- L'image est contenue dans l'ensemble universel de Configuration
  have hsub : S.attach.image φ ⊆ Finset.univ := fun _ _ => Finset.mem_univ _
  -- Principe des tiroirs
  calc
    S.card = S.attach.card := hattach.symm
    _ = (S.attach.image φ).card := hcard.symm
    _ ≤ Finset.univ.card := Finset.card_le_card hsub
    _ = Fintype.card Configuration := Finset.card_univ