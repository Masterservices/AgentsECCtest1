# Version rectifiée (v1) — Le Lambda-calcul

La version 0 reste intacte (`chapitres_v0/` et le PDF d'origine). La v1 (`chapitres_v1/`, PDF suffixé `-v1`) applique
des retouches ciblées proposées par un rédacteur et acceptées par un vérificateur d'un autre modèle.

**49 retouches appliquées** sur 30 remarques des jurys.

## Retouches appliquées

### Chapitre 1 — R1 (grand public, Directeur commercial)
Remarque : Clarifier le positionnement face aux manuels de référence existants  
Rédaction : qwen-3.7-max-thinking · vérification : xiaomi-mimo-2.6

> Avant : sans que le comportement global du système ne change.  **Définition** Un terme du lambda-calcul

> Après : sans que le comportement global du système ne change. Pour formaliser cette intuition, nous devons d'abord définir rigoureusement la syntaxe de ces termes.  **Définition** Un terme du lambda-calcul

### Chapitre 1 — R1 (grand public, Directeur commercial)
Remarque : Clarifier le positionnement face aux manuels de référence existants  
Rédaction : qwen-3.7-max-thinking · vérification : xiaomi-mimo-2.6

> Avant : ### Le pari de Church 1936 : définir le calculable sans machine

> Après : ### Le pari de Church (1936) : définir le calculable sans machine

### Chapitre 1 — R1 (grand public, Directeur commercial)
Remarque : Clarifier le positionnement face aux manuels de référence existants  
Rédaction : qwen-3.7-max-thinking · vérification : xiaomi-mimo-2.6

> Avant : Définir le calculable sans machine, c'est affirmer que la fonction est première, et que la machine n'en est qu'une traduction possible, parmi d'autres.  **Définition** La thèse de Church postule

> Après : Définir le calculable sans machine, c'est affirmer que la fonction est première, et que la machine n'en est qu'une traduction possible, parmi d'autres. Cette intuition se cristallise dans la définition suivante.  **Définition** La thèse de Church postule

### Chapitre 1 — R16 (académique, Pédagogue universitaire)
Remarque : Préciser dès l'introduction les prérequis mathématiques attendus (logique, induction structurelle) pour calibrer le niveau d'entrée.  
Rédaction : qwen-3.7-max-thinking · vérification : xiaomi-mimo-2.6 (corrigée par le vérificateur)

> Avant : Toute fonction effectivement calculable est lambda-définissable (Church 1936). Ce que ce tome reconstruit

> Après : Toute fonction effectivement calculable est lambda-définissable, selon la thèse de Church (1936). Dans ce même travail, Church établit l'indécidabilité de l'Entscheidungsproblem pour la logique du premier ordre, la lambda-définissabilité étant le moyen technique employé pour cette démonstration. Ce que ce tome reconstruit

### Chapitre 1 — R1 (grand public, Directeur commercial)
Remarque : Clarifier le positionnement face aux manuels de référence existants  
Rédaction : qwen-3.7-max-thinking · vérification : xiaomi-mimo-2.6

> Avant : Le lambda-calcul et la machine de Turing sont équivalents en puissance, mais leurs modèles de coût sont incommensurables sans une traduction explicite.  **Définition** La puissance de calcul désigne

> Après : Le lambda-calcul et la machine de Turing sont équivalents en puissance, mais leurs modèles de coût sont incommensurables sans une traduction explicite. Cela nous amène à distinguer formellement ces notions.  **Définition** La puissance de calcul désigne

### Chapitre 1 — R1 (grand public, Directeur commercial)
Remarque : Clarifier le positionnement face aux manuels de référence existants  
Rédaction : qwen-3.7-max-thinking · vérification : xiaomi-mimo-2.6

> Avant : Une traduction est une fonction qui mappe les termes d'un modèle vers un autre.

> Après : Une traduction est une fonction qui associe les termes d'un modèle à ceux d'un autre.

### Chapitre 1 — R1 (grand public, Directeur commercial)
Remarque : Clarifier le positionnement face aux manuels de référence existants  
Rédaction : qwen-3.7-max-thinking · vérification : xiaomi-mimo-2.6

> Avant : Le lambda-calcul et les machines de Turing ont la même puissance de calcul (Turing 1937). Cependant, l'équivalence

> Après : Le lambda-calcul et les machines de Turing ont la même puissance de calcul, comme l'a montré Turing (1937). Cependant, l'équivalence

### Chapitre 1 — R1 (grand public, Directeur commercial)
Remarque : Clarifier le positionnement face aux manuels de référence existants  
Rédaction : qwen-3.7-max-thinking · vérification : xiaomi-mimo-2.6

> Avant : Pour ce faire, chaque affirmation portera une étiquette explicite, et chaque section suivra une trame immuable pour guider votre compréhension.  **Définition** Le registre des statuts comporte

> Après : Pour ce faire, chaque affirmation portera une étiquette explicite, et chaque section suivra une trame immuable pour guider votre compréhension. Voici le détail de ce registre et de cette trame.  **Définition** Le registre des statuts comporte

### Chapitre 1 — R1 (grand public, Directeur commercial)
Remarque : Clarifier le positionnement face aux manuels de référence existants  
Rédaction : qwen-3.7-max-thinking · vérification : xiaomi-mimo-2.6

> Avant : L'affirmation « La bêta-réduction est confluente » est CONNUE (Church et Rosser 1936).

> Après : L'affirmation « La bêta-réduction est confluente » est CONNUE, d'après Church et Rosser (1936).

### Chapitre 1 — R1 (grand public, Directeur commercial)
Remarque : Clarifier le positionnement face aux manuels de référence existants  
Rédaction : qwen-3.7-max-thinking · vérification : xiaomi-mimo-2.6

> Avant : Cette traduction conserve la puissance, mais elle redistribue les coûts sur sept dimensions fondamentales.  **Définition** Les sept ressources de RTC

> Après : Cette traduction conserve la puissance, mais elle redistribue les coûts sur sept dimensions fondamentales. Ces dimensions, que nous appellerons ressources, sont définies comme suit.  **Définition** Les sept ressources de RTC

### Chapitre 1 — R1 (grand public, Directeur commercial)
Remarque : Clarifier le positionnement face aux manuels de référence existants  
Rédaction : qwen-3.7-max-thinking · vérification : xiaomi-mimo-2.6

> Avant : Chaque traduction du lambda-calcul vers un autre modèle (machine abstraite, graphe, système typé) préserve la puissance de calcul mais déplace le coût entre ces sept ressources (Accattoli et Dal Lago 2016 ; Lamping 1990). Le typage, en particulier, échange de l'expressivité contre une garantie de terminaison, achetant ainsi du temps au prix de la précision (Pierce 2002).

> Après : Chaque traduction du lambda-calcul vers un autre modèle (machine abstraite, graphe, système typé) préserve la puissance de calcul mais déplace le coût entre ces sept ressources, comme l'ont étudié Accattoli et Dal Lago (2016) ainsi que Lamping (1990). Le typage, en particulier, échange de l'expressivité contre une garantie de terminaison, achetant ainsi du temps au prix de la précision, selon les travaux de Pierce (2002).

### Chapitre 1 — R1 (grand public, Directeur commercial)
Remarque : Clarifier le positionnement face aux manuels de référence existants  
Rédaction : qwen-3.7-max-thinking · vérification : xiaomi-mimo-2.6

> Avant : Considérons la réduction optimale introduite par Lamping 1990.

> Après : Considérons la réduction optimale introduite par Lamping (1990).

### Chapitre 1 — R1 (grand public, Directeur commercial)
Remarque : Clarifier le positionnement face aux manuels de référence existants  
Rédaction : qwen-3.7-max-thinking · vérification : xiaomi-mimo-2.6

> Avant : 1. **CONNU** (Church et Rosser 1936). *Intuition*

> Après : 1. **CONNU**, d'après Church et Rosser (1936). *Intuition*

### Chapitre 1 — R1 (grand public, Directeur commercial)
Remarque : Clarifier le positionnement face aux manuels de référence existants  
Rédaction : qwen-3.7-max-thinking · vérification : xiaomi-mimo-2.6

> Avant : 2. **CONNU** (Accattoli et Dal Lago 2016). *Intuition*

> Après : 2. **CONNU**, d'après Accattoli et Dal Lago (2016). *Intuition*

### Chapitre 1 — R1 (grand public, Directeur commercial)
Remarque : Clarifier le positionnement face aux manuels de référence existants  
Rédaction : qwen-3.7-max-thinking · vérification : xiaomi-mimo-2.6

> Avant : 2. « L'évaluation de gauche à droite (leftmost-outermost) est invariante

> Après : 2. « L'évaluation de gauche à droite (la plus à gauche et la plus externe) est invariante

### Chapitre 1 — R1 (grand public, Directeur commercial)
Remarque : Clarifier le positionnement face aux manuels de référence existants  
Rédaction : qwen-3.7-max-thinking · vérification : xiaomi-mimo-2.6

> Avant : 5. **CONNU** (Howard 1980). *Intuition*

> Après : 5. **CONNU**, d'après Howard (1980). *Intuition*

### Chapitre 2 — R1 (grand public, Directeur commercial)
Remarque : Clarifier le positionnement face aux manuels de référence existants  
Rédaction : deepseek-v4.1-flash · vérification : qwen-3.7-max

> Avant : En mathématiques, la fonction $f(x) = x^2$ est strictement identique à la fonction $g(y) = y^2$. Le nom du paramètre formel n'a aucune importance ; il n'est qu'un placeholder.

> Après : En mathématiques, la fonction $f(x) = x^2$ est strictement identique à la fonction $g(y) = y^2$. Le nom du paramètre formel n'a aucune importance ; il n'est qu'un simple emplacement syntaxique.

### Chapitre 2 — R1 (grand public, Directeur commercial)
Remarque : Clarifier le positionnement face aux manuels de référence existants  
Rédaction : deepseek-v4.1-flash · vérification : qwen-3.7-max

> Avant : Toute occurrence de $x$ dans $M$ est dite *liée*, sauf si elle est masquée par un lieur intérieur (on parle alors de *shadowing* ou masquage).

> Après : Toute occurrence de $x$ dans $M$ est dite *liée*, sauf si elle est masquée par un lieur intérieur (on parle alors de masquage).

### Chapitre 2 — R1 (grand public, Directeur commercial)
Remarque : Clarifier le positionnement face aux manuels de référence existants  
Rédaction : deepseek-v4.1-flash · vérification : qwen-3.7-max

> Avant : Ces trois dimensions — taille, profondeur, largeur — sont les axes along lesquels le coût de la réduction se répartira.

> Après : Ces trois dimensions — taille, profondeur, largeur — sont les axes le long desquels le coût de la réduction se répartira.

### Chapitre 2 — R16 (académique, Pédagogue universitaire)
Remarque : Préciser dès l'introduction les prérequis mathématiques attendus (logique, induction structurelle) pour calibrer le niveau d'entrée.  
Rédaction : deepseek-v4.1-flash · vérification : qwen-3.7-max

> Avant : La **taille** $|M|$, qui correspond au nombre de nœuds de l'arbre, est définie inductivement :

> Après : La **taille** $|M|$, qui correspond au nombre total de nœuds de l'arbre — feuilles (variables) et nœuds internes (abstractions, applications) — est définie inductivement :

### Chapitre 2 — R16 (académique, Pédagogue universitaire)
Remarque : Préciser dès l'introduction les prérequis mathématiques attendus (logique, induction structurelle) pour calibrer le niveau d'entrée.  
Rédaction : deepseek-v4.1-flash · vérification : qwen-3.7-max

> Avant : Notons que sa taille $|\Omega| = 7$ et sa profondeur $d(\Omega) = 3$ sont minimales pour un terme divergeant pur.

> Après : Notons que sa taille $|\Omega| = 9$ et sa profondeur $d(\Omega) = 3$ sont minimales pour un terme divergeant pur.

### Chapitre 2 — R1 (grand public, Directeur commercial)
Remarque : Clarifier le positionnement face aux manuels de référence existants  
Rédaction : deepseek-v4.1-flash · vérification : qwen-3.7-max

> Avant : Cependant, si nous mesurons la *taille physique* du terme (sa représentation en mémoire sous forme de chaîne de caractères ou de bits), le nom de la $k$-ième variable nécessite $\lceil \log_2(k) \rceil$ bits. La somme des tailles des noms pour $n$ variables est $\sum_{k=1}^n \log_2(k) \approx n \log_2(n)$.

> Après : Cependant, si nous mesurons la *taille physique* du terme (sa représentation en mémoire sous forme de chaîne de caractères ou de bits), le nom de la $k$-ième variable nécessite $\lceil \log_2(k) \rceil$ bits. Les variables libres, au plus $n$, sont traitées de la même manière et le compteur peut être borné par $2n$. La somme des tailles des noms est donc au plus $\sum_{k=1}^{2n} \lceil \log_2(k) \rceil \le 2n \lceil \log_2(2n) \rceil$ ; les symboles de liaison, les points et les parenthèses ajoutent $O(n)$ bits. D'où une taille totale en $O(n \log n)$, l'ordre $n \log n$ étant atteint lorsque les $n$ lieurs reçoivent des noms distincts de longueur logarithmique.

### Chapitre 2 — R1 (grand public, Directeur commercial)
Remarque : Clarifier le positionnement face aux manuels de référence existants  
Rédaction : deepseek-v4.1-flash · vérification : qwen-3.7-max

> Avant : Si $T$ contient $k$ abstractions imbriquées au-dessus d'une occurrence de $j$, le terme $S$ sera décalé $k$ fois, générant $k$ copies successives de taille croissante. Dans le pire cas (un terme $T$ de la forme $\lambda \lambda \dots \lambda j$ avec $n/2$ abstractions), le coût temporel et spatial est quadratique par rapport à la taille des termes d'entrée.

> Après : Si $T$ contient $k$ abstractions imbriquées au-dessus d'une occurrence de $j$, le terme $S$ est décalé $k$ fois, chaque décalage parcourant et recopiant les $m$ nœuds de $S$ ; le coût est donc $O(km)$. Comme $k \le n$, on obtient $O(nm)$ ; si les $k$ copies sont matérialisées, le résultat occupe au plus $O(nm)$ nœuds. Le cas $T = \lambda\cdots\lambda j$ avec $k = \Theta(n)$ et $m = \Theta(n)$ montre que cette borne est atteinte, donc le coût est quadratique lorsque $n$ et $m$ sont du même ordre.

### Chapitre 4 — R1 (grand public, Directeur commercial)
Remarque : Clarifier le positionnement face aux manuels de référence existants  
Rédaction : qwen-3.7-max-thinking · vérification : xiaomi-mimo-2.6

> Avant : Nous attribuerons ce résultat majeur à ses découvreurs (CONNU, Church et Rosser 1936), tout en délimitant

> Après : Nous attribuerons ce résultat majeur à ses découvreurs, Church et Rosser (1936), tout en délimitant

### Chapitre 4 — R1 (grand public, Directeur commercial)
Remarque : Clarifier le positionnement face aux manuels de référence existants  
Rédaction : qwen-3.7-max-thinking · vérification : xiaomi-mimo-2.6

> Avant : L'idée, que l'on doit à Tait et Martin-Löf (et magistralement exposée par Barendregt 1984 et Hindley et Seldin 2008), est d'autoriser

> Après : L'idée, que l'on doit à Tait et Martin-Löf (et magistralement exposée par Barendregt (1984) et Hindley et Seldin (2008)), est d'autoriser

### Chapitre 4 — R1 (grand public, Directeur commercial)
Remarque : Clarifier le positionnement face aux manuels de référence existants  
Rédaction : qwen-3.7-max-thinking · vérification : xiaomi-mimo-2.6

> Avant : Cette définition capture l'idée de « réduire autant de redexes que l'on veut, en une seule étape globale ». Pour prouver que $\Rightarrow$ possède la propriété du diamant, nous avons d'abord besoin d'un lemme technique crucial concernant la substitution.

> Après : Cette définition capture l'intuition de « réduire autant de redexes que l'on veut, en une seule étape globale ». Afin de faire le pont entre cette intuition et la preuve formelle que $\Rightarrow$ possède la propriété du diamant, nous établissons d'abord un lemme technique crucial concernant la substitution.

### Chapitre 4 — R1 (grand public, Directeur commercial)
Remarque : Clarifier le positionnement face aux manuels de référence existants  
Rédaction : qwen-3.7-max-thinking · vérification : xiaomi-mimo-2.6

> Avant : ce qui reste OUVERT ou relève de l'étude des ressources (Lamping 1990 ; Accattoli et Dal Lago 2016).

> Après : ce qui reste OUVERT ou relève de l'étude des ressources, comme l'ont exploré Lamping (1990) ainsi qu'Accattoli et Dal Lago (2016).

### Chapitre 4 — R1 (grand public, Directeur commercial)
Remarque : Clarifier le positionnement face aux manuels de référence existants  
Rédaction : qwen-3.7-max-thinking · vérification : xiaomi-mimo-2.6

> Avant : a été prouvé pour la première fois par Church et Rosser en 1936. C'est ce théorème

> Après : a été prouvé pour la première fois par Church et Rosser (1936). C'est ce théorème

### Chapitre 4 — R1 (grand public, Directeur commercial)
Remarque : Clarifier le positionnement face aux manuels de référence existants  
Rédaction : qwen-3.7-max-thinking · vérification : xiaomi-mimo-2.6

> Avant : Chaque traduction conserve la puissance de calcul (Church 1936 ; Turing 1937), mais déplace le coût.

> Après : Chaque traduction conserve la puissance de calcul, établie par Church (1936) et Turing (1937), mais déplace le coût.

### Chapitre 4 — R16 (académique, Pédagogue universitaire)
Remarque : Préciser dès l'introduction les prérequis mathématiques attendus (logique, induction structurelle) pour calibrer le niveau d'entrée.  
Rédaction : qwen-3.7-max-thinking · vérification : xiaomi-mimo-2.6

> Avant : **Exercice 5 : Pouvoir de la réduction parallèle (PROUVÉ)** Montrez que la réduction parallèle $\Rightarrow$ peut faire en un seul pas ce que $\twoheadrightarrow_\beta$ fait en plusieurs pas. Plus précisément, prouvez que si $M \Rightarrow M'$, alors le nombre de pas bêta séquentiels ($\to_\beta$) nécessaires pour aller de $M$ à $M'$ est borné. Donnez une borne supérieure explicite en fonction de la taille du terme $M$ ou du nombre de ses redexes initiaux. (Statut de la borne : PROUVÉ).

> Ajout :   **Exercice 6 : Chemins distincts et diagramme de rejoint** Exhibez deux chemins de réduction distincts pour le terme $M = (\lambda x. x\, x) ((\lambda y. y) z)$ et vérifiez la confluence en construisant le diagramme de rejoint. *Indication de correction :* La réduction externe donne $((\lambda y. y) z) ((\lambda y. y) z)$ qui rejoint $z\, z$ en deux pas, tandis que la réduction interne donne $(\lambda x. x\, x) z$ qui rejoint $z\, z$ en un pas.  **Exercice 7 : Absence de forme normale** Montrez que le terme $M' = (\lambda x. x\, x) (\lambda x. x\, x) \, z$ n'a pas de forme normale. *Indication de correction :* Le sous-terme $\Omega = (\lambda x. x\, x) (\lambda x. x\, x)$ se réduit à lui-même indéfiniment, créant une boucle infinie qui empêche toute atteinte d'une forme normale.

### Chapitre 5 — R16 (académique, Pédagogue universitaire)
Remarque : Préciser dès l'introduction les prérequis mathématiques attendus (logique, induction structurelle) pour calibrer le niveau d'entrée.  
Rédaction : deepseek-v4.1-flash · vérification : qwen-3.7-max

> Avant : Les stratégies purement syntaxiques du lambda-calcul se traduisent, dans la théorie des langages de programmation, par des contrats d'évaluation.

> Après : Les stratégies purement syntaxiques du lambda-calcul se traduisent, dans la théorie des langages de programmation, par des contrats d'évaluation ; la formulation moderne de l'appel par nom et de l'appel par valeur, et l'étude systématique de leurs propriétés opérationnelles, ont été exposées par Plotkin (1977), « Call-by-Name, Call-by-Value and the Lambda-Calculus ».

### Chapitre 6 — R1 (grand public, Directeur commercial)
Remarque : Clarifier le positionnement face aux manuels de référence existants  
Rédaction : qwen-3.7-max-thinking · vérification : xiaomi-mimo-2.6

> Avant : Enfin, nous situerons la puissance de représentation du calcul et la nature de la divergence comme ressource.

> Après : Enfin, nous situerons la puissance de représentation du calcul et la nature de la divergence comme absence de borne de terminaison.

### Chapitre 6 — R1 (grand public, Directeur commercial)
Remarque : Clarifier le positionnement face aux manuels de référence existants  
Rédaction : qwen-3.7-max-thinking · vérification : xiaomi-mimo-2.6

> Avant : ### Ressource temps infinie : que mesure-t-on d'une divergence ?

> Après : ### Absence de borne de terminaison : que mesure-t-on d'une divergence ?

### Chapitre 6 — R1 (grand public, Directeur commercial)
Remarque : Clarifier le positionnement face aux manuels de référence existants  
Rédaction : qwen-3.7-max-thinking · vérification : xiaomi-mimo-2.6

> Avant : Nous nous limiterons ici à l'observation de tête comme seule ressource extraite d'un calcul infini.

> Après : Nous nous limiterons ici à l'observation de tête comme seule information extraite de cas non bornés.

### Chapitre 6 — R16 (académique, Pédagogue universitaire)
Remarque : Préciser dès l'introduction les prérequis mathématiques attendus (logique, induction structurelle) pour calibrer le niveau d'entrée.  
Rédaction : qwen-3.7-max-thinking · vérification : xiaomi-mimo-2.6

> Avant : **Énoncé (PROUVÉ).** Pour tout $n \ge 1$, le terme $t_n$ a une taille $|t_n| = O(n)$, et se réduit en exactement $n$ pas gauche-extérieur vers une forme normale de taille $2^{\Theta(n)}$.

> Après : **Énoncé (PROUVÉ).** Pour tout $n \ge 1$, le terme $t_n$ a une taille $|t_n| = O(n)$, et se réduit en exactement $n$ pas vers une forme normale de taille $2^{\Theta(n)}$. Ce nombre de pas est identique pour la réduction de tête, l'ordre normal (gauche-extérieur) et l'ordre applicatif, car les arguments successifs ne contiennent aucun redex. Rappelons formellement que $f(n) = O(g(n))$ signifie qu'il existe $c > 0$ et $n_0$ tels que pour tout $n \ge n_0$, $f(n) \le c \cdot g(n)$, tandis que $h(n) = 2^{\Theta(n)}$ indique qu'il existe $c_1, c_2 > 0$ et $n_0$ tels que pour tout $n \ge n_0$, $2^{c_1 n} \le h(n) \le 2^{c_2 n}$.

### Chapitre 9 — R16 (académique, Pédagogue universitaire)
Remarque : Préciser dès l'introduction les prérequis mathématiques attendus (logique, induction structurelle) pour calibrer le niveau d'entrée.  
Rédaction : deepseek-v4.1-flash · vérification : qwen-3.7-max (corrigée par le vérificateur)

> Avant : - Cas (Abs) : $M = \lambda y.M_1$. On a $\Gamma, y:\rho \vdash M_1 : \sigma_2$. Par hypothèse d'induction (et en utilisant le lemme d'échange ci-dessous si nécessaire pour réordonner les variables), on obtient $\Gamma, x:\tau, y:\rho \vdash M_1 : \sigma_2$. La règle (Abs) conclut. $\blacksquare$

