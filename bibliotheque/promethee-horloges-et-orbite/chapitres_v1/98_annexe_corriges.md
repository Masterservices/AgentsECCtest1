# Corrigés détaillés des exercices

Chaque corrigé a été rédigé puis relu par un second correcteur ; les calculs numériques ont été recalculés. Pour les exercices expérimentaux, le corrigé décrit la démarche et les résultats attendus, sans inventer de mesures.

## Chapitre 1 — La position comme dette de temps

### Exercice 1 — Estimer la distance parcourue par la lumière

**Corrigé détaillé**

**1. Rappel de la formule et des constantes**
La relation fondamentale liant la distance $d$, la vitesse de la lumière $c$ et l'intervalle de temps $\Delta t$ est :
$$d = c\,\Delta t$$
On utilise la valeur approchée fournie : $c \approx 3\times10^8\ \mathrm{m\,s^{-1}}$.

**2. Calculs étape par étape**
Avant de multiplier, il faut convertir chaque durée en secondes (l'unité du système international qui correspond à $c$).

*   **Pour $1\ \mathrm{ns}$ (nanoseconde) :**
    Le préfixe « nano » signifie $10^{-9}$. Donc $\Delta t = 10^{-9}\ \mathrm{s}$.
    $$d = 3\times10^8 \times 10^{-9} = 3\times10^{-1}\ \mathrm{m} = 0{,}3\ \mathrm{m}$$
    *La lumière parcourt 30 centimètres.*

*   **Pour $1\ \mu\mathrm{s}$ (microseconde) :**
    Le préfixe « micro » signifie $10^{-6}$. Donc $\Delta t = 10^{-6}\ \mathrm{s}$.
    $$d = 3\times10^8 \times 10^{-6} = 3\times10^{2}\ \mathrm{m} = 300\ \mathrm{m}$$
    *La lumière parcourt 300 mètres.*

*   **Pour $1\ \mathrm{ms}$ (milliseconde) :**
    Le préfixe « milli » signifie $10^{-3}$. Donc $\Delta t = 10^{-3}\ \mathrm{s}$.
    $$d = 3\times10^8 \times 10^{-3} = 3\times10^{5}\ \mathrm{m} = 300\,000\ \mathrm{m} = 300\ \mathrm{km}$$
    *La lumière parcourt 300 kilomètres.*

**3. Commentaire sur les ordres de grandeur et la proportionnalité**
*   **Association des échelles :**
    *   $0{,}3\ \mathrm{m}$ (1 ns) correspond à l'échelle de la *précision visée* pour des applications exigeantes (agriculture, topographie). C'est la longueur d'une règle d'écolier.
    *   $300\ \mathrm{m}$ (1 $\mu$s) correspond à l'échelle des *retards atmosphériques mal corrigés* (ionosphère, troposphère). C'est la longueur de trois terrains de football.
    *   $300\ \mathrm{km}$ (1 ms) correspond à une *négligence grossière* sur le temps de vol. C'est la distance entre deux grandes villes régionales.

*   **Régularité et linéarité :**
    On constate que multiplier la durée par $1000$ (passer de ns à $\mu$s, puis de $\mu$s à ms) multiplie exactement la distance par $1000$. Cette régularité vient du fait que la relation $d = c\,\Delta t$ est strictement linéaire (proportionnelle).

*   **Utilité et danger :**
    Cette linéarité rend la traduction entre temps et espace extrêmement *utile* : elle offre un pont direct et facile à calculer entre ce que le récepteur mesure (un décalage temporel) et ce que l'utilisateur cherche (une distance spatiale). 
    Cependant, elle est *dangereuse* car elle ne pardonne aucune approximation : une toute petite erreur de datation, qui semblerait insignifiante à l'échelle humaine (comme 10 ns, soit un centième de microseconde), se retrouve multipliée par $c$ et se transforme immédiatement en une erreur spatiale de 3 mètres. La dette de temps se rembourse toujours au prix fort.

### Exercice 2 — Dessiner la chaîne et repérer l'incertitude

**Démarche attendue et description du schéma**

Cet exercice est une modélisation conceptuelle. Il ne s'agit pas d'inventer des mesures, mais de structurer la chaîne de traitement du signal et d'y localiser les vulnérabilités (les dettes de temps).

**1. Tracé de la chaîne et identification des incertitudes**
Le schéma doit faire apparaître quatre blocs successifs, avec les sources d'erreurs suivantes :

*   **Émission :** Le satellite date le message et le diffuse.
    *   *Incertitudes :* L'horloge atomique embarquée peut subir une légère dérive ou un saut de phase. L'électronique de bord (modulateur, antenne) introduit un délai instrumental (quelques nanosecondes) qui doit être calibré.
*   **Propagation :** L'onde traverse l'espace et l'atmosphère.
    *   *Incertitudes :* Le signal est ralenti par les électrons de l'ionosphère et la vapeur d'eau de la troposphère. Des réflexions sur le sol ou les bâtiments créent des multitrajets qui brouillent l'instant de réception.
*   **Réception :** L'antenne et le récepteur captent l'onde.
    *   *Incertitudes :* Le bruit thermique de l'électronique, le délai dans le câble d'antenne, et la dérive de l'oscillateur local (quartz) face aux variations de température.
*   **Calcul :** Le récepteur résout le système d'équations.
    *   *Incertitudes :* La mauvaise géométrie des satellites visibles (DOP élevé) amplifie les erreurs de mesure. Les éphémérides reçues peuvent être légèrement imprécises.

**2. Placement des trois horloges**
L'étudiant doit faire intervenir les trois rôles du temps définis dans le chapitre :
*   **L'horloge rapportée :** Elle se situe au niveau de l'*Émission*. C'est l'heure déclarée par le satellite dans son message, accompagnée de ses paramètres de correction.
*   **L'horloge locale :** Elle se situe au niveau de la *Réception*. C'est le quartz du récepteur qui constate l'arrivée du signal et fournit le tempo de la mesure.
*   **L'horloge commune :** Elle n'est pas un bloc physique de la chaîne, mais l'arrière-plan (le temps du système). Elle relie l'émission et la réception : c'est l'échelle de référence sur laquelle l'horloge rapportée est corrigée et sur laquelle l'horloge locale cherche à se synchroniser lors du *Calcul*.

**3. Exemple de réponse modèle pour le maillon fragile et la phrase de non-promesse**
*   *Maillon fragile entouré :* La **Propagation** (plus précisément le retard ionosphérique, très dépendant de l'activité solaire et de l'élévation du satellite).
*   *Phrase de non-promesse (respectant les régimes de confiance du chapitre) :* « Avec une mesure dual-fréquence permettant de s'affranchir de l'effet ionosphérique, l'écart résiduel sur le retard reste de l'ordre de quelques nanosecondes, soit environ un mètre ; sans cette condition, en simple fréquence lors d'une perturbation solaire, je ne sais pas le dire avec certitude, l'erreur pouvant dépasser la dizaine de mètres. »

**Critères d'une bonne réponse**
1.  **Exhaustivité et ordre :** Les 4 blocs sont présents et correctement ordonnés.
2.  **Pertinence des incertitudes :** Les erreurs citées sont physiques et cohérentes avec le chapitre (on parle de retards, de dérives, de délais, et non de pannes totales).
3.  **Compréhension des horloges :** L'étudiant a bien saisi que l'horloge commune n'est pas un objet local, mais une convention partagée, et que l'horloge rapportée est une donnée qui voyage.
4.  **Humilité épistémique :** La phrase finale refuse la certitude absolue (pas de promesse) et conditionne la précision à une hypothèse technique claire, illustrant parfaitement la notion de « régime de confiance ».

## Chapitre 2 — Battre sans se voir : l'horloge atomique

### Exercice 1 — D'une dérive à une distance

**Question 1 — Convertir la dérive en nanosecondes par jour**

D'après le chapitre, l'écart de temps accumulé $\Delta t$ sur une durée $\Delta T$ pour une dérive fractionnaire constante $y$ s'obtient par la relation :
$$\Delta t = y \times \Delta T$$

Une journée contient $\Delta T = 24 \times 3600 = 86\,400\ \mathrm{s}$.
En appliquant la valeur $y = 10^{-13}$ :
$$\Delta t = 10^{-13} \times 86\,400\ \mathrm{s} = 8{,}64 \times 10^{-9}\ \mathrm{s}$$

Sachant qu'une nanoseconde vaut $10^{-9}\ \mathrm{s}$, on obtient :
$$\Delta t = 8{,}64\ \mathrm{ns}$$

**Question 2 — Convertir l'écart de temps en mètres équivalents**

La distance équivalente parcourue par la lumière pendant cet écart de temps est donnée par $d = c \times \Delta t$.
Avec $c \approx 299\,792\,458\ \mathrm{m\,s^{-1}}$ :
$$d = 299\,792\,458 \times 8{,}64 \times 10^{-9} \approx 2{,}5902\ \mathrm{m}$$

En gardant trois chiffres significatifs (cohérent avec l'ordre de grandeur de la dérive), on arrondit à :
$$d \approx 2{,}59\ \mathrm{m}$$

**Question 3 — Refaire le calcul pour $10^{-15}$ par jour**

Une dérive de $10^{-15}$ est exactement 100 fois plus faible que $10^{-13}$. Il suffit donc de diviser les résultats précédents par 100.

- Écart de temps : $\Delta t = \frac{8{,}64\ \mathrm{ns}}{100} = 0{,}0864\ \mathrm{ns}$.
  Pour l'exprimer en picosecondes ($1\ \mathrm{ps} = 10^{-12}\ \mathrm{s}$), on multiplie par $10^3$ : $\Delta t = 86{,}4\ \mathrm{ps}$.
- Distance équivalente : $d = \frac{2{,}59\ \mathrm{m}}{100} = 0{,}0259\ \mathrm{m}$, soit $2{,}59\ \mathrm{cm}$.

**Question 4 — Pourquoi ne pas en déduire directement une erreur de position de $2{,}59\ \mathrm{m}$ ?**

Le calcul précédent fournit l'équivalent en distance d'une *dérive d'horloge* sur 24 h. Ce n'est pas une erreur de position directe pour plusieurs raisons fondamentales rappelées dans le cours :
1. **Le décalage initial** : L'horloge peut démarrer avec un décalage $\Delta t(t_0)$ bien supérieur à la dérive quotidienne (par exemple $1\ \mu\mathrm{s}$, soit $300\ \mathrm{m}$ en équivalent lumière).
2. **La géométrie et le cadre de mesure** : La position finale dépend de la constellation des satellites, des retards de propagation dans l'atmosphère et du traitement du récepteur.
3. **La modélisation** : Une dérive (qui est une pente) peut être estimée et compensée par un modèle mathématique. L'erreur résiduelle sera alors bien inférieure à $2{,}59\ \mathrm{m}$.

*Conclusion* : $2{,}59\ \mathrm{m}$ est l'échelle lumière de la dette de temps accumulée en un jour, pas une garantie d'erreur géométrique finale.

### Exercice 2 — Choisir une référence, sans palmarès

**Question 1 — Choix de la référence**

Pour mesurer la dérive quotidienne d'une horloge sur trois jours, la référence doit posséder une dérive propre nettement inférieure à celle de l'horloge sous test, afin que la pente mesurée reflète le comportement du rubidium et non les défauts de la référence.

Comparons les deux fiches sur les critères de long terme et d'environnement :
*   **Fiche A (Maser)** : Sa dérive résiduelle est de $3 \times 10^{-14}$ par jour. De plus, la salle subit des variations de température de $\pm 0{,}5\ ^\circ\mathrm{C}$. Avec une sensibilité thermique de $3 \times 10^{-14}\ /\ ^\circ\mathrm{C}$, les fluctuations ambiantes induisent une variation de fréquence de l'ordre de :
    $$ \delta y_{\mathrm{therm}} \approx 3 \times 10^{-14} \times 0{,}5 = 1{,}5 \times 10^{-14} $$
    Cette instabilité thermique ($1{,}5 \times 10^{-14}$) est du même ordre de grandeur que la dérive intrinsèque de la Fiche A. Elle introduirait un bruit ou un biais variable qui rendrait la mesure de la pente du rubidium imprécise et difficile à interpréter.
*   **Fiche B (Fontaine)** : Sa dérive systématique est estimée $< 1 \times 10^{-15}$ par jour. Elle est donc intrinsèquement environ 30 fois plus stable en dérive que la Fiche A ($3 \times 10^{-14} / 10^{-15} = 30$). De plus, son raccordement à la seconde SI est documenté.

**Conclusion :** On choisit la **Fiche B**. Elle offre un « plancher » de dérive négligeable devant les ordres de grandeur usuels et ne souffre pas de la sensibilité thermique qui pénalise la Fiche A dans cet environnement.

---

**Question 2 — Rôle du décalage initial**

**Non, ce n'est pas le critère décisif.**

Dans le modèle linéaire d'erreur de temps $\Delta t(t) = a + b \cdot t$, le décalage initial de $+12\ \mu\mathrm{s}$ correspond au terme constant $a$ (l'ordonnée à l'origine), tandis que la dérive correspond à la pente $b$.

Lorsqu'on cherche à mesurer une dérive, on observe l'évolution de l'écart de temps sur la durée (la pente). Un décalage constant, même important ($12\ \mu\mathrm{s}$ équivalent à environ $3{,}6\ \mathrm{km}$ en distance lumière), ne modifie pas la pente de la courbe ; il la translate simplement verticalement. Ce biais peut être estimé et retiré par ajustement, ou ignoré si l'on ne s'intéresse qu'à la stabilité de fréquence relative. Il est critique pour la synchronisation absolue (connaître l'heure exacte), mais il ne gêne pas la caractérisation de la dérive (connaître la régularité du tic-tac).

---

**Question 3 — Changement de fenêtre temporelle**

**Le classement s'inverse.**

Pour un test de tenue à très court terme ($\tau = 1\ \mathrm{s}$), par exemple pour maintenir le temps pendant une coupure de signal (*holdover*), le critère pertinent devient la stabilité d'Allan à une seconde, $\sigma_y(1\ \mathrm{s})$. Elle caractérise la pureté spectrale immédiate et le bruit de phase.

*   Fiche A : $\sigma_y(1\ \mathrm{s}) = 1 \times 10^{-13}$.
*   Fiche B : $\sigma_y(1\ \mathrm{s}) = 5 \times 10^{-12}$.

La Fiche A est ici **50 fois plus stable** que la Fiche B ($5 \times 10^{-12} / 10^{-13} = 50$). Le maser, excellent oscillateur libre à court terme, serait donc le meilleur choix pour cette tâche spécifique. Cela illustre la règle du chapitre : il n'existe pas de palmarès absolu, mais des horloges adaptées à des fenêtres d'observation différentes.

## Chapitre 4 — La relativité dans le tic-tac

### Exercice 1 — Équivalent-distance d'une dérive relativiste

**Question 1 : Erreur de pseudo-distance après une journée**

L'erreur de pseudo-distance $\Delta \rho$ correspond à la distance parcourue par la lumière (le signal) pendant la durée de la dérive temporelle accumulée $\Delta t$.
La formule est :
$$ \Delta \rho = c \times \Delta t $$
Avec les valeurs fournies :
- $c \simeq 3 \times 10^8$ m/s
- $\Delta t = 38\ \mu\text{s} = 38 \times 10^{-6}$ s

Le calcul donne :
$$ \Delta \rho = 3 \times 10^8 \times 38 \times 10^{-6} = 114 \times 10^2 = 11\,400 \text{ m} $$
**Résultat :** L'erreur de pseudo-distance est d'environ **$11,4$ km** (soit $1,1 \times 10^4$ m). On retrouve l'ordre de grandeur de $10$ km mentionné dans le chapitre.

**Question 2 : Dérive en mètres par seconde et en mètres par minute**

La dérive spatiale par seconde s'obtient en répartissant l'erreur totale d'une journée sur le nombre de secondes que compte cette journée.
Une journée compte $86\,400$ s. La dérive en distance par seconde ($v_{\text{dérive}}$) est donc :
$$ v_{\text{dérive}} = \frac{\Delta \rho}{\Delta t_{\text{jour}}} = \frac{11\,400 \text{ m}}{86\,400 \text{ s}} \approx 0,132 \text{ m/s} $$
*(Note : On peut aussi passer par la dérive temporelle relative $\frac{38 \times 10^{-6}}{86\,400} \approx 4,4 \times 10^{-10}$ s/s, puis multiplier par $c$, ce qui donne $3 \times 10^8 \times 4,4 \times 10^{-10} = 0,132$ m/s).*

Pour obtenir la dérive en mètres par minute, on multiplie par $60$ :
$$ v_{\text{dérive/min}} = 0,132 \times 60 \approx 7,9 \text{ m/min} $$
**Résultat :** La dérive est d'environ **$0,13$ m/s**, ce qui correspond à près de **$8$ mètres par minute**.

**Question 3 : Temps nécessaire pour dépasser 100 m d'erreur**

On cherche le temps $t_{100}$ au bout duquel l'erreur cumulée atteint $100$ m. En supposant une dérive linéaire (ce qui est le cas sur une courte durée), on utilise la vitesse de dérive calculée précédemment :
$$ t_{100} = \frac{100 \text{ m}}{v_{\text{dérive}}} = \frac{100}{0,132} \approx 758 \text{ s} $$
Convertissons ce temps en minutes :
$$ t_{100} = \frac{758}{60} \approx 12,6 \text{ minutes} $$
**Résultat :** Il faut environ **$12$ à $13$ minutes** pour que l'erreur de position dépasse la barre des $100$ mètres. Cela illustre la rapidité avec laquelle l'effet relativiste devient opérationnellement critique s'il n'est pas corrigé.

### Exercice 2 — Deux courbes à tracer qualitativement

**Objectif de l'exercice**
Il s'agit de comprendre comment les deux composantes de la correction relativiste (gravitationnelle et cinématique) varient au cours d'une révolution sur une orbite elliptique, et pourquoi leurs modulations s'additionnent au lieu de se compenser.

**Description de l'axe horizontal**
L'axe horizontal représente le temps sur une révolution complète (un peu moins de 12 heures pour un satellite de navigation). On y place deux points clés :
- Le **périapside** (le point le plus bas et le plus proche de la Terre).
- L'**apoapside** (le point le plus haut et le plus éloigné), situé à mi-révolution.

**1. Courbe de la contribution gravitationnelle**
- **Valeur moyenne :** Environ $+46\ \mu\text{s/jour}$. L'horloge en altitude avance plus vite que celle au sol car le potentiel gravitationnel est moins profond (moins négatif).
- **Variation :** Au **périapside**, le satellite est au plus bas (potentiel plus profond), l'avance est donc *minimale* (la courbe descend légèrement). À l'**apoapside**, le satellite est au plus haut (potentiel moins profond), l'avance est *maximale* (la courbe monte légèrement).
- **Amplitude :** La modulation est de l'ordre de quelques dixièmes de microseconde par jour.

**2. Courbe de la contribution cinématique**
- **Valeur moyenne :** Environ $-7\ \mu\text{s/jour}$. L'horloge en mouvement retarde par rapport à celle au sol (dilatation du temps).
- **Variation :** D'après les lois de Kepler, le satellite va plus vite au **périapside** et moins vite à l'**apoapside**. Ainsi, au périapside, le ralentissement cinématique est *maximal* (la courbe descend vers des valeurs plus négatives). À l'apoapside, le ralentissement est *minimal* (la courbe remonte vers des valeurs moins négatives).
- **Amplitude :** Également de l'ordre de quelques dixièmes de microseconde par jour.

**3. Courbe de la somme (Correction totale)**
- **Valeur moyenne :** La somme des moyennes donne $+46 - 7 = +39\ \mu\text{s/jour}$ (l'arrondi à $+38\ \mu\text{s/jour}$ ou $+38,5\ \mu\text{s/jour}$ est retenu dans le chapitre selon la précision des constantes).
- **Variation et signe :** C'est ici que réside la subtilité fondamentale du chapitre. Contrairement aux valeurs moyennes qui se combattent, les *variations* s'additionnent.
  - À l'**apoapside** : la gravité fait avancer l'horloge au maximum ($+$) ET la vitesse la fait ralentir au minimum ($-$). Les deux effets poussent la somme vers le **haut** (avance maximale).
  - Au **périapside** : la gravité fait avancer l'horloge au minimum ($+$) ET la vitesse la fait ralentir au maximum ($-$). Les deux effets poussent la somme vers le **bas** (avance minimale).
- **Résultat graphique :** La courbe somme oscille autour de $+38\ \mu\text{s/jour}$ avec une amplitude de modulation qui est la *somme* des amplitudes des deux autres courbes. Elle atteint son maximum à l'apoapside et son minimum au périapside.

**Ce qu'il faut retenir (Critères d'une bonne réponse)**
Une réponse complète doit absolument faire apparaître que :
1. Les ordres de grandeur moyens sont respectés ($+46$, $-7$, $+38\ \mu\text{s/jour}$).
2. Les phases des oscillations sont correctement identifiées par rapport au périapside et à l'apoapside.
3. L'étudiant a bien compris que si les effets moyens s'opposent (l'un est positif, l'autre négatif), leurs variations orbitales vont dans le *même sens* et s'amplifient mutuellement, créant le terme périodique de la correction (le terme en $e \cos E$ ou $e \sin E$ selon la forme intégrée).

## Chapitre 5 — Le système de temps comme une institution

### Exercice 1 — Mini glossaire des trois temps

## Corrigé — Exercice 1 : Mini glossaire des trois temps

### 1. Glossaire proposé

**TAI — temps atomique international.**
TAI compte les secondes continues issues de la comparaison et de la combinaison d'un ensemble d'horloges atomiques (aucune horloge ne fait autorité seule), en échelle continue sans aucune couture ; lors d'une seconde intercalaire, TAI ne reçoit pas de seconde supplémentaire et continue d'avancer, car il ne suit pas la rotation de la Terre.

**UT1 — temps lié à la rotation de la Terre.**
UT1 compte l'orientation de la Terre dans sa rotation, c'est-à-dire la position du méridien qui fait face au Soleil, avec une incertitude mesurée et publiée ; lors d'une seconde intercalaire, UT1 ne saute pas puisqu'on l'observe au lieu de le décréter, et c'est UTC qui est recalé pour rester voisin de lui grâce à la valeur $\mathrm{UT1}-\mathrm{UTC}$ (DUT1).

**UTC — temps universel coordonné.**
UTC compte des secondes civiles qui suivent la continuité de TAI tout en restant proches de la rotation terrestre grâce à des sauts ; lors d'une seconde intercalaire, UTC insère la seconde $23^{\mathrm{h}}\,59^{\mathrm{min}}\,60^{\mathrm{s}}$ et ce jour compte 86 401 secondes au lieu de 86 400, sans que TAI soit modifié.

**Temps GPS — temps du système de navigation GPS.**
Le temps GPS compte des semaines et des secondes continues depuis une époque de référence, sans jamais recevoir de seconde intercalaire ; lors d'une seconde intercalaire UTC, le temps GPS ne saute pas, de sorte que son décalage entier vers UTC — valeur que le message doit diffuser explicitement, ici $+18\,\mathrm{s}$ — augmente d'une seconde, et c'est ce décalage qu'il faut appliquer pour convertir le temps GPS en UTC avant d'afficher une heure civile.

### 2. Vérification avec les contraintes de l'exercice

| Contrainte | Vérification |
|---|---|
| Aucun mot « vrai » | Aucune des quatre phrases n'emploie « vrai » ni ses dérivés. |
| Prévoir le comportement à une seconde intercalaire | TAI : pas de saut, suite continue. UT1 : pas de saut, grandeur observée en continu. UTC : $23^{\mathrm{h}}\,59^{\mathrm{min}}\,60^{\mathrm{s}}$, jour de 86 401 s. Temps GPS : pas de saut, décalage entier vers UTC qui augmente d'une seconde. |
| Conversion vers UTC explicite (temps de navigation) | La phrase GPS dit explicitement « convertir le temps GPS en UTC » et rappelle que le décalage $+18\,\mathrm{s}$ est diffusé dans le message. |
| Pas de raccourci par « l'heure » | Chaque phrase est indexée sur le nom de l'échelle : remplacer « TAI », « UT1 » ou « temps GPS » par « l'heure » supprime l'information de comportement face au saut et rend la phrase fausse ou vide. |

**Résultat final :** le glossaire ci-dessus — quatre phrases courtes, chacune indiquant ce que l'échelle compte, ce qu'elle ne fait pas, et ce qui se produit à une seconde intercalaire.

### Exercice 2 — Analyser un message fictif

## Corrigé — Exercice 2 : Analyser un message fictif

### Données du message et convention de signe

- Temps du système lu sur le satellite : $t_{\mathrm{sv}} = 04^{\mathrm{h}}\,12^{\mathrm{min}}\,18{,}000\,000^{\mathrm{s}}$
- Biais d'horloge : $b = -7{,}4\,\mu\mathrm{s} = -7400\,\mathrm{ns}$
- Dérive : $\dot{t} = +1{,}8\times 10^{-10}\,\mathrm{s/s}$
- Temps écoulé depuis l'époque du modèle : $\Delta t = 7200\,\mathrm{s}$
- Délai de groupe diffusé : $\tau_{\mathrm{g}} = +2{,}4\,\mathrm{ns}$
- Correction relativitaire : $\delta t_{\mathrm{rel}} = +21\,\mathrm{ns}$
- Décalage système–UTC : $\Delta_{\mathrm{syst-UTC}} = +18\,\mathrm{s}$
- Indice de données : âgé de 110 min

Convention cohérente avec le chapitre : le biais est l'écart du temps du satellite par rapport au temps du système, $\delta t_{\mathrm{sv}} = t_{\mathrm{sv}} - t_{\mathrm{syst}}$. On en déduit $t_{\mathrm{syst}} = t_{\mathrm{sv}} - \delta t_{\mathrm{sv}}$, avec

$$\delta t_{\mathrm{sv}} = b + \dot{t}\,\Delta t + \delta t_{\mathrm{rel}}.$$

### 1. Erreurs corrigées et ordre d'application

**Ce que le message permet de corriger :**
1. le biais d'horloge (terme constant du modèle) ;
2. la dérive (terme linéaire en $\Delta t$) ;
3. la correction relativitaire (liée à l'excentricité de l'orbite) ;
4. le délai de groupe diffusé, pour la voie de modulation concernée ;
5. le décalage d'échelle système → UTC.

**Ordre approximatif :**
1. Construire la correction d'horloge $b + \dot{t}\,\Delta t + \delta t_{\mathrm{rel}}$ pour passer de $t_{\mathrm{sv}}$ à $t_{\mathrm{syst}}$ (le terme relativitaire dépend de la position sur l'orbite : il suppose une éphéméride correcte).
2. Appliquer le délai de groupe à la bonne voie (monofréquence ou bifréquence), généralement en même temps que la formation de la pseudodistance.
3. Convertir l'échelle vers UTC avec $+18\,\mathrm{s}$ pour l'affichage civil, seulement après avoir le temps du système.

**Ordres de grandeur si l'on omet chaque terme :**
- biais : $7{,}4\,\mu\mathrm{s} \times c \approx 2{,}2\,\mathrm{km}$ (« plus de deux kilomètres » dans le chapitre) ;
- dérive sur 2 h : $1{,}8\times10^{-10} \times 7200 = 1{,}296\,\mu\mathrm{s}$, soit $\approx 390\,\mathrm{m}$ (ordre de grandeur du chapitre) ;
- relativité : $21\,\mathrm{ns} \approx 6{,}3\,\mathrm{m}$ ;
- délai de groupe : $2{,}4\,\mathrm{ns} \approx 0{,}7\,\mathrm{m}$ ;
- décalage d'échelle : $18\,\mathrm{s}$ pour l'affichage — une erreur d'échelle ne se rattrape pas en améliorant la trilatération.

### 2. Erreurs non corrigées par le message

Même si tous les chiffres sont exacts, le message ne corrige ni :
- le retard ionosphérique ;
- le retard troposphérique ;
- les réflexions multiples (multipath) ;
- l'horloge du récepteur ;
- la qualité de l'éphéméride (qui, en cascade, dégrade la correction relativitaire elle-même) ;
- un éventuel mélange mal annoncé entre deux constellations ;
- une mauvaise compréhension de l'échelle civile lors de l'affichage.

Il reste en outre un résidu du modèle d'horloge : quelques nanosecondes, quelques dizaines de centimètres au plus, auxquelles s'ajoutent les autres erreurs du budget.

### 3. Signification de « indice de données âgé de 110 min »

Les paramètres sont estimés au sol à partir d'observations passées, puis extrapolés jusqu'à leur prochaine actualisation. Un paramètre âgé de 110 min n'est pas faux : il est moins bien garanti. L'incertitude croît avec l'âge parce que l'horloge du satellite vieillit, dérive et réagit aux variations thermiques entre deux remontées de données. Il faut donc examiner les indices de données, les fenêtres d'ajustement et les horodatages d'émission ; au besoin, préférer des produits de précision ou des corrections transmises en temps quasi réel plutôt que les seuls paramètres diffusés.

### 4. Heure UTC à afficher (avant les corrections de propagation)

**Étape 1 — correction d'horloge :**

$$\delta t_{\mathrm{sv}} = -7{,}4\,\mu\mathrm{s} + (1{,}8\times10^{-10})(7200\,\mathrm{s}) + 21\,\mathrm{ns}$$

$$\delta t_{\mathrm{sv}} = -7400\,\mathrm{ns} + 1296\,\mathrm{ns} + 21\,\mathrm{ns} = -6083\,\mathrm{ns} = -6{,}083\,\mu\mathrm{s}.$$

**Étape 2 — temps du système (attention au signe : $t_{\mathrm{syst}} = t_{\mathrm{sv}} - \delta t_{\mathrm{sv}}$) :**

$$t_{\mathrm{syst}} = 18{,}000\,000\,\mathrm{s} - (-0{,}000\,006\,083\,\mathrm{s}) = 18{,}000\,006\,083\,\mathrm{s}.$$

**Étape 3 — conversion système → UTC ($t_{\mathrm{UTC}} = t_{\mathrm{syst}} - 18\,\mathrm{s}$) :**

$$t_{\mathrm{UTC}} = 18{,}000\,006\,083\,\mathrm{s} - 18\,\mathrm{s} = 0{,}000\,006\,083\,\mathrm{s}.$$

**Résultat final :**

$$\boxed{t_{\mathrm{UTC}} = 04^{\mathrm{h}}\,12^{\mathrm{min}}\,00{,}000\,006\,083^{\mathrm{s}}}$$

soit $6{,}083\,\mathrm{ns}$ après $04^{\mathrm{h}}\,12^{\mathrm{min}}\,00^{\mathrm{s}}$ ; les autres corrections de propagation ne sont pas encore appliquées.

### 5. Deuxième récepteur : écart de 3 ns

**Non**, il ne faut pas en conclure qu'un des deux récepteurs est en panne.

- $3\,\mathrm{ns} \times c \approx 0{,}9\,\mathrm{m}$ de trajet lumineux : c'est un écart de l'ordre de grandeur des résidus de modèle, pas une anomalie.
- Chaque constellation maintient son propre temps de système : certains systèmes appliquent les secondes intercalaires, d'autres introduisent des décalages propres, d'autres encore fournissent des paramètres de conversion entre échelles. Des décalages inter-systèmes de l'ordre de la nanoseconde sont donc attendus et documentés.
- Le récepteur doit lire quelle échelle il utilise et quelle traduction appliquer : l'écart apparent peut venir de la conversion d'échelle, pas de l'horloge.
- On ne soupçonne un dysfonctionnement que si l'écart est inexplicable, dépasse les écarts inter-systèmes publiés et leurs tolérances, ou croît de façon systématique.

### Conclusion prudente

Un correctif bien appliqué réduit une incertitude documentée ; il ne transforme pas un message en vérité. Le correctif est une promesse datée : il dit « ceci était conforme à tel modèle, pour tel signal, jusqu'à telle limite ». Une institution sérieuse ne promet pas l'absence d'erreur, elle documente l'erreur qu'elle sait mesurer.

## Chapitre 6 — Orbiter, ce n'est pas tourner en rond

### Exercice 1 — Estimer une période depuis une altitude

# Exercice 1 — Estimer une période depuis une altitude

## But de l'exercice
Estimer l'**ordre de grandeur** de la période de révolution d'un satellite d'altitude de l'ordre de 20 000 km, à partir des seules données du chapitre. On ne cherche pas une valeur à la seconde près, mais une justification complète et une réponse en heures.

## Données fournies
- Altitude : $h \approx 20\,000$ km
- Rayon terrestre : $R_T \approx 6\,370$ km
- Paramètre gravitationnel de la Terre : $\mu \approx 4\times10^5\ \text{km}^3/\text{s}^2$

## Étape 1 — Calculer le demi-grand axe $a$

Pour une orbite quasi circulaire, le demi-grand axe est la somme du rayon terrestre et de l'altitude :

$$
a \approx R_T + h
$$

$$
a \approx 6\,370 + 20\,000 = 26\,370\ \text{km} \approx 2{,}64\times10^4\ \text{km}
$$

**Justification.** Le chapitre insiste sur ce point : l'annonce d'une « altitude de 20 200 km » est un raccourci ; le nombre qui travaille dans les formules est $a$. C'est bien $a$ qui entre dans la troisième loi de Kepler.

## Étape 2 — Méthode A : calcul direct

On applique la forme newtonienne de la troisième loi de Kepler :

$$
T = 2\pi\sqrt{\frac{a^3}{\mu}}
$$

**Détail du calcul (ordre de grandeur, on simplifie les chiffres) :**

1. $a^3 \approx (2{,}64\times10^4)^3 \approx 1{,}84\times10^{13}\ \text{km}^3$.
2. $\dfrac{a^3}{\mu} \approx \dfrac{1{,}84\times10^{13}}{4\times10^5} \approx 4{,}6\times10^7\ \text{s}^2$.
3. $\sqrt{4{,}6\times10^7} \approx 6{,}8\times10^3\ \text{s}$.
4. $T \approx 2\pi\times 6{,}8\times10^3 \approx 4{,}3\times10^4\ \text{s}$.
5. Conversion en heures : $T \approx \dfrac{4{,}3\times10^4}{3\,600} \approx 12\ \text{h}$.

**Vérification d'unités.** $[a^3/\mu] = \text{km}^3/(\text{km}^3\,\text{s}^{-2}) = \text{s}^2$ ; la racine carrée est bien en secondes. Le facteur $2\pi$ est sans dimension. L'unité est donc correcte.

## Étape 3 — Méthode B : mise à l'échelle depuis l'orbite basse

Le chapitre fournit une référence : orbite à 400 km, $a_{\text{ref}} \approx 6\,770$ km, $T_{\text{ref}} \approx 90$ min.

**Rapport des demi-grands axes :**

$$
\frac{a}{a_{\text{ref}}} \approx \frac{26\,400}{6\,770} \approx 3{,}9
$$

**Loi de mise à l'échelle $T \propto a^{3/2}$ :**

$$
\left(\frac{a}{a_{\text{ref}}}\right)^{3/2} \approx 3{,}9^{3/2} \approx 7{,}7
$$

**Période obtenue :**

$$
T \approx 90\ \text{min}\times 7{,}7 \approx 693\ \text{min} \approx 11{,}5\ \text{h}
$$

**Pourquoi l'exposant $3/2$ ?** Comme l'explique le chapitre, deux effets se cumulent : le chemin à parcourir croît comme $a$, et la gravité s'affaiblit, ce qui ralentit le satellite, avec un facteur $\sqrt{a}$. Le produit $a\times\sqrt{a} = a^{3/2}$. C'est aussi une conséquence directe de $T^2 \propto a^3$.

## Étape 4 — Comparaison et réponse finale

- Méthode directe : $T \approx 12$ h.
- Méthode par échelle : $T \approx 11{,}5$ h.

Les deux approches concordent à la précision de l'estimation demandée.

**Réponse finale :** à une altitude de l'ordre de 20 000 km, la période est de l'ordre de

$$
T \approx 12\ \text{heures},
$$

soit le voisinage d'une **demi-journée sidérale** (avec les valeurs précises du chapitre, $h = 20\,200$ km, $a \approx 26\,600$ km, $T \approx 12$ h). C'est le régime des systèmes de navigation globale : le satellite paraît plus lent qu'en orbite basse, mais sa géométrie change encore pendant une observation.

## Erreurs fréquentes
1. **Oublier $R_T$** : prendre $a = 20\,000$ km sous-estime fortement $T$ (erreur d'environ 25 % sur $a$, donc d'environ 35 % sur $T$).
2. **Utiliser l'altitude $h$ au lieu de $a$** dans la formule de Kepler — erreur conceptuelle classique signalée dans le chapitre.
3. **Mauvaise unité pour $\mu$** : ici on travaille en km, donc $\mu \approx 4\times10^5\ \text{km}^3/\text{s}^2$ (et non en unités SI, où ce serait $\approx 4\times10^{14}\ \text{m}^3/\text{s}^2$).
4. **Exposant erroné** : écrire $T \propto a^3$ ou $T \propto a^2$ au lieu de $T \propto a^{3/2}$.
5. **Confondre période et jour solaire** : pour un ordre de grandeur, 12 h convient ; le chapitre précise que la valeur de référence est une demi-journée *sidérale* (environ 11 h 58 min).
6. **Croire que l'estimation est fausse parce qu'elle donne 11,5 h au lieu de 12 h** : l'exercice demande un ordre de grandeur ; l'écart vient de l'arrondi sur $\mu$ et sur $h$.

---

# Exercice 2 — Dessiner une orbite inclinée

## But de l'exercice
Dessiner une orbite inclinée et repérer la **bande de latitudes** qu'elle survole, pour $i = 0^\circ$, $i = 55^\circ$, $i = 90^\circ$ et $i = 98^\circ$.

Cet exercice est **graphique et conceptuel** : on ne fournit aucune mesure expérimentale. On attend une démarche de construction, des valeurs théoriques calculables, et l'observation de la forme de la trace au sol.

## Démarche attendue

### 1. Poser le repère et le plan de référence
- Dessiner la Terre (cercle) ou, pour la trace au sol, une carte avec l'équateur tracé.
- Plan de référence : **plan équatorial terrestre**, dans un repère inertiel géocentrique (zéro des longitudes au point vernal, comme dans le chapitre).
- La **latitude** se mesure par rapport à l'équateur, non par rapport à la verticale du lieu.

### 2. Positionner le plan orbital
- L'inclinaison $i$ est l'angle entre le plan de l'orbite et le plan équatorial.
- Le plan orbital coupe l'équateur selon une ligne passant par les **deux nœuds** (ascendant et descendant).
- Faire pivoter le plan de $i$ autour de cette ligne d'intersection : c'est le geste « incliner la feuille de papier sur laquelle l'ellipse est dessinée ».

### 3. Orienter le parcours
- Repérer le **nœud ascendant** : point où le satellite franchit l'équateur en montant vers le nord.
- Orienter le sens de circulation sur l'orbite (utile pour distinguer prograde et rétrograde).

### 4. Projeter la trace au sol
- Pour chaque position, reporter la latitude atteinte sur la carte.
- Formule de projection fournie par le chapitre :

$$
\sin\varphi = \sin i\,\sin u,
$$

où $\varphi$ est la latitude et $u$ l'argument de latitude (angle parcouru dans le plan orbital depuis le nœud ascendant).

### 5. Analyser la bande et la fréquentation
- Bande théorique : $[-i,\,+i]$ pour une orbite **prograde** ; $\pm(180^\circ - i)$ pour une orbite **rétrograde**.
- Observer la forme de la trace : sinusoïde **aplatie près de ses extrémités**.

## Valeurs théoriques pour les quatre inclinaisons

### Cas 1 : $i = 0^\circ$ (orbite équatoriale)

$$
\sin\varphi = \sin 0^\circ\,\sin u = 0 \quad \Rightarrow \quad \varphi \equiv 0^\circ \text{ pour tout } u.
$$

- **Bande de latitudes :** réduite à l'équateur.
- **Observation :** le satellite reste toujours au sud d'un observateur du nord ; il ne passe jamais au zénith de tel observateur (sauf s'il se trouve lui-même sur l'équateur).
- **Trace :** une ligne le long de l'équateur ; grâce à la rotation terrestre, cette ligne glisse d'environ $24^\circ$ vers l'ouest par jour solaire.

### Cas 2 : $i = 55^\circ$ (prograde, type navigation)

$$
\sin\varphi = \sin 55^\circ\,\sin u.
$$

- Le maximum de $|\sin\varphi|$ vaut $\sin 55^\circ$ (atteint pour $u = 90^\circ$ ou $270^\circ$).
- **Bande de latitudes :** de $-55^\circ$ à $+55^\circ$.
- **Observation :** la trace est une sinusoïde qui oscille entre ces deux limites.
- **Intérêt pour la position :** un récepteur à $45^\circ$ de latitude nord voit des satellites monter au-dessus de lui (jusqu'à $55^\circ$ N) et d'autres passer plus au sud : le maillage angulaire est favorable (cf. la discussion du chapitre sur la dilution de la précision).

### Cas 3 : $i = 90^\circ$ (orbite polaire)

$$
\sin\varphi = \sin u.
$$

- **Bande de latitudes :** de $-90^\circ$ à $+90^\circ$, c'est-à-dire d'un pôle à l'autre.
- **Observation :** le satellite franchit les deux pôles ; sur la carte, la trace relie le pôle nord au pôle sud en passant par l'équateur.

### Cas 4 : $i = 98^\circ$ (rétrograde)

- Vérification du sens : $\cos i = \cos 98^\circ < 0$, donc l'orbite est bien **rétrograde** (le satellite tourne à contresens de la rotation terrestre).
- Règle du chapitre : pour une orbite rétrograde, on lit $180^\circ - i$.

$$
180^\circ - 98^\circ = 82^\circ.
$$

- **Bande de latitudes :** de $-82^\circ$ à $+82^\circ$.
- **Vérification croisée avec la formule :** $|\sin\varphi|_{\max} = |\sin 98^\circ| = \sin 82^\circ$, donc $|\varphi|_{\max} = 82^\circ$. Les deux méthodes coïncident.
- **Piège à éviter :** on ne peut pas atteindre $98^\circ$ de latitude (le maximum absolu est $90^\circ$) ; ce n'est pas non plus $90^\circ$ : l'inclinaison « effective » par rapport à l'équateur, dans le sens de rotation utile, est $82^\circ$.

## Pourquoi la trace s'aplatit près des extrémités

On dérive la relation $\sin\varphi = \sin i\,\sin u$ par rapport à $u$ :

$$
\cos\varphi\,\frac{d\varphi}{du} = \sin i\,\cos u,
\qquad \text{soit} \qquad
\frac{d\varphi}{du} = \frac{\sin i\,\cos u}{\cos\varphi}.
$$

- **Près des latitudes extrêmes** ($u = 90^\circ$ ou $270^\circ$) : $\cos u = 0$, donc $\dfrac{d\varphi}{du} = 0$. La latitude cesse presque de changer : le satellite « traîne » au-dessus des hautes latitudes de sa bande.
- **En traversant l'équateur** ($u = 0^\circ$ ou $180^\circ$) : $\varphi = 0$, $\cos\varphi = 1$, donc $\dfrac{d\varphi}{du} = \pm\sin i$ : c'est le changement de latitude le plus rapide.

Sur une carte, la trace est donc **plus dense près des extrémités** de la bande. Le chapitre utilise cette image pour distinguer deux notions souvent confondues :

1. la **latitude maximale atteinte** (borne de la bande) ;
2. la **latitude la plus souvent vue** (zone où la trace se concentre).

Pour une orbite circulaire, $u$ avance uniformément avec le temps : l'aplatiment correspond aussi à un **temps de passage** plus long en haute latitude. Pour une ellipse, la deuxième loi de Kepler modifie encore la répartition en temps, sans supprimer l'effet géométrique.

## Tableau récapitulatif des résultats finaux

| $i$ | Nature | Borne de la bande | Latitude maximale atteinte |
|---|---|---|---|
| $0^\circ$ | équatoriale | $\{0^\circ\}$ | $0^\circ$ |
| $55^\circ$ | prograde | $\pm 55^\circ$ | $55^\circ$ |
| $90^\circ$ | polaire | $\pm 90^\circ$ | $90^\circ$ (pôles) |
| $98^\circ$ | rétrograde | $\pm 82^\circ$ | $82^\circ = 180^\circ - 98^\circ$ |

Dans tous les cas, la trace est une sinusoïde qui s'aplatit près de ses limites : le satellite y passe **plus de temps en latitude**, puis traverse rapidement l'équateur.

## Ce qu'on doit observer (critères de réussite)
1. L'équateur est bien le plan de référence, et $i$ est mesuré par rapport à lui.
2. Les quatre bandes de latitudes correspondent au tableau ci-dessus.
3. Le cas $i = 98^\circ$ est traité comme rétrograde avec $180^\circ - 98^\circ = 82^\circ$.
4. La trace n'est pas parcourue uniformément : densité plus forte près des latitudes extrêmes.
5. (Bonus, cf. chapitre) la rotation terrestre décale la trace d'environ $24^\circ$ vers l'ouest par jour solaire : les passages ne se répètent pas exactement sur la même longitude à chaque tour.

## Erreurs fréquentes
1. **Mesurer $i$ par rapport à la verticale** (ou à un méridien) au lieu de l'équateur.
2. **Pour $i = 98^\circ$**, noter une bande à $\pm 98^\circ$ (impossible en latitude) ou $\pm 90^\circ$, au lieu de $\pm 82^\circ$.
3. **Confondre latitude maximale et latitude la plus fréquentée** — l'aplatiment près des extrémités est justement ce qui distingue les deux.
4. **Oublier le sens de circulation** : la bande de latitudes ne change pas, mais l'orientation du nœud ascendant et le sens de la trace si (rétrograde vs prograde) changent.
5. **Dessiner seulement l'ellipse dans son plan**, sans projeter la trace sur la carte : on rate alors la sinusoïde et son aplatissement.
6. **Confondre $i$ avec $\omega$** (argument du périapside) : $\omega$ oriente l'ellipse *dans* son plan ; c'est $i$ qui décide de la bande de latitudes.
7. **Ignorer le décalage quotidien en longitude** dû à la rotation terrestre et conclure à tort que la trace se referme exactement à chaque révolution.
8. **Tracer une constellation équatoriale et prétendre qu'elle convient à un récepteur à $45^\circ$ N** : les satellites resteraient dans le même secteur sud, sans diversité angulaire — c'est exactement l'contre-exemple discuté dans le chapitre.

## Chapitre 7 — Une constellation est un maillage, pas une foule

### Exercice 1 — Compter les voix nécessaires

**Objectif pédagogique.** Comprendre pourquoi le nombre minimal de satellites visibles n'est pas un simple comptage, mais une question d'inconnues indépendantes et de géométrie.

**Données du problème.**
- Inconnues spatiales : $x, y, z$ (trois coordonnées du récepteur).
- Inconnue d'horloge : $b$ (biais d'horloge du récepteur, commun à toutes les mesures).
- Chaque mesure sur un satellite fournit une pseudo-distance : $\rho_i = d_i + c \cdot b$, où $d_i$ est la distance géométrique au satellite $i$ et $c$ la célérité de la lumière.

---

**Question 1 — Nombre de mesures simultanées pour un système fermé.**

Un système est fermé lorsque le nombre d'équations indépendantes égale le nombre d'inconnues. Ici, les inconnues sont :
$$\{x,\, y,\, z,\, b\} \quad \Rightarrow \quad 4 \text{ inconnues.}$$
Chaque satellite distinct fournit une équation de mesure indépendante. Il faut donc :
$$\boxed{4 \text{ mesures simultanées sur 4 satellites distincts.}}$$

---

**Question 2 — Cas d'une horloge parfaite.**

Si l'horloge du récepteur était parfaitement synchronisée avec les horloges atomiques des satellites, le biais $b$ serait connu (nul ou constant connu). Il ne resterait que les trois inconnues spatiales $x, y, z$. Le système se fermerait alors avec :
$$\boxed{3 \text{ mesures simultanées.}}$$

*Remarque pratique.* Cette situation est purement théorique pour un récepteur civil courant : les quartz grand public dérivent, et une erreur de $1\,\mu\text{s}$ sur $b$ engendre environ $300\,\text{m}$ d'erreur de position ($d = c \cdot \Delta t \approx 3\times 10^8 \times 10^{-6} = 300\,\text{m}$). La quatrième mesure est donc indispensable en pratique.

---

**Question 3 — Utilité d'une cinquième mesure.**

Avec exactement 4 mesures et 4 inconnues, le système admet une solution unique mais *aucun degré de liberté* : il ne peut pas révéler une incohérence interne. Si l'une des mesures est fausse (multi-trajet, éphéméride erronée, satellite défaillant), l'erreur se propage silencieusement dans la position calculée.

Avec une 5ᵉ mesure, on obtient une équation surnuméraire. On peut alors :
- comparer la position obtenue avec 4 mesures à celle obtenue avec 4 autres mesures choisies parmi les 5 ;
- calculer un *résidu* de cohérence ;
- déclencher une alerte si ce résidu dépasse un seuil (principe du RAIM — *Receiver Autonomous Integrity Monitoring*).

$$\boxed{\text{La 5ᵉ mesure donne le droit de douter : elle permet de détecter une mesure fautive.}}$$

---

**Question 4 — Pourquoi deux mesures du même satellite ne comptent pas double.**

Deux mesures successives ou redondantes sur *le même* satellite partagent :
- la même position du satellite (même vecteur directeur vers le récepteur) ;
- le même biais d'horloge $b$ au même instant ;
- la même géométrie de visée.

Les deux équations obtenues sont donc *linéairement dépendantes* (ou quasi identiques aux bruits de mesure près). Elles n'apportent pas une nouvelle direction de regard, donc pas une nouvelle contrainte indépendante sur $(x, y, z, b)$. Le système ne gagne pas un degré de liberté effectif.

$$\boxed{\text{Deux mesures d'un même satellite ne constituent pas deux voix indépendantes.}}$$

**À retenir.** Ce qui compte n'est pas le nombre brut de mesures, mais le nombre de *regards géométriquement distincts* sur le ciel. Le maillage se juge à la diversité des directions, pas à l'épaisseur du tableau.

### Exercice 2 — Repérer le trou dans la grille

**Objectif pédagogique.** Apprendre à juger une constellation non sur son total de présences, mais sur sa maille la plus faible, et comprendre le rôle des phases orbitales dans la continuité de service.

**Rappel du critère de service.**
Une zone est correctement servie à un instant donné si et seulement si :
$$N_{\text{sat}}(\text{zone},\, t) \geq 4.$$

---

**Question 1 — Quelle grille laisse un trou de couverture ?**

On parcourt chaque case des deux tableaux en cherchant une valeur strictement inférieure à 4.

- **Grille A** : toutes les cases valent 4 ou 5. Aucun défaut.
- **Grille B** : à l'instant $t_0$, la zone $Z_4$ ne voit que **3** satellites.

$$\boxed{\text{La grille B laisse un trou de couverture.}}$$

---

**Question 2 — Localisation précise du trou.**

En relisant la ligne $t_0$ de la grille B :
$$Z_1=8,\quad Z_2=4,\quad Z_3=4,\quad Z_4=\mathbf{3},\quad Z_5=4,\quad Z_6=4.$$
Le seuil $\geq 4$ n'est violé qu'en un seul endroit :
$$\boxed{\text{Trou à l'instant } t_0 \text{, dans la zone } Z_4 \text{ (3 satellites visibles au lieu de 4).}}$$

---

**Question 3 — Pourquoi l'excédent de Z1 à t0 ne compense-t-il pas Z4 ?**

La visibilité d'un satellite est une propriété *locale* : elle dépend de la ligne de vue entre le satellite et le point au sol considéré. Un satellite visible depuis $Z_1$ n'est pas automatiquement visible depuis $Z_4$, surtout si ces zones sont séparées de plusieurs centaines de kilomètres ou si l'élévation au-dessus de l'horizon devient trop faible.

Autrement dit, la couverture n'est pas une *réserve transportable* d'une zone à l'autre. On ne peut pas « déplacer » les 4 satellites excédentaires de $Z_1$ vers $Z_4$ sans modifier la géométrie orbitale elle-même.

$$\boxed{\text{Un surplus local ne compense jamais un déficit ailleurs : la visibilité n'est pas fongible.}}$$

C'est précisément la leçon du chapitre : *une foule dense peut laisser un passage vide, un maillage bien construit ne cède pas.*

---

**Question 4 — Modification de phase à apporter.**

Le trou à $(Z_4, t_0)$ signifie qu'à cet instant, aucun satellite d'aucun plan ne survole $Z_4$ avec une élévation suffisante. Pour résorber ce trou sans ajouter de satellite, on peut agir sur le **facteur de phase** $F$ de la notation $i:T/P/F$ :

- décaler angulairement un satellite d'un plan adjacent de façon qu'il arrive au-dessus de $Z_4$ à l'instant $t_0$ ;
- choisir un décalage qui place le satellite à une *élévation élevée* (pas à l'horizon), afin qu'il apporte une géométrie de bonne qualité et non une visibilité fragile ;
- vérifier que ce décalage ne crée pas un nouveau trou ailleurs, ni à un autre instant (contrainte de continuité).

$$\boxed{\text{Ajuster la phase d'un plan voisin pour amener un satellite haut au-dessus de } Z_4 \text{ à } t_0.}$$

**À retenir.** On ne juge pas une constellation à son inventaire total (ici 108 présences dans les deux grilles), mais à la robustesse de sa maille la plus faible. La phase orbitale est l'outil qui permet de répartir intelligemment la présence plutôt que de l'accumuler.

## Chapitre 10 — L'intégrité : oser dire que l'on ne sait pas

### Exercice 2 — Classer quatre défauts selon leur effet sur l'intégrité

## Démarche générale

Pour chaque défaut, il faut caractériser cinq dimensions : sa **nature statistique** (biais systématique ou dispersion aléatoire), sa **visibilité par le RAIM** (redondance interne au récepteur), sa **visibilité par un contrôle externe** (station au sol de position connue, SBAS/GBAS), son **délai typique avant alerte** pour une phase critique, et la **phase de vol la plus exposée**. Aucune case ne doit recevoir un simple « oui » ou « non » : le chapitre insiste sur le fait que la détection est toujours *conditionnelle* (sous telle géométrie, dans tel délai, pour telle limite).

---

## Tableau de classement

| Défaut | Biais ou dispersion ? | Visible par redondance interne (RAIM) ? | Visible par contrôle externe ? | Delta avant alerte (ordre de grandeur) | Phase la plus exposée |
|---|---|---|---|---|---|
| **Horloge satellite** | Biais commun à tous les utilisateurs de ce satellite (décalage de pseudo-distance partagé) | Oui **si** $n\geq 5$ et bonne géométrie ; non si le satellite fautif est le seul en excès ou si la géométrie est pauvre | Oui, très bien vu par les stations de suivi qui observent le satellite en continu | Quelques secondes (SBAS) à quelques minutes (monitoring sol sans augmentation) | Approche de précision (LPV, APV) où le budget vertical est serré |
| **Éphéméride erronée** | Biais lentement variable, dépendant de la géométrie utilisateur–satellite | Oui, par résidus, dès que $n-4\geq 1$ et que l'erreur dépasse le bruit de mesure | Oui, par comparaison avec une orbite de référence (IGS, centre de contrôle) | Minutes à dizaines de minutes (le segment de contrôle met du temps à téléverser une nouvelle éphéméride) | En route et approche : l'erreur se projette différemment selon la position, donc partout |
| **Ionosphère perturbée** | Biais corrélé à l'élévation et au trajet, partiellement corrigé par modèle ou SBAS ; la part résiduelle domine souvent le budget | Mal vu : plusieurs satellites proches partagent le même retard, leurs résidus restent cohérents entre eux | Oui par SBAS (grilles ionosphériques régionales), difficilement par GBAS très local | Secondes à minutes selon la dynamique (scintillation rapide vs orage magnétique lent) | Approche sous basses latitudes, haute latitude (aurores), ou de nuit en période d'activité solaire |
| **Défaut du récepteur** (horloge locale, câble d'antenne, front-end RF) | Biais commun à **toutes** les mesures du récepteur | **Non** : les résidus restent cohérents entre eux, le RAIM ne voit rien | Oui, par une référence extérieure au récepteur (station connue, autre capteur, autre constellation traitée indépendamment) | Peut être très long, voire indéfini sans référence extérieure | Toutes les phases, mais critique en approche de précision où un biais de quelques mètres est inacceptable |

---

## Réponses aux questions de réflexion

### 1. Défaut invisible au RAIM car il affecte toutes les mesures à la fois

C'est le **défaut du récepteur** (horloge locale, retard de câble, dérive du front-end). Le RAIM teste la *cohérence interne* des mesures : si toutes les pseudo-distances sont décalées dans le même sens par un biais commun, les résidus projetés dans l'espace de parité restent proches de zéro. Le récepteur calcule alors une position fausse mais « propre », avec des résidus petits et un $\text{HPL}$/$\text{VPL}$ faussement rassurant. C'est exactement le cas cité dans le chapitre : « si un câble d'antenne introduit un retard, les résidus restent magnifiquement cohérents. » Le RAIM ne peut pas se surveiller lui-même.

### 2. Défaut le plus difficile à borner

L'**ionosphère perturbée**. Le retard ionosphérique dépend de la fréquence (d'où la correction possible en bi-fréquence), mais aussi de l'élévation du satellite, de l'azimut, de la position du récepteur, de l'heure locale, de la saison et de l'activité solaire. Un modèle global (Klobuchar, NeQuick) ne réduit qu'une partie du biais ; un SBAS fournit une grille régionale qui reste interpolée. La borne $\sigma_{\text{iono}}$ varie donc d'un utilisateur à l'autre et d'une minute à l'autre, ce qui en fait le terme dominant et le plus incertain du budget d'erreur en mono-fréquence.

### 3. Défaut le plus rapidement détecté par une station au sol de position connue

L'**horloge satellite**. Une station géodésique connaît sa position au centimètre près et observe le satellite en continu. Un saut d'horloge se traduit immédiatement par un écart de pseudo-distance cohérent sur cette station et, par comparaison avec les autres stations du réseau, sur l'ensemble des utilisateurs du satellite. La détection est donc à la fois **rapide** (quelques secondes) et **robuste** (plusieurs stations confirment). C'est d'ailleurs pour cette raison que les segments de contrôle diffusent un mot d'état de santé et un indice de précision (URA pour GPS, SISA pour Galileo) : l'horloge est le défaut le mieux surveillé du segment spatial.

### 4. Apport d'une constellation indépendante pour chaque défaut

Ajouter une deuxième constellation (par exemple Galileo en complément de GPS) change la donne de façon **différente selon le défaut**, et c'est là tout l'intérêt :

- **Horloge satellite** : le biais ne touche qu'un satellite d'une constellation. En traitant les deux constellations avec des horloges de référence distinctes, le récepteur peut croiser les solutions et détecter l'incohérence. Gain important.
- **Éphéméride erronée** : même logique — les segments de contrôle sont indépendants, une faute d'orbite sur un satellite GPS n'affecte pas Galileo. Le contrôle croisé est efficace.
- **Ionosphère** : amélioration **partielle seulement**. Deux satellites de constellations différentes mais proches dans le ciel traversent la même bulle ionosphérique et subissent des retards corrélés. L'indépendance des systèmes ne brise pas la corrélation spatiale du milieu. Le gain vient surtout de l'augmentation du nombre de mesures et de l'amélioration de la géométrie (meilleur VDOP), qui resserrent le $\text{VPL}$.
- **Défaut du récepteur** : si le défaut est **commun** aux deux chaînes de réception (même antenne, même câble, même oscillateur local), l'ajout d'une constellation ne change rien — le biais reste commun à toutes les mesures. Si au contraire les chaînes sont physiquement séparées (deux récepteurs indépendants, antennes distinctes), alors la comparaison des deux solutions devient un contrôle externe très puissant, capable de révéler un défaut localisé sur une seule chaîne.

---

## Ce qu'il faut retenir

La réponse attendue n'est jamais « le défaut est détecté ». Elle est toujours de la forme : **le défaut est détecté sous telle condition (géométrie, nombre de satellites, redondance), dans tel délai (secondes, minutes), pour telle limite (HAL, VAL de la phase concernée).** C'est cette formulation conditionnelle qui fait toute la différence entre une estimation et un verdict — et c'est précisément l'enjeu du chapitre sur l'intégrité.

### Erreurs fréquentes à éviter

- Répondre « oui / non » dans les colonnes de visibilité : toute détection est conditionnelle.
- Confondre **biais** (décalage moyen reproductible) et **dispersion** (bruit autour de la moyenne). L'ionosphère résiduelle est un biais, pas du bruit.
- Oublier que le RAIM exige $n\geq 5$ pour détecter et $n\geq 6$ pour exclure. Avec quatre satellites, aucun test d'intégrité autonome n'est possible.
- Croire qu'un satellite « sain » au sens du message de navigation est un satellite sans erreur : c'est seulement un satellite dont les défauts connus restent sous le seuil de déclaration, avec la latence du segment de contrôle.

## Chapitre 13 — La troposphère et les autres ralentisseurs

### Exercice 1 — Un trajet réfléchi allongé d’une trentaine de mètres

**Question 1 : Retard de l'écho par rapport au trajet direct**

- **Données :** L'allongement du chemin est $\Delta d = 30\ \text{m}$. La vitesse de la lumière est $c \approx 3 \times 10^8\ \text{m·s}^{-1}$.
- **Démarche :** Le retard temporel $\Delta t$ correspond au temps supplémentaire mis par le signal pour parcourir la distance additionnelle $\Delta d$.
- **Formule :** $\Delta t = \frac{\Delta d}{c}$.
- **Calcul :** $\Delta t = \frac{30}{3 \times 10^8} = 1 \times 10^{-7}\ \text{s}$.
- **Conversion :** Sachant que $1\ \text{ns} = 10^{-9}\ \text{s}$, on a $1 \times 10^{-7}\ \text{s} = 100\ \text{ns}$.
- **Résultat final :** Le retard de l'écho est de $1 \times 10^{-7}\ \text{s}$, soit $100\ \text{ns}$.

**Question 2 : Erreur de pseudo-distance**

- **Démarche :** La pseudo-distance est la distance déduite du temps de parcours. Si le récepteur interprète l'écho comme le signal direct, il mesure un temps allongé de $\Delta t$.
- **Calcul théorique :** L'erreur géométrique maximale est $\Delta P = c \cdot \Delta t = 30\ \text{m}$.
- **Analyse fine (cohérente avec le chapitre) :** Sur un code GPS C/A, la longueur d'une puce (*chip*) est d'environ $293\ \text{m}$. L'écho arrive à $30 / 293 \approx 0,10$ puce du signal direct. Le corrélateur du récepteur ne voit donc pas deux pics séparés, mais une déformation du pic principal.
- **Résultat final :** L'allongement géométrique est de $30\ \text{m}$, mais l'erreur effective sur la mesure de code dépend de la déformation du pic de corrélation (de quelques décimètres à plusieurs mètres selon la stratégie du récepteur), car l'écho se superpose au signal direct.

**Question 3 : Différence avec l'erreur finale sur la position**

- **Justification :** La position n'est pas le résultat d'une seule mesure, mais l'intersection de plusieurs sphères issues d'au moins quatre satellites. L'erreur de $30\ \text{m}$ sur une seule pseudo-distance est absorbée et répartie par le filtre du récepteur (moindres carrés, filtre de Kalman). La géométrie de la constellation, la pondération des mesures et le nombre de satellites visibles permettent d'atténuer l'impact d'une mesure aberrante. De plus, si le trajet direct existe, l'erreur oscille souvent autour de zéro et peut être lissée.
- **Résultat final :** L'erreur sur la position est généralement inférieure à l'erreur de pseudo-distance grâce à la redondance des mesures et à la géométrie du réseau de satellites.

**Question 4 : Impact du blocage du trajet direct**

- **Justification :** Si le trajet direct est bloqué, le récepteur ne reçoit que le signal réfléchi. On passe d'une situation de multipath classique (superposition d'ondes, oscillation autour de la vérité) à une situation NLOS (*non-line-of-sight* ou hors ligne de vue). Il n'y a plus d'interférence : le biais sur la pseudo-distance devient systématiquement positif, stable, et proche de l'allongement géométrique ($30\ \text{m}$). Le chapitre qualifie cela d'« illusion stable ».
- **Résultat final :** Le blocage du direct transforme le multipath (bruit moyennable) en un biais NLOS tenace qui déplace la position de manière constante s'il n'est pas détecté et exclu.

### Exercice 2 — Classer trois environnements fictifs

**Objectif de l'exercice :** Distinguer les effets de la troposphère (retard hydrostatique et humide) de ceux de l'environnement local (multipath et détours du signal), en évaluant les risques pour trois sites.

**Analyse détaillée des sites :**

- **Site A (Falaise, air sec, vent fort, masque à l'ouest) :**
  - *Retard hydrostatique ($ZHD$) :* La pression stable rend ce retard très prévisible.
  - *Retard humide ($ZWD$) :* L'air sec et le vent fort impliquent une vapeur d'eau faible. Le retard humide est minimal.
  - *Multipath :* Le risque est faible à modéré. La roche calcaire est plutôt rugueuse (diffusion), mais la paroi à l'ouest crée un masque et peut générer des échos pour les satellites bas.
  - *Bilan :* Risque global faible, dominé par la géométrie (masque) plutôt que par des détours de signal.

- **Site B (Cour, verre, sol mouillé, métal, masque à $5^\circ$) :**
  - *Retards troposphériques :* Ils existent mais ne sont pas le danger principal.
  - *Multipath :* Risque maximal. Le chapitre souligne que le verre (réflexion spéculaire), le sol mouillé (miroir horizontal) et le métal proche (container à $4\ \text{m}$) sont des réflecteurs redoutables. Le masque d'élévation très bas ($5^\circ$) laisse entrer les signaux rasants, qui subissent le plus de détours locaux et dont le facteur de projection $m(\theta)$ est très grand.
  - *Bilan :* Environnement de « miroirs » générant des échos puissants et changeants.

- **Site C (Champ, plan de sol, matin humide, horizon dégagé) :**
  - *Retard hydrostatique :* Normal.
  - *Retard humide ($ZWD$) :* Le matin humide augmente la pression partielle de vapeur d'eau. Le retard humide est élevé et constitue le principal défi météorologique.
  - *Multipath :* Risque minimal. Le plan de sol rejette les ondes rasantes, l'horizon est dégagé, et les surfaces réfléchissantes sont éloignées ($300\ \text{m}$).
  - *Bilan :* Installation idéale contre les détours locaux, mais sensible au ralentissement de l'air humide.

**Classement et synthèse (Réponse modèle) :**

1. **Risque de détour (Multipath) maximal : Site B.** L'abondance de surfaces spéculaires à proximité et l'acceptation des élévations basses en font un environnement où le voisinage « allonge le chemin » de manière imprévisible.
2. **Risque intermédiaire : Site A.** Le retard troposphérique y est bien maîtrisé. Le risque de multipath est limité par la nature diffuse de la roche, bien que le masque à l'ouest puisse dégrader la géométrie.
3. **Risque de multipath minimal, mais retard humide notable : Site C.** L'installation s'affranchit des détours locaux. En revanche, l'humidité rappelle que « l'air neutre ralentit l'heure » : le $ZWD$ devra être estimé, mais il ne s'agit pas d'une erreur de trajet local.

**Critères d'une bonne réponse (pour l'étudiant) :**
- Avoir séparé les phénomènes : retard de milieu (troposphère, $ZHD$ et $ZWD$) vs allongement géométrique (multipath, NLOS).
- Avoir identifié les mots-clés du texte : « sol mouillé », « verre », « métal » comme amplificateurs de multipath ; « air sec » comme facilitateur de modélisation.
- Avoir noté l'importance du masque d'élévation : $5^\circ$ laisse entrer les signaux bas vulnérables, tandis qu'un plan de sol protège l'antenne.
- Avoir conclu que l'humidité (Site C) ralentit le signal de manière estimable, alors que les reflets (Site B) le trompent.

## Chapitre 14 — Le récepteur n'est pas innocent

### Exercice 1 — Deux colonnes de responsabilités

**Objectif :** Distinguer les erreurs liées au matériel (récepteur) de celles liées à l'environnement (milieu), et identifier les cas limites.

### Tableau de classification

| Dépend du récepteur | Dépend du milieu |
|---|---|
| Dérive du TCXO | Ionosphère |
| Retard du câble d'antenne * | Troposphère |
| Tension d'alimentation instable | Scintillation |
| Masque d'élévation réglé à 15° | Réflexion sur un mur voisin * |
| Délai d'horodatage logiciel | |
| Biais inter-fréquence | |
| Variation du centre de phase * | |
| Bruit thermique du corrélateur * | |

*Note : Les éléments marqués d'un astérisque (*) appartiennent aux deux colonnes. L'éphéméride périmée n'y figure pas car elle nécessite une troisième colonne « Défaut du message / Satellite ».*

### Justifications (une phrase par élément)

- **Dérive du TCXO** : C'est une instabilité de l'oscillateur interne du récepteur, indépendante de l'environnement extérieur.
- **Retard du câble d'antenne** : Le délai de propagation est une propriété du câble (récepteur), mais sa variation dépend de la température extérieure (milieu).
- **Variation du centre de phase** : C'est une propriété de l'antenne (récepteur), mais elle se manifeste en fonction de l'angle d'arrivée du signal (géométrie/milieu).
- **Bruit thermique du corrélateur** : Il est généré par l'électronique du récepteur, mais son impact dépend du rapport $C/N_0$ qui est dégradé par le milieu.
- **Tension d'alimentation instable** : C'est un défaut purement interne lié à la gestion de l'énergie du récepteur.
- **Masque d'élévation réglé à 15°** : C'est un choix de configuration logicielle fait par l'utilisateur ou le fabricant du récepteur.
- **Délai d'horodatage logiciel** : C'est une latence de traitement interne propre à l'architecture du récepteur.
- **Ionosphère** : C'est une couche de l'atmosphère qui ralentit le signal, totalement extérieure au récepteur.
- **Troposphère** : C'est la basse atmosphère qui induit un délai non dispersif, indépendant du matériel.
- **Scintillation** : Ce sont des fluctuations rapides du signal dues aux irrégularités de l'ionosphère (milieu).
- **Réflexion sur un mur voisin** : Le multipath est créé par l'environnement (milieu), mais la capacité à le rejeter dépend de la largeur du corrélateur et de l'antenne (récepteur).
- **Biais inter-fréquence du récepteur** : C'est un décalage électronique interne entre les différents filtres et convertisseurs du récepteur.
- **Éphéméride périmée** : C'est une erreur de modélisation de l'orbite du satellite ; elle ne dépend ni du milieu de propagation, ni du récepteur, mais du segment de contrôle qui génère le message de navigation.

### Exercice 2 — Simuler une perte de cycle et expliquer le saut

**Objectif :** Comprendre l'impact d'un glissement de cycle (*cycle slip*) sur la mesure de phase et sur la solution de positionnement.

### 1. Glissement d'un cycle entier

À l'époque $k$, la mesure de phase est :
$$\phi_k = \frac{\rho_k}{\lambda} + N + \varepsilon_k$$

À l'époque $k+1$, avec un déplacement $\Delta\rho = 0,40$ m et un glissement d'un cycle ($N \to N+1$), la mesure observée est :
$$\phi_{k+1}^{obs} = \frac{\rho_k + \Delta\rho}{\lambda} + (N + 1) + \varepsilon_{k+1}$$

La différence de phase observée est :
$$\phi_{k+1}^{obs} - \phi_k = \frac{\Delta\rho}{\lambda} + 1 + (\varepsilon_{k+1} - \varepsilon_k)$$

La prédiction géométrique (sans glissement ni bruit) est $\frac{\Delta\rho}{\lambda}$. L'écart par rapport à cette prédiction est donc de **1 cycle**.
En mètres, cet écart vaut :
$$1 \times \lambda = 1 \times 0,19 \text{ m} = 0,19 \text{ m}$$
Soit un saut de **19 cm**.

### 2. Glissement d'un demi-cycle

Si le glissement est d'un demi-cycle ($N \to N + 0,5$), l'écart par rapport à la prédiction géométrique est de **0,5 cycle**.
En mètres, cet écart vaut :
$$0,5 \times \lambda = 0,5 \times 0,19 \text{ m} = 0,095 \text{ m}$$
Soit un saut de **9,5 cm**.

### 3. Double différence entre deux époques et deux satellites

Soit le satellite $i$ (affecté par le glissement) et le satellite $j$ (satellite de référence, sans glissement).
La différence simple entre les époques $k$ et $k+1$ pour chaque satellite est :
- Pour $i$ : $\Delta\phi_i = \frac{\Delta\rho_i}{\lambda} + 1$
- Pour $j$ : $\Delta\phi_j = \frac{\Delta\rho_j}{\lambda}$

La double différence (différence entre les deux satellites) est :
$$\Delta\nabla\phi = \Delta\phi_i - \Delta\phi_j = \frac{\Delta\rho_i - \Delta\rho_j}{\lambda} + 1$$

**Conclusion sur le résidu :** Le résidu (l'écart entre la double différence observée et la double différence géométrique attendue) contient l'intégralité du glissement, soit **1 cycle (0,19 m)**. Le saut n'est pas éliminé par la double différence car il n'est pas commun aux deux satellites ; il reste intégralement dans la combinaison concernée.

### 4. Pourquoi la solution calculée saute

Le filtre de positionnement conserve l'ancienne valeur de l'ambiguïté entière $N$ et interprète le cycle supplémentaire comme une augmentation soudaine de la distance géométrique. Ce décalage de 19 cm n'étant pas du bruit mais un biais discret, il se répercute directement sur la position calculée, provoquant un saut artificiel. Le satellite n'a pourtant pas changé de trajectoire ; c'est uniquement le récepteur qui a perdu le fil de son comptage, transformant une erreur de carnet en un faux mouvement.

## Chapitre 15 — Du retard au choix : traiter les erreurs

### Exercice 1 — Construire un budget d’erreurs fictif

**Objectif** : Comprendre comment combiner des incertitudes indépendantes pour former un budget d'erreurs global, et saisir l'impact d'une erreur commune sur la décision finale.

**Étape 1 : Identifier les incertitudes individuelles**
Le problème fournit les écarts-types ($\sigma_k$) pour cinq sources d'erreurs sur la pseudo-distance :
- Horloge satellite : $\sigma_1 = 0,4\ \mathrm{m}$
- Éphéméride : $\sigma_2 = 0,7\ \mathrm{m}$
- Ionosphère résiduelle : $\sigma_3 = 1,8\ \mathrm{m}$
- Troposphère : $\sigma_4 = 0,5\ \mathrm{m}$
- Récepteur et multipath : $\sigma_5 = 0,9\ \mathrm{m}$

**Étape 2 : Calculer la variance totale**
Puisque ces erreurs sont supposées indépendantes, on applique la règle de combinaison des variances donnée dans le chapitre :
$$\sigma_{\text{tot}}^2 = \sum_{k=1}^5 \sigma_k^2$$
Calculons chaque variance ($\sigma_k^2$) :
- $\sigma_1^2 = 0,4^2 = 0,16\ \mathrm{m}^2$
- $\sigma_2^2 = 0,7^2 = 0,49\ \mathrm{m}^2$
- $\sigma_3^2 = 1,8^2 = 3,24\ \mathrm{m}^2$
- $\sigma_4^2 = 0,5^2 = 0,25\ \mathrm{m}^2$
- $\sigma_5^2 = 0,9^2 = 0,81\ \mathrm{m}^2$

La somme des variances est :
$$\sigma_{\text{tot}}^2 = 0,16 + 0,49 + 3,24 + 0,25 + 0,81 = 4,95\ \mathrm{m}^2$$

**Étape 3 : Déduire l'incertitude totale (écart-type)**
L'incertitude globale à $1\sigma$ est la racine carrée de la variance totale :
$$\sigma_{\text{tot}} = \sqrt{4,95} \simeq 2,22\ \mathrm{m}$$
On retiendra l'ordre de grandeur de **$2,2\ \mathrm{m}$ à $1\sigma$**.
Si l'on fait l'hypothèse d'une distribution gaussienne des erreurs, l'intervalle de confiance à $2\sigma$ (environ 95 %) est le double :
$$2\sigma_{\text{tot}} \simeq 4,4\ \mathrm{m}$$

**Étape 4 : Analyser le cas d'une erreur commune**
Le chapitre insiste sur le fait qu'une erreur commune ne se divise pas par racine carrée. Supposons qu'un biais commun de $0,6\ \mathrm{m}$ affecte deux satellites.
- **En position absolue** : ce biais s'ajoute linéairement à l'incertitude statistique. L'incertitude totale devient $\sigma_{\text{abs}} \approx 2,2 + 0,6 = 2,8\ \mathrm{m}$. L'erreur commune s'impose pleinement.
- **En position relative (différence entre satellites)** : le biais commun est présent de part et d'autre avec le même signe et s'annule par soustraction. L'incertitude reste proche de $2,2\ \mathrm{m}$ (voire moins, car les erreurs atmosphériques partagées s'annulent aussi partiellement).

*Conclusion pédagogique* : Le budget d'erreurs n'est pas une propriété absolue du système, mais dépend de la question posée (absolue ou relative). Même budget, deux réponses différentes : la question commande l'addition.

### Exercice 2 — Comparer deux pondérations face à une mesure aberrante

**Objectif** : Évaluer l'efficacité de la pondération *a priori* (par qualité estimée) face à l'ajustement robuste *a posteriori* lorsqu'une mesure est aberrante.

**Étape 1 : Calculer l'influence de la mesure aberrante dans le Schéma A**
Le Schéma A ne pondère que par la géométrie (élévation). Le satellite 3 a un poids $w_3 = 4$ et un résidu aberrant $r_3 = 18\ \mathrm{m}$.
Dans un ajustement aux moindres carrés classiques, la contribution de ce satellite à la fonction objectif $\sum w_i r_i^2$ est :
$$C_A = w_3 \times r_3^2 = 4 \times 18^2 = 4 \times 324 = 1296$$
Cette valeur énorme va « tirer » la solution vers l'erreur, dégradant fortement la position finale.

**Étape 2 : Calculer l'influence dans le Schéma B**
Le Schéma B intègre la qualité estimée. Le satellite 3 ayant un faible $C/N_0$, son incertitude est gonflée à $\sigma_3 = 3,0\ \mathrm{m}$, ce qui lui donne un poids très faible $w_3 = 1 / 3,0^2 \simeq 0,11$.
Sa contribution à la fonction objectif devient :
$$C_B = w_3 \times r_3^2 \simeq 0,11 \times 324 \simeq 36$$
**Comparaison** : La dégradation est $1296 / 36 = 36$ fois moins influente. Le Schéma B protège donc beaucoup mieux la solution.
*Limite* : Cette protection n'a fonctionné que parce que la dégradation (faible $C/N_0$) était **visible avant l'ajustement**.

**Étape 3 : Le cas du satellite aberrant avec un $C/N_0$ élevé**
Si le satellite 3 subit une réflexion franche (multipath) mais conserve un signal fort ($C/N_0$ élevé), le Schéma B lui attribuera la même incertitude que le Schéma A ($\sigma_3 = 0,5\ \mathrm{m}$, donc $w_3 = 4$).
La pondération *a priori* devient aveugle : les deux schémas donneront une contribution de $1296$. La pondération ne sait plus rien faire car elle ne protège que contre ce qu'on peut annoncer à l'avance.

**Étape 4 : L'apport de l'ajustement robuste (Huber)**
C'est ici que l'ajustement robuste intervient. Il ne se base pas sur le poids initial, mais sur le résidu constaté.
Avec un seuil de Huber $k = 1,345$ et une incertitude locale $\sigma = 0,5\ \mathrm{m}$, le seuil de basculement est :
$$k\sigma = 1,345 \times 0,5 = 0,6725 \simeq 0,67\ \mathrm{m}$$
Puisque le résidu $|r_3| = 18\ \mathrm{m}$ dépasse largement ce seuil, la fonction d'influence plafonne. La contribution n'est plus quadratique mais linéaire. En utilisant la formule du coût de Huber pour les grandes erreurs, la contribution pondérée plafonnée vaut environ :
$$C_{\text{robuste}} \simeq w_3 \times k\sigma \times \left(|r_3| - \frac{k\sigma}{2}\right) \simeq 4 \times 0,67 \times (18 - 0,34) \simeq 48$$
Au lieu de $1296$, l'influence est ramenée à $48$. Le satellite aberrant continue de voter, mais son vote est muselé.

**Conclusion et critères d'une bonne réponse**
- **Ce qu'il faut retenir** : La pondération (Schéma B) protège contre les défauts *annoncés* par les indicateurs de qualité ($C/N_0$, élévation). L'ajustement robuste protège contre les défauts *découverts* en comparant la mesure au modèle (résidus).
- **Critère d'excellence** : Une bonne réponse doit souligner qu'aucune de ces deux méthodes ne dispense de l'étape finale et indispensable : **relire et analyser les résidus** pour y chercher une structure (ex. signature de multipath) et prendre une décision explicite (exclure, dégrader, s'abstenir). Un estimateur robuste qui ne débouche sur aucune de ces phrases n'est qu'un joli minimiseur.

## Chapitre 16 — Trilatération : quatre inconnues, quatre mesures

### Exercice 1 — Système d'équations et matrice de linéarisation

**1. Système d'équations pour quatre satellites**

En posant $\tau = c\,\delta t$, l'équation fondamentale de la pseudo-distance $\rho_i = \|x - s_i\| + c\,\delta t + \epsilon_i$ se développe explicitement pour les quatre satellites :

$$ \rho_1 = \sqrt{(x-x_1)^2 + (y-y_1)^2 + (z-z_1)^2} + \tau + \epsilon_1 $$
$$ \rho_2 = \sqrt{(x-x_2)^2 + (y-y_2)^2 + (z-z_2)^2} + \tau + \epsilon_2 $$
$$ \rho_3 = \sqrt{(x-x_3)^2 + (y-y_3)^2 + (z-z_3)^2} + \tau + \epsilon_3 $$
$$ \rho_4 = \sqrt{(x-x_4)^2 + (y-y_4)^2 + (z-z_4)^2} + \tau + \epsilon_4 $$

**2. Identification des inconnues**

Le système possède exactement quatre inconnues qui constituent le vecteur d'état $X = (x, y, z, \tau)^{\mathsf T}$ :
- $x, y, z$ : les trois coordonnées spatiales de la position du récepteur.
- $\tau$ : le biais de l'horloge du récepteur converti en mètres ($\tau = c\,\delta t$).

*Attention :* la vitesse de la lumière $c$ est une constante connue, et les positions des satellites $s_i = (x_i, y_i, z_i)$ sont supposées connues grâce aux éphémérides. Elles ne sont donc pas des inconnues de ce système.

**3. Linéarisation et matrice $H$**

On linéarise le système autour d'une position approchée $X_0 = (x_0, y_0, z_0, \tau_0)^{\mathsf T}$. Pour chaque satellite $i$, on calcule la distance géométrique approchée :
$$ \hat r_i = \sqrt{(x_0-x_i)^2 + (y_0-y_i)^2 + (z_0-z_i)^2} $$

Le vecteur unitaire $u_i$ est défini comme pointant **du satellite $i$ vers la position approchée du récepteur** :
$$ u_i = \frac{x_0 - s_i}{\hat r_i} = \left( \frac{x_0-x_i}{\hat r_i},\ \frac{y_0-y_i}{\hat r_i},\ \frac{z_0-z_i}{\hat r_i} \right) $$

En dérivant partiellement chaque équation par rapport aux petites corrections $\Delta x, \Delta y, \Delta z$ et $\Delta \tau$, on obtient la matrice jacobienne $H$ (de dimension $4 \times 4$) :

$$ H = \begin{pmatrix} \frac{x_0-x_1}{\hat r_1} & \frac{y_0-y_1}{\hat r_1} & \frac{z_0-z_1}{\hat r_1} & 1 \\ \frac{x_0-x_2}{\hat r_2} & \frac{y_0-y_2}{\hat r_2} & \frac{z_0-z_2}{\hat r_2} & 1 \\ \frac{x_0-x_3}{\hat r_3} & \frac{y_0-y_3}{\hat r_3} & \frac{z_0-z_3}{\hat r_3} & 1 \\ \frac{x_0-x_4}{\hat r_4} & \frac{y_0-y_4}{\hat r_4} & \frac{z_0-z_4}{\hat r_4} & 1 \end{pmatrix} $$

*Justification de la dernière colonne :* La dérivée partielle de la pseudo-distance par rapport à $\tau$ vaut $1$ car $\tau$ est directement exprimé en mètres. Si l'inconnue avait été $\delta t$ (en secondes), cette colonne aurait été remplie de la constante $c$.

### Exercice 2 — Nature et conséquence du biais d'horloge

Voici une proposition de réponse modèle en trois phrases, respectant toutes les contraintes de l'énoncé :

Le biais d'horloge du récepteur est une erreur de mode commun qui s'ajoute de manière strictement identique à la pseudo-distance de chaque satellite visible. Ce décalage temporel, bien que très faible, se traduit par une erreur spatiale colossale, puisqu'un simple biais d'une microseconde équivaut à 300 mètres et qu'une milliseconde représente 300 kilomètres. Si l'on force $\delta t = 0$ lors du calcul, les trois sphères de trilatération se retrouvent toutes avec un rayon faussement agrandi de cette même longueur $c\,\delta t$, et leur intersection géométrique désigne alors un point radicalement faux, éloigné de la vraie position de plusieurs centaines de mètres.

## Chapitre 17 — Quand les mesures se contredisent

### Exercice 1 — Quatre résidus et un doute

**Contexte et rappels.** On dispose de $n = 7$ satellites pour $4$ inconnues ($x, y, z, b$), soit $n - 4 = 3$ degrés de liberté pour le test global. La statistique $T = \sum (v_i/\sigma_i)^2$ suit, sous l’hypothèse nulle, une loi du $\chi^2$ à $3$ degrés de liberté. Retirer un satellite fait passer à $2$ degrés de liberté. Le résidu *réellement* instructif n’est pas le résidu brut $v_i/\sigma_i$ mais le résidu studentisé :
$$\frac{v_i}{\sigma_i \sqrt{1 - h_{ii}}}$$
car une mesure à fort levier $h_{ii}$ tire la solution vers elle et masque sa propre faute.

---

**a) Coupable désigné par le résidu brut le plus grand.**

On lit directement le tableau : le plus grand résidu brut en valeur absolue est $+2{,}6\,\sigma$ pour le satellite **S5**. Un réflexe naïf consiste donc à accuser S5.

**Réponse : S5.**

---

**b) Coupable désigné par la disparition de l’alerte.**

On examine les valeurs de $T$ après retrait (rappel : avec $2$ degrés de liberté, un seuil typique de fausse alerte se situe autour de $5$ à $6$ selon le risque consenti ; ici l’alerte initiale était active, donc $T$ initial $\gtrsim 6$).

- Retrait de S3 : $T = 7{,}4$ → alerte maintenue.
- Retrait de S5 : $T = 7{,}6$ → alerte maintenue.
- Retrait de S6 : $T = 1{,}4$ → **alerte éteinte**.
- Retrait de S7 : $T = 7{,}9$ → alerte maintenue.

Seul le retrait de S6 fait retomber la statistique bien en dessous du seuil. C’est donc S6 qui portait le désaccord, même si son résidu brut paraissait modeste.

**Réponse : S6.**

---

**c) Pourquoi les deux diagnostics divergent.**

Le satellite S6 possède un levier $h_{ii} = 0{,}86$, proche de $1$ : il a une influence considérable sur la solution, qu’il « tire » vers sa propre mesure. Le calcul des moindres carrés ajuste $\hat{x}$ et $\hat{b}$ pour absorber une grande partie de son erreur, si bien que le résidu brut de S6 reste modeste ($+0{,}9\,\sigma$) alors que c’est lui le vrai coupable — comme un juré qui aurait déjà convaincu le tribunal avant le vote. À l’inverse, S5 a un levier moyen ($0{,}55$) et ne parvient pas à déformer la solution : il porte donc visiblement la dissonance ($+2{,}6\,\sigma$) sans en être la cause. Le résidu studentisé corrige partiellement ce biais : pour S6, $0{,}9 / \sqrt{1 - 0{,}86} \approx 2{,}4\,\sigma$, ce qui révèle une tension réelle, mais c’est bien le test par retrait qui tranche.

---

**d) Vérifications avant exclusion définitive.**

Même si le test redevient vert après retrait de S6, on ne doit pas exclure à l’aveugle. On vérifiera dans l’ordre :

1. **Le saut de position** : calculer $\|\hat{x}_{\text{avec S6}} - \hat{x}_{\text{sans S6}}\|$. Un déplacement de plusieurs dizaines de mètres signale la fragilité de la solution initiale et doit être consigné.
2. **Le facteur de dilution (DOP)** avant et après retrait : si la géométrie se dégrade fortement, l’exclusion apaise le test mais affaiblit la précision — ce n’est pas toujours un progrès net.
3. **La perte de degrés de liberté** : on passe de $3$ à $2$, ce qui amincit la marge de surveillance suivante.
4. **La cohérence temporelle** : observer les résidus de S6 sur plusieurs époques pour distinguer une faute passagère (multitrajet, masque) d’une dérive (éphéméride, biais commun).
5. **La traçabilité** : marquer la solution comme « issue d’une exclusion » et élargir mentalement (ou formellement) son incertitude, car la covariance nominale suppose les mesures connues d’avance.

En résumé : on n’exclut pas un satellite, on écarte une observation dans un contexte, et on garde une mémoire de l’événement.

## Chapitre 18 — Le sol comme complice

### Exercice 1 — Lire une ligne de métadonnées fictive

**Exercice 1 — Lire une ligne de métadonnées fictive**

*Objectif pédagogique* : Apprendre à décortiquer une ligne de métadonnées pour en extraire les informations essentielles à un calcul géodésique rigoureux, en comprenant pourquoi chaque champ est indispensable.

*Analyse détaillée de la ligne* :
La ligne fournie est structurée par des séparateurs `|` et des paires `clé=valeur`. Décortiquons chaque bloc pour répondre aux questions.

- **a) L'horodatage**
  Le premier bloc est `2026-11-30T04:17:30Z`.
  *Justification* : Il s'agit de la date et de l'heure de la mesure ou de la validité du produit. Le suffixe `Z` indique que le temps est exprimé en temps universel coordonné (UTC). En géodésie, dater précisément l'observation est crucial car la Terre tourne et les satellites se déplacent continuellement.

- **b) La référence de coordonnées**
  Le bloc correspondant est `FRAME=ITRF2020 epoch=2026.91`.
  *Justification* : Le repère est l'ITRF2020 (cadre international de référence terrestre). Le chapitre insiste sur le fait qu'une coordonnée sans repère et sans époque n'a pas de sens, car les plaques tectoniques dérivent de quelques centimètres par an. L'époque `2026.91` (soit environ fin novembre 2026) permet de calculer la position exacte de la station à cet instant précis en tenant compte de sa vitesse de déplacement. Les coordonnées elles-mêmes sont données dans le bloc `POS=(4821337.61, 71142.88, 4382960.04) m`.

- **c) L'incertitude annoncée pour l'horloge**
  Le bloc est `CLK=UTC(PTB) offset=-12.4 ns sigma=2.1 ns`.
  *Justification* : L'écart (offset) par rapport à l'échelle de temps de référence est de $-12.4 \text{ ns}$. L'incertitude associée (sigma) est de $2.1 \text{ ns}$. Rappelons qu'une nanoseconde correspond à environ $30 \text{ cm}$ de trajet lumineux ; une incertitude de $2.1 \text{ ns}$ représente donc une incertitude spatiale d'environ $63 \text{ cm}$ sur la pseudo-distance si elle n'était pas corrigée.

- **d) L'incertitude annoncée pour la troposphère**
  Le bloc est `MET=ZTD 2.3184 m sigma=0.0072 m`.
  *Justification* : Le délai zénithal total (ZTD) est de $2.3184 \text{ m}$. L'incertitude (sigma) est de $0.0072 \text{ m}$, soit $7.2 \text{ mm}$. Cette valeur quantifie la confiance que l'on peut accorder au modèle ou à la mesure du retard induit par la troposphère au zénith.

- **e) Le drapeau de qualité**
  Le bloc est `FLAG=OK/ionosphere_moderate`.
  *Justification* : Ce drapeau indique que la ligne est globalement utilisable (`OK`), mais émet une alerte sur l'état de l'ionosphère (`ionosphere_moderate`). Cela signifie que les gradients ou l'activité ionosphérique (ici avec un TEC de $8.7 \text{ TECU}$ et une incertitude de $0.6 \text{ TECU}$) méritent une attention particulière, par exemple en pondérant les mesures à basse élévation ou en vérifiant les cartes IONEX.

