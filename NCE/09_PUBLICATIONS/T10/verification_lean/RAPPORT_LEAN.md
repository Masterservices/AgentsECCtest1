# Vérification formelle (Lean 4) — Les Invariants du Calcul

Moteur : Lean 4.36 + Mathlib · formalisation : qwen-3.7-max-thinking · contrôle de fidélité : deepseek-v4.1-flash.
Une preuve n'est comptée que si Lean la compile sans `sorry`, `admit` ni `axiom`, et si un second modèle juge l'énoncé Lean fidèle au livre.

| Résultat | Nombre |
|---|---|
| hors champ | 7 |
| non prouvé | 1 |

## Non prouvé (1)

### E005 · chapitre 7 · Lemme (d'intervalle)
Statut annoncé par le livre : PROUVÉ · essais : 3

> Si $H$ est un sous-graphe connexe de $G$, les sacs rencontrant $H$ forment un intervalle. *Preuve.* Soient $p<q<r$ avec $x\in B_p\cap H$, $y\in B_r\cap H$. Un chemin $x=z_0,\dots,z_\ell=y$ dans $H$ a chaque arête c par un sac ; les intervalles $I_{z_k}$ et $I_{z_{k+1}}$ se rencontrent, donc leur union est un intervalle contenant $p$ et $r$, donc $q$. Un $z_k$ est dans $B_q$. $\square$

Dernier blocage : Fichier.lean:42:44: error: Application type mismatch: The argument
  w
has type
  ∀ (a b c : Fin k), a ≤ b → b ≤ c → x ∈ PD.B a → b✝ ∈ PD.B c → ∃ v ∈ V_H, v ∈ PD.B b
of sort `Prop` but is expected to have type
  V
of sort `Type` in the application
  PD.covers_edges w
Fichier.lean:44:30: error: Function expected at
  ih
but this term has type
  Relation.ReflTransGen (EdgeIn E V_H) x b✝

Note: Expec

Fichier : `verification_lean/E005.lean`

## Hors champ (7)

### E001 · chapitre 2 · Théorème (2.1 (Équivalence Church-Turing)
Statut annoncé par le livre : PARTIELLE · essais : 0

> Une fonction $f:\mathbb{N}^k\rightharpoonup\mathbb{N}$ est récursive générale si et seulement si elle est lambda-définissable si et seulement si elle est calculable par une machine de Turing

Dernier blocage : Écarté au tri préalable : Il faut reconstruire les trois modèles de calcul et prouver leurs équivalences, ce qui dépasse largement une formalisation locale.

### E002 · chapitre 2 · Théorème (2.2 (Indécidabilité de HALT)
Statut annoncé par le livre : PROUVÉ · essais : 0

> HALT n'est pas décidable  (Turing 1936).

Dernier blocage : Écarté au tri préalable : La non-décidabilité de HALT exige la théorie générale des machines de Turing et un argument diagonal.

### E003 · chapitre 2 · Théorème (2.3 (Siegelmann et Sontag 1995)
Statut annoncé par le livre : PROUVÉ · essais : 0

> Un réseau récurrent à poids réels (non bornés) avec activation sigmoïde est Turing-complet : il peut simuler toute machine de Turing

Dernier blocage : Écarté au tri préalable : La complétude de Turing des RNN demande la sémantique des réseaux, la calculabilité et une simulation de machines.

### E004 · chapitre 6 · Théorème (L-01)
Statut annoncé par le livre : PROUVÉ · essais : 0

> Soit $C$ un circuit sur $\{\wedge,\vee,\neg\}$ muni d'une stratification à $k\ge 1$ niveaux de portes, avec $w=\mathrm{tw}(G_C)$. Alors $\mathrm{tw}(I(F_C))\le (k+1)(w+1)-1$

Dernier blocage : Écarté au tri préalable : La borne fait intervenir circuits stratifiés, formules, graphes d'incidence et treewidth, avec des notations non définies localement.

### E006 · chapitre 7 · Théorème (L-02)
Statut annoncé par le livre : PROUVÉ · essais : 0

> Pour toute machine de Turing déterministe à $s$ états et tout $T\ge 1$, le tableau de contrôle à ruban partagé vérifie

Dernier blocage : Écarté au tri préalable : L'énoncé est incomplet et relève de la théorie des machines de Turing et des tableaux de calcul.

### E007 · chapitre 8 · Corollaire (, version non uniforme)
Statut annoncé par le livre : PROUVÉ · essais : 0

> $\mathrm{TC}^0\subseteq\mathrm{NC}^1$ : une porte $\mathrm{MAJ}_m$ a $W=m$, donc se compile en profondeur $O(\log m)$ et taille $O(m)$ ; un circuit de profondeur constante $d$ et de taille polynomiale devient un circuit de profondeur $O(d\log n)=O(\log n)$, de fan-in $\le3$, convertible en base booléenne à facteur constant. La construction étant locale et explicite, elle est calculable en espace logarithmique, ce qui préserve l'uniformité. La stricteté de l'inclusion reste

Dernier blocage : Écarté au tri préalable : L'inclusion TC⁰ ⊆ NC¹ et l'uniformité exigent de reconstruire les classes de complexité et les circuits uniformes.

### E008 · chapitre 10 · Théorème (L-03)
Statut annoncé par le livre : — · essais : 3

> Toute porte à seuil $T(x_1,\dots,x_k)$ à poids entiers et seuil entier peut être simulée exactement, sur toute entrée booléenne, par un réseau de neurones à activation de Heaviside dont tous les poids appartiennent à $\{-2,-1,0,1,2\}$ et dont la taille est $O(k \log W)$, où $W = \max_i |w_i|$

Hypothèses ajoutées : Aucune hypothèse ajoutée. Formalisation fidèle de l'énoncé du livre.

Dernier blocage : La preuve de l'étape 3 (addition en colonne par propagation de retenue avec des neurones de Heaviside et des poids bornés) nécessite de formaliser un additionneur binaire complet et de prouver sa correction. Cela revient à reconstruire une théorie des circuits arithmétiques booléens et une sémantique de réseaux de neurones, ce qui est trop vaste pour être réalisé sans axiomes dans un seul fichier.

Fichier : `verification_lean/E008.lean`

