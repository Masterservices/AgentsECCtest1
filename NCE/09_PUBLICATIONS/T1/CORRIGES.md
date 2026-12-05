# Corrigés — Le Lambda-calcul

Rédaction : qwen-3.7-max-thinking · relecture : xiaomi-mimo-2.6 · contrôles numériques : sympy.

- Chapitres traités : 15 / 16
- Exercices trouvés : 47
- Corrigés validés et publiés en annexe : 40
- Contrôles de calcul recalculés : 79 (justes : 79, faux : 0)

Les corrigés non validés après deux passes ne figurent pas dans l'annexe :

- ch. 1, exercice 2 : 1) Énoncé 7 : justification fausse en partie — « détecter les chaînes non générables » est incorrect (toute chaîne finie est produite par un programme trivial ; K(s) est toujours fini). L'argument cor
- ch. 3, exercice 4 : Modèle Arbre : tous les calculs de taille sont exacts (|Q|=4, |x x x x|=7, |M₀|=13, |M₁|=19, réduction Q Q → 9 nœuds, divergence stationnaire à taille constante 19, churn d'allocation 9/9). Modèle Mac
- ch. 4, exercice 5 : Le cœur de la preuve (induction sur la dérivation de M ⇒ M', bornes k ≤ |P|, k₁+k₂ < |P Q|, k₁+k₂+1 = |(λx.P)Q|) est correct et donne bien la borne explicite k ≤ |M| demandée, et l'arithmétique de l'e
- ch. 8, exercice 5 : Erreur de raisonnement centrale (§3) : la famille construite utilise des abstractions vacuelles — à chaque étape, la variable abstraite x_{k+2} n'apparaît pas dans le corps M_k M_k (FV(M_k M_k)={x_1})
- ch. 13, exercice 2 : 1) Erreur factuelle dans la construction de N_k : une application gauche-associative de 2^k variables a 2^k nœuds variables + (2^k - 1) nœuds application, soit une taille 2^{k+1}-1, pas 2^k (l'exemple
- ch. 14, exercice 1 : Comptage incohérent de I (1 nœud au départ et dans le diagramme, 2 nœuds dans le tableau : taille initiale devrait être 12 si I=λz.z est développé) ; application incorrecte de Let-Var sur des occurren
- ch. 16, exercice 1 : Mesure inventée : l'« Observation (EXPÉRIMENTAL) » affirme une croissance linéaire de M pour n≤15 et des effets de cache au-delà, sans aucune donnée, protocole chiffré ou source dans le corrigé ni dan
