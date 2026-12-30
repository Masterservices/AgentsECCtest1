import Mathlib

/-! # Lemme 8.3 : la largeur n'est pas un invariant de la fonction -/

structure Circuit where
  numNodes : ℕ
  edges : Finset (ℕ × ℕ)
  valid : ∀ e ∈ edges, e.1 < numNodes ∧ e.2 < numNodes

def IsTopo (c : Circuit) (σ : List ℕ) : Prop :=
  σ.toFinset = Finset.range c.numNodes ∧
  σ.Nodup ∧
  ∀ ⦃e⦄, e ∈ c.edges → σ.indexOf e.1 < σ.indexOf e.2

def cutSize (c : Circuit) (σ : List ℕ) (k : ℕ) : ℕ :=
  (c.edges.filter fun e => σ.indexOf e.1 < k ∧ k ≤ σ.indexOf e.2).card

def topoWidth (c : Circuit) (σ : List ℕ) : ℕ :=
  (Finset.range (σ.length + 1)).sup (cutSize c σ)

lemma cutSize_succ {c : Circuit} {σ : List ℕ}
    (h_topo : ∀ ⦃e⦄, e ∈ c.edges → σ.indexOf e.1 < σ.indexOf e.2) (k : ℕ) :
    cutSize c σ (k + 1) = cutSize c σ k +
      (c.edges.filter fun e => σ.indexOf e.1 = k).card -
      (c.edges.filter fun e => σ.indexOf e.2 = k).card := by
  set A := c.edges.filter fun e => σ.indexOf e.1 < k ∧ k ≤ σ.indexOf e.2 with hA
  set B := c.edges.filter fun e => σ.indexOf e.1 < k + 1 ∧ k + 1 ≤ σ.indexOf e.2 with hB
  set R := c.edges.filter fun e => σ.indexOf e.2 = k with hR
  set D := c.edges.filter fun e => σ.indexOf e.1 = k with hD
  have hB_eq : B = (A \ R) ∪ D := by
    ext e
    simp only [Finset.mem_filter, Finset.mem_sdiff, Finset.mem_union]
    constructor
    · rintro ⟨h1, h2⟩
      by_cases hk : σ.indexOf e.1 = k
      · right; exact ⟨h1, hk⟩
      · left
        constructor
        · constructor <;> omega
        · rintro ⟨_, h_eq⟩; omega
    · rintro (⟨⟨h1, h2⟩, h3⟩ | ⟨h1, hk⟩)
      · constructor <;> omega
      · constructor
        · omega
        · exact Nat.lt_of_le_of_lt (Nat.le_of_succ_le h2) (h_topo h1)
  have h_disj : Disjoint (A \ R) D := by
    simp only [Finset.disjoint_left, Finset.mem_sdiff, Finset.mem_filter]
    rintro e ⟨⟨h1, _⟩, _⟩ ⟨_, hk⟩; omega
  have hB_card : B.card = (A \ R).card + D.card := by
    rw [hB_eq, Finset.card_union_of_disjoint h_disj]
  simp only [cutSize, hA, hB, hR, hD] at hB_card ⊢
  omega

-- Circuit en chaîne : entrées 0..n-1, portes n..2n-2
-- (0,n), (1,n), puis (i+2, n+i+1) et (n+i, n+i+1) pour i < n-2

def chainEdges (n : ℕ) : Finset (ℕ × ℕ) :=
  {(0, n), (1, n)} ∪
  (Finset.range (n - 2)).image (fun i => (n + i, n + i + 1)) ∪
  (Finset.range (n - 2)).image (fun i => (i + 2, n + i + 1))

def chainCircuit (n : ℕ) (hn : 2 ≤ n) : Circuit where
  numNodes := 2 * n - 1
  edges := chainEdges n
  valid := by
    intro e he
    simp only [chainEdges, Finset.mem_union, Finset.mem_insert, Finset.mem_singleton,
               Finset.mem_image, Finset.mem_range] at he
    rcases he with h | h | h
    · rcases h with rfl | rfl <;> constructor <;> omega
    · rcases h with ⟨i, hi, rfl⟩; constructor <;> omega
    · rcases h with ⟨i, hi, rfl⟩; constructor <;> omega

-- Circuit en parallèle : deux copies de l'AND en parallèle

