import Mathlib

open Finset

/-- Variables du tableau de Cook-Levin pour la machine de test à s cellules.
    À chaque pas de temps i : s bits de ruban, s positions one-hot, 1 bit d'état. -/
inductive TVar (s : ℕ) where
  | tape  : ℕ → Fin s → TVar s
  | head  : ℕ → Fin s → TVar s
  | state : ℕ → TVar s
  deriving DecidableEq

/-- Discriminant (type de variable). -/
def TVar.kind {s : ℕ} : TVar s → ℕ
  | .tape _ _ => 0
  | .head _ _ => 1
  | .state _ => 2

/-- Pas de temps d'une variable. -/
def TVar.time {s : ℕ} : TVar s → ℕ
  | .tape i _ => i
  | .head i _ => i
  | .state i => i

@[simp] lemma TVar.kind_tape  {s i : ℕ} {c : Fin s} : (TVar.tape i c : TVar s).kind = 0 := rfl
@[simp] lemma TVar.kind_head  {s i : ℕ} {c : Fin s} : (TVar.head i c : TVar s).kind = 1 := rfl
@[simp] lemma TVar.kind_state {s i : ℕ}             : (TVar.state i : TVar s).kind  = 2 := rfl
@[simp] lemma TVar.time_tape  {s i : ℕ} {c : Fin s} : (TVar.tape i c : TVar s).time = i := rfl
@[simp] lemma TVar.time_head  {s i : ℕ} {c : Fin s} : (TVar.head i c : TVar s).time = i := rfl
@[simp] lemma TVar.time_state {s i : ℕ}             : (TVar.state i : TVar s).time  = i := rfl

lemma TVar.tape_ne_head {s i j : ℕ} {c₁ c₂ : Fin s} :
    (TVar.tape i c₁ : TVar s) ≠ TVar.head j c₂ := by
  intro h; have := congrArg TVar.kind h; simp at this

lemma TVar.tape_ne_state {s i j : ℕ} {c : Fin s} :
    (TVar.tape i c : TVar s) ≠ TVar.state j := by
  intro h; have := congrArg TVar.kind h; simp at this

lemma TVar.head_ne_state {s i j : ℕ} {c : Fin s} :
    (TVar.head i c : TVar s) ≠ TVar.state j := by
  intro h; have := congrArg TVar.kind h; simp at this

lemma TVar.head_ne_tape {s i j : ℕ} {c₁ c₂ : Fin s} :
    (TVar.head i c₁ : TVar s) ≠ TVar.tape j c₂ := by
  intro h; have := congrArg TVar.kind h; simp at this

lemma TVar.state_ne_tape {s i j : ℕ} {c : Fin s} :
    (TVar.state i : TVar s) ≠ TVar.tape j c := by
  intro h; have := congrArg TVar.kind h; simp at this

lemma TVar.state_ne_head {s i j : ℕ} {c : Fin s} :
    (TVar.state i : TVar s) ≠ TVar.head j c := by
  intro h; have := congrArg TVar.kind h; simp at this

/-- Bloc de variables au pas de temps i. -/
def V (s : ℕ) (i : ℕ) : Finset (TVar s) :=
  (univ.image (fun c => TVar.tape i c)) ∪ (univ.image (fun c => TVar.head i c)) ∪ {TVar.state i}

lemma mem_V_time {s i : ℕ} {v : TVar s} (h : v ∈ V s i) : v.time = i := by
  simp only [V, Finset.mem_union, Finset.mem_image, Finset.mem_univ, true_and,
    Finset.mem_singleton] at h
  rcases h with ⟨c, hc⟩ | ⟨c, hc⟩ | hc
  · subst hc; rfl
  · subst hc; rfl
  · subst hc; rfl

lemma V_card (s i : ℕ) : (V s i).card = 2 * s + 1 := by
  have inj_t : Function.Injective (fun c : Fin s => TVar.tape i c) :=
    fun _ _ h => by injection h
  have inj_h : Function.Injective (fun c : Fin s => TVar.head i c) :=
    fun _ _ h => by injection h
  have hA : (univ.image (fun c : Fin s => TVar.tape i c)).card = s := by
    rw [card_image_of_injective _ inj_t]; simp
  have hB : (univ.image (fun c : Fin s => TVar.head i c)).card = s := by
    rw [card_image_of_injective _ inj_h]; simp
  have hC : ({TVar.state i} : Finset (TVar s)).card = 1 := by simp
  have dAB : Disjoint (univ.image (fun c : Fin s => TVar.tape i c))
                      (univ.image (fun c : Fin s => TVar.head i c)) := by
    apply Finset.disjoint_left.mpr
    intro v ha hb
    simp only [Finset.mem_image, Finset.mem_univ, true_and] at ha hb
    obtain ⟨c₁, hc₁⟩ := ha
    obtain ⟨c₂, hc₂⟩ := hb
    rw [← hc₁] at hc₂
    have : TVar.tape i c₁ ≠ TVar.head i c₂ := TVar.tape_ne_head
    exact this hc₂.symm
  have dABC : Disjoint (univ.image (fun c : Fin s => TVar.tape i c) ∪
                         univ.image (fun c : Fin s => TVar.head i c))
                      ({TVar.state i} : Finset (TVar s)) := by
    apply Finset.disjoint_left.mpr
    intro v hab hc
    simp only [Finset.mem_singleton] at hc
    subst hc
    simp only [Finset.mem_union, Finset.mem_image, Finset.mem_univ, true_and] at hab
    obtain ⟨c₁, hc₁⟩ | ⟨c₂, hc₂⟩ := hab
    · exact TVar.tape_ne_state hc₁
    · exact TVar.head_ne_state hc₂
  simp only [V]
  rw [card_union_of_disjoint dABC, card_union_of_disjoint dAB, hA, hB, hC]
  ring

