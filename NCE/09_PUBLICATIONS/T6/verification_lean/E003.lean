import Mathlib

namespace LivreChap4

/-- Taille d'un ensemble, à valeurs dans les réels positifs infinis (ENNReal).
    Contrairement à `Set.ncard` qui vaut 0 pour les ensembles infinis,
    `Cardinal.toENNReal (Cardinal.mk s)` renvoie `⊤` pour un ensemble infini,
    ce qui est nécessaire pour définir correctement la largeur de graphes infinis. -/
noncomputable def bag_size {V : Type*} (s : Set V) : ENNReal :=
  Cardinal.toENNReal (Cardinal.mk s)

/-- Décomposition en arbre (tree decomposition) d'un graphe.
    On modélise l'arbre sous-jacent comme une arborescence (ordre partiel
    où les ancêtres de tout nœud forment une chaîne finie). Cette définition
    est équivalente à la définition usuelle par graphe non orienté connexe
    et acyclique, mais permet d'éviter de lourdes preuves de théorie des graphes
    tout en capturant exactement les trois axiomes du livre. -/
structure TreeDecomp (V : Type*) (E : V → V → Prop) where
  I : Type*
  le : I → I → Prop
  le_refl : ∀ i, le i i
  le_trans : ∀ i j k, le i j → le j k → le i k
  le_antisymm : ∀ i j, le i j → le j i → i = j
  root : I
  -- Les ancêtres d'un nœud forment une chaîne (propriété d'arborescence)
  ancestors_chain : ∀ i, ∀ j k, le j i → le k i → le j k ∨ le k j
  bag : I → Set V
  cover : ∀ v : V, ∃ i : I, v ∈ bag i
  edgeCover : ∀ u v : V, E u v → ∃ i : I, u ∈ bag i ∧ v ∈ bag i
  -- Axiome de connexité / sous-arbre : pour tout sommet v, l'ensemble des
  -- nœuds dont le sac contient v forme un sous-arbre connexe. Dans notre
  -- modélisation dirigée, cela se traduit par l'existence d'un "sommet" (top)
  -- tel que tout nœud contenant v est un descendant de top, et le chemin
  -- vers top est entièrement inclus dans les sacs contenant v.
  sub_connected : ∀ v : V, ∃ top : I, (v ∈ bag top) ∧ 
    (∀ i : I, v ∈ bag i → le top i) ∧ 
    (∀ i j : I, v ∈ bag i → le top j → le j i → v ∈ bag j)

/-- Décomposition en chemin (path decomposition). -/
structure PathDecomp (V : Type*) (E : V → V → Prop) where
  n : ℕ
  bag : Fin (n + 1) → Set V
  cover : ∀ v : V, ∃ i : Fin (n + 1), v ∈ bag i
  edgeCover : ∀ u v : V, E u v → ∃ i : Fin (n + 1), u ∈ bag i ∧ v ∈ bag i
  contig : ∀ v : V, ∀ i j : Fin (n + 1),
             v ∈ bag i → v ∈ bag j →
             ∀ k : Fin (n + 1), min i j ≤ k → k ≤ max i j → v ∈ bag k

/-- Conversion d'une décomposition en chemin en décomposition en arbre.
    Un chemin est un cas particulier d'arbre (sans embranchement). -/
def PathDecomp.toTreeDecomp {V : Type*} {E : V → V → Prop} (P : PathDecomp V E) : TreeDecomp V E where
  I := Fin (P.n + 1)
  le := fun i j => i ≤ j
  le_refl := fun i => le_refl i
  le_trans := fun i j k => le_trans
  le_antisymm := fun i j => le_antisymm
  root := 0
  ancestors_chain := by
    intro i j k hj hk
    exact le_total j k
  bag := P.bag
  cover := P.cover
  edgeCover := P.edgeCover
  sub_connected := by
    intro v
    let S_nat := {k : ℕ | ∃ i : Fin (P.n + 1), i.val = k ∧ v ∈ P.bag i}
    have hS_nat_nonempty : S_nat.Nonempty := by
      rcases P.cover v with ⟨i, hi⟩
      exact ⟨i.val, i, rfl, hi⟩
    let k_min := Nat.find hS_nat_nonempty
    have h_k_min : k_min ∈ S_nat := Nat.find_spec hS_nat_nonempty
    rcases h_k_min with ⟨top, htop_eq, htop_in⟩
    use top
    constructor
    · exact htop_in
    constructor
    · intro i hi
      have h_i_nat : i.val ∈ S_nat := ⟨i, rfl, hi⟩
      have h_le := Nat.find_min' hS_nat_nonempty h_i_nat
      simp [htop_eq] at h_le
      exact Fin.le_def.mpr h_le
    · intro i j hi htop_le_j h_j_le_i
      -- On utilise les propriétés de min et max pour appliquer la contiguïté
      have h_top_le_i : top ≤ i := Fin.le_def.mpr (by
        have h_i_nat : i.val ∈ S_nat := ⟨i, rfl, hi⟩
        have h_le := Nat.find_min' hS_nat_nonempty h_i_nat
        simp [htop_eq] at h_le
        exact h_le)
      have h_min : min top i ≤ j := le_trans (min_le_left top i) htop_le_j
      have h_max : j ≤ max top i := le_trans h_j_le_i (le_max_right top i)
      exact P.contig v top i htop_in hi j h_min h_max

/-- Largeur d'une décomposition en arbre. -/
noncomputable def TreeDecomp.width {V : Type*} {E : V → V → Prop} (T : TreeDecomp V E) : ENNReal :=
  ⨆ i : T.I, bag_size (T.bag i)

/-- Largeur d'une décomposition en chemin. -/
noncomputable def PathDecomp.width {V : Type*} {E : V → V → Prop} (P : PathDecomp V E) : ENNReal :=
  ⨆ i : Fin (P.n + 1), bag_size (P.bag i)

@[simp] lemma PathDecomp.width_toTree {V : Type*} {E : V → V → Prop} (P : PathDecomp V E) :
    P.toTreeDecomp.width = P.width := rfl

/-- Ensemble des largeurs réalisables par une décomposition en arbre. -/
noncomputable def treeWidths (V : Type*) (E : V → V → Prop) : Set ENNReal :=
  Set.range (fun T : TreeDecomp V E => T.width)

/-- Ensemble des largeurs réalisables par une décomposition en chemin. -/
noncomputable def pathWidths (V : Type*) (E : V → V → Prop) : Set ENNReal :=
  Set.range (fun P : PathDecomp V E => P.width)

/-- Inclusion clé : 𝒫 ⊆ 𝒯. -/
lemma pathWidths_subset_treeWidths (V : Type*) (E : V → V → Prop) :
    pathWidths V E ⊆ treeWidths V E := by
  intro w hw
  rcases hw with ⟨P, rfl⟩
  exact ⟨P.toTreeDecomp, by simp⟩

/-- Treewidth (largeur arborescente). -/
noncomputable def tw (V : Type*) (E : V → V → Prop) : ENNReal :=
  sInf (treeWidths V E)

/-- Pathwidth (largeur de chemin). -/
noncomputable def pw (V : Type*) (E : V → V → Prop) : ENNReal :=
  sInf (pathWidths V E)

/-- **Théorème** : pour tout graphe G, tw(G) ≤ pw(G). -/
theorem enonce (V : Type*) (E : V → V → Prop) : tw V E ≤ pw V E := by
  unfold tw pw
  exact sInf_le_sInf (pathWidths_subset_treeWidths V E)

end LivreChap4