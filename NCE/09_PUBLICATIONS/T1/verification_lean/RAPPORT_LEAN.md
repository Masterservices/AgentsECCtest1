# Vérification formelle (Lean 4) — Le Lambda-calcul

Moteur : Lean 4.36 + Mathlib · formalisation : qwen-3.7-max-thinking · contrôle de fidélité : deepseek-v4.1-flash.
Une preuve n'est comptée que si Lean la compile sans `sorry`, `admit` ni `axiom`, et si un second modèle juge l'énoncé Lean fidèle au livre.

| Résultat | Nombre |
|---|---|
| non prouvé | 12 |
| hors champ | 6 |
| prouvé par Lean | 2 |

## Non prouvé (12)

### E005 · chapitre 4 · Lemme (de substitution)
Statut annoncé par le livre : PROUVÉ · essais : 3

> Si $M \Rightarrow M'$ et $N \Rightarrow N'$, alors $M[x:=N] \Rightarrow M'[x:=N']$

Hypothèses ajoutées : Aucune hypothèse ajoutée. On suppose simplement que les variables liées sont choisies de manière à éviter la capture (condition de fraîcheur / Barendregt convention), ce qui est modélisé par le prédicat FreshFor et noAbsBind.

Dernier blocage : :33: warning: `if_neg` has been deprecated: Use `ite_eq_right` instead

Hint: Replace the deprecated name:
  i̵f̵_̵n̵e̵g̵i̲t̲e̲_̲e̲q̲_̲r̲i̲g̲h̲t̲
Fichier.lean:128:45: warning: `if_neg` has been deprecated: Use `ite_eq_right` instead

Hint: Replace the deprecated name:
  i̵f̵_̵n̵e̵g̵i̲t̲e̲_̲e̲q̲_̲r̲i̲g̲h̲t̲
Fichier.lean:134:31: warning: `if_pos` has been deprecated: Use `ite_eq_left` instead

Hint:

Fichier : `verification_lean/E005.lean`

### E006 · chapitre 4 · Propriété (du diamant pour $\Rightarrow$)
Statut annoncé par le livre : PROUVÉ · essais : 3

> Si $M \Rightarrow M_1$ et $M \Rightarrow M_2$, alors il existe $M_3$ tel que $M_1 \Rightarrow M_3$ et $M_2 \Rightarrow M_3$

Hypothèses ajoutées : Aucune

Dernier blocage : Fichier.lean:33:26: error: Application type mismatch: The argument
  Q
has type
  Term
of sort `Type` but is expected to have type
  par ?m.65 ?m.66
of sort `Prop` in the application
  ih Q
Fichier.lean:36:23: error: Application type mismatch: The argument
  Q
has type
  Term
of sort `Type` but is expected to have type
  par ?m.79 ?m.80
of sort `Prop` in the application
  ihP Q
Fichier.lean:36:38:

Fichier : `verification_lean/E006.lean`

### E010 · chapitre 9 · Lemme (d'unicité du type)
Statut annoncé par le livre : PROUVÉ · essais : 3

> Énoncé :* Soit un contexte $\Gamma$ et un terme $M$. Si $\Gamma \vdash M : \sigma$ et $\Gamma \vdash M : \tau$, alors $\sigma = \tau$

Hypothèses ajoutées : aucune

Dernier blocage : Fichier.lean:39:12: error: Tactic `rewrite` failed: Did not find an occurrence of the pattern
  some σ✝
in the target expression
  some σ = some τ

Γ : Context
M : Term
σ : Ty
Γ✝ : Context
i✝ : ℕ
σ✝ : Ty
h_lookup : Γ✝[i✝]? = some σ✝
τ : Ty
h_lookup2 : Γ✝[i✝]? = some τ
⊢ some σ = some τ
Fichier.lean:36:20: error: unsolved goals
case var.var
Γ : Context
M : Term
σ : Ty
Γ✝ : Context
i✝ : ℕ
σ✝ : Ty
h_

Fichier : `verification_lean/E010.lean`

### E011 · chapitre 9 · Lemme (d'affaiblissement)
Statut annoncé par le livre : PROUVÉ · essais : 3

> Énoncé :* Si $\Gamma \vdash M : \sigma$ et si $x$ est une variable n'apparaissant pas dans $\Gamma$, alors pour tout type $\tau$, on a $\Gamma, x:\tau \vdash M : \sigma$

Hypothèses ajoutées : L'hypothèse freshFor x M (x n'apparaît pas comme variable liée dans M) formalise la convention de Barendregt invoquée par le livre pour éviter le renommage alpha dans le cas Abs. Sans cette hypothèse, il faudrait une théorie complète de l'alpha-équivalence.