*Note complémentaire* : Le champ `PROD=IGS-FINAL rev=3` indique qu'il s'agit d'un produit final (le plus précis, mais à latence longue) dans sa troisième révision. Comme le souligne le chapitre, la révision fait partie intégrante de la traçabilité de la donnée.

### Exercice 2 — Expliquer en trois phrases l'apport d'une station éloignée

**Exercice 2 — Expliquer en trois phrases l'apport d'une station éloignée**

*Objectif pédagogique* : Synthétiser le concept de séparation des erreurs globales et locales grâce aux réseaux de stations, en respectant une contrainte stricte de rédaction (trois phrases exactement).

*Critères d'une bonne réponse* :
1. Respecter strictement la contrainte de longueur (trois phrases, ni plus, ni moins).
2. Mentionner que la station éloignée permet d'estimer des erreurs communes (orbites, horloges des satellites).
3. Expliquer que le réseau permet de dissocier les erreurs globales (satellite) des erreurs locales (site).
4. Préciser que le récepteur utilisateur applique ces corrections globales sans copier la position de la station.

*Exemple de réponse modèle* :
Une station éloignée observe les mêmes satellites que le récepteur utilisateur et permet au réseau d'estimer avec précision les erreurs globales, telles que les écarts d'horloge des satellites et leurs orbites réelles. En croisant les données de multiples stations réparties sur le globe, le réseau parvient à séparer ces erreurs communes de celles qui sont purement locales à chaque site, puis publie des corrections applicables partout. Ainsi, le récepteur distant ne copie pas la position de la station, mais utilise ces produits ouverts pour nettoyer ses propres mesures et réduire son incertitude.

