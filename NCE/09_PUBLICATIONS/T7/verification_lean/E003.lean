import Mathlib

/-- Un neurone à seuil : poids d'entrée, biais, poids sortant -/
structure Neurone where
  poids_entree : List ℚ
  biais : ℚ
  poids_sortie : ℚ
  deriving DecidableEq

/-- Un réseau à une couche cachée -/
structure Reseau where
  neurones : List Neurone
  biais_sortie : ℚ
  deriving DecidableEq

/-- Fonction d'activation seuil : 𝟙[x ≥ 0] -/
def seuil (x : ℚ) : ℚ := if x ≥ 0 then 1 else 0

/-- Sortie d'un neurone pour une entrée donnée -/
def neurone_calcule (n : Neurone) (entree : List ℚ) : ℚ :=
  let somme := (n.poids_entree.zip entree).foldl (fun acc (p, x) => acc + p * x) 0
  seuil (somme + n.biais)

/-- Sortie du réseau pour une entrée donnée -/
def reseau_calcule (r : Reseau) (entree : List ℚ) : ℚ :=
  let sorties := r.neurones.map (fun n => n.poids_sortie * neurone_calcule n entree)
  let somme := sorties.foldl (· + ·) 0
  seuil (somme + r.biais_sortie)

/-- Magnitude ρ d'un neurone : somme des valeurs absolues de tous les paramètres -/
def magnitude (n : Neurone) : ℚ :=
  (n.poids_entree.foldl (fun acc p => acc + |p|) 0) + |n.biais| + |n.poids_sortie|

/-- Fonction cible f = 𝟙[x₁ + x₂ + x₃ ≥ 2] -/
def fonction_cible (entree : List ℚ) : ℚ :=
  match entree with
  | [x1, x2, x3] => seuil (x1 + x2 + x3 - 2)
  | _ => 0

/-- Propriété : le réseau calcule exactement f sur {0,1}³ -/
def calcule_fonction_cible (r : Reseau) : Prop :=
  ∀ x1 x2 x3 : ℚ, x1 ∈ ({0, 1} : Set ℚ) → x2 ∈ ({0, 1} : Set ℚ) → x3 ∈ ({0, 1} : Set ℚ) →
    reseau_calcule r [x1, x2, x3] = fonction_cible [x1, x2, x3]

/-- Vérification calculable sur les 8 points du cube -/
def check_reseau (r : Reseau) : Bool :=
  let inputs : List (ℚ × ℚ × ℚ) :=
    [(0,0,0), (0,0,1), (0,1,0), (0,1,1), (1,0,0), (1,0,1), (1,1,0), (1,1,1)]
  inputs.all (fun (x1, x2, x3) =>
    decide (reseau_calcule r [x1, x2, x3] = fonction_cible [x1, x2, x3]))

/-- Comparaison de magnitudes (pour le tri) -/
def lt_magnitude (n1 n2 : Neurone) : Bool := decide (magnitude n1 < magnitude n2)

/-- Insertion dans une liste triée par magnitude croissante -/
def insert_by_mag (n : Neurone) : List Neurone → List Neurone
  | [] => [n]
  | m :: ms => if lt_magnitude n m then n :: m :: ms else m :: insert_by_mag n ms

/-- Tri par magnitude croissante -/
def sort_by_mag : List Neurone → List Neurone
  | [] => []
  | n :: ns => insert_by_mag n (sort_by_mag ns)

/-- Boucle de l'élagage glouton : essaie chaque candidat dans l'ordre -/
def elagage_go (biais_sortie : ℚ) (candidats : List Neurone) (gardes : List Neurone) : List Neurone :=
  match candidats with
  | [] => gardes
  | n :: reste =>
    let reseau_test : Reseau := { neurones := gardes ++ reste, biais_sortie := biais_sortie }
    if check_reseau reseau_test then
      elagage_go biais_sortie reste gardes
    else
      elagage_go biais_sortie reste (gardes ++ [n])

