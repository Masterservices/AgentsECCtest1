# Vérification formelle (Lean 4) — Du Lambda-calcul aux Machines de Turing

Moteur : Lean 4.36 + Mathlib · formalisation : qwen-3.7-max-thinking · contrôle de fidélité : deepseek-v4.1-flash.
Une preuve n'est comptée que si Lean la compile sans `sorry`, `admit` ni `axiom`, et si un second modèle juge l'énoncé Lean fidèle au livre.

| Résultat | Nombre |
|---|---|
| non prouvé | 8 |
| hors champ | 4 |
| prouvé par Lean | 3 |

## Non prouvé (8)

### E001 · chapitre 1 · Lemme (1.15 (neutralité du renommage)
Statut annoncé par le livre : PROUVÉ · essais : 3

> Soient $M$ un terme, $y$ une variable et $z$ une variable n'apparaissant nulle part dans $M$. Alors $M[y := z]$ a exactement le même arbre syntaxique que $M$, à l'étiquette des feuilles près. En particulier $|M[y:=z]| = |M|$, $\mathrm{prof}(M[y:=z]) = \mathrm{prof}(M)$, $\mathrm{larg}(M[y:=z]) = \mathrm{larg}(M)$, $\mathrm{lia}(M[y:=z]) = \mathrm{lia}(M)$, et le nombre d'occurrences libres de toute variable $x \notin \{y,z\}$ est inchangé

Hypothèses ajoutées : aucune

Dernier blocage : Fichier.lean:61:47: warning: `if_pos` has been deprecated: Use `ite_eq_left` instead

Hint: Replace the deprecated name:
  i̵f̵_̵p̵o̵s̵i̲t̲e̲_̲e̲q̲_̲l̲e̲f̲t̲
Fichier.lean:67:10: warning: `if_neg` has been deprecated: Use `ite_eq_right` instead

Hint: Replace the deprecated name:
  i̵f̵_̵n̵e̵g̵i̲t̲e̲_̲e̲q̲_̲r̲i̲g̲h̲t̲
Fichier.lean:67:31: warning: `if_neg` has been deprecated: Use `ite_eq_right` ins

Fichier : `verification_lean/E001.lean`

### E002 · chapitre 1 · Lemme (1.16 (comptage exact de la taille)
Statut annoncé par le livre : PROUVÉ · essais : 3

> Soient $M, N$ des termes, $x$ une variable, et $k$ le nombre d'occurrences *libres* de $x$ dans $M$. Alors

Hypothèses ajoutées : Convention de Barendregt : on suppose que les variables liées dans M (différentes de x) n'appartiennent pas à FV(N), ce qui évite l'alpha-conversion explicite dans la définition de subst.

Dernier blocage : Fichier.lean:43:31: error: No goals to be solved
Fichier.lean:53:6: error: omega could not prove the goal:
a possible counterexample may satisfy the constraints
  c ≥ 0
  b ≥ 0
  b - c ≥ 0
  a ≥ 1
where
 a := ↑(size N)
 b := ↑(if True then 1 else 0) * ↑(size N - 1)
 c := ↑(size (if True then N else Term.var y))
Fichier.lean:55:6: error: omega could not prove the goal:
a possible counterexample may

Fichier : `verification_lean/E002.lean`

### E003 · chapitre 1 · Corollaire (1.17 (variation de taille par pas)
Statut annoncé par le livre : PROUVÉ · essais : 3

> Si $T = (\lambda x.\, M)\, N \to_\beta M[x:=N] = T'$, alors

Hypothèses ajoutées : Aucune. Substitution naïve (sans α-conversion), ce qui est exactement le cadre du lemme 1.16 auquel le corollaire se réfère. Les variables sont des String pour éviter toute dépendance à un contexte de typage.

Dernier blocage : Fichier.lean:34:6: error: No goals to be solved
Fichier.lean:33:37: warning: This simp argument is unused:
  Nat.cast_add

Hint: Omit it from the simp argument list.
  [apply] simp [h, subst, size, freeOcc, Nat.cast_one]

Note: This linter can be disabled with `set_option linter.unusedSimpArgs false`
Fichier.lean:35:37: warning: This simp argument is unused:
  Nat.cast_add

Hint: Omit it from the 

Fichier : `verification_lean/E003.lean`

### E004 · chapitre 1 · Proposition (1.18 (un pas peut mettre la taille au carré)
Statut annoncé par le livre : PROUVÉ · essais : 3

> Notons $x^{n}$ l'application associée à gauche de $n$ copies de $x$, de taille $2n-1$. Posons $T_n = (\lambda x.\, x^{n})\,(\lambda y.\, y^{n})$. Alors $|T_n| = 4n+1$, $|T'_n| = 2n^2 + n - 1$, et pour tout $n \geq 2$,