> Après : - Cas (Abs) : $M = \lambda y.M_1$. La prémisse est $\Gamma, y:\rho \vdash M_1 : \sigma_2$ avec $\sigma = \rho \to \sigma_2$. On veut montrer $\Gamma, x:\tau, y:\rho \vdash M_1 : \sigma_2$.   - Si $y \neq x$ (variable liée fraîche par rapport à la variable ajoutée), par hypothèse d'induction on obtient $\Gamma, y:\rho, x:\tau \vdash M_1 : \sigma_2$, puis par le lemme d'échange ci-dessous, $\Gamma, x:\tau, y:\rho \vdash M_1 : \sigma_2$. La règle (Abs) donne $\Gamma, x:\tau \vdash \lambda y.M_1 : \rho \to \sigma_2$.   - Si $y = x$ (interaction entre la variable liée et la variable ajoutée), le contexte $\Gamma, x:\tau, x:\rho$ serait mal formé (déclaration dupliquée de $x$). Par la convention de Barendregt, on renomme $y$ en une variable fraîche $y'$ distincte de $x$ (à $\equiv_\alpha$ près), ce qui ramène au sous-cas précédent. $\blacksquare$

### Chapitre 9 — R16 (académique, Pédagogue universitaire)
Remarque : Préciser dès l'introduction les prérequis mathématiques attendus (logique, induction structurelle) pour calibrer le niveau d'entrée.  
Rédaction : deepseek-v4.1-flash · vérification : qwen-3.7-max

