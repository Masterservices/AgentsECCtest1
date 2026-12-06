import Mathlib

section Formalization

variable {V : Type} [Fintype V] [DecidableEq V]

inductive Formula : Type
| var : V → Formula
| bot : Formula
| not : Formula → Formula
| and : Formula → Formula → Formula
| or  : Formula → Formula → Formula
| imp : Formula → Formula → Formula
deriving DecidableEq

namespace Formula

/-- Évaluation standard d'une formule propositionnelle. -/
def eval (M : V → Bool) : Formula → Bool
| var x   => M x
| bot     => false
| not f   => !eval M f
| and f g => eval M f && eval M g
| or  f g => eval M f || eval M g
| imp f g => !eval M f || eval M g

/-- Variables apparaissant dans une formule. -/
def varsOf : Formula → Finset V
| var x   => {x}
| bot     => ∅
| not f   => varsOf f
| and f g => varsOf f ∪ varsOf g
| or  f g => varsOf f ∪ varsOf g
| imp f g => varsOf f ∪ varsOf g

/-- Ensemble (fini) des sous-formules. -/
def subformulas : Formula → Finset Formula
| var x   => {var x}
| bot     => {bot}
| not f   => subformulas f ∪ {not f}
| and f g => subformulas f ∪ subformulas g ∪ {and f g}
| or  f g => subformulas f ∪ subformulas g ∪ {or  f g}
| imp f g => subformulas f ∪ subformulas g ∪ {imp f g}

@[simp] lemma self_mem_subformulas (φ : Formula) : φ ∈ subformulas φ := by
  induction φ <;> simp [subformulas, Finset.mem_union]
  <;> (try exact Or.inr rfl) <;> (try exact Or.inr (Or.inr rfl))

/-- Monotonicité : les sous-formules d'une sous-formule sont des sous-formules. -/
lemma subformulas_mono {ψ φ : Formula} (h : ψ ∈ subformulas φ) :
    subformulas ψ ⊆ subformulas φ := by
  induction φ generalizing ψ with
  | var x => simp [subformulas] at h; subst h; simp [subformulas]
  | bot   => simp [subformulas] at h; subst h; simp [subformulas]
  | not f ih =>
    simp only [subformulas, Finset.mem_union, Finset.mem_singleton] at h
    rcases h with h | rfl
    · exact Finset.Subset.trans (ih h) Finset.subset_union_left
    · exact Finset.subset_union_left
  | and f g ih_f ih_g =>
    simp only [subformulas, Finset.mem_union, Finset.mem_singleton] at h
    rcases h with h | h | rfl
    · exact Finset.Subset.trans (ih_f h)
        (Finset.Subset.trans Finset.subset_union_left Finset.subset_union_left)
    · exact Finset.Subset.trans (ih_g h)
        (Finset.Subset.trans Finset.subset_union_right Finset.subset_union_left)
    · exact Finset.Subset.refl _
  | or f g ih_f ih_g =>
    simp only [subformulas, Finset.mem_union, Finset.mem_singleton] at h
    rcases h with h | h | rfl
    · exact Finset.Subset.trans (ih_f h)
        (Finset.Subset.trans Finset.subset_union_left Finset.subset_union_left)
    · exact Finset.Subset.trans (ih_g h)
        (Finset.Subset.trans Finset.subset_union_right Finset.subset_union_left)
    · exact Finset.Subset.refl _
  | imp f g ih_f ih_g =>
    simp only [subformulas, Finset.mem_union, Finset.mem_singleton] at h
    rcases h with h | h | rfl
    · exact Finset.Subset.trans (ih_f h)
        (Finset.Subset.trans Finset.subset_union_left Finset.subset_union_left)
    · exact Finset.Subset.trans (ih_g h)
        (Finset.Subset.trans Finset.subset_union_right Finset.subset_union_left)
    · exact Finset.Subset.refl _

lemma not_inv  {f φ}   (h : not f ∈ subformulas φ)   : f ∈ subformulas φ :=
  (subformulas_mono h) (self_mem_subformulas f)
