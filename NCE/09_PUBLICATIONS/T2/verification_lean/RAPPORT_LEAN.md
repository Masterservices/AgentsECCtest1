# Vérification formelle (Lean 4) — Les Machines de Turing

Moteur : Lean 4.36 + Mathlib · formalisation : qwen-3.7-max-thinking · contrôle de fidélité : deepseek-v4.1-flash.
Une preuve n'est comptée que si Lean la compile sans `sorry`, `admit` ni `axiom`, et si un second modèle juge l'énoncé Lean fidèle au livre.

| Résultat | Nombre |
|---|---|
| hors champ | 32 |

## Hors champ (32)

### E001 · chapitre 3 · Théorème (Unicité du calcul déterministe)
Statut annoncé par le livre : PROUVÉ · essais : 0

> Pour toute machine de Turing déterministe $M$ et toute configuration initiale $C_0$, il existe une unique séquence maximale de configurations $C_0, C_1, C_2, \dots$ telle que $C_k \vdash_M C_{k+1}$ pour tout $k$, jusqu'à l'éventuelle atteinte d'une configuration terminale

Dernier blocage : Écarté au tri préalable : Il faut formaliser la sémantique des configurations et de la relation de transition d'une machine de Turing pour parler de séquence maximale unique.

### E002 · chapitre 3 · Théorème (Borne Espace-Temps)
Statut annoncé par le livre : PROUVÉ · essais : 0