lemma V_disjoint (s : ℕ) {i j : ℕ} (h : i ≠ j) : Disjoint (V s i) (V s j) := by
  apply Finset.disjoint_left.mpr
  intro v hi hj
  exact h ((mem_V_time hi).symm.trans (mem_V_time hj))

/-- Sac i de la décomposition en chemin : B_i = V_i ∪ V_{i+1}. -/
def B (s : ℕ) (i : ℕ) : Finset (TVar s) := V s i ∪ V s (i + 1)

lemma mem_B_time {s i : ℕ} {v : TVar s} (h : v ∈ B s i) :
    v.time = i ∨ v.time = i + 1 := by
  simp only [B, Finset.mem_union] at h
  rcases h with h | h
  · exact Or.inl (mem_V_time h)
  · exact Or.inr (mem_V_time h)

lemma B_card (s i : ℕ) : (B s i).card = 4 * s + 2 := by
  simp only [B]
  rw [card_union_of_disjoint (V_disjoint s (by omega)), V_card, V_card]
  ring

/-- Le CNF de Cook-Levin pour la machine de test :
    chaque clause ne relie que des variables de deux pas de temps consécutifs. -/
structure CookLevinCNF (s t : ℕ) where
  clauses : Set (Finset (TVar s))
  clause_valid : ∀ c ∈ clauses, ∃ i < t, ↑c ⊆ (V s i ∪ V s (i + 1) : Set (TVar s))

/-- Lemme L-02 : largeur de chemin ≤ 4s+1, quel que soit t.
    On exhibe la décomposition B_i = V_i ∪ V_{i+1} (i ∈ Fin t),
    dont chaque sac a pour taille 4s+2, donc largeur = 4s+2 − 1 = 4s+1. -/
theorem enonce (s t : ℕ) (cnf : CookLevinCNF s t) :
    ∃ (bag : Fin t → Finset (TVar s)),
      (∀ v, (∃ c ∈ cnf.clauses, v ∈ c) → ∃ i : Fin t, v ∈ bag i) ∧
      (∀ c ∈ cnf.clauses, ∃ i : Fin t, ↑c ⊆ (bag i : Set (TVar s))) ∧
      (∀ v (i j : Fin t), i ≤ j → v ∈ bag i → v ∈ bag j →
        ∀ k : Fin t, i ≤ k → k ≤ j → v ∈ bag k) ∧
      (∀ i : Fin t, (bag i).card ≤ 4 * s + 2) := by
  use fun i => B s i.val
  constructor
  · -- Couverture des sommets
    intro v ⟨c, hc, hvc⟩
    rcases cnf.clause_valid c hc with ⟨i, hi, hsub⟩
    refine ⟨⟨i, hi⟩, ?_⟩
    show v ∈ B s i
    simpa [B] using hsub hvc
  · constructor
    · -- Couverture des arêtes (clauses)
      intro c hc
      rcases cnf.clause_valid c hc with ⟨i, hi, hsub⟩
      refine ⟨⟨i, hi⟩, ?_⟩
      intro x hx
      show x ∈ B s i
      simpa [B] using hsub hx
    · constructor
      · -- Propriété d'intersection courante (running intersection)
        intro v i j hij hvi hvj k hik hkj
        have ti : v.time = i.val ∨ v.time = i.val + 1 := mem_B_time hvi
        have tj : v.time = j.val ∨ v.time = j.val + 1 := mem_B_time hvj
        have jle : j.val ≤ i.val + 1 := by
          rcases ti with h₁ | h₁ <;> rcases tj with h₂ | h₂ <;> omega
        have jeq : j.val = i.val ∨ j.val = i.val + 1 := by omega
        rcases jeq with hjv | hjv
        · -- j.val = i.val, donc k.val = i.val
          have : k.val = i.val := by omega
          rw [show B s k.val = B s i.val by rw [this]]
          exact hvi
        · -- j.val = i.val + 1
          have keq : k.val = i.val ∨ k.val = i.val + 1 := by omega
          rcases keq with hkv | hkv
          · -- k.val = i.val
            rw [show B s k.val = B s i.val by rw [hkv]]
            exact hvi
          · -- k.val = i.val + 1 = j.val
            rw [show B s k.val = B s j.val by rw [hkv, ← hjv]]
            exact hvj
      · -- Taille de chaque sac : |B_i| = 4s + 2 ≤ 4s + 2
        intro i
        exact le_of_eq (B_card s i.val)