Hypothèses ajoutées : On utilise des indices de De Bruijn au lieu de variables nommées ; la substitution est la substitution standard sans capture. Le constructeur d'abstraction est nommé `lam` pour éviter un conflit avec `abs` de Mathlib (valeur absolue).

Dernier blocage : n:18:4: error: fail to show termination for
  Term.subst
with errors
failed to infer structural recursion:
Cannot use parameter N:
  failed to eliminate recursive application
    M₁.subst N
Cannot use parameter #2:
  failed to eliminate recursive application
    M₁.subst N


Could not find a decreasing measure.
The basic measures relate at each recursive call as follows:
(<, ≤, =: relation proved,

Fichier : `verification_lean/E004.lean`

### E005 · chapitre 1 · Corollaire (1.19 (fragment linéaire : la taille borne le temps)
Statut annoncé par le livre : PROUVÉ · essais : 3

> Disons qu'un terme est *linéaire* si chaque $\lambda$ lie exactement une occurrence libre de sa variable dans son corps. Tout terme linéaire $T$ est fortement normalisant, et toute séquence de réduction issue de $T$ a longueur au plus $\lfloor (|T|-1)/3 \rfloor$

Hypothèses ajoutées : Aucune. Toutes les définitions (Term, size, subst, freeOcc, linear, Step, SN) sont construites explicitement en indices de de Bruijn.

Dernier blocage : réponse illisible : Expecting value: line 1 column 1 (char 0)

Fichier : `verification_lean/E005.lean`

### E006 · chapitre 1 · Lemme (1.20 (profondeur)
Statut annoncé par le livre : PROUVÉ · essais : 3

> $\mathrm{prof}(M[x:=N]) \leq \mathrm{prof}(M) + \mathrm{prof}(N) - 1$

Hypothèses ajoutées : On suppose que les variables liées de M n'apparaissent pas libres dans N (convention de Barendregt), ce qui correspond à l'hypothèse du livre 'à α-équivalence près les variables liées fraîches pour N'.

Dernier blocage : Fichier.lean:54:27: error: unknown tactic
Fichier.lean:54:21: error(lean.inductionWithNoAlts): Invalid syntax for case analysis tactic: The `with` keyword must be followed by a tactic or by an alternative (e.g. `| zero =>`), but here it is followed by the identifier `h`.
Fichier.lean:67:6: error: No goals to be solved


Fichier : `verification_lean/E006.lean`

### E008 · chapitre 1 · Lemme (1.22 (largeur)
Statut annoncé par le livre : PROUVÉ · essais : 3

> $\mathrm{larg}(M[x:=N]) \leq \mathrm{larg}(M) + k\,\mathrm{larg}(N)$

Hypothèses ajoutées : Aucune hypothèse ajoutée. `k` est identifié au nombre d'occurrences libres de x dans M (freeOcc), ce qui correspond à la définition du livre pour le nombre de copies greffées. `larg` est marqué `noncomputable` (instance `Sup` sur `Nat`), ce qui n'ajoute aucune hypothèse mathématique.

Dernier blocage : Fichier.lean:52:8: error: typeclass instance problem is stuck
  CompleteLattice ?m.11

Note: Lean will not try to resolve this typeclass instance problem because the type argument to `CompleteLattice` is a metavariable. This argument must be fully determined before Lean will try to resolve the typeclass.

Hint: Adding type annotations and supplying implicit arguments to functions can give Lean mor

Fichier : `verification_lean/E008.lean`

### E013 · chapitre 11 · Lemme (effacement)
Statut annoncé par le livre : PROUVÉ · essais : 3

> $(\lambda x.\, z)\,N \to_\beta z$ détruit $|N|$ nœuds en un pas. *Preuve.* $x$ n'a aucune occurrence. $\square$ ici.)

Hypothèses ajoutées : Aucune hypothèse ajoutée. On modélise fidèlement le lambda-calcul avec substitution de Bruijn, la réduction β faible, et on formalise la construction du livre.

Dernier blocage : Fichier.lean:52:8: warning: This simp argument is unused:
  Nat.beq_refl

Hint: Omit it from the simp argument list.
  [apply] simp

Note: This linter can be disabled with `set_option linter.unusedSimpArgs false`
Fichier.lean:76:4: error: Tactic `split_ifs` failed: no if-then-else conditions to split

case var
k c : ℕ
h : (var k).isClosed c
hk : k < c
⊢ k < c
Fichier.lean:111:12: error: Type misma

Fichier : `verification_lean/E013.lean`

## Hors champ (4)

### E010 · chapitre 4 · Théorème (Turing 1937) :)
Statut annoncé par le livre : PROUVÉ · essais : 0

> Une fonction sur les entiers naturels est Turing-calculable si et seulement si elle est lambda-définissable

Dernier blocage : Écarté au tri préalable : Équivalence entre calculabilité Turing et lambda-définissabilité, nécessite toute la théorie des machines et du lambda-calcul.

### E011 · chapitre 10 · Théorème (de correction et complétude de la machine de Krivine)
Statut annoncé par le livre : PROUVÉ · essais : 0

> Un lambda-terme $t$ possède une forme normale de tête si et seulement si l'exécution de la machine de Krivine sur la configuration initiale $\langle t, [], [] \rangle$ termine. De plus, l'état final de la machine encode exactement cette forme normale de tête

Dernier blocage : Écarté au tri préalable : Correction et complétude de la machine de Krivine vis-à-vis des formes normales de tête, preuve sémantique substantielle.

### E014 · chapitre 11 · Théorème (normalisation de LO)
Statut annoncé par le livre : — · essais : 0

> Si $t$ admet une forme normale, la stratégie LO l'atteint. (CONNU ; Barendregt 1984. Idée de preuve, et non preuve : la standardisation montre que toute dérivation finie peut être réordonnée en une dérivation « de gauche à droite » sans augmenter le nombre de pas ; une stratégie qui réduit toujours le redex externe le plus à gauche ne peut donc pas s'engager dans une divergence évitable.)

