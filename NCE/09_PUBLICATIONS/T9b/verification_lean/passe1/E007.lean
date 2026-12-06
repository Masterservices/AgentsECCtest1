import Mathlib

/-!
# Lemme 2.17 — Neutralité de l'α-renommage

Si `M ≡_α M'` alors `|M|_t = |M'|_t`, `‖M‖ = ‖M'‖`,
`prof(M) = prof(M')` et `lar(M) = lar(M')`.
-/

/-- Termes du λ-calcul avec noms de variables. -/
inductive Term : Type
  | var : String → Term
  | app : Term → Term → Term
  | abs : String → Term → Term

/-- Termes en indices de De Bruijn : variables libres nommées, liées indexées. -/
inductive DBTerm : Type
  | free : String → DBTerm
  | bound : Nat → DBTerm
  | app : DBTerm → DBTerm → DBTerm
  | abs : DBTerm → DBTerm

/-- Index 0-based de la première occurrence de `x` dans le contexte. -/
def findIdx (x : String) : List String → Option Nat
  | [] => none
  | y :: ys => if x = y then some 0 else (findIdx x ys).map Nat.succ

/-- Conversion en De Bruijn ; les variables libres gardent leur nom. -/
def toDB : Term → List String → DBTerm
  | Term.var x, ctx =>
      match findIdx x ctx with
      | some i => DBTerm.bound i
      | none => DBTerm.free x
  | Term.app M N, ctx => DBTerm.app (toDB M ctx) (toDB N ctx)
  | Term.abs x M, ctx => DBTerm.abs (toDB M (x :: ctx))

