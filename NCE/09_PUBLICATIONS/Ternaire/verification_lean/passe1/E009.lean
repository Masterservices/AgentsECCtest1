import Mathlib

/-!
# Bits et Trits — Chapitre 2
## Lemme 2.3 : monoïde fini des retenues

Le monoïde engendré par `{f_{-2}, f_{-1}, f_0, f_1, f_2}` et l'identité
pour la composition compte **exactément 8 éléments**.
-/

/-- Tris : `T = -1`, `Z = 0`, `O = +1`. -/
inductive Trit where
  | T
  | Z
  | O
  deriving DecidableEq, Repr, Inhabited

namespace Lemme23

abbrev Fn := Trit → Trit

/-- Composition de fonctions de trits : `(f.comp g) x = f (g x)`. -/
def Fn.comp (f g : Fn) : Fn := fun x => f (g x)

-- ============================================================
-- 1. Les huit éléments du monoïde (triplets `(f(T), f(0), f(1))`)
-- ============================================================

/-- Identité : `(T, 0, 1)` -/
def ω : Fn := fun t => t

/-- `(T, T, T)` -/
def α : Fn := fun _ => Trit.T

/-- `(T, T, 0)` = f_{-2} -/
def β : Fn := fun t => match t with | .O => .Z | _ => .T

/-- `(T, 0, 0)` = f_{-1} -/
def γ : Fn := fun t => match t with | .T => .T | _ => .Z

/-- `(0, 0, 0)` = f_0 -/
def δ : Fn := fun _ => Trit.Z

/-- `(0, 0, 1)` = f_1 -/
def ε : Fn := fun t => match t with | .O => .O | _ => .Z

/-- `(0, 1, 1)` = f_2 -/
def ζ : Fn := fun t => match t with | .T => .Z | _ => .O

/-- `(1, 1, 1)` -/
def η : Fn := fun _ => Trit.O

/-- La liste des huit éléments. -/
def eight : List Fn := [ω, α, β, γ, δ, ε, ζ, η]

-- ============================================================
-- 2. Les générateurs f_u (sémantique de retenue du livre)
-- ============================================================

def Trit.toInt : Trit → Int
  | .T => -1
  | .Z => 0
  | .O => 1

def Trit.ofInt (n : Int) : Trit :=
  if n < 0 then .T else if n = 0 then .Z else .O

/-- Retenue sortante pour un total `s = u + c` : on écrit `s = t + 3k`
avec `t ∈ {-1,0,1}` et `k = outCarry s`. -/
def outCarry (s : Int) : Int :=
  if s < -1 then -1 else if s < 2 then 0 else 1

/-- `f_u (c)` : retenue sortante pour une somme de chiffres `u`
et retenue entrante `c`. -/
def f (u : Int) : Trit → Trit :=
  fun c => Trit.ofInt (outCarry (u + c.toInt))

theorem f_neg2 : f (-2) = β := by
  funext t; cases t <;> simp [f, outCarry, Trit.toInt, Trit.ofInt, β]

theorem f_neg1 : f (-1) = γ := by
  funext t; cases t <;> simp [f, outCarry, Trit.toInt, Trit.ofInt, γ]

theorem f_zero : f 0 = δ := by
  funext t; cases t <;> simp [f, outCarry, Trit.toInt, Trit.ofInt, δ]

theorem f_one : f 1 = ε := by
  funext t; cases t <;> simp [f, outCarry, Trit.toInt, Trit.ofInt, ε]

theorem f_two : f 2 = ζ := by
  funext t; cases t <;> simp [f, outCarry, Trit.toInt, Trit.ofInt, ζ]

-- ============================================================
-- 3. Le monoïde engendré (mots sur les cinq générateurs)
-- ============================================================

inductive Gen where
  | fm2  -- f_{-2}
  | fm1  -- f_{-1}
  | f0   -- f_0
  | f1   -- f_1
  | f2   -- f_2
  deriving DecidableEq, Repr

def Gen.toFn : Gen → Fn
  | .fm2 => β
  | .fm1 => γ
  | .f0  => δ
  | .f1  => ε
  | .f2  => ζ

inductive Word where
  | nil
  | cons (g : Gen) (w : Word)

/-- Évaluation d'un mot : le générateur de gauche est appliqué **en dernier**
(comme dans `f_2 ∘ f_2`). -/
def Word.eval : Word → Fn
  | .nil => ω
  | .cons g w => Fn.comp (Gen.toFn g) w.eval

/-- Le monoïde engendré par les f_u et l'identité. -/
def monoid : Set Fn := {f | ∃ w : Word, w.eval = f}

-- ============================================================
-- 4. Triplets et injectivité
-- ============================================================

abbrev Trip := Trit × Trit × Trit

def Fn.toTrip (f : Fn) : Trip := (f .T, f .Z, f .O)

def Trip.apply (t : Trip) (x : Trit) : Trit :=
  match x with
  | .T => t.1
  | .Z => t.2.1
  | .O => t.2.2

