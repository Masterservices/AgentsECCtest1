# Vérification formelle (Lean 4) — Des Circuits aux Réseaux de Neurones

Moteur : Lean 4.36 + Mathlib · formalisation : qwen-3.7-max-thinking · contrôle de fidélité : deepseek-v4.1-flash.
Une preuve n'est comptée que si Lean la compile sans `sorry`, `admit` ni `axiom`, et si un second modèle juge l'énoncé Lean fidèle au livre.

| Résultat | Nombre |
|---|---|
| non prouvé | 7 |
| hors champ | 6 |
| prouvé par Lean | 1 |

## Non prouvé (7)

### E002 · chapitre 11 · Lemme (11.1 (élimination d'un neurone constant)
Statut annoncé par le livre : PROUVÉ · essais : 3

> Soit un réseau à seuil dont un neurone caché $h_j$ vérifie $h_j(x) = c \in \{0,1\}$ pour toute entrée $x$ du domaine. Alors le réseau obtenu en supprimant $h_j$ et en ajoutant $v_{kj}\,c$ au biais de chaque neurone $k$ de la couche suivante calcule la même fonction sur ce domaine

Hypothèses ajoutées : Aucune hypothèse ajoutée. Le `_hc : c = 0 ∨ c = 1` provient de l'énoncé du livre (c ∈ {0,1}) ; il n'est pas utilisé dans la preuve (l'algèbre vaut pour tout c), d'où le préfixe `_`.

Dernier blocage : Fichier.lean:44:29: error(lean.unknownIdentifier): Unknown constant `Finset.not_mem_erase`


Fichier : `verification_lean/E002.lean`

### E007 · chapitre 14 · Théorème (conservation structurelle)
Statut annoncé par le livre : — · essais : 3

> Soit $C$ un circuit booléen de taille $s$, de profondeur $d$ et de degré entrant maximal $k$. La traduction porte-à-porte en réseau de neurones à seuil produit un réseau $N$ de taille $O(s)$, de profondeur $d$, de degré entrant maximal $k$, calculant la même fonction que $C$. Les poids de $N$ sont entiers et de valeur absolue au plus $k$

Hypothèses ajoutées : Aucune hypothèse mathématique ajoutée. Choix de modélisation : NOT est une construction unaire (fidèle à la porte NOT), AND/OR acceptent toute arité y compris 0 ; profondeur d'un input est 0 et d'un gate est 1 + max des profondeurs des entrées ; degré entrant maximal = max(arité locale, degré maximal des sous-circuits).

Dernier blocage : ghts] at hw

Note: This linter can be disabled with `set_option linter.unusedSimpArgs false`
Fichier.lean:371:15: warning: This simp argument is unused:
  translate

Hint: Omit it from the simp argument list.
  [apply] simp only [ThresholdNetwork.allWeights, List.mem_append] at hw

Note: This linter can be disabled with `set_option linter.unusedSimpArgs false`
Fichier.lean:371:55: warning: This si

Fichier : `verification_lean/E007.lean`

### E010 · chapitre 16 · Proposition (16.2 (accumulation additive, sous hypothèse uniforme)
Statut annoncé par le livre : PROUVÉ · essais : 3

> Supposons que $T_1$ produise $b$ avec $\Pr_x[\,b(x)\neq a(x)\,]\le\varepsilon_1$, et que $T_2$ vérifie, *pour tout* objet $b$ de $\mathcal B$, $\Pr_x[\,T_2(b)(x)\neq b(x)\,]\le\varepsilon_2$. Alors $\Pr_x[\,T_2(T_1(a))(x)\neq a(x)\,]\le\varepsilon_1+\varepsilon_2$

Hypothèses ajoutées : Espace d'entrée X fini et non vide (Fintype, Nonempty), égalité décidable sur X et sur le type de sortie α, prédicats d'erreur décidables — tous nécessaires pour définir Pr comme fréquence uniforme et raisonner dessus.

Dernier blocage : Fichier.lean:19:4: warning: `simp` already closes the goal

Hint: Use `simp` instead of `simpa`:
  [apply] simp [Finset.mem_filter, hq]

Note: This linter can be disabled with `set_option linter.unnecessarySimpa false`
Fichier.lean:11:0: warning: automatically included section variable(s) unused in theorem `Pr_mono`:
  [DecidableEq X]
consider restructuring your `variable` declarations so that the

Fichier : `verification_lean/E010.lean`

### E011 · chapitre 16 · Proposition (16.3 (dépliage)
Statut annoncé par le livre : PROUVÉ · essais : 3

