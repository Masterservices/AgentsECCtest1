# Vérification formelle (Lean 4) — Information et Calcul

Moteur : Lean 4.36 + Mathlib · formalisation : qwen-3.7-max-thinking · contrôle de fidélité : deepseek-v4.1-flash.
Une preuve n'est comptée que si Lean la compile sans `sorry`, `admit` ni `axiom`, et si un second modèle juge l'énoncé Lean fidèle au livre.

| Résultat | Nombre |
|---|---|
| hors champ | 7 |
| non prouvé | 1 |
| prouvé par Lean | 1 |

## Non prouvé (1)

### E001 · chapitre 2 · Propriété (clé)
Statut annoncé par le livre : — · essais : 3

> On a toujours $I(X;Y\mid Z) \geq 0$, mais contrairement au cas non conditionnel, $I(X;Y\mid Z)$ peut être *supérieure* à $I(X;Y)$. C'est le phénomène d'interaction informationnelle :

Hypothèses ajoutées : Aucune hypothèse ajoutée. On se restreint à l'exemple explicite fourni par le livre (Z équiprobable, X,Y indépendants si Z=0, Y=1-X si Z=1) pour démontrer l'existence d'un cas où I(X;Y|Z) > I(X;Y).

Dernier blocage : e, false, true => 0
        | false, true, true => 1 / 4
        | true, false, true => 1 / 4
        | true, true, true => 0) =
    1 / 2
Fichier.lean:139:30: error: Tactic `rewrite` failed: Did not find an occurrence of the pattern
  ∑ b, ?f b
in the target expression
  (∑ x ∈ {true, false},
      ∑ z ∈ {true, false},
        match x, true, z with
        | false, false, false => 1 / 8
        |

Fichier : `verification_lean/E001.lean`

## Hors champ (7)

### E003 · chapitre 2 · Théorème (non-négativité de la divergence)
Statut annoncé par le livre : — · essais : 0

> Pour deux lois $p$ et $q$ sur un même alphabet fini :

Dernier blocage : Écarté au tri préalable : L'énoncé est incomplet : il s'arrête après l'introduction des deux lois, sans conclusion formalisable.

### E004 · chapitre 3 · Théorème (borne inférieure)
Statut annoncé par le livre : PROUVÉ · essais : 0

> Pour tout code uniquement décodable, $L(C) \ge H(X)$, avec égalité si et seulement si $p_i = 2^{-\ell_i}$ pour tout $i$

Dernier blocage : Écarté au tri préalable : Le théorème de codage source avec condition d'égalité exige de reconstruire la théorie des codes et l'inégalité de Kraft, difficilement en moins de cent lignes.

### E005 · chapitre 7 · Théorème (non-calculabilité)
Statut annoncé par le livre : PROUVÉ · essais : 0

> La fonction $x \mapsto K(x)$ n'est pas calculable. (Chaitin 1966 ; exposition chez Li et Vitányi 1993). La preuve ci-dessous est complète

Dernier blocage : Écarté au tri préalable : La non-calculabilité de K(x) requiert la formalisation des machines de Turing universelles et de la complexité de Kolmogorov.

### E006 · chapitre 8 · Théorème ()
Statut annoncé par le livre : — · essais : 0

> La fonction $x \mapsto M(x)$ n'est pas calculable

Dernier blocage : Écarté au tri préalable : La non-calculabilité de M(x) dépend du même cadre de calculabilité et de complexité algorithmique.

### E007 · chapitre 10 · Théorème (10.6 (Karchmer-Wigderson)
Statut annoncé par le livre : PROUVÉ · essais : 0

> Pour toute fonction booléenne $f$, $$D(f) \;=\; CC(KW_f).$$ *Énoncé en mots :* la profondeur minimale d'une formule pour $f$ est exactement la complexité de communication du jeu $KW_f$. *Conditions :* formules sur la base $\{\wedge,\vee,\neg\}$ avec négations uniquement sur les feuilles.

Dernier blocage : Écarté au tri préalable : L'égalité de Karchmer-Wigderson demande formules booléennes, protocoles de communication et jeu KW, soit une théorie de la complexité.

### E008 · chapitre 10 · Théorème (10.10 (Karchmer-Wigderson 1990)
Statut annoncé par le livre : PROUVÉ · essais : 0

> $$D_m(\mathrm{STCONN}_n) \;=\; \Omega(\log^2 n).$$

Dernier blocage : Écarté au tri préalable : Cette borne inférieure profonde en complexité de circuits monotones est hors de portée d'une preuve courte avec des objets locaux.

### E009 · chapitre 16 · Théorème (d'invariance :)
Statut annoncé par le livre : — · essais : 0

> Pour deux machines de Turing universelles $U_1$ et $U_2$, il existe une constante $c$ (dépendant uniquement des machines, pas de la chaîne $x$) telle que :

Dernier blocage : Écarté au tri préalable : Le théorème d'invariance pour deux machines universelles relève de la théorie générale de la calculabilité.

## Prouvé par Lean (1)

### E002 · chapitre 2 · Lemme (élémentaire)
Statut annoncé par le livre : — · essais : 1

> Pour tout réel $t>0$ : $$ \ln t \;\leq\; t-1,\qquad\text{avec égalité si et seulement si } t=1. $$

Hypothèses ajoutées : aucune

Fichier : `verification_lean/E002.lean`