*Analyse de la réponse modèle* :
- **Phrase 1** : Pose le principe de l'observation commune et identifie les erreurs globales (horloges, orbites).
- **Phrase 2** : Explique le mécanisme de séparation des erreurs par le réseau (global vs local) et la publication des corrections.
- **Phrase 3** : Conclut sur l'usage par le récepteur utilisateur (nettoyage des mesures et non copie de position).
Cette réponse est strictement cohérente avec le chapitre, qui rappelle que « le sol observe le ciel pour que le ciel puisse servir le sol » et que la distinction entre erreur locale et globale est le fondement du positionnement différentiel et de ses descendants.

## Chapitre 19 — Le cadre de référence : la carte invisible

### Exercice 1 — Distinguer hauteur ellipsoïdale et hauteur physique à l’aide d’un schéma commenté

**1. Schéma commenté**

```text
                           P ●
                             │ \
                             │  \  ligne de plomb (direction de la pesanteur)
               h             │   \
                             │    \
  ≈≈≈≈≈≈≈≈≈≈≈≈≈≈≈≈≈≈≈≈≈≈≈≈≈  │     ↗ N (ondulation du géoïde)
           géoïde            │    /
                             │   /
               H             │  /
                             │ /
  ───────────────────────────┴─── ellipsoïde (surface lisse)
                       normale à l'ellipsoïde
```

