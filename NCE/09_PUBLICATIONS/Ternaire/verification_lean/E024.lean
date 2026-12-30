import Mathlib

inductive Kleene3 : Type
  | F : Kleene3
  | I : Kleene3
  | T : Kleene3
  deriving DecidableEq

inductive InfoLe : Kleene3 → Kleene3 → Prop
  | refl_f : InfoLe .F .F
  | refl_i : InfoLe .I .I
  | refl_t : InfoLe .T .T
  | i_f    : InfoLe .I .F
  | i_t    : InfoLe .I .T

notation:50 x " ⊑ " y:50 => InfoLe x y

inductive IsClassical : Kleene3 → Prop
  | f : IsClassical .F
  | t : IsClassical .T

def kleeneNeg : Kleene3 → Kleene3
  | .F => .T
  | .I => .I
  | .T => .F

def kleeneMin : Kleene3 → Kleene3 → Kleene3
  | .F, _  => .F
  | _,  .F => .F
  | .I, _  => .I
  | _,  .I => .I
  | .T, .T => .T

def kleeneMax : Kleene3 → Kleene3 → Kleene3
  | .T, _  => .T
  | _,  .T => .T
  | .I, _  => .I
  | _,  .I => .I
  | .F, .F => .F

@[simp] lemma kleeneNeg_F : kleeneNeg .F = .T := rfl
@[simp] lemma kleeneNeg_I : kleeneNeg .I = .I := rfl
@[simp] lemma kleeneNeg_T : kleeneNeg .T = .F := rfl

@[simp] lemma kleeneMin_FF : kleeneMin .F .F = .F := rfl
@[simp] lemma kleeneMin_FI : kleeneMin .F .I = .F := rfl
@[simp] lemma kleeneMin_FT : kleeneMin .F .T = .F := rfl
@[simp] lemma kleeneMin_IF : kleeneMin .I .F = .F := rfl
@[simp] lemma kleeneMin_II : kleeneMin .I .I = .I := rfl
@[simp] lemma kleeneMin_IT : kleeneMin .I .T = .I := rfl
@[simp] lemma kleeneMin_TF : kleeneMin .T .F = .F := rfl
@[simp] lemma kleeneMin_TI : kleeneMin .T .I = .I := rfl
@[simp] lemma kleeneMin_TT : kleeneMin .T .T = .T := rfl

@[simp] lemma kleeneMax_FF : kleeneMax .F .F = .F := rfl
@[simp] lemma kleeneMax_FI : kleeneMax .F .I = .I := rfl
@[simp] lemma kleeneMax_FT : kleeneMax .F .T = .T := rfl
@[simp] lemma kleeneMax_IF : kleeneMax .I .F = .I := rfl
@[simp] lemma kleeneMax_II : kleeneMax .I .I = .I := rfl
@[simp] lemma kleeneMax_IT : kleeneMax .I .T = .T := rfl
@[simp] lemma kleeneMax_TF : kleeneMax .T .F = .T := rfl
@[simp] lemma kleeneMax_TI : kleeneMax .T .I = .T := rfl
@[simp] lemma kleeneMax_TT : kleeneMax .T .T = .T := rfl

lemma infoLe_refl (x : Kleene3) : x ⊑ x := by
  cases x
  · exact InfoLe.refl_f
  · exact InfoLe.refl_i
  · exact InfoLe.refl_t

lemma infoLe_trans {x y z : Kleene3} (h1 : x ⊑ y) (h2 : y ⊑ z) : x ⊑ z := by
  cases h1
  · cases h2; exact InfoLe.refl_f
  · cases h2
    · exact InfoLe.refl_i
    · exact InfoLe.i_f
    · exact InfoLe.i_t
  · cases h2; exact InfoLe.refl_t
  · cases h2; exact InfoLe.i_f
  · cases h2; exact InfoLe.i_t

lemma neg_classical {x : Kleene3} (h : IsClassical x) : IsClassical (kleeneNeg x) := by
  cases h
  · rw [kleeneNeg_F]; exact IsClassical.t
  · rw [kleeneNeg_T]; exact IsClassical.f

lemma neg_mono {x x' : Kleene3} (h : x ⊑ x') : kleeneNeg x ⊑ kleeneNeg x' := by
  cases h
  · exact InfoLe.refl_t
  · exact InfoLe.refl_i
  · exact InfoLe.refl_f
  · exact InfoLe.i_t
  · exact InfoLe.i_f

