import Mathlib

open Classical Finset Function

abbrev Literal (n : ℕ) := Fin n × Bool
abbrev Assignment (n : ℕ) := Fin n → Bool
abbrev Clause (n : ℕ) := Finset (Literal n)

def satLit (a : Assignment n) (l : Literal n) : Prop :=
  if l.2 then a l.1 = true else a l.1 = false

@[simp] lemma satLit_pos (a : Assignment n) (i : Fin n) : satLit a (i, true) ↔ a i = true := by simp [satLit]
@[simp] lemma satLit_neg (a : Assignment n) (i : Fin n) : satLit a (i, false) ↔ a i = false := by simp [satLit]

def satClause (a : Assignment n) (c : Clause n) : Prop := ∃ l ∈ c, satLit a l
def satCNF (a : Assignment n) (F : List (Clause n)) : Prop := ∀ c ∈ F, satClause a c
def satTerm (a : Assignment n) (t : Clause n) : Prop := ∀ l ∈ t, satLit a l
def satDNF (a : Assignment n) (D : List (Clause n)) : Prop := ∃ t ∈ D, satTerm a t

def mentions (c : Clause n) (i : Fin n) : Prop := (i, true) ∈ c ∨ (i, false) ∈ c
def flip (a : Assignment n) (i : Fin n) : Assignment n := update a i (!(a i))
def isTautology (c : Clause n) : Prop := ∀ a, satClause a c
def isTermContradiction (t : Clause n) : Prop := ∃ i, (i, true) ∈ t ∧ (i, false) ∈ t

@[simp] lemma flip_flip (a : Assignment n) (i : Fin n) : flip (flip a i) i = a := by
  funext j; by_cases h : j = i <;> simp [flip, update, h]

def paritySum {n : ℕ} (a : Assignment n) : ZMod 2 := ∑ i : Fin n, if a i then 1 else 0
def parity {n : ℕ} (a : Assignment n) : Prop := paritySum a = 1

lemma ZMod2_one_add_one : (1 + 1 : ZMod 2) = 0 := by decide

lemma ZMod2_cases (x : ZMod 2) : x = 0 ∨ x = 1 := by
  revert x; decide

lemma paritySum_flip {n : ℕ} (a : Assignment n) (j : Fin n) :
    paritySum (flip a j) = paritySum a + 1 := by
  unfold paritySum flip
  have h : ∀ i : Fin n, (if (update a j !(a j)) i then (1 : ZMod 2) else 0) =
      (if a i then (1 : ZMod 2) else 0) + if i = j then 1 else 0 := by
    intro i; by_cases hij : i = j
    · subst hij; simp [update_same]; cases a j <;> simp [ZMod2_one_add_one]
    · simp [update_noteq hij.symm, hij]
  calc
    ∑ i : Fin n, (if (update a j !(a j)) i then (1 : ZMod 2) else 0)
    = ∑ i : Fin n, ((if a i then (1 : ZMod 2) else 0) + if i = j then 1 else 0) := by
      refine sum_congr rfl (fun i _ => h i)
    _ = ∑ i : Fin n, (if a i then (1 : ZMod 2) else 0) + ∑ i : Fin n, (if i = j then 1 else 0) :=
      sum_add_distrib
    _ = ∑ i : Fin n, (if a i then (1 : ZMod 2) else 0) + 1 := by
      congr 1
      calc
        ∑ i ∈ (univ : Finset (Fin n)), (if i = j then (1 : ZMod 2) else 0)
        = (if j = j then (1 : ZMod 2) else 0) := by
          refine sum_eq_single j (fun b _ hbj => by simp [hbj]) (fun hj => False.elim (hj (mem_univ j)))
        _ = 1 := by simp

lemma parity_flip {n : ℕ} (a : Assignment n) (j : Fin n) :
    parity (flip a j) ↔ ¬parity a := by
  unfold parity; rw [paritySum_flip]
  rcases ZMod2_cases (paritySum a) with (h0 | h1)
  · simp [h0]; decide
  · simp [h1, ZMod2_one_add_one]

lemma satLit_flip_other (a : Assignment n) (i j : Fin n) (h : j ≠ i) (b : Bool) :
    satLit (flip a i) (j, b) ↔ satLit a (j, b) := by
  cases b <;> simp [satLit, flip, update, h]

lemma satClause_flip (c : Clause n) (i : Fin n) (h_not : ¬mentions c i) (a : Assignment n) :
    satClause (flip a i) c ↔ satClause a c := by
  have h_aux : ∀ l ∈ c, satLit (flip a i) l ↔ satLit a l := by
    intro l hl; cases l with | mk k b =>
    by_cases hki : k = i
    · subst hki; cases b
      · exact False.elim (h_not (Or.inl hl))
      · exact False.elim (h_not (Or.inr hl))
    · exact satLit_flip_other a i k hki b
  constructor
  · rintro ⟨l, hl, hs⟩; exact ⟨l, hl, (h_aux l hl).mp hs⟩
  · rintro ⟨l, hl, hs⟩; exact ⟨l, hl, (h_aux l hl).mpr hs⟩