/-- Élagage glouton par magnitude : trie puis supprime itérativement -/
def elagage_glouton (r : Reseau) : List Neurone :=
  elagage_go r.biais_sortie (sort_by_mag r.neurones) []

/-- Les quatre neurones du contre-exemple -/
def neurone_a : Neurone := ⟨[1, 1, 1], -2, 1⟩
def neurone_d : Neurone := ⟨[2, 2, 2], -4, 1⟩
def neurone_u : Neurone := ⟨[10, 10, 10], -10, 5⟩
def neurone_v : Neurone := ⟨[11, 11, 11], -11, -5⟩

/-- Réseau complet du contre-exemple (4 neurones cachés) -/
def reseau_exemple : Reseau :=
  { neurones := [neurone_a, neurone_d, neurone_u, neurone_v], biais_sortie := -1 }

/-- Sous-réseau optimal à un seul neurone caché -/
def reseau_d_seul : Reseau :=
  { neurones := [neurone_d], biais_sortie := -1 }

/-- Vérification des magnitudes -/
example : magnitude neurone_a = 6 := by simp [magnitude, neurone_a]; norm_num
example : magnitude neurone_d = 11 := by simp [magnitude, neurone_d]; norm_num
example : magnitude neurone_u = 45 := by simp [magnitude, neurone_u]; norm_num
example : magnitude neurone_v = 49 := by simp [magnitude, neurone_v]; norm_num

/-- Le réseau exemple calcule exactement f sur {0,1}³ -/
theorem reseau_exemple_correct : calcule_fonction_cible reseau_exemple := by
  intro x1 x2 x3 hx1 hx2 hx3
  have h1 : x1 = 0 ∨ x1 = 1 := by simpa using hx1
  have h2 : x2 = 0 ∨ x2 = 1 := by simpa using hx2
  have h3 : x3 = 0 ∨ x3 = 1 := by simpa using hx3
  rcases h1 with (rfl | rfl) <;> rcases h2 with (rfl | rfl) <;> rcases h3 with (rfl | rfl)
  all_goals {
    simp [reseau_calcule, neurone_calcule, seuil, reseau_exemple, fonction_cible,
          neurone_a, neurone_d, neurone_u, neurone_v]
    norm_num
  }

/-- Le sous-réseau {d} seul calcule aussi exactement f -/
theorem reseau_d_seul_correct : calcule_fonction_cible reseau_d_seul := by
  intro x1 x2 x3 hx1 hx2 hx3
  have h1 : x1 = 0 ∨ x1 = 1 := by simpa using hx1
  have h2 : x2 = 0 ∨ x2 = 1 := by simpa using hx2
  have h3 : x3 = 0 ∨ x3 = 1 := by simpa using hx3
  rcases h1 with (rfl | rfl) <;> rcases h2 with (rfl | rfl) <;> rcases h3 with (rfl | rfl)
  all_goals {
    simp [reseau_calcule, neurone_calcule, seuil, reseau_d_seul, fonction_cible, neurone_d]
    norm_num
  }

/-- L'élagage glouton termine avec exactement [d, u, v] (3 neurones) -/
theorem elagage_result : elagage_glouton reseau_exemple = [neurone_d, neurone_u, neurone_v] := by
  native_decide

/-- Proposition 11.2 : non-optimalité de l'élagage glouton par magnitude.
    Il existe un réseau calculant exactement f pour lequel l'élagage glouton
    termine avec 3 neurones, alors qu'un sous-réseau à 1 neurone calcule f. -/
theorem enonce : ∃ (r : Reseau),
  calcule_fonction_cible r ∧
  (elagage_glouton r).length = 3 ∧
  ∃ (sous_reseau : Reseau),
    sous_reseau.neurones.length = 1 ∧
    calcule_fonction_cible sous_reseau := by
  refine ⟨reseau_exemple, reseau_exemple_correct, ?_, ?_⟩
  · rw [elagage_result]
    rfl
  · refine ⟨reseau_d_seul, ?_, reseau_d_seul_correct⟩
    simp [reseau_d_seul]