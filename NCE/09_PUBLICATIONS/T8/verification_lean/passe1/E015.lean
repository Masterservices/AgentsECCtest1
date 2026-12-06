import Mathlib

/-- Un réseau avec N unités et b bits par unité. -/
structure Reseau where
  N : ℕ
  b : ℕ
  hN : 0 < N
  hb : 0 < b

/-- Nombre maximal de configurations d'un réseau. -/
def nombre_configurations (R : Reseau) : ℕ := 2 ^ (R.N * R.b)

/-- Un environnement de longueur n sur deux valeurs closes (I et K). -/
abbrev Environnement (n : ℕ) : Type := Fin n → Fin 2

/-- Cardinalité des environnements de longueur n. -/
theorem card_environnements (n : ℕ) : Fintype.card (Environnement n) = 2 ^ n := by
  simp [Environnement]

/-- Deux environnements distincts sont séparables par accès à un indice. -/
theorem separabilite {n : ℕ} (e1 e2 : Environnement n) (h : e1 ≠ e2) :
    ∃ i : Fin n, e1 i ≠ e2 i := by
  by_contra hc
  apply h
  funext i
  by_contra hi
  exact hc ⟨i, hi⟩

/-- Corollaire de précision (chapitre 7). -/
theorem enonce :
    -- (1) Borne de comptage : K fermetures distinctes dans (N,b) ⇒ K ≤ 2^(Nb)
    (∀ (N b K : ℕ), 0 < N → 0 < b → 0 < K →
      (∃ f : Fin K → Fin (2 ^ (N * b)), Function.Injective f) →
      K ≤ 2 ^ (N * b)) ∧
    -- (2) Borne environnementale : 2^n environnements ⇒ n ≤ Nb
    (∀ (N b n : ℕ), 0 < N → 0 < b → 0 < n →
      (∃ f : Environnement n → Fin (2 ^ (N * b)), Function.Injective f) →
      n ≤ N * b) ∧
    -- (3) Croissance linéaire : à N fixé, b ≥ ⌈n/N⌉
    (∀ (N b n : ℕ), 0 < N → 0 < b → 0 < n →
      (∃ f : Environnement n → Fin (2 ^ (N * b)), Function.Injective f) →
      b ≥ (n + N - 1) / N) ∧
    -- (4) Réfutation : un réseau fini n'engendre pas une infinité de configurations
    (∀ (R : Reseau), ¬∃ f : ℕ → Fin (nombre_configurations R), Function.Injective f) := by
  refine ⟨?_, ⟨?_, ⟨?_, ?_⟩⟩⟩
  · -- (1) Principe des tiroirs : injection Fin K → Fin (2^(Nb)) ⇒ K ≤ 2^(Nb)
    intro N b K hN hb hK hf
    obtain ⟨f, hinj⟩ := hf
    have h := Fintype.card_le_of_injective f hinj
    rw [Fintype.card_fin, Fintype.card_fin] at h
    exact h
  · -- (2) 2^n environnements ⇒ 2^n ≤ 2^(Nb) ⇒ n ≤ Nb
    intro N b n hN hb hn hf
    obtain ⟨f, hinj⟩ := hf
    have h := Fintype.card_le_of_injective f hinj
    rw [card_environnements, Fintype.card_fin] at h
    -- h : 2^n ≤ 2^(N*b)
    have hnb : n ≤ N * b := by
      by_contra hgt
      have hgt' : N * b < n := Nat.lt_of_not_ge hgt
      have hp : 2 ^ (N * b) < 2 ^ n := Nat.pow_lt_pow_right (by norm_num) hgt'
      exact lt_irrefl (2 ^ (N * b)) (lt_of_le_of_lt h hp)
    exact hnb
  · -- (3) Croissance linéaire : de n ≤ Nb, déduire (n+N-1)/N ≤ b
    intro N b n hN hb hn hf
    obtain ⟨f, hinj⟩ := hf
    have h := Fintype.card_le_of_injective f hinj
    rw [card_environnements, Fintype.card_fin] at h
    have hnb : n ≤ N * b := by
      by_contra hgt
      have hgt' : N * b < n := Nat.lt_of_not_ge hgt
      have hp : 2 ^ (N * b) < 2 ^ n := Nat.pow_lt_pow_right (by norm_num) hgt'
      exact lt_irrefl (2 ^ (N * b)) (lt_of_le_of_lt h hp)
    -- n ≤ b * N (commutativité)
    have hle : n ≤ b * N := Nat.le_trans hnb (le_of_eq (Nat.mul_comm N b))
    -- (b+1)*N = b*N + N
    have hexpand : (b + 1) * N = b * N + N := by ring
    -- n + N - 1 < (b+1)*N
    have hle2 : n + N ≤ b * N + N := Nat.add_le_add hle le_rfl
    have h1 : n + N - 1 ≤ b * N + N - 1 := Nat.sub_le_sub_right hle2 1
    have hpos : 0 < b * N + N := lt_of_lt_of_le hN (Nat.le_add_left N (b * N))
    have h3 : b * N + N - 1 < b * N + N := Nat.sub_lt hpos Nat.one_pos
    have h2 : n + N - 1 < (b + 1) * N := by
      rw [hexpand]
      exact Nat.lt_of_le_of_lt h1 h3
    -- division : (n+N-1)/N < b+1
    have h4 : (n + N - 1) / N < b + 1 := by
      rw [Nat.div_lt_iff_lt_mul hN]
      exact h2
    omega
  · -- (4) Réfutation : pas d'injection ℕ → Fin k (ensemble fini)
    intro R ⟨f, hf⟩
    have h1 : Set.Infinite (Set.range f) := Set.infinite_range_of_injective hf
    have h2 : Set.Finite (Set.range f) :=
      Set.Finite.subset Set.finite_univ (Set.subset_univ _)
    exact h1 h2