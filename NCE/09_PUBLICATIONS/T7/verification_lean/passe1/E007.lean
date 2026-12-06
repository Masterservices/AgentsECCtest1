import Mathlib

-- =============================================================
-- Circuits booléens (portes AND / OR / NOT)
-- =============================================================

inductive Circuit
  | input (idx : Nat)
  | and (inputs : List Circuit)
  | or (inputs : List Circuit)
  | not (c : Circuit)
  deriving Inhabited

namespace Circuit

def listMax : List Nat → Nat
  | [] => 0
  | x :: xs => max x (listMax xs)

def size : Circuit → Nat
  | input _ => 0
  | and inputs => 1 + (inputs.map size).sum
  | or  inputs => 1 + (inputs.map size).sum
  | not c      => 1 + c.size

def depth : Circuit → Nat
  | input _ => 0
  | and inputs => 1 + listMax (inputs.map depth)
  | or  inputs => 1 + listMax (inputs.map depth)
  | not c      => 1 + c.depth

def maxFanin : Circuit → Nat
  | input _ => 0
  | and inputs => max inputs.length (listMax (inputs.map maxFanin))
  | or  inputs => max inputs.length (listMax (inputs.map maxFanin))
  | not c      => max 1 c.maxFanin

def eval (env : Nat → Bool) : Circuit → Bool
  | input idx => env idx
  | and inputs => inputs.all (eval env)
  | or  inputs => inputs.any (eval env)
  | not c      => !(eval env c)

end Circuit

-- =============================================================
-- Réseaux de neurones à seuil
-- =============================================================

inductive ThresholdNetwork
  | input (idx : Nat)
  | neuron (weights : List Int) (threshold : Int) (inputs : List ThresholdNetwork)
  deriving Inhabited

namespace ThresholdNetwork

def size : ThresholdNetwork → Nat
  | input _ => 0
  | neuron _ _ inputs => 1 + (inputs.map size).sum

def depth : ThresholdNetwork → Nat
  | input _ => 0
  | neuron _ _ inputs => 1 + Circuit.listMax (inputs.map depth)

def maxFanin : ThresholdNetwork → Nat
  | input _ => 0
  | neuron _ _ inputs =>
      max inputs.length (Circuit.listMax (inputs.map maxFanin))

def allWeights : ThresholdNetwork → List Int
  | input _ => []
  | neuron weights _ inputs => weights ++ (inputs.map allWeights).join

def sumWeights : List Bool → List Int → Int
  | [], _ => 0
  | _, [] => 0
  | true  :: bs, w :: ws => w + sumWeights bs ws
  | false :: bs, w :: ws => sumWeights bs ws

def eval (env : Nat → Bool) : ThresholdNetwork → Bool
  | input idx => env idx
  | neuron weights threshold inputs =>
      let bools := inputs.map (eval env)
      if sumWeights bools weights ≥ threshold then true else false

end ThresholdNetwork

-- =============================================================
-- Traduction porte-à-porte
-- =============================================================

def translate : Circuit → ThresholdNetwork
  | Circuit.input idx => ThresholdNetwork.input idx
  | Circuit.and inputs =>
      ThresholdNetwork.neuron
        (List.replicate inputs.length 1)
        (inputs.length : Int)
        (inputs.map translate)
  | Circuit.or inputs =>
      ThresholdNetwork.neuron
        (List.replicate inputs.length 1)
        1
        (inputs.map translate)
  | Circuit.not c =>
      ThresholdNetwork.neuron [-1] 0 [translate c]

-- =============================================================
-- Lemmes auxiliaires sur les listes
-- =============================================================

lemma le_listMax {a : Nat} {l : List Nat} (h : a ∈ l) :
    a ≤ Circuit.listMax l := by
  induction l with
  | nil => simp at h
  | cons x rest ih =>
    simp only [Circuit.listMax, List.mem_cons] at h ⊢
    cases h with
    | inl h => rw [h]; exact le_max_left _ _
    | inr h => exact le_trans (ih h) (le_max_right _ _)

