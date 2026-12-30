import Mathlib

open Classical
open Finset

/-! # Types de base -/

abbrev Literal (n : ℕ) := Fin n × Bool
abbrev Assignment (n : ℕ) := Fin n → Bool
abbrev Clause (n : ℕ) := Finset (Literal n)

def satLit (a : Assignment n) (l : Literal n) : Prop :=
  if l.2 then a l.1 = true else a l.1 = false

def satClause (a : Assignment n) (c : Clause n) : Prop :=
  ∃ l ∈ c, satLit a l

def satCNF (a : Assignment n) (F : List (Clause n)) : Prop :=
  ∀ c ∈ F, satClause a c

def satTerm (a : Assignment n) (t : Clause n) : Prop :=
  ∀ l ∈ t, satLit a l

def satDNF (a : Assignment n) (D : List (Clause n)) : Prop :=
  ∃ t ∈ D, satTerm a t

def paritySum (a : Assignment n) : ZMod 2 :=
  (univ : Finset (Fin n)).sum fun i : Fin n => if a i then 1 else 0

def parity (a : Assignment n) : Prop := paritySum a = 1

def mentions (c : Clause n) (i : Fin n) : Prop :=
  (i, true) ∈ c ∨ (i, false) ∈ c

def flip (a : Assignment n) (i : Fin n) : Assignment n :=
  Function.update a i (Bool.not (a i))

def isTautology (c : Clause n) : Prop := ∀ a, satClause a c

def removeTautologies (F : List (Clause n)) : List (Clause n) :=
  F.filter fun c => ¬isTautology c

def negateLit (l : Literal n) : Literal n := (l.1, !l.2)

def negateTerm (t : Clause n) : Clause n := t.image negateLit

/-! # Lemmes sur flip -/

lemma flip_flip (a : Assignment n) (i : Fin n) : flip (flip a i) i = a := by
  funext j; by_cases h : j = i
  · subst h; simp [flip, Function.update]
  · simp [flip, Function.update, h]

lemma flip_other (a : Assignment n) (i j : Fin n) (h : j ≠ i) :
    flip a i j = a j := by simp [flip, Function.update, h]

lemma satLit_flip_self (a : Assignment n) (i : Fin n) (b : Bool) :
    satLit (flip a i) (i, b) ↔ ¬satLit a (i, b) := by
  cases b
  · simp [satLit, flip, Function.update]; cases a i <;> simp
  · simp [satLit, flip, Function.update]; cases a i <;> simp

lemma satLit_flip_other (a : Assignment n) (i j : Fin n) (h : j ≠ i) (b : Bool) :
    satLit (flip a i) (j, b) ↔ satLit a (j, b) := by
  cases b <;> simp [satLit, flip, Function.update, h]

lemma satClause_flip (c : Clause n) (i : Fin n) (h_not : ¬mentions c i) (a : Assignment n) :
    satClause (flip a i) c ↔ satClause a c := by
  constructor
  all_goals
    intro h; unfold satClause at h ⊢
    obtain ⟨l, hl, hl_sat⟩ := h
    refine ⟨l, hl, ?_⟩
    cases l with | mk j b =>
    have hji : j ≠ i := by
      intro hji; subst hji
      unfold mentions at h_not
      cases b <;> exact h_not (by simp [hl])
    rw [satLit_flip_other a i j hji b]
    exact hl_sat

/-! # Lemmes sur la parité -/

lemma ZMod2_add_self (x : ZMod 2) : x + x = 0 := by
  calc x + x = 2 * x := by ring
       _ = 0 := by simp [CharP.cast_eq_zero (R := ZMod 2)]

