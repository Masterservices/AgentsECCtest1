import Mathlib

/-!
# Propriété de degré du graphe sémantique G_{t,s}

Énoncé (chapitre 11) : dans G_{t,s}, le degré maximum d'un sommet
est borné par une constante absolue (au plus 6), indépendamment de t et s.

Preuve (d'après le livre) : une cellule (i, j) n'est connectée qu'aux
cellules de la ligne i-1 (ses causes, au plus 3) et de la ligne i+1
(ses effets, au plus 3) ; aucune autre arête n'existe. Donc degré ≤ 6.
-/

/-- Cellule du tableau de calcul : (étape temporelle, position sur la bande). -/
abbrev Cell := ℕ × ℕ

/-- Sommets de G_{t,s} : temps ≤ t, position sur la bande < s. -/
def vertices (t s : ℕ) : Set Cell :=
  { p | p.1 ≤ t ∧ p.2 < s }

/-- Représentation finie des sommets de G_{t,s}. -/
def vertexFinset (t s : ℕ) : Finset Cell :=
  (Finset.range (t + 1)).product (Finset.range s)

theorem mem_vertexFinset (t s : ℕ) (p : Cell) :
    p ∈ vertexFinset t s ↔ p.1 ≤ t ∧ p.2 < s := by
  simp [vertexFinset, Nat.lt_succ_iff]

theorem mem_vertices (t s : ℕ) (p : Cell) :
    p ∈ vertices t s ↔ p.1 ≤ t ∧ p.2 < s :=
  Iff.rfl

/-! ### Structure d'arêtes : la causalité -/

/-- Relation de causalité entre deux cellules :
    lignes temporelles consécutives et positions à distance au plus 1.
    Les causes sont sur la ligne i-1, les effets sur la ligne i+1. -/
def causalAdj (u v : Cell) : Prop :=
  (u.1 + 1 = v.1 ∨ v.1 + 1 = u.1) ∧
  (u.2 = v.2 ∨ u.2 + 1 = v.2 ∨ v.2 + 1 = u.2)

theorem causalAdj.symm {u v : Cell} (h : causalAdj u v) : causalAdj v u := by
  obtain ⟨ht, hp⟩ := h
  refine ⟨?_, ?_⟩
  · rcases ht with h | h
    · exact Or.inr h
    · exact Or.inl h
  · rcases hp with h | h | h
    · exact Or.inl h.symm
    · exact Or.inr (Or.inr h)
    · exact Or.inr (Or.inl h)

/-- Arêtes du graphe sémantique G_{t,s} :
    u et v sont voisins s'ils sont distincts, causuellement adjacents
    et tous deux des sommets du graphe. -/
def edge (t s : ℕ) (u v : Cell) : Prop :=
  u ≠ v ∧ causalAdj u v ∧ u ∈ vertices t s ∧ v ∈ vertices t s

theorem edge.symm {t s : ℕ} {u v : Cell} (h : edge t s u v) : edge t s v u :=
  ⟨Ne.symm h.1, causalAdj.symm h.2.1, h.2.2.2, h.2.2.1⟩

/-- Degré d'une cellule dans G_{t,s}. -/
def degree (t s : ℕ) (v : Cell) : ℕ :=
  ((vertexFinset t s).filter fun u => edge t s u v).card

/-- Degré maximum sur les sommets de G_{t,s}. -/
def maxDegree (t s : ℕ) : ℕ :=
  (vertexFinset t s).sup fun v => degree t s v

/-! ### Les six candidats aux voisins -/

/-- Les au plus six positions candidates pour un voisin de v :
    trois sur la ligne précédente (causes), trois sur la suivante (effets). -/
def candidates (v : Cell) : Finset Cell :=
  { (v.1 + 1, v.2),
    (v.1 + 1, v.2 + 1),
    (v.1 + 1, v.2 - 1),
    (v.1 - 1, v.2),
    (v.1 - 1, v.2 + 1),
    (v.1 - 1, v.2 - 1) }

/-- Un ensemble fini littéral formé de six éléments a au plus six éléments. -/
theorem card_le_six {α : Type} (a b c d e f : α) :
    ({a, b, c, d, e, f} : Finset α).card ≤ 6 := by
  have h1 : ({a, b, c, d, e, f} : Finset α).card
      ≤ ({b, c, d, e, f} : Finset α).card + 1 :=
    Finset.card_insert_le a {b, c, d, e, f}
  have h2 : ({b, c, d, e, f} : Finset α).card
      ≤ ({c, d, e, f} : Finset α).card + 1 :=
    Finset.card_insert_le b {c, d, e, f}
  have h3 : ({c, d, e, f} : Finset α).card
      ≤ ({d, e, f} : Finset α).card + 1 :=
    Finset.card_insert_le c {d, e, f}
  have h4 : ({d, e, f} : Finset α).card
      ≤ ({e, f} : Finset α).card + 1 :=
    Finset.card_insert_le d {e, f}
  have h5 : ({e, f} : Finset α).card ≤ ({f} : Finset α).card + 1 :=
    Finset.card_insert_le e {f}
  have h6 : ({f} : Finset α).card ≤ (∅ : Finset α).card + 1 :=
    Finset.card_insert_le f ∅
  have h0 : (∅ : Finset α).card = 0 := Finset.card_empty
  omega

theorem candidates_card (v : Cell) : (candidates v).card ≤ 6 :=
  card_le_six _ _ _ _ _ _

/-- Tout voisin de v est l'un de ses six candidats :
    il n'y a que des causes (ligne i-1) et des effets (ligne i+1). -/
theorem adj_mem_candidates {t s : ℕ} {u v : Cell}
    (h : edge t s u v) : u ∈ candidates v := by
  obtain ⟨_, ⟨htime, hpos⟩, _, _⟩ := h
  rcases htime with h | h
  · -- v.1 + 1 = u.1 : u est sur la ligne suivante (effets)
    have hu1 : u.1 = v.1 + 1 := h.symm
    rcases hpos with hp | hp | hp
    · have eq : u = (v.1 + 1, v.2) := Prod.ext hu1 hp
      simp [candidates, eq]
    · have hu2 : u.2 = v.2 - 1 := by omega
      have eq : u = (v.1 + 1, v.2 - 1) := Prod.ext hu1 hu2
      simp [candidates, eq]
    · have eq : u = (v.1 + 1, v.2 + 1) := Prod.ext hu1 hp
      simp [candidates, eq]
  · -- u.1 + 1 = v.1 : u est sur la ligne précédente (causes)
    have hu1 : u.1 = v.1 - 1 := by omega
    rcases hpos with hp | hp | hp
    · have eq : u = (v.1 - 1, v.2) := Prod.ext hu1 hp
      simp [candidates, eq]
    · have hu2 : u.2 = v.2 - 1 := by omega
      have eq : u = (v.1 - 1, v.2 - 1) := Prod.ext hu1 hu2
      simp [candidates, eq]
    · have eq : u = (v.1 - 1, v.2 + 1) := Prod.ext hu1 hp
      simp [candidates, eq]

/-- Le degré de toute cellule est au plus 6. -/
theorem degree_le_six (t s : ℕ) (v : Cell) : degree t s v ≤ 6 := by
  unfold degree
  refine le_trans (Finset.card_le_card ?_) (candidates_card v)
  intro u hu
  rw [Finset.mem_filter] at hu
  exact adj_mem_candidates hu.2

/-- **Énoncé principal.** Dans G_{t,s}, le degré maximum d'un sommet
est au plus 6, indépendamment de t et s. -/
theorem enonce (t s : ℕ) : maxDegree t s ≤ 6 := by
  unfold maxDegree
  refine Finset.sup_le fun v hv => degree_le_six t s v