> Avant : *Preuve :* La preuve est une induction directe sur la dérivation, reposant sur le fait que la règle (Var) ne dépend que de la présence de la variable dans le contexte, et non de sa position absolue dans la liste. $\blacksquare$

> Après : *Preuve :* Par induction sur la dérivation de $\Gamma_1, x:\sigma, y:\tau, \Gamma_2 \vdash M : \rho$. - Cas (Var) : $M = z$ avec $z:\rho$ dans le contexte.   - Si $z = x$, alors $\rho = \sigma$ et $x:\sigma$ appartient à $\Gamma_1, y:\tau, x:\sigma, \Gamma_2$. La règle (Var) s'applique.   - Si $z = y$, alors $\rho = \tau$ et $y:\tau$ appartient à $\Gamma_1, y:\tau, x:\sigma, \Gamma_2$. La règle (Var) s'applique.   - Si $z \neq x$ et $z \neq y$, alors $z:\rho$ appartient à $\Gamma_1$ ou $\Gamma_2$, donc à $\Gamma_1, y:\tau, x:\sigma, \Gamma_2$. La règle (Var) s'applique. - Cas (App) : $M = M_1\,M_2$. Les prémisses sont $\Gamma_1, x:\sigma, y:\tau, \Gamma_2 \vdash M_1 : \alpha \to \rho$ et $\Gamma_1, x:\sigma, y:\tau, \Gamma_2 \vdash M_2 : \alpha$. Par hypothèse d'induction, ces jugements restent valides avec le contexte permuté. La règle (App) conclut. - Cas (Abs) : $M = \lambda z.M_1$. L