**2. Commentaire en trois phrases**
- La hauteur ellipsoïdale $h$ est une distance géométrique mesurée le long de la normale à l'ellipsoïde, depuis cette surface mathématique lisse jusqu'au point P.
- La hauteur orthométrique $H$ (ou altitude) est une distance physique mesurée le long de la ligne de plomb, depuis le géoïde (surface équipotentielle proche du niveau moyen des mers) jusqu'au point P.
- L'écart $N$ représente l'ondulation du géoïde, c'est-à-dire la distance verticale entre le géoïde et l'ellipsoïde, comptée positivement quand le géoïde est au-dessus de l'ellipsoïde.

**3. Vérification avec la relation $h = H + N$**
- **Cas où le géoïde est au-dessus de l'ellipsoïde ($N > 0$)** : L'ondulation s'ajoute à l'altitude. La hauteur ellipsoïdale est alors strictement supérieure à l'altitude ($h > H$).
- **Cas où le géoïde est en dessous de l'ellipsoïde ($N < 0$)** : L'ondulation est négative et se retranche de l'altitude. La hauteur ellipsoïdale est alors inférieure à l'altitude ($h < H$).
Aucune des deux mesures n'est « la bonne » dans l'absolu : $h$ répond à une question géométrique (utile pour le calcul GNSS), tandis que $H$ répond à une question physique (écoulement de l'eau).

**4. Direction de la pesanteur et non-interchangeabilité**
La flèche de la pesanteur (ligne de plomb) est perpendiculaire au géoïde, tandis que la normale est perpendiculaire à l'ellipsoïde. En raison des irrégularités de masse de la Terre, ces deux directions ne sont pas parfaitement parallèles (c'est la déviation de la verticale). Ainsi, $h$ et $H$ ne sont pas mesurées le long du même axe, ce qui rend ces deux hauteurs fondamentalement distinctes et non interchangeables par une simple translation.

