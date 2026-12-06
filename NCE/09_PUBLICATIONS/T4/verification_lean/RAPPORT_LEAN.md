# Vérification formelle (Lean 4) — Les Réseaux de Neurones comme Machines

Moteur : Lean 4.36 + Mathlib · formalisation : qwen-3.7-max-thinking · contrôle de fidélité : deepseek-v4.1-flash.
Une preuve n'est comptée que si Lean la compile sans `sorry`, `admit` ni `axiom`, et si un second modèle juge l'énoncé Lean fidèle au livre.

| Résultat | Nombre |
|---|---|
| non prouvé | 9 |
| hors champ | 6 |
| prouvé par Lean | 2 |

## Non prouvé (9)

### E001 · chapitre 1 · Proposition ()
Statut annoncé par le livre : PROUVÉ · essais : 3

> Soit $D$ un domaine fini, $f : D \to \{0,1\}$, et $N : D \to \mathbb{R}$ tel que $|N(x) - f(x)| \le \varepsilon < 1/2$ pour tout $x$. Alors $\tilde N(x) = [N(x) \ge 1/2]$ vaut $f(x)$ partout

Hypothèses ajoutées : Aucune. La finitude de D mentionnée dans le livre n'est pas utilisée dans la preuve (le résultat vaut pour tout D) ; on la retire donc des hypothèses formelles sans affaiblir l'énoncé.

Dernier blocage : Fichier.lean:56:4: error: No goals to be solved
Fichier.lean:66:4: error: No goals to be solved
Fichier.lean:87:8: warning: `if_pos` has been deprecated: Use `ite_eq_left` instead

Hint: Replace the deprecated name:
  i̵f̵_̵p̵o̵s̵i̲t̲e̲_̲e̲q̲_̲l̲e̲f̲t̲
Fichier.lean:83:29: warning: Used `tac1 <;> tac2` where `(tac1; tac2)` would suffice