### Chapitre 9 — R1 (grand public, Directeur commercial)
Remarque : Clarifier le positionnement face aux manuels de référence existants  
Rédaction : deepseek-v4.1-flash · vérification : qwen-3.7-max

> Avant : Pour éviter les problèmes de capture de variables, nous adoptons la convention de Barendregt (Barendregt 1984 ; Hindley et Seldin 2008) : les variables liées dans $M$ sont choisies de manière à être distinctes des variables libres de $N$ et de celles de $\Gamma$.

> Après : Pour éviter les problèmes de capture de variables, nous adoptons la convention de Barendregt (Barendregt 1984 ; Hindley et Seldin 2008) : les variables liées dans $M$ sont choisies de manière à être distinctes des variables libres de $N$ (notées $FV(N)$, conformément au chapitre 2) et de celles de $\Gamma$, à $\equiv_\alpha$ près.

### Chapitre 10 — R1 (grand public, Directeur commercial)
Remarque : Clarifier le positionnement face aux manuels de référence existants  
Rédaction : qwen-3.7-max-thinking · vérification : xiaomi-mimo-2.6

> Avant : Nous allons voir comment le typage simple achète la garantie absolue de terminaison, quelle est l'architecture mathématique de cet achat, et quel en est le prix réel en termes d'expressivité et de complexité.