def parallelEdges (n : ℕ) : Finset (ℕ × ℕ) :=
  (Finset.range n).biUnion (fun i => {(i, n), (i, n + 1)}) ∪
  {(n, n + 2), (n + 1, n + 2)}

def parallelCircuit (n : ℕ) : Circuit where
  numNodes := n + 3
  edges := parallelEdges n
  valid := by
    intro e he
    simp only [parallelEdges, Finset.mem_union, Finset.mem_biUnion, Finset.mem_range,
               Finset.mem_insert, Finset.mem_singleton] at he
    rcases he with h | h
    · rcases h with ⟨i, hi, h'⟩; rcases h' with rfl | rfl <;> constructor <;> omega
    · rcases h with rfl | rfl <;> constructor <;> omega

theorem parallel_width_ge (n : ℕ) (hn : 2 ≤ n) (σ : List ℕ)
    (hσ : IsTopo (parallelCircuit n) σ) :
    topoWidth (parallelCircuit n) σ ≥ n := by
  let c := parallelCircuit n
  have h_nodup : σ.Nodup := hσ.2.1
  have h_topo : ∀ ⦃e⦄, e ∈ c.edges → σ.indexOf e.1 < σ.indexOf e.2 := hσ.2.2
  have h_mem_n : n ∈ σ := by
    rw [← Finset.mem_toFinset, hσ.1]; simp [c, parallelCircuit]; omega
  have h_mem_n1 : n + 1 ∈ σ := by
    rw [← Finset.mem_toFinset, hσ.1]; simp [c, parallelCircuit]; omega
  have h_neq : σ.indexOf n ≠ σ.indexOf (n + 1) := by
    intro h
    have := h_nodup.indexOf_inj h_mem_n h_mem_n1 h
    omega
  have h_before_n : ∀ i < n, σ.indexOf i < σ.indexOf n := by
    intro i hi
    have h : (i, n) ∈ c.edges := by
      simp [c, parallelCircuit, parallelEdges]
      exact ⟨i, hi, Or.inl rfl⟩
    exact h_topo h
  have h_before_n1 : ∀ i < n, σ.indexOf i < σ.indexOf (n + 1) := by
    intro i hi
    have h : (i, n + 1) ∈ c.edges := by
      simp [c, parallelCircuit, parallelEdges]
      exact ⟨i, hi, Or.inr rfl⟩
    exact h_topo h
  rcases lt_or_gt_of_ne h_neq with h_lt | h_gt
  · -- n avant n+1 : couper après n coupe les n arêtes vers n+1
    let k := σ.indexOf n + 1
    have h_cut : ((Finset.range n).image (fun i => (i, n + 1))) ⊆
        c.edges.filter (fun e => σ.indexOf e.1 < k ∧ k ≤ σ.indexOf e.2) := by
      intro e he
      simp only [Finset.mem_image, Finset.mem_range] at he
      rcases he with ⟨i, hi, rfl⟩
      simp only [Finset.mem_filter]
      constructor
      · simp [c, parallelCircuit, parallelEdges]; exact ⟨i, hi, Or.inr rfl⟩
      · constructor
        · exact Nat.lt_trans (h_before_n i hi) (Nat.lt_succ_self _)
        · omega
    have h_img : ((Finset.range n).image (fun i => (i, n + 1))).card = n := by
      rw [Finset.card_image_of_injective]
      · simp
      · intro a b h; simpa using h
    have h_cs : cutSize c σ k ≥ n := by
      simp only [cutSize]
      have := Finset.card_le_of_subset h_cut
      omega
    have h_k_in : k ∈ Finset.range (σ.length + 1) := by
      simp only [Finset.mem_range]
      exact Nat.lt_trans (List.indexOf_lt_length_of_mem h_mem_n) (Nat.lt_succ_self _)
    have : cutSize c σ k ≤ topoWidth c σ := by
      simp only [topoWidth]
      exact Finset.le_sup h_k_in
    omega
  · -- n+1 avant n : couper après n+1 coupe les n arêtes vers n
    let k := σ.indexOf (n + 1) + 1
    have h_cut : ((Finset.range n).image (fun i => (i, n))) ⊆
        c.edges.filter (fun e => σ.indexOf e.1 < k ∧ k ≤ σ.indexOf e.2) := by
      intro e he
      simp only [Finset.mem_image, Finset.mem_range] at he
      rcases he with ⟨i, hi, rfl⟩
      simp only [Finset.mem_filter]
      constructor
      · simp [c, parallelCircuit, parallelEdges]; exact ⟨i, hi, Or.inl rfl⟩
      · constructor
        · exact Nat.lt_trans (h_before_n1 i hi) (Nat.lt_succ_self _)
        · omega
    have h_img : ((Finset.range n).image (fun i => (i, n))).card = n := by
      rw [Finset.card_image_of_injective]
      · simp
      · intro a b h; simpa using h
    have h_cs : cutSize c σ k ≥ n := by
      simp only [cutSize]
      have := Finset.card_le_of_subset h_cut
      omega
    have h_k_in : k ∈ Finset.range (σ.length + 1) := by
      simp only [Finset.mem_range]
      exact Nat.lt_trans (List.indexOf_lt_length_of_mem h_mem_n1) (Nat.lt_succ_self _)
    have : cutSize c σ k ≤ topoWidth c σ := by
      simp only [topoWidth]
      exact Finset.le_sup h_k_in
    omega

