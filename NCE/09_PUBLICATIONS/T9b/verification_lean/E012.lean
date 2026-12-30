import Mathlib

/-!
Chapitre 2, Proposition 2.23.

Si G_0, …, G_k sont les graphes successifs d'une réduction en λ-calcul
avec partage (DAG), le nombre de nœuds alloués vérifie
    |G_{i+1}| ≤ |G_i| + |P|_d ≤ 2·|G_i|
d'où |G_k| ≤ 2^k·|G_0|.

Modélisation : un graphe partagé est un entier (nombre de nœuds).
Un redex P = (λx.M, N) est un motif avec |M|_d et |N|_d.
Un pas de réduction alloue exactement une copie du corps |M|_d
(l'argument N est partagé, non copié). Le motif P est un sous-graphe
de G_i, donc |P|_d ≤ |G_i|.
-/

/-- Un graphe de λ-calcul avec partage (DAG) : nombre de nœuds alloués. --/
structure SharedGraph where
  nodeCount : ℕ

namespace SharedGraph

/-- Taille d'un graphe : nombre de nœuds alloués. --/
def size (g : SharedGraph) : ℕ := g.nodeCount

end SharedGraph

/-- Motif d'un redex (λx.M, N) dans un graphe : |M|_d et |N|_d. --/
structure MotifRedex where
  bodySize : ℕ    -- |M|_d
  argSize : ℕ     -- |N|_d

namespace MotifRedex

/-- |P|_d : taille du redex dans le DAG (corps + argument). --/
def dagSize (p : MotifRedex) : ℕ := p.bodySize + p.argSize

end MotifRedex

/--
Un pas de réduction avec partage : on alloue une copie du corps du redex
(l'argument est partagé). `G_in` est le graphe avant, `G_out` après.
-/
structure Step where
  G_in   : SharedGraph
  G_out  : SharedGraph
  motif  : MotifRedex
  /-- Le motif est un sous-graphe de `G_in` : ses nœuds sont dans le graphe. --/
  motif_subgraph : motif.dagSize ≤ G_in.size
  /-- On alloue une copie du corps ; l'argument est partagé (non copié). --/
  allocates_body : G_out.size = G_in.size + motif.bodySize

namespace Step

/-- Bornée locale : |G_{i+1}| ≤ |G_i| + |P|_d. --/
theorem le_add_dagSize (s : Step) : s.G_out.size ≤ s.G_in.size + s.motif.dagSize := by
  have h := s.allocates_body
  rw [h]
  exact Nat.le_add_right _ _

/-- |P|_d ≤ |G_i| : le motif est un sous-graphe. --/
theorem dagSize_le (s : Step) : s.motif.dagSize ≤ s.G_in.size :=
  s.motif_subgraph

/-- |G_{i+1}| ≤ 2·|G_i|. --/
theorem le_two_mul (s : Step) : s.G_out.size ≤ 2 * s.G_in.size := by
  have h1 : s.G_out.size ≤ s.G_in.size + s.motif.dagSize := le_add_dagSize s
  have h2 : s.G_in.size + s.motif.dagSize ≤ s.G_in.size + s.G_in.size :=
    Nat.add_le_add_left (dagSize_le s) s.G_in.size
  have h3 : s.G_in.size + s.G_in.size = 2 * s.G_in.size := by ring
  calc
    s.G_out.size ≤ s.G_in.size + s.motif.dagSize := h1
    _ ≤ s.G_in.size + s.G_in.size := h2
    _ = 2 * s.G_in.size := h3

end Step

/--
Séquence de graphes successifs G_0, …, G_k liés par des étapes de réduction
avec partage. `seq i` est G_i, `steps i` est la transition i → i+1.
-/
structure Seq where
  k     : ℕ
  seq   : Fin (k + 1) → SharedGraph
  steps : Fin k → Step
  /-- `steps i` part du graphe `seq i` et arrive à `seq (i+1)`. --/
  step_comm : ∀ i : Fin k, (steps i).G_in = seq ⟨i.val, Nat.lt_succ_of_lt i.isLt⟩
    ∧ (steps i).G_out = seq ⟨i.val + 1, by omega⟩

namespace Seq

/--
Proposition 2.23 : pour toute séquence de graphes successifs par réduction
avec partage, |G_k| ≤ 2^k · |G_0|.
-/
theorem enonce (s : Seq) : (s.seq ⟨s.k, Nat.lt_succ_self _⟩).size ≤ 2^s.k * (s.seq 0).size := by
  -- Chaque pas double au plus la taille.
  have h_double : ∀ i : Fin s.k,
      (s.seq ⟨i.val + 1, by omega⟩).size ≤ 2 * (s.seq ⟨i.val, Nat.lt_succ_of_lt i.isLt⟩).size := by
    intro i
    have ⟨h_in, h_out⟩ := s.step_comm i
    rw [← h_in, ← h_out]
    exact Step.le_two_mul (s.steps i)
  -- Récurrence sur n : |G_n| ≤ 2^n · |G_0|.
  have h_main : ∀ n : Fin (s.k + 1),
      (s.seq n).size ≤ 2^n * (s.seq 0).size := by
    intro n
    induction n using Fin.induction_on with
    | zero =>
      simp
    | succ i ih =>
      have hi_lt : i.val < s.k := by
        have := n.isLt
        omega
      have hi := ⟨i.val, hi_lt⟩ : Fin s.k
      have h_ih : (s.seq ⟨i.val, Nat.lt_succ_of_lt hi_lt⟩).size ≤
          2^⟨i.val, Nat.lt_succ_of_lt hi_lt⟩ * (s.seq 0).size := ih
      -- Même indice dans les deux côtés : convertir.
      have h_ih' : (s.seq ⟨i.val, Nat.lt_succ_of_lt hi_lt⟩).size ≤
          2^i.val * (s.seq 0).size := by
        simpa using h_ih
      have h_step := h_double hi
      have h_pow : 2^⟨i.val + 1, by omega⟩ = 2^(i.val + 1) := rfl
      calc
        (s.seq ⟨i.val + 1, by omega⟩).size ≤ 2 * (s.seq ⟨i.val, Nat.lt_succ_of_lt hi_lt⟩).size := h_step
        _ ≤ 2 * (2^i.val * (s.seq 0).size) := by
            gcongr
            exact h_ih'
        _ = 2^(i.val + 1) * (s.seq 0).size := by
            rw [pow_succ]
            ring
        _ = 2^⟨i.val + 1, by omega⟩ * (s.seq 0).size := by
            rw [h_pow]
  exact h_main ⟨s.k, Nat.lt_succ_self _⟩

end Seq