### Exercice 2 — Expliquer pourquoi une coordonnée doit toujours porter une date ou une époque

**Exemple de réponse modèle structurée en quatre temps :**

**(1) Description d'un phénomène naturel**
La croûte terrestre n'est pas immobile : les plaques tectoniques se déplacent en permanence. D'autres phénomènes comme le rebond post-glaciaire, l'affaissement des bassins sédimentaires ou les marées solides déforment également la surface terrestre.

**(2) Ordre de grandeur sur dix ans et comparaison**
Une plaque tectonique se déplace typiquement de quelques centimètres par an (par exemple, 2 à 5 cm/an). Sur une période de dix ans, ce déplacement cumulé atteint donc 20 à 50 centimètres. Cette dérive dépasse ou égale la précision métrique ou décimétrique de nombreux récepteurs GNSS grand public, et est bien supérieure à la précision centimétrique des appareils géodésiques.

**(3) Conséquence d'une comparaison naïve**
Si l'on compare une coordonnée mesurée aujourd'hui avec une coordonnée relevée il y a cinquante ans sans préciser l'époque ni le cadre de référence, on observera un écart de plus d'un mètre (50 ans × 3 cm/an = 1,5 m). On pourrait conclure à tort à un déplacement local anormal (glissement de terrain, erreur de bornage) ou à une faute de mesure, alors que cet écart traduit simplement la dérive tectonique ou l'utilisation de réalisations différentes d'un même cadre de référence.

