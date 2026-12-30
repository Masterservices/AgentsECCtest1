# Corrigés — Les Réseaux de Neurones comme Machines

Rédaction : qwen-3.7-max-thinking · relecture : xiaomi-mimo-2.6 · contrôles numériques : sympy.

- Chapitres traités : 16 / 16
- Exercices trouvés : 58
- Corrigés validés et publiés en annexe : 49
- Contrôles de calcul recalculés : 148 (justes : 147, faux : 1)

Les corrigés non validés après deux passes ne figurent pas dans l'annexe :

- ch. 7, exercice 1 : Incohérence interne majeure : le corrigé annonce « 5 niveaux logiques d'opérateurs ∘ (numérotés de 1 à 5) » mais n'en liste que 4 (Niveaux 1 à 4 : paires, blocs de 4, montée finale + descente précoce,
- ch. 7, exercice 2 : Trois erreurs numériques. (1) Mémoire de l'arbre annoncée 246 : les 49 neurones du circuit d'anticipation sont tous des ET/OU à fan-in 2, soit 3 paramètres chacun → 49×3=147, pas 246 ; le total lookah
- ch. 7, exercice 4 : Référence erronée : le corrigé s'appuie sur « la démonstration de l'Exercice 3 » (chaîne de XOR via L-03), or la liste fournie ne contient que les exercices 1, 2 et 4 — renvoi suspendu et invérifiable
- ch. 9, exercice 2 : Partie 1 (clôture de Q) correcte. Partie 2 : incohérence arithmétique entre la récurrence B_{l+1} ≤ (k+1)(B_l+p) et son déroulement : la résolution donne (k+1)^d·B_0 + p(k+1)((k+1)^d−1)/k, or le corri
- ch. 9, exercice 3 : Bonne structure (borne (n+1)2^{-p}, usage de l'intégralité issue du lemme L-03), mais preuve incomplète et une affirmation incorrecte. (1) L'étape 1 suppose des entrées booléennes exactes : valable se
- ch. 13, exercice 1 : La logique de transition, les tables des H_i et des S_j, les seuils, la vérification du mot 110 et l'optimalité max|w|=1 sont justes, mais la matrice W est erronée et incohérente avec le texte : (a) l
- ch. 15, exercice 2 : Partie 1 correcte (MAJ = seuil de poids 1, θ=⌈N/2⌉ ; pour 3 entrées θ=2). Partie 2 : addition de 2 nombres via carry-lookahead correcte, mais deux défauts — (i) une disjonction de conjonctions s'évalu
- ch. 15, exercice 3 : Partie 1 correcte (hypothèse de précision infinie, distributions de Dirac, Pérez et al. 2019). Partie 2 : 2^32≈4e9 et p=32=O(1)⊆O(log N) corrects, inclusion a fortiori en TC^0 correcte (pour L constan
- ch. 16, exercice 2 : Incohérence de profondeur : la décomposition en 4 neurones (h1,h2 en couche 1 ; h3 en couche 2 ; y en couche 3) a une profondeur locale 3, pas 2. Le corrigé annonce à la fois « 4 neurones » et « profo
