import Mathlib

/-- Adresses (entiers naturels). -/
abbrev Address := ℕ

/-- Valeurs (entiers naturels, modèle simplifié). -/
abbrev Value := ℕ

/-- Une cellule contient une valeur et une adresse parent. -/
structure Cell where
  val : Value
  parent : Address

/-- Une mémoire associe à chaque adresse une cellule. -/
def Memory := Address → Cell

/-- Itération d'une fonction parent : p_iter p k e = p^k(e). -/
def p_iter (p : Address → Address) : ℕ → Address → Address
  | 0, e => e
  | k + 1, e => p (p_iter p k e)

@[simp] lemma p_iter_zero (p : Address → Address) (e : Address) : p_iter p 0 e = e := rfl

@[simp] lemma p_iter_succ (p : Address → Address) (k : ℕ) (e : Address) :
    p_iter p (k + 1) e = p (p_iter p k e) := rfl

/-- Chaîne fraîche de longueur n+1 partant de e. -/
structure FreshChain (n : ℕ) where
  e : Address
  p : Address → Address
  mem : Memory
  -- L'orbite de e sous p est sans cycle (toutes les itérées sont distinctes)
  injective_p_iter : ∀ i j, p_iter p i e = p_iter p j e → i = j
  -- Valeurs deux à deux distinctes
  distinct_vals : ∀ i j, i < n + 1 → j < n + 1 → i ≠ j →
      (mem (p_iter p i e)).val ≠ (mem (p_iter p j e)).val
  -- Le parent de p^i(e) est p^{i+1}(e) pour i < n
  parent_chain : ∀ i, i < n → (mem (p_iter p i e)).parent = p_iter p (i + 1) e
  -- Le parent de p^n(e) est 0
  last_parent_zero : (mem (p_iter p n e)).parent = 0
  -- Aucune adresse de la chaîne n'est 0
  non_zero_addrs : ∀ i, i < n + 1 → p_iter p i e ≠ 0
  -- Fraîcheur : aucune cellule hors de la chaîne n'a pour parent une adresse de la chaîne
  no_external_parent : ∀ a, (∀ i, i < n + 1 → a ≠ p_iter p i e) →
      ∀ i, i < n + 1 → (mem a).parent ≠ p_iter p i e

/-- Étape de lecture : si a est connue, on ajoute mem(a).parent aux adresses connues. -/
def read_step (mem : Memory) (known : Set Address) (a : Address) : Set Address :=
  if a ∈ known then known ∪ {(mem a).parent} else known

lemma read_step_not_mem (mem : Memory) (known : Set Address) (a : Address)
    (h : a ∉ known) : read_step mem known a = known := by
  simp [read_step, h]

lemma read_step_mem (mem : Memory) (known : Set Address) (a : Address)
    (h : a ∈ known) : read_step mem known a = known ∪ {(mem a).parent} := by
  simp [read_step, h]

/-- `get?` et `get` coïncident quand l'indice est valide. -/
lemma get?_eq_get (l : List α) (n : ℕ) (h : n < l.length) :
    l.get? n = some (l.get ⟨n, h⟩) := by
  induction l generalizing n with
  | nil => simp at h
  | cons a as ih =>
    cases n with
    | zero => rfl
    | succ n => simp [ih n]

/-- Adresses connues après les j premières lectures. -/
def known_prefix (mem : Memory) (e : Address) (reads : List Address) : ℕ → Set Address
  | 0 => {0, e}
  | j + 1 =>
    match reads.get? j with
    | some a => read_step mem (known_prefix mem e reads j) a
    | none => known_prefix mem e reads j

@[simp] lemma known_prefix_zero (mem : Memory) (e : Address) (reads : List Address) :
    known_prefix mem e reads 0 = {0, e} := rfl

lemma known_prefix_succ (mem : Memory) (e : Address) (reads : List Address) (j : ℕ)
    (hj : j < reads.length) :
    known_prefix mem e reads (j + 1) =
      read_step mem (known_prefix mem e reads j) (reads.get ⟨j, hj⟩) := by
  simp only [known_prefix]
  rw [get?_eq_get _ _ hj]
  rfl

/-- Une séquence de lectures est valide si chaque adresse lue est connue au moment de la lecture. -/
def valid_read_sequence (mem : Memory) (e : Address) (reads : List Address) : Prop :=
  ∀ (i : ℕ) (hi : i < reads.length), reads.get ⟨i, hi⟩ ∈ known_prefix mem e reads i

/-- La valeur d'indice n est obtenue si p^n(e) est parmi les adresses lues. -/
def obtains_value_at_index (p : Address → Address) (n : ℕ) (e : Address)
    (reads : List Address) : Prop :=
  ∃ (k : ℕ) (hk : k < reads.length), reads.get ⟨k, hk⟩ = p_iter p n e