lemma map_eq_of_mem_list {α β : Type} {f g : α → β} :
    ∀ {l : List α}, (∀ x ∈ l, f x = g x) → l.map f = l.map g
  | [], _ => rfl
  | x :: xs, h => by
    have hx : f x = g x := h x (List.mem_cons_self x xs)
    have hxs : ∀ y ∈ xs, f y = g y := fun y hy => h y (List.mem_cons_of_mem x hy)
    simp only [List.map_cons, hx, map_eq_of_mem_list hxs]

lemma listMax_map_eq {α : Type} {f g : α → Nat} :
    ∀ {l : List α}, (∀ x ∈ l, f x = g x) →
      Circuit.listMax (l.map f) = Circuit.listMax (l.map g)
  | [], _ => rfl
  | x :: xs, h => by
    have hx : f x = g x := h x (List.mem_cons_self x xs)
    have hxs : ∀ y ∈ xs, f y = g y := fun y hy => h y (List.mem_cons_of_mem x hy)
    simp only [List.map_cons, hx, Circuit.listMax, listMax_map_eq hxs]

-- Comptage des vrais dans une liste de booléens

def countTrue : List Bool → Nat
  | [] => 0
  | true  :: xs => 1 + countTrue xs
  | false :: xs => countTrue xs

lemma countTrue_le_length : ∀ l : List Bool, countTrue l ≤ l.length
  | [] => Nat.le_refl _
  | true :: xs => by
    simp only [countTrue, List.length_cons]
    exact Nat.succ_le_succ (countTrue_le_length xs)
  | false :: xs => by
    simp only [countTrue, List.length_cons]
    exact Nat.le_succ_of_le (countTrue_le_length xs)

lemma sumWeights_replicate_one (l : List Bool) :
    ThresholdNetwork.sumWeights l (List.replicate l.length (1 : Int)) =
      (countTrue l : Int) := by
  induction l with
  | nil => rfl
  | cons b rest ih =>
    simp only [List.length_cons, List.replicate_succ, ThresholdNetwork.sumWeights]
    cases b with
    | true =>
      rw [countTrue]
      simp [Nat.cast_add]
    | false =>
      rw [countTrue]
      exact ih

lemma countTrue_eq_length_iff_all : ∀ l : List Bool,
    countTrue l = l.length ↔ l.all id = true
  | [] => by simp [countTrue, List.all]
  | true :: xs => by
    simp only [countTrue, List.length_cons, List.all, Bool.true_and]
    constructor <;> intro h
    · exact (countTrue_eq_length_iff_all xs).mp (Nat.succ.inj h)
    · rw [← (countTrue_eq_length_iff_all xs).mpr h]
  | false :: xs => by
    simp only [countTrue, List.length_cons, List.all, Bool.false_and]
    constructor <;> intro h
    · have hle := countTrue_le_length xs
      omega
    · cases h

lemma countTrue_pos_iff_any : ∀ l : List Bool,
    0 < countTrue l ↔ l.any id = true
  | [] => by simp [countTrue, List.any]
  | true :: xs => by simp [countTrue, List.any]
  | false :: xs => by
    simp only [countTrue, List.any, Bool.false_or]
    exact countTrue_pos_iff_any xs

-- =============================================================
-- Lemmes sur la traduction
-- =============================================================

theorem translate_size (c : Circuit) :
    (translate c).ThresholdNetwork.size = c.Circuit.size := by
  induction c using Circuit.rec with
  | input idx => rfl
  | and inputs ih =>
    simp only [translate, Circuit.size, ThresholdNetwork.size, List.map_map]
    rw [map_eq_of_mem_list ih]
  | or inputs ih =>
    simp only [translate, Circuit.size, ThresholdNetwork.size, List.map_map]
    rw [map_eq_of_mem_list ih]
  | not c ih =>
    simp only [translate, Circuit.size, ThresholdNetwork.size]
    rw [ih]

theorem translate_depth (c : Circuit) :
    (translate c).ThresholdNetwork.depth = c.Circuit.depth := by
  induction c using Circuit.rec with
  | input idx => rfl
  | and inputs ih =>
    simp only [translate, Circuit.depth, ThresholdNetwork.depth, List.map_map]
    rw [listMax_map_eq ih]
  | or inputs ih =>
    simp only [translate, Circuit.depth, ThresholdNetwork.depth, List.map_map]
    rw [listMax_map_eq ih]
  | not c ih =>
    simp only [translate, Circuit.depth, ThresholdNetwork.depth]
    rw [ih]