**(4) Phrase complète de transmission**
« La position de la borne B12 est définie dans la réalisation courante du cadre international (ITRF), à l'époque 2026.0, avec une hauteur ellipsoïdale et une incertitude de cinq centimètres. »

---

**Critères d'une bonne réponse :**
- **Phénomène géophysique** : Citer au moins un mouvement réel de la croûte (tectonique, rebond, marée solide).
- **Cohérence des ordres de grandeur** : Évaluer correctement la dérive sur 10 ans (plusieurs dizaines de centimètres) et la comparer de façon réaliste à la précision des instruments (du mètre au centimètre selon le matériel).
- **Identification du risque** : Comprendre qu'une coordonnée sans date mélange l'histoire du point et l'histoire du repère, créant des erreurs d'interprétation silencieuses.
- **Exhaustivité de la phrase finale** : La formulation doit impérativement contenir les cinq éléments indissociables d'une position rigoureuse : l'identifiant du point, le système de référence (le cadre), l'époque (la date), la nature de la composante verticale (ellipsoïdale ou orthométrique) et l'incertitude associée.

## Chapitre 22 — Le ciel se peuple : débris et durée de vie

### Exercice 1 — Classification des risques de fin de vie

**Objectif** : Évaluer l'impact de différentes fins de vie sur la pérennité de la constellation et de l'environnement orbital en MEO.