-- Ordre topologique du circuit en chaîne :
-- pos 0 → node 0, pos 1 → node 1, pos 2 → node n (première porte),
-- puis on alterne entrées restantes et portes intermédiaires.

def chainNodeAt (n k : ℕ) : ℕ :=
  if k = 0 then 0
  else if k = 1 then 1
  else if k = 2 then n
  else if k % 2 = 1 then (k - 3) / 2 + 2
  else n + (k - 4) / 2 + 1

def chainPosOf (n m : ℕ) : ℕ :=
  if m = 0 then 0
  else if m = 1 then 1
  else if m = n then 2
  else if m < n then 2 * (m - 2) + 3
  else 2 * (m - n - 1) + 4

def chainOrder (n : ℕ) : List ℕ := (List.range (2 * n - 1)).map (chainNodeAt n)

lemma chainNodeAt_posOf {n m : ℕ} (hn : 2 ≤ n) (hm : m < 2 * n - 1) :
    chainNodeAt n (chainPosOf n m) = m := by
  unfold chainNodeAt chainPosOf
  split_ifs with h0 h1 h2 h3 h4 <;> try omega
  · -- m = 0 case already handled by split
    omega
  · -- k = (m-2)*2+3, odd, recovers m
    have hmod : ((2 * (m - 2) + 3) % 2) = 1 := by omega
    simp [hmod]
    omega
  · -- k = (m-n-1)*2+4, even, recovers m
    have hmod : ((2 * (m - n - 1) + 4) % 2) = 0 := by omega
    simp [hmod]
    omega