/-- `(f ∘ g)` par triplets : `(f.comp g)(x) = f (g x)`. -/
def Trip.comp (f g : Trip) : Trip :=
  (f.apply (g.apply .T), f.apply (g.apply .Z), f.apply (g.apply .O))

theorem Fn.toTrip_comp (f g : Fn) :
    (Fn.comp f g).toTrip = Trip.comp f.toTrip g.toTrip := by
  simp [Fn.comp, Fn.toTrip, Trip.comp, Trip.apply]
  rfl

theorem Fn.eq_of_toTrip_eq {f g : Fn} (h : f.toTrip = g.toTrip) : f = g := by
  funext t; cases t <;> simp_all [Fn.toTrip]

theorem Fn.toTrip_injective : Function.Injective Fn.toTrip :=
  fun _ _ h => Fn.eq_of_toTrip_eq h

-- Triplets concrets des huit
theorem ω_trip : ω.toTrip = (.T, .Z, .O) := rfl
theorem α_trip : α.toTrip = (.T, .T, .T) := rfl
theorem β_trip : β.toTrip = (.T, .T, .Z) := rfl
theorem γ_trip : γ.toTrip = (.T, .Z, .Z) := rfl
theorem δ_trip : δ.toTrip = (.Z, .Z, .Z) := rfl
theorem ε_trip : ε.toTrip = (.Z, .Z, .O) := rfl
theorem ζ_trip : ζ.toTrip = (.Z, .O, .O) := rfl
theorem η_trip : η.toTrip = (.O, .O, .O) := rfl

def eightTrips : List Trip :=
  [(.T, .Z, .O), (.T, .T, .T), (.T, .T, .Z), (.T, .Z, .Z),
   (.Z, .Z, .Z), (.Z, .Z, .O), (.Z, .O, .O), (.O, .O, .O)]

theorem eight_toTrip : eight.map Fn.toTrip = eightTrips := rfl

-- ============================================================
-- 5. Vérifications finies (décidables sur les triplets)
-- ============================================================

/-- Les huit triplets sont deux à deux distincts. -/
theorem eightTrips_nodup : eightTrips.Nodup := by decide

/-- Triplets des cinq générateurs. -/
def genTrips : List Trip :=
  [(.T, .T, .Z), (.T, .Z, .Z), (.Z, .Z, .Z), (.Z, .Z, .O), (.Z, .O, .O)]

theorem gen_toTrip : [β.toTrip, γ.toTrip, δ.toTrip, ε.toTrip, ζ.toTrip] = genTrips := rfl

/-- Fermeture : toute composition `g ∘ t` avec g générateur et t dans les huit
retombe dans les huit (5 × 8 = 40 produits vérifiés). -/
theorem trip_comp_gen_mem :
    ∀ g ∈ genTrips, ∀ t ∈ eightTrips, Trip.comp g t ∈ eightTrips := by
  decide

/-- Fermeture du monoïde entier sous composition (8 × 8 = 64 produits). -/
theorem trip_comp_eight_mem :
    ∀ f ∈ eightTrips, ∀ g ∈ eightTrips, Trip.comp f g ∈ eightTrips := by
  decide

-- ============================================================
-- 6. Transfert aux fonctions
-- ============================================================

theorem toTrip_mem_eight (f : Fn) : f.toTrip ∈ eightTrips ↔ f ∈ eight := by
  constructor
  · intro h
    simp only [eightTrips, List.mem_cons] at h
    rcases h with h|h|h|h|h|h|h|h
    · simp only [eight, List.mem_cons]; left; exact Fn.eq_of_toTrip_eq h
    · simp only [eight, List.mem_cons]; right; left; exact Fn.eq_of_toTrip_eq h
    · simp only [eight, List.mem_cons]; right; right; left; exact Fn.eq_of_toTrip_eq h
    · simp only [eight, List.mem_cons]; right; right; right; left; exact Fn.eq_of_toTrip_eq h
    · simp only [eight, List.mem_cons]; right; right; right; right; left; exact Fn.eq_of_toTrip_eq h
    · simp only [eight, List.mem_cons]; right; right; right; right; right; left; exact Fn.eq_of_toTrip_eq h
    · simp only [eight, List.mem_cons]; right; right; right; right; right; right; left; exact Fn.eq_of_toTrip_eq h
    · simp only [eight, List.mem_cons]; right; right; right; right; right; right; right; exact Fn.eq_of_toTrip_eq h
  · intro h
    simp only [eight, List.mem_cons] at h
    rcases h with rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl
    · simp only [eightTrips, List.mem_cons, ω_trip]; left
    · simp only [eightTrips, List.mem_cons, α_trip]; right; left
    · simp only [eightTrips, List.mem_cons, β_trip]; right; right; left
    · simp only [eightTrips, List.mem_cons, γ_trip]; right; right; right; left
    · simp only [eightTrips, List.mem_cons, δ_trip]; right; right; right; right; left
    · simp only [eightTrips, List.mem_cons, ε_trip]; right; right; right; right; right; left
    · simp only [eightTrips, List.mem_cons, ζ_trip]; right; right; right; right; right; right; left
    · simp only [eightTrips, List.mem_cons, η_trip]; right; right; right; right; right; right; right