> Après : Nous allons voir comment le typage simple offre la garantie absolue de terminaison, quelle est l'architecture mathématique de cette garantie, et quel en est le prix réel en termes d'expressivité et de complexité.

### Chapitre 10 — R1 (grand public, Directeur commercial)
Remarque : Clarifier le positionnement face aux manuels de référence existants  
Rédaction : qwen-3.7-max-thinking · vérification : xiaomi-mimo-2.6

> Avant : La terminaison, nous le verrons, n'est pas une propriété gratuite ; c'est une ressource qui se paie.

> Après : La terminaison, nous le verrons, n'est pas une propriété gratuite ; elle s'obtient au prix d'une restriction de l'expressivité.

### Chapitre 10 — R1 (grand public, Directeur commercial)
Remarque : Clarifier le positionnement face aux manuels de référence existants  
Rédaction : qwen-3.7-max-thinking · vérification : xiaomi-mimo-2.6

> Avant : ### Anatomie de l'argument : saturation et passage à la flèche

> Après : ### Structure de la preuve : saturation et passage à la flèche

### Chapitre 10 — R1 (grand public, Directeur commercial)
Remarque : Clarifier le positionnement face aux manuels de référence existants  
Rédaction : qwen-3.7-max-thinking · vérification : xiaomi-mimo-2.6

> Avant : Cette définition par induction sur la structure finie des types simples est le cœur battant de la preuve.

> Après : Cette définition par induction sur la structure finie des types simples est l'élément central de la preuve.

### Chapitre 10 — R1 (grand public, Directeur commercial)
Remarque : Clarifier le positionnement face aux manuels de référence existants  
Rédaction : qwen-3.7-max-thinking · vérification : xiaomi-mimo-2.6

> Avant : C'est ici que le typage achète la terminaison : en interdisant les types cycliques, il empêche la duplication incontrôlée d'un terme par lui-même.

> Après : C'est ici que le typage garantit la terminaison : en interdisant les types cycliques, il empêche la duplication incontrôlée d'un terme par lui-même.

### Chapitre 10 — R1 (grand public, Directeur commercial)
Remarque : Clarifier le positionnement face aux manuels de référence existants  
Rédaction : qwen-3.7-max-thinking · vérification : xiaomi-mimo-2.6

> Avant : Pour bien comprendre le coût de la substitution et comment la terminaison peut être prouvée sans l'artillerie lourde des ensembles de réductibilité, isolons un fragment

> Après : Pour bien comprendre le coût de la substitution et comment la terminaison peut être prouvée sans l'appareil formel des ensembles de réductibilité, isolons un fragment

### Chapitre 10 — R1 (grand public, Directeur commercial)
Remarque : Clarifier le positionnement face aux manuels de référence existants  
Rédaction : qwen-3.7-max-thinking · vérification : xiaomi-mimo-2.6

> Avant : Le typage achète l'arrêt du calcul, mais il ne garantit pas que cet arrêt survienne avant la mort thermique de l'univers.

> Après : Le typage garantit l'arrêt du calcul, mais il n'assure pas que cet arrêt survienne en un temps de calcul raisonnable.

### Chapitre 10 — R1 (grand public, Directeur commercial)
Remarque : Clarifier le positionnement face aux manuels de référence existants  
Rédaction : qwen-3.7-max-thinking · vérification : xiaomi-mimo-2.6

> Avant : 2. **Anatomie de l'échec sans types** : Expliquez précisément pourquoi

> Après : 2. **Structure de l'échec sans types** : Expliquez précisément pourquoi

### Chapitre 11 — R16 (académique, Pédagogue universitaire)
Remarque : Préciser dès l'introduction les prérequis mathématiques attendus (logique, induction structurelle) pour calibrer le niveau d'entrée.  
Rédaction : deepseek-v4.1-flash · vérification : qwen-3.7-max

> Avant : Si les prémisses de cette idée remontent aux travaux de Curry et de Howard, c'est la synthèse de Howard 1980 sur la notion de « formules-as-types » qui a cristallisé le paradigme moderne : une proposition logique est un type, et une preuve de cette proposition est un programme de ce type.

> Après : Si les prémisses de cette idée remontent aux travaux de Curry et de Howard, c'est la synthèse de Howard 1980 sur la notion de « formules-as-types » qui a cristallisé le paradigme moderne : une proposition logique est un type, et une preuve de cette proposition est un programme de ce type. Pour une présentation systématique de la correspondance de Curry-Howard et de ses extensions, on se reportera à Girard, Lafont et Taylor, Proofs and Types, Cambridge University Press, 1989.

### Chapitre 13 — R1 (grand public, Directeur commercial)
Remarque : Clarifier le positionnement face aux manuels de référence existants  
Rédaction : qwen-3.7-max-thinking · vérification : xiaomi-mimo-2.6

> Avant : En deux pas bêta, nous obtenons un terme où $x$ apparaît 4 fois.

> Ajout : Pour isoler ce phénomène sur un terme clos de taille $\le 10$, considérons $\Omega = (\lambda x. x x) (\lambda x. x x)$, qui compte 9 nœuds. En un unique pas bêta, la substitution doit répliquer le sous-terme $\lambda x. x x$ (taille 4) vers les deux occurrences de la variable, ce qui représente un travail effectif de 8 nœuds écrits pour un seul pas compté. (Statut : EXPÉRIMENTAL).

### Chapitre 15 — R1 (grand public, Directeur commercial)
Remarque : Clarifier le positionnement face aux manuels de référence existants  
Rédaction : deepseek-v4.1-flash · vérification : qwen-3.7-max

> Avant : Cette méthode nous prémunit contre le flou artistique. Elle nous force à quantifier le prix de chaque abstraction.

> Ajout : Ce que la grille ressources × traductions rend visible, et qu'une présentation classique — centrée sur un formalisme unique, ses règles et ses théorèmes — laisse dans l'ombre, n'est pas seulement l'existence de traductions possibles, mais la répartition des coûts entre ressources hétérogènes. Une telle présentation peut établir qu'un calcul et son codomaine ont la même puissance sans montrer que cette puissance se paie ailleurs : en taille de termes, en accès à l'environnement, en décalages, en partage structurel ou en précision statique. La grille oblige à lire chaque traduction comme un vecteur de gains et de pertes, et non comme une simple équivalence ; elle rend comparables des choix qui, dans un exposé mono-formaliste, restent dispersés ou implicites, et elle affiche pour chaque case le statut épistémologique de l'affirmation. C'est cette comparaison, et non la seule conservation de

## Remarques reportées ou non appliquées

- R1.1 () :  — **reportée** : La demande exige de redéfinir le public cible et d'adapter l'ensemble du contenu en conséquence, ce qui revient à réécrire le livre et à modifier son plan. Le tome est structuré autour de preuves formelles complètes et d'un registre de statuts qui supposent un lectorat déjà initié à la logique et à l'induction.
- R1.3 () :  — **reportée** : Reporter les preuves formelles en annexes modifierait l'architecture interne de chaque chapitre, dont la trame (intuition, définition, énoncé, preuve, exemple, exercice) est construite autour de la démonstration in situ. Cela changerait la promesse du tome, qui est de démontrer plutôt que d'admettre, et nécessiterait une réécriture complète des chapitres 2 à 14.
- R1.7 () :  — **reportée** : Le registre des statuts (PROUVÉ, CONNU, EXPÉRIMENTAL, CONJECTURE, RÉFUTÉ, OUVERT) est défini au chapitre 1 comme un outil de lecture central et constitue la trame annoncée du tome ; le supprimer contredirait la structure déclarée du livre. Adapter le ton au grand public modifierait en outre le public cible et imposerait une réécriture générale.
- R1.10 : doublon de R1.7
- R1.12 () :  — **reportée** : Remplacer les preuves formelles par des récits historiques et des analogies concrètes revient à changer la nature du livre (de démonstratif à divulgatif) et à réécrire l'intégralité des chapitres 2 à 14. La condition « si visée grand public » suppose un changement de public déjà refusé (voir R1.1).
- R1.13 : doublon de R1.7
- R1.14 : doublon de R1.3
- R1.15 : doublon de R1.6
- R16.5 () :  — **reportée** : Intégrer des extraits de preuves assistées par ordinateur introduit un type de contenu absent du plan, nécessite le choix d'un environnement logiciel spécifique (risque de citer une marque) et modifierait la voix du livre. Cela dépasse la retouche ciblée et demanderait une refonte éditoriale.
- R16.7 : doublon de R1.7
- R16.9 : doublon de R1.4
- R16.10 () :  — **reportée** : Le jury mentionne Kleene, Girard, Statman et des « travaux récents sur le coût optimal » sans fournir d'année ni de titre exact. Les règles du tome interdisent d'ajouter une référence non vérifiée (auteur + année + titre certain). La demande exige en outre des recherches bibliographiques nouvelles.
- R16.11 : doublon de R1.2
- R16.12 () :  — **reportée** : Ajouter une section dédiée créerait une unité structurelle absente du plan des seize chapitres. Le chapitre 16 comporte déjà un bilan des limites (« Ce que le tome ne fait pas ») et le chapitre 13 discute « Ce que l'invariance ne dit pas » ; une nouvelle section modifierait le découpage et la numérotation.
- R16.13 () :  — **reportée** : Un index des notations et symboles est un ajout structurel absent du plan ; sa réalisation exige un parcours transversal de l'ouvrage entier et un travail éditorial (pagination croisée, entrées multiples) qui dépasse la retouche ciblée et modifierait la structure du volume.
- R16.14 : doublon de R16.4
- R1.2 (chapitre 1) : rejetée par le vérificateur : La retouche introduit de manière abrupte un « programme RTC » et une métaréférence aux « sept ressources sur les termes » qui n'apparaissent nulle part dans le contexte. Cet ajout défensif et méta-textuel brise la voix, le plan et la cohérence du chapitre : il n'a pas s
- R1.9 (chapitre 1) : rejetée par le vérificateur : La retouche ne touche que le titre en passant de « Turing 1937 » à « Turing (1937) ». Cela rompt la notation déjà posée dans le même passage (« Turing 1937 a démontré » dans l'Intuition, titre d'origine) au profit d'une forme de citation qui n'est employée là que entre 
- R1.9 (chapitre 1) : rejetée par le vérificateur : La retouche est superflue et rompt la cohérence stylistique déjà en place dans le chapitre : la notation « Turing 1937 » sans parenthèses est utilisée dans le texte courant (« ce que Turing 1937 identifie », « Turing 1937 a démontré ») et en citation entre parenthèses e
- R1.11 (chapitre 1) : rejetée par le vérificateur : Dans les graphes de réduction optimale de Lamping, les nœuds de contrôle sont précisément appelés « fan-in » et « fan-out » (ou nœuds de duplication et de partage) ; les remplacer par « convergence et divergence » introduit une terminologie non standard, qui plus est am
- R1.9 (chapitre 1) : rejetée par le vérificateur : La retouche rompt la parallélisme de citation déjà posé dans la liste : les items CONNU 1, 2 et 5 emploient tous la forme (Auteur Année), sans « d'après ». Les éléments de correction du jury portent eux-mêmes « (Landin 1964) ». Aucune erreur factuelle ni référence inven
- R1.9 (chapitre 1) : rejetée par le vérificateur : La retouche crée des parenthèses imbriquées (« … et des limites de Church (1936)). »), ce qui alourdit la phrase et s'écarte de la voix du livre, où les années de référence s'écrivent déjà sous la forme (Auteur Année) en une seule incise — cf. (Accattoli et Dal Lago 201
- R1.6 (chapitre 1) : non traitée par le rédacteur : La section « conventions de notation et plan du volume » est absente du texte fourni du chapitre 1, et le chapitre 15 ne fait pas partie de la présente demande de correction.
- R1.11 (chapitre 1) : non traitée par le rédacteur : La consigne demande d'alléger les rappels de définitions posées au chapitre précédent. S'agissant du chapitre 1, il n'existe pas de chapitre précédent dans le texte fourni.
- R1.15 (chapitre 1) : non traitée par le rédacteur : La section « conventions de notation et plan du volume » est absente du texte fourni du chapitre 1.
- R1.5 (chapitre 2) : rejetée par le vérificateur : La retouche introduit une erreur logique majeure dans la preuve d'injectivité : elle affirme que « l'égalité des traductions se réduit [...] à $M =_\alpha N$ par hypothèse d'induction », ce qui est circulaire car c'est précisément l'implication (mêmes indices ⇒ alpha-éq
- R1.5 (chapitre 2) : rejetée par le vérificateur : La retouche introduit une incohérence d'unités avec le contexte immédiat : le texte original et la suite du paragraphe parlent explicitement de « taille en octets » et de « complexité super-linéaire de sa sérialisation textuelle », alors que la proposition remplace cett
- R1.5 (chapitre 2) : non traitée par le rédacteur : Le chapitre 9 n'est pas fourni : je n'ai pas pu vérifier que $|M|$, $FV(M)$ et $=_\alpha$ (le chapitre 2 emploie $=_\alpha$, non $\equiv_\alpha$) sont réutilisés à l'identique dans les jugements de typage. La preuve du théorème de congruence alpha n'a pas été complétée
- R16.1 (chapitre 2) : non traitée par le rédacteur : Le chapitre 6 et la famille $t_n$ ne sont pas fournis : je n'ai pas pu préciser si le nombre de pas correspond à la réduction de tête, à l'ordre normal ou à l'ordre applicatif, ni donner les trois valeurs. La partie concernant le chapitre 2 (distinction feuilles/nœuds 
- R1.9 (chapitre 4) : rejetée par le vérificateur : La retouche supprime le marqueur « CONNU », qui appartient à la convention systématique du chapitre (« PROUVÉ » pour les résultats démontrés dans le texte, « CONNU, auteur année » pour les théorèmes classiques cités) : elle rompt ainsi la cohérence interne, le plan et l
- R1.9 (chapitre 4) : rejetée par le vérificateur : La référence Church et Rosser 1936 n'est pas inventée : elle était déjà présente, l'année est exacte et la retouche reste ciblée. En revanche, elle supprime le marqueur « CONNU », qui dans ce passage distingue un théorème connu du dehors (à citer) d'un résultat démontré
- R1.9 (chapitre 4) : rejetée par le vérificateur : La retouche supprime le marqueur d'état « CONNU », qui fait partie de la notation déjà posée dans le livre et qui fait écho direct au « (PROUVÉ) » de la phrase précédente (même passage) : c'est un appariement de convention interne au chapitre, pas un simple artifice de 
- R16.4 (chapitre 4) : non traitée par le rédacteur : La consigne demande également d'ajouter deux exercices en fin de chapitre 9, mais seul le texte du chapitre 4 a été fourni. Cette partie de la consigne ne peut donc pas être appliquée ici.
- R1.8 (chapitre 5) : rejetée par le vérificateur : La retouche introduit une mention 'EXPÉRIMENTAL' qui est un marqueur de statut inapproprié pour le corps d'un chapitre théorique et rompt la voix du livre. De plus, l'affirmation selon laquelle la taille maximale reste 9 en ordre applicatif est discutable sans définitio
- R16.8 (chapitre 5) : rejetée par le vérificateur : La retouche viole la règle absolue interdisant d'inventer ou d'ajouter des références bibliographiques non explicitement nommées par le jury. De plus, la référence à Wadsworth (1971) est factuellement erronée : le titre exact de sa thèse est « The Implementation of Func
- R16.8 (chapitre 5) : rejetée par le vérificateur : Les trois références sont authentiques, correctement datées et titrées (Plotkin 1977, « Call-by-Name, Call-by-Value and the Lambda-Calculus » ; Wadsworth 1971, thèse d'Oxford Semantics and Applications of Lambda Calculus ; Launchbury 1993, « A Natural Semantics for Lazy
- R16.8 (chapitre 5) : non traitée par le rédacteur : La citation de Girard, Lafont et Taylor, Proofs and Types (Cambridge University Press, 1989), relève du chapitre 11 et ne peut être insérée dans le chapitre 5 fourni sans créer un renvoi prématuré ; elle reste à reporter au chapitre 11.
- R1.4 (chapitre 6) : non traitée par le rédacteur : Les métaphores « anatomie de l'argument » et « abîmes » ne figurent pas dans le texte fourni du chapitre 6.
- R16.1 (chapitre 6) : non traitée par le rédacteur : La consigne concernant le chapitre 2 (comptage des nœuds) ne peut être appliquée car seul le texte du chapitre 6 est fourni dans le prompt.
- R16.6 (chapitre 6) : non traitée par le rédacteur : La consigne concernant le chapitre 13 (« simulation polynomiale ») ne peut être appliquée car seul le texte du chapitre 6 est fourni dans le prompt.
- R16.4 (chapitre 9) : budget de modification du chapitre atteint
- R16.4 (chapitre 9) : non traitée par le rédacteur : La consigne demande d'ajouter deux exercices en fin de chapitre 4 (chemins de réduction distincts et terme sans forme normale). Le contenu du chapitre 4 n'étant pas fourni, seule la partie relative au chapitre 9 a pu être traitée.
- R1.4 (chapitre 10) : rejetée par le vérificateur : La retouche rompt la métaphore filée du chapitre : l'introduction annonce explicitement que « la terminaison [...] c'est une ressource qui se paie », puis évoque « l'architecture mathématique de cet achat » et « le prix réel ». Le sous-titre « la terminaison comme resso
- R1.4 (chapitre 10) : rejetée par le vérificateur : La retouche remplace une formulation littéraire (« liberté vertigineuse ») par une expression plus technique (« liberté syntaxique non bornée »). Si la nouvelle formulation est factuellement correcte, elle rompt avec la voix du chapitre, qui joue sur l'ampleur stylistiq
- R1.4 (chapitre 10) : rejetée par le vérificateur : La retouche est ciblée, mais elle rompt la chaîne lexicale et programmatique de la section : le titre « la terminaison comme ressource » fait écho directement au sigle RTC (Ressources, Traductions, Calcul) et annonce la thèse développée juste en dessous (« la terminaiso
- R1.4 (chapitre 10) : rejetée par le vérificateur : La retouche contredit directement le contexte immédiat et la structure du chapitre : le titre de la section est « Bilan RTC : la terminaison comme ressource », l'acronyme RTC se déploie en « Ressources, Traductions, Calcul », et le texte suivant reprend l'anaphore « con
- R1.4 (chapitre 10) : rejetée par le vérificateur : La retouche rompt le fil central de la section « la terminaison comme ressource » : la phrase d'origine faisait écho explicite à « la terminaison doit être vue comme une ressource à part entière » et à « cette ressource achetée », en qualifiant cette ressource de « pres
- R1.4 (chapitre 10) : rejetée par le vérificateur : La retouche rompt la logique interne de la phrase : « obtenue par restriction » ne convient qu'au premier membre (le programmeur qui renonce), pas au second (la machine qui supporte un coût de réduction n'opère aucune restriction). Elle rompt aussi l'antithèse avec « ja
- R16.8 (chapitre 11) : non traitée par le rédacteur : Le volet « ajouter en bibliographie et citer au chapitre 5 » (Plotkin 1977, Wadsworth 1971, Launchbury 1993) ne peut pas être exécuté dans le chapitre 11 seul : le chapitre 5 et la bibliographie ne sont pas fournis, et placer ces renvois ici les sortirait du lieu d'int
- R16.6 (chapitre 13) : rejetée par le vérificateur : L'insertion crée une redondance stylistique et logique avec la phrase immédiatement suivante (« Définissons cela plus formellement »). De plus, elle introduit des variables non définies dans le contexte ($n$, $C_{sim}$, $C_{ref}$), alors que le paragraphe suivant fourni
- R1.6 (chapitre 15) : non traitée par le rédacteur : Le volet concernant le chapitre 1 n'est pas traité : le chapitre 1 n'est pas fourni, donc je ne peux pas produire une ancre copiée exactement, unique, ni vérifier l'insertion dans la section « conventions de notation et plan du volume ». Inventer une ancre ou un passag