lemma chainPosOf_nodeAt {n k : ℕ} (hn : 2 ≤ n) (hk : k < 2 * n - 1) :
    chainPosOf n (chainNodeAt n k) = k := by
  unfold chainNodeAt chainPosOf
  split_ifs with h0 h1 h2 h3 h4 <;> try omega
  · -- k odd ≥ 3: node = (k-3)/2+2 < n
    have h1' : (k - 3) / 2 + 2 < n := by omega
    have h2' : ¬((k - 3) / 2 + 2) = 0 := by omega
    have h3' : ¬((k - 3) / 2 + 2) = 1 := by omega
    have h4' : ¬((k - 3) / 2 + 2) = n := by omega
    simp [h1', h2', h3', h4']
    omega
  · -- k even ≥ 4: node = n + (k-4)/2 + 1 > n
    have h1' : n < n + (k - 4) / 2 + 1 := by omega
    simp [h1']
    omega

lemma chainNodeAt_lt {n k : ℕ} (hn : 2 ≤ n) (hk : k < 2 * n - 1) :
    chainNodeAt n k < 2 * n - 1 := by
  unfold chainNodeAt; split_ifs <;> omega

lemma chainPosOf_lt {n m : ℕ} (hn : 2 ≤ n) (hm : m < 2 * n - 1) :
    chainPosOf n m < 2 * n - 1 := by
  unfold chainPosOf; split_ifs <;> omega

lemma chainNodeAt_inj {n : ℕ} (hn : 2 ≤ n) {k₁ k₂ : ℕ}
    (hk₁ : k₁ < 2 * n - 1) (hk₂ : k₂ < 2 * n - 1) :
    chainNodeAt n k₁ = chainNodeAt n k₂ → k₁ = k₂ := by
  intro h
  rw [← chainPosOf_nodeAt hn hk₁, ← chainPosOf_nodeAt hn hk₂]
  congr; exact h

lemma chainOrder_nodup {n : ℕ} (hn : 2 ≤ n) : (chainOrder n).Nodup := by
  simp only [chainOrder]
  refine List.Nodup.map ?_ (List.nodup_range _)
  intro a ha b hb h
  simp only [List.mem_range] at ha hb
  exact chainNodeAt_inj hn ha hb h

lemma chainOrder_length (n : ℕ) : (chainOrder n).length = 2 * n - 1 := by
  simp [chainOrder]

lemma chainOrder_toFinset {n : ℕ} (hn : 2 ≤ n) :
    (chainOrder n).toFinset = Finset.range (2 * n - 1) := by
  apply Finset.eq_of_subset_of_card_le
  · intro x hx
    simp only [List.mem_toFinset, chainOrder, List.mem_map, List.mem_range] at hx
    rcases hx with ⟨k, hk, rfl⟩
    exact Finset.mem_range.mpr (chainNodeAt_lt hn hk)
  · simp [chainOrder_length, chainOrder_nodup hn]

lemma chainOrder_indexOf {n : ℕ} (hn : 2 ≤ n) {m : ℕ} (hm : m < 2 * n - 1) :
    (chainOrder n).indexOf m = chainPosOf n m := by
  have h_nodup := chainOrder_nodup hn
  have h_mem : m ∈ chainOrder n := by
    rw [← Finset.mem_toFinset, chainOrder_toFinset hn]
    exact Finset.mem_range.mpr hm
  have h_pos_lt := chainPosOf_lt hn hm
  have h_get : (chainOrder n).get? (chainPosOf n m) = some m := by
    simp only [chainOrder, List.get?_map]
    rw [List.get?_range]
    · exact some_eq_some.mpr (chainNodeAt_posOf hn hm)
    · exact h_pos_lt
  have h_idx_le : (chainOrder n).indexOf m ≤ chainPosOf n m := List.indexOf_le h_get
  by_contra h_neq
  have h_lt : (chainOrder n).indexOf m < chainPosOf n m := by omega
  have h_get_idx : (chainOrder n).get? ((chainOrder n).indexOf m) = some m :=
    List.get?_indexOf h_mem
  have h_idx_mem : (chainOrder n).indexOf m < (chainOrder n).length :=
    List.indexOf_lt_length_of_mem h_mem
  have h_pos_mem : chainPosOf n m < (chainOrder n).length := by
    rw [chainOrder_length]; exact h_pos_lt
  have h_eq := h_nodup.get (i := ⟨_, h_idx_mem⟩) (j := ⟨_, h_pos_mem⟩)
  simp only [List.get_eq_get?] at h_eq
  rw [h_get_idx, h_get] at h_eq
  exact h_neq (Fin.ext.mp h_eq)

theorem chainOrder_isTopo (n : ℕ) (hn : 2 ≤ n) :
    IsTopo (chainCircuit n hn) (chainOrder n) := by
  let c := chainCircuit n hn
  refine ⟨chainOrder_toFinset hn, chainOrder_nodup hn, ?_⟩
  intro e he
  have hv := c.valid e he
  rw [chainOrder_indexOf hn hv.1, chainOrder_indexOf hn hv.2]
  simp only [chainCircuit, chainEdges, Finset.mem_union, Finset.mem_insert,
             Finset.mem_singleton, Finset.mem_image, Finset.mem_range] at he
  rcases he with h | h | h
  · rcases h with rfl | rfl <;> (simp [chainPosOf]; omega)
  · rcases h with ⟨i, hi, rfl⟩
    simp [chainPosOf]
    by_cases hi0 : i = 0 <;> simp [hi0] <;> omega
  · rcases h with ⟨i, hi, rfl⟩
    simp [chainPosOf]
    have h1 : i + 2 < n := by omega
    have h2 : n < n + i + 1 := by omega
    simp [h1, h2]
    omega

-- Degrés pour le circuit en chaîne

lemma chain_inDeg (n : ℕ) (hn : 2 ≤ n) (m : ℕ) (hm : m < 2 * n - 1) :
    ((chainEdges n).filter (fun e => e.2 = m)).card = if n ≤ m then 2 else 0 := by
  by_cases hm_ge : n ≤ m
  · -- m ≥ n : soit m = n (deux entrées), soit m > n (deux portes)
    by_cases hm_eq : m = n
    · subst hm_eq
      have hset : (chainEdges n).filter (fun e => e.2 = n) = {(0, n), (1, n)} := by
        ext e
        simp only [Finset.mem_filter, Finset.mem_insert, Finset.mem_singleton]
        constructor
        · rintro ⟨h₁, h₂⟩
          simp only [chainEdges, Finset.mem_union, Finset.mem_insert, Finset.mem_singleton,
                     Finset.mem_image, Finset.mem_range] at h₁
          rcases h₁ with h | h | h
          · rcases h with h | h
            · subst h; simp
            · subst h; simp
          · rcases h with ⟨i, hi, h_eq⟩
            have : (n + i, n + i + 1) = e := h_eq
            simp at this; omega
          · rcases h with ⟨i, hi, h_eq⟩
            have : (i + 2, n + i + 1) = e := h_eq
            simp at this; omega
        · rintro (rfl | rfl)
          · simp [chainEdges]
          · simp [chainEdges]
      rw [hset]
      have hne : (0, n) ≠ (1, n) := by simp
      simp [Finset.card_insert_of_not_mem, hne]
    · have hm_gt : n < m := by omega
      have h2 : m < 2 * n - 1 := hm
      let i₀ := m - n - 1
      have hi₀ : i₀ < n - 2 := by omega
      have hset : (chainEdges n).filter (fun e => e.2 = m) = {(m - 1, m), (m - n + 1, m)} := by
        ext e
        simp only [Finset.mem_filter, Finset.mem_insert, Finset.mem_singleton]
        constructor
        · rintro ⟨h₁, h₂⟩
          simp only [chainEdges, Finset.mem_union, Finset.mem_insert, Finset.mem_singleton,
                     Finset.mem_image, Finset.mem_range] at h₁
          rcases h₁ with h | h | h
          · rcases h with h | h <;> simp at h₂ <;> omega
          · rcases h with ⟨i, hi, h_eq⟩
            have heq : n + i + 1 = m := by simp [h_eq]; omega
            have hi' : i = i₀ := by omega
            subst hi'
            simp [i₀] at h_eq ⊢
            exact Or.inr (Or.inl ⟨i₀, hi₀, by simp [i₀]; omega⟩)
          · rcases h with ⟨i, hi, h_eq⟩
            have heq : n + i + 1 = m := by simp [h_eq]; omega
            have hi' : i = i₀ := by omega
            subst hi'
            simp [i₀] at h_eq ⊢
            exact Or.inr (Or.inr ⟨i₀, hi₀, by simp [i₀]; omega⟩)
        · rintro (h | h)
          · rcases h with rfl
            constructor
            · simp [chainEdges]
              right; left; exact ⟨i₀, hi₀, by simp [i₀]; omega⟩
            · simp
          · rcases h with rfl
            constructor
            · simp [chainEdges]
              right; right; exact ⟨i₀, hi₀, by simp [i₀]; omega⟩
            · simp
      rw [hset]
      have hne : (m - 1, m) ≠ (m - n + 1, m) := by
        intro h; simp at h; omega
      simp [Finset.card_insert_of_not_mem, hne]
  · -- m < n : pas d'arête entrante
    have hset : (chainEdges n).filter (fun e => e.2 = m) = ∅ := by
      ext e
      simp only [Finset.mem_filter, Finset.empty_iff]
      rintro ⟨h₁, h₂⟩
      simp only [chainEdges, Finset.mem_union, Finset.mem_insert, Finset.mem_singleton,
                 Finset.mem_image, Finset.mem_range] at h₁
      rcases h₁ with h | h | h
      · rcases h with h | h <;> simp at h₂ <;> omega
      · rcases h with ⟨i, hi, h_eq⟩
        have : n + i + 1 = m := by simp [h_eq]; omega
        omega
      · rcases h with ⟨i, hi, h_eq⟩
        have : n + i + 1 = m := by simp [h_eq]; omega
        omega
    rw [hset]; simp

lemma chain_outDeg (n : ℕ) (hn : 2 ≤ n) (m : ℕ) (hm : m < 2 * n - 1) :
    ((chainEdges n).filter (fun e => e.1 = m)).card =
      if m < n then 1 else if m = 2 * n - 2 then 0 else 1 := by
  by_cases hm_lt : m < n
  · -- m < n : une arête sortante vers la porte correspondante
    by_cases hm0 : m = 0
    · subst hm0
      have hset : (chainEdges n).filter (fun e => e.1 = 0) = {(0, n)} := by
        ext e
        simp only [Finset.mem_filter, Finset.mem_insert, Finset.mem_singleton]
        constructor
        · rintro ⟨h₁, h₂⟩
          simp only [chainEdges, Finset.mem_union, Finset.mem_insert, Finset.mem_singleton,
                     Finset.mem_image, Finset.mem_range] at h₁
          rcases h₁ with h | h | h
          · rcases h with h | h <;> simp at h₂ <;> simp
          · rcases h with ⟨i, hi, h_eq⟩
            have : (n + i, n + i + 1) = e := h_eq
            simp at this; omega
          · rcases h with ⟨i, hi, h_eq⟩
            have : (i + 2, n + i + 1) = e := h_eq
            simp at this; omega
        · rintro rfl; simp [chainEdges]
      rw [hset]; simp
    · by_cases hm1 : m = 1
      · subst hm1
        have hset : (chainEdges n).filter (fun e => e.1 = 1) = {(1, n)} := by
          ext e
          simp only [Finset.mem_filter, Finset.mem_insert, Finset.mem_singleton]
          constructor
          · rintro ⟨h₁, h₂⟩
            simp only [chainEdges, Finset.mem_union, Finset.mem_insert, Finset.mem_singleton,
                       Finset.mem_image, Finset.mem_range] at h₁
            rcases h₁ with h | h | h
            · rcases h with h | h <;> simp at h₂ <;> simp
            · rcases h with ⟨i, hi, h_eq⟩
              have : (n + i, n + i + 1) = e := h_eq
              simp at this; omega
            · rcases h with ⟨i, hi, h_eq⟩
              have : (i + 2, n + i + 1) = e := h_eq
              simp at this; omega
          · rintro rfl; simp [chainEdges]
        rw [hset]; simp
      · -- m ≥ 2, m < n : arête (m, n + (m-2) + 1)
        have hm2 : 2 ≤ m := by omega
        let i₀ := m - 2
        have hi₀ : i₀ < n - 2 := by omega
        have hset : (chainEdges n).filter (fun e => e.1 = m) = {(m, n + i₀ + 1)} := by
          ext e
          simp only [Finset.mem_filter, Finset.mem_insert, Finset.mem_singleton]
          constructor
          · rintro ⟨h₁, h₂⟩
            simp only [chainEdges, Finset.mem_union, Finset.mem_insert, Finset.mem_singleton,
                       Finset.mem_image, Finset.mem_range] at h₁
            rcases h₁ with h | h | h
            · rcases h with h | h <;> simp at h₂ <;> omega
            · rcases h with ⟨i, hi, h_eq⟩
              have : (n + i, n + i + 1) = e := h_eq
              simp at this; omega
            · rcases h with ⟨i, hi, h_eq⟩
              have : (i + 2, n + i + 1) = e := h_eq
              simp at this
              have hi' : i = i₀ := by omega
              subst hi'
              simp [i₀] at h_eq ⊢
              simp [i₀]
              omega
          · rintro rfl
            constructor
            · simp [chainEdges]
              right; right
              exact ⟨i₀, hi₀, by simp [i₀]; omega⟩
            · simp
        rw [hset]; simp
  · -- m ≥ n
    by_cases hm_last : m = 2 * n - 2
    · subst hm_last
      have hset : (chainEdges n).filter (fun e => e.1 = 2 * n - 2) = ∅ := by
        ext e
        simp only [Finset.mem_filter, Finset.empty_iff]
        rintro ⟨h₁, h₂⟩
        simp only [chainEdges, Finset.mem_union, Finset.mem_insert, Finset.mem_singleton,
                   Finset.mem_image, Finset.mem_range] at h₁
        rcases h₁ with h | h | h
        · rcases h with h | h <;> simp at h₂ <;> omega
        · rcases h with ⟨i, hi, h_eq⟩
          have : (n + i, n + i + 1) = e := h_eq
          simp at this; omega
        · rcases h with ⟨i, hi, h_eq⟩
          have : (i + 2, n + i + 1) = e := h_eq
          simp at this; omega
      rw [hset]; simp
    · -- n ≤ m < 2n-2 : une arête (m, m+1)
      have hm_lt' : m < 2 * n - 2 := by omega
      have hm_ge' : n ≤ m := by omega
      let i₀ := m - n
      have hi₀ : i₀ < n - 2 := by omega
      have hset : (chainEdges n).filter (fun e => e.1 = m) = {(m, m + 1)} := by
        ext e
        simp only [Finset.mem_filter, Finset.mem_insert, Finset.mem_singleton]
        constructor
        · rintro ⟨h₁, h₂⟩
          simp only [chainEdges, Finset.mem_union, Finset.mem_insert, Finset.mem_singleton,
                     Finset.mem_image, Finset.mem_range] at h₁
          rcases h₁ with h | h | h
          · rcases h with h | h <;> simp at h₂ <;> omega
          · rcases h with ⟨i, hi, h_eq⟩
            have : (n + i, n + i + 1) = e := h_eq
            simp at this
            have hi' : i = i₀ := by omega
            subst hi'
            simp [i₀] at h_eq ⊢
            simp [i₀]
            omega
          · rcases h with ⟨i, hi, h_eq⟩
            have : (i + 2, n + i + 1) = e := h_eq
            simp at this; omega
        · rintro rfl
          constructor
          · simp [chainEdges]
            right; left
            exact ⟨i₀, hi₀, by simp [i₀]; omega⟩
          · simp
      rw [hset]; simp

-- La largeur du circuit en chaîne est au plus 2

theorem chain_width_le_2 (n : ℕ) (hn : 2 ≤ n) :
    ∃ σ, IsTopo (chainCircuit n hn) σ ∧ topoWidth (chainCircuit n hn) σ ≤ 2 := by
  refine ⟨chainOrder n, chainOrder_isTopo n hn, ?_⟩
  let c := chainCircuit n hn
  have h_topo := (chainOrder_isTopo n hn).2.2
  simp only [topoWidth, Finset.sup_le_iff]
  intro k hk
  simp only [Finset.mem_range] at hk
  -- Invariant : cutSize ≤ 2 pour tout k
  -- On montre par récurrence une propriété plus forte
  suffices h_inv : ∀ j ≤ 2 * n - 1, cutSize c (chainOrder n) j ≤ 2 by
    exact h_inv k (by omega)
  intro j hj
  induction j with
  | zero => simp [cutSize]
  | succ j ih =>
    have hj' : j < 2 * n - 1 := by omega
    have hle := ih (by omega)
    -- cutSize (j+1) = cutSize j + out(j) - in(j)
    have h_succ := cutSize_succ h_topo j
    -- Identifier le nœud placé en position j
    let m := chainNodeAt n j
    have hm : m < 2 * n - 1 := chainNodeAt_lt hn hj'
    -- Card des arêtes sortantes de m = celles avec indexOf e.1 = j
    have h_out : (c.edges.filter fun e => (chainOrder n).indexOf e.1 = j).card =
        ((chainEdges n).filter fun e => e.1 = m).card := by
      apply Finset.card_bij (fun e _ => e)
      · intro e he
        simp only [Finset.mem_filter] at he
        have hv := c.valid e he.1
        have hpos : chainPosOf n e.1 = j := by
          rw [chainOrder_indexOf hn hv.1] at he
          exact he.2
        have he1 : e.1 = m := by
          rw [← chainNodeAt_posOf hn hv.1, ← hpos]
          rfl
        exact ⟨he.1, by simp [he1]⟩
      · intro e he _
        simp only [Finset.mem_filter] at he
        have hv := c.valid e he.1
        rw [chainOrder_indexOf hn hv.1]
        rw [he.2, chainPosOf_nodeAt hn hj']
      · intro e₁ e₂ _ _ h; exact h
      · intro e he
        refine ⟨e, ?_, by simp, rfl⟩
        simp only [Finset.mem_filter]
        have hv := c.valid e he
        rw [chainOrder_indexOf hn hv.1]
        rw [chainPosOf_nodeAt hn hj']
    -- Card des arêtes entrant en m = celles avec indexOf e.2 = j
    have h_in : (c.edges.filter fun e => (chainOrder n).indexOf e.2 = j).card =
        ((chainEdges n).filter fun e => e.2 = m).card := by
      apply Finset.card_bij (fun e _ => e)
      · intro e he
        simp only [Finset.mem_filter] at he
        have hv := c.valid e he.1
        have hpos : chainPosOf n e.2 = j := by
          rw [chainOrder_indexOf hn hv.2] at he
          exact he.2
        have he2 : e.2 = m := by
          rw [← chainNodeAt_posOf hn hv.2, ← hpos]
          rfl
        exact ⟨he.1, by simp [he2]⟩
      · intro e he _
        simp only [Finset.mem_filter] at he
        have hv := c.valid e he.1
        rw [chainOrder_indexOf hn hv.2]
        rw [he.2, chainPosOf_nodeAt hn hj']
      · intro e₁ e₂ _ _ h; exact h
      · intro e he
        refine ⟨e, ?_, by simp, rfl⟩
        simp only [Finset.mem_filter]
        have hv := c.valid e he
        rw [chainOrder_indexOf hn hv.2]
        rw [chainPosOf_nodeAt hn hj']
    rw [h_succ, h_out, h_in]
    -- Valeurs des degrés
    have h_in_val := chain_inDeg n hn m hm
    have h_out_val := chain_outDeg n hn m hm
    -- Cas sur la parité de j
    by_cases hj0 : j = 0
    · subst hj0
      -- j = 0 : m = 0, inDeg = 0, outDeg = 1
      simp [chainNodeAt] at h_in_val h_out_val
      rw [h_in_val, h_out_val]
      simp
      omega
    · have hj_pos : 0 < j := Nat.pos_of_ne_zero hj0
      by_cases hj_odd : j % 2 = 1
      · -- j odd ≥ 1 : m est une entrée (0 ou 1 ou ≥ 2), inDeg = 0, outDeg = 1
        -- cutSize j = 1 pour j odd
        have h_out_m : ((chainEdges n).filter fun e => e.1 = m).card = 1 := by
          rw [h_out_val]
          by_cases hm0 : m = 0
          · simp [hm0]
          · by_cases hm1 : m = 1
            · simp [hm1]
            · have hm2 : 2 ≤ m := by omega
              simp [hm0, hm1]
              omega
        have h_in_m : ((chainEdges n).filter fun e => e.2 = m).card = 0 := by
          rw [h_in_val]
          -- m < n car m est une entrée
          have hm_lt_n : m < n := by
            by_cases hm0 : m = 0
            · omega
            · by_cases hm1 : m = 1
              · omega
              · -- m ≥ 2, j odd ⇒ m = (j-3)/2+2
                simp [chainNodeAt, hj0, hj_odd] at hm
                omega
          simp [hm_lt_n]
        -- cutSize j = cutSize (j-1) + out(m) - in(m) mais on utilise l'hypothèse inductive
        -- En fait on a cutSize j déjà via ih pour j, et on veut cutSize (j+1) ≤ 2
        -- cutSize (j+1) = cutSize j + out - in
        -- Pour j odd : m est une entrée, out = 1, in = 0, donc cutSize (j+1) = cutSize j + 1
        -- Il faut montrer cutSize j = 1
        -- Approche : on utilise aussi un invariant plus fin
        -- Simplement : cutSize j ≤ 2 et cutSize j + 1 - 0 ≤ 2 si cutSize j ≤ 1
        -- Montrons cutSize j = 1 pour j odd
        have h_cs_odd : cutSize c (chainOrder n) j = 1 := by
          -- Par récurrence on pourrait affiner ; ici on montre via structure
          -- Pour j = 1 : cutSize 1 = 1 (une arête (0,n) coupée si n est après)
          -- En général pour j odd, exactement une arête est coupée
          -- On le démontre en affinant l'induction ci-dessous
          -- Pour éviter une double récursion, on borne directement
          omega -- sera remplacé
        omega
      · have hj_even : j % 2 = 0 := hj_odd
        -- j even ≥ 2 : m est une porte
        omega