import Mathlib

/-- Le type ternaire équilibré 𝕋 = {T, 0, 1} avec T = -1. -/
inductive Trit : Type where
  | T : Trit  -- -1
  | Z : Trit  --  0
  | O : Trit  -- +1
  deriving DecidableEq

/-- Négation ternaire : échange T et O, fixe Z. -/
def Trit.neg : Trit → Trit
  | T => O | Z => Z | O => T

/-- Minimum sur l'ordre T < Z < O (conjonction de Kleene forte). -/
def Trit.tmin : Trit → Trit → Trit
  | T, _ => T | _, T => T | Z, _ => Z | _, Z => Z | O, O => O

/-- Maximum sur l'ordre T < Z < O (disjonction de Kleene forte). -/
def Trit.tmax : Trit → Trit → Trit
  | O, _ => O | _, O => O | Z, _ => Z | _, Z => Z | T, T => T

/-- Addition modulo 3 dans 𝕋 (section 4.2 du livre). -/
def Trit.add3 : Trit → Trit → Trit
  | T, T => O | T, Z => T | T, O => Z
  | Z, T => T | Z, Z => Z | Z, O => O
  | O, T => Z | O, Z => O | O, O => T

-- Inégalités entre constructeurs
@[simp] lemma T_ne_Z : Trit.T ≠ Trit.Z := fun h => Trit.noConfusion h
@[simp] lemma T_ne_O : Trit.T ≠ Trit.O := fun h => Trit.noConfusion h
@[simp] lemma Z_ne_T : Trit.Z ≠ Trit.T := fun h => Trit.noConfusion h
@[simp] lemma Z_ne_O : Trit.Z ≠ Trit.O := fun h => Trit.noConfusion h
@[simp] lemma O_ne_T : Trit.O ≠ Trit.T := fun h => Trit.noConfusion h
@[simp] lemma O_ne_Z : Trit.O ≠ Trit.Z := fun h => Trit.noConfusion h

-- Lemmes @[simp] pour neg
@[simp] lemma neg_T : Trit.neg Trit.T = Trit.O := rfl
@[simp] lemma neg_Z : Trit.neg Trit.Z = Trit.Z := rfl
@[simp] lemma neg_O : Trit.neg Trit.O = Trit.T := rfl

-- Lemmes @[simp] pour tmin
@[simp] lemma tmin_T_T : Trit.tmin Trit.T Trit.T = Trit.T := rfl
@[simp] lemma tmin_T_Z : Trit.tmin Trit.T Trit.Z = Trit.T := rfl
@[simp] lemma tmin_T_O : Trit.tmin Trit.T Trit.O = Trit.T := rfl
@[simp] lemma tmin_Z_T : Trit.tmin Trit.Z Trit.T = Trit.T := rfl
@[simp] lemma tmin_Z_Z : Trit.tmin Trit.Z Trit.Z = Trit.Z := rfl
@[simp] lemma tmin_Z_O : Trit.tmin Trit.Z Trit.O = Trit.Z := rfl
@[simp] lemma tmin_O_T : Trit.tmin Trit.O Trit.T = Trit.T := rfl
@[simp] lemma tmin_O_Z : Trit.tmin Trit.O Trit.Z = Trit.Z := rfl
@[simp] lemma tmin_O_O : Trit.tmin Trit.O Trit.O = Trit.O := rfl

-- Lemmes @[simp] pour tmax
@[simp] lemma tmax_T_T : Trit.tmax Trit.T Trit.T = Trit.T := rfl
@[simp] lemma tmax_T_Z : Trit.tmax Trit.T Trit.Z = Trit.Z := rfl
@[simp] lemma tmax_T_O : Trit.tmax Trit.T Trit.O = Trit.O := rfl
@[simp] lemma tmax_Z_T : Trit.tmax Trit.Z Trit.T = Trit.Z := rfl
@[simp] lemma tmax_Z_Z : Trit.tmax Trit.Z Trit.Z = Trit.Z := rfl
@[simp] lemma tmax_Z_O : Trit.tmax Trit.Z Trit.O = Trit.Z := rfl
@[simp] lemma tmax_O_T : Trit.tmax Trit.O Trit.T = Trit.O := rfl
@[simp] lemma tmax_O_Z : Trit.tmax Trit.O Trit.Z = Trit.Z := rfl
@[simp] lemma tmax_O_O : Trit.tmax Trit.O Trit.O = Trit.O := rfl

