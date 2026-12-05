import Mathlib

/-!
# Chapitre 3 — Théorème 3.4 : Complétude fonctionnelle (calcul ternaire équilibré)

L'ensemble {min, max, J_F, J_I, J_T, c_F, c_I, c_T} est fonctionnellement complet
pour toute fonction f : V^n → V, via la forme normale :

  f(x₁,…,xₙ) = ⋁_{a ∈ V^n} ( c_{f(a)} ∧ ⋀_{i=1}^n J_{a_i}(x_i) )

où V = {F, I, T} avec F < I < T, ∧ = min, ∨ = max.
-/

/-- Le type ternaire V = {F, I, T} avec F < I < T (modélisé par Fin 3). -/
abbrev V := Fin 3

namespace V

/-- F = 0 -/
def F : V := 0
/-- I = 1 -/
def I : V := 1
/-- T = 2 -/
def T : V := 2

lemma F_eq_bot : F = (⊥ : V) := rfl
lemma T_eq_top : T = (⊤ : V) := rfl

lemma F_le (v : V) : F ≤ v := by fin_cases v <;> simp [F]
lemma le_T (v : V) : v ≤ T := by fin_cases v <;> simp [T]

@[simp] lemma min_F (v : V) : min F v = F := min_eq_left (F_le v)
@[simp] lemma min_v_F (v : V) : min v F = F := min_eq_right (F_le v)
@[simp] lemma max_F (v : V) : max F v = v := max_eq_right (F_le v)
@[simp] lemma max_v_F (v : V) : max v F = v := max_eq_left (F_le v)
@[simp] lemma min_T (v : V) : min T v = v := min_eq_right (le_T v)
@[simp] lemma max_T (v : V) : max T v = T := max_eq_left (le_T v)
@[simp] lemma max_v_T (v : V) : max v T = T := max_eq_right (le_T v)

end V

/-- Indicatrice J_v(x) : vaut T si x = v, F sinon. -/
def J (v x : V) : V := if x = v then V.T else V.F

@[simp] lemma J_self (v : V) : J v v = V.T := by simp [J]

lemma J_eq_of_ne {v x : V} (h : x ≠ v) : J v x = V.F := by simp [J, h]

/-- Constante c_v : la valeur v elle-même. -/
def c : V → V := id

/-- L'inf d'une fonction constante ⊤ sur un Finset vaut ⊤ (y compris vide). -/
lemma inf_const_top {ι : Type*} (s : Finset ι) :
    s.inf (fun _ => (⊤ : V)) = ⊤ := by
  by_cases h : s.Nonempty
  · exact Finset.inf_const h _
  · have hempty : s = ∅ :=
      Finset.eq_empty_iff_forall_notMem.mpr fun i hi => h ⟨i, hi⟩
    simp [hempty]

/-- Sélecteur : ⋀_i J_{a_i}(x_i). -/
noncomputable def selecteur {n : ℕ} (a x : Fin n → V) : V :=
  (Finset.univ : Finset (Fin n)).inf fun i => J (a i) (x i)

/-
Lemme clé : le sélecteur vaut T si a = x, F sinon.
-/
lemma selecteur_eq {n : ℕ} (a x : Fin n → V) :
    selecteur a x = if a = x then V.T else V.F := by
  by_cases h_eq : a = x
  · rw [h_eq, if_true]
    unfold selecteur
    have hfun : (fun i : Fin n => J (x i) (x i)) = fun _ => (⊤ : V) := by
      funext i
      rw [J_self, V.T_eq_top]
    rw [hfun, V.T_eq_top]
    exact inf_const_top _
  · unfold selecteur
    rw [if_neg h_eq]
    have hex : ∃ i, a i ≠ x i := by
      by_contra h
      push_neg at h
      exact h_eq (funext h)
    obtain ⟨i₀, hi₀⟩ := hex
    apply le_antisymm
    · have hle := Finset.inf_le (Finset.mem_univ i₀)
      rwa [J_eq_of_ne hi₀.symm] at hle
    · exact bot_le

/-- Forme normale du théorème 3.4. -/
noncomputable def forme_normale (n : ℕ) (f : (Fin n → V) → V) (x : Fin n → V) : V :=
  (Finset.univ : Finset (Fin n → V)).sup fun a => f a ⊓ selecteur a x

/!
**Théorème 3.4.** La forme normale calcule fidèlement f en tout point.

*Preuve.* En x = b, le sélecteur ⋀_i J_{a_i}(b_i) vaut T si a = b, F sinon.
Le terme a = b donne donc c_{f(b)} ∧ T = f(b) ; tous les autres donnent F.
Le max final rend f(b).
-/
theorem enonce (n : ℕ) (f : (Fin n → V) → V) (x : Fin n → V) :
    forme_normale n f x = f x := by
  unfold forme_normale
  have hterm : ∀ a : Fin n → V,
      f a ⊓ selecteur a x = if a = x then f x else V.F := by
    intro a
    by_cases ha : a = x
    · rw [ha, if_true, selecteur_eq, V.T_eq_top]
      simp
    · rw [selecteur_eq, if_neg ha, V.F_eq_bot]
      simp
  apply le_antisymm
  · apply Finset.sup_le
    intro a _
    rw [hterm]
    split_ifs with h
    · exact le_rfl
    · exact V.F_le _
  · have hx : x ∈ (Finset.univ : Finset (Fin n → V)) := Finset.mem_univ _
    refine le_trans _ (Finset.le_sup hx)
    rw [selecteur_eq, if_true, V.T_eq_top]
    exact le_inf le_rfl le_top

/-!
## Exemple calculé (PROUVÉ) : réparation de l'implication de Kleene

x →_L y = (x →_K y) ∨ (J_I(x) ∧ J_I(y))
-/

/-- Implication de Kleene forte : x →_K y = max (¬x, y), ¬ = T - ·. -/
def impl_K (x y : V) : V := max (V.T - x) y

/-- Implication réparée : une case corrigée, au prix de deux indicatrices. -/
def impl_L (x y : V) : V := max (impl_K x y) (min (J V.I x) (J V.I y))

/-- L'exemple calculé du livre : (I,I)↦T, (T,F)↦F, (I,F)↦I. -/
theorem exemple_implication :
    impl_L V.I V.I = V.T ∧
    impl_L V.T V.F = V.F ∧
    impl_L V.I V.F = V.I := by
  refine ⟨?_, ?_, ?_⟩
  all_goals native_decide