Note: This linter can be disabled with `set_option linter.unn

Fichier : `verification_lean/E001.lean`

### E002 · chapitre 2 · Théorème (:)
Statut annoncé par le livre : PROUVÉ · essais : 3

> Un neurone à seuil dont tous les poids sont positifs ou nuls ($w_i \ge 0$ pour tout $i$) calcule une fonction booléenne monotone

Hypothèses ajoutées : Aucune hypothèse ajoutée, modélisation fidèle.

Dernier blocage : Fichier.lean:9:4: error(lean.dependsOnNoncomputable): failed to compile definition, consider marking it as 'noncomputable' because it depends on 'Real.decidableLE', which is 'noncomputable'
Fichier.lean:23:4: error: No goals to be solved
Fichier.lean:29:6: error: unsolved goals
case false
n : ℕ
neur : NeuroneSeuil n
h_poids : ∀ (i : Fin n), 0 ≤ neur.w i
x y : Fin n → Bool
h_le : ∀ (i : Fin n), x i

Fichier : `verification_lean/E002.lean`

### E004 · chapitre 2 · Théorème (:)
Statut annoncé par le livre : PROUVÉ · essais : 3

> Toute fonction booléenne $f : \{0, 1\}^n \to \{0, 1\}$ peut être calculée par un réseau de neurones à seuil de profondeur 2. Cependant, la largeur du réseau (et donc sa taille) peut être exponentielle en $n$

Hypothèses ajoutées : Aucune hypothèse ajoutée. Modélisation fidèle des réseaux de neurones à seuil et des fonctions booléennes.

Dernier blocage : Compilation trop longue (plus de 400 s) : simplifie la preuve.

Fichier : `verification_lean/E004.lean`

### E007 · chapitre 4 · Lemme (4.2 (symétrisation)
Statut annoncé par le livre : PROUVÉ · essais : 3

> Soit $G$ un groupe de permutations des $n$ coordinates tel que $f(\sigma x)=f(x)$ pour tout $\sigma\in G$ et tout $x$. Si $\mathcal S(f)\ne\emptyset$, alors $\mathcal S(f)$ contient un élément $(\bar w,\theta)$ dont les poids sont constants sur chaque orbite de $G$

Hypothèses ajoutées : Convexité de l'ensemble des poids pour un seuil fixé (correspondant au lemme 4.1 du livre, nécessaire pour appliquer la combinaison convexe).

Dernier blocage : Fichier.lean:37:12: error: No goals to be solved
Fichier.lean:44:6: error: Tactic `rfl` failed: The left-hand side
  ∑ i_1, 1 / ↑(Fintype.card ↥G) * w ((↑i_1)⁻¹ i)
is not definitionally equal to the right-hand side
  (∑ σ, (1 / ↑(Fintype.card ↥G)) • action_weights (↑σ) w) i

n : Type u_1
inst✝² : Fintype n
inst✝¹ : DecidableEq n
G : Subgroup (Equiv.Perm n)
inst✝ : Fintype ↥G
S : Set ((n → ℝ) × ℝ)


Fichier : `verification_lean/E007.lean`

### E008 · chapitre 4 · Théorème (4.3 (XOR)
Statut annoncé par le livre : PROUVÉ · essais : 3

> $\mathrm{XOR}\notin\mathcal T_2$, quels que soient les poids réels et le seuil réel

Hypothèses ajoutées : Aucune hypothèse ajoutée, modélisation fidèle du livre.

Dernier blocage : Fichier.lean:35:2: error: unsolved goals
case h.inl.inr
w₁ w₂ θ : ℝ
h : ∀ (x₁ x₂ : ℕ), x₁ ≤ 1 → x₂ ≤ 1 → neurone_seuil w₁ w₂ θ x₁ x₂ = xor_val x₁ x₂
hx₁ : 0 ≤ 1
hx₂ : 1 ≤ 1
h01 : θ ≤ w₂
hw₂ : w₂ ≥ θ
h10 : θ ≤ w₁
hw₁ : w₁ ≥ θ
ht : (w₁ + w₂) / 2 ≥ θ
⊢ θ ≤ w₁ * 2⁻¹ + w₂ * 2⁻¹
Fichier.lean:57:2: error: unsolved goals
case h.inr.inl
w₁ w₂ θ : ℝ
h : ∀ (x₁ x₂ : ℕ), x₁ ≤ 1 → x₂ ≤ 1 → neurone_seuil w₁ w₂ θ

Fichier : `verification_lean/E008.lean`

### E009 · chapitre 4 · Théorème (4.4 (parité)
Statut annoncé par le livre : PROUVÉ · essais : 3

> Pour tout $n\ge 2$, la fonction $\mathrm{par}_n(x)=\big(\sum_i x_i\big)\bmod 2$ n'appartient pas à $\mathcal T_n$

Hypothèses ajoutées : Aucune hypothèse ajoutée, l'énoncé est fidèle au livre.

Dernier blocage : Fichier.lean:7:16: error(lean.synthInstanceFailed): failed to synthesize instance of type class
  Fintype (ZMod n)

Hint: Type class instance resolution failures can be inspected with the `set_option trace.Meta.synthInstance true` command.
Fichier.lean:10:8: error(lean.synthInstanceFailed): failed to synthesize instance of type class
  Fintype (ZMod n)

Hint: Type class instance resolution failure

Fichier : `verification_lean/E009.lean`

### E010 · chapitre 4 · Corollaire (4.5 (les fonctions symétriques à seuil)
Statut annoncé par le livre : PROUVÉ · essais : 3

> Si $f$ est symétrique et $f\in\mathcal T_n$, alors $f$ est constante, ou de la forme « au moins $k$ uns », ou de la forme « au plus $k$ uns »

Dernier blocage : réponse illisible : qwen-3.7-max-thinking : pas de réponse

### E011 · chapitre 5 · Théorème (Normalisation des poids et seuils)
Statut annoncé par le livre : PROUVÉ · essais : 3

> Tout circuit à seuil dont les poids et les seuils sont des nombres rationnels peut être transformé en un circuit à seuil équivalent dont les poids et les seuils sont des entiers relatifs. De plus, si le circuit original possède des neurones de fan-in $k$, et que les numérateurs et dénominateurs de ses poids et seuils (en fractions irréductibles) sont bornés par $2^b$, alors les nouveaux poids entiers nécessitent au plus $b(k+2)$ bits pour être représentés.

Hypothèses ajoutées : J'utilise le produit des dénominateurs comme multiple commun au lieu du PPCM (plus simple à formaliser, et la borne b(k+2) reste vérifiée). Le théorème est énoncé pour un neurone de fan-in k (l'extension au circuit est immédiate par normalisation indépendante de chaque neurone, comme indiqué dans la preuve du livre).

Dernier blocage : prod : ∏ i, (ws i).den < 2 ^ (hb.b * k)
⊢ theta.den * ∏ i, (ws i).den < 2 ^ (hb.b * (k + 1))
Fichier.lean:107:53: error: unsolved goals
k : ℕ
ws : Fin k → ℚ
theta : ℚ
hb : Bornes k ws theta
i : Fin k
h_num : |(ws i).num| < 2 ^ hb.b
h_Q : Q k ws theta < 2 ^ (hb.b * (k + 1))
h_div : Q k ws theta / (ws i).den ≤ Q k ws theta
⊢ 0 ≤ ↑(Q k ws theta) / ↑(ws i).den ∨ ws i = 0
Fichier.lean:109:14: error: mo

Fichier : `verification_lean/E011.lean`

### E012 · chapitre 10 · Proposition ()
Statut annoncé par le livre : PROUVÉ · essais : 3

> La fonction échelon $H(x)$, valant $1$ si $x \ge 1/2$ et $0$ sinon, ne peut être représentée exactement sur $[0,1]$ par un réseau fini à activations sigmoïdes strictes

Hypothèses ajoutées : aucune

Dernier blocage : Fichier.lean:10:53: error(lean.unknownIdentifier): Unknown identifier `continuous_exp`
Fichier.lean:38:8: error(lean.unknownIdentifier): Unknown identifier `continuous_finset_sum`
Fichier.lean:39:8: error: No goals to be solved
Fichier.lean:94:2: error: No goals to be solved


Fichier : `verification_lean/E012.lean`

## Hors champ (6)

### E003 · chapitre 2 · Corollaire (immédiat :)
Statut annoncé par le livre : PROUVÉ · essais : 0

> La fonction NON ($f(0)=1, f(1)=0$) n'est pas monotone, car $0 \le 1$ mais $f(0) \not\le f(1)$. Par conséquent, aucun neurone à poids strictement positifs ne peut calculer la négation. Pour briser la monotonie et inverser un signal, la machine exige soit un poids négatif sur une entrée variable, soit une entrée constante (un biais) munie d'un poids négatif. C'est une contrainte géométrique : les poids positifs ne permettent que de découper l'espace des entrées avec des hyperplans dont la normale pointe vers l'orthant positif

Dernier blocage : Écarté au tri préalable : L'affirmation qu'un biais négatif suffit à briser la monotonie est fausse (il ne fait que décaler le seuil) et la partie géométrique est qualitative, donc l'énoncé complet n'est pas un théorème prouvable tel quel.

### E005 · chapitre 3 · Lemme (L-03)
Statut annoncé par le livre : PROUVÉ · essais : 0

> Tout circuit booléen composé de portes ET, OU, NON et XOR à fan-in borné peut être compilé en un réseau de neurones à seuil de telle sorte que :

Dernier blocage : Écarté au tri préalable : L'énoncé est tronqué (il s'arrête à « de telle sorte que : ») et ne contient donc aucune conclusion formalisable.

### E006 · chapitre 4 · Lemme (4.1 (moyennage)
Statut annoncé par le livre : PROUVÉ · essais : 0

> Pour toute $f:\{0,1\}^n\to\{0,1\}$, l'ensemble

Dernier blocage : Écarté au tri préalable : L'énoncé est incomplet (il s'arrête à « l'ensemble ») et ne permet pas de savoir quelle propriété est affirmée.

### E013 · chapitre 10 · Proposition ()
Statut annoncé par le livre : PROUVÉ · essais : 0

> Pour approcher la fonction $f_n(x) = \sin(2^n \pi x)$ sur $[0,1]$ avec une erreur uniforme $\varepsilon < 1/2$, la largeur $N$ (nombre de neurones cachés) d'un réseau à une couche cachée avec activation sigmoïde doit croître au moins comme $\Omega(2^n)$

Dernier blocage : Écarté au tri préalable : Cette borne inférieure asymptotique en Ω(2^n) relève de la théorie de l'approximation par réseaux sigmoïdes et nécessite une analyse fine des oscillations, hors de portée en moins de 100 lignes.

### E014 · chapitre 10 · Proposition ()
Statut annoncé par le livre : PROUVÉ · essais : 0

> L'existence d'un réseau approchant une fonction cible à $\varepsilon$ près ne garantit pas que la descente de gradient trouvera ce réseau

Dernier blocage : Écarté au tri préalable : L'énoncé est qualitatif et dépend d'une définition précise de la descente de gradient, de l'initialisation et du paysage de perte, absente ici.

### E016 · chapitre 14 · Corollaire (simulation à précision finie)
Statut annoncé par le livre : PROUVÉ · essais : 0

> Un Transformer à précision $p$ bits, de profondeur $L$ couches et de largeur $d$ se simule par un circuit à seuil de profondeur $O(L)$ et de taille polynomiale en $d$ et $2^p$

Dernier blocage : Écarté au tri préalable : Il faudrait d'abord reconstruire toute la sémantique des Transformers (attention, précision finie p bits) et des circuits à seuil, puis établir des bornes asymptotiques O(L) et polynomiales en d et 2^p, ce qui dépasse largement une formalisation locale de moins de 100 lignes.

## Prouvé par Lean (2)

### E015 · chapitre 10 · Proposition (Passage par arrondi avec marge explicite)
Statut annoncé par le livre : PROUVÉ · essais : 2

> Soit $f: \{0,1\}^n \to \{0,1\}$ une fonction booléenne. S'il existe un réseau continu $N(x)$ et une marge $\gamma > 0$ tels que pour tout $x \in \{0,1\}^n$, $|N(x) - f(x)| \le \frac{1}{2} - \gamma$, alors la fonction composée $H(N(x))$, où $H$ est la fonction de Heaviside (seuil à $1/2$), calcule $f$ exactement sur $\{0,1\}^n$

Écart relevé : Seule différence : N est pris comme une fonction arbitraire (Fin n → ℝ) → ℝ au lieu d'être explicitement supposé continu. C'est une généralisation bénigne : tout réseau continu est une telle fonction, et la continuité n'intervient ni dans la condition de marge ni dans la conclusion.

Hypothèses ajoutées : Aucune. Le réseau N est modélisé comme une fonction arbitraire (Fin n → ℝ) → ℝ, ce qui est plus général que nécessaire (tout réseau continu est une telle fonction). La marge γ > 0 et la condition d'approximation sont fidèlement transcrites.

Fichier : `verification_lean/E015.lean`

### E017 · chapitre 16 · Lemme (L-03)
Statut annoncé par le livre : PROUVÉ · essais : 3

> : *Pour tout circuit booléen composé de portes ET, OU, NON, il existe une compilation porte par porte en un réseau de neurones à seuil équivalent, telle que chaque neurone calcule exactement la fonction de la porte correspondante, avec des poids entiers dont la valeur absolue est au plus 2, et des seuils entiers bornés

Hypothèses ajoutées : Aucune hypothèse ajoutée. On se restreint aux portes ET/OU binaires et NON unaire comme indiqué dans l'énoncé du livre.

Fichier : `verification_lean/E017.lean`

