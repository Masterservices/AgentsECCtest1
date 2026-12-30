import Mathlib

/-!
# Lambda-calcul simplement typé : Préservation du type par réduction β

Formalisation du Théorème 2.9 et des Définitions 2.10–2.11 du livre
« Du Lambda-calcul aux Preuves et à SAT », chapitre 2.
On utilise des indices de de Bruijn pour les variables.
-/

/-- Types du lambda-calcul simplement typé -/
inductive Ty where
  | base : String → Ty
  | arrow : Ty → Ty → Ty
  deriving DecidableEq

/-- Termes avec indices de de Bruijn -/
inductive Tm where
  | var : Nat → Tm
  | lam : Ty → Tm → Tm
  | app : Tm → Tm → Tm
  deriving DecidableEq

/-- Lifting : incrémente les indices ≥ cutoff dans un terme -/
def Tm.liftFrom (cutoff : Nat) : Tm → Tm
  | var n => if cutoff ≤ n then var (n + 1) else var n
  | lam A t => lam A (t.liftFrom (cutoff + 1))
  | app t u => app (t.liftFrom cutoff) (u.liftFrom cutoff)

/-- Substitution : t.subst k s remplace var k par s et contracte les indices > k -/
def Tm.subst (k : Nat) (s : Tm) : Tm → Tm
  | var n => if n = k then s else if k < n then var (n - 1) else var n
  | lam A t => lam A (t.subst (k + 1) (s.liftFrom 0))
  | app t u => app (t.subst k s) (u.subst k s)

/-- Contexte de typage : fonction indice → Option type -/
abbrev Ctx := Nat → Option Ty

/-- Insertion d'un type à la position k (décale les indices ≥ k) -/
def Ctx.insert (Γ : Ctx) (k : Nat) (U : Ty) : Ctx :=
  fun n => if n < k then Γ n else if n = k then some U else Γ (n - 1)

@[simp] theorem Ctx.insert_apply (Γ : Ctx) (k n : Nat) (U : Ty) :
    Ctx.insert Γ k U n = if n < k then Γ n else if n = k then some U else Γ (n - 1) := rfl

/-- Jugement de typage Γ ⊢ t : T -/
inductive HasType : Ctx → Tm → Ty → Prop where
  | var {Γ n T} : Γ n = some T → HasType Γ (Tm.var n) T
  | lam {Γ A M B} : HasType (Ctx.insert Γ 0 A) M B → HasType Γ (Tm.lam A M) (Ty.arrow A B)
  | app {Γ M N A B} : HasType Γ M (Ty.arrow A B) → HasType Γ N A → HasType Γ (Tm.app M N) B

