import Mathlib

/-!
# Lemme d'accès — « Du Lambda-calcul aux Réseaux de Neurones », chapitre 7

Si `e ⊨ E` et `k < |E|`, la procédure `LIRE(e, k)` rend exactement la k-ième
valeur de `E`, en `k` sauts de pointeur et `k + 1` lectures de cellule.
-/

/-- Adresse mémoire -/
abbrev Addr := Nat

/-- Valeur encodée par deux champs naturels -/
abbrev Value := Nat × Nat

/-- Cellule mémoire : un pointeur vers la suivante et deux champs de valeur -/
structure Cell where
  p  : Addr
  v1 : Nat
  v2 : Nat

/-
Relation de modélisation `e ⊨ E` dans la mémoire `m` :
la cellule à l'adresse `e` est la tête d'une liste chaînée encodant `E`.
-/
inductive Models (m : Addr → Cell) : Addr → List Value → Prop where
  | nil (e : Addr) : Models m e []
  | cons (e : Addr) (v1 v2 : Nat) (E : List Value) :
      (m e).v1 = v1 →
      (m e).v2 = v2 →
      Models m (m e).p E →
      Models m e ((v1, v2) :: E)

/-
Procédure interne : suivre `n` fois le pointeur depuis `addr`, en accumulant
le nombre de sauts et le nombre de lectures de cellule.
-/
def go (m : Addr → Cell) (addr : Addr) : Nat → Nat → Nat → Value × Nat × Nat
  | 0,     jumps, reads => (((m addr).v1, (m addr).v2), jumps, reads + 1)
  | n + 1, jumps, reads => go m (m addr).p n (jumps + 1) (reads + 1)

/-
`LIRE(e, k)` : suivre `k` fois le champ `p` depuis `e`, puis lire les deux
champs de valeur. Retourne (valeur, nombre de sauts, nombre de lectures).
-/
def LIRE (m : Addr → Cell) (e : Addr) (k : Nat) : Value × Nat × Nat :=
  go m e k 0 0

/-
Lemme d'accès : si `e ⊨ E` et `k < |E|`, alors `LIRE(e, k)` retourne la k-ième
valeur de `E`, avec exactement `k` sauts de pointeur et `k + 1` lectures.
-/
theorem enonce (m : Addr → Cell) (e : Addr) (E : List Value) (k : Nat)
    (hmod : Models m e E) (hk : k < E.length) :
    LIRE m e k = (E[k], k, k + 1) := by
  unfold LIRE
  suffices hgo : ∀ (a : Addr) (L : List Value) (n j r : Nat)
      (hm : Models m a L) (hl : n < L.length),
      go m a n j r = (L[n], j + n, r + n + 1) by
    simpa using hgo e E k 0 0 hmod hk
  intro a L n j r hm hl
  induction n generalizing a L j r with
  | zero =>
    -- k = 0 : une seule lecture de la cellule e, ses champs encodent v₀
    cases hm with
    | nil =>
      simp only [List.length_nil] at hl
      omega
    | cons _ v1 v2 L' h1 h2 hm' =>
      simp only [go, List.getElem_zero]
      rw [h1, h2]
      refine ⟨rfl, ?_⟩
      constructor <;> omega
  | succ n' ih =>
    -- k > 0 : on lit e, on suit p, puis hypothèse d'induction sur E'
    cases hm with
    | nil =>
      simp only [List.length_nil] at hl
      omega
    | cons _ v1 v2 L' h1 h2 hm' =>
      have hl' : n' < L'.length := by
        simp only [List.length_cons] at hl
        omega
      simp only [go]
      have hrec := ih (m a).p L' (j + 1) (r + 1) hm' hl'
      simp only [hrec, List.getElem_cons_succ]
      constructor
      · rfl
      · constructor <;> omega