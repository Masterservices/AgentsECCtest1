# Vérification formelle (Lean 4) — Cryptographie et Complexité

Moteur : Lean 4.36 + Mathlib · formalisation : qwen-3.7-max-thinking · contrôle de fidélité : deepseek-v4.1-flash.
Une preuve n'est comptée que si Lean la compile sans `sorry`, `admit` ni `axiom`, et si un second modèle juge l'énoncé Lean fidèle au livre.

| Résultat | Nombre |
|---|---|
| hors champ | 8 |
| non prouvé | 5 |
| prouvé par Lean | 1 |

## Non prouvé (5)

### E001 · chapitre 3 · Proposition (le fossé statistique)
Statut annoncé par le livre : — · essais : 3

> Aucune fonction allongeante ne peut être statistiquement proche de l'uniforme ; seule l'indistinguabilité *calculatoire* est envisageable

Hypothèses ajoutées : Aucune. Les hypothèses sont exactement celles de l'énoncé (G déterministe, ℓ > n, types finis pour modéliser les espaces de bits).

Dernier blocage : Fichier.lean:115:11: error: unexpected token 'in'; expected ','
Fichier.lean:108:10: error: Application type mismatch: The argument
  Fintype.card_eq_zero
has type
  Fintype.card ?m.305 = 0
but is expected to have type
  ?m.308 = IsEmpty { x // G x = y }
in the application
  Eq.mpr Fintype.card_eq_zero


Fichier : `verification_lean/E001.lean`

### E003 · chapitre 3 · Proposition (étirement $+1$)
Statut annoncé par le livre : — · essais : 3

> On concatène l'image et le bit caché $$G_1(s)=f(s)\,\|\,b(s),\qquad n\ \longmapsto\ n+1.$$

Hypothèses ajoutées : On modélise l'avantage du distingueur et du prédicteur pour des adversaires déterministes (fonctions Bool) sous distribution uniforme, ce qui correspond au cadre du livre pour la réduction de Yao. La difficulté de b est formalisée comme predAdv = 0 pour tout prédicteur déterministe.

Dernier blocage :  correct:
  fun _a =>
    (ind (decide (D (y, true) = β y)) + ind (decide (D (y, false) ≠ β y))) / 2 - 1 / 2 =
      (ind (decide _a) + ind (decide (yaoPred D false y = β y))) / 2 - 1 / 2
Error: Application type mismatch: The argument
  instDecidableEqBool (yaoPred D true y) (β y)
has type
  Decidable (yaoPred D true y = β y)
but is expected to have type
  Decidable _a
in the application
  @decide

Fichier : `verification_lean/E003.lean`

### E005 · chapitre 3 · Lemme (télescopage)
Statut annoncé par le livre : — · essais : 3

> L'écart global est majoré par la somme des écarts entre hybrides consécutifs

Hypothèses ajoutées : Aucune. On modélise les probabilités par une suite réelle, ce qui correspond exactement à l'abstraction faite dans la preuve du livre.

Dernier blocage : Fichier.lean:25:45: error(lean.unknownIdentifier): Unknown identifier `abs_add`
Try this:
  [apply] ring_nf
  
  The `ring` tactic failed to close the goal. Use `ring_nf` to obtain a normal form.
    
  Note that `ring` works primarily in *commutative* rings. If you have a noncommutative ring, abelian group or module, consider using `noncomm_ring`, `abel` or `module` instead.
Fichier.lean:27:8: er

Fichier : `verification_lean/E005.lean`

### E007 · chapitre 3 · Lemme (réduction élémentaire)
Statut annoncé par le livre : — · essais : 3

> Un distingueur entre $f(s)\|b(s)$ et $f(s)\|u$ se convertit en un prédicteur du bit caché, avec le même avantage

Hypothèses ajoutées : Aucune hypothèse ajoutée par rapport à l'énoncé du livre. On modélise S comme un type fini non vide (graine), Y comme le type de sortie de f, D comme un distingueur déterministe. Les probabilités sont des espérances sur la distribution uniforme de S (et de u ∈ {0,1}).

Dernier blocage : rd S)
hN : N ≠ 0
⊢ ∑ s, q f D s (b s) / 2 + 1 / 2 - ∑ s, (q f D s !b s) / 2 =
    ∑ s, q f D s (b s) / 2 + ∑ s, 1 / 2 - ∑ s, (q f D s !b s) / 2
