import Mathlib

set_option linter.unusedSimpArgs false

inductive Term : Type where
  | var : String → Term
  | abs : String → Term → Term
  | app : Term → Term → Term

def subst (x : String) (N : Term) : Term → Term
  | Term.var y => if y = x then N else Term.var y
  | Term.abs y P => if y = x then Term.abs y P else Term.abs y (subst x N P)
  | Term.app P Q => Term.app (subst x N P) (subst x N Q)

@[simp] lemma subst_var_eq (x : String) (N : Term) (y : String) :
  subst x N (Term.var y) = if y = x then N else Term.var y := rfl

@[simp] lemma subst_abs_eq (x : String) (N : Term) (y : String) (P : Term) :
  subst x N (Term.abs y P) = if y = x then Term.abs y P else Term.abs y (subst x N P) := rfl

@[simp] lemma subst_app_eq (x : String) (N : Term) (P Q : Term) :
  subst x N (Term.app P Q) = Term.app (subst x N P) (subst x N Q) := rfl

def freeVars : Term → Finset String
  | Term.var x => {x}
  | Term.abs x P => freeVars P \ {x}
  | Term.app P Q => freeVars P ∪ freeVars Q

inductive Par : Term → Term → Prop where
  | var (x : String) : Par (Term.var x) (Term.var x)
  | abs (y : String) {P P' : Term} : Par P P' → Par (Term.abs y P) (Term.abs y P')
  | app {P P' Q Q' : Term} : Par P P' → Par Q Q' → Par (Term.app P Q) (Term.app P' Q')
  | beta (y : String) {P P' Q Q' : Term} : Par P P' → Par Q Q' →
      Par (Term.app (Term.abs y P) Q) (subst y Q' P')

def FreshFor (x : String) (N N' : Term) : Term → Prop
  | Term.var _ => True
  | Term.abs y P => y ≠ x ∧ y ∉ freeVars N ∧ y ∉ freeVars N' ∧ FreshFor x N N' P
  | Term.app P Q => FreshFor x N N' P ∧ FreshFor x N N' Q

def noAbsBind (x : String) : Term → Prop
  | Term.var _ => True
  | Term.abs y P => y ≠ x ∧ noAbsBind x P
  | Term.app P Q => noAbsBind x P ∧ noAbsBind x Q

lemma subst_noAbsBind (y x : String) (Q' P' : Term) :
    noAbsBind x P' → noAbsBind x Q' → noAbsBind x (subst y Q' P') := by
  intro hP hQ
  induction P' with
  | var z =>
    by_cases h : z = y
    · subst h; simpa [subst_var_eq] using hQ
    · simpa [subst_var_eq, h]
  | abs z R ih =>
    have h1 : z ≠ x := hP.1
    have h2 : noAbsBind x R := hP.2
    by_cases h : z = y
    · subst h; simpa [subst_abs_eq] using ⟨h1, h2⟩
    · simpa [subst_abs_eq, h] using ⟨h1, ih h2 hQ⟩
  | app P Q ihP ihQ =>
    simpa [subst_app_eq] using ⟨ihP hP.1 hQ, ihQ hP.2 hQ⟩

lemma par_noAbsBind {x : String} {M M' : Term} :
    Par M M' → noAbsBind x M → noAbsBind x M' := by
  intro h
  induction h with
  | var y => exact id
  | abs y P P' hP ih =>
    intro h1
    exact ⟨h1.1, ih h1.2⟩
  | app P P' Q Q' hP hQ ihP ihQ =>
    intro h1
    exact ⟨ihP h1.1, ihQ h1.2⟩
  | beta y P P' Q Q' hP hQ ihP ihQ =>
    intro h1
    have hP_nab : noAbsBind x P := h1.1.2
    have hQ_nab : noAbsBind x Q := h1.2
    exact subst_noAbsBind y x Q' P' (ihP hP_nab) (ihQ hQ_nab)

lemma freshFor_noAbsBind (x : String) (N N' : Term) :
    ∀ M, FreshFor x N N' M → noAbsBind x M
  | Term.var y, _ => True.intro
  | Term.abs y P, h =>
    ⟨h.1, freshFor_noAbsBind x N N' P h.2.2.2⟩
  | Term.app P Q, h =>
    ⟨freshFor_noAbsBind x N N' P h.1, freshFor_noAbsBind x N N' Q h.2⟩

lemma subst_notFree (y : String) (N : Term) : ∀ M, y ∉ freeVars M → subst y N M = M
  | Term.var z => by
    intro h
    have hz : z ≠ y := by
      intro hz; subst hz
      exact h (by simp [freeVars])
    simpa [subst_var_eq, hz]
  | Term.abs z P => by
    intro h
    by_cases hz : z = y
    · subst hz; simp [subst_abs_eq, freeVars]
    · have hP : y ∉ freeVars P := by
        intro hP
        have : y ∈ freeVars P \ {z} := by
          simp only [Finset.mem_sdiff, Finset.mem_singleton]
          exact ⟨hP, hz.symm⟩
        exact h this
      simpa [subst_abs_eq, hz, subst_notFree y N P hP]
  | Term.app P Q => by
    intro h
    have hP : y ∉ freeVars P := by
      intro hP; exact h (Finset.mem_union_left _ hP)
    have hQ : y ∉ freeVars Q := by
      intro hQ; exact h (Finset.mem_union_right _ hQ)
    simpa [subst_app_eq, subst_notFree y N P hP, subst_notFree y N Q hQ]

lemma subst_comm (x y : String) (N' Q' P' : Term)
    (hxy : y ≠ x) (hyN' : y ∉ freeVars N') (hnab : noAbsBind x P') :
    subst y (subst x N' Q') (subst x N' P') = subst x N' (subst y Q' P') := by
  induction P' with
  | var z =>
    by_cases hzx : z = x
    · subst hzx
      simp only [subst_var_eq, if_pos rfl]
      have hxy' : x ≠ y := hxy.symm
      simp only [subst_var_eq, if_neg hxy']
      rw [subst_notFree y (subst x N' Q') N' hyN']
    · by_cases hzy : z = y
      · subst hzy
        simp only [subst_var_eq, if_pos rfl, if_neg hzx, if_neg hxy]
      · simp only [subst_var_eq, if_neg hzx, if_neg hzy]
  | abs z R ih =>
    have hzx : z ≠ x := hnab.1
    have hnabR : noAbsBind x R := hnab.2
    by_cases hzy : z = y
    · subst hzy
      simp only [subst_abs_eq, if_pos rfl]
      have hzx' : y ≠ x := hzx
      simp only [subst_abs_eq, if_neg hzx']
    · simp only [subst_abs_eq, if_neg hzy, if_neg hzx]
      congr 1
      exact ih hnabR
  | app P Q ihP ihQ =>
    simp only [subst_app_eq]
    congr 1
    · exact ihP hnab.1
    · exact ihQ hnab.2

theorem enonce : ∀ (M M' : Term) (x : String) (N N' : Term),
    Par M M' → Par N N' → FreshFor x N N' M → Par (subst x N M) (subst x N' M') := by
  intro M M' x N N' hM hN hFresh
  induction hM generalizing x N N' with
  | var y =>
    by_cases h : y = x
    · subst h; simpa [subst_var_eq] using hN
    · simpa [subst_var_eq, h] using Par.var y
  | abs y P P' hP ih =>
    have hyx : y ≠ x := hFresh.1
    have hFP : FreshFor x N N' P := hFresh.2.2.2
    have ihP := ih x N N' hN hFP
    have h1 : subst x N (Term.abs y P) = Term.abs y (subst x N P) := by
      simp only [subst_abs_eq, hyx]
    have h2 : subst x N' (Term.abs y P') = Term.abs y (subst x N' P') := by
      simp only [subst_abs_eq, hyx]
    rw [h1, h2]
    exact Par.abs y ihP
  | app P P' Q Q' hP hQ ihP ihQ =>
    have hFP : FreshFor x N N' P := hFresh.1
    have hFQ : FreshFor x N N' Q := hFresh.2
    have ihP' := ihP x N N' hN hFP
    have ihQ' := ihQ x N N' hN hFQ
    simp only [subst_app_eq]
    exact Par.app ihP' ihQ'
  | beta y P P' Q Q' hP hQ ihP ihQ =>
    have hFabs : FreshFor x N N' (Term.abs y P) := hFresh.1
    have hFQ : FreshFor x N N' Q := hFresh.2
    have hyx : y ≠ x := hFabs.1
    have hyN' : y ∉ freeVars N' := hFabs.2.2.1
    have hFP : FreshFor x N N' P := hFabs.2.2.2
    have ihP' := ihP x N N' hN hFP
    have ihQ' := ihQ x N N' hN hFQ
    have nabP : noAbsBind x P := freshFor_noAbsBind x N N' P hFP
    have nabP' : noAbsBind x P' := par_noAbsBind hP nabP
    have comm := subst_comm x y N' Q' P' hyx hyN' nabP'
    have hSubst1 : subst x N (Term.app (Term.abs y P) Q) = 
        Term.app (Term.abs y (subst x N P)) (subst x N Q) := by
      simp only [subst_app_eq, subst_abs_eq, hyx]
    have hSubst2 : subst x N' (subst y Q' P') = subst y (subst x N' Q') (subst x N' P') := by
      rw [comm]
    rw [hSubst1, hSubst2]
    exact Par.beta y ihP' ihQ'