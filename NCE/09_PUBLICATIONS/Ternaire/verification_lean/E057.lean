import Mathlib

/-- Un bit. -/
inductive Bit : Type where
  | zero : Bit
  | one : Bit
  deriving DecidableEq, Repr

/-- Un trit en calcul ternaire équilibré. -/
inductive Trit : Type where
  | neg : Trit
  | zero : Trit
  | pos : Trit
  deriving DecidableEq, Repr

/-- Codage double rail d'un trit en deux bits. -/
def doubleRailEncode : Trit → Bit × Bit
  | .neg => (.zero, .zero)
  | .zero => (.zero, .one)
  | .pos => (.one, .zero)

/-- Décodage double rail ; le mot invalide (1,1) est rejeté. -/
def doubleRailDecode : Bit × Bit → Option Trit
  | (.zero, .zero) => some .neg
  | (.zero, .one) => some .zero
  | (.one, .zero) => some .pos
  | (.one, .one) => none

theorem doubleRail_decode_encode (t : Trit) :
    doubleRailDecode (doubleRailEncode t) = some t := by
  cases t <;> rfl

/-- Encodage double rail entrelacé d'un vecteur de `n` trits en bits.
    Toute position ≥ `2 * n` vaut `Bit.zero`. -/
def encodeTrits {n : Nat} (v : Fin n → Trit) : Nat → Bit := fun k =>
  if h : k < 2 * n then
    let t : Trit := v ⟨k / 2, Nat.div_lt_of_lt_mul h⟩
    if k % 2 = 0 then (doubleRailEncode t).1 else (doubleRailEncode t).2
  else
    Bit.zero

/-- Décodage double rail d'un flux de bits en vecteur de `n` trits.
    Les mots invalides sont interprétés comme `Trit.zero`. -/
def decodeTrits {n : Nat} (bin : Nat → Bit) : Fin n → Trit := fun i =>
  match doubleRailDecode (bin (2 * i.val), bin (2 * i.val + 1)) with
  | some t => t
  | none => Trit.zero

structure TernaryCircuit where
  inputs : Nat
  outputs : Nat
  size : Nat
  depth : Nat
  width : Nat
  eval : (Fin inputs → Trit) → Fin outputs → Trit

structure BinaryCircuit where
  inputs : Nat
  outputs : Nat
  size : Nat
  depth : Nat
  width : Nat
  eval : (Nat → Bit) → Nat → Bit

/-- Équivalence fonctionnelle par codage double rail (2 bits par trit). -/
def FunctionallyEquivalent (c3 : TernaryCircuit) (c2 : BinaryCircuit) : Prop :=
  c2.inputs = 2 * c3.inputs ∧
  c2.outputs = 2 * c3.outputs ∧
  ∀ (input_trits : Fin c3.inputs → Trit) (j : Fin c3.outputs),
    doubleRailDecode
      (c2.eval (encodeTrits input_trits) (2 * j.val),
       c2.eval (encodeTrits input_trits) (2 * j.val + 1))
    = some (c3.eval input_trits j)

theorem encodeTrits_pair (n : Nat) (v : Fin n → Trit) (i : Fin n) :
    encodeTrits v (2 * i.val) = (doubleRailEncode (v i)).1 ∧
    encodeTrits v (2 * i.val + 1) = (doubleRailEncode (v i)).2 := by
  have hi : i.val < n := i.isLt
  have h0 : 2 * i.val < 2 * n := by omega
  have h1 : 2 * i.val + 1 < 2 * n := by omega
  have hm0 : (2 * i.val) % 2 = 0 := by omega
  have hm1 : (2 * i.val + 1) % 2 = 1 := by omega
  have hd0 : (2 * i.val) / 2 = i.val := by omega
  have hd1 : (2 * i.val + 1) / 2 = i.val := by omega
  refine ⟨?_, ?_⟩
  · simp only [encodeTrits, dif_pos h0, if_pos hm0, hd0]
    rfl
  · simp only [encodeTrits, dif_pos h1, if_pos hm1, hd1]
    rfl