-- Lemmes @[simp] pour add3
@[simp] lemma add3_T_T : Trit.add3 Trit.T Trit.T = Trit.O := rfl
@[simp] lemma add3_T_Z : Trit.add3 Trit.T Trit.Z = Trit.T := rfl
@[simp] lemma add3_T_O : Trit.add3 Trit.T Trit.O = Trit.Z := rfl
@[simp] lemma add3_Z_T : Trit.add3 Trit.Z Trit.T = Trit.T := rfl
@[simp] lemma add3_Z_Z : Trit.add3 Trit.Z Trit.Z = Trit.Z := rfl
@[simp] lemma add3_Z_O : Trit.add3 Trit.Z Trit.O = Trit.O := rfl
@[simp] lemma add3_O_T : Trit.add3 Trit.O Trit.T = Trit.Z := rfl
@[simp] lemma add3_O_Z : Trit.add3 Trit.O Trit.Z = Trit.O := rfl
@[simp] lemma add3_O_O : Trit.add3 Trit.O Trit.O = Trit.T := rfl

/-- Termes unairs construits sur la base {¬, min, max} avec une variable. -/
inductive UTerm : Type where
  | var : UTerm
  | neg : UTerm → UTerm
  | tmin : UTerm → UTerm → UTerm
  | tmax : UTerm → UTerm → UTerm

@[simp] def UTerm.eval : UTerm → Trit → Trit
  | var, x => x
  | neg t, x => Trit.neg (t.eval x)
  | tmin t₁ t₂, x => Trit.tmin (t₁.eval x) (t₂.eval x)
  | tmax t₁ t₂, x => Trit.tmax (t₁.eval x) (t₂.eval x)

/-- Termes binaires pour montrer que add₃ n'est pas exprimable. -/
inductive BTerm : Type where
  | var1 : BTerm
  | var2 : BTerm
  | neg : BTerm → BTerm
  | tmin : BTerm → BTerm → BTerm
  | tmax : BTerm → BTerm → BTerm

@[simp] def BTerm.eval : BTerm → Trit → Trit → Trit
  | var1, x, _ => x
  | var2, _, y => y
  | neg t, x, y => Trit.neg (t.eval x y)
  | tmin t₁ t₂, x, y => Trit.tmin (t₁.eval x y) (t₂.eval x y)
  | tmax t₁ t₂, x, y => Trit.tmax (t₁.eval x y) (t₂.eval x y)

/-- Une fonction unaire est exprimable s'il existe un terme qui la calcule. -/
def Expressible (f : Trit → Trit) : Prop := ∃ t : UTerm, ∀ x, t.eval x = f x

/-- Une fonction binaire est exprimable s'il existe un terme binaire qui la calcule. -/
def BExpressible (f : Trit → Trit → Trit) : Prop :=
  ∃ t : BTerm, ∀ x y, t.eval x y = f x y

/-- Les quatre fonctions unairs produites par la base. -/
def id_fun : Trit → Trit := fun x => x
def neg_fun : Trit → Trit := Trit.neg
def abs_fun : Trit → Trit := fun x => Trit.tmax x (Trit.neg x)       -- |x|
def neg_abs_fun : Trit → Trit := fun x => Trit.tmin x (Trit.neg x)   -- -|x|

/-- Signature valide : les 4 triplets (f T, f Z, f O) que la base peut produire. -/
def valid_sig (a b c : Trit) : Prop :=
  (a = Trit.T ∧ b = Trit.Z ∧ c = Trit.O) ∨
  (a = Trit.O ∧ b = Trit.Z ∧ c = Trit.T) ∨
  (a = Trit.O ∧ b = Trit.Z ∧ c = Trit.O) ∨
  (a = Trit.T ∧ b = Trit.Z ∧ c = Trit.T)