lemma min_classical {x y : Kleene3} (hx : IsClassical x) (hy : IsClassical y) :
    IsClassical (kleeneMin x y) := by
  cases hx
  · cases hy
    · rw [kleeneMin_FF]; exact IsClassical.f
    · rw [kleeneMin_FT]; exact IsClassical.f
  · cases hy
    · rw [kleeneMin_TF]; exact IsClassical.f
    · rw [kleeneMin_TT]; exact IsClassical.t

lemma min_mono_left {x x' y : Kleene3} (h : x ⊑ x') : kleeneMin x y ⊑ kleeneMin x' y := by
  cases h
  · exact infoLe_refl _
  · exact infoLe_refl _
  · exact infoLe_refl _
  · cases y
    · rw [kleeneMin_IF, kleeneMin_FF]; exact InfoLe.refl_f
    · rw [kleeneMin_II, kleeneMin_FI]; exact InfoLe.i_f
    · rw [kleeneMin_IT, kleeneMin_FT]; exact InfoLe.i_f
  · cases y
    · rw [kleeneMin_IF, kleeneMin_TF]; exact InfoLe.refl_f
    · rw [kleeneMin_II, kleeneMin_TI]; exact InfoLe.refl_i
    · rw [kleeneMin_IT, kleeneMin_TT]; exact InfoLe.i_t

lemma min_mono_right {x y y' : Kleene3} (h : y ⊑ y') : kleeneMin x y ⊑ kleeneMin x y' := by
  cases h
  · exact infoLe_refl _
  · exact infoLe_refl _
  · exact infoLe_refl _
  · cases x
    · rw [kleeneMin_FI, kleeneMin_FF]; exact InfoLe.refl_f
    · rw [kleeneMin_II, kleeneMin_IF]; exact InfoLe.i_f
    · rw [kleeneMin_TI, kleeneMin_TF]; exact InfoLe.i_f
  · cases x
    · rw [kleeneMin_FI, kleeneMin_FT]; exact InfoLe.refl_f
    · rw [kleeneMin_II, kleeneMin_IT]; exact InfoLe.refl_i
    · rw [kleeneMin_TI, kleeneMin_TT]; exact InfoLe.i_t

lemma max_classical {x y : Kleene3} (hx : IsClassical x) (hy : IsClassical y) :
    IsClassical (kleeneMax x y) := by
  cases hx
  · cases hy
    · rw [kleeneMax_FF]; exact IsClassical.f
    · rw [kleeneMax_FT]; exact IsClassical.t
  · cases hy
    · rw [kleeneMax_TF]; exact IsClassical.t
    · rw [kleeneMax_TT]; exact IsClassical.t

lemma max_mono_left {x x' y : Kleene3} (h : x ⊑ x') : kleeneMax x y ⊑ kleeneMax x' y := by
  cases h
  · exact infoLe_refl _
  · exact infoLe_refl _
  · exact infoLe_refl _
  · cases y
    · rw [kleeneMax_IF, kleeneMax_FF]; exact InfoLe.i_f
    · rw [kleeneMax_II, kleeneMax_FI]; exact InfoLe.refl_i
    · rw [kleeneMax_IT, kleeneMax_FT]; exact InfoLe.refl_t
  · cases y
    · rw [kleeneMax_IF, kleeneMax_TF]; exact InfoLe.i_t
    · rw [kleeneMax_II, kleeneMax_TI]; exact InfoLe.i_t
    · rw [kleeneMax_IT, kleeneMax_TT]; exact InfoLe.refl_t

lemma max_mono_right {x y y' : Kleene3} (h : y ⊑ y') : kleeneMax x y ⊑ kleeneMax x y' := by
  cases h
  · exact infoLe_refl _
  · exact infoLe_refl _
  · exact infoLe_refl _
  · cases x
    · rw [kleeneMax_FI, kleeneMax_FF]; exact InfoLe.i_f
    · rw [kleeneMax_II, kleeneMax_IF]; exact InfoLe.refl_i
    · rw [kleeneMax_TI, kleeneMax_TF]; exact InfoLe.refl_t
  · cases x
    · rw [kleeneMax_FI, kleeneMax_FT]; exact InfoLe.i_t
    · rw [kleeneMax_II, kleeneMax_IT]; exact InfoLe.i_t
    · rw [kleeneMax_TI, kleeneMax_TT]; exact InfoLe.refl_t