lemma and_inv_l {f g φ} (h : and f g ∈ subformulas φ) : f ∈ subformulas φ :=
  (subformulas_mono h) (self_mem_subformulas f)
lemma and_inv_r {f g φ} (h : and f g ∈ subformulas φ) : g ∈ subformulas φ :=
  (subformulas_mono h) (self_mem_subformulas g)
lemma or_inv_l  {f g φ} (h : or f g ∈ subformulas φ)  : f ∈ subformulas φ :=
  (subformulas_mono h) (self_mem_subformulas f)
lemma or_inv_r  {f g φ} (h : or f g ∈ subformulas φ)  : g ∈ subformulas φ :=
  (subformulas_mono h) (self_mem_subformulas g)
lemma imp_inv_l {f g φ} (h : imp f g ∈ subformulas φ) : f ∈ subformulas φ :=
  (subformulas_mono h) (self_mem_subformulas f)
lemma imp_inv_r {f g φ} (h : imp f g ∈ subformulas φ) : g ∈ subformulas φ :=
  (subformulas_mono h) (self_mem_subformulas g)

lemma var_mem_subformulas_iff {x : V} {φ : Formula} :
    var x ∈ subformulas φ ↔ x ∈ varsOf φ := by
  induction φ with
  | var y => simp [subformulas, varsOf]
  | bot   => simp [subformulas, varsOf]
  | not f ih => simp [subformulas, varsOf, Finset.mem_union, ih]
  | and f g ih_f ih_g => simp [subformulas, varsOf, Finset.mem_union, ih_f, ih_g]
  | or  f g ih_f ih_g => simp [subformulas, varsOf, Finset.mem_union, ih_f, ih_g]
  | imp f g ih_f ih_g => simp [subformulas, varsOf, Finset.mem_union, ih_f, ih_g]

/-- L'évaluation ne dépend que des variables de la formule. -/
lemma eval_eq_of_agree (φ : Formula) {M₁ M₂ : V → Bool}
    (h : ∀ x ∈ varsOf φ, M₁ x = M₂ x) : eval M₁ φ = eval M₂ φ := by
  induction φ with
  | var x   => simp [eval, h x (by simp [varsOf])]
  | bot     => simp [eval]
  | not f ih =>
    simp only [eval]
    refine ih fun x hx => h x ?_
    simpa [varsOf] using hx
  | and f g ih_f ih_g =>
    simp only [eval]
    have hf : ∀ x ∈ varsOf f, M₁ x = M₂ x := fun x hx =>
      h x (by simpa [varsOf] using Finset.mem_union_left _ hx)
    have hg : ∀ x ∈ varsOf g, M₁ x = M₂ x := fun x hx =>
      h x (by simpa [varsOf] using Finset.mem_union_right _ hx)
    simp [ih_f hf, ih_g hg]
  | or f g ih_f ih_g =>
    simp only [eval]
    have hf : ∀ x ∈ varsOf f, M₁ x = M₂ x := fun x hx =>
      h x (by simpa [varsOf] using Finset.mem_union_left _ hx)
    have hg : ∀ x ∈ varsOf g, M₁ x = M₂ x := fun x hx =>
      h x (by simpa [varsOf] using Finset.mem_union_right _ hx)
    simp [ih_f hf, ih_g hg]
  | imp f g ih_f ih_g =>
    simp only [eval]
    have hf : ∀ x ∈ varsOf f, M₁ x = M₂ x := fun x hx =>
      h x (by simpa [varsOf] using Finset.mem_union_left _ hx)
    have hg : ∀ x ∈ varsOf g, M₁ x = M₂ x := fun x hx =>
      h x (by simpa [varsOf] using Finset.mem_union_right _ hx)
    simp [ih_f hf, ih_g hg]

/-- Contrainte de Tseitin en un nœud : E(ψ) = op(E(enfants)). -/
def tseitin_at (E : Formula → Bool) : Formula → Prop
| var _   => True
| bot     => E bot = false
| not f   => E (not f) = !E f
| and f g => E (and f g) = (E f && E g)
| or  f g => E (or f g)  = (E f || E g)
| imp f g => E (imp f g) = (!E f || E g)