/-- Tout produit `Gen.toFn g ∘ f` avec `f` dans les huit reste dans les huit. -/
theorem comp_gen_mem (g : Gen) (f : Fn) (hf : f ∈ eight) :
    Fn.comp (Gen.toFn g) f ∈ eight := by
  have ht : f.toTrip ∈ eightTrips := (toTrip_mem_eight f).mpr hf
  have hg : (Gen.toFn g).toTrip ∈ genTrips := by
    cases g <;> simp [Gen.toFn, genTrips, β_trip, γ_trip, δ_trip, ε_trip, ζ_trip]
  have h := trip_comp_gen_mem _ hg _ ht
  rw [← Fn.toTrip_comp] at h
  exact (toTrip_mem_eight _).mp h

-- ============================================================
-- 7. Bornes haute et basse
-- ============================================================

/-- Toute évaluation de mot tombe dans la liste des huit. -/
theorem eval_mem_eight (w : Word) : w.eval ∈ eight := by
  induction w with
  | nil =>
    simp only [Word.eval, eight, List.mem_cons]
    left
  | cons g w ih =>
    have h := comp_gen_mem g w.eval ih
    simpa only [Word.eval] using h

/-- Chacun des huit est réalisé par un mot. -/
theorem eight_subset_monoid : ∀ f ∈ eight, f ∈ monoid := by
  intro f hf
  simp only [eight, List.mem_cons] at hf
  rcases hf with rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl
  · exact ⟨.nil, rfl⟩
  · refine ⟨.cons .fm2 (.cons .fm2 .nil), ?_⟩
    show Fn.comp β (Fn.comp β ω) = α
    funext t; cases t <;> rfl
  · exact ⟨.cons .fm2 .nil, rfl⟩
  · exact ⟨.cons .fm1 .nil, rfl⟩
  · exact ⟨.cons .f0 .nil, rfl⟩
  · exact ⟨.cons .f1 .nil, rfl⟩
  · exact ⟨.cons .f2 .nil, rfl⟩
  · refine ⟨.cons .f2 (.cons .f2 .nil), ?_⟩
    show Fn.comp ζ (Fn.comp ζ ω) = η
    funext t; cases t <;> rfl

-- ============================================================
-- 8. Nodup de la liste des huit (via l'injectivité de toTrip)
-- ============================================================

theorem nodup_of_injective_map {α β : Type*} {f : α → β} {l : List α}
    (hinj : Function.Injective f) (h : (l.map f).Nodup) : l.Nodup := by
  induction l with
  | nil => exact List.nodup_nil
  | cons a l ih =>
    simp only [List.map_cons, List.nodup_cons] at h ⊢
    refine ⟨fun hm => h.1 ?_, ih h.2⟩
    rw [List.mem_map]
    exact ⟨a, hm, rfl⟩

theorem eight_nodup : eight.Nodup :=
  nodup_of_injective_map Fn.toTrip_injective (by rw [eight_toTrip]; exact eightTrips_nodup)

-- ============================================================
-- 9. Énoncé principal
-- ============================================================

/-- **Lemme 2.3 (monoïde fini des retenues).**
Le monoïde engendré par `{f_{-2}, f_{-1}, f_0, f_1, f_2}` et l'identité
pour la composition compte exactement 8 éléments. -/
theorem enonce :
    ∃ l : List Fn, l.length = 8 ∧ l.Nodup ∧
      (∀ f ∈ l, f ∈ monoid) ∧ (∀ f ∈ monoid, f ∈ l) := by
  refine ⟨eight, rfl, eight_nodup, eight_subset_monoid, ?_⟩
  intro f ⟨w, hw⟩
  rw [← hw]
  exact eval_mem_eight w

/-- Corollaire : les huit éléments sont exactement les huit triplets suivants (le livre les liste dans la preuve). -/
theorem enonce_triplets :
    eight.map Fn.toTrip =
      [(.T, .Z, .O), (.T, .T, .T), (.T, .T, .Z), (.T, .Z, .Z),
       (.Z, .Z, .Z), (.Z, .Z, .O), (.Z, .O, .O), (.O, .O, .O)] := rfl

/-- Les cinq générateurs sont bien les f_u du livre. -/
theorem gens_are_f :
    Gen.toFn .fm2 = f (-2) ∧
    Gen.toFn .fm1 = f (-1) ∧
    Gen.toFn .f0  = f 0 ∧
    Gen.toFn .f1  = f 1 ∧
    Gen.toFn .f2  = f 2 := by
  simp [Gen.toFn, f_neg2, f_neg1, f_zero, f_one, f_two]

end Lemme23