Dernier blocage : : Unknown identifier `y`
Fichier.lean:96:53: error(lean.unknownIdentifier): Unknown identifier `y`
Fichier.lean:97:23: error(lean.unknownIdentifier): Unknown identifier `y`
Fichier.lean:98:41: error(lean.unknownIdentifier): Unknown identifier `y`
Fichier.lean:98:53: error(lean.unknownIdentifier): Unknown identifier `y`
Fichier.lean:99:27: error(lean.unknownIdentifier): Unknown identifier `y`
Fichi

Fichier : `verification_lean/E011.lean`

### E012 · chapitre 9 · Lemme (d'échange)
Statut annoncé par le livre : PROUVÉ · essais : 3

> Énoncé :* Si $\Gamma_1, x:\sigma, y:\tau, \Gamma_2 \vdash M : \rho$, alors $\Gamma_1, y:\tau, x:\sigma, \Gamma_2 \vdash M : \rho$

Hypothèses ajoutées : Aucune hypothèse mathématique ajoutée, seulement la modélisation standard des contextes et du typage.

Dernier blocage : Fichier.lean:58:28: error: Insufficient number of fields for `⟨...⟩` constructor: Constructor `And.intro` has 2 explicit field, but only 1 was provided
Fichier.lean:58:39: error: Missing cases:
_, _
Fichier.lean:59:15: error: Alternative `inl` has not been provided
Fichier.lean:62:8: error: Tactic `rewrite` failed: Did not find an occurrence of the pattern
  Lookup (Ctx.append ?m.70 Δ') ?m.71 ?m.7

Fichier : `verification_lean/E012.lean`

### E013 · chapitre 9 · Lemme (de substitution typée)
Statut annoncé par le livre : PROUVÉ · essais : 3

> Énoncé :* Si $\Gamma, x:\sigma \vdash M : \tau$ et si $\Gamma \vdash N : \sigma$, alors $\Gamma \vdash M[x:=N] : \tau$

Hypothèses ajoutées : Aucune hypothèse ajoutée. La convention de Barendregt est modélisée explicitement comme condition sur les variables liées.

Dernier blocage : Fichier.lean:70:33: warning: This simp argument is unused:
  h

Hint: Omit it from the simp argument list.
  [apply] simp [Context.update, hzx]

Note: This linter can be disabled with `set_option linter.unusedSimpArgs false`
Fichier.lean:83:2: error: Too many variable names provided at alternative `var`: 4 provided, but 1 expected
Fichier.lean:85:15: error(lean.unknownIdentifier): Unknown identifi

Fichier : `verification_lean/E013.lean`

### E014 · chapitre 9 · Théorème (de préservation ou réduction du sujet)
Statut annoncé par le livre : PROUVÉ · essais : 3

> Énoncé :* Si $\Gamma \vdash M : \sigma$ et si $M \to_\beta M'$, alors $\Gamma \vdash M' : \sigma$

Hypothèses ajoutées : Condition de fraîcheur Γ.lookup x = none dans la règle HasType.abs (convention de Barendregt : la variable liée est fraîche dans le contexte). C'est une hypothèse standard implicitement utilisée dans les preuves papier.

Dernier blocage : réponse illisible : Invalid \escape: line 6 column 2015 (char 2460)

Fichier : `verification_lean/E014.lean`

### E015 · chapitre 9 · Théorème (de progrès)
Statut annoncé par le livre : PROUVÉ · essais : 3

> Énoncé :* Si $\emptyset \vdash M : \sigma$ (le terme est clos et bien typé), alors soit $M$ est une valeur (c'est-à-dire une abstraction $\lambda x.M_1$), soit il existe un terme $M'$ tel que $M \to_\beta M'$

Hypothèses ajoutées : aucune

Dernier blocage : Fichier.lean:24:25: error: unexpected identifier; expected 'lemma'
Fichier.lean:70:10: error: Invalid argument: Variable `emptyCtx` is not a proposition or let-declaration
Fichier.lean:70:4: error: `simp` made no progress
Fichier.lean:79:28: error(lean.unknownIdentifier): Unknown identifier `x`
Fichier.lean:79:30: error(lean.unknownIdentifier): Unknown identifier `M₂`
Fichier.lean:79:33: error(lea

Fichier : `verification_lean/E015.lean`

### E017 · chapitre 9 · Corollaire (: non-typabilité de $\Omega$ et de $Y$)
Statut annoncé par le livre : PROUVÉ · essais : 3

> Puisque $\lambda x.x\,x$ n'est pas typable, le terme $\Omega = (\lambda x.x\,x)(\lambda x.x\,x)$ ne l'est pas non plus. Plus grave encore pour l'expressivité, le combinateur de point fixe $Y = \lambda f.(\lambda x.f(x\,x))(\lambda x.f(x\,x))$, qui permet d'encoder la récursion générale dans le calcul pur, est lui aussi non typable. La preuve est immédiate : le sous-terme $\lambda x.f(x\,x)$ exige que $x$ soit appliqué à $x$, ce qui réintroduit la contrainte impossible $\sigma_1 = \sigma_1 \to \sigma_2$

Hypothèses ajoutées : aucune

Dernier blocage : Fichier.lean:137:40: error: Tactic `subst` failed: invalid equality proof, it is not of the form (x = t) or (t = x)
  _τ_arg.arrow w✝² = w✝¹.arrow w✝

Γ : List Ty
_τ_f w✝² : Ty
h_body :
  HasType (_τ_f :: Γ)
    (((Tm.var 1).app ((Tm.var 0).app (Tm.var 0))).lam.app ((Tm.var 1).app ((Tm.var 0).app (Tm.var 0))).lam) w✝²
h : HasType Γ Y (_τ_f.arrow w✝²)
_τ_arg : Ty
h₁ : HasType (_τ_f :: Γ) ((Tm.var 1

Fichier : `verification_lean/E017.lean`

### E018 · chapitre 10 · Lemme (:)
Statut annoncé par le livre : PROUVÉ · essais : 3

> Soit $M$ un terme linéaire et $N$ un terme quelconque. Si $x$ apparaît $k$ fois dans $M$ (avec $k \in \{0, 1\}$ par linéarité), alors $|M[x := N]| = |M| - k + k|N|$

Hypothèses ajoutées : Aucune hypothèse ajoutée. La linéarité est modélisée fidèlement (chaque variable libre apparaît au plus une fois).

Dernier blocage : Fichier.lean:58:20: warning: `if_true` has been deprecated: Use `ite_true` instead

Hint: Replace the deprecated name:
  i̵f̵_̵t̵r̵u̵e̵i̲t̲e̲_̲t̲r̲u̲e̲
Fichier.lean:58:6: error: `simp` made no progress
Fichier.lean:60:20: warning: `if_false` has been deprecated: Use `ite_false` instead

Hint: Replace the deprecated name:
  i̵f̵_̵f̵a̵l̵s̵e̵i̲t̲e̲_̲f̲a̲l̲s̲e̲
Fichier.lean:60:6: error: `simp` made no

Fichier : `verification_lean/E018.lean`

### E019 · chapitre 10 · Théorème (:)
Statut annoncé par le livre : PROUVÉ · essais : 3

> Soit $M$ un terme linéaire. Toute séquence de réductions bêta à partir de $M$ est de longueur au plus $|M|/2$. En particulier, $M$ est fortement normalisant

Hypothèses ajoutées : Convention de Barendregt (Barendregt M) : tous les lieurs du terme utilisent des variables distinctes et aucune variable liée n'apparaît libre dans le terme. Cette hypothèse est standard en lambda-calcul informel et nécessaire pour garantir l'absence de capture lors de la substitution.

Dernier blocage : La preuve contient sorry, admit ou axiom, ce qui est interdit.

Fichier : `verification_lean/E019.lean`

### E020 · chapitre 14 · Théorème (de correction du partage explicite)
Statut annoncé par le livre : PROUVÉ · essais : 3

> : *Pour tous termes $g$ et $g'$, si $g \to_{let} g'$, alors $\lfloor g \rfloor \to_\beta^* \lfloor g' \rfloor$ (où $\to_\beta^*$ désigne zéro ou plusieurs étapes de bêta-réduction classique)

Hypothèses ajoutées : La définition de fv pour letE utilise une sur-approximation : (n.fv \ {y}) ∪ m.fv au lieu de (n.fv \ {y}) ∪ (if y ∈ n.fv then m.fv else ∅). Les conditions de non-capture (x ∉ v.fv) sont donc légèrement plus fortes que le strict nécessaire, conformément à la convention de Barendregt adoptée par le livre.

Dernier blocage : réponse illisible : qwen-3.7-max-thinking : pas de réponse

Fichier : `verification_lean/E020.lean`

## Hors champ (6)

### E002 · chapitre 2 · Théorème (Borne naïve sur le coût du renommage préalable)
Statut annoncé par le livre : PROUVÉ · essais : 0

> Soit $M$ un terme de taille $n$ (nombre de nœuds). Le renommage de toutes les variables liées pour satisfaire la convention de Barendregt, en utilisant des noms générés séquentiellement, induit une taille de représentation en caractères (ou en bits) de l'ordre de $O(n \log n)$ dans le pire cas, et un temps de parcours de $O(n)$

Dernier blocage : Écarté au tri préalable : L'énoncé mêle alpha-renommage, encodage en caractères/bits et borne asymptotique sans modèle opératoire précis, ce qui demande de reconstruire une théorie de la représentation et du coût.

### E003 · chapitre 2 · Théorème (Correction et coût de la traduction vers les indices)
Statut annoncé par le livre : PROUVÉ · essais : 1

> La traduction $\mathcal{T}$ est une bijection entre les classes d'alpha-équivalence de $\Lambda$ et les termes sans noms. Le coût temporel de la traduction est $O(|M|)$ si la recherche dans le contexte $\Gamma$ est $O(1)$ (par exemple, via une table de hachage ou en supposant un alphabet borné). Le coût de l'opération de décalage $\uparrow_c^d(T)$ est $O(|T|)$. Par conséquent, une substitution sans noms coûte, dans le pire cas, $O(|T| \times |S|)$

Dernier blocage : La formalisation fidèle et complète de cet énoncé exige de reconstruire deux théories lourdes : (1) le lambda-calcul avec noms et l'alpha-équivalence (qui requiert une approche nominale ou des permutations pour définir les classes d'équivalence et prouver la bijection avec les indices de de Bruijn), et (2) une sémantique à coût (comptage d'étapes de calcul) pour exprimer et prouver rigoureusement 

### E004 · chapitre 2 · Théorème (Complexité de la substitution positionnelle)
Statut annoncé par le livre : PROUVÉ · essais : 0

> Soit $T$ un terme de taille $n$ et $S$ un terme de taille $m$. L'opération $[j \mapsto S]T$ s'exécute en temps $O(n \times m)$ dans le pire cas, et l'espace mémoire nécessaire pour stocker le résultat est borné par $O(n \times m)$

Dernier blocage : Écarté au tri préalable : La borne de temps O(n×m) exige un modèle de coût machine non fourni ; sans lui, seul un bornage de taille serait accessible.

### E007 · chapitre 4 · Théorème (de Church-Rosser (CONNU, Church et Rosser 1936)
Statut annoncé par le livre : ÉTABLISSANT · essais : 0

> La relation $\twoheadrightarrow_\beta$ est confluente. Autrement dit, pour tous termes $M, M_1, M_2$, si $M \twoheadrightarrow_\beta M_1$ et $M \twoheadrightarrow_\beta M_2$, il existe un terme $M_3$ tel que $M_1 \twoheadrightarrow_\beta M_3$ et $M_2 \twoheadrightarrow_\beta M_3$

Dernier blocage : Écarté au tri préalable : La confluence de β est le théorème de Church-Rosser, qui exige toute la metathéorie du lambda-calcul (alpha, substitution, réduction parallèle) et dépasse largement cent lignes.

### E008 · chapitre 4 · Corollaire (1 : Unicité de la forme normale)
Statut annoncé par le livre : PROUVÉ · essais : 0

> Si un terme $M$ possède une forme normale (un terme qui ne contient plus de redex et ne peut donc plus être réduit), alors cette forme normale est unique à alpha-équivalence près

Dernier blocage : Écarté au tri préalable : L'unicité de la forme normale à alpha-équivalence près est un corollaire de la confluence et requiert la même infrastructure globale.

### E009 · chapitre 4 · Corollaire (2 : Cohérence du lambda-calcul)
Statut annoncé par le livre : PROUVÉ · essais : 0

> Le lambda-calcul est cohérent, c'est-à-dire que tous les termes ne sont pas bêta-égaux entre eux

Dernier blocage : Écarté au tri préalable : La cohérence du lambda-calcul demande un modèle ou le théorème de Church-Rosser pour exhiber deux termes non bêta-égaux, donc toute la théorie.

## Prouvé par Lean (2)

### E001 · chapitre 2 · Théorème (L'alpha-équivalence est une congruence)
Statut annoncé par le livre : PROUVÉ · essais : 1

> L'alpha-équivalence est une relation d'équivalence (réflexive, symétrique, transitive) et elle est compatible avec la structure des termes : si $M_1 =_\alpha M_2$ et $N_1 =_\alpha N_2$, alors $\lambda x.M_1 =_\alpha \lambda x.M_2$, $M_1\,N_1 =_\alpha M_2\,N_2$, et $\lambda x.M_1 =_\alpha \lambda y.M_2$ pour tout $y$ frais

Hypothèses ajoutées : Aucune hypothèse ajoutée. La substitution substVar est définie syntaxiquement (sans anti-capture) car la condition 'y frais' (y ∉ allVars M) garantit l'absence de capture, conformément à l'usage dans la règle alpha_rename du livre.

Fichier : `verification_lean/E001.lean`

### E016 · chapitre 9 · Théorème (de non-typabilité de l'auto-application)
Statut annoncé par le livre : PROUVÉ · essais : 2

> Énoncé :* Le terme $\lambda x.x\,x$ n'est pas typable dans le lambda-calcul simplement typé

Hypothèses ajoutées : Aucune

Fichier : `verification_lean/E016.lean`