/-- Lemme clef : les contraintes de Tseitin déterminent univoquement E sur les
sous-formules à partir des variables originales. -/
lemma tseitin_determines_eval (α : Formula) (M : V → Bool) (E : Formula → Bool)
    (hE : ∀ ψ ∈ subformulas α, tseitin_at E ψ)
    (hM : ∀ x ∈ varsOf α, E (var x) = M x) :
    ∀ ψ ∈ subformulas α, E ψ = eval M ψ := by
  induction α with
  | var x =>
    intro ψ hψ; simp [subformulas] at hψ; subst hψ
    simp [eval, hM x (by simp [varsOf])]
  | bot =>
    intro ψ hψ; simp [subformulas] at hψ; subst hψ
    have := hE bot (self_mem_subformulas bot)
    simp [tseitin_at] at this; simp [eval, this]
  | not f ih =>
    have hE_f : ∀ ψ ∈ subformulas f, tseitin_at E ψ :=
      fun ψ hψ => hE ψ (Finset.mem_union_left _ hψ)
    have hM_f : ∀ x ∈ varsOf f, E (var x) = M x :=
      fun x hx => hM x (by simpa [varsOf] using hx)
    have ih' := ih hE_f hM_f
    intro ψ hψ
    simp only [subformulas, Finset.mem_union, Finset.mem_singleton] at hψ
    rcases hψ with hψ | rfl
    · exact ih' ψ hψ
    · have hf   := ih' f (self_mem_subformulas f)
      have hnot := hE (not f) (self_mem_subformulas (not f))
      simp [tseitin_at, eval] at hnot ⊢
      simp [hnot, hf]
  | and f g ih_f ih_g =>
    have hE_f : ∀ ψ ∈ subformulas f, tseitin_at E ψ := fun ψ hψ =>
      hE ψ (Finset.mem_union_left _ (Finset.mem_union_left _ hψ))
    have hE_g : ∀ ψ ∈ subformulas g, tseitin_at E ψ := fun ψ hψ =>
      hE ψ (Finset.mem_union_left _ (Finset.mem_union_right _ hψ))
    have hM_f : ∀ x ∈ varsOf f, E (var x) = M x := fun x hx =>
      hM x (by simpa [varsOf] using Finset.mem_union_left _ hx)
    have hM_g : ∀ x ∈ varsOf g, E (var x) = M x := fun x hx =>
      hM x (by simpa [varsOf] using Finset.mem_union_right _ hx)
    have ih_f' := ih_f hE_f hM_f
    have ih_g' := ih_g hE_g hM_g
    intro ψ hψ
    simp only [subformulas, Finset.mem_union, Finset.mem_singleton] at hψ
    rcases hψ with hψ | hψ | rfl
    · exact ih_f' ψ hψ
    · exact ih_g' ψ hψ
    · have hf   := ih_f' f (self_mem_subformulas f)
      have hg   := ih_g' g (self_mem_subformulas g)
      have hand := hE (and f g) (self_mem_subformulas (and f g))
      simp [tseitin_at, eval] at hand ⊢
      simp [hand, hf, hg]
  | or f g ih_f ih_g =>
    have hE_f : ∀ ψ ∈ subformulas f, tseitin_at E ψ := fun ψ hψ =>
      hE ψ (Finset.mem_union_left _ (Finset.mem_union_left _ hψ))
    have hE_g : ∀ ψ ∈ subformulas g, tseitin_at E ψ := fun ψ hψ =>
      hE ψ (Finset.mem_union_left _ (Finset.mem_union_right _ hψ))
    have hM_f : ∀ x ∈ varsOf f, E (var x) = M x := fun x hx =>
      hM x (by simpa [varsOf] using Finset.mem_union_left _ hx)
    have hM_g : ∀ x ∈ varsOf g, E (var x) = M x := fun x hx =>
      hM x (by simpa [varsOf] using Finset.mem_union_right _ hx)
    have ih_f' := ih_f hE_f hM_f
    have ih_g' := ih_g hE_g hM_g
    intro ψ hψ
    simp only [subformulas, Finset.mem_union, Finset.mem_singleton] at hψ
    rcases hψ with hψ | hψ | rfl
    · exact ih_f' ψ hψ
    · exact ih_g' ψ hψ
    · have hf  := ih_f' f (self_mem_subformulas f)
      have hg  := ih_g' g (self_mem_subformulas g)
      have hor := hE (or f g) (self_mem_subformulas (or f g))
      simp [tseitin_at, eval] at hor ⊢
      simp [hor, hf, hg]
  | imp f g ih_f ih_g =>
    have hE_f : ∀ ψ ∈ subformulas f, tseitin_at E ψ := fun ψ hψ =>
      hE ψ (Finset.mem_union_left _ (Finset.mem_union_left _ hψ))
    have hE_g : ∀ ψ ∈ subformulas g, tseitin_at E ψ := fun ψ hψ =>
      hE ψ (Finset.mem_union_left _ (Finset.mem_union_right _ hψ))
    have hM_f : ∀ x ∈ varsOf f, E (var x) = M x := fun x hx =>
      hM x (by simpa [varsOf] using Finset.mem_union_left _ hx)
    have hM_g : ∀ x ∈ varsOf g, E (var x) = M x := fun x hx =>
      hM x (by simpa [varsOf] using Finset.mem_union_right _ hx)
    have ih_f' := ih_f hE_f hM_f
    have ih_g' := ih_g hE_g hM_g
    intro ψ hψ
    simp only [subformulas, Finset.mem_union, Finset.mem_singleton] at hψ
    rcases hψ with hψ | hψ | rfl
    · exact ih_f' ψ hψ
    · exact ih_g' ψ hψ
    · have hf   := ih_f' f (self_mem_subformulas f)
      have hg   := ih_g' g (self_mem_subformulas g)
      have himp := hE (imp f g) (self_mem_subformulas (imp f g))
      simp [tseitin_at, eval] at himp ⊢
      simp [himp, hf, hg]

