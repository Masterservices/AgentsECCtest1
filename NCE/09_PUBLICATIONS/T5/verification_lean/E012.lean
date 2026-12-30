import Mathlib

inductive Term
| var : Nat → Term
| app : Term → Term → Term
| lam : Term → Term

def size : Term → Nat
| .var _ => 1
| .app t1 t2 => 1 + size t1 + size t2
| .lam t => 1 + size t

def copies : Nat → Term → Term
| 0, _ => .var 0
| 1, t => t
| k + 2, t => .app (copies (k + 1) t) t

def D (k : Nat) : Term := .lam (copies k (.var 0))

def lift (cutoff : Nat) (t : Term) : Term :=
  match t with
  | .var n => if n >= cutoff then .var (n + 1) else .var n
  | .app t1 t2 => .app (lift cutoff t1) (lift cutoff t2)
  | .lam t1 => .lam (lift (cutoff + 1) t1)

def subst (t N : Term) : Term :=
  match t with
  | .var 0 => N
  | .var (n + 1) => .var n
  | .app t1 t2 => .app (subst t1 N) (subst t2 N)
  | .lam t1 => .lam (subst t1 (lift 0 N))

inductive Step : Term → Term → Prop
| beta (M N : Term) : Step (.app (.lam M) N) (subst M N)
| appL (t1 t1' t2 : Term) : Step t1 t1' → Step (.app t1 t2) (.app t1' t2)
| appR (t1 t2 t2' : Term) : Step t2 t2' → Step (.app t1 t2) (.app t1 t2')
| lam (t t' : Term) : Step t t' → Step (.lam t) (.lam t')

lemma size_copies_add (t : Term) : ∀ (k : Nat), k ≥ 1 → size (copies k t) + 1 = k * (size t + 1)
| 0, h => by contradiction
| 1, _ => by simp [copies]
| k + 2, _ => by
  have ih := size_copies_add t (k + 1) (by omega)
  simp only [copies, size]
  rw [show 1 + size (copies (k + 1) t) + size t + 1 =
       (size (copies (k + 1) t) + 1) + (size t + 1) by omega]
  rw [ih]
  ring

lemma size_copies (t : Term) (k : Nat) (hk : k ≥ 1) :
  size (copies k t) = k * size t + k - 1 := by
  have h := size_copies_add t k hk
  have h2 : k * (size t + 1) = k * size t + k := by ring
  rw [h2] at h
  have hpos : k * size t + k ≥ 1 := by
    have hsize : size t ≥ 1 := by cases t <;> simp [size] <;> omega
    nlinarith
  omega

lemma size_D (k : Nat) (hk : k ≥ 1) :
  size (D k) = 2 * k := by
  simp [D, size]
  have h := size_copies (.var 0) k hk
  simp [size] at h
  omega

lemma size_D_app (k : Nat) (N : Term) (hk : k ≥ 1) :
  size (.app (D k) N) = 2 * k + size N + 1 := by
  simp [size, size_D _ hk]
  omega

lemma subst_copies_var0 (N : Term) : ∀ (k : Nat), k ≥ 1 →
  subst (copies k (.var 0)) N = copies k N
| 0, h => by contradiction
| 1, _ => by simp [copies, subst]
| k + 2, _ => by
  have ih := subst_copies_var0 N (k + 1) (by omega)
  simp only [copies, subst, ih]

def large_term : Nat → Term
| 0 => .var 0
| n + 1 => .app (large_term n) (.var 0)

lemma size_large_term (n : Nat) : size (large_term n) = 2 * n + 1 := by
  induction n with
  | zero => simp [large_term, size]
  | succ n ih => simp [large_term, size, ih]; omega

/--
Lemme de duplication (chapitre 11).
|D_k N| = 2k + |N| + 1 = O(k) + |N|, et le résultat a taille k|N| + k - 1 = k|N| + O(k).
Un seul pas β multiplie la taille par un facteur arbitrairement grand.
--/
theorem enonce :
  (∀ (k : Nat) (N : Term), k ≥ 1 →
    Step (.app (D k) N) (copies k N) ∧
    size (.app (D k) N) = 2 * k + size N + 1 ∧
    size (copies k N) = k * size N + k - 1) ∧
  (∀ F : Nat, ∃ (N : Term) (k : Nat), k ≥ 1 ∧
    size (copies k N) ≥ F * size (.app (D k) N)) := by
  constructor
  · intro k N hk
    constructor
    · unfold D
      rw [← subst_copies_var0 N k hk]
      apply Step.beta
    · constructor
      · simp [size_D_app _ _ hk]
      · simp [size_copies _ _ hk]
  · intro F
    use large_term F, F * (F + 1) + 1
    have hk : F * (F + 1) + 1 ≥ 1 := by omega
    have hN : size (large_term F) = 2 * F + 1 := size_large_term F
    constructor
    · omega
    · have h_add := size_copies_add (large_term F) (F * (F + 1) + 1) hk
      have h_app := size_D_app (F * (F + 1) + 1) (large_term F) hk
      rw [hN] at h_add h_app
      have h_eq : (F * (F + 1) + 1) * (2 * F + 2) =
                   F * (2 * (F * (F + 1) + 1) + 2 * F + 2) + 2 := by ring
      rw [h_eq] at h_add
      have h_app' : size (.app (D (F * (F + 1) + 1)) (large_term F)) =
                     2 * (F * (F + 1) + 1) + 2 * F + 2 := by
        rw [h_app]; omega
      rw [← h_app'] at h_add
      omega