/-- α-équivalence : même représentation de De Bruijn (variables libres fixées). -/
def AlphaEquiv (M M' : Term) : Prop := toDB M [] = toDB M' []

-- ---------------------------------------------------------------------------
-- Mesures sur les termes nommés
-- ---------------------------------------------------------------------------

/-- `|M|_t` : taille = nombre de nœuds. -/
def sizeT : Term → Nat
  | Term.var _ => 1
  | Term.app M N => 1 + sizeT M + sizeT N
  | Term.abs _ M => 1 + sizeT M

/-- `‖M‖` : nombre d'occurrences de variables. -/
def normT : Term → Nat
  | Term.var _ => 1
  | Term.app M N => normT M + normT N
  | Term.abs _ M => normT M

/-- `prof(M)` : profondeur. -/
def depthT : Term → Nat
  | Term.var _ => 0
  | Term.app M N => 1 + max (depthT M) (depthT N)
  | Term.abs _ M => 1 + depthT M

/-- Nombre de nœuds à une profondeur donnée. -/
def nodesAtT : Term → Nat → Nat
  | Term.var _, 0 => 1
  | Term.var _, _ => 0
  | Term.app M N, 0 => 1
  | Term.app M N, d + 1 => nodesAtT M d + nodesAtT N d
  | Term.abs _ M, 0 => 1
  | Term.abs _ M, d + 1 => nodesAtT M d

/-- `lar(M)` : largeur = maximum de `nodesAtT` sur les profondeurs. -/
def widthT (M : Term) : Nat :=
  (List.range (depthT M + 1)).foldl (fun acc d => max acc (nodesAtT M d)) 0

-- ---------------------------------------------------------------------------
-- Mesures sur les termes de De Bruijn (structure identique)
-- ---------------------------------------------------------------------------

def sizeD : DBTerm → Nat
  | DBTerm.free _ => 1
  | DBTerm.bound _ => 1
  | DBTerm.app M N => 1 + sizeD M + sizeD N
  | DBTerm.abs M => 1 + sizeD M

def normD : DBTerm → Nat
  | DBTerm.free _ => 1
  | DBTerm.bound _ => 1
  | DBTerm.app M N => normD M + normD N
  | DBTerm.abs M => normD M

def depthD : DBTerm → Nat
  | DBTerm.free _ => 0
  | DBTerm.bound _ => 0
  | DBTerm.app M N => 1 + max (depthD M) (depthD N)
  | DBTerm.abs M => 1 + depthD M

def nodesAtD : DBTerm → Nat → Nat
  | DBTerm.free _, 0 => 1
  | DBTerm.free _, _ => 0
  | DBTerm.bound _, 0 => 1
  | DBTerm.bound _, _ => 0
  | DBTerm.app M N, 0 => 1
  | DBTerm.app M N, d + 1 => nodesAtD M d + nodesAtD N d
  | DBTerm.abs M, 0 => 1
  | DBTerm.abs M, d + 1 => nodesAtD M d

def widthD (M : DBTerm) : Nat :=
  (List.range (depthD M + 1)).foldl (fun acc d => max acc (nodesAtD M d)) 0

-- ---------------------------------------------------------------------------
-- Les mesures ne dépendent que de l'arbre : elles factorisent via `toDB`
-- ---------------------------------------------------------------------------

theorem size_eq (M : Term) (ctx : List String) :
    sizeT M = sizeD (toDB M ctx) := by
  induction M generalizing ctx with
  | var x =>
    simp only [sizeT, toDB]
    generalize h : findIdx x ctx = idx
    cases idx with
    | some i => rfl
    | none => rfl
  | app M N ihM ihN =>
    simp only [sizeT, toDB, sizeD, ihM ctx, ihN ctx]
  | abs x M ih =>
    simp only [sizeT, toDB, sizeD, ih (x :: ctx)]

theorem norm_eq (M : Term) (ctx : List String) :
    normT M = normD (toDB M ctx) := by
  induction M generalizing ctx with
  | var x =>
    simp only [normT, toDB]
    generalize h : findIdx x ctx = idx
    cases idx with
    | some i => rfl
    | none => rfl
  | app M N ihM ihN =>
    simp only [normT, toDB, normD, ihM ctx, ihN ctx]
  | abs x M ih =>
    simp only [normT, toDB, normD, ih (x :: ctx)]

theorem depth_eq (M : Term) (ctx : List String) :
    depthT M = depthD (toDB M ctx) := by
  induction M generalizing ctx with
  | var x =>
    simp only [depthT, toDB]
    generalize h : findIdx x ctx = idx
    cases idx with
    | some i => rfl
    | none => rfl
  | app M N ihM ihN =>
    simp only [depthT, toDB, depthD, ihM ctx, ihN ctx]
  | abs x M ih =>
    simp only [depthT, toDB, depthD, ih (x :: ctx)]

theorem nodes_eq (M : Term) (ctx : List String) (d : Nat) :
    nodesAtT M d = nodesAtD (toDB M ctx) d := by
  induction M generalizing ctx d with
  | var x =>
    cases d with
    | zero =>
      simp only [nodesAtT, toDB]
      generalize h : findIdx x ctx = idx
      cases idx with
      | some i => rfl
      | none => rfl
    | succ d =>
      simp only [nodesAtT, toDB]
      generalize h : findIdx x ctx = idx
      cases idx with
      | some i => rfl
      | none => rfl
  | app M N ihM ihN =>
    cases d with
    | zero => rfl
    | succ d =>
      simp only [nodesAtT, toDB, nodesAtD, ihM ctx d, ihN ctx d]
  | abs x M ih =>
    cases d with
    | zero => rfl
    | succ d =>
      simp only [nodesAtT, toDB, nodesAtD, ih (x :: ctx) d]

/-- Congruence du `foldl` avec `max` sous hypothèse pointwise. -/
theorem foldl_max_congr (f g : Nat → Nat) (l : List Nat) (z : Nat)
    (h : ∀ d ∈ l, f d = g d) :
    l.foldl (fun acc d => max acc (f d)) z =
    l.foldl (fun acc d => max acc (g d)) z := by
  induction l generalizing z with
  | nil => rfl
  | cons a l ih =>
    have ha : f a = g a := h a (by simp)
    simp only [List.foldl_cons]
    have hseed : (fun acc d => max acc (f d)) z a =
        (fun acc d => max acc (g d)) z a := by
      simp [ha]
    rw [hseed]
    exact ih _ fun d hd => h d (by simp [hd])

theorem width_eq (M : Term) (ctx : List String) :
    widthT M = widthD (toDB M ctx) := by
  simp only [widthT, widthD]
  rw [depth_eq M ctx]
  exact foldl_max_congr (nodesAtT M) (nodesAtD (toDB M ctx)) _ _
    fun d _ => nodes_eq M ctx d

-- ---------------------------------------------------------------------------
-- Lemme 2.17
-- ---------------------------------------------------------------------------

/-- **Lemme 2.17** — Neutralité de l'α-renommage : les mesures structurelles
sont conservées par l'α-équivalence. -/
theorem enonce (M M' : Term) (h : AlphaEquiv M M') :
    sizeT M = sizeT M' ∧
    normT M = normT M' ∧
    depthT M = depthT M' ∧
    widthT M = widthT M' := by
  change toDB M [] = toDB M' [] at h
  refine ⟨?_, ?_, ?_, ?_⟩
  · rw [size_eq M [], size_eq M' [], h]
  · rw [norm_eq M [], norm_eq M' [], h]
  · rw [depth_eq M [], depth_eq M' [], h]
  · rw [width_eq M [], width_eq M' [], h]