end Formula

-- ==========================================================================
-- Types de modèles (ensembles finis)
-- ==========================================================================

open Formula

/-- Variables de Tseitin = sous-formules de φ. -/
abbrev TseitinVar (φ : Formula) : Type := ↥(subformulas φ)
instance (φ : Formula) : Fintype (TseitinVar φ) := inferInstance

abbrev TseitinAssign (φ : Formula) : Type := TseitinVar φ → Bool
instance (φ : Formula) : Fintype (TseitinAssign φ) := inferInstance

/-- Cohérence de Tseitin pour une affectation finie sur les sous-formules. -/
def TseitinConsistent (φ : Formula) (E : TseitinAssign φ) : Prop :=
  (∀ f   (hf : not f   ∈ subformulas φ),
      E ⟨not f, hf⟩ = !E ⟨f, not_inv hf⟩) ∧
  (∀ f g (hf : and f g ∈ subformulas φ),
      E ⟨and f g, hf⟩ = (E ⟨f, and_inv_l hf⟩ && E ⟨g, and_inv_r hf⟩)) ∧
  (∀ f g (hf : or f g  ∈ subformulas φ),
      E ⟨or f g, hf⟩  = (E ⟨f, or_inv_l hf⟩  || E ⟨g, or_inv_r hf⟩)) ∧
  (∀ f g (hf : imp f g ∈ subformulas φ),
      E ⟨imp f g, hf⟩ = (!E ⟨f, imp_inv_l hf⟩ || E ⟨g, imp_inv_r hf⟩)) ∧
  (∀ (hf : bot ∈ subformulas φ),
      E ⟨bot, hf⟩ = false)

/-- Modèles de Tseitin(φ) ∧ e_φ. -/
def TseitinModels (φ : Formula) : Type :=
  {E : TseitinAssign φ // TseitinConsistent φ E ∧
                          E ⟨φ, self_mem_subformulas φ⟩ = true}
instance (φ : Formula) : Fintype (TseitinModels φ) := inferInstance