lemma paritySum_flip (a : Assignment n) (i : Fin n) :
    paritySum (flip a i) = paritySum a + 1 := by
  unfold paritySum
  let f (a : Assignment n) (j : Fin n) : ZMod 2 := if a j then 1 else 0
  let s := (univ : Finset (Fin n))
  have hi : i ∈ s := mem_univ _
  have h_not_mem : i ∉ s.erase i := by simp
  have h_ins : insert i (s.erase i) = s := insert_erase hi
  have h_erase (g : Fin n → ZMod 2) : s.sum g = g i + (s.erase i).sum g := by
    rw [← h_ins, sum_insert h_not_mem]
  have h_eq : (s.erase i).sum (f (flip a i)) = (s.erase i).sum (f a) := by
    refine sum_congr rfl ?_
    intro j hj
    have hji : j ≠ i := (mem_erase.mp hj).1
    simp [f, flip, Function.update_noteq hji]
  have h_i : f (flip a i) i = 1 - f a i := by
    simp [f, flip, Function.update]; cases a i <;> simp
  calc
    s.sum (f (flip a i)) = f (flip a i) i + (s.erase i).sum (f (flip a i)) := h_erase _
    _ = (1 - f a i) + (s.erase i).sum (f a) := by rw [h_i, h_eq]
    _ = (1 - f a i) + (s.sum (f a) - f a i) := by
      have := h_erase (f a)
      have h_sub : (s.erase i).sum (f a) = s.sum (f a) - f a i := by
        rw [add_comm] at this; exact (eq_sub_of_add_eq this).symm
      rw [h_sub]
    _ = s.sum (f a) + 1 := by
      calc
        (1 - f a i) + (s.sum (f a) - f a i) =
            s.sum (f a) + 1 - f a i - f a i := by abel
        _ = s.sum (f a) + 1 - (f a i + f a i) := by abel
        _ = s.sum (f a) + 1 - 0 := by rw [ZMod2_add_self]
        _ = s.sum (f a) + 1 := by simp

lemma ZMod2_cases (x : ZMod 2) : x = 0 ∨ x = 1 := by
  rw [← ZMod.natCast_val x]
  have : x.val < 2 := ZMod.val_lt x
  have : x.val = 0 ∨ x.val = 1 := by omega
  rcases this with (rfl | rfl) <;> simp

lemma parity_flip (a : Assignment n) (i : Fin n) :
    parity (flip a i) ↔ ¬parity a := by
  unfold parity
  rw [paritySum_flip]
  suffices ∀ x : ZMod 2, (x + 1 = 1) ↔ x ≠ 1 by simpa
  intro x
  rcases ZMod2_cases x with (rfl | rfl)
  · simp
  · simp; omega

/-! # Lemmes sur les clauses et la CNF -/

lemma satCNF_removeTaut (a : Assignment n) (F : List (Clause n)) :
    satCNF a F ↔ satCNF a (removeTautologies F) := by
  unfold satCNF removeTautologies
  constructor
  · intro h c hc
    simp [List.mem_filter] at hc; exact h c hc.1
  · intro h c hc
    by_cases ht : isTautology c
    · exact ht a
    · exact h c (by simp [List.mem_filter, hc, ht])

lemma mentions_all_vars (F : List (Clause n))
    (h_equiv : ∀ a, satCNF a F ↔ parity a)
    (c : Clause n) (hc : c ∈ F) (hnt : ¬isTautology c) (i : Fin n) :
    mentions c i := by
  by_contra h_not
  obtain ⟨a, ha⟩ : ∃ a, ¬satClause a c := by
    simpa [isTautology] using hnt
  have ha_flip : ¬satClause (flip a i) c := by
    rwa [satClause_flip c i h_not]
  have h_notsat : ¬satCNF a F := fun h => ha (h c hc)
  have h_notsat_flip : ¬satCNF (flip a i) F := fun h => ha_flip (h c hc)
  have h_np : ¬parity a := by rwa [← h_equiv a]
  have h_npf : ¬parity (flip a i) := by rwa [← h_equiv (flip a i)]
  have h_pf : parity (flip a i) := (parity_flip a i).mpr h_np
  exact h_npf h_pf