theorem decode_pair_encode (t : Trit) :
    (match doubleRailDecode ((doubleRailEncode t).1, (doubleRailEncode t).2) with
     | some u => u
     | none => Trit.zero) = t := by
  cases t <;> rfl

theorem decode_pair_encode_some (t : Trit) :
    doubleRailDecode ((doubleRailEncode t).1, (doubleRailEncode t).2) = some t := by
  cases t <;> rfl

theorem decodeTrits_encodeTrits {n : Nat} (v : Fin n → Trit) :
    decodeTrits (encodeTrits v) = v := by
  funext i
  simp only [decodeTrits]
  obtain ⟨h0, h1⟩ := encodeTrits_pair n v i
  rw [h0, h1]
  exact decode_pair_encode (v i)

/-- Simulation : décodage des entrées, appel au circuit ternaire, encodage des sorties. -/
def mkBinary (c3 : TernaryCircuit) : BinaryCircuit where
  inputs := 2 * c3.inputs
  outputs := 2 * c3.outputs
  size := 4 * c3.size
  depth := 2 * c3.depth
  width := 2 * c3.width
  eval := fun bin_in => encodeTrits (c3.eval (decodeTrits bin_in))

theorem mkBinary_eval (c3 : TernaryCircuit) (bin : Nat → Bit) :
    (mkBinary c3).eval bin = encodeTrits (c3.eval (decodeTrits bin)) :=
  rfl

theorem mkBinary_inputs (c3 : TernaryCircuit) :
    (mkBinary c3).inputs = 2 * c3.inputs :=
  rfl

theorem mkBinary_outputs (c3 : TernaryCircuit) :
    (mkBinary c3).outputs = 2 * c3.outputs :=
  rfl

theorem mkBinary_size (c3 : TernaryCircuit) :
    (mkBinary c3).size = 4 * c3.size :=
  rfl

theorem mkBinary_depth (c3 : TernaryCircuit) :
    (mkBinary c3).depth = 2 * c3.depth :=
  rfl

theorem mkBinary_width (c3 : TernaryCircuit) :
    (mkBinary c3).width = 2 * c3.width :=
  rfl

theorem mkBinary_sim (c3 : TernaryCircuit) :
    FunctionallyEquivalent c3 (mkBinary c3) := by
  refine ⟨mkBinary_inputs c3, mkBinary_outputs c3, ?_⟩
  intro input_trits j
  rw [mkBinary_eval, mkBinary_eval]
  rw [decodeTrits_encodeTrits]
  obtain ⟨h0, h1⟩ := encodeTrits_pair c3.outputs (c3.eval input_trits) j
  rw [h0, h1]
  exact decode_pair_encode_some (c3.eval input_trits j)

/-- Lemme L-T2 : tout circuit ternaire se simule par un circuit binaire
    avec des facteurs constants sur taille, profondeur et largeur.
    Les constantes implicites sont indépendantes de s, d et w. -/
theorem enonce :
    ∃ (cs cd cw : Nat), 0 < cs ∧ 0 < cd ∧ 0 < cw ∧
      ∀ (c3 : TernaryCircuit),
        ∃ (c2 : BinaryCircuit),
          FunctionallyEquivalent c3 c2 ∧
          c2.size ≤ cs * c3.size ∧
          c2.depth ≤ cd * c3.depth ∧
          c2.width ≤ cw * c3.width := by
  refine ⟨4, 2, 2, by omega, by omega, by omega, ?_⟩
  intro c3
  refine ⟨mkBinary c3, mkBinary_sim c3, ?_, ?_, ?_⟩
  · rw [mkBinary_size]
    exact Nat.le_refl _
  · rw [mkBinary_depth]
    exact Nat.le_refl _
  · rw [mkBinary_width]
    exact Nat.le_refl _