> Tout circuit de fan-in $\le 2$ et de profondeur $d$ se déplie en une formule (arbre) calculant la même fonction, avec au plus $2^d$ feuilles et $2^{d+1}-1$ nœuds. Le partage est intégralement perdu

Hypothèses ajoutées : Aucune. On modélise les circuits comme des DAG topologiquement ordonnés à fan-in ≤ 2 (chaque nœud est soit une entrée, soit une porte binaire dont les deux prédécesseurs ont un indice strictement inférieur). La profondeur est la longueur du plus long chemin depuis une entrée. Les portes sont des fonctions Bool→Bool→Bool arbitraires.

Dernier blocage : tion because this term is being applied to the argument
  n

Hint: The identifier `Circuit` is unknown, and Lean's `autoImplicit` option causes an unknown identifier to be treated as an implicitly bound variable with an unknown type. However, the unknown type cannot be a function, and a function is what Lean expects here. This is often the result of a typo or a missing `import` or `open` statement

Fichier : `verification_lean/E011.lean`

### E012 · chapitre 16 · Proposition (16.4 (marge et arrondi)
Statut annoncé par le livre : PROUVÉ · essais : 3

> Soit $g(x)=[\sum_i w_i x_i\ge\theta]$ à poids réels, de marge $\gamma=\min_{x\in\{0,1\}^n}|\sum_i w_i x_i-\theta|>0$ et de magnitude $M=\max(\max_i|w_i|,|\theta|)$. Il existe des poids entiers $W_i$ et un seuil entier $\Theta$ calculant exactement $g$, avec $\max(|W_i|,|\Theta|)\le (n+1)M/\gamma+1$. La précision nécessaire est donc $P=O(\log(nM/\gamma))$ bits

Dernier blocage : réponse illisible : qwen-3.7-max-thinking : pas de réponse

### E013 · chapitre 16 · Proposition (16.5 (double rail)
Statut annoncé par le livre : PROUVÉ · essais : 3

> Soit un circuit sur $\{\wedge,\vee,\neg\}$ à fan-in $\le 2$, avec $s$ portes, profondeur $d$, largeur $w$. En fournissant en entrée chaque $x_i$ *et* sa négation, on construit un réseau de portes à seuil à poids dans $\{0,1\}$ et seuils dans $\{1,2\}$, de $\le 2s$ neurones, de profondeur exactement $d$, de largeur $\le 2w$, calculant la même fonction

Hypothèses ajoutées : Aucune hypothèse ajoutée. La formalisation suit fidèlement l'énoncé du livre.

Dernier blocage : : Omit it from the simp argument list.
  [apply] simp [ThresholdNet.eval, Circuit.eval] at *

Note: This linter can be disabled with `set_option linter.unusedSimpArgs false`
Fichier.lean:160:10: error: unsolved goals
case var
n : ℕ
i : Fin n
⊢ (sorry ()).1.neuron_count = 0 ∧ (sorry ()).2.neuron_count = 0
Fichier.lean:161:10: warning: declaration uses `sorry`
Fichier.lean:161:35: warning: This simp

Fichier : `verification_lean/E013.lean`

### E014 · chapitre 16 · Proposition (16.6 (mise en couches)
Statut annoncé par le livre : PROUVÉ · essais : 3

> Un circuit de taille $s$, profondeur $d$, largeur $w$ se transforme en réseau en couches de profondeur exactement $d$, de taille $O(sd)$, de largeur $O(\min(s,wd))$, à précision inchangée

Hypothèses ajoutées : Circuits modélisés comme DAGs avec portes booléennes (AND, OR, NOT). Neurones avec activation seuil [u ≥ 1]. Précision inchangée signifie que les poids restent dans le même domaine.

Dernier blocage : La preuve contient sorry, admit ou axiom, ce qui est interdit.

Fichier : `verification_lean/E014.lean`

## Hors champ (6)

### E001 · chapitre 10 · Théorème (L-01 (Conservation polynomiale de la largeur)
Statut annoncé par le livre : — · essais : 0

> Soit $C$ un circuit booléen de largeur structurelle $w$ (cutwidth) et de fan-in maximal $k$. Soit $\Phi(C)$ son encodage CNF selon la méthode de Tseitin 1968. Il existe une dérivation par résolution de $\Phi(C)$ dont la largeur est au plus :

Dernier blocage : Écarté au tri préalable : Il faudrait formaliser tout le système de résolution, l'encodage de Tseitin et la largeur de coupure, et l'énoncé est tronqué avant la borne.

