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

def AllAbsFresh (x : String) (N' : Term) : Term → Prop
  | Term.var _ => True
  | Term.abs z P => z ≠ x ∧ z ∉ freeVars N' ∧ AllAbsFresh x N' P
  | Term.app P Q => AllAbsFresh x N' P ∧ AllAbsFresh x N' Q

lemma subst_eq_of_not_mem_freeVars (y : String) (Q' N' : Term) :
    y ∉ freeVars N' → subst y Q' N' = N' := by
  intro h
  induction N' with
  | var z =>
    by_cases hz : z = y
    · subst hz
      have : y ∈ freeVars (Term.var y) := by simp [freeVars]
      exact absurd this h
    · simp [subst_var_eq, hz]
  | abs z R ih =>
    by_cases hz : z = y
    · subst hz; simp [subst_abs_eq]
    · have hyR : y ∉ freeVars R := by
        intro hR
        have : y ∈ freeVars R \ {z} := by
          simp only [Finset.mem_sdiff, Finset.mem_singleton]
          exact ⟨hR, hz⟩
        exact h this
      simp [subst_abs_eq, hz, ih hyR]
  | app P Q ihP ihQ =>
    have hP : y ∉ freeVars P := by
      intro hP
      exact h (Finset.mem_union_left (freeVars Q) hP)
    have hQ : y ∉ freeVars Q := by
      intro hQ
      exact h (Finset.mem_union_right (freeVars P) hQ)
    simp [subst_app_eq, ihP hP, ihQ hQ]

lemma subst_comm (x y : String) (N' Q' : Term) :
    ∀ P', y ≠ x → y ∉ freeVars N' → AllAbsFresh x N' P' →
    subst x N' (subst y Q' P') = subst y (subst x N' Q') (subst x N' P') := by
  intro P' hyx hyN' hFresh
  induction P' with
  | var z =>
    by_cases hzy : z = y
    · subst hzy
      simp [subst_var_eq, hyx]
    · by_cases hzx : z = x
      · subst hzx
        have hxy : x ≠ y := hyx.symm
        have h1 : subst y Q' (Term.var x) = Term.var x := by simp [subst_var_eq, hxy]
        have h2 : subst x N' (Term.var x) = N' := by simp [subst_var_eq]
        have h3 : subst y (subst x N' Q') N' = N' :=
          subst_eq_of_not_mem_freeVars y (subst x N' Q') N' hyN'
        rw [h1, h2, h3]
      · simp [subst_var_eq, hzy, hzx]
  | abs z R ih =>
    have hzx : z ≠ x := hFresh.1
    have hFreshR : AllAbsFresh x N' R := hFresh.2.2
    by_cases hzy : z = y
    · subst hzy
      simp [subst_abs_eq, hyx]
    · simp [subst_abs_eq, hzy, hzx, ih hFreshR]
  | app P Q ihP ihQ =>
    simp [subst_app_eq, ihP hFresh.1, ihQ hFresh.2]

lemma allAbsFresh_subst (y : String) (Q' P' : Term) {x : String} {N' : Term} :
    AllAbsFresh x N' P' → AllAbsFresh x N' Q' → y ≠ x → y ∉ freeVars N' →
    AllAbsFresh x N' (subst y Q' P') := by
  intro hP hQ hyx hyN'
  induction P' with
  | var z =>
    by_cases hzy : z = y
    · subst hzy; simpa [subst_var_eq] using hQ
    · simpa [subst_var_eq, hzy]
  | abs z R ih =>
    have hzx : z ≠ x := hP.1
    have hzN' : z ∉ freeVars N' := hP.2.1
    have hFreshR : AllAbsFresh x N' R := hP.2.2
    by_cases hzy : z = y
    · subst hzy
      simpa [subst_abs_eq] using ⟨hyx, hyN', hFreshR⟩
    · simpa [subst_abs_eq, hzy] using ⟨hzx, hzN', ih hFreshR⟩
  | app P Q ihP ihQ =>
    simpa [subst_app_eq] using ⟨ihP hP.1, ihQ hP.2⟩

lemma allAbsFresh_of_freshFor {M M' : Term} {x : String} {N N' : Term} :
    FreshFor x N N' M → Par M M' → AllAbsFresh x N' M' := by
  intro hFresh hPar
  induction hPar generalizing N N'
  case var z => simpa
  case abs y P P' hP ih =>
    have hyx : y ≠ x := hFresh.1
    have hyN' : y ∉ freeVars N' := hFresh.2.2.1
    have hFreshP : FreshFor x N N' P := hFresh.2.2.2
    simpa using ⟨hyx, hyN', ih N N' hFreshP⟩
  case app P P' Q Q' hP hQ ihP ihQ =>
    simpa using ⟨ihP N N' hFresh.1, ihQ N N' hFresh.2⟩
  case beta y P P' Q Q' hP hQ ihP ihQ =>
    have hFreshAbs : FreshFor x N N' (Term.abs y P) := hFresh.1
    have hFreshQ : FreshFor x N N' Q := hFresh.2
    have hyx : y ≠ x := hFreshAbs.1
    have hyN' : y ∉ freeVars N' := hFreshAbs.2.2.1
    have hFreshP : FreshFor x N N' P := hFreshAbs.2.2.2
    exact allAbsFresh_subst y Q' P' (ihP N N' hFreshP) (ihQ N N' hFreshQ) hyx hyN'

theorem enonce (x : String) {M M' N N' : Term} :
    Par M M' → Par N N' → FreshFor x N N' M →
    Par (subst x N M) (subst x N' M') := by
  intro hMM hNN hFresh
  induction hMM generalizing N N'
  case var y =>
    by_cases h : y = x
    · subst h; simpa [subst_var_eq] using hNN
    · simpa [subst_var_eq, h] using Par.var y
  case abs y P P' hP ih =>
    have hyx : y ≠ x := hFresh.1
    have hFreshP : FreshFor x N N' P := hFresh.2.2.2
    simpa [subst_abs_eq, hyx] using Par.abs y (ih N N' hFreshP)
  case app P P' Q Q' hP hQ ihP ihQ =>
    simpa [subst_app_eq] using Par.app (ihP N N' hFresh.1) (ihQ N N' hFresh.2)
  case beta y P P' Q Q' hP hQ ihP ihQ =>
    have hFreshAbs : FreshFor x N N' (Term.abs y P) := hFresh.1
    have hFreshQ : FreshFor x N N' Q := hFresh.2
    have hyx : y ≠ x := hFreshAbs.1
    have hyN' : y ∉ freeVars N' := hFreshAbs.2.2.1
    have hFreshP : FreshFor x N N' P := hFreshAbs.2.2.2
    have ihP' := ihP N N' hFreshP
    have ihQ' := ihQ N N' hFreshQ
    have hAllP' : AllAbsFresh x N' P' := allAbsFresh_of_freshFor hFreshP hP
    have hComm := subst_comm x y N' Q' P' hyx hyN' hAllP'
    have h1 : subst x N (Term.app (Term.abs y P) Q) =
        Term.app (Term.abs y (subst x N P)) (subst x N Q) := by
      simp [subst_app_eq, subst_abs_eq, hyx]
    have hBeta := Par.beta y ihP' ihQ'
    rw [h1, hComm]
    exact hBeta