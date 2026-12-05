# Version rectifiée (v1) — Les Réseaux de Neurones comme Machines

La version 0 reste intacte (`chapitres_v0/` et le PDF d'origine). La v1 (`chapitres_v1/`, PDF suffixé `-v1`) applique
des retouches ciblées proposées par un rédacteur et acceptées par un vérificateur d'un autre modèle.

**17 retouches appliquées** sur 30 remarques des jurys.

## Retouches appliquées

### Chapitre 1 — R16 (académique, Pédagogue universitaire)
Remarque : Préciser explicitement les prérequis mathématiques (complexité, logique booléenne) dès l'introduction pour calibrer les attentes des étudiants.  
Rédaction : qwen-3.7-max-thinking · vérification : xiaomi-mimo-2.6 (corrigée par le vérificateur)

> Avant : Les connexions multiples sont autorisées : un poids entier $w$ équivaut à $|w|$ arêtes unitaires de signe $\mathrm{sgn}(w)$ (1.3).

> Ajout :   **Prérequis.** Ce tome suppose connus : la logique booléenne — tables de vérité et formes normales (conjonctive et disjonctive) ; les notions élémentaires de complexité — taille et profondeur d'un circuit, et les classes P et NP, mentionnées ici sans définition approfondie ; l'arithmétique entière et la notation binaire ; la lecture de formules quantifiées ($\forall$, $\exists$). Ces éléments servent de point d'appui, non de condition d'accès fermée : les preuves complètes du tome fournissent tous les détails nécessaires, et aucun résultat de ces domaines n'est utilisé sans être rappelé ou démontré.

### Chapitre 6 — R16 (académique, Pédagogue universitaire)
Remarque : Préciser explicitement les prérequis mathématiques (complexité, logique booléenne) dès l'introduction pour calibrer les attentes des étudiants.  
Rédaction : qwen-3.7-max-thinking · vérification : xiaomi-mimo-2.6

> Avant : Calculons sa table de vérité :

> Après : Toutes les valeurs qui suivent — $0$, $0.5$, $1$, $1.5$, $2$, $2.5$ — sont des dyadiques simples, représentables sans erreur avec une mantisse de $p = 3$ bits ; les inégalités ci-dessous se lisent donc en arithmétique exacte. Calculons sa table de vérité :

### Chapitre 6 — R1 (grand public, Directeur commercial)
Remarque : Repositionner le livre sur le marché ML grand public sans trahir la rigueur  
Rédaction : qwen-3.7-max-thinking · vérification : xiaomi-mimo-2.6

> Avant : Maintenant, arrondissons les poids à 0 bits après la virgule (c'est-à-dire à l'entier le plus proche). Le poids $0.5$ devient $0$ ou $1$ selon la convention d'arrondi. Supposons qu'il devienne $0$.

> Après : Arrondissons maintenant les poids à l'entier le plus proche, le seuil $\theta = 1.5$ n'étant pas un poids et restant inchangé. Cet arrondi au plus proche présente un cas limite : $0.5$ est à égale distance de $0$ et de $1$ ; retenons la convention qui le fait passer à $0$.

### Chapitre 9 — R16 (académique, Pédagogue universitaire)
Remarque : Préciser explicitement les prérequis mathématiques (complexité, logique booléenne) dès l'introduction pour calibrer les attentes des étudiants.  
Rédaction : deepseek-v4.1-flash · vérification : qwen-3.7-max

> Avant : Sa dérivée est nulle presque partout, et indéfinie en zéro.

> Après : La dérivée usuelle de $x \mapsto [x \ge 0]$ est nulle presque partout et n'existe pas en $0$.

### Chapitre 9 — R1 (grand public, Directeur commercial)
Remarque : Repositionner le livre sur le marché ML grand public sans trahir la rigueur  
Rédaction : deepseek-v4.1-flash · vérification : qwen-3.7-max

> Avant : Si l'on utilise la fonction de seuil, le gradient est soit nul (ce qui bloque l'apprentissage, car les poids ne peuvent plus être mis à jour), soit infini (ce qui fait diverger l'algorithme).

> Après : Autrement dit, avec la fonction de seuil, le gradient est nul presque partout et non défini au point de seuil : l'apprentissage par descente de gradient ne dispose alors d'aucune direction utilisable pour mettre à jour les poids.

### Chapitre 9 — R1 (grand public, Directeur commercial)
Remarque : Repositionner le livre sur le marché ML grand public sans trahir la rigueur  
Rédaction : deepseek-v4.1-flash · vérification : qwen-3.7-max

> Avant : CONNU (Goodfellow, Bengio et Courville 2016) : pour permettre l'optimisation par descente de gradient, il est nécessaire de remplacer la fonction de seuil par une fonction d'activation continue et différentiable (ou du moins sous-différentiable).

> Après : CONNU (Goodfellow, Bengio et Courville 2016) : pour permettre l'optimisation par descente de gradient, on remplace la fonction de seuil par une fonction d'activation continue et différentiable (ou du moins sous-différentiable). Les activations continues, sigmoïde comme ReLU, sont suffisantes pour la différentiabilité requise par la rétropropagation ; elles ne sont pas strictement nécessaires au calcul booléen exact (cf. Chapitre 2), mais elles deviennent nécessaires dès qu'on exige un gradient utilisable en tout point d'un domaine continu.

### Chapitre 9 — R1 (grand public, Directeur commercial)
Remarque : Repositionner le livre sur le marché ML grand public sans trahir la rigueur  
Rédaction : deepseek-v4.1-flash · vérification : qwen-3.7-max

> Avant : Ce compromis est le pivot de toute l'histoire moderne de l'apprentissage profond.

> Après : Ce compromis — sacrifier l'exactitude booléenne immédiate pour disposer d'un gradient utilisable en tout point d'un domaine continu — est le pivot de toute l'histoire moderne de l'apprentissage profond.

### Chapitre 9 — R16 (académique, Pédagogue universitaire)
Remarque : Préciser explicitement les prérequis mathématiques (complexité, logique booléenne) dès l'introduction pour calibrer les attentes des étudiants.  
Rédaction : deepseek-v4.1-flash · vérification : qwen-3.7-max

> Avant : Nous procédons par disjonction de cas, en nous appuyant sur l'hypothèse que $s$ est un entier relatif.

> Après : Nous procédons par disjonction de cas, en nous appuyant sur l'hypothèse que $s$ est un entier relatif. La condition est bien « $s$ entier », et les deux cas $s \le 0$ et $s \ge 1$ sont séparés par une marge exactement égale à $1$.

### Chapitre 10 — R16 (académique, Pédagogue universitaire)
Remarque : Préciser explicitement les prérequis mathématiques (complexité, logique booléenne) dès l'introduction pour calibrer les attentes des étudiants.  
Rédaction : qwen-3.7-max-thinking · vérification : xiaomi-mimo-2.6

> Avant : **Énoncé (Cybenko 1989) — CONNU.** Les superpositions finies de fonctions sigmoïdes de la forme $G(x) = \sum_{i=1}^N c_i \sigma(a_i \cdot x + b_i)$ sont denses dans $C([0,1]^n)$ pour la topologie de la convergence uniforme.

> Après : **Énoncé (Cybenko 1989) — CONNU.** Soit $K$ un sous-ensemble compact de $\mathbb{R}^n$. Si $\sigma : \mathbb{R} \to \mathbb{R}$ est une fonction sigmoïde continue (c'est-à-dire bornée, avec des limites distinctes en $\pm \infty$, et par conséquent non polynomiale), alors l'ensemble des combinaisons linéaires finies $G(x) = \sum_{i=1}^N c_i \sigma(a_i \cdot x + b_i)$ est dense dans l'espace $C(K)$ des fonctions continues sur $K$, muni de la norme de la convergence uniforme.

### Chapitre 10 — R16 (académique, Pédagogue universitaire)
Remarque : Préciser explicitement les prérequis mathématiques (complexité, logique booléenne) dès l'introduction pour calibrer les attentes des étudiants.  
Rédaction : qwen-3.7-max-thinking · vérification : xiaomi-mimo-2.6

> Avant : **Énoncé (Hornik, Stinchcombe et White 1989) — CONNU.** Les réseaux de neurones multicouches à propagation avant (feedforward) avec une fonction d'activation bornée, mesurable et non constante sont des approximateurs universels.

> Après : **Énoncé (Hornik, Stinchcombe et White 1989) — CONNU.** Soit $K$ un compact de $\mathbb{R}^n$ et $\mu$ une mesure de probabilité régulière sur $K$. Pour toute fonction d'activation $\sigma$ bornée, mesurable et non constante (dite de type \textit{squashing}), les réseaux à une couche cachée de la forme $G(x) = \sum_{i=1}^N c_i \sigma(a_i \cdot x + b_i)$ sont denses dans $L^p(K, \mu)$. Si $\sigma$ est continue, cette densité s'étend à $C(K)$ pour la topologie uniforme, établissant que l'universalité est une propriété de l'architecture et non de la fonction d'activation.

### Chapitre 13 — R1 (grand public, Directeur commercial)
Remarque : Repositionner le livre sur le marché ML grand public sans trahir la rigueur  
Rédaction : deepseek-v4.1-flash · vérification : qwen-3.7-max

> Avant : **Énoncé (Statut : PROUVÉ).** Tout automate fini à $q$ états sur un alphabet de taille fixe se réalise par un réseau récurrent à seuil de taille $O(q)$, consommant un pas de temps par symbole lu.

> Après : **Énoncé (Statut : PROUVÉ).** Tout automate fini à $q$ états sur un alphabet de taille fixe se réalise par un réseau récurrent à seuil de taille $O(q|\Sigma|)=O(q)$, consommant un pas d'horloge par symbole lu ; chaque pas d'horloge a une profondeur combinatoire de deux couches de portes à seuil (ET puis OU).

### Chapitre 13 — R1 (grand public, Directeur commercial)
Remarque : Repositionner le livre sur le marché ML grand public sans trahir la rigueur  
Rédaction : deepseek-v4.1-flash · vérification : qwen-3.7-max

> Avant : Pour chaque état $j \in \{1, \dots, q\}$, nous devons construire la fonction de transition qui détermine $S_j(t+1)$. Le neurone $S_j$ doit s'activer à l'instant $t+1$ si et seulement si, à l'instant $t$, l'automate se trouvait dans un état $i$ et lisait un symbole $\sigma$ tels que $\delta(i, \sigma) = j$.

> Après : Pour chaque état cible $j \in \{1, \dots, q\}$, nous construisons la fonction de transition qui détermine $S_j(t+1)$. Une seule porte à seuil par état ne suffit pas à réaliser une transition arbitraire $\delta$ : il faut d'abord sélectionner chaque couple (état courant, symbole lu), puis agréger les transitions qui arrivent sur $j$. Le neurone $S_j$ doit s'activer à l'instant $t+1$ si et seulement si, à l'instant $t$, l'automate se trouvait dans un état $i$ et lisait un symbole $\sigma$ tels que $\delta(i, \sigma) = j$.

### Chapitre 13 — R1 (grand public, Directeur commercial)
Remarque : Repositionner le livre sur le marché ML grand public sans trahir la rigueur  
Rédaction : deepseek-v4.1-flash · vérification : qwen-3.7-max

> Avant : Ensuite, le neurone d'état $S_j(t+1)$ fait la somme de tous les $H_{i,\sigma}$ pour $(i,\sigma) \in T_j$, avec un poids de $+1$ depuis chaque neurone caché, et un seuil $\theta_j = 1$.

> Après : Ensuite, chaque neurone d'état $S_j(t+1)$ joue le rôle de porte OU de sa cible : il somme les $H_{i,\sigma}$ pour $(i,\sigma) \in T_j$, avec un poids $+1$ depuis chaque porte ET entrante et un seuil $\theta_j = 1$.

### Chapitre 13 — R1 (grand public, Directeur commercial)
Remarque : Repositionner le livre sur le marché ML grand public sans trahir la rigueur  
Rédaction : deepseek-v4.1-flash · vérification : qwen-3.7-max

> Avant : Taille du réseau : $q$ neurones d'état, $|\Sigma|$ neurones d'entrée, et au plus $q \times |\Sigma|$ neurones cachés. Pour un alphabet fixe, la taille est $O(q)$. Les poids sont entiers, de valeur absolue au plus $2$.

> Après : Taille du réseau : les $q$ neurones d'état servent de portes OU ; la couche ET ajoute au plus $q|\Sigma|$ neurones de calcul. Le coût par pas est donc $q+q|\Sigma|=q(|\Sigma|+1)$ neurones de calcul, hors neurones d'entrée. Pour un alphabet fixe, la taille reste $O(q|\Sigma|)=O(q)$ ; la profondeur par pas est de $2$ couches (ET puis OU). Pour l'exemple ci-dessus, $q=3$ et $|\Sigma|=2$ donnent $6$ ET et $3$ OU, soit $9$ neurones de calcul. Les poids sont entiers, de valeur absolue au plus $2$.

### Chapitre 13 — R16 (académique, Pédagogue universitaire)
Remarque : Préciser explicitement les prérequis mathématiques (complexité, logique booléenne) dès l'introduction pour calibrer les attentes des étudiants.  
Rédaction : deepseek-v4.1-flash · vérification : qwen-3.7-max

> Avant : 4. « La capacité de stockage d'une mémoire associative de Hopfield est infinie si l'on utilise des poids réels de précision arbitraire. »

> Ajout :   **Exercice 5 : L'automate « se terminant par 01 »** Reprendre l'automate à trois états de la preuve : $Q=\{1,2,3\}$, $\Sigma=\{0,1\}$, $\delta(1,0)=2$, $\delta(1,1)=1$, $\delta(2,0)=2$, $\delta(2,1)=3$, $\delta(3,0)=2$, $\delta(3,1)=1$, état initial $1$, état acceptant $3$. Le réaliser en réseau récurrent à seuil en exhibant les poids. - Donner la table des six portes ET $H_{i,\sigma}$ (poids $+1$ depuis $S_i$, $+1$ depuis $E_\sigma$, seuil $2$) et des trois portes OU $S_j$. - Vérifier sur le mot $0101$ que $S_3$ est actif après le quatrième symbole.  **Exercice 6 : Déroulement de l'automate « 01 »** Dérouler le réseau de l'Exercice 5 sur $T=4$ pas, pour une entrée de quatre symboles. - Compter les neurones d'état, les portes ET, les portes OU et les entrées, puis la taille totale et la profondeur du réseau sans boucle. - Donner le nombre de poids indépendants avec partage et sans part

### Chapitre 14 — R16 (académique, Pédagogue universitaire)
Remarque : Préciser explicitement les prérequis mathématiques (complexité, logique booléenne) dès l'introduction pour calibrer les attentes des étudiants.  
Rédaction : qwen-3.7-max-thinking · vérification : xiaomi-mimo-2.6

> Avant : Ce lemme est d'une importance capitale pour notre programme RTC. Il nous dit que si nous bornons la précision (ce qui est inévitable sur tout matériel informatique réel, que ce soit en 16, 32 ou 64 bits), un réseau récurrent, aussi profond ou large soit-il, s'effondre en un simple automate fini. La profondeur et la largeur ne peuvent pas compenser l'absence de précision.

> Ajout : ### COROLLAIRE — Précision finie et Transformers  **Corollaire (simulation à précision finie).** *Un Transformer à précision $p$ bits, de profondeur $L$ couches et de largeur $d$ se simule par un circuit à seuil de profondeur $O(L)$ et de taille polynomiale en $d$ et $2^p$.*  **Statut : PROUVÉ.**  **Courte preuve.** Une couche de Transformer agit sur des vecteurs de dimension $d$ : les produits matriciels, la softmax et les mises à jour *feed-forward* se décomposent en un circuit de taille polynomiale en $d$. Chaque opération arithmétique porte sur des quantités stockées sur $p$ bits, donc sur au plus $2^p$ valeurs distinctes, et se traduit par des portes à seuil de taille polynomiale en $2^p$. L'empilement de $L$ couches enchaîne ces circuits, ce qui donne une profondeur $O(L)$. $\blacksquare$  **Contraposée.** À profondeur et largeur fixées, $L$ et $d$ sont des constantes : la taille d

### Chapitre 15 — R16 (académique, Pédagogue universitaire)
Remarque : Préciser explicitement les prérequis mathématiques (complexité, logique booléenne) dès l'introduction pour calibrer les attentes des étudiants.  
Rédaction : deepseek-v4.1-flash · vérification : qwen-3.7-max

> Avant : Ce lemme stipule que toute machine à états cachés (récurrente ou attentionnelle) dont la puissance de calcul repose sur une précision infinie s'effondre dans une classe de complexité stricte dès que l'on borne sa précision à une valeur physiquement réaliste, typiquement $O(\log N)$ bits.

> Ajout : **Preuve courte (PROUVÉ).** Fixons une tête, une ligne $i$ et une composante de sortie. À précision logarithmique en la longueur d'entrée, posons $p=c\log_2 N$ et suivons le mécanisme décrit plus haut : les poids, les scores et les activations sont arrondis à $p$ bits. Chaque score d'attention s'écrit alors $A_{ij}=a_{ij}/S_i$, avec $a_{ij}\in\{0,\ldots,2^p\}$ et $S_i=\sum_j a_{ij}$ un entier de $O(\log N)$ bits (quitte à renormaliser la ligne après arrondi) ; chaque composante $v_j$ s'écrit $b_j/2^p$, où $b_j$ est un entier signé de $O(\log N)$ bits. La sortie vaut donc $$ y_i=\sum_{j=1}^N A_{ij}v_j=\frac{1}{S_i\,2^p}\sum_{j=1}^N a_{ij}b_j. $$ Le numérateur est un entier signé de $O(\log N)$ bits : chaque produit $a_{ij}b_j$ est de $O(\log N)$ bits, et la somme de $N$ tels termes n'ajoute que $\log_2 N$ bits. Calculer $y_i$ revient ainsi à compter, pour chaque valeur possible du couple 

## Remarques reportées ou non appliquées

- R1.3 () :  — **reportée** : L'audit de l'ensemble des étiquettes PROUVÉ/CONNU et des affirmations historiques porte sur les seize chapitres ; il ne peut être limité à deux chapitres sans perdre sa cohérence. De plus, vérifier chaque affirmation historique (McCulloch-Pitts, Rosenblatt, Minsky-Papert, etc.) exige un travail de source primaire qui dépasse la retouche locale.
- R1.4 () :  — **reportée** : Le registre des statuts (PROUVÉ, CONNU, EXPÉRIMENTAL, CONJECTURE, RÉFUTÉ, OUVERT) est la colonne vertébrale méthodologique du livre, définie au Chapitre 1 et appliquée dans chaque chapitre. Alléger ou supprimer ces marqueurs modifierait la voix, le contrat de lecture et le public du livre, ce qui équivaut à un changement de plan et d'audience.
- R1.6 () :  — **reportée** : Ancrer « chaque partie » dans des exemples concrets accessibles touche les seize chapitres et modifie l'équilibre entre densité formelle et vulgarisation sur l'ensemble du livre. Une telle réécriture transversale dépasse la retouche locale à deux chapitres.
- R1.7 : doublon de R1.6
- R1.8 : doublon de R1.4
- R1.9 : doublon de R1.5
- R1.10 : doublon de R1.4
- R1.11 : doublon de R1.6
- R1.12 () :  — **reportée** : Réécrire l'annonce et l'introduction pour un « lecteur grand public » modifie le public cible et la promesse du livre, qui s'adresse à un lecteur acceptant des preuves formelles et un registre de statuts. Cela équivaut à changer l'audience et le plan.
- R1.13 : doublon de R1.12
- R1.14 : doublon de R1.12
- R1.15 () :  — **reportée** : Repositionner le livre sur le « marché ML grand public » implique de changer l'audience, le niveau de formalisation et la promesse éditoriale, ce qui contredit le plan existant et le registre des statuts.
- R16.5 () :  — **reportée** : La remarque demande d'ajouter des références primaires (Werbos, Maass, Parberry, Anthony & Bartlett, Hahn, etc.) sans fournir pour chacune l'année et le titre exact. La règle du tome interdit d'ajouter une référence bibliographique que si le jury la nomme explicitement (auteur + année) et que l'éditeur est certain du titre exact. En l'état, cette condition n'est pas remplie pour la majorité des auteurs cités.
- R16.6 : doublon de R1.1
- R16.8 () :  — **reportée** : La remarque demande de mentionner des « résultats récents sur l'expressivité des transformers au-delà des automates finis » sans nommer précisément les références (auteur + année + titre). Ajouter ces résultats exigerait des recherches nouvelles et des références non fournies, ce que les règles du tome interdisent.
- R16.9 : doublon de R16.3
- R16.10 : doublon de R16.5
- R16.11 () :  — **reportée** : Joindre une citation précise (page ou théorème) à chaque affirmation CONNU du livre implique de vérifier et d'annoter des dizaines de passages répartis sur les seize chapitres. Ce travail transversal ne peut être circonscrit à deux chapitres sans perdre sa systématique.
- R16.12 () :  — **reportée** : La demande combine une relecture de toutes les constantes et hypothèses d'entrée du livre (vérification contre les sources citées) et l'ajout d'une section « limites/ouvertures » par partie. La première tâche est un audit global ; la seconde ajoute une structure répétitive dans les seize chapitres, ce qui modifie le plan.
- R16.13 : doublon de R16.3
- R16.14 () :  — **reportée** : Le Chapitre 16 contient déjà « Le registre des traductions » qui récapitule, pour chaque paire de modèles, les ressources conservées, perdues et déplacées sur les sept colonnes. Ajouter un chapitre supplémentaire de synthèse visuelle modifierait le plan en seize chapitres et le budget de 220 pages déclaré au Chapitre 1.
- R16.3 (chapitre 3) : rejetée par le vérificateur : La retouche modifie le nombre d'exercices annoncés (de cinq à huit) alors que le contexte fourni ne liste explicitement que quatre exercices (numérotés 1 à 4). Cette modification crée une incohérence interne immédiate avec le contenu du chapitre et viole la règle absolu
- R16.3 (chapitre 3) : non traitée par le rédacteur : Le volet Chapitre 13 n'est pas traité : le texte du chapitre 13 n'est pas fourni, donc aucune ancre exacte et unique ne peut être copiée pour y insérer les deux exercices (automate à 3 états acceptant les mots finissant par 01 ; déroulement T=4). Les inventer ou les an
- R16.4 (chapitre 6) : rejetée par le vérificateur : La retouche pose une hypothèse de type flottant (« mantisse de $p$ bits, exposant borné, arrondi au plus proche (au bit pair…) ») mais en conclut que $0.5$ devient $0$ : or, sous cette hypothèse, $0.5 = 1.0 \times 2^{-1}$ est exactement représentable (tout $p \ge 0$) et
- R16.4 (chapitre 6) : non traitée par le rédacteur : Les volets (a) et (b) qui portent sur le Chapitre 9 (mention de « dérivée distributionnelle », preuve ReLU et remplacement de « sommes entières ») ne peuvent pas être appliqués : seul le Chapitre 6 est fourni dans la demande. Seul le volet Chapitre 6 de R16.4 a été tra
- R16.4 (chapitre 9) : rejetée par le vérificateur : La retouche proposée est mathématiquement incorrecte et contradictoire avec le contexte immédiat. Le texte original explique que l'identité booléenne via ReLU repose sur l'intégrité exacte des pré-activations (s doit être entier). Exiger une 'marge d'au moins 1 entre va
- R16.4 (chapitre 9) : non traitée par le rédacteur : Le volet Chapitre 6 de R16.4 n'est pas traité : le texte du Chapitre 6 (section « Marge et arrondi ») n'est pas fourni dans l'extrait. Sans les inégalités exactes et les notations déjà posées, je ne peux pas insérer l'hypothèse de précision (p bits, arrondi au plus pro
- R16.1 (chapitre 10) : ancre absente ou ambiguë
- R1.1 (chapitre 13) : rejetée par le vérificateur : La retouche n'est pas une simple retouche ciblée : elle remplace l'itération sur $T_j$ par $Q \times \Sigma$ et fait porter l'affirmation de cardinalité $q|\Sigma|$ portes, ce qui change le contenu mathématique (transitions réelles vs produit cartésien états × symboles)
- R1.1 (chapitre 13) : rejetée par le vérificateur : La retouche introduit une incohérence technique majeure avec le corps du chapitre. Le texte principal construit explicitement les neurones cachés comme des portes ET (seuil θ=2) et le neurone de sortie comme une somme de ces portes ET (réalisant un OU de ET). Or, l'exem
- R16.3 (chapitre 13) : rejetée par le vérificateur : La retouche introduit une incohérence majeure avec le contexte immédiat et le reste du chapitre. Elle est insérée après la phrase « Notre registre s'en tient aux machines dont la comptabilité est vérifiable », qui conclut la section 4 de la synthèse en sept colonnes. Or
- R16.3 (chapitre 13) : non traitée par le rédacteur : Le volet demandant trois exercices en fin de chapitre 3 n'a pas été appliqué : le chapitre 3 n'est pas fourni, donc aucune ancre exacte et unique ne peut être citée sans inventer le texte. Le volet concernant le chapitre 13 est traité par les retouches R16.3 ci-dessus.
- R16.2 (chapitre 14) : non traitée par le rédacteur : La seconde partie de la consigne porte sur le Chapitre 15 (section « Le contraste des deux régimes »), dont le texte n'a pas été fourni ; elle ne peut être appliquée ici sans risque de bouleverser le livre ou de contredire des passages inconnus.
- R16.2 (chapitre 15) : non traitée par le rédacteur : Le volet Chapitre 14 de R16.2 n'a pas été appliqué : le chapitre 14 n'est pas fourni dans l'extrait, donc je ne peux pas copier une ancre exacte après le lemme d'effondrement sans inventer le texte ni risquer une rupture de numérotation. Le volet Chapitre 15 est traité
