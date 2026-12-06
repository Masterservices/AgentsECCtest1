# Vérification formelle (Lean 4) — Formulaire des Traductions du Calcul

Moteur : Lean 4.36 + Mathlib · formalisation : qwen-3.7-max-thinking · contrôle de fidélité : deepseek-v4.1-flash.
Une preuve n'est comptée que si Lean la compile sans `sorry`, `admit` ni `axiom`, et si un second modèle juge l'énoncé Lean fidèle au livre.

| Résultat | Nombre |
|---|---|
| hors champ | 15 |
| non prouvé | 3 |
| prouvé par Lean | 1 |

## Non prouvé (3)

### E002 · chapitre 3 · Théorème (de préservation du type (réduction du sujet)
Statut annoncé par le livre : — · essais : 3

> Si $\Gamma \vdash t : \tau$ et $t \to_\beta t'$, alors $\Gamma \vdash t' : \tau$

Hypothèses ajoutées : Aucune hypothèse ajoutée, formalisation standard du lambda-calcul simplement typé.

Dernier blocage : Fichier.lean:76:4: error: `simp` made no progress

Note: The target expression is not type-correct under the `implicit` transparency level, which may have triggered the failure. This is usually caused by unfolding of semireducible definitions in prior tactic steps. Use `set_option linter.tacticCheckInstances true` to investigate the source of the issue.
Full error:
  function expected
    Γ (i - 1

Fichier : `verification_lean/E002.lean`

### E013 · chapitre 7 · Théorème (7.3 (Transitivité)
Statut annoncé par le livre : PROUVÉ · essais : 3

> Si $C \leq_p B$ et $B \leq_p A$, alors $C \leq_p A$

Hypothèses ajoutées : TimeBound est une variable abstraite modélisant le temps de calcul. time_comp est une hypothèse ajoutée stating que la composition de deux fonctions bornées en temps p(n) et q(n) est bornée en temps p(n) + q(p(n)).

Dernier blocage : onstruction.f`
  • `Turing.PointedMap.f`
  • `ValuedCSP.Term.f`
  • `AlgebraicGeometry.Scheme.AffineCover.f`
  • `CategoryTheory.Center.Hom.f`
  • `CategoryTheory.Dial.Hom.f`
  • `CategoryTheory.DifferentialObject.Hom.f`
  • `CategoryTheory.Functor.EffectivePresentation.f`
  • `CategoryTheory.Functor.PreOneHypercoverDenseData.f`
  • `CategoryTheory.MorphismProperty.LeftFraction.f`
  • `CategoryThe

Fichier : `verification_lean/E013.lean`

### E014 · chapitre 7 · Propriété (de préservation)
Statut annoncé par le livre : — · essais : 3

> Si $B \leq_p A$ et si $A \in \text{P}$, alors $B \in \text{P}$. En effet, pour décider $w \in B$, on calcule $f(w)$ en temps polynomial, puis on décide $f(w) \in A$ en temps polynomial. Par contraposée, si $B \notin \text{P}$ (sous l'hypothèse $\text{P} \neq \text{NP}$), alors $A \notin \text{P}$

Hypothèses ajoutées : Aucune hypothèse ajoutée. Le modèle abstrait (Word, sz, IsPoly, PolyFunc, PolyDecider) capture fidèlement les notions du livre sans ajouter de contenu mathématique non présent dans l'énoncé.

Dernier blocage : ction expected at
  PolyFunc
but this term has type
  ?m.1

Note: Expected a function because this term is being applied to the argument
  Word

Hint: The identifier `PolyFunc` is unknown, and Lean's `autoImplicit` option causes an unknown identifier to be treated as an implicitly bound variable with an unknown type. However, the unknown type cannot be a function, and a function is what Lean expec

Fichier : `verification_lean/E014.lean`

## Hors champ (15)

### E001 · chapitre 3 · Propriété (fondamentale (point fixe)
Statut annoncé par le livre : — · essais : 0

> Pour tout terme $F$ du lambda-calcul non typé :

Dernier blocage : Écarté au tri préalable : L'énoncé est incomplet car il ne précise aucune propriété du terme F du lambda-calcul non typé.

### E003 · chapitre 3 · Théorème (de terminaison forte (normalisation forte)
Statut annoncé par le livre : — · essais : 0

> Tout terme $t$ typable dans $\lambda{\to}$ est fortement normalisable : il n'existe aucune suite infinie de $\beta$-réductions partant de $t$

Dernier blocage : Écarté au tri préalable : La normalisation forte de λ→ est un métathéorème substantiel nécessitant une preuve de candidats de réductibilité, au-delà d'un simple calcul local.

### E005 · chapitre 5 · Théorème (5.1 (Équivalence des modèles)
Statut annoncé par le livre : PROUVÉ · essais : 0

> Pour toute machine non déterministe $N$ fonctionnant en temps $t(n)$, il existe une machine déterministe $D$ qui simule $N$ en temps $O(c^{t(n)})$ pour une constante $c > 1$. Pour toute machine à $k$ rubans fonctionnant en temps $t(n)$, il existe une machine à 1 ruban qui la simule en temps $O(t(n)^2)$

Dernier blocage : Écarté au tri préalable : La simulation de machines non déterministes et multi-rubans exige de formaliser les machines de Turing et les classes de temps.

### E006 · chapitre 5 · Théorème (5.2 (Inclusions fondamentales)
Statut annoncé par le livre : PROUVÉ · essais : 0

> $$\mathrm{P} \subseteq \mathrm{NP} \subseteq \mathrm{PSPACE} \subseteq \mathrm{EXP}$$

Dernier blocage : Écarté au tri préalable : Les inclusions P⊆NP⊆PSPACE⊆EXP nécessitent de définir les classes de complexité et les modèles de machines associés.

### E007 · chapitre 5 · Théorème (5.3 (Hiérarchie en temps)
Statut annoncé par le livre : — · essais : 0

> Si $f(n)$ et $g(n)$ sont des fonctions telles que $f(n) \log f(n) = o(g(n))$, alors :

Dernier blocage : Écarté au tri préalable : L'énoncé est tronqué après « alors : » et ne permet pas de savoir quelle conclusion formaliser.

### E008 · chapitre 5 · Théorème (5.4 (Simulation multi-rubans par un ruban)
Statut annoncé par le livre : PROUVÉ · essais : 0

> Soit $M$ une machine de Turing à $k$ rubans qui fonctionne en temps $t(n)$. Il existe une machine de Turing à 1 ruban $M'$ qui simule $M$ en temps $O(t(n)^2)$

Dernier blocage : Écarté au tri préalable : La simulation d'une machine à k rubans par une machine à 1 ruban demande toute la théorie des machines de Turing et de leur temps.

### E009 · chapitre 5 · Corollaire (5.1)
Statut annoncé par le livre : PROUVÉ · essais : 0

> Les classes P, NP, PSPACE, EXP sont invariantes par changement de modèle (1 ruban, multi-rubans, déterministe, non déterministe pour les classes deterministes)

Dernier blocage : Écarté au tri préalable : L'invariance des classes par changement de modèle repose sur une théorie globale des modèles de calcul et des simulations.

### E010 · chapitre 5 · Théorème (5.5 (Borne inférieure pour $\{ww\}$)
Statut annoncé par le livre : PROUVÉ · essais : 0

> Toute machine de Turing à 1 ruban qui reconnaît $\{ww : w \in \{0,1\}^*\}$ nécessite $\Omega(n^2)$ étapes dans le pire cas

Dernier blocage : Écarté au tri préalable : La borne inférieure Ω(n²) pour {ww} sur une machine à 1 ruban nécessite la théorie des machines et un argument de croisement de frontières.

### E011 · chapitre 5 · Théorème (5.6 (Coût de la simulation universelle)
Statut annoncé par le livre : — · essais : 0

> Soit $M$ une machine à $k$ rubans qui calcule en temps $t(n)$. La machine universelle $\mathcal{U}$ à un nombre fixe de rubans simule $M$ sur une entrée de longueur $n$ en temps :

Dernier blocage : Écarté au tri préalable : L'énoncé est incomplet car la borne de temps manque, et il concerne la machine universelle et sa simulation.

### E012 · chapitre 7 · Théorème (7.1)
Statut annoncé par le livre : PROUVÉ · essais : 0

> (Cook 1971). ** *Le problème SAT est NP-complet. Autrement dit :

Dernier blocage : Écarté au tri préalable : Le théorème de Cook est un résultat majeur de NP-complétude, hors d'une formalisation locale de moins de cent lignes.

### E015 · chapitre 8 · Théorème (8.1 (Pippenger et Fischer, 1979)
Statut annoncé par le livre : — · essais : 0

> Toute machine de Turing déterministe à un ruban fonctionnant en temps $t$ peut être simulée par une machine de Turing **oblivious** (à mouvements de tête indépendants de l'entrée) en temps $O(t \log t)$, et par conséquent par un circuit booléen de taille $O(t \log t)$

Dernier blocage : Écarté au tri préalable : La simulation oblivious en O(t log t) et la conversion en circuits exigent une théorie des machines de Turing et des circuits booléens.

### E016 · chapitre 12 · Lemme (L-01)
Statut annoncé par le livre : — · essais : 0

> Soit $F$ une formule CNF sur $n$ variables dont le graphe primal $G_F$ admet une décomposition arborescente $(T, \mathcal{X})$ de largeur $w$. On peut décider la satisfaisabilité de $F$ en temps :

Dernier blocage : Écarté au tri préalable : L'énoncé est incomplet (borne de temps manquante) et sa formalisation exigerait de reconstruire CNF, SAT, décompositions arborescentes et leur programmation dynamique, hors d'une centaine de lignes.

### E017 · chapitre 12 · Lemme (L-02)
Statut annoncé par le livre : — · essais : 0

> Soit $F$ une formule CNF sur $n$ variables dont le graphe primal admet une décomposition en chemin de largeur $p = \mathrm{pw}(G_F)$. Alors SAT est décidable en temps :

Dernier blocage : Écarté au tri préalable : La borne de temps est absente et il faudrait développer toute la théorie des décompositions en chemin et l'algorithme SAT associé, trop lourd pour un cadre local.

### E018 · chapitre 12 · Théorème (de complexit�� de la décomposition)
Statut annoncé par le livre : — · essais : 0

> Le problème de décision « Étant donné un graphe $G$ et un entier $k$, a-t-on $\mathrm{tw}(G) \leq k$ ? » est NP-complet

Dernier blocage : Écarté au tri préalable : La NP-complétude de la largeur arborescente requiert de formaliser la calculabilité et la théorie générale de la complexité (NP, réductions), ce qui dépasse largement une preuve locale courte.

### E019 · chapitre 13 · Théorème (équivalence sur entrées binaires)
Statut annoncé par le livre : — · essais : 0

> Toute fonction $f : \{0,1\}^n \to \{0,1\}$ calculée par un réseau à seuil de profondeur $d$ et de largeur $W$ peut être calculée par un réseau ReLU de profondeur $d+1$ et de largeur $O(W)$, et réciproquement, sous réserve de borner les poids

Dernier blocage : Écarté au tri préalable : L'énoncé est qualitatif (« sous réserve de borner les poids ») et porte sur la théorie des réseaux de neurones (seuil/ReLU, profondeur, largeur), nécessitant une reconstruction théorique substantielle.

## Prouvé par Lean (1)

### E004 · chapitre 3 · Corollaire (: impossibilité de typer $Y$)
Statut annoncé par le livre : — · essais : 3

> Le combinateur $Y$ n'est pas typable dans $\lambda{\to}$

Hypothèses ajoutées : Aucune hypothèse ajoutée. Le formalisme utilise les définitions standard du lambda-calcul simplement typé avec indices de de Bruijn.

Fichier : `verification_lean/E004.lean`