Try this:
  [apply] ring_nf
  
  The `ring` tactic failed to close the goal. Use `ring_nf` to obtain a normal form.
    
  Note that `ring` works primarily in *commutative* rings. If you have a noncommutative ring, abelian group or module, consider using `

Fichier : `verification_lean/E007.lean`

### E008 · chapitre 3 · Lemme (l'optimum est la distance statistique)
Statut annoncé par le livre : — · essais : 3

> Le meilleur distingueur possible, sans aucune limite de temps, atteint exactement la distance statistique

Dernier blocage : réponse illisible : Unterminated string starting at: line 6 column 11 (char 797)

## Hors champ (8)

### E002 · chapitre 3 · Théorème (prédicat de produit scalaire)
Statut annoncé par le livre : — · essais : 0

> Toute fonction à sens unique peut être transformée en une fonction à sens unique munie d'un prédicat difficile explicite

Dernier blocage : Écarté au tri préalable : C'est le théorème de Goldreich–Levin, qui exige la théorie asymptotique des fonctions à sens unique et des prédicats difficiles.

### E004 · chapitre 3 · Théorème (HILL)
Statut annoncé par le livre : — · essais : 0

> L'existence d'une fonction à sens unique et celle d'un générateur pseudo-aléatoire d'étirement polynomial sont équivalentes

Dernier blocage : Écarté au tri préalable : L'équivalence OWF/PRG est un théorème majeur de complexité nécessitant machines, temps polynomial et négligeabilité.

### E009 · chapitre 4 · Lemme (de l'ensemble lourd)
Statut annoncé par le livre : — · essais : 0

> C'est l'outil qui transforme un succès moyen en un succès local exploitable

Dernier blocage : Écarté au tri préalable : L'énoncé est qualitatif et vague, sans contenu mathématique précis à formaliser.

### E010 · chapitre 5 · Théorème (Goldwasser et Micali 1984, formalisé par Goldreich 2001)
Statut annoncé par le livre : — · essais : 0

> Un schéma de chiffrement est sémantiquement sûr si et seulement s'il est IND-CPA sûr

Dernier blocage : Écarté au tri préalable : Il faut reconstruire schémas de chiffrement, jeux de sécurité et sémantique asymptotique.

### E011 · chapitre 6 · Théorème (Goldwasser et Micali 1984)
Statut annoncé par le livre : — · essais : 0

> Sous l'hypothèse QRA, le chiffrement de Goldwasser-Micali est sémantiquement sûr (IND-CPA pour un bit)

Dernier blocage : Écarté au tri préalable : Cela requiert l'hypothèse QRA, le chiffrement de Goldwasser–Micali et les définitions asymptotiques de sécurité.

### E012 · chapitre 9 · Théorème (Tseitin, 1968)
Statut annoncé par le livre : — · essais : 0

> Soit $C$ un circuit booléen avec entrées $x_1, \ldots, x_n$, portes $g_1, \ldots, g_s$, et sortie $g_{\text{out}}$. Soit $F = \text{Tseitin}(C)$ la CNF obtenue par la traduction, augmentée de la clause $(g_{\text{out}})$. Alors :

Dernier blocage : Écarté au tri préalable : L'énoncé tronqué porte sur la traduction de Tseitin et la complexité des réfutations, donc sur toute une théorie des preuves.

### E013 · chapitre 12 · Théorème (relation taille–largeur, Ben-Sasson et Wigderson, résultat classique)
Statut annoncé par le livre : — · essais : 0

> Pour toute CNF $F$ sur $n$ variables et toute réfutation par résolution $\pi$ de $F$ :

Dernier blocage : Écarté au tri préalable : L'énoncé concerne la complexité des réfutations par résolution et nécessite de reconstruire ce système de preuve.

### E014 · chapitre 13 · Théorème (13.5)
Statut annoncé par le livre : ÉTABLIR · essais : 0

> (Razborov et Rudich 1997). Supposons qu'il existe un générateur pseudo-aléatoire sûr $G : \{0,1\}^n \to \{0,1\}^{n^c}$ pour une constante $c > 1$, calculable par des circuits de taille polynomiale. Alors aucune preuve naturelle ne peut de borne inférieure super-polynomiale pour les circuits booléens

Dernier blocage : Écarté au tri préalable : C'est le théorème de Razborov–Rudich sur les preuves naturelles, résultat profond de la théorie de la complexité.

## Prouvé par Lean (1)

### E006 · chapitre 3 · Lemme (moyennage)
Statut annoncé par le livre : — · essais : 2

> Au moins un écart local est aussi grand que la moyenne

Hypothèses ajoutées : Aucune. Les hypothèses sont exactement celles du livre : δ_i ≥ 0, k ≥ 1, somme ≥ ε.

Fichier : `verification_lean/E006.lean`