inductive Term (n : ℕ) : Type
  | var : Fin n → Term n
  | neg : Term n → Term n
  | min : Term n → Term n → Term n
  | max : Term n → Term n → Term n

def evalTerm {n : ℕ} : Term n → (Fin n → Kleene3) → Kleene3
  | .var i,    env => env i
  | .neg t,    env => kleeneNeg (evalTerm t env)
  | .min t₁ t₂, env => kleeneMin (evalTerm t₁ env) (evalTerm t₂ env)
  | .max t₁ t₂, env => kleeneMax (evalTerm t₁ env) (evalTerm t₂ env)

@[simp] lemma evalTerm_var {n} (i : Fin n) (env) :
  evalTerm (Term.var i) env = env i := rfl
@[simp] lemma evalTerm_neg {n} (t : Term n) (env) :
  evalTerm (Term.neg t) env = kleeneNeg (evalTerm t env) := rfl
@[simp] lemma evalTerm_min {n} (t₁ t₂ : Term n) (env) :
  evalTerm (Term.min t₁ t₂) env = kleeneMin (evalTerm t₁ env) (evalTerm t₂ env) := rfl
@[simp] lemma evalTerm_max {n} (t₁ t₂ : Term n) (env) :
  evalTerm (Term.max t₁ t₂) env = kleeneMax (evalTerm t₁ env) (evalTerm t₂ env) := rfl

theorem enonce {n : ℕ} (t : Term n) :
  (evalTerm t (fun _ => .I) = .I) ∧
  (∀ env, (∀ i, IsClassical (env i)) → IsClassical (evalTerm t env)) ∧
  (∀ env env', (∀ i, (env i) ⊑ (env' i)) → (evalTerm t env) ⊑ (evalTerm t env')) := by
  induction t with
  | var i =>
    constructor
    · rfl
    · constructor
      · intro env h; exact h i
      · intro env env' h; exact h i
  | neg t ih =>
    rcases ih with ⟨ha, hb, hc⟩
    constructor
    · simp [kleeneNeg_I, ha]
    · constructor
      · intro env h
        simp only [evalTerm_neg]
        exact neg_classical (hb env h)
      · intro env env' h
        simp only [evalTerm_neg]
        exact neg_mono (hc env env' h)
  | min t₁ t₂ ih₁ ih₂ =>
    rcases ih₁ with ⟨ha₁, hb₁, hc₁⟩
    rcases ih₂ with ⟨ha₂, hb₂, hc₂⟩
    constructor
    · simp [kleeneMin_II, ha₁, ha₂]
    · constructor
      · intro env h
        simp only [evalTerm_min]
        exact min_classical (hb₁ env h) (hb₂ env h)
      · intro env env' h
        simp only [evalTerm_min]
        have h₁ := hc₁ env env' h
        have h₂ := hc₂ env env' h
        have s1 : kleeneMin (evalTerm t₁ env) (evalTerm t₂ env) ⊑
                   kleeneMin (evalTerm t₁ env') (evalTerm t₂ env) :=
          min_mono_left h₁
        have s2 : kleeneMin (evalTerm t₁ env') (evalTerm t₂ env) ⊑
                   kleeneMin (evalTerm t₁ env') (evalTerm t₂ env') :=
          min_mono_right h₂
        exact infoLe_trans s1 s2
  | max t₁ t₂ ih₁ ih₂ =>
    rcases ih₁ with ⟨ha₁, hb₁, hc₁⟩
    rcases ih₂ with ⟨ha₂, hb₂, hc₂⟩
    constructor
    · simp [kleeneMax_II, ha₁, ha₂]
    · constructor
      · intro env h
        simp only [evalTerm_max]
        exact max_classical (hb₁ env h) (hb₂ env h)
      · intro env env' h
        simp only [evalTerm_max]
        have h₁ := hc₁ env env' h
        have h₂ := hc₂ env env' h
        have s1 : kleeneMax (evalTerm t₁ env) (evalTerm t₂ env) ⊑
                   kleeneMax (evalTerm t₁ env') (evalTerm t₂ env) :=
          max_mono_left h₁
        have s2 : kleeneMax (evalTerm t₁ env') (evalTerm t₂ env) ⊑
                   kleeneMax (evalTerm t₁ env') (evalTerm t₂ env') :=
          max_mono_right h₂
        exact infoLe_trans s1 s2