/-- Réduction β en un pas -/
inductive Beta : Tm → Tm → Prop where
  | base {A : Ty} {t s : Tm} : Beta (Tm.app (Tm.lam A t) s) (t.subst 0 s)
  | app_left {t t' s : Tm} : Beta t t' → Beta (Tm.app t s) (Tm.app t' s)
  | app_right {t s s' : Tm} : Beta s s' → Beta (Tm.app t s) (Tm.app t s')
  | lam_ctx {A : Ty} {t t' : Tm} : Beta t t' → Beta (Tm.lam A t) (Tm.lam A t')

/-- Définition 2.10 : Taille-arbre -/
def Tm.treeSize : Tm → Nat
  | var _ => 1
  | lam _ t => 1 + t.treeSize
  | app t u => 1 + t.treeSize + u.treeSize

/-- Ensemble des sous-termes d'un terme -/
def Tm.subterms : Tm → Finset Tm
  | var n => {var n}
  | lam A t => {lam A t} ∪ t.subterms
  | app t u => {app t u} ∪ t.subterms ∪ u.subterms

/-- Définition 2.11 : Taille-DAG (nombre de sous-termes distincts, partage maximal) -/
def Tm.dagSize (t : Tm) : Nat := t.subterms.card

/-! ## Lemme de commutation des insertions de contexte -/

theorem Ctx.insert_insert (Γ : Ctx) (k : Nat) (U V : Ty) :
    Ctx.insert (Ctx.insert Γ k U) 0 V = Ctx.insert (Ctx.insert Γ 0 V) (k + 1) U := by
  ext n
  simp only [Ctx.insert_apply, Nat.not_lt_zero, ↓reduceIte]
  by_cases h0 : n = 0
  · subst h0; simp
  · have hn : n > 0 := Nat.pos_of_ne_zero h0
    simp [h0]
    by_cases hk : n - 1 < k
    · have hnk : n < k + 1 := by omega
      simp [hk, hnk]
    · by_cases hk' : n - 1 = k
      · have heq : n = k + 1 := by omega
        subst heq
        simp [Ctx.insert_apply, Nat.lt_irrefl]
      · have h1 : k < n - 1 := by omega
        have h2 : k + 1 < n := by omega
        simp [hk, hk', h1, h2]

/-! ## Lemme de weakening (affaiblissement) -/

theorem weaken_type : ∀ (Γ : Ctx) (t : Tm) (T : Ty),
    HasType Γ t T → ∀ (k : Nat) (U : Ty), HasType (Ctx.insert Γ k U) (t.liftFrom k) T := by
  intro Γ t T ht
  induction t generalizing Γ T with
  | var n =>
    intro k U
    cases ht with | var hΓ =>
    dsimp [Tm.liftFrom]
    split
    · rename_i hkn
      apply HasType.var
      simp [Ctx.insert_apply, hkn]
      have h1 : ¬(n + 1 < k) := by omega
      have h2 : n + 1 ≠ k := by omega
      simp [h1, h2, Ctx.insert_apply] at hΓ ⊢
      have h3 : n + 1 - 1 = n := by omega
      rw [h3]
      exact hΓ
    · rename_i hkn
      apply HasType.var
      simp [Ctx.insert_apply, hkn]
      exact hΓ
  | lam A M ih =>
    intro k U
    cases ht with | lam hM =>
    dsimp [Tm.liftFrom]
    apply HasType.lam
    rw [Ctx.insert_insert]
    exact ih (Ctx.insert Γ 0 A) _ hM (k + 1) U
  | app M N ihM ihN =>
    intro k U
    cases ht with | app hM hN =>
    dsimp [Tm.liftFrom]
    apply HasType.app
    · exact ihM _ _ hM k U
    · exact ihN _ _ hN k U

/-! ## Lemme de substitution (Théorème 2.8) -/

theorem subst_type (U : Ty) : ∀ (Γ : Ctx) (k : Nat) (t : Tm) (T : Ty) (s : Tm),
    HasType (Ctx.insert Γ k U) t T → HasType Γ s U → HasType Γ (t.subst k s) T := by
  intro Γ k t T s ht hs
  induction t generalizing Γ k T s with
  | var n =>
    cases ht with | var hΓ =>
    unfold Tm.subst
    split
    · rename_i hnk
      subst hnk
      simp only [↓reduceIte] at hΓ
      cases hΓ
      exact hs
    · rename_i hnk
      split
      · rename_i hkn
        apply HasType.var
        have hlt : ¬(n < k) := by omega
        simp [hlt, hnk, Ctx.insert_apply] at hΓ
        simp [hnk, hkn, Ctx.insert_apply]
        exact hΓ
      · rename_i hkn
        apply HasType.var
        have hlt : n < k := by omega
        simp [hlt, hnk, Ctx.insert_apply] at hΓ
        simp [hnk, hkn, Ctx.insert_apply]
        exact hΓ
  | lam A M ih =>
    cases ht with | lam hM =>
    unfold Tm.subst
    apply HasType.lam
    rw [Ctx.insert_insert] at hM
    have hs' : HasType (Ctx.insert Γ 0 A) (s.liftFrom 0) U :=
      weaken_type Γ s U hs 0 A
    exact ih (Ctx.insert Γ 0 A) (k + 1) _ (s.liftFrom 0) hM hs'
  | app M N ihM ihN =>
    cases ht with | app hM hN =>
    unfold Tm.subst
    apply HasType.app
    · exact ihM _ _ _ hM hs
    · exact ihN _ _ _ hN hs

/-! ## Théorème 2.9 : Préservation du type par réduction β -/

/-- Théorème 2.9 : Si Γ ⊢ M : A et M →β N, alors Γ ⊢ N : A -/
theorem enonce (Γ : Ctx) (M N : Tm) (A : Ty)
    (hM : HasType Γ M A) (hβ : Beta M N) : HasType Γ N A := by
  induction hβ generalizing Γ A with
  | base =>
    cases hM with
    | app hMf hMs =>
      cases hMf with
      | lam hMt =>
        exact subst_type _ Γ 0 _ _ _ hMt hMs
  | app_left _ _ _ _ ih =>
    cases hM with
    | app hMt hMs =>
      apply HasType.app
      · exact ih Γ _ hMt
      · exact hMs
  | app_right _ _ _ _ ih =>
    cases hM with
    | app hMt hMs =>
      apply HasType.app
      · exact hMt
      · exact ih Γ _ hMs
  | lam_ctx _ _ _ _ ih =>
    cases hM with
    | lam hMt =>
      apply HasType.lam
      exact ih (Ctx.insert Γ 0 _) _ hMt