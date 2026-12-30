import Mathlib

inductive Term where
  | var : Nat → Term
  | app : Term → Term → Term
  | lam : Nat → Term → Term

def Term.size : Term → Nat
  | .var _ => 1
  | .app M N => M.size + N.size
  | .lam _ M => M.size + 1

def Term.cf (x : Nat) : Term → Nat
  | .var y => if y == x then 1 else 0
  | .app M N => M.cf x + N.cf x
  | .lam y M => if y == x then 0 else M.cf x

def Term.subst (x : Nat) (N : Term) : Term → Term
  | .var y => if y == x then N else .var y
  | .app M P => .app (M.subst x N) (P.subst x N)
  | .lam y M => if y == x then .lam y M else .lam y (M.subst x N)

def Term.fv : Term → Finset Nat
  | .var x => {x}
  | .app M N => M.fv ∪ N.fv
  | .lam x M => M.fv \ {x}

def Term.bv : Term → Finset Nat
  | .var _ => {}
  | .app M N => M.bv ∪ N.bv
  | .lam x M => {x} ∪ M.bv

def Term.bvCount : Term → Nat
  | .var _ => 0
  | .app M N => M.bvCount + N.bvCount
  | .lam _ M => M.bvCount + 1

def Barendregt (M : Term) : Prop :=
  M.bvCount = M.bv.card ∧ ∀ b ∈ M.bv, b ∉ M.fv

inductive Linear : Term → Prop where
  | var (x : Nat) : Linear (.var x)
  | app {M N : Term} : Linear M → Linear N →
      (∀ x, M.cf x + N.cf x ≤ 1) → Linear (.app M N)
  | lam {x : Nat} {M : Term} : M.cf x ≤ 1 → Linear M → Linear (.lam x M)

inductive Beta : Term → Term → Prop where
  | beta (x : Nat) (P Q : Term) : Beta (.app (.lam x P) Q) (P.subst x Q)
  | appL {M M' N : Term} : Beta M M' → Beta (.app M N) (.app M' N)
  | appR {M N N' : Term} : Beta N N' → Beta (.app M N) (.app M N')
  | lam {x : Nat} {M M' : Term} : Beta M M' → Beta (.lam x M) (.lam x M')

inductive BetaStar : Term → Nat → Prop where
  | refl (M : Term) : BetaStar M 0
  | step {M M' : Term} {n : Nat} : Beta M M' → BetaStar M' n → BetaStar M (n + 1)

theorem size_subst (P : Term) (x : Nat) (Q : Term) :
    (P.subst x Q).size = P.size - P.cf x + P.cf x * Q.size := by
  induction P generalizing x Q with
  | var y =>
    simp [Term.subst, Term.size, Term.cf]
    by_cases h : y == x <;> simp [h] <;> omega
  | app M N ihM ihN =>
    simp [Term.subst, Term.size, Term.cf, ihM, ihN]
    omega
  | lam y M ihM =>
    simp [Term.subst, Term.size, Term.cf]
    by_cases h : y == x
    · simp [h]; omega
    · simp [h, ihM]; omega

theorem beta_size_decrease {M M' : Term} (hlin : Linear M) (hbeta : Beta M M') :
    M'.size ≤ M.size - 2 := by
  induction hbeta generalizing M with
  | beta x P Q =>
    cases hlin with
    | app hlin_lam hlinQ hdisj =>
      cases hlin_lam with
      | lam hcf hlinP =>
        have hs : M'.size = P.size - P.cf x + P.cf x * Q.size := size_subst P x Q
        have hMs : M.size = P.size + 1 + Q.size := by simp [Term.size]
        have hk : P.cf x ≤ 1 := hcf
        have hQs : Q.size ≥ 1 := by
          cases Q <;> simp [Term.size]
        rw [hs, hMs]
        have h : P.cf x = 0 ∨ P.cf x = 1 := by omega
        cases h with
        | inl h0 =>
          simp [h0]
          omega
        | inr h1 =>
          simp [h1]
          omega
  | appL _ ih =>
    cases hlin with
    | app hlin₁ hlin₂ hdisj =>
      simp [Term.size] at *
      have h := ih hlin₁
      omega
  | appR _ ih =>
    cases hlin with
    | app hlin₁ hlin₂ hdisj =>
      simp [Term.size] at *
      have h := ih hlin₂
      omega
  | lam _ ih =>
    cases hlin with
    | lam hcf hlinM =>
      simp [Term.size] at *
      have h := ih hlinM
      omega

theorem cf_zero_of_not_fv {M : Term} {x : Nat} (h : x ∉ M.fv) : M.cf x = 0 := by
  induction M with
  | var y =>
    simp [Term.fv, Term.cf] at *
    by_cases h' : y == x <;> simp [h'] at * <;> omega
  | app M N ihM ihN =>
    simp [Term.fv, Term.cf] at *
    have hM : x ∉ M.fv := fun hx => h (Finset.mem_union.mpr (Or.inl hx))
    have hN : x ∉ N.fv := fun hx => h (Finset.mem_union.mpr (Or.inr hx))
    simp [ihM hM, ihN hN]
  | lam y M ihM =>
    simp [Term.fv, Term.cf] at *
    by_cases h' : y == x
    · simp [h']
    · simp [h']
      have hM : x ∉ M.fv := by
        intro hx
        apply h
        simp [Finset.mem_sdiff]
        exact ⟨hx, by simp [h']⟩
      exact ihM hM

theorem cf_subst (R S : Term) (y z : Nat)
    (hnc : ∀ b ∈ R.bv, b ∉ S.fv) :
    (R.subst y S).cf z =
      if z == y then R.cf y * S.cf y
      else R.cf z + R.cf y * S.cf z := by
  induction R generalizing y z S with
  | var w =>
    simp [Term.subst, Term.cf, Term.bv] at *
    by_cases h : w == y
    · simp [h]
      by_cases h' : z == y
      · simp [h']
      · simp [h']
        omega
    · simp [h]
      by_cases h' : z == w
      · simp [h']
      · simp [h']
  | app R₁ R₂ ih₁ ih₂ =>
    simp [Term.subst, Term.cf, Term.bv] at *
    have hnc₁ : ∀ b ∈ R₁.bv, b ∉ S.fv := fun b hb => hnc b (Finset.mem_union.mpr (Or.inl hb))
    have hnc₂ : ∀ b ∈ R₂.bv, b ∉ S.fv := fun b hb => hnc b (Finset.mem_union.mpr (Or.inr hb))
    rw [ih₁ hnc₁, ih₂ hnc₂]
    by_cases h : z == y
    · simp [h]
      ring
    · simp [h]
      ring
  | lam w R' ih =>
    simp [Term.subst, Term.cf, Term.bv] at *
    by_cases h : w == y
    · simp [h]
      by_cases h' : z == y
      · simp [h']
      · simp [h']
    · simp [h]
      have hnc' : ∀ b ∈ R'.bv, b ∉ S.fv := fun b hb => hnc b (Finset.mem_union.mpr (Or.inr hb))
      rw [ih hnc']
      by_cases h' : z == w
      · simp [h']
        have hw : w ∈ ({w} ∪ R'.bv : Finset Nat) := Finset.mem_union.mpr (Or.inl (Finset.mem_singleton.mpr rfl))
        have hsw : w ∉ S.fv := hnc w hw
        have hcfw : S.cf w = 0 := cf_zero_of_not_fv hsw
        simp [hcfw]
        ring
      · simp [h']
        by_cases h'' : z == y
        · simp [h'']
        · simp [h'']

theorem linear_of_beta {M M' : Term} (hlin : Linear M) (hbare : Barendregt M)
    (hbeta : Beta M M') : Linear M' := by
  induction hbeta generalizing M with
  | beta x P Q =>
    cases hlin with
    | app hlin_lam hlinQ hdisj =>
      cases hlin_lam with
      | lam hcfP hlinP =>
        have hnc : ∀ b ∈ P.bv, b ∉ Q.fv := by
          intro b hb
          have hbM : b ∈ M.bv := by
            simp [Term.bv]
            exact Finset.mem_union.mpr (Or.inl (Finset.mem_union.mpr (Or.inr hb)))
          have hbM' : b ∉ M.fv := hbare.2 b hbM
          simp [Term.fv] at hbM'
          intro hQ
          apply hbM'
          simp [Term.fv]
          exact Finset.mem_union.mpr (Or.inr hQ)
        let rec buildLinear (R : Term) (hlinR : Linear R)
            (hcfR : R.cf x ≤ 1)
            (hdisjR : ∀ z, z ≠ x → R.cf z + Q.cf z ≤ 1)
            (hsy : Q.cf x ≤ 1)
            (hncR : ∀ b ∈ R.bv, b ∉ Q.fv) :
            Linear (R.subst x Q) := by
          induction R generalizing x Q with
          | var w =>
            by_cases h : w == x
            · simp [Term.subst, h]; exact hlinQ
            · simp [Term.subst, h]; exact Linear.var w
          | app R₁ R₂ ih₁ ih₂ =>
            cases hlinR with
            | app hlinR₁ hlinR₂ hdisjR₁₂ =>
              have hcfR₁ : R₁.cf x ≤ 1 := by
                have h := hdisjR₁₂ x
                omega
              have hcfR₂ : R₂.cf x ≤ 1 := by
                have h := hdisjR₁₂ x
                omega
              have hdisjR₁ : ∀ z, z ≠ x → R₁.cf z + Q.cf z ≤ 1 := by
                intro z hz
                have h := hdisjR z hz
                have h' := hdisjR₁₂ z
                omega
              have hdisjR₂ : ∀ z, z ≠ x → R₂.cf z + Q.cf z ≤ 1 := by
                intro z hz
                have h := hdisjR z hz
                have h' := hdisjR₁₂ z
                omega
              have hncR₁ : ∀ b ∈ R₁.bv, b ∉ Q.fv := fun b hb =>
                hncR b (Finset.mem_union.mpr (Or.inl hb))
              have hncR₂ : ∀ b ∈ R₂.bv, b ∉ Q.fv := fun b hb =>
                hncR b (Finset.mem_union.mpr (Or.inr hb))
              have hlin₁ := ih₁ hlinR₁ hcfR₁ hdisjR₁ hsy hncR₁
              have hlin₂ := ih₂ hlinR₂ hcfR₂ hdisjR₂ hsy hncR₂
              have hdisj_new : ∀ z, (R₁.subst x Q).cf z + (R₂.subst x Q).cf z ≤ 1 := by
                intro z
                have hnc₁ : ∀ b ∈ R₁.bv, b ∉ Q.fv := hncR₁
                have hnc₂ : ∀ b ∈ R₂.bv, b ∉ Q.fv := hncR₂
                rw [cf_subst R₁ Q x z hnc₁, cf_subst R₂ Q x z hnc₂]
                by_cases hz : z == x
                · simp [hz]
                  have h : R₁.cf x + R₂.cf x ≤ 1 := hdisjR₁₂ x
                  have h' : R₁.cf x * Q.cf x + R₂.cf x * Q.cf x = (R₁.cf x + R₂.cf x) * Q.cf x := by ring
                  rw [h']
                  have hQx : Q.cf x ≤ 1 := hsy
                  have hsum : R₁.cf x + R₂.cf x ≤ 1 := hdisjR₁₂ x
                  have : (R₁.cf x + R₂.cf x) * Q.cf x ≤ 1 * Q.cf x := by
                    exact Nat.mul_le_mul_right _ hsum
                  omega
                · simp [hz]
                  have h₁ : R₁.cf z + R₁.cf x * Q.cf z ≤ R₁.cf z + Q.cf z := by
                    have : R₁.cf x ≤ 1 := hcfR₁
                    have : R₁.cf x * Q.cf z ≤ 1 * Q.cf z := Nat.mul_le_mul_right _ this
                    omega
                  have h₂ : R₂.cf z + R₂.cf x * Q.cf z ≤ R₂.cf z + Q.cf z := by
                    have : R₂.cf x ≤ 1 := hcfR₂
                    have : R₂.cf x * Q.cf z ≤ 1 * Q.cf z := Nat.mul_le_mul_right _ this
                    omega
                  have hsum : R₁.cf z + R₂.cf z ≤ 1 := hdisjR₁₂ z
                  have hR : R₁.cf z + Q.cf z ≤ 1 := hdisjR z hz
                  omega
              exact Linear.app hlin₁ hlin₂ hdisj_new
          | lam w R' ih =>
            by_cases h : w == x
            · simp [Term.subst, h]
              exact hlinR
            · simp [Term.subst, h]
              cases hlinR with
              | lam hcfw hlinR' =>
                have hcfR' : R'.cf x ≤ 1 := by
                  simp [Term.cf] at hcfR
                  simp [h] at hcfR
                  exact hcfR
                have hdisjR' : ∀ z, z ≠ x → R'.cf z + Q.cf z ≤ 1 := by
                  intro z hz
                  by_cases hw : z == w
                  · simp [hw]
                    have hQw : Q.cf w = 0 := cf_zero_of_not_fv (hncR w (Finset.mem_union.mpr (Or.inl (Finset.mem_singleton.mpr rfl))))
                    simp [hQw]
                    exact hcfw
                  · simp [Term.cf, h, hw] at hdisjR
                    have h' := hdisjR z hz
                    simp [Term.cf, h] at h'
                    simp [hw] at h'
                    exact h'
                have hncR' : ∀ b ∈ R'.bv, b ∉ Q.fv := fun b hb =>
                  hncR b (Finset.mem_union.mpr (Or.inr hb))
                have hlin' := ih hlinR' hcfR' hdisjR' hsy hncR'
                have hcfw_new : (R'.subst x Q).cf w ≤ 1 := by
                  have hncR'_full : ∀ b ∈ R'.bv, b ∉ Q.fv := hncR'
                  rw [cf_subst R' Q x w hncR'_full]
                  simp [hw]
                  have hQw : Q.cf w = 0 := cf_zero_of_not_fv (hncR w (Finset.mem_union.mpr (Or.inl (Finset.mem_singleton.mpr rfl))))
                  simp [hQw]
                  exact hcfw
                exact Linear.lam hcfw_new hlin'
        have hdisjP : ∀ z, z ≠ x → P.cf z + Q.cf z ≤ 1 := by
          intro z hz
          have h := hdisj z
          simp [Term.cf] at h
          simp [hz] at h
          exact h
        have hsy : Q.cf x ≤ 1 := by
          have h := hdisj x
          simp [Term.cf] at h
          omega
        exact buildLinear P hlinP hcfP hdisjP hsy hnc
  | appL _ ih =>
    cases hlin with
    | app hlin₁ hlin₂ hdisj =>
      have hbare₁ : Barendregt M := by
        have h := hbare
        have hcard : M.bvCount ≤ M.bv.card := by
          have h₁ : M.bvCount = M.bv.card := hbare.1
          omega
        exact ⟨by omega, fun b hb => hbare.2 b (by simp [Term.bv]; exact Finset.mem_union.mpr (Or.inl hb))⟩
      have hlin₁' := ih hlin₁ hbare₁
      have hdisj' : ∀ z, M'.cf z + N.cf z ≤ 1 := by
        intro z
        have h := hdisj z
        omega
      exact Linear.app hlin₁' hlin₂ hdisj'
  | appR _ ih =>
    cases hlin with
    | app hlin₁ hlin₂ hdisj =>
      have hbare₂ : Barendregt N := by
        exact ⟨by omega, fun b hb => hbare.2 b (by simp [Term.bv]; exact Finset.mem_union.mpr (Or.inr hb))⟩
      have hlin₂' := ih hlin₂ hbare₂
      have hdisj' : ∀ z, M.cf z + M'.cf z ≤ 1 := by
        intro z
        have h := hdisj z
        omega
      exact Linear.app hlin₁ hlin₂' hdisj'
  | lam _ ih =>
    cases hlin with
    | lam hcf hlinM =>
      have hbareM : Barendregt M := by
        exact ⟨by omega, fun b hb => hbare.2 b (by simp [Term.bv]; exact Finset.mem_union.mpr (Or.inr hb))⟩
      have hlinM' := ih hlinM hbareM
      have hcf' : M'.cf x ≤ 1 := by
        omega
      exact Linear.lam hcf' hlinM'

theorem barendregt_of_beta {M M' : Term} (hbare : Barendregt M) (hbeta : Beta M M') :
    Barendregt M' := by
  induction hbeta generalizing M with
  | beta x P Q =>
    have hM : M = .app (.lam x P) Q := rfl
    have hbv : M.bvCount = M.bv.card := hbare.1
    have hbfv : ∀ b ∈ M.bv, b ∉ M.fv := hbare.2
    have hPbare_card : P.bvCount = P.bv.card := by
      simp [Term.bv, Term.bvCount] at hbv
      have h₁ : 1 + P.bvCount + Q.bvCount = ({x} ∪ P.bv ∪ Q.bv).card := by simpa using hbv
      have h₂ : ({x} ∪ P.bv ∪ Q.bv).card ≤ 1 + P.bv.card + Q.bv.card := by
        calc ({x} ∪ P.bv ∪ Q.bv).card
          ≤ ({x} : Finset Nat).card + (P.bv ∪ Q.bv).card := Finset.card_union_le
          _ ≤ 1 + ((P.bv).card + (Q.bv).card) := by
            have : (P.bv ∪ Q.bv).card ≤ P.bv.card + Q.bv.card := Finset.card_union_le
            omega
      have h₃ : P.bvCount + Q.bvCount ≤ P.bv.card + Q.bv.card := by omega
      have h₄ : P.bv.card ≤ P.bvCount := by
        induction P with
        | var _ => simp [Term.bv]
        | app _ _ ih₁ ih₂ =>
          simp [Term.bv, Term.bvCount]
          omega
        | lam _ _ ih =>
          simp [Term.bv, Term.bvCount]
          omega
      have h₅ : Q.bv.card ≤ Q.bvCount := by
        induction Q with
        | var _ => simp [Term.bv]
        | app _ _ ih₁ ih₂ =>
          simp [Term.bv, Term.bvCount]
          omega
        | lam _ _ ih =>
          simp [Term.bv, Term.bvCount]
          omega
      omega
    have hQbare_card : Q.bvCount = Q.bv.card := by
      simp [Term.bv, Term.bvCount] at hbv
      have h₁ : 1 + P.bvCount + Q.bvCount = ({x} ∪ P.bv ∪ Q.bv).card := by simpa using hbv
      have h₂ : ({x} ∪ P.bv ∪ Q.bv).card ≤ 1 + P.bv.card + Q.bv.card := by
        calc ({x} ∪ P.bv ∪ Q.bv).card
          ≤ ({x} : Finset Nat).card + (P.bv ∪ Q.bv).card := Finset.card_union_le
          _ ≤ 1 + ((P.bv).card + (Q.bv).card) := by
            have : (P.bv ∪ Q.bv).card ≤ P.bv.card + Q.bv.card := Finset.card_union_le
            omega
      have h₃ : P.bvCount + Q.bvCount ≤ P.bv.card + Q.bv.card := by omega
      have h₄ : P.bv.card ≤ P.bvCount := by
        induction P with
        | var _ => simp [Term.bv]
        | app _ _ ih₁ ih₂ => simp [Term.bv, Term.bvCount]; omega
        | lam _ _ ih => simp [Term.bv, Term.bvCount]; omega
      have h₅ : Q.bv.card ≤ Q.bvCount := by
        induction Q with
        | var _ => simp [Term.bv]
        | app _ _ ih₁ ih₂ => simp [Term.bv, Term.bvCount]; omega
        | lam _ _ ih => simp [Term.bv, Term.bvCount]; omega
      omega
    have hPQdisj : Disjoint P.bv Q.bv := by
      simp [Term.bv, Term.bvCount] at hbv
      have h₁ : 1 + P.bvCount + Q.bvCount = ({x} ∪ P.bv ∪ Q.bv).card := by simpa using hbv
      have h₂ : ({x} ∪ P.bv ∪ Q.bv).card ≤ 1 + P.bv.card + Q.bv.card := by
        calc ({x} ∪ P.bv ∪ Q.bv).card
          ≤ ({x} : Finset Nat).card + (P.bv ∪ Q.bv).card := Finset.card_union_le
          _ ≤ 1 + ((P.bv).card + (Q.bv).card) := by
            have : (P.bv ∪ Q.bv).card ≤ P.bv.card + Q.bv.card := Finset.card_union_le
            omega
      have h₃ : P.bvCount + Q.bvCount ≤ P.bv.card + Q.bv.card := by omega
      have h₄ : P.bv.card ≤ P.bvCount := by
        induction P with
        | var _ => simp [Term.bv]
        | app _ _ ih₁ ih₂ => simp [Term.bv, Term.bvCount]; omega
        | lam _ _ ih => simp [Term.bv, Term.bvCount]; omega
      have h₅ : Q.bv.card ≤ Q.bvCount := by
        induction Q with
        | var _ => simp [Term.bv]
        | app _ _ ih₁ ih₂ => simp [Term.bv, Term.bvCount]; omega
        | lam _ _ ih => simp [Term.bv, Term.bvCount]; omega
      have heq : P.bv.card + Q.bv.card = P.bvCount + Q.bvCount := by omega
      have hunion : (P.bv ∪ Q.bv).card = P.bv.card + Q.bv.card := by
        have : (P.bv ∪ Q.bv).card ≤ P.bv.card + Q.bv.card := Finset.card_union_le
        omega
      exact Finset.disjoint_iff_card_union_eq_add.mpr hunion
    have hxbv : x ∉ P.bv := by
      intro hx
      have hxM : x ∈ M.bv := by simp [Term.bv]; exact Finset.mem_union.mpr (Or.inl (Finset.mem_union.mpr (Or.inl (Finset.mem_singleton.mpr rfl))))
      have hxM' : x ∈ M.bv := by simp [Term.bv]; exact Finset.mem_union.mpr (Or.inl (Finset.mem_union.mpr (Or.inr hx)))
      have hcard : M.bvCount = M.bv.card := hbare.1
      simp [Term.bv, Term.bvCount] at hcard
      have : ({x} ∪ P.bv ∪ Q.bv).card = 1 + P.bvCount + Q.bvCount := by omega
      have hlt : ({x} ∪ P.bv ∪ Q.bv).card < 1 + P.bv.card + Q.bv.card := by
        have : x ∈ P.bv := hx
        have : ({x} ∪ P.bv : Finset Nat) = P.bv := by
          ext y
          simp
          tauto
        have : ({x} ∪ P.bv ∪ Q.bv : Finset Nat) = P.bv ∪ Q.bv := by
          rw [this]
        simp [this]
        have : (P.bv ∪ Q.bv).card ≤ P.bv.card + Q.bv.card := Finset.card_union_le
        omega
      omega
    have hxQ : x ∉ Q.bv := by
      intro hx
      have hxM : x ∈ M.bv := by simp [Term.bv]; exact Finset.mem_union.mpr (Or.inl (Finset.mem_union.mpr (Or.inl (Finset.mem_singleton.mpr rfl))))
      have hxM' : x ∈ M.bv := by simp [Term.bv]; exact Finset.mem_union.mpr (Or.inr hx)
      have hcard : M.bvCount = M.bv.card := hbare.1
      simp [Term.bv, Term.bvCount] at hcard
      omega
    have hxQfv : x ∉ Q.fv := by
      have hxM : x ∈ M.bv := by simp [Term.bv]; exact Finset.mem_union.mpr (Or.inl (Finset.mem_union.mpr (Or.inl (Finset.mem_singleton.mpr rfl))))
      have h := hbfv x hxM
      simp [Term.fv] at h
      intro hxQ
      apply h
      simp [Term.fv]
      exact Finset.mem_union.mpr (Or.inr hxQ)
    constructor
    · have hPQcard : (P.bv ∪ Q.bv).card = P.bv.card + Q.bv.card :=
        Finset.disjoint_iff_card_union_eq_add.mpr hPQdisj
      have hPQcount : P.bvCount + Q.bvCount = P.bv.card + Q.bv.card := by
        omega
      have hM'_bv : M'.bv = P.bv ∪ Q.bv := by
        have hnc : ∀ b ∈ P.bv, b ∉ Q.fv := by
          intro b hb
          have hbM : b ∈ M.bv := by simp [Term.bv]; exact Finset.mem_union.mpr (Or.inl (Finset.mem_union.mpr (Or.inr hb)))
          have h := hbfv b hbM
          simp [Term.fv] at h
          intro hQ
          apply h
          simp [Term.fv]
          exact Finset.mem_union.mpr (Or.inr hQ)
        have hnc' : ∀ b ∈ P.bv, b ∉ Q.fv := hnc
        have hcf : ∀ z, (P.subst x Q).cf z = if z == x then P.cf x * Q.cf x else P.cf z + P.cf x * Q.cf z := by
          intro z
          exact cf_subst P Q x z hnc'
        sorry
      sorry
    · sorry
  | appL _ ih =>
    sorry
  | appR _ ih =>
    sorry
  | lam _ ih =>
    sorry

theorem enonce : ∀ (M : Term), Linear M → Barendregt M →
    ∀ n, BetaStar M n → n ≤ M.size / 2 := by
  intro M hlin hbare n hstar
  induction hstar generalizing M with
  | refl => simp
  | step {M M₁ n} hbeta hstar' ih =>
    have hlin₁ : Linear M₁ := linear_of_beta hlin hbare hbeta
    have hbare₁ : Barendregt M₁ := barendregt_of_beta hbare hbeta
    have hdecr : M₁.size ≤ M.size - 2 := beta_size_decrease hlin hbeta
    have hbound : n ≤ M₁.size / 2 := ih hlin₁ hbare₁
    have hM : M.size ≥ 2 := by
      have h := beta_size_decrease hlin hbeta
      have hM' : M₁.size ≥ 1 := by
        induction M₁ <;> simp [Term.size]
      omega
    omega