lemma clause_taut_if_not_men (c : Clause n)
    (h_sat : ∀ a, parity a → satClause a c) (j : Fin n) (h_not : ¬mentions c j) :
    isTautology c := by
  intro a; by_cases h : parity a
  · exact h_sat a h
  · have : parity (flip a j) := by rw [parity_flip]; exact h
    exact (satClause_flip c j h_not a).mp (h_sat (flip a j) this)

lemma clause_men_all (c : Clause n)
    (h_sat : ∀ a, parity a → satClause a c) (h_nt : ¬isTautology c) :
    ∀ i, mentions c i := by
  intro i; by_contra h; exact h_nt (clause_taut_if_not_men c h_sat i h)

lemma unique_falsifier (c : Clause n) (h_all : ∀ i, mentions c i)
    (h_nt : ¬isTautology c) (a₁ a₂ : Assignment n)
    (h₁ : ¬satClause a₁ c) (h₂ : ¬satClause a₂ c) : a₁ = a₂ := by
  funext i
  have h₁n : ∀ l ∈ c, ¬satLit a₁ l := fun l hl hs => h₁ ⟨l, hl, hs⟩
  have h₂n : ∀ l ∈ c, ¬satLit a₂ l := fun l hl hs => h₂ ⟨l, hl, hs⟩
  rcases h_all i with (ht | hf)
  · have h₁i := h₁n (i, true) ht; have h₂i := h₂n (i, true) ht
    simp at h₁i h₂i; cases a₁ i <;> cases a₂ i <;> simp at h₁i h₂i ⊢ <;> (try contradiction) <;> (try rfl)
  · have h₁i := h₁n (i, false) hf; have h₂i := h₂n (i, false) hf
    simp at h₁i h₂i; cases a₁ i <;> cases a₂ i <;> simp at h₁i h₂i ⊢ <;> (try contradiction) <;> (try rfl)

lemma satTerm_flip (t : Clause n) (i : Fin n) (h_not : ¬mentions t i) (a : Assignment n) :
    satTerm (flip a i) t ↔ satTerm a t := by
  have h_aux : ∀ l ∈ t, satLit (flip a i) l ↔ satLit a l := by
    intro l hl; cases l with | mk k b =>
    by_cases hki : k = i
    · subst hki; cases b
      · exact False.elim (h_not (Or.inl hl))
      · exact False.elim (h_not (Or.inr hl))
    · exact satLit_flip_other a i k hki b
  constructor
  · intro h l hl; exact (h_aux l hl).mp (h l hl)
  · intro h l hl; exact (h_aux l hl).mpr (h l hl)

lemma term_men_all (t : Clause n)
    (h_sat : ∀ a, satTerm a t → parity a) (h_nc : ¬isTermContradiction t) :
    ∀ i, mentions t i := by
  intro i; by_contra h_not
  by_cases h_ex : ∃ a, satTerm a t
  · obtain ⟨a, ha⟩ := h_ex
    have hp : parity a := h_sat a ha
    have hf : satTerm (flip a i) t := (satTerm_flip t i h_not a).mpr ha
    have : parity (flip a i) := h_sat (flip a i) hf
    rw [parity_flip] at this
    exact this hp
  · have hc : isTermContradiction t := by
      unfold isTermContradiction
      by_contra h_nc2
      let a : Assignment n := fun k => if (k, true) ∈ t then true else if (k, false) ∈ t then false else true
      have : ∃ x, satTerm x t := ⟨a, fun l hl => by
        cases l with | mk k b => cases b
        · simp [satLit]; dsimp [a]; simp [hl]
        · simp [satLit]; dsimp [a]
          by_cases hk : (k, true) ∈ t
          · exact False.elim (h_nc2 ⟨k, hk, hl⟩)
          · simp [hk]⟩
      exact h_ex this
    exact h_nc hc

lemma unique_satisfier (t : Clause n) (h_all : ∀ i, mentions t i)
    (h_nc : ¬isTermContradiction t) (a₁ a₂ : Assignment n)
    (h₁ : satTerm a₁ t) (h₂ : satTerm a₂ t) : a₁ = a₂ := by
  funext i
  rcases h_all i with (ht | hf)
  · have h₁i := h₁ (i, true) ht; have h₂i := h₂ (i, true) ht; simp at h₁i h₂i; rw [h₁i, h₂i]
  · have h₁i := h₁ (i, false) hf; have h₂i := h₂ (i, false) hf; simp at h₁i h₂i; rw [h₁i, h₂i]

