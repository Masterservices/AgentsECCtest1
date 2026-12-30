import Mathlib

open Classical

noncomputable section

/-- Un circuit booléen pour une taille d'entrée fixée `n`.
    On modélise un circuit par sa taille (nombre de portes) et sa fonction
    d'évaluation sur les entrées de taille `n`. -/
structure Circuit (n : ℕ) where
  size : ℕ
  eval : (Fin n → Bool) → Bool

/-- Une famille de circuits : pour chaque entier `n`, un circuit `C_n`
    à `n` entrées. -/
def CircuitFamily := (n : ℕ) → Circuit n

/-- Un langage unaire : pour chaque `n`, la proposition `1^n ∈ L`. -/
def UnaryLanguage := ℕ → Prop

/-- La famille `C` décide le langage unaire `L` : pour toute entrée
    de taille `n` (quelle qu'elle soit), le circuit `C_n` retourne
    `true` si `1^n ∈ L` et `false` sinon. Conformément à l'énoncé du
    livre, le circuit ignore totalement les bits d'entrée. -/
def DecidesUnary (C : CircuitFamily) (L : UnaryLanguage) : Prop :=
  ∀ n, ∀ input : Fin n → Bool, (C n).eval input = (if L n then true else false)

/-- La famille a une taille O(1) : il existe une constante `k` telle que
    pour tout `n`, la taille de `C_n` est au plus `k`. -/
def SizeO1 (C : CircuitFamily) : Prop :=
  ∃ k, ∀ n, (C n).size ≤ k

/-- La famille a une taille O(n) : il existe `k` tel que
    |C_n| ≤ k·(n+1) pour tout n. (Énoncé du livre : « O(1) donc linéaire en n ».) -/
def SizeOn (C : CircuitFamily) : Prop :=
  ∃ k, ∀ n, (C n).size ≤ k * (n + 1)

/-- Énoncé du livre, chapitre 7, propriété (2) :
    pour tout langage unaire `L` (y compris un langage indécidable lié
    au problème de l'arrêt), il existe une famille de circuits `{C_n}`
    de taille O(1) — donc a fortiori O(n) — qui décide parfaitement `L`
    sur les entrées de la forme `1^n`.

    Pour chaque `n`, la valeur `α_n = (1^n ∈ L)` est une constante
    (vrai ou faux). Le circuit `C_n` est donc une unique porte
    constante qui ignore totalement ses `n` entrées : taille = 1.
    La suite des tailles est `1, 1, 1, …`, trivialement O(1) et O(n).
    La famille `{C_n}` décide parfaitement `L`, même si la fonction
    `n ↦ C_n` n'est pas calculable lorsque `L` est indécidable
    (c'est la « ressource cachée » soulignée par le livre). -/
theorem enonce : ∀ L : UnaryLanguage,
    ∃ C : CircuitFamily, DecidesUnary C L ∧ SizeO1 C ∧ SizeOn C := by
  intro L
  -- Construction de la famille : pour chaque n, une porte constante
  -- de taille 1 qui retourne α_n = (1^n ∈ L), quelle que soit l'entrée.
  let C : CircuitFamily := fun n =>
    ⟨1, fun _input => if L n then true else false⟩
  use C
  constructor
  · -- C décide L sur les entrées unaires
    intro n input
    rfl
  constructor
  · -- Taille O(1) : la constante est k = 1
    use 1
    intro n
    exact le_rfl
  · -- Taille O(n) : la constante est k = 1, et 1 ≤ 1·(n+1)
    use 1
    intro n
    have h : 1 ≤ 1 * (n + 1) := by
      simp [Nat.succ_le_succ, Nat.zero_le]
    exact h

end