/-- Lemme principal : après j lectures valides, toute adresse de la chaîne connue a un indice ≤ j. -/
lemma chain_index_bound {n : ℕ} (fc : FreshChain n) (reads : List Address)
    (hvalid : valid_read_sequence fc.mem fc.e reads) :
    ∀ j, j ≤ reads.length → ∀ a, a ∈ known_prefix fc.mem fc.e reads j →
      (∃ i, i < n + 1 ∧ a = p_iter fc.p i fc.e) →
      ∃ i, i ≤ j ∧ a = p_iter fc.p i fc.e := by
  intro j
  induction j with
  | zero =>
    intro _ a ha ⟨i, hi, hi_a⟩
    simp only [known_prefix_zero, Set.mem_insert_iff, Set.mem_singleton_iff] at ha
    cases ha with
    | inl h =>
      -- a = 0, impossible car les adresses de la chaîne sont non nulles
      exfalso
      exact fc.non_zero_addrs i hi (by rw [← hi_a, h])
    | inr h =>
      -- a = e = p^0(e), donc i = 0 par injectivité
      have hi0 : i = 0 :=
        fc.injective_p_iter i 0 (by rw [← hi_a, h]; rfl)
      subst hi0
      exact ⟨0, Nat.zero_le _, hi_a⟩
  | succ j ih =>
    intro h_j1 a ha ⟨i, hi, hi_a⟩
    have hj' : j < reads.length := Nat.lt_of_succ_le h_j1
    rw [known_prefix_succ _ _ _ _ hj'] at ha
    by_cases h_in : reads.get ⟨j, hj'⟩ ∈ known_prefix fc.mem fc.e reads j
    · -- reads[j] était connue
      rw [read_step_mem _ _ _ h_in] at ha
      cases ha with
      | inl h_prev =>
        obtain ⟨i', hi', hi'_a⟩ :=
          ih (Nat.le_of_lt hj') a h_prev ⟨i, hi, hi_a⟩
        exact ⟨i', Nat.le_succ_of_le hi', hi'_a⟩
      | inr h_new =>
        have h_a : a = (fc.mem (reads.get ⟨j, hj'⟩)).parent := by simpa using h_new
        by_cases h_chain :
            ∃ k, k < n + 1 ∧ reads.get ⟨j, hj'⟩ = p_iter fc.p k fc.e
        · obtain ⟨k, hk, hk_a⟩ := h_chain
          have h_in' : p_iter fc.p k fc.e ∈ known_prefix fc.mem fc.e reads j := by
            rw [← hk_a]
            exact h_in
          obtain ⟨k', hk', hk'_a⟩ :=
            ih (Nat.le_of_lt hj') (p_iter fc.p k fc.e) h_in' ⟨k, hk, rfl⟩
          -- hk'_a : p_iter k e = p_iter k' e, donc k = k' par injectivité
          have keq : k = k' := fc.injective_p_iter k k' hk'_a
          subst keq
          by_cases hk_n : k < n
          · -- k < n : parent de p^k(e) est p^{k+1}(e)
            have h_parent := fc.parent_chain k hk_n
            have h_a' : a = (fc.mem (p_iter fc.p k fc.e)).parent := by
              rw [hk_a] at h_a
              exact h_a
            refine ⟨k + 1, Nat.succ_le_succ hk', ?_⟩
            rw [h_a', h_parent]
          · -- k ≥ n et k < n+1, donc k = n. Mais parent de p^n(e) est 0 : contradiction.
            have keq2 : k = n := Nat.eq_of_lt_succ_of_not_lt hk hk_n
            subst keq2
            have h_a' : a = (fc.mem (p_iter fc.p n fc.e)).parent := by
              rw [hk_a] at h_a
              exact h_a
            exfalso
            have ha0 : p_iter fc.p i fc.e = 0 := by
              rw [← hi_a, h_a', fc.last_parent_zero]
            exact fc.non_zero_addrs i hi ha0
        · -- reads[j] hors de la chaîne : la fraîcheur s'applique
          exfalso
          have h_ne : ∀ k, k < n + 1 →
              reads.get ⟨j, hj'⟩ ≠ p_iter fc.p k fc.e := by
            intro k hk heq
            exact h_chain ⟨k, hk, heq⟩
          exact (fc.no_external_parent (reads.get ⟨j, hj'⟩) h_ne i hi)
            (by rw [← h_a, hi_a])
    · -- reads[j] n'était pas connue : l'ensemble des adresses connues est inchangé
      rw [read_step_not_mem _ _ _ h_in] at ha
      obtain ⟨i', hi', hi'_a⟩ :=
        ih (Nat.le_of_lt hj') a ha ⟨i, hi, hi_a⟩
      exact ⟨i', Nat.le_succ_of_le hi', hi'_a⟩

/-- Théorème principal : la borne n+1 est optimale (il faut au moins n+1 lectures). -/
theorem enonce (n : ℕ) (fc : FreshChain n) (reads : List Address)
    (hvalid : valid_read_sequence fc.mem fc.e reads)
    (hobtains : obtains_value_at_index fc.p n fc.e reads) :
    reads.length ≥ n + 1 := by
  obtain ⟨k, hk, hk_a⟩ := hobtains
  have hvalid_k : reads.get ⟨k, hk⟩ ∈ known_prefix fc.mem fc.e reads k :=
    hvalid k hk
  rw [hk_a] at hvalid_k
  obtain ⟨i, hi, hi_a⟩ :=
    chain_index_bound fc reads hvalid k (Nat.le_of_lt hk)
      (p_iter fc.p n fc.e) hvalid_k ⟨n, Nat.lt_succ_self n, rfl⟩
  -- p^n(e) = p^i(e) donc n = i, et i ≤ k < reads.length
  have : n = i := fc.injective_p_iter n i hi_a
  omega