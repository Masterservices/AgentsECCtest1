import Mathlib

inductive Lam : Type
| var : String → Lam
| app : Lam → Lam → Lam
| lam : String → Lam → Lam

inductive LetTerm : Type
| var : String → LetTerm
| app : LetTerm → LetTerm → LetTerm
| lam : String → LetTerm → LetTerm
| letE : String → LetTerm → LetTerm → LetTerm

def Lam.fv : Lam → Set String
| var y => {y}
| app m n => m.fv ∪ n.fv
| lam y m => m.fv \ {y}

def LetTerm.fv : LetTerm → Set String
| var y => {y}
| app m n => m.fv ∪ n.fv
| lam y m => m.fv \ {y}
| letE y m n => (n.fv \ {y}) ∪ m.fv

def Lam.subst (x : String) (u : Lam) : Lam → Lam
| var y => if y = x then u else var y
| app m n => app (m.subst x u) (n.subst x u)
| lam y m => if y = x then lam y m else lam y (m.subst x u)

def LetTerm.floor : LetTerm → Lam
| var y => Lam.var y
| app m n => Lam.app m.floor n.floor
| lam y m => Lam.lam y m.floor
| letE x u g => g.floor.subst x u.floor

inductive Beta : Lam → Lam → Prop
| beta (x : String) (g u : Lam) : Beta (Lam.app (Lam.lam x g) u) (g.subst x u)
| appL (m m' n : Lam) : Beta m m' → Beta (Lam.app m n) (Lam.app m' n)
| appR (m n n' : Lam) : Beta n n' → Beta (Lam.app m n) (Lam.app m n')
| lam (x : String) (m m' : Lam) : Beta m m' → Beta (Lam.lam x m) (Lam.lam x m')

inductive BetaStar : Lam → Lam → Prop
| refl (m : Lam) : BetaStar m m
| trans (m n k : Lam) : Beta m n → BetaStar n k → BetaStar m k

lemma BetaStar.one {m n : Lam} (h : Beta m n) : BetaStar m n :=
  BetaStar.trans m n n h (BetaStar.refl n)

inductive LetRed : LetTerm → LetTerm → Prop
| beta_graph (x : String) (g u : LetTerm) :
    LetRed (LetTerm.app (LetTerm.lam x g) u) (LetTerm.letE x u g)
| let_app (x : String) (u g v : LetTerm) :
    x ∉ v.fv → LetRed (LetTerm.app (LetTerm.letE x u g) v) (LetTerm.letE x u (LetTerm.app g v))
| app_let (x : String) (v u g : LetTerm) :
    x ∉ v.fv → LetRed (LetTerm.app v (LetTerm.letE x u g)) (LetTerm.letE x u (LetTerm.app v g))
| let_lam (x : String) (u g : LetTerm) (y : String) :
    y ≠ x → y ∉ u.fv → LetRed (LetTerm.letE x u (LetTerm.lam y g)) (LetTerm.lam y (LetTerm.letE x u g))
| let_var (x : String) (u : LetTerm) :
    LetRed (LetTerm.letE x u (LetTerm.var x)) u
| let_drop (x : String) (u v : LetTerm) :
    x ∉ v.fv → LetRed (LetTerm.letE x u v) v

lemma Lam.subst_eq_of_not_mem_fv {m : Lam} {x : String} {u : Lam} (h : x ∉ m.fv) :
  m.subst x u = m := by
  induction m with
  | var y =>
    simp [Lam.subst, Lam.fv] at h ⊢
    by_cases hy : y = x
    · subst hy; simp at h
    · simp [hy]
  | app m1 m2 ih1 ih2 =>
    simp [Lam.subst, Lam.fv] at h ⊢
    have h1 : x ∉ m1.fv := fun hx => h (Or.inl hx)
    have h2 : x ∉ m2.fv := fun hx => h (Or.inr hx)
    simp [ih1 h1, ih2 h2]
  | lam y m ih =>
    simp [Lam.subst, Lam.fv] at h ⊢
    by_cases hy : y = x
    · simp [hy]
    · simp [hy]
      have hm : x ∉ m.fv := fun hx => h ⟨hx, hy⟩
      simp [ih hm]

lemma Lam.not_mem_fv_subst {N M : Lam} {x y : String}
  (hxy : x ≠ y) (hN : x ∉ N.fv) (hM : x ∉ M.fv) :
  x ∉ (N.subst y M).fv := by
  induction N generalizing x y with
  | var z =>
    simp only [Lam.subst]
    split_ifs with hzy
    · subst hzy; exact hM
    · simp only [Lam.fv]
      intro h
      exact hN h
  | app N1 N2 ih1 ih2 =>
    simp only [Lam.subst, Lam.fv]
    intro h
    rcases h with h | h
    · exact ih1 hxy (fun hx => hN (Or.inl hx)) hM h
    · exact ih2 hxy (fun hx => hN (Or.inr hx)) hM h
  | lam z N1 ih =>
    simp only [Lam.subst]
    split_ifs with hzy
    · subst hzy; simp only [Lam.fv]; exact hN
    · simp only [Lam.fv]
      by_cases hxz : x = z
      · subst hxz; simp
      · have hN1 : x ∉ N1.fv := fun hx => hN ⟨hx, hxz⟩
        intro h2
        exact ih hxy hN1 hM h2.1

lemma Lam.not_mem_fv_subst_self {N M : Lam} {y : String} (hM : y ∉ M.fv) :
  y ∉ (N.subst y M).fv := by
  induction N with
  | var z =>
    simp only [Lam.subst]
    split_ifs with hzy
    · subst hzy; exact hM
    · simp only [Lam.fv]
      intro h
      exact hzy h.symm
  | app N1 N2 ih1 ih2 =>
    simp only [Lam.subst, Lam.fv]
    intro h
    rcases h with h | h
    · exact ih1 hM h
    · exact ih2 hM h
  | lam z N1 ih =>
    simp only [Lam.subst]
    split_ifs with hzy
    · subst hzy; simp [Lam.fv]
    · simp only [Lam.fv]
      intro h
      exact ih hM h.1

lemma LetTerm.not_mem_fv_floor (g : LetTerm) {x : String} (h : x ∉ g.fv) :
  x ∉ g.floor.fv := by
  induction g generalizing x with
  | var y =>
    simp [LetTerm.floor, Lam.fv, LetTerm.fv] at h ⊢
    exact h
  | app g1 g2 ih1 ih2 =>
    simp [LetTerm.floor, Lam.fv, LetTerm.fv] at h ⊢
    have h1 : x ∉ g1.fv := fun hx => h (Or.inl hx)
    have h2 : x ∉ g2.fv := fun hx => h (Or.inr hx)
    simp [ih1 h1, ih2 h2]
  | lam y g1 ih =>
    simp [LetTerm.floor, Lam.fv, LetTerm.fv] at h ⊢
    by_cases hxy : x = y
    · subst hxy; simp
    · have h1 : x ∉ g1.fv := fun hx => h ⟨hx, hxy⟩
      have h1' : x ∉ g1.floor.fv := ih h1
      intro h2; exact h1' h2.1
  | letE y g1 g2 ih1 ih2 =>
    simp [LetTerm.floor, Lam.fv, LetTerm.fv] at h ⊢
    have hg1 : x ∉ g1.fv := fun hx => h (Or.inr hx)
    have hg1' : x ∉ g1.floor.fv := ih1 hg1
    by_cases hxy : x = y
    · subst hxy
      exact Lam.not_mem_fv_subst_self hg1'
    · have hg2 : x ∉ g2.fv := fun hx => h (Or.inl ⟨hx, hxy⟩)
      have hg2' : x ∉ g2.floor.fv := ih2 hg2
      exact Lam.not_mem_fv_subst hxy hg2' hg1'

lemma LetTerm.floor_subst_of_not_mem_fv {g : LetTerm} {x : String} {u : Lam}
  (h : x ∉ g.fv) : g.floor.subst x u = g.floor := by
  exact Lam.subst_eq_of_not_mem_fv (LetTerm.not_mem_fv_floor g h)

theorem enonce (g g' : LetTerm) (h : LetRed g g') : BetaStar g.floor g'.floor := by
  cases h with
  | beta_graph x g1 u =>
    simp only [LetTerm.floor]
    exact BetaStar.one (Beta.beta x g1.floor u.floor)
  | let_app x u g1 v hx =>
    simp only [LetTerm.floor, Lam.subst]
    rw [LetTerm.floor_subst_of_not_mem_fv hx]
    exact BetaStar.refl _
  | app_let x v u g1 hx =>
    simp only [LetTerm.floor, Lam.subst]
    rw [LetTerm.floor_subst_of_not_mem_fv hx]
    exact BetaStar.refl _
  | let_lam x u g1 y hxy hyu =>
    simp only [LetTerm.floor, Lam.subst]
    rw [if_neg hxy]
    exact BetaStar.refl _
  | let_var x u =>
    simp only [LetTerm.floor, Lam.subst]
    rw [if_pos rfl]
    exact BetaStar.refl _
  | let_drop x u v hx =>
    simp only [LetTerm.floor, Lam.subst]
    rw [LetTerm.floor_subst_of_not_mem_fv hx]
    exact BetaStar.refl _