/-- Affectations sur les variables originales de φ. -/
abbrev VarAssign (φ : Formula) : Type := ↥(varsOf φ) → Bool
instance (φ : Formula) : Fintype (VarAssign φ) := inferInstance

def extendVarAssign (φ : Formula) (M : VarAssign φ) : V → Bool :=
  fun x => if h : x ∈ varsOf φ then M ⟨x, h⟩ else false

def evalVarAssign (φ : Formula) (M : VarAssign φ) : Bool :=
  eval (extendVarAssign φ M) φ

/-- Modèles de φ (sur ses variables propres). -/
def Models (φ : Formula) : Type :=
  {M : VarAssign φ // evalVarAssign φ M = true}
instance (φ : Formula) : Fintype (Models φ) := inferInstance

-- ==========================================================================
-- Extension d'une affectation de Tseitin à toutes les formules
-- ==========================================================================

def extendTseitin (φ : Formula) (E : TseitinAssign φ) : Formula → Bool :=
  fun ψ => if h : ψ ∈ subformulas φ then E ⟨ψ, h⟩ else false

lemma extendTseitin_ok (φ : Formula) (E : TseitinAssign φ)
    (hC : TseitinConsistent φ E) :
    ∀ ψ ∈ subformulas φ, tseitin_at (extendTseitin φ E) ψ := by
  intro ψ hψ
  cases ψ with
  | var x => simp [tseitin_at]
  | bot =>
    simp [tseitin_at, extendTseitin, dif_pos hψ]
    exact hC.2.2.2.2 hψ
  | not f =>
    have hf : f ∈ subformulas φ := not_inv hψ
    simp [tseitin_at, extendTseitin, dif_pos hψ, dif_pos hf]
    exact hC.1 f hψ
  | and f g =>
    have hf : f ∈ subformulas φ := and_inv_l hψ
    have hg : g ∈ subformulas φ := and_inv_r hψ
    simp [tseitin_at, extendTseitin, dif_pos hψ, dif_pos hf, dif_pos hg]
    exact hC.2.1 f g hψ
  | or f g =>
    have hf : f ∈ subformulas φ := or_inv_l hψ
    have hg : g ∈ subformulas φ := or_inv_r hψ
    simp [tseitin_at, extendTseitin, dif_pos hψ, dif_pos hf, dif_pos hg]
    exact hC.2.2.1 f g hψ
  | imp f g =>
    have hf : f ∈ subformulas φ := imp_inv_l hψ
    have hg : g ∈ subformulas φ := imp_inv_r hψ
    simp [tseitin_at, extendTseitin, dif_pos hψ, dif_pos hf, dif_pos hg]
    exact hC.2.2.2.1 f g hψ

-- ==========================================================================
-- Les deux directions de la bijection
-- ==========================================================================

/-- Extension canonique : à tout modèle M de φ on associe E(ψ) = eval M ψ. -/
def forwardE (φ : Formula) (m : Models φ) : TseitinAssign φ :=
  fun ⟨ψ, _⟩ => eval (extendVarAssign φ m.val) ψ

lemma forwardE_consistent (φ : Formula) (m : Models φ) :
    TseitinConsistent φ (forwardE φ m) := by
  refine ⟨?_, ?_, ?_, ?_, ?_⟩
  · intro f hf; simp [forwardE, eval]
  · intro f g hf; simp [forwardE, eval]
  · intro f g hf; simp [forwardE, eval]
  · intro f g hf; simp [forwardE, eval]
  · intro hf;  simp [forwardE, eval]

lemma forwardE_top (φ : Formula) (m : Models φ) :
    forwardE φ m ⟨φ, self_mem_subformulas φ⟩ = true := by
  dsimp [forwardE]
  exact m.prop

def forwardMap (φ : Formula) (m : Models φ) : TseitinModels φ :=
  ⟨forwardE φ m, forwardE_consistent φ m, forwardE_top φ m⟩

/-- Projection : d'un modèle de Tseitin on extrait M(x) = E(var x). -/
def backwardM (φ : Formula) (t : TseitinModels φ) : VarAssign φ :=
  fun ⟨x, hx⟩ => t.val ⟨var x, var_mem_subformulas_iff.mpr hx⟩

lemma backwardM_sat (φ : Formula) (t : TseitinModels φ) :
    evalVarAssign φ (backwardM φ t) = true := by
  let E_ext : Formula → Bool := extendTseitin φ t.val
  let M'    : V → Bool       := extendVarAssign φ (backwardM φ t)
  have hM_agree : ∀ x ∈ varsOf φ, E_ext (var x) = M' x := by
    intro x hx
    dsimp [E_ext, M', backwardM, extendTseitin, extendVarAssign]
    simp [dif_pos (var_mem_subformulas_iff.mpr hx), dif_pos hx]
  have hE_ok : ∀ ψ ∈ subformulas φ, tseitin_at E_ext ψ :=
    extendTseitin_ok φ t.val t.prop.1
  have h_det : ∀ ψ ∈ subformulas φ, E_ext ψ = eval M' ψ :=
    tseitin_determines_eval φ M' E_ext hE_ok hM_agree
  have hφ : E_ext φ = eval M' φ :=
    h_det φ (self_mem_subformulas φ)
  have hEφ : E_ext φ = t.val ⟨φ, self_mem_subformulas φ⟩ := by
    dsimp [E_ext, extendTseitin]
    simp [dif_pos (self_mem_subformulas φ)]
  dsimp [evalVarAssign, M']
  rw [← hφ, hEφ]
  exact t.prop.2

def backwardMap (φ : Formula) (t : TseitinModels φ) : Models φ :=
  ⟨backwardM φ t, backwardM_sat φ t⟩

-- ==========================================================================
-- Preuve que ce sont des bijections inverses l'une de l'autre
-- ==========================================================================

lemma backward_forward (φ : Formula) (m : Models φ) :
    backwardMap φ (forwardMap φ m) = m := by
  apply Subtype.ext
  funext ⟨x, hx⟩
  dsimp [backwardMap, backwardM, forwardMap, forwardE, extendVarAssign]
  simp [eval, dif_pos hx]

lemma forward_backward (φ : Formula) (t : TseitinModels φ) :
    forwardMap φ (backwardMap φ t) = t := by
  apply Subtype.ext
  funext ⟨ψ, hψ⟩
  let E_ext : Formula → Bool := extendTseitin φ t.val
  let M'    : V → Bool       := extendVarAssign φ (backwardM φ t)
  have hM_agree : ∀ x ∈ varsOf φ, E_ext (var x) = M' x := by
    intro x hx
    dsimp [E_ext, M', backwardM, extendTseitin, extendVarAssign]
    simp [dif_pos (var_mem_subformulas_iff.mpr hx), dif_pos hx]
  have hE_ok : ∀ ψ ∈ subformulas φ, tseitin_at E_ext ψ :=
    extendTseitin_ok φ t.val t.prop.1
  have h_det : E_ext ψ = eval M' ψ :=
    hE_ok ψ hψ ▸ (tseitin_determines_eval φ M' E_ext hE_ok hM_agree ψ hψ)
  have h_det' : eval M' ψ = E_ext ψ := h_det.symm
  have hE_val : E_ext ψ = t.val ⟨ψ, hψ⟩ := by
    dsimp [E_ext, extendTseitin]
    simp [dif_pos hψ]
  dsimp [forwardMap, forwardE, M']
  rw [h_det', hE_val]

-- ==========================================================================
-- Théorème principal
-- ==========================================================================

/-- Le nombre de modèles de φ est exactement égal au nombre de modèles de
    Tseitin(φ) ∧ (e_φ). -/
theorem enonce (φ : Formula) :
    Fintype.card (Models φ) = Fintype.card (TseitinModels φ) := by
  let e : Models φ ≃ TseitinModels φ := {
    toFun    := forwardMap φ,
    invFun   := backwardMap φ,
    left_inv := backward_forward φ,
    right_inv := forward_backward φ
  }
  exact Fintype.card_congr e

end Formalization