**Rappels du cours** :
- **Orbite utile** : zone opérationnelle (MEO, ~20 000 km) où la constellation doit rester intacte pour garantir le service.
- **Orbite de rebut** : zone d'exil pour les satellites en fin de vie.
- **Orbite de passage** : trajectoire de transfert temporaire utilisée lors des lancements.
- **Passivation** : mise à mort sécurisée (ventilation des réservoirs, décharge des batteries) pour éviter les explosions et la fragmentation.
- **Traînée atmosphérique** : négligeable en MEO, ce qui signifie qu'un débris y orbite pendant des millénaires.
- **Résonance orbitale** : interaction gravitationnelle (ex: avec la Lune) qui peut modifier l'excentricité de l'orbite sur le temps long.

**Analyse détaillée des scénarios** :

*Scénario A* : Le satellite est passivé (ce qui évite le risque de fragmentation), mais il est abandonné sur l'**orbite utile**. En MEO, l'absence de traînée atmosphérique signifie qu'il y restera indéfiniment. Il devient un obstacle mortel et immédiat pour les satellites actifs, qui devront consommer leur propre carburant de maintien à poste pour l'éviter. Cela dégrade la géométrie du service, réduit la durée de vie des autres satellites et augmente le risque de collision à court terme.

*Scénario B* : Le satellite est placé sur une orbite de rebut (+500 km), libérant l'orbite utile à court terme. Cependant, la **résonance orbitale** avec l'attraction lunaire va augmenter son excentricité. Sur une échelle de 200 ans, son périgée finira par recouper l'orbite opérationnelle. Ce débris deviendra un piège à long terme pour les générations futures. Le risque est différé mais systémique et catastrophique.

*Scénario C* : Le satellite est sur une orbite de rebut stable (+800 km) et correctement passivé. Il ne menace pas l'orbite utile. Le seul point de friction est le croisement avec l'**orbite de passage**. Ce risque est limité aux brèves fenêtres de lancement des nouveaux satellites et peut être géré par une planification temporelle stricte des lancements.

