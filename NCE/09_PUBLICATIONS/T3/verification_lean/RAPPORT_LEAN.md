# Vérification formelle (Lean 4) — Circuits, Contraintes et SAT

Moteur : Lean 4.36 + Mathlib · formalisation : qwen-3.7-max-thinking · contrôle de fidélité : deepseek-v4.1-flash.
Une preuve n'est comptée que si Lean la compile sans `sorry`, `admit` ni `axiom`, et si un second modèle juge l'énoncé Lean fidèle au livre.

| Résultat | Nombre |
|---|---|
| hors champ | 10 |
| non prouvé | 5 |
| prouvé par Lean | 1 |

## Non prouvé (5)

### E001 · chapitre 3 · Théorème (de la borne inférieure pour la parité)
Statut annoncé par le livre : PROUVÉ · essais : 3

> Toute CNF représentant exactement la fonction parité sur $n$ variables contient au moins $2^{n-1}$ clauses. Symétriquement, toute DNF représentant la parité contient au moins $2^{n-1}$ termes

Hypothèses ajoutées : Aucune hypothèse ajoutée. On suppose n > 0 (nécessaire car la parité sur 0 variables est triviale).

Dernier blocage : d_eq_of_equiv`
Fichier.lean:255:4: error: No goals to be solved
Fichier.lean:281:56: error: unsolved goals
n : ℕ
hn : 0 < n
i0 : Fin n := ⟨0, hn⟩
h_bij : Fintype.card { a // parity a } = Fintype.card { a // ¬parity a }
h_card_true : #{a | parity a} = Fintype.card { a // parity a }
h_card_false : #{a | ¬parity a} = Fintype.card { a // ¬parity a }
s : Finset (Assignment n) := {a | parity a}
t : Fins

Fichier : `verification_lean/E001.lean`

### E005 · chapitre 8 · Théorème (de reconstruction pour Tseitin)
Statut annoncé par le livre : PROUVÉ · essais : 3

> Soit $C$ un circuit booléen sur les variables d'entrée $X$, et $\Phi$ sa CNF de Tseitin sur $X \cup Y$. Si $\mathcal{M}$ est un modèle de $\Phi$, la restriction $\mathcal{M}_{|X}$ est un modèle de $C$

Hypothèses ajoutées : Aucune hypothèse ajoutée. La modélisation suit fidèlement la construction de Tseitin standard.

Dernier blocage : ar = M x
Fichier.lean:198:8: warning: declaration uses `sorry`
Fichier.lean:202:3: warning: Variable name `h_vars` is not explicitly referenced.

Hint: The binding can be removed (if unused) or named `_` (if used implicitly). Alternatively, prefix the name with `_` to silence this warning:
  [apply] _h_vars

Note: This linter can be disabled with `set_option linter.unusedVariables false`
Fichier.l

Fichier : `verification_lean/E005.lean`

### E006 · chapitre 8 · Théorème (de reconstruction pour le découpage 3-SAT)
Statut annoncé par le livre : PROUVÉ · essais : 3

> Lorsqu'une clause longue $(l_1 \vee l_2 \vee \dots \vee l_k)$ est découpée en une cascade de clauses de taille 3 via des variables auxiliaires $z_1, \dots, z_{k-3}$, la reconstruction est également triviale. Les variables $z_i$ sont des artefacts de la traduction. Le modèle source s'obtient en projetant le modèle cible sur les variables originales, en temps $O(n)$

Hypothèses ajoutées : Aucune hypothèse ajoutée, on modélise directement la sémantique de la cascade Tseitin 3-SAT.

Dernier blocage : Fichier.lean:48:28: error(lean.unknownIdentifier): Unknown identifier `ls`
Fichier.lean:82:28: error(lean.unknownIdentifier): Unknown identifier `ls`
Fichier.lean:146:12: error: Invalid alternative name `inl`: Expected `head` or `tail`
Fichier.lean:147:12: error: Invalid alternative name `inr`: Expected `head` or `tail`
Fichier.lean:145:12: error: Alternative `head` has not been provided
Fichier.l

Fichier : `verification_lean/E006.lean`

### E008 · chapitre 9 · Théorème (2 (Complétude en réfutation)
Statut annoncé par le livre : PROUVÉ · essais : 3

> Si une formule CNF $F$ est insatisfiable, il existe une réfutation par résolution de $F$

Hypothèses ajoutées : Aucune hypothèse ajoutée. On formalise fidèlement l'énoncé : pour toute formule CNF (représentée comme un Finset de clauses, chaque clause étant un Finset de littéraux), si elle est insatisfiable, alors il existe une dérivation par résolution de la clause vide à partir de F.

Dernier blocage : Fichier.lean:150:78: error: Application type mismatch: The argument
  hpos
has type
  0 < #(Formula.vars F)
but is expected to have type
  (#(Formula.vars F)).sub 0 ≠ 0
in the application
  Nat.pred_lt hpos
Fichier.lean:214:49: error(lean.unknownIdentifier): Unknown identifier `x`
Fichier.lean:232:49: error(lean.unknownIdentifier): Unknown identifier `x`
Fichier.lean:273:29: error: Application typ

Fichier : `verification_lean/E008.lean`

### E012 · chapitre 13 · Lemme (d'incidence)
Statut annoncé par le livre : PROUVÉ · essais : 3

> Pour toute formule CNF, la largeur arborescente de son graphe d'incidence est au plus égale à la largeur arborescente de son graphe primal, plus un

Dernier blocage : réponse illisible : qwen-3.7-max-thinking : pas de réponse

## Hors champ (10)

### E002 · chapitre 5 · Théorème (de fidélité)
Statut annoncé par le livre : PROUVÉ · essais : 0

> Soit $C$ un circuit booléen et $\Phi_T(C)$ sa CNF de Tseitin. Les modèles de $\Phi_T(C)$ sont exactement les extensions uniques des évaluations des entrées qui satisfont la sortie de $C$. En conséquence, $\Phi_T(C)$ est équisatisfiable avec $C$, et le nombre de modèles de $\Phi_T(C)$ est exactement égal au nombre d'assignations d'entrées satisfaisant $C$

Dernier blocage : Écarté au tri préalable : Met en jeu la sémantique complète des circuits et l'encodage de Tseitin (bijection, modèles, équisatisfiabilité), ce qui dépasse un calcul local en moins de 100 lignes.

### E003 · chapitre 5 · Théorème (de comptabilité)
Statut annoncé par le livre : PROUVÉ · essais : 0

> Pour un circuit $C$ comportant $n$ entrées et $m$ portes, dont le degré d'entrée maximum (fan-in) est $k$, la CNF de Tseitin $\Phi_T(C)$ possède les caractéristiques suivantes :

Dernier blocage : Écarté au tri préalable : Énoncé incomplet, interrompu après « caractéristiques suivantes : », et demandant une analyse de taille de la CNF de Tseitin.

### E004 · chapitre 7 · Lemme (de parcimonie (CONNU, idée de preuve ; Biere, Heule, van Maaren et Walsh 2009)
Statut annoncé par le livre : — · essais : 0

> Une question naturelle se pose : ETH est formulée en termes de nombre de variables $n$. Qu'en est-il du nombre de clauses $m$ ? Une instance de 3-SAT peut être très dense ($m \gg n$). Le lemme de parcimonie (Sparsification Lemma) permet de faire le lien

Dernier blocage : Écarté au tri préalable : Lemme de parcimonie et lien avec ETH : résultat profond de complexité paramétrée, non formalisable localement en moins de 100 lignes.

### E009 · chapitre 9 · Théorème (3 (Équivalence DPLL et résolution en arbre)
Statut annoncé par le livre : PROUVÉ · essais : 0

> Tout arbre de recherche DPLL sans apprentissage sur une instance insatisfiable de taille $S$ (nombre de nœuds) se lit comme une réfutation en arbre de taille au plus $S$. Réciproquement, toute réfutation en arbre de taille $S$ peut être exécutée par un moteur DPLL en au plus $S$ nœuds

Dernier blocage : Écarté au tri préalable : Équivalence entre arbres DPLL et réfutations arborescentes : nécessite de modéliser le moteur DPLL et la simulation de taille, au-delà d'un simple lemme combinatoire.

### E010 · chapitre 9 · Théorème (4 (Simulation de la résolution générale par CDCL) — STATUT : CONNU)
Statut annoncé par le livre : ÉTABLI · essais : 0

> Un solveur CDCL équipé d'un schéma de redémarrages approprié et d'un apprentissage de clauses guidé par l'analyse de conflit peut simuler toute réfutation par résolution générale (en DAG) avec au plus un surcoût polynomial en taille

Dernier blocage : Écarté au tri préalable : Simulation polynômiale CDCL/résolution générale : théorème algorithmique profond nécessitant toute la théorie CDCL et une analyse de complexité.

### E011 · chapitre 9 · Théorème (5 (Relation largeur-taille pour les bornes inférieures) — STATUT : CONNU)
Statut annoncé par le livre : — · essais : 0

> Pour toute formule CNF $F$ de taille $m$ et de largeur initiale $k$, si la largeur minimale de toute réfutation par résolution de $F$ est $w$, alors la taille de toute réfutation en arbre est au moins $2^{\Omega(w - k)}$, et la taille de toute réfutation en DAG est au moins $2^{\Omega((w - k)^2 / n)}$, où $n$ est le nombre de variables

Dernier blocage : Écarté au tri préalable : Bornes exponentielles largeur-taille en résolution : résultat de complexité de preuve, hors d'un développement local court.

### E013 · chapitre 13 · Théorème (de décision par sacs)
Statut annoncé par le livre : PROUVÉ · essais : 0

> Le problème SAT sur une formule CNF de $n$ variables et $m$ clauses, dont le graphe primal est de largeur arborescente $w$, peut être résolu en temps $O(2^{w+1}(n+m))$

Dernier blocage : Écarté au tri préalable : Algorithme de SAT paramétré par la largeur arborescente et borne de temps O(2^{w+1}(n+m)) : demande un modèle d'algorithmes et une analyse de complexité.

### E014 · chapitre 13 · Lemme (L-01)
Statut annoncé par le livre : PROUVÉ · essais : 0

> Soit $C$ un circuit booléen dont le degré d'entrée (le fan-in maximal des portes) est au plus $k$, et dont la largeur arborescente du graphe non orienté sous-jacent (les nœuds sont les entrées et les portes, les arêtes sont les fils) est $w$. La CNF de Tseitin associée admet un graphe primal de largeur arborescente au plus $(k+1)(w+1)-1$

Dernier blocage : Écarté au tri préalable : Borne sur la largeur arborescente du graphe primal de Tseitin : combine circuits, encodage de Tseitin et décompositions en arbre, avec une construction non triviale.

### E015 · chapitre 13 · Corollaire (d'encadrement)
Statut annoncé par le livre : PROUVÉ · essais : 0

> La largeur arborescente du graphe primal de la CNF de Tseitin est encadrée par :

Dernier blocage : Écarté au tri préalable : Énoncé incomplet, interrompu après « encadrée par : », et ne contenant pas les bornes à prouver.

### E016 · chapitre 15 · Propriété (à vérifier ($P$)
Statut annoncé par le livre : — · essais : 0

> : « Si le bouton de l'étage 2 est pressé, l'ascenseur finit par atteindre l'étage 2 »

Dernier blocage : Écarté au tri préalable : énoncé trop vague car le modèle et l'algorithme de contrôle de l'ascenseur ne sont pas spécifiés, et cela relève de la théorie des systèmes réactifs.

## Prouvé par Lean (1)

### E007 · chapitre 9 · Théorème (1 (Correction de la résolution)
Statut annoncé par le livre : PROUVÉ · essais : 3

> Si $F \models C_1$ et $F \models C_2$, alors $F \models C$, où $C$ est la résolvante de $C_1$ et $C_2$

Hypothèses ajoutées : Conditions de pivot standards de la règle de résolution (pos x ∈ C₁, neg x ∈ C₂), nécessaires pour que « C est la résolvante de C₁ et C₂ » ait un sens ; elles ne rendent pas la conclusion immédiate (la preuve reste le deux cas). Aucune autre hypothèse.

Fichier : `verification_lean/E007.lean`