Dernier blocage : Écarté au tri préalable : Théorème de standardisation garantissant la normalisation de la stratégie LO, preuve métathéorique lourde.

### E015 · chapitre 11 · Corollaire (le λ-calcul est raisonnable pour les problèmes de décision)
Statut annoncé par le livre : — · essais : 0

> Notons $\mathrm{P}_\lambda$ l'ensemble des langages décidés par une famille de termes $\{t_w\}$, constructible en temps polynomial, dont la réduction LO aboutit en un nombre polynomial de pas à un codage booléen de la réponse. Alors $\mathrm{P}_\lambda = \mathrm{P}$

Dernier blocage : Écarté au tri préalable : Égalité P_lambda = P, résultat de complexité nécessitant une théorie entière de la calculabilité et des ressources.

## Prouvé par Lean (3)

### E007 · chapitre 1 · Lemme (1.21 (liaisons)
Statut annoncé par le livre : PROUVÉ · essais : 2

> $\mathrm{lia}(M[x:=N]) = \mathrm{lia}(M) + k\,\mathrm{lia}(N)$

Hypothèses ajoutées : Aucune. On modélise fidèlement le lambda-calcul avec des variables nommées (String) et la substitution usuelle (sans capture, car le cas y=x bloque la descente sous λy).

Fichier : `verification_lean/E007.lean`

### E009 · chapitre 1 · Lemme (1.24)
Statut annoncé par le livre : PROUVÉ · essais : 2

> $\mathrm{sd}(M[x:=N]) \leq \mathrm{sd}(M) + \mathrm{sd}(N)$

Écart relevé : Aucun écart substantiel : la représentation locally nameless est standard et rend l'α-équivalence égale à l'égalité syntaxique ; subst, subterms et sd correspondent au lemme du livre.

Hypothèses ajoutées : Aucune hypothèse ajoutée hors des définitions du lambda-calcul (Term, subst, subterms, sd). Représentation locally nameless : l'α-équivalence est l'égalité syntaxique, ce qui est fidèle au livre modulo choix de représentation.

Fichier : `verification_lean/E009.lean`

### E012 · chapitre 11 · Lemme (duplication)
Statut annoncé par le livre : PROUVÉ · essais : 2

> Soit $D_k = \lambda x.\, \underbrace{x\,x\,\cdots\,x}_{k}$. Pour tout terme $N$, $D_k\,N \to_\beta N\,N\,\cdots\,N$ ($k$ copies). En notant $|t|$ le nombre de nœuds de l'arbre de $t$, on a $|D_k N| = k + |N| + O(1)$ tandis que le résultat a taille $k\,|N| + O(k)$. Un seul pas multiplie la taille par un facteur arbitrairement grand

Écart relevé : Aucun écart de fond. Les égalités de taille sont exactes (2k+|N|+1 et k|N|+k-1), donc plus précises que les estimations O du livre, mais compatibles. La fonction subst n'est pas capture-avoiding en général ; toutefois, sur le corps de D_k (sans lambda), elle coïncide avec la substitution correcte, donc l'instance de beta affirmée est bien D_k N -> N...N.

Hypothèses ajoutées : Aucune hypothèse ajoutée. Le comptage exact donne |D_k N| = 2k + |N| + 1 (soit O(k) + |N| comme dans le livre) et le résultat a taille k|N| + k - 1 (soit k|N| + O(k)).

Fichier : `verification_lean/E012.lean`