### E004 · chapitre 11 · Proposition (11.3 (marge et robustesse à la quantification)
Statut annoncé par le livre : PROUVÉ · essais : 0

> Soit un réseau à seuil dont chaque neurone a au plus $d$ entrées binaires, et dont la marge minimale sur le domaine est

Dernier blocage : Écarté au tri préalable : L'énoncé est incomplet (il s'arrête sur « la marge minimale ... est »), donc il n'est pas formalisable tel quel.

### E005 · chapitre 12 · Théorème (12.2 (Minsky et Papert 1969, séparation de profondeur 1)
Statut annoncé par le livre : — · essais : 0

> La fonction parité $\mathrm{PARITY}_n : \{0,1\}^n \to \{0,1\}$ ne peut pas être calculée par un perceptron (réseau de profondeur 1 à portes à seuil), quelle que soit la taille du réseau.* Plus généralement, toute fonction booléenne dont la réalisation exige de distinguer $2^n$ régions de l'espace d'entrée peut nécessiter une taille exponentielle si la profondeur est bornée à 1

Dernier blocage : Écarté au tri préalable : Le cas de la parité est un petit argument de séparation, mais la généralisation qualitative sur les 2^n régions n'est pas un énoncé mathématique précis.

### E006 · chapitre 12 · Théorème (12.3 (Telgarsky 2016, séparation de profondeur)
Statut annoncé par le livre : — · essais : 0

> Il existe une famille de fonctions $f_n : [0,1] \to [0,1]$ qui peut être représentée par un réseau ReLU de profondeur $O(n)$ et de taille $O(n)$, mais qui nécessite un réseau ReLU de profondeur $O(1)$ et de taille au moins $2^n$ pour être représentée exactement

Dernier blocage : Écarté au tri préalable : C'est un théorème de séparation de profondeur pour les réseaux ReLU, qui demande une théorie de l'approximation et des bornes exponentielles.

### E008 · chapitre 14 · Théorème (pertes structurelles)
Statut annoncé par le livre : PROUVÉ · essais : 0

> Toute traduction non triviale entre circuits booléens, formules SAT et réseaux de neurones à seuil entraîne au moins l'une des pertes suivantes : (a) croissance de la taille des poids au-delà de $O(\log n)$ bits ; (b) perte de robustesse aux perturbations des entrées ; (c) perte de lisibilité structurelle ; (d) perte de parallélisme

Dernier blocage : Écarté au tri préalable : L'énoncé est qualitatif et repose sur des notions non définies (« non triviale », « lisibilité structurelle », « perte de parallélisme »).

### E009 · chapitre 16 · Proposition (16.1 (composition)
Statut annoncé par le livre : PROUVÉ · essais : 0

> Soient $T_1:\mathcal A\to\mathcal B$ de profil $(s_1,t_1,m_1,\dots)$ et $T_2:\mathcal B\to\mathcal C$ de profil $(s_2,t_2,m_2,\dots)$, avec $t_2,m_2$ croissantes. Si les deux garanties sont *exactes*, alors $T_2\circ T_1$ est exacte, de taille $\le s_2(s_1(n))$, de temps $\le t_1(n)+t_2(s_1(n))$ et de mémoire $\le \max(m_1(n),m_2(s_1(n)))+O(s_1(n))$. Si de plus $T_2$ est *locale* — elle remplace chaque porte de fan-in $\le 2$ par un bloc de profondeur $\le\delta$ et de $\le\kappa$ neurones, et chaque fil par un fil — alors la profondeur est $\le \delta\,D_1$ et la taille $\le \kappa\,s_1$

Dernier blocage : Écarté au tri préalable : Il faut reconstruire un cadre abstrait de traductions et de profils, et l'énoncé emploie des notations incomplètes (ellipses).

## Prouvé par Lean (1)

### E003 · chapitre 11 · Proposition (11.2 (non-optimalité de l'élagage glouton par magnitude)
Statut annoncé par le livre : PROUVÉ · essais : 3

> Il existe un réseau à seuil à une couche cachée, calculant exactement une fonction $f$, pour lequel l'élagage glouton par magnitude — même dans sa variante qui *saute* les suppressions refusées et essaie le candidat suivant — termine avec trois neurones, alors qu'un sous-réseau à un seul neurone calcule $f$

Hypothèses ajoutées : Poids modélisés en ℚ au lieu de ℝ (sans conséquence car tous les poids du contre-exemple sont entiers). Tri par insertion utilisé à la place de mergeSort pour la simplicité computationnelle (le résultat est identique car les magnitudes sont distinctes et la liste est déjà triée).

Fichier : `verification_lean/E003.lean`