def evenAssignments (n : ℕ) : Finset (Assignment n) := univ.filter fun a => ¬parity a
def oddAssignments (n : ℕ) : Finset (Assignment n) := univ.filter fun a => parity a

lemma even_card (hn : 0 < n) : (evenAssignments n).card = 2^(n-1) := by
  let j : Fin n := ⟨0, hn⟩
  have h_bij : (evenAssignments n).card = (oddAssignments n).card := by
    have h_img : (evenAssignments n).image (fun x : Assignment n => flip x j) = oddAssignments n := by
      ext a; simp [evenAssignments, oddAssignments]
      constructor
      · rintro ⟨b, _, hb, rfl⟩; rw [parity_flip]; exact hb
      · intro ha; refine ⟨flip a j, mem_univ _, ?_, flip_flip a j⟩; rw [parity_flip]; exact ha.2
    have h_inj : Injective (fun x : Assignment n => flip x j) := fun a₁ a₂ h => by
      have : flip (flip a₁ j) j = flip (flip a₂ j) j := congrArg (fun x => flip x j) h
      simpa using this
    rw [←h_img, card_image_of_injective _ h_inj]
  have h_sum : (evenAssignments n).card + (oddAssignments n).card = 2^n := by
    have h_disj : Disjoint (evenAssignments n) (oddAssignments n) := by
      simp [evenAssignments, oddAssignments, Disjoint]; intro a h₁ h₂; exact h₂ h₁
    have h_union : (evenAssignments n) ∪ (oddAssignments n) = (univ : Finset (Assignment n)) := by
      ext a; simp [evenAssignments, oddAssignments]; tauto
    calc
      (evenAssignments n).card + (oddAssignments n).card
      = ((evenAssignments n) ∪ (oddAssignments n)).card := (card_union_of_disjoint h_disj).symm
      _ = (univ : Finset (Assignment n)).card := by rw [h_union]
      _ = Fintype.card (Assignment n) := card_univ
      _ = 2^n := by simp [Assignment]
  rw [h_bij] at h_sum
  have : 2 * (evenAssignments n).card = 2^n := by rw [←h_sum, two_mul]
  have hpow : 2 * 2^(n-1) = 2^n := by
    rw [← pow_succ', Nat.sub_add_cancel (Nat.le_of_lt hn)]
  rw [← hpow] at this
  exact Nat.mul_left_cancel (by decide : 0 < 2) this

lemma odd_card (hn : 0 < n) : (oddAssignments n).card = 2^(n-1) := by
  let j : Fin n := ⟨0, hn⟩
  have h_bij : (oddAssignments n).card = (evenAssignments n).card := by
    have h_img : (oddAssignments n).image (fun x : Assignment n => flip x j) = evenAssignments n := by
      ext a; simp [evenAssignments, oddAssignments]
      constructor
      · rintro ⟨b, _, hb, rfl⟩; rw [parity_flip]; exact hb
      · intro ha; refine ⟨flip a j, mem_univ _, ?_, flip_flip a j⟩; rw [parity_flip]; exact ha.2
    have h_inj : Injective (fun x : Assignment n => flip x j) := fun a₁ a₂ h => by
      have : flip (flip a₁ j) j = flip (flip a₂ j) j := congrArg (fun x => flip x j) h
      simpa using this
    rw [←h_img, card_image_of_injective _ h_inj]
  rw [h_bij, even_card hn]

theorem enonce {n : ℕ} (hn : 0 < n) :
    (∀ F : List (Clause n), (∀ a, satCNF a F ↔ parity a) → 2^(n-1) ≤ F.length) ∧
    (∀ D : List (Clause n), (∀ a, satDNF a D ↔ parity a) → 2^(n-1) ≤ D.length) := by
  constructor
  · intro F h_rep
    classical
    have h_cov : ∀ a, ¬parity a → ∃ c, c ∈ F ∧ ¬satClause a c := by
      intro a h
      have hnc : ¬satCNF a F := mt (h_rep a).mp h
      unfold satCNF at hnc
      push_neg at hnc
      exact hnc
    noncomputable def covFun (a : Assignment n) : Clause n :=
      if h : ¬parity a then Classical.choose (h_cov a h) else ∅
    have covMem (a) (h : ¬parity a) : covFun a ∈ F := by
      dsimp only [covFun]
      rw [dite_eq_left h]
      exact (Classical.choose_spec (h_cov a h)).1
    have covFal (a) (h : ¬parity a) : ¬satClause a (covFun a) := by
      dsimp only [covFun]
      rw [dite_eq_left h]
      exact (Classical.choose_spec (h_cov a h)).2
    have covNT (a) (h : ¬parity a) : ¬isTautology (covFun a) := fun ht => covFal a h (ht a)
    have covMen (a) (h : ¬parity a) (i : Fin n) : mentions (covFun a) i := by
      have hs : ∀ b, parity b → satClause b (covFun a) := by
        intro b hb; exact (h_rep b).mpr hb (covFun a) (covMem a h)
      exact clause_men_all (covFun a) hs (covNT a h) i
    let img := (evenAssignments n).image covFun
    have imgSub : img ⊆ F.toFinset := by
      intro c hc; rcases mem_image.mp hc with ⟨a, ha, rfl⟩
      have ha' : ¬parity a := by simpa [evenAssignments] using ha
      exact List.mem_toFinset.mpr (covMem a ha')
    have injOn : ∀ a₁ ∈ evenAssignments n, ∀ a₂ ∈ evenAssignments n, covFun a₁ = covFun a₂ → a₁ = a₂ := by
      intro a₁ ha₁ a₂ ha₂ heq
      have h₁ : ¬parity a₁ := by simpa [evenAssignments] using ha₁
      have h₂ : ¬parity a₂ := by simpa [evenAssignments] using ha₂
      exact unique_falsifier (covFun a₁) (covMen a₁ h₁) (covNT a₁ h₁) a₁ a₂
        (covFal a₁ h₁) (by rw [heq]; exact covFal a₂ h₂)
    have imgCard : img.card = (evenAssignments n).card := by
      unfold img; rw [card_image_of_injOn]; exact injOn
    calc
      2^(n-1) = (evenAssignments n).card := (even_card hn).symm
      _ = img.card := imgCard.symm
      _ ≤ F.toFinset.card := card_le_of_subset imgSub
      _ ≤ F.length := List.toFinset_card_le F
  · intro D h_rep
    classical
    have h_cov : ∀ a, parity a → ∃ t, t ∈ D ∧ satTerm a t := by
      intro a h; simpa [satDNF] using (h_rep a).mpr h
    noncomputable def covFun (a : Assignment n) : Clause n :=
      if h : parity a then Classical.choose (h_cov a h) else ∅
    have covMem (a) (h : parity a) : covFun a ∈ D := by
      dsimp only [covFun]
      rw [dite_eq_left h]
      exact (Classical.choose_spec (h_cov a h)).1
    have covSat (a) (h : parity a) : satTerm a (covFun a) := by
      dsimp only [covFun]
      rw [dite_eq_left h]
      exact (Classical.choose_spec (h_cov a h)).2
    have covNC (a) (h : parity a) : ¬isTermContradiction (covFun a) := by
      intro hc; obtain ⟨i, hi₁, hi₂⟩ := hc
      have hs := covSat a h
      have h₁ : a i = true := by simpa [satLit] using hs (i, true) hi₁
      have h₂ : a i = false := by simpa [satLit] using hs (i, false) hi₂
      rw [h₁] at h₂; contradiction
    have covMen (a) (h : parity a) (i : Fin n) : mentions (covFun a) i := by
      have hs : ∀ b, satTerm b (covFun a) → parity b := by
        intro b hb; exact (h_rep b).mp ⟨covFun a, covMem a h, hb⟩
      exact term_men_all (covFun a) hs (covNC a h) i
    let img := (oddAssignments n).image covFun
    have imgSub : img ⊆ D.toFinset := by
      intro c hc; rcases mem_image.mp hc with ⟨a, ha, rfl⟩
      have ha' : parity a := by simpa [oddAssignments] using ha
      exact List.mem_toFinset.mpr (covMem a ha')
    have injOn : ∀ a₁ ∈ oddAssignments n, ∀ a₂ ∈ oddAssignments n, covFun a₁ = covFun a₂ → a₁ = a₂ := by
      intro a₁ ha₁ a₂ ha₂ heq
      have h₁ : parity a₁ := by simpa [oddAssignments] using ha₁
      have h₂ : parity a₂ := by simpa [oddAssignments] using ha₂
      exact unique_satisfier (covFun a₁) (covMen a₁ h₁) (covNC a₁ h₁) a₁ a₂
        (covSat a₁ h₁) (by rw [heq]; exact covSat a₂ h₂)
    have imgCard : img.card = (oddAssignments n).card := by
      unfold img; rw [card_image_of_injOn]; exact injOn
    calc
      2^(n-1) = (oddAssignments n).card := (odd_card hn).symm
      _ = img.card := imgCard.symm
      _ ≤ D.toFinset.card := card_le_of_subset imgSub
      _ ≤ D.length := List.toFinset_card_le D