> Si une machine de Turing déterministe à un seul ruban s'arrête sur une entrée en $t$ pas, alors l'espace de travail utilisé (le nombre de cellules visitées en dehors de l'entrée initiale) est borné par $t + O(1)$

Dernier blocage : Écarté au tri préalable : La borne d'espace nécessite un modèle de machine à ruban, la notion de cellule visitée et la notation O(1), donc la théorie des machines.

### E003 · chapitre 3 · Théorème (Détection de boucle par espace borné)
Statut annoncé par le livre : PROUVÉ · essais : 0

> Si une machine déterministe $M$ restreinte à un espace $s$ effectue strictement plus de $N(s)$ pas de calcul sans s'arrêter, alors elle est dans une boucle infinie et ne s'arrêtera jamais

Dernier blocage : Écarté au tri préalable : N(s) n'est pas défini et l'énoncé suppose la sémantique des machines bornées en espace et le dénombrement de configurations.

### E004 · chapitre 4 · Lemme (de composition)
Statut annoncé par le livre : PROUVÉ · essais : 0

> Énoncé :* Soit $M_1$ une macro calculant la fonction $f_1$ en temps $t_1(n)$ et en espace $s_1(n)$, et $M_2$ une macro calculant $f_2$ en temps $t_2(m)$ et en espace $s_2(m)$. La machine composée $M_2 \circ M_1$, qui calcule $f_2(f_1(x))$, opère en temps $t_1(n) + t_2(|f_1(x)|) + O(1)$ et en espace $\max(s_1(n), s_2(|f_1(x)|))$

Dernier blocage : Écarté au tri préalable : Il faut modéliser les macros, leurs temps et espaces, la composition et les notations asymptotiques, ce qui relève de la théorie de la complexité.

### E005 · chapitre 4 · Lemme (du décalage séquentiel)
Statut annoncé par le livre : PROUVÉ · essais : 0

> Énoncé :* Sur une machine à un seul ruban et à alphabet fixe, l'insertion d'un bloc de longueur $k$ au milieu d'un bloc de longueur $n$ (où $k \le n$) coûte un temps $O(k \cdot n)$ par l'algorithme de décalage naïf, et nécessite un temps $\Omega(n)$ dans le pire des cas, quelle que soit la stratégie de marquage employée

Dernier blocage : Écarté au tri préalable : La borne Ω(n) « quelle que soit la stratégie » exige un modèle de machine à ruban et une preuve de borne inférieure, pas un simple calcul.

### E006 · chapitre 4 · Théorème (de simulation RAM (Statut : CONNU)
Statut annoncé par le livre : — · essais : 0

> Énoncé :* Simuler un modèle d'accès aléatoire à la mémoire (RAM) avec une machine de Turing multi-rubans induit un surcoût temporel polynomial. L'idée de la preuve, telle qu'exposée par Papadimitriou (1994), repose sur l'organisation de la mémoire de la machine de Turing sous forme d'arbre binaire équilibré sur le ruban, où chaque accès à l'adresse $i$ nécessite un temps proportionnel à la profondeur de l'arbre, soit $O(\log N)$, multiplié par le coût de déplacement de la tête

Dernier blocage : Écarté au tri préalable : Il faut reconstruire la simulation RAM/TM, l'arbre équilibré et l'analyse O(log N), ce qui est un résultat de théorie des modèles de calcul.

### E007 · chapitre 6 · Théorème ()
Statut annoncé par le livre : PROUVÉ · essais : 0

> Soit $L$ un langage et $t(n)$ une fonction de borne de temps. $L \in NTIME(t(n))$ si et seulement s'il existe une machine de Turing déterministe $V$ (le vérificateur) et une constante $c$ tels que, pour tout mot $x$ de longueur $n$ :

Dernier blocage : Écarté au tri préalable : L'énoncé est incomplet et demande la caractérisation NTIME par vérificateur, donc la théorie de la complexité non déterministe.

### E008 · chapitre 7 · Lemme (de recollement)
Statut annoncé par le livre : PROUVÉ · essais : 0

> : Soient deux mots $x = uv$ et $y = u'v'$ (où $u, u'$ sont les préfixes et $v, v'$ les suffixes). Si la séquence de croisement à la frontière entre $u$ et $v$ pour le mot $x$ est identique à la séquence de croisement à la frontière entre $u'$ et $v'$ pour le mot $y$, alors la machine $M$ accepte le mot hybride $x' = uv'$ si et seulement si elle accepte $x$ et $y$. *Idée de la preuve du lemme* : L'état de la machine et le contenu du ruban à gauche de la frontière sont identiques pour $u$ et $u'$. Le premier passage de la frontière se fait dans le même état. La machine va alors explorer la partie droite ($v$ ou $v'$), revenir à la frontière dans un certain état, explorer la partie gauche, etc.

Dernier blocage : Écarté au tri préalable : La notion de séquence de croisement et l'équivalence des calculs sur mot hybride nécessitent la sémantique fine des machines de Turing.

### E009 · chapitre 7 · Théorème (de la borne inférieure)
Statut annoncé par le livre : PROUVÉ · essais : 0

> : Toute machine de Turing à un ruban qui décide $L_{pal}$ en temps $T(n)$ doit vérifier $T(n) = \Omega(n^2)$.

Dernier blocage : Écarté au tri préalable : C'est une borne inférieure quadratique pour un langage donné, nécessitant la théorie des machines à ruban et des complexités asymptotiques.

### E010 · chapitre 7 · Corollaire (RÉFUTÉ)
Statut annoncé par le livre : — · essais : 0

> : L'intuition selon laquelle « réduire le nombre de rubans n'est qu'une question d'implémentation et ne coûte rien asymptotiquement » est formellement **RÉFUTÉ**. La traduction d'un calcul multi-rubans (temps $O(n)$ pour les palindromes) vers un ruban unique impose un surcoût quadratique incompressible pour ce langage. La ressource « nombre de rubans » a un impact direct et mesurable sur la ressource « temps ».

Dernier blocage : Écarté au tri préalable : C'est un corollaire qualitatif sur l'impact du nombre de rubans, trop vague et dépendant de la théorie de la complexité.

### E011 · chapitre 9 · Théorème ()
Statut annoncé par le livre : PROUVÉ · essais : 0

> Le langage $H$ est indécidable

Dernier blocage : Écarté au tri préalable : L'indécidabilité du langage d'arrêt relève de la calculabilité générale et exige la théorie des machines de Turing.

### E012 · chapitre 9 · Théorème (de transport)
Statut annoncé par le livre : PROUVÉ · essais : 0

> Si $A \le_m B$ et que $B$ est décidable, alors $A$ est décidable

Dernier blocage : Écarté au tri préalable : La réduction many-one et la décidabilité sont des notions de calculabilité générale, même si la preuve est simple une fois la théorie posée.

### E013 · chapitre 9 · Théorème ()
Statut annoncé par le livre : PROUVÉ · essais : 0

> Le problème de l'arrêt borné en espace est décidable

Dernier blocage : Écarté au tri préalable : La décidabilité de l'arrêt borné en espace demande la théorie des machines bornées et des configurations finies.

### E014 · chapitre 10 · Corollaire (1 :)
Statut annoncé par le livre : PROUVÉ · essais : 0

> $\mathsf{P} \subsetneq \mathsf{EXP}$

Dernier blocage : Écarté au tri préalable : P ⊊ EXP est un théorème majeur de théorie de la complexité, nécessitant la hiérarchie temporelle.

### E015 · chapitre 10 · Corollaire (2 :)
Statut annoncé par le livre : OUVERT · essais : 0

> La question de savoir si $\mathsf{P} = \mathsf{NP}$ ou $\mathsf{P} \subsetneq \mathsf{NP}$

Dernier blocage : Écarté au tri préalable : C'est une question ouverte de théorie de la complexité, non prouvable en l'état et hors cadre calculatoire.

### E016 · chapitre 11 · Corollaire (1 : $PSPACE = NPSPACE$)
Statut annoncé par le livre : PROUVÉ · essais : 0

> Preuve :* Si un langage est dans $NPSPACE$, il est décidé par une machine non-déterministe en espace $s(n) = n^k$ pour un certain $k$. Par le théorème de Savitch, il est décidé par une machine déterministe en espace $O((n^k)^2) = O(n^{2k})$. Puisque $2k$ est encore un entier constant, cet espace est polynomial. Donc $NPSPACE \subseteq PSPACE$. L'inclusion inverse $PSPACE \subseteq NPSPACE$ étant triviale (une machine déterministe est un cas particulier de machine non-déterministe), l'égalité est

Dernier blocage : Écarté au tri préalable : L’égalité NPSPACE = PSPACE repose sur le théorème de Savitch et une formalisation complète des machines de Turing et des classes en espace.

### E017 · chapitre 11 · Corollaire (2 : $NL \subseteq DSPACE(\log^2 n)$)
Statut annoncé par le livre : PROUVÉ · essais : 0

> Preuve :* Ici, l'espace non-déterministe est $s(n) = \log n$. Le théorème de Savitch fournit une simulation déterministe en espace $O((\log n)^2) = O(\log^2 n)$. C'est  Ce résultat montre que le non-déterminisme logarithmique peut être éliminé au prix d'un espace légèrement supérieur, mais toujours très restreint

Dernier blocage : Écarté au tri préalable : Le résultat NL ⊆ DSPACE(log² n) nécessite le théorème de Savitch et toute la théorie des classes de complexité en espace.

### E018 · chapitre 11 · Corollaire (3 : Le temps de la simulation de Savitch)
Statut annoncé par le livre : PROUVÉ · essais : 0

> Preuve :* Quel est le coût temporel de notre algorithme récursif ? À chaque niveau $i$, la boucle sur $C_{milieu}$ itère au plus $N = 2^{O(s(n))}$ fois, et fait deux appels récursifs. Le temps $T(i)$ vérifie la récurrence $T(i) \le N \times 2 \times T(i-1)$

Dernier blocage : Écarté au tri préalable : L’énoncé est incomplet et vague, et son coût dépend d’une simulation récursive de Savitch non définie localement.

### E019 · chapitre 11 · Corollaire (: $L \subsetneq PSPACE$)
Statut annoncé par le livre : PROUVÉ · essais : 0

> Preuve :* Nous savons que $L = DSPACE(\log n)$. La classe $PSPACE$ contient par définition $DSPACE(n)$. Puisque $\log n = o(n)$ et que la fonction $n$ est trivialement constructible en espace, le théorème de hiérarchie nous donne $DSPACE(\log n) \subsetneq DSPACE(n)$. Par inclusion, $DSPACE(n) \subseteq PSPACE$. La séparation stricte $L \subsetneq PSPACE$ est donc  C'est l'un des rares résultats de séparation stricte inconditionnelle en complexité

Dernier blocage : Écarté au tri préalable : La séparation L ⊊ PSPACE exige le théorème de hiérarchie en espace et une théorie substantielle des machines et classes de complexité.

### E020 · chapitre 12 · Théorème (de Kleene (Statut : CONNU, énoncé dû à Kleene 1956)
Statut annoncé par le livre : ÉTABLIT · essais : 0

> Un langage est reconnaissable par un automate fini si et seulement s'il est dénotable par une expression régulière

Dernier blocage : Écarté au tri préalable : L’équivalence entre automates finis et expressions régulières demande de reconstruire toute la théorie des automates et des langages réguliers.

### E021 · chapitre 12 · Théorème (pour l'entrée à sens unique)
Statut annoncé par le livre : PROUVÉ · essais : 0

> Soit $M$ une machine de Turing déterministe travaillant en espace $O(1)$ avec entrée à sens unique. Le langage reconnu par $M$ est régulier

Dernier blocage : Écarté au tri préalable : Prouver qu’une machine à espace constant et entrée à sens unique reconnaît un langage régulier nécessite une sémantique complète des machines de Turing.

### E022 · chapitre 12 · Théorème (Statut : CONNU, Hopcroft et Ullman 1979)
Statut annoncé par le livre : — · essais : 0

> Soit $M$ une machine de Turing déterministe travaillant en espace $O(1)$ avec entrée à double sens. Le langage reconnu par $M$ est régulier

Dernier blocage : Écarté au tri préalable : Le cas de l’entrée à double sens fait intervenir les séquences de traversée et une théorie non triviale des machines à espace constant.

### E023 · chapitre 12 · Théorème ()
Statut annoncé par le livre : PROUVÉ · essais : 0

> Soit $M$ une machine de Turing déterministe en espace $O(1)$ avec $q$ états de contrôle, un alphabet de travail de taille $k$, et une borne d'espace $c$. L'automate fini équivalent a au plus $q \cdot c \cdot k^c$ états

Dernier blocage : Écarté au tri préalable : La borne q·c·k^c sur l’automate équivalent repose sur une construction globale à partir des configurations d’une machine de Turing.

### E024 · chapitre 12 · Théorème ()
Statut annoncé par le livre : PROUVÉ · essais : 0

> Il existe une famille de langages $(L_c)_{c \geq 1}$ telle que :

Dernier blocage : Écarté au tri préalable : La famille de langages annoncée n’est pas spécifiée et l’énoncé est trop incomplet pour être formalisé précisément.

### E025 · chapitre 12 · Lemme (de pompage)
Statut annoncé par le livre : PROUVÉ · essais : 0

> Soit $L$ un langage régulier. Il existe une constante $p \geq 1$ (le seuil de pompage) telle que tout mot $w \in L$ de longueur $|w| \geq p$ peut être décomposé en $w = xyz$ avec :

Dernier blocage : Écarté au tri préalable : Le lemme de pompage exige la théorie des langages réguliers et des automates, et les conditions de décomposition sont ici tronquées.

### E026 · chapitre 12 · Corollaire (Statut : RÉFUTÉ)
Statut annoncé par le livre : — · essais : 0

> L'affirmation « un espace constant suffit à tout calculer » est fausse

Dernier blocage : Écarté au tri préalable : L’affirmation qualitative « un espace constant suffit à tout calculer » est trop vague et dépend d’une théorie de la calculabilité.

### E027 · chapitre 12 · Théorème (Statut : CONNU, Hopcroft et Ullman 1979, sans preuve complète)
Statut annoncé par le livre : ADMIS · essais : 0

> Pour toute fonction $s(n) = o(\log \log n)$, toute machine de Turing déterministe en espace $O(s(n))$ reconnaît un langage régulier

Dernier blocage : Écarté au tri préalable : Ce théorème fin sur les machines à espace o(log log n) nécessite une formalisation avancée des machines et des hiérarchies de complexité.

### E028 · chapitre 13 · Théorème (Cook, version à un ruban)
Statut annoncé par le livre : — · essais : 0

> Le problème SAT est NP-complet *Idée de la preuve et construction explicite.* Soit $L \in NP$. Par définition, il existe une machine de Turing non déterministe à un seul ruban $M$ qui décide $L$ en temps $t(n) = n^k$. Pour une entrée $x$ de taille $n$, nous allons construire une formule propositionnelle $\phi_x$ qui est satisfaisable si et seulement si $M$ accepte $x$.

Dernier blocage : Écarté au tri préalable : La NP-complétude de SAT exige de définir NP, les réductions et l’encodage de calculs, soit essentiellement le théorème de Cook–Levin.

### E029 · chapitre 14 · Théorème (de Savitch)
Statut annoncé par le livre : PROUVÉ · essais : 0

> : $NPSPACE = PSPACE$ L'intuition derrière cette égalité est profonde. En temps, le non-déterminisme semble offrir un pouvoir exponentiel (c'est tout l'enjeu de la question $P$ contre $NP$). En espace, il n'en est rien. Savitch a montré que toute machine non déterministe utilisant un espace $S(n)$ peut être simulée par une machine déterministe utilisant un espace $O(S(n)^2)$. Puisque le carré d'un polynôme reste un polynôme, la classe $PSPACE$ absorbe parfaitement le non-déterminisme. La preuve repose sur un algorithme de recherche de chemin dans le graphe des configurations par diviser pour régner : pour savoir si on peut passer de la configuration $A$ à la configuration $B$ en $t$ étapes, o

Dernier blocage : Écarté au tri préalable : Le théorème de Savitch NPSPACE = PSPACE demande une reconstruction complète des configurations, du non-déterminisme et de la complexité en espace.

### E030 · chapitre 14 · Théorème ()
Statut annoncé par le livre : — · essais : 0

> : $TQBF$ est complet pour la classe $PSPACE$ [CONNU]

Dernier blocage : Écarté au tri préalable : La complétude PSPACE de TQBF nécessite la théorie des classes de complexité, des réductions et des formules booléennes quantifiées.

### E031 · chapitre 14 · Théorème ()
Statut annoncé par le livre : — · essais : 0

> : $STCON$ est complet pour la classe $NL$ [CONNU]

Dernier blocage : Écarté au tri préalable : Cela exige de formaliser les classes NL et les réductions en espace logarithmique ainsi que la complétude, soit une théorie de la complexité bien plus vaste que quelques définitions locales.

### E032 · chapitre 14 · Théorème ()
Statut annoncé par le livre : PROUVÉ · essais : 0

> : $PH \subseteq PSPACE$

Dernier blocage : Écarté au tri préalable : Cela nécessite de reconstruire les hiérarchies PH et PSPACE, les machines alternantes ou quantificateurs bornés et les inclusions entre classes, ce qui dépasse largement une formalisation courte et locale.