theorem translate_maxFanin (c : Circuit) :
    (translate c).ThresholdNetwork.maxFanin = c.Circuit.maxFanin := by
  induction c using Circuit.rec with
  | input idx => rfl
  | and inputs ih =>
    simp only [translate, Circuit.maxFanin, ThresholdNetwork.maxFanin,
      List.map_map, List.length_map]
    rw [listMax_map_eq ih]
  | or inputs ih =>
    simp only [translate, Circuit.maxFanin, ThresholdNetwork.maxFanin,
      List.map_map, List.length_map]
    rw [listMax_map_eq ih]
  | not c ih =>
    simp only [translate, Circuit.maxFanin, ThresholdNetwork.maxFanin]
    rw [ih]

theorem translate_eval (env : Nat → Bool) (c : Circuit) :
    ThresholdNetwork.eval env (translate c) = Circuit.eval env c := by
  induction c using Circuit.rec with
  | input idx => rfl
  | and inputs ih =>
    simp only [translate, ThresholdNetwork.eval, Circuit.eval]
    have hmap :
        (inputs.map translate).map (ThresholdNetwork.eval env) =
          inputs.map (Circuit.eval env) := map_eq_of_mem_list ih
    rw [hmap]
    have hsum :
        ThresholdNetwork.sumWeights (inputs.map (Circuit.eval env))
            (List.replicate inputs.length 1) =
          (countTrue (inputs.map (Circuit.eval env)) : Int) := by
      rw [← List.length_map (Circuit.eval env) inputs,
          sumWeights_replicate_one]
    rw [hsum]
    cases h_all : (inputs.map (Circuit.eval env)).all id with
    | true =>
      have h_eq :
          countTrue (inputs.map (Circuit.eval env)) = inputs.length :=
        (countTrue_eq_length_iff_all _).mp h_all
      simp only [h_all, h_eq]
      split_ifs with h
      · rfl
      · exfalso
        exact absurd (Nat.le_refl _) (Int.not_le.mp h)
    | false =>
      have h_ne :
          countTrue (inputs.map (Circuit.eval env)) ≠ inputs.length := fun h =>
        h_all ((countTrue_eq_length_iff_all _).mpr h)
      simp only [h_all]
      split_ifs with h
      · exfalso
        have hle := countTrue_le_length (inputs.map (Circuit.eval env))
        have hge := Int.ofNat_le.mp h
        exact h_ne (Nat.le_antisymm hle hge)
      · rfl
  | or inputs ih =>
    simp only [translate, ThresholdNetwork.eval, Circuit.eval]
    have hmap :
        (inputs.map translate).map (ThresholdNetwork.eval env) =
          inputs.map (Circuit.eval env) := map_eq_of_mem_list ih
    rw [hmap]
    have hsum :
        ThresholdNetwork.sumWeights (inputs.map (Circuit.eval env))
            (List.replicate inputs.length 1) =
          (countTrue (inputs.map (Circuit.eval env)) : Int) := by
      rw [← List.length_map (Circuit.eval env) inputs,
          sumWeights_replicate_one]
    rw [hsum]
    cases h_any : (inputs.map (Circuit.eval env)).any id with
    | true =>
      have h_pos :
          0 < countTrue (inputs.map (Circuit.eval env)) :=
        (countTrue_pos_iff_any _).mpr h_any
      simp only [h_any]
      have hge : (1 : Int) ≤ (countTrue (inputs.map (Circuit.eval env)) : Int) := by
        rw [← Nat.cast_one (R := Int)]
        exact_mod_cast Nat.succ_le_of_lt h_pos
      split_ifs with h
      · rfl
      · exact absurd hge h
    | false =>
      have h_zero :
          countTrue (inputs.map (Circuit.eval env)) = 0 := by
        by_contra h
        have h_pos : 0 < countTrue (inputs.map (Circuit.eval env)) :=
          Nat.pos_of_ne_zero h
        exact h_any ((countTrue_pos_iff_any _).mp h_pos)
      simp only [h_any]
      split_ifs with h
      · exfalso
        have hge := Int.ofNat_le.mp h
        omega
      · rfl
  | not c ih =>
    simp only [translate, ThresholdNetwork.eval, Circuit.eval, ThresholdNetwork.sumWeights]
    rw [ih]