lemma falsified_at_most_one (c : Clause n)
    (hm : ∀ i, mentions c i) (hnt : ¬isTautology c) :
    ∀ a₁ a₂, ¬satClause a₁ c → ¬satClause a₂ c → a₁ = a₂ := by
  intro a₁ a₂ h₁ h₂; funext i
  have hmi := hm i
  have h_nb : ¬((i, true) ∈ c ∧ (i, false) ∈ c) := by
    intro ⟨ht, hf⟩
    have : isTautology c := by
      intro a; unfold satClause
      cases a i
      · exact ⟨(i, false), hf, by simp [satLit]⟩
      · exact ⟨(i, true), ht, by simp [satLit]⟩
    exact hnt this
  cases hmi with
  | inl ht =>
    have hf : (i, false) ∉ c := fun h => h_nb ⟨ht, h⟩
    have ha₁ : a₁ i = false := by
      by_contra h; have : a₁ i = true := by cases a₁ i <;> simp_all
      exact h₁ ⟨(i, true), ht, by simp [satLit, this]⟩
    have ha₂ : a₂ i = false := by
      by_contra h; have : a₂ i = true := by cases a₂ i <;> simp_all
      exact h₂ ⟨(i, true), ht, by simp [satLit, this]⟩
    simp [ha₁, ha₂]
  | inr hf =>
    have ht : (i, true) ∉ c := fun h => h_nb ⟨h, hf⟩
    have ha₁ : a₁ i = true := by
      by_contra h; have : a₁ i = false := by cases a₁ i <;> simp_all
      exact h₁ ⟨(i, false), hf, by simp [satLit, this]⟩
    have ha₂ : a₂ i = true := by
      by_contra h; have : a₂ i = false := by cases a₂ i <;> simp_all
      exact h₂ ⟨(i, false), hf, by simp [satLit, this]⟩
    simp [ha₁, ha₂]

/-! # Comptage -/

lemma count_parity_true (hn : 0 < n) :
    (univ.filter (fun a : Assignment n => parity a)).card = 2 ^ (n - 1) := by
  let i0 : Fin n := ⟨0, hn⟩
  have h_bij : Fintype.card {a : Assignment n // parity a} =
      Fintype.card {a : Assignment n // ¬parity a} := by
    apply Fintype.card_eq_of_equiv
    refine {
      toFun := fun ⟨a, ha⟩ => ⟨flip a i0, by
        intro hf; exact ha ((parity_flip a i0).mp hf)⟩
      invFun := fun ⟨a, ha⟩ => ⟨flip a i0, by
        exact (parity_flip a i0).mpr ha⟩
      left_inv := by
        intro ⟨a, _⟩
        apply Subtype.ext
        simp [flip_flip]
      right_inv := by
        intro ⟨a, _⟩
        apply Subtype.ext
        simp [flip_flip]
    }
  have h_card_true : (univ.filter (fun a : Assignment n => parity a)).card =
      Fintype.card {a : Assignment n // parity a} := by
    rw [← Fintype.card_subtype]
  have h_card_false : (univ.filter (fun a : Assignment n => ¬parity a)).card =
      Fintype.card {a : Assignment n // ¬parity a} := by
    rw [← Fintype.card_subtype]
  have h_sum : (univ.filter (fun a : Assignment n => parity a)).card +
      (univ.filter (fun a : Assignment n => ¬parity a)).card =
      (univ : Finset (Assignment n)).card := by
    classical
    let s := univ.filter (fun a : Assignment n => parity a)
    let t := univ.filter (fun a : Assignment n => ¬parity a)
    have h1 : s ∪ t = (univ : Finset (Assignment n)) := by ext a; simp [s, t]
    have h2 : s ∩ t = (∅ : Finset (Assignment n)) := by ext a; simp [s, t]
    have := card_union_add_card_inter s t
    simp [h1, h2] at this
    omega
  have h_total : (univ : Finset (Assignment n)).card = 2 ^ n := by
    simp [Fintype.card_fun, Fintype.card_fin, Fintype.card_bool]
  have h_double : 2 * (univ.filter (fun a : Assignment n => parity a)).card = 2 ^ n := by
    rw [← h_bij, ← h_card_true, ← h_card_false] at h_sum
    omega
  have h_pow : 2 ^ n = 2 * 2 ^ (n - 1) := by
    cases n with
    | zero => contradiction
    | succ m => simp [Nat.pow_succ, Nat.mul_comm, Nat.mul_left_comm]
  rw [h_pow] at h_double; omega

lemma count_parity_false (hn : 0 < n) :
    (univ.filter (fun a : Assignment n => ¬parity a)).card = 2 ^ (n - 1) := by
  let i0 : Fin n := ⟨0, hn⟩
  have h_bij : Fintype.card {a : Assignment n // parity a} =
      Fintype.card {a : Assignment n // ¬parity a} := by
    apply Fintype.card_eq_of_equiv
    refine {
      toFun := fun ⟨a, ha⟩ => ⟨flip a i0, by
        intro hf; exact ha ((parity_flip a i0).mp hf)⟩
      invFun := fun ⟨a, ha⟩ => ⟨flip a i0, by
        exact (parity_flip a i0).mpr ha⟩
      left_inv := by
        intro ⟨a, _⟩
        apply Subtype.ext
        simp [flip_flip]
      right_inv := by
        intro ⟨a, _⟩
        apply Subtype.ext
        simp [flip_flip]
    }
  have h_card_true : (univ.filter (fun a : Assignment n => parity a)).card =
      Fintype.card {a : Assignment n // parity a} := by
    rw [← Fintype.card_subtype]
  have h_card_false : (univ.filter (fun a : Assignment n => ¬parity a)).card =
      Fintype.card {a : Assignment n // ¬parity a} := by
    rw [← Fintype.card_subtype]
  have h_sum : (univ.filter (fun a : Assignment n => parity a)).card +
      (univ.filter (fun a : Assignment n => ¬parity a)).card =
      (univ : Finset (Assignment n)).card := by
    classical
    let s := univ.filter (fun a : Assignment n => parity a)
    let t := univ.filter (fun a : Assignment n => ¬parity a)
    have h1 : s ∪ t = (univ : Finset (Assignment n)) := by ext a; simp [s, t]
    have h2 : s ∩ t = (∅ : Finset (Assignment n)) := by ext a; simp [s, t]
    have := card_union_add_card_inter s t
    simp [h1, h2] at this
    omega
  have h_total : (univ : Finset (Assignment n)).card = 2 ^ n := by
    simp [Fintype.card_fun, Fintype.card_fin, Fintype.card_bool]
  have h_double : 2 * (univ.filter (fun a : Assignment n => ¬parity a)).card = 2 ^ n := by
    rw [← h_bij, ← h_card_true, ← h_card_false] at h_sum
    omega
  have h_pow : 2 ^ n = 2 * 2 ^ (n - 1) := by
    cases n with
    | zero => contradiction
    | succ m => simp [Nat.pow_succ, Nat.mul_comm, Nat.mul_left_comm]
  rw [h_pow] at h_double; omega

/-! # Théorème principal (borne inférieure CNF) -/

theorem cnf_lower_bound (n : ℕ) (hn : 0 < n) (F : List (Clause n))
    (f : Assignment n → Prop)
    (h_half : (univ.filter (fun a : Assignment n => f a)).card = 2 ^ (n - 1))
    (h_flip : ∀ (a : Assignment n) (i : Fin n), f (flip a i) ↔ ¬f a)
    (h_equiv : ∀ a, satCNF a F ↔ f a) :
    F.length ≥ 2 ^ (n - 1) := by
  let F' := removeTautologies F
  have h_equiv' : ∀ a, satCNF a F' ↔ f a := fun a => by
    rw [← satCNF_removeTaut]; exact h_equiv a
  have h_len : F'.length ≤ F.length := List.length_filter_le _ _
  have h_mem : ∀ c ∈ F', c ∈ F := fun c hc =>
    (List.mem_filter.mp hc).1
  have h_nt : ∀ c ∈ F', ¬isTautology c := fun c hc =>
    (List.mem_filter.mp hc).2
  have h_mentions : ∀ c ∈ F', ∀ i : Fin n, mentions c i := by
    intro c hc i
    by_contra h_not
    obtain ⟨a, ha⟩ : ∃ a, ¬satClause a c := by
      simpa [isTautology] using h_nt c hc
    have ha_flip : ¬satClause (flip a i) c := by
      rwa [satClause_flip c i h_not]
    have h_notsat : ¬satCNF a F := fun h => ha (h c (h_mem c hc))
    have h_notsat_flip : ¬satCNF (flip a i) F := fun h => ha_flip (h c (h_mem c hc))
    have h_nf : ¬f a := by rwa [← h_equiv a]
    have h_nff : ¬f (flip a i) := by rwa [← h_equiv (flip a i)]
    have h_ff : f (flip a i) := (h_flip a i).mpr h_nf
    exact h_nff h_ff
  let falsified (c : Clause n) : Finset (Assignment n) :=
    univ.filter fun a => ¬satClause a c
  have h_fals_le1 : ∀ c ∈ F', (falsified c).card ≤ 1 := by
    intro c hc
    refine card_le_one.mpr ?_
    intro a₁ ha₁ a₂ ha₂
    simp [falsified] at ha₁ ha₂
    exact falsified_at_most_one c (h_mentions c hc) (h_nt c hc) a₁ a₂ ha₁.2 ha₂.2
  let S : Finset (Assignment n) := univ.filter fun a => ¬f a
  have hS : S.card = 2 ^ (n - 1) := by
    classical
    let s := univ.filter (fun a : Assignment n => f a)
    let t := S
    have h1 : s ∪ t = (univ : Finset (Assignment n)) := by ext a; simp [s, t, S]
    have h2 : s ∩ t = (∅ : Finset (Assignment n)) := by ext a; simp [s, t, S]
    have hsum := card_union_add_card_inter s t
    simp [h1, h2] at hsum
    have htot : (univ : Finset (Assignment n)).card = 2 ^ n := by
      simp [Fintype.card_fun, Fintype.card_fin, Fintype.card_bool]
    have h_pow : 2 ^ n = 2 * 2 ^ (n - 1) := by
      cases n with
      | zero => contradiction
      | succ m => simp [Nat.pow_succ, Nat.mul_comm, Nat.mul_left_comm]
    rw [htot, h_pow] at hsum
    rw [h_half] at hsum
    omega
  let F'_set := F'.toFinset
  have h_cover : S ⊆ F'_set.biUnion falsified := by
    intro a ha
    simp [S] at ha
    have h_ns : ¬satCNF a F' := by rwa [← h_equiv' a]
    unfold satCNF at h_ns
    push_neg at h_ns
    obtain ⟨c, hc, hcf⟩ := h_ns
    refine mem_biUnion.mpr ⟨c, ?_, ?_⟩
    · simp [F'_set, List.mem_toFinset, hc]
    · simp [falsified, hcf]
  have h₁ : S.card ≤ (F'_set.biUnion falsified).card := card_le_card h_cover
  have h₂ : (F'_set.biUnion falsified).card ≤
      F'_set.sum (fun c => (falsified c).card) := card_biUnion_le _ _
  have h₃ : F'_set.sum (fun c => (falsified c).card) ≤
      F'_set.sum (fun _ => (1 : ℕ)) := by
    refine sum_le_sum ?_
    intro c hc
    exact h_fals_le1 c (List.mem_toFinset.mp hc)
  have h₄ : F'_set.sum (fun _ => (1 : ℕ)) = F'_set.card := by simp
  have h₅ : F'_set.card ≤ F'.length := by
    induction F' with
    | nil => simp [F'_set]
    | cons c F' ih =>
      simp [F'_set, List.toFinset_cons] at ih ⊢
      have : (insert c F'.toFinset).card ≤ F'.toFinset.card + 1 := card_insert_le
      omega
  have h_main : 2 ^ (n - 1) ≤ F'.length := by
    calc 2 ^ (n - 1) = S.card := hS.symm
      _ ≤ (F'_set.biUnion falsified).card := h₁
      _ ≤ F'_set.sum (fun c => (falsified c).card) := h₂
      _ ≤ F'_set.sum (fun _ => (1 : ℕ)) := h₃
      _ = F'_set.card := h₄
      _ ≤ F'.length := h₅
  omega

theorem enonce (n : ℕ) (hn : 0 < n) (F : List (Clause n))
    (h_equiv : ∀ a : Assignment n, satCNF a F ↔ parity a) :
    F.length ≥ 2 ^ (n - 1) := by
  have h_half : (univ.filter (fun a : Assignment n => parity a)).card = 2 ^ (n - 1) :=
    count_parity_true hn
  exact cnf_lower_bound n hn F parity h_half
    (fun a i => parity_flip a i) h_equiv

/-! # Partie DNF (symétrique) -/

lemma negateTerm_sat (a : Assignment n) (t : Clause n) :
    satClause a (negateTerm t) ↔ ¬satTerm a t := by
  constructor
  · intro h
    intro ht
    obtain ⟨l, hl, hls⟩ := h
    rw [Finset.mem_image] at hl
    obtain ⟨l', hl', rfl⟩ := hl
    have hcontra := ht l' hl'
    cases l' with | mk j b =>
    cases b
    · simp [satLit, negateLit] at hls hcontra
      exact hcontra hls
    · simp [satLit, negateLit] at hls hcontra
      exact hls hcontra
  · intro h
    have hex : ∃ l ∈ t, ¬satLit a l := by
      simpa [satTerm] using h
    obtain ⟨l, hl, hnl⟩ := hex
    use negateLit l
    constructor
    · rw [negateTerm, Finset.mem_image]
      exact ⟨l, hl, rfl⟩
    · cases l with | mk j b =>
      cases b
      · simp [satLit, negateLit] at hnl ⊢
        exact hnl
      · simp [satLit, negateLit] at hnl ⊢
        exact hnl

theorem enonce_dnf (n : ℕ) (hn : 0 < n) (D : List (Clause n))
    (h_equiv : ∀ a : Assignment n, satDNF a D ↔ parity a) :
    D.length ≥ 2 ^ (n - 1) := by
  let F := D.map negateTerm
  have h_equiv_F : ∀ a, satCNF a F ↔ ¬parity a := by
    intro a
    constructor
    · intro h
      by_contra hp
      have hD : satDNF a D := (h_equiv a).mpr hp
      obtain ⟨t, ht, hts⟩ := hD
      have hmem : negateTerm t ∈ F := by
        simp [F]; exact List.mem_map.mpr ⟨t, ht, rfl⟩
      have hF := h _ hmem
      have : ¬satTerm a t := (negateTerm_sat a t).mp hF
      exact this hts
    · intro h c hc
      rw [List.mem_map] at hc
      obtain ⟨x, hx, rfl⟩ := hc
      rw [negateTerm_sat]
      intro hst
      have hD : satDNF a D := ⟨x, hx, hst⟩
      have hp : parity a := (h_equiv a).mp hD
      exact h hp
  have h_half : (univ.filter (fun a : Assignment n => ¬parity a)).card = 2 ^ (n - 1) :=
    count_parity_false hn
  have h_flip : ∀ (a : Assignment n) (i : Fin n), (¬parity (flip a i)) ↔ ¬(¬parity a) := by
    intro a i; rw [parity_flip]; simp
  have h_len : F.length = D.length := by simp [F]
  have := cnf_lower_bound n hn F (fun a => ¬parity a) h_half h_flip h_equiv_F
  rwa [h_len] at this