**Classement final (du plus risqué au moins risqué)** :
1. **Scénario A** : Risque immédiat et critique (encombrement de l'orbite utile, menace directe sur la constellation active).
2. **Scénario B** : Risque différé mais gravissime (piège à long terme dû à la résonance, menaçant la pérennité future de l'orbite).
3. **Scénario C** : Risque mineur et gérable (vigilance ponctuelle lors des lancements sur l'orbite de passage).

### Exercice 2 — Estimation du rythme de renouvellement

**Objectif** : Estimer la fréquence de lancement nécessaire pour maintenir une constellation GNSS en équilibre démographique.

**Données extraites de l'énoncé** :
- Nombre de satellites opérationnels requis : $N = 30$.
- Durée de vie moyenne d'un satellite : $T = 10 \text{ ans}$.

**Démarche de résolution** :

*Étape 1 : Calcul du taux de remplacement annuel*
Pour que la constellation reste à son niveau nominal de $N$ satellites, il faut remplacer l'intégralité du parc sur la durée de vie moyenne $T$. Le nombre de satellites à remplacer par an, noté $\lambda$, est donc :
$$ \lambda = \frac{N}{T} = \frac{30}{10} = 3 \text{ satellites par an} $$

*Étape 2 : Calcul de l'intervalle de temps entre deux renouvellements*
Le temps $\Delta t$ séparant le remplacement de deux satellites individuels est l'inverse du taux annuel. En exprimant une année en mois (12 mois) :
$$ \Delta t = \frac{1 \text{ an}}{\lambda} = \frac{12 \text{ mois}}{3} = 4 \text{ mois} $$

**Résultat final** :
À l'ordre de grandeur près, le système doit lancer un nouveau satellite environ tous les **4 mois** pour compenser la mortalité naturelle de la constellation et garantir que le ciel ne perde jamais ses horloges.

**Note pédagogique et cas limite** :
Dans la pratique spatiale, les agences ne lancent pas un seul satellite tous les 4 mois pour des raisons d'optimisation des coûts de lancement. Elles regroupent les remplacements en lançant des « grappes » de satellites (par exemple, 2 ou 3 satellites à la fois sur un même lanceur) tous les 8 à 12 mois. Cependant, ramené à l'unité, le rythme moyen de renouvellement imposé par la physique et l'usure du système reste bien de l'ordre de quelques mois (4 mois) par satellite. Si les lancements prenaient plus de retard que ce rythme moyen, la constellation perdrait en intégrité et la géométrie de trilatération se dégraderait pour les utilisateurs au sol.

## Chapitre 23 — Le coût du renouvellement

### Exercice 1 — Construire un mini budget en unités relatives

### Question 1 — Coût total de vie d'un satellite individuel

**Démarche :**
Le coût de vie d'un satellite individuel regroupe toutes les dépenses directement liées à ce satellite, de sa conception à sa fin de vie. D'après le chapitre, cela inclut sa fabrication ($S$), son lancement ($L$) et son exploitation annuelle ($E$) multipliée par sa durée de vie ($D$).

**Formule :**
$$C_{vie} = S + L + (E \times D)$$

**Application numérique :**
$$C_{vie} = 1 + 0,5 + (0,12 \times 10)$$
$$C_{vie} = 1,5 + 1,2 = 2,7 \text{ unités}$$

**Résultat :** Le coût total de vie d'un satellite est de **2,7 unités**.

---

### Question 2 — Nombre total de satellites à lancer sur 25 ans

**Démarche :**
Pour maintenir 20 satellites opérationnels en permanence, il faut lancer la constellation initiale, puis remplacer les satellites à mesure qu'ils atteignent leur fin de vie nominale ($D = 10$ ans). 
- **Année 0 :** Lancement de la constellation initiale, soit 20 satellites.
- **Année 10 :** Les 20 satellites initiaux arrivent en fin de vie. Il faut lancer 20 satellites de remplacement.
- **Année 20 :** Les satellites lancés en année 10 arrivent en fin de vie. Il faut lancer 20 nouveaux satellites (même s'ils ne serviront que 5 ans jusqu'à la fin de la période de 25 ans, ils sont indispensables pour maintenir la couverture).
- **Année 30 :** Hors de la période d'étude ($T = 25$ ans).

**Calcul :**
$$N_{total} = 20 + 20 + 20 = 60 \text{ satellites}$$

**Résultat :** Il faudra lancer **60 satellites** au total.

---

### Question 3 — Coût total du système sur 25 ans

**Démarche :**
Le coût total du système additionne le développement initial, le coût d'acquisition et de lancement de tous les satellites, le coût d'exploitation de l'ensemble de la constellation sur la durée totale, et le coût du segment sol.

**Formule :**
$$C_{total} = Dev + N_{total} \times (S + L) + (N_{sat} \times T \times E) + (Sol \times T)$$

**Application numérique :**
- Développement : $4$
- Satellites et lancements : $60 \times (1 + 0,5) = 60 \times 1,5 = 90$
- Exploitation des satellites : $20 \times 25 \times 0,12 = 500 \times 0,12 = 60$
- Segment sol : $2 \times 25 = 50$

$$C_{total} = 4 + 90 + 60 + 50 = 204 \text{ unités}$$

**Résultat :** Le coût total du système sur 25 ans est de **204 unités**.

---

### Question 4 — Répartition en pourcentage et poste dominant

**Démarche :**
On divise le coût de chaque poste par le coût total ($204$) et on multiplie par 100.

**Calculs :**
- **Développement :** $\frac{4}{204} \approx 1,96 \%$
- **Fabrication :** $\frac{60}{204} \approx 29,41 \%$
- **Lancements :** $\frac{60 \times 0,5}{204} = \frac{30}{204} \approx 14,71 \%$
- **Exploitation satellites :** $\frac{60}{204} \approx 29,41 \%$
- **Segment sol :** $\frac{50}{204} \approx 24,51 \%$

**Résultat :** Les postes **Fabrication** et **Exploitation des satellites** dominent le budget à parts égales (environ 29,4 % chacun). Cela illustre le propos du chapitre : le temps d'exploitation pèse autant que le matériel lui-même.

---

### Question 5 — Allongement de la durée de vie à 14 ans

**Démarche :**
Avec $D = 14$ ans, le calendrier des lancements change. 
- **Année 0 :** 20 satellites.
- **Année 14 :** 20 satellites de remplacement.
- **Année 28 :** Hors période ($T = 25$).
Le nombre total de satellites lancés passe de 60 à 40.
Le coût de fabrication augmente : $S = 1,2$.

**Nouveau coût total :**
$$C_{total}' = Dev + N_{total}' \times (S' + L) + (N_{sat} \times T \times E) + (Sol \times T)$$
$$C_{total}' = 4 + 40 \times (1,2 + 0,5) + (20 \times 25 \times 0,12) + (2 \times 25)$$
$$C_{total}' = 4 + 40 \times 1,7 + 60 + 50$$
$$C_{total}' = 4 + 68 + 60 + 50 = 182 \text{ unités}$$

**Analyse de l'avantage :**
L'économie réalisée est de $204 - 182 = 22$ unités, soit une réduction d'environ $10,8 \%$ du budget total.

**Résultat :** Le nouveau coût total est de **182 unités**. Cette option est **très avantageuse** car l'économie générée par la réduction du nombre de lancements et de fabrications compense largement le surcoût unitaire de fabrication et l'exploitation prolongée.

### Exercice 2 — Comparer deux stratégies de maintenance

### Question 1 — Coût total de chaque stratégie sur 30 ans

**Démarche :**
On applique la même logique de budget relatif pour les deux stratégies sur $T = 30$ ans avec $N_{sat} = 24$. Le segment sol est identique ($Sol = 2$/an, soit $60$ unités sur 30 ans).

**Stratégie A (Remplacement fréquent, $D = 8$ ans) :**
- **Lancements :** Année 0, 8, 16 et 24. Soit 4 vagues de 24 satellites = 96 satellites.
- **Coût matériel et lancement :** $96 \times (0,8 + 0,5) = 96 \times 1,3 = 124,8$
- **Exploitation :** $24 \times 30 \times 0,08 = 57,6$
- **Segment sol :** $2 \times 30 = 60$
$$C_{total, A} = 124,8 + 57,6 + 60 = \mathbf{242,4 \text{ unités}}$$

**Stratégie B (Extension de vie, $D = 16$ ans) :**
- **Lancements :** Année 0 et 16. Soit 2 vagues de 24 satellites = 48 satellites.
- **Coût matériel et lancement :** $48 \times (1,5 + 0,5) = 48 \times 2 = 96$
- **Exploitation :** $24 \times 30 \times 0,2 = 144$
- **Segment sol :** $2 \times 30 = 60$
$$C_{total, B} = 96 + 144 + 60 = \mathbf{300 \text{ unités}}$$

**Résultat :** La stratégie A coûte 242,4 unités et la stratégie B coûte 300 unités. La stratégie A est moins coûteuse de 57,6 unités (soit environ 19 % du coût de la stratégie B).

---

### Question 2 — Critères de décision non monétaires

*Exemple de réponse modèle attendue :*
1. **Performance et stabilité du service :** La stratégie A garantit des horloges atomiques récentes et stables, offrant une précision optimale aux utilisateurs. La stratégie B souffrira d'une dégradation inévitable des performances (dérive des horloges, baisse de rendement des panneaux solaires) en fin de cycle de 16 ans.
2. **Résilience de la chaîne industrielle :** La stratégie A exige une cadence de production et de lancement soutenue et régulière. En cas de rupture d'approvisionnement ou d'échec d'un lanceur, la constellation se dégrade très vite. La stratégie B, avec ses satellites durables, offre une marge de manœuvre temporelle bien supérieure face aux aléas industriels.
3. **Impact environnemental et pollution orbitale :** La stratégie A génère deux fois plus de corps de fusées et de satellites en fin de vie à désorbiter, augmentant le risque de débris spatiaux. La stratégie B est plus sobre écologiquement à l'échelle orbitale.

*Critères d'une bonne réponse :*
- L'étudiant doit mobiliser des concepts vus dans le chapitre (dégradation des panneaux solaires, dérive des horloges, logique de marge, pollution orbitale).
- Il ne doit pas se contenter de critères monétaires déguisés.
- Il doit montrer qu'il comprend le compromis entre performance technique et risque opérationnel.

---

### Question 3 — Impact de la réparation en orbite

*Exemple de réponse modèle attendue :*
La réparation en orbite transformerait radicalement l'économie de la stratégie B. En remplaçant uniquement les sous-systèmes défaillants (horloges, réservoirs), on pourrait repousser la durée de vie de la plateforme du satellite bien au-delà de 16 ans, réduisant drastiquement le besoin en nouveaux lancements et en fabrications.

Cependant, cette approche introduit de nouveaux risques majeurs :
- **Risque opérationnel et de collision :** Les manœuvres de rendez-vous orbital et d'amarrage d'un véhicule de service sur un satellite de navigation présentent un risque de collision catastrophique, qui détruirait un actif coûteux et générerait des débris.
- **Complexité de conception :** Les satellites devraient être conçus dès l'origine pour être « réparables » (interfaces mécaniques standardisées, vannes de remplissage accessibles, modularité), ce qui alourdirait leur masse et leur coût de développement initial.
- **Point de défaillance unique :** La constellation deviendrait dépendante du véhicule de service. Si ce véhicule tombe en panne ou subit un échec au lancement, c'est toute la stratégie de maintenance qui s'effondre, laissant les satellites mourir prématurément.

*Critères d'une bonne réponse :*
- L'étudiant doit identifier que la réparation en orbite déplace le coût du « remplacement complet » vers la « robotique spatiale ».
- Il doit mentionner au moins deux risques techniques ou systémiques spécifiques à l'environnement orbital (rendez-vous, débris, complexité des interfaces).
- La conclusion doit refléter la philosophie du chapitre : on ne supprime pas le coût du renouvellement, on le transforme.

## Chapitre 24 — Prométhée : garder le feu sans promettre le soleil

### Exercice 1 — Le résumé sans certitude absolue

**Critères d'une bonne réponse :**
- Respect de la contrainte de longueur (environ 200 mots).
- Absence totale de vocabulaire de certitude absolue (ex: *précis, exact, garanti, parfait, zéro erreur, vérité*).
- Utilisation du vocabulaire de l'estimation, de la probabilité, de la convergence, de la limite et de la confiance.
- Restitution fidèle de la thèse : la position n'est pas une donnée première mais le résultat d'une négociation entre l'horloge, l'orbite, le milieu et le récepteur.

**Exemple de réponse modèle :**

« Le point que l’on croit lire sur une carte n’est jamais le monde lui-même : il est une convergence prudentielle entre des horloges qui s’accordent à peu près, des orbites que l’on ré-estime sans cesse, des milieux qui retardent la propagation, et un récepteur qui pèse le crédit de chaque message. La distance se déduit d’un temps de parcours, mais ce temps a déjà été négocié avec la relativité, corrigé par des modèles, traversé d’ionosphère et de troposphère, puis filtré contre les échos des murs. Ce qui demeure n’est pas une certitude posée, c’est une estime accompagnée d’une enveloppe de confiance, resserrée par la géométrie du ciel, élargie par le bruit, pondérée par l’élévation de chaque source au-dessus de l’horizon, et toujours révisable selon le crédit qu’on lui accorde. Les satellites ne dictent pas où nous sommes : ils proposent une convergence que l’usage accepte sous réserve d’intégrité. Quand l’alerte retentit, cette estime se retire d’elle-même plutôt que de continuer à guider. On ne lui demande pas d’avoir raison une fois pour toutes, mais de rester dans sa limite et d’annoncer quand elle en sort. Notre position est donc une relation, non un décret ; une négociation mesurée, non une révélation. »

### Exercice 2 — L'ancrage des ordres de grandeur

## Exercice 2 — L'ancrage des ordres de grandeur

### Objectif pédagogique

Il ne s'agit pas ici de retrouver un chiffre par cœur, mais de montrer qu'un ordre de grandeur est **robuste** lorsqu'il découle d'une constante fondamentale ou d'une propriété géophysique du système Terre–atmosphère, et non d'un choix technologique contingent. Un ordre de grandeur robuste survivra au remplacement des constellations actuelles (GPS, Galileo, GLONASS, BeiDou) par des architectures futures (LEO, signaux optiques, balises quantiques, navigation cislunaire).

Pour chaque grandeur choisie, la justification doit faire apparaître :
1. la **constante** ou la **propriété physique** dont elle dépend ;
2. la **conversion** ou l'échelle numérique associée ;
3. la **conséquence architecturale** pour tout système de navigation à venir.

---

### Proposition de corrigé — trois ancrages robustes

#### 1. Une nanoseconde vaut environ $0{,}30\ \text{m}$

La conversion est fixée par la vitesse de la lumière dans le vide $c = 299\,792\,458\ \text{m}\cdot\text{s}^{-1}$, qui est une constante fondamentale de la physique et non un paramètre d'ingénierie. Un milliardième de seconde de temps de parcours correspond donc à :
$$
d = c \times 1\ \text{ns} = 299\,792\,458 \times 10^{-9} \approx 0{,}2998\ \text{m} \approx 30\ \text{cm}.
$$
Que les futurs signaux soient radio, optiques ou quantiques, tout récepteur continuera de traduire un écart temporel en distance par cette même constante. **Conséquence** : toute architecture visant le mètre devra maîtriser le temps à la nanoseconde près, et toute architecture visant le centimètre devra descendre d'un ordre de grandeur supplémentaire (la dizaine de picosecondes).

#### 2. Le délai troposphérique au zénith est d'environ $2{,}3\ \text{m}$, et croît comme $1/\sin E$ à basse élévation

Cette valeur provient de la masse d'air située au-dessus du récepteur (pression, température, humidité), c'est-à-dire de l'atmosphère neutre elle-même, et non du dessin des satellites ou de la fréquence employée — la troposphère est un milieu **non dispersif** aux fréquences GNSS. L'ordre de grandeur zénithal reste donc voisin de $2$ à $2{,}5\ \text{m}$ quelle que soit la constellation. Lorsque le satellite s'abaisse vers l'horizon, le chemin optique s'allonge selon la fonction d'obliquité, approximativement $1/\sin E$ où $E$ est l'élévation : à $E = 10°$, le retard est déjà multiplié par environ $5{,}7$. **Conséquence** : on pourra affiner les modèles hydrostatiques et hygrométriques, mais on ne supprimera jamais l'obliquité géométrique du trajet, qui restera un facteur d'amplification incontournable à basse élévation.

#### 3. La dérive relativiste combinée est d'environ $38\ \mu\text{s}$ par jour en orbite moyenne, soit environ $11{,}4\ \text{km}$ par jour si on ne la corrigeait pas

Cette dérive résulte de la somme d'un effet de relativité restreinte (dilatation du temps due à la vitesse orbitale, qui **retarde** l'horloge) et d'un effet de relativité générale (gravité plus faible en orbite, qui **avance** l'horloge). Pour une orbite MEO typique ($r \approx 26\,600\ \text{km}$, $v \approx 3{,}9\ \text{km}\cdot\text{s}^{-1}$), l'effet net est une avance d'environ $38\ \mu\text{s}$ par jour. Convertie en distance parcourue par la lumière :
$$
d = c \times 38\ \mu\text{s} = 299\,792\,458 \times 38 \times 10^{-6} \approx 11\,392\ \text{m} \approx 11{,}4\ \text{km}.
$$
Cette valeur découle de la masse de la Terre, du rayon de l'orbite et de la vitesse orbitale — toutes propriétés gravitationnelles et inertielles, et non réglages d'horloge. **Conséquence** : même avec des satellites très différents, l'écart entre temps propre du satellite et temps de référence du système restera de l'ordre de la dizaine de microsecondes quotidiennes, donc d'une dizaine de kilomètres de distance apparente. On pourra le compenser autrement (pré-correction de fréquence, modélisation embarquée), mais on ne pourra jamais le traiter comme un détail : la courbure de l'espace-temps signe chaque tic-tac.

---

### Critères d'une bonne réponse

- **Identification correcte** de trois ordres de grandeur issus du livre (nanoseconde ↔ 30 cm ; troposphère zénithale ↔ ~2,3 m ; dérive relativiste ↔ ~38 µs/jour ≈ 11,4 km/jour).
- **Justification physique** : mention explicite de la constante ou de la propriété sous-jacente ($c$, masse d'air, gravité/vitesse orbitale).
- **Cohérence numérique** : les conversions temps ↔ distance utilisent $c$ correctement, avec des unités cohérentes (attention en particulier à $38\ \mu\text{s} \times c \approx 11{,}4\ \text{km}$, et non 11 km tout rond).
- **Argument de robustesse** : chaque paragraphe explique pourquoi la valeur survivra à un changement de constellation, de fréquence ou de segment spatial.
- **Style** : phrases courtes, vocabulaire systémique (« négociation », « architecture », « compensation »), sans promettre de vérité absolue — en cohérence avec la thèse du chapitre.

### Erreurs fréquentes à éviter

- Confondre **troposphère** (non dispersive, ~2,3 m au zénith) et **ionosphère** (dispersive, 5 à 30 m selon l'activité solaire) : l'ordre de grandeur troposphérique est robuste précisément parce qu'il ne dépend pas de la fréquence.
- Oublier que la dérive de $38\ \mu\text{s}$/jour est un **effet net** (relativité générale − relativité restreinte) et non un seul des deux termes.
- Arrondir trop grossièrement la conversion $38\ \mu\text{s} \times c$ : écrire « environ $11\ \text{km}$ » est acceptable, mais « $11\ \text{km}$ » comme valeur exacte est faux ; préférer « $\approx 11{,}4\ \text{km}$ » ou « près de $11{,}4\ \text{km}$ ».
- Invoquer une constellation précise (GPS, Galileo…) comme source de l'ordre de grandeur : c'est l'inverse, c'est l'ordre de grandeur qui dicte l'architecture de toute constellation.