theorem translate_weights_bounded (c : Circuit) :
    ∀ w ∈ ThresholdNetwork.allWeights (translate c),
      Int.natAbs w ≤ c.Circuit.maxFanin := by
  induction c using Circuit.rec with
  | input idx =>
    intro w hw
    simp [translate, ThresholdNetwork.allWeights] at hw
  | and inputs ih =>
    intro w hw
    simp only [translate, ThresholdNetwork.allWeights, List.mem_append] at hw
    cases hw with
    | inl h =>
      simp only [List.mem_replicate] at h
      obtain ⟨hpos, rfl⟩ := h
      have h1 : (1 : Nat) ≤ inputs.length := by
        cases inputs with
        | nil => simp at hpos
        | cons _ _ => simp
      simp only [Int.natAbs]
      exact le_trans h1 (le_max_left _ _)
    | inr h =>
      simp only [List.mem_join, List.mem_map] at h
      obtain ⟨tn, htn, hw⟩ := h
      obtain ⟨c', hc', rfl⟩ := by simpa [List.mem_map] using htn
      have hc := ih c' hc' w hw
      have hmem : c'.Circuit.maxFanin ∈ inputs.map Circuit.maxFanin :=
        List.mem_map.mpr ⟨c', hc', rfl⟩
      exact le_trans (le_trans hc (le_listMax hmem)) (le_max_right _ _)
  | or inputs ih =>
    intro w hw
    simp only [translate, ThresholdNetwork.allWeights, List.mem_append] at hw
    cases hw with
    | inl h =>
      simp only [List.mem_replicate] at h
      obtain ⟨hpos, rfl⟩ := h
      have h1 : (1 : Nat) ≤ inputs.length := by
        cases inputs with
        | nil => simp at hpos
        | cons _ _ => simp
      simp only [Int.natAbs]
      exact le_trans h1 (le_max_left _ _)
    | inr h =>
      simp only [List.mem_join, List.mem_map] at h
      obtain ⟨tn, htn, hw⟩ := h
      obtain ⟨c', hc', rfl⟩ := by simpa [List.mem_map] using htn
      have hc := ih c' hc' w hw
      have hmem : c'.Circuit.maxFanin ∈ inputs.map Circuit.maxFanin :=
        List.mem_map.mpr ⟨c', hc', rfl⟩
      exact le_trans (le_trans hc (le_listMax hmem)) (le_max_right _ _)
  | not c ih =>
    intro w hw
    simp only [translate, ThresholdNetwork.allWeights, List.mem_append] at hw
    cases hw with
    | inl h =>
      simp only [List.mem_singleton] at h
      rw [h]
      simp only [Int.natAbs]
      exact Nat.le_max_left _ _
    | inr h =>
      have hc := ih w h
      exact le_trans hc (le_max_right _ _)

-- =============================================================
-- Énoncé principal : conservation structurelle
-- =============================================================

theorem enonce (c : Circuit) :
    ∃ (size_factor : Nat),
      (translate c).ThresholdNetwork.size ≤ size_factor * c.Circuit.size ∧
      (translate c).ThresholdNetwork.depth = c.Circuit.depth ∧
      (translate c).ThresholdNetwork.maxFanin = c.Circuit.maxFanin ∧
      (∀ env : Nat → Bool,
        ThresholdNetwork.eval env (translate c) = Circuit.eval env c) ∧
      (∀ w ∈ ThresholdNetwork.allWeights (translate c),
        Int.natAbs w ≤ c.Circuit.maxFanin) := by
  refine ⟨1, ?_, ?_, ?_, ?_, ?_⟩
  · rw [translate_size, Nat.one_mul]
  · exact translate_depth c
  · exact translate_maxFanin c
  · exact fun env => translate_eval env c
  · exact translate_weights_bounded c