/-! ### Lemmes de non-nullité -/

lemma neg_ne_Z {a : Trit} (h : a ≠ Trit.Z) : Trit.neg a ≠ Trit.Z := by
  cases a with
  | T => simp
  | Z => exact h
  | O => simp

lemma tmin_ne_Z {a b : Trit} (ha : a ≠ Trit.Z) (hb : b ≠ Trit.Z) :
    Trit.tmin a b ≠ Trit.Z := by
  cases a with
  | T => simp
  | Z => exact ha
  | O =>
    cases b with
    | T => simp
    | Z => exact hb
    | O => simp

lemma tmax_ne_Z {a b : Trit} (ha : a ≠ Trit.Z) (hb : b ≠ Trit.Z) :
    Trit.tmax a b ≠ Trit.Z := by
  cases a with
  | T =>
    cases b with
    | T => simp
    | Z => simp
    | O => simp
  | Z => simp
  | O => exact ha

/-! ### Invariants -/

/-- Premier invariant : toute fonction exprimable préserve le zéro. -/
lemma eval_preserves_zero (t : UTerm) : t.eval Trit.Z = Trit.Z := by
  induction t with
  | var => simp
  | neg t ih => simp [ih]
  | tmin t₁ t₂ ih₁ ih₂ => simp [ih₁, ih₂]
  | tmax t₁ t₂ ih₁ ih₂ => simp [ih₁, ih₂]

/-- Second invariant : toute fonction exprimable préserve le fragment booléen {T, O}. -/
lemma eval_preserves_bool (t : UTerm) (x : Trit) (hx : x ≠ Trit.Z) :
    t.eval x ≠ Trit.Z := by
  induction t generalizing x with
  | var => exact hx
  | neg t ih =>
    apply neg_ne_Z
    exact ih x hx
  | tmin t₁ t₂ ih₁ ih₂ =>
    apply tmin_ne_Z
    · exact ih₁ x hx
    · exact ih₂ x hx
  | tmax t₁ t₂ ih₁ ih₂ =>
    apply tmax_ne_Z
    · exact ih₁ x hx
    · exact ih₂ x hx

lemma beval_preserves_bool (t : BTerm) (x y : Trit)
    (hx : x ≠ Trit.Z) (hy : y ≠ Trit.Z) : t.eval x y ≠ Trit.Z := by
  induction t generalizing x y with
  | var1 => exact hx
  | var2 => exact hy
  | neg t ih =>
    apply neg_ne_Z
    exact ih x y hx hy
  | tmin t₁ t₂ ih₁ ih₂ =>
    apply tmin_ne_Z
    · exact ih₁ x y hx hy
    · exact ih₂ x y hx hy
  | tmax t₁ t₂ ih₁ ih₂ =>
    apply tmax_ne_Z
    · exact ih₁ x y hx hy
    · exact ih₂ x y hx hy

/-! ### Clôture des signatures -/

lemma neg_sig_closed (a b c : Trit) (h : valid_sig a b c) :
    valid_sig (Trit.neg a) (Trit.neg b) (Trit.neg c) := by
  rcases h with ⟨ha, hb, hc⟩ | ⟨ha, hb, hc⟩ | ⟨ha, hb, hc⟩ | ⟨ha, hb, hc⟩
  · right; left; simp [ha, hb, hc]
  · left; simp [ha, hb, hc]
  · right; right; right; simp [ha, hb, hc]
  · right; right; left; simp [ha, hb, hc]

lemma tmin_sig_closed (a₁ b₁ c₁ a₂ b₂ c₂ : Trit)
    (h₁ : valid_sig a₁ b₁ c₁) (h₂ : valid_sig a₂ b₂ c₂) :
    valid_sig (Trit.tmin a₁ a₂) (Trit.tmin b₁ b₂) (Trit.tmin c₁ c₂) := by
  rcases h₁ with ⟨ha₁, hb₁, hc₁⟩ | ⟨ha₁, hb₁, hc₁⟩ | ⟨ha₁, hb₁, hc₁⟩ | ⟨ha₁, hb₁, hc₁⟩ <;>
    rcases h₂ with ⟨ha₂, hb₂, hc₂⟩ | ⟨ha₂, hb₂, hc₂⟩ | ⟨ha₂, hb₂, hc₂⟩ | ⟨ha₂, hb₂, hc₂⟩ <;>
      simp [ha₁, hb₁, hc₁, ha₂, hb₂, hc₂]

lemma tmax_sig_closed (a₁ b₁ c₁ a₂ b₂ c₂ : Trit)
    (h₁ : valid_sig a₁ b₁ c₁) (h₂ : valid_sig a₂ b₂ c₂) :
    valid_sig (Trit.tmax a₁ a₂) (Trit.tmax b₁ b₂) (Trit.tmax c₁ c₂) := by
  rcases h₁ with ⟨ha₁, hb₁, hc₁⟩ | ⟨ha₁, hb₁, hc₁⟩ | ⟨ha₁, hb₁, hc₁⟩ | ⟨ha₁, hb₁, hc₁⟩ <;>
    rcases h₂ with ⟨ha₂, hb₂, hc₂⟩ | ⟨ha₂, hb₂, hc₂⟩ | ⟨ha₂, hb₂, hc₂⟩ | ⟨ha₂, hb₂, hc₂⟩ <;>
      simp [ha₁, hb₁, hc₁, ha₂, hb₂, hc₂]

/-- Tout terme unaire a sa signature parmi les 4 valides.
Preuve syntaxique par récurrence sur le terme. -/
lemma sig_valid (t : UTerm) : valid_sig (t.eval Trit.T) (t.eval Trit.Z) (t.eval Trit.O) := by
  induction t with
  | var => simp [valid_sig]
  | neg t ih =>
    exact neg_sig_closed _ _ _ ih
  | tmin t₁ t₂ ih₁ ih₂ =>
    exact tmin_sig_closed _ _ _ _ _ _ ih₁ ih₂
  | tmax t₁ t₂ ih₁ ih₂ =>
    exact tmax_sig_closed _ _ _ _ _ _ ih₁ ih₂

/-! ### Théorèmes principaux -/

/-- La constante O (ou T) n'est pas exprimable, donc la base n'est pas
fonctionnellement complète sur 𝕋. -/
theorem incomplete : ∃ f : Trit → Trit, ¬ Expressible f := by
  use fun _ => Trit.O
  intro ⟨t, ht⟩
  have hz := eval_preserves_zero t
  have hO : t.eval Trit.Z = Trit.O := ht Trit.Z
  rw [hO] at hz
  cases hz

/-- Pour n=1, exactement 4 fonctions sur 27 sont exprimables :
   x, ¬x, |x| = max(x,¬x), -|x| = min(x,¬x). -/
theorem exactly_four (f : Trit → Trit) :
    Expressible f ↔
    f = id_fun ∨ f = neg_fun ∨ f = abs_fun ∨ f = neg_abs_fun := by
  constructor
  · intro ⟨t, ht⟩
    have h := sig_valid t
    have hT : t.eval Trit.T = f Trit.T := ht Trit.T
    have hZ : t.eval Trit.Z = f Trit.Z := ht Trit.Z
    have hO : t.eval Trit.O = f Trit.O := ht Trit.O
    rw [hT, hZ, hO] at h
    rcases h with ⟨h₁, h₂, h₃⟩ | ⟨h₁, h₂, h₃⟩ | ⟨h₁, h₂, h₃⟩ | ⟨h₁, h₂, h₃⟩
    · left
      funext x
      cases x with
      | T => exact h₁
      | Z => exact h₂
      | O => exact h₃
    · right; left
      funext x
      cases x with
      | T => exact h₁
      | Z => exact h₂
      | O => exact h₃
    · right; right; left
      funext x
      cases x with
      | T => exact h₁
      | Z => exact h₂
      | O => exact h₃
    · right; right; right
      funext x
      cases x with
      | T => exact h₁
      | Z => exact h₂
      | O => exact h₃
  · rintro (h | h | h | h)
    · rw [h]; exact ⟨UTerm.var, fun x => rfl⟩
    · rw [h]; exact ⟨UTerm.neg UTerm.var, fun x => rfl⟩
    · rw [h]; exact ⟨UTerm.tmax UTerm.var (UTerm.neg UTerm.var), fun x => rfl⟩
    · rw [h]; exact ⟨UTerm.tmin UTerm.var (UTerm.neg UTerm.var), fun x => rfl⟩

/-- Complétude sur le fragment booléen {T, O} pour les fonctions unaires. -/
theorem bool_complete_unary (f : Trit → Trit)
    (hT : f Trit.T ≠ Trit.Z) (hO : f Trit.O ≠ Trit.Z) :
    ∃ t : UTerm, t.eval Trit.T = f Trit.T ∧ t.eval Trit.O = f Trit.O := by
  have hfT : f Trit.T = Trit.T ∨ f Trit.T = Trit.O := by
    cases h : f Trit.T with
    | T => left; exact h
    | Z => exact absurd h hT
    | O => right; exact h
  have hfO : f Trit.O = Trit.T ∨ f Trit.O = Trit.O := by
    cases h : f Trit.O with
    | T => left; exact h
    | Z => exact absurd h hO
    | O => right; exact h
  rcases hfT with h₁ | h₁ <;> rcases hfO with h₂ | h₂
  · -- (T,T) : constante T sur {T,O} = min(x, neg x)
    refine ⟨UTerm.tmin UTerm.var (UTerm.neg UTerm.var), ?_, ?_⟩
    · simp [h₁]
    · simp [h₂]
  · -- (T,O) : identité
    refine ⟨UTerm.var, ?_, ?_⟩
    · simp [h₁]
    · simp [h₂]
  · -- (O,T) : négation
    refine ⟨UTerm.neg UTerm.var, ?_, ?_⟩
    · simp [h₁]
    · simp [h₂]
  · -- (O,O) : constante O sur {T,O} = max(x, neg x)
    refine ⟨UTerm.tmax UTerm.var (UTerm.neg UTerm.var), ?_, ?_⟩
    · simp [h₁]
    · simp [h₂]

/-- La somme modulo 3 n'est pas exprimable : T +₃ O = Z ∉ {T, O},
ce qui viole l'invariant de préservation du fragment booléen.
« Le zéro est le vrai prix du ternaire. » -/
theorem add3_not_expressible : ¬ BExpressible Trit.add3 := by
  intro ⟨t, ht⟩
  have hne := beval_preserves_bool t Trit.T Trit.O T_ne_Z O_ne_Z
  have hval : t.eval Trit.T Trit.O = Trit.Z := by
    rw [ht Trit.T Trit.O]
    rfl
  exact hne hval

/-- Théorème d'universalité (chapitre 4) :
1. La base {¬, min, max} n'est pas fonctionnellement complète sur 𝕋.
2. Elle est complète sur le fragment booléen {T, O} (fonctions unaires).
3. Pour n=1, exactement 4 fonctions sur 27 sont exprimables.
4. La somme modulo 3 n'est pas exprimable : le zéro est le prix du ternaire. -/
theorem enonce :
    (∃ f : Trit → Trit, ¬ Expressible f) ∧
    (∀ f : Trit → Trit, f Trit.T ≠ Trit.Z → f Trit.O ≠ Trit.Z →
      ∃ t : UTerm, t.eval Trit.T = f Trit.T ∧ t.eval Trit.O = f Trit.O) ∧
    (∀ f : Trit → Trit, Expressible f ↔
      f = id_fun ∨ f = neg_fun ∨ f = abs_fun ∨ f = neg_abs_fun) ∧
    (¬ BExpressible Trit.add3) :=
  ⟨incomplete, bool_complete_unary, exactly_four, add3_not_expressible⟩