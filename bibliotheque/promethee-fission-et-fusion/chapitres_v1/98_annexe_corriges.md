# Corrigés détaillés des exercices

Chaque corrigé a été rédigé puis relu par un second correcteur ; les calculs numériques ont été recalculés. Pour les exercices expérimentaux, le corrigé décrit la démarche et les résultats attendus, sans inventer de mesures.

## Chapitre 1 — Le noyau comme réservoir de déséquilibre

### Exercice 1 — Estimer l'énergie d'un défaut de masse de l'ordre du pourcent

**Étape 1 : Calcul de la masse des nucléons séparés**

Le noyau contient $A \approx 240$ nucléons. La masse d'un nucléon libre est $m_{nucl} \approx 1,7 \times 10^{-27}$ kg. La masse totale des pièces détachées est :
$$M_{sep} = A \times m_{nucl} = 240 \times 1,7 \times 10^{-27} \text{ kg} = 4,08 \times 10^{-25} \text{ kg}$$

**Étape 2 : Calcul du défaut de masse**

Le défaut de masse $\Delta m$ représente environ 1 % de cette masse totale :
$$\Delta m = 0,01 \times M_{sep} = 0,01 \times 4,08 \times 10^{-25} \text{ kg} = 4,08 \times 10^{-27} \text{ kg}$$

**Étape 3 : Énergie de liaison totale en joules**

D'après la relation d'Einstein $E_{liaison} = \Delta m \cdot c^2$, avec $c \approx 3 \times 10^8$ m/s :
$$E_{liaison} = 4,08 \times 10^{-27} \times (3 \times 10^8)^2 = 4,08 \times 10^{-27} \times 9 \times 10^{16} = 3,67 \times 10^{-10} \text{ J}$$

**Étape 4 : Conversion en MeV**

Le chapitre indique que $1 \text{ MeV} \approx 1,6 \times 10^{-13}$ J. L'énergie de liaison totale est donc :
$$E_{MeV} = \frac{3,67 \times 10^{-10}}{1,6 \times 10^{-13}} \approx 2295 \text{ MeV}$$
*(Note : On retrouve cohéremment environ 9,5 MeV par nucléon, ce qui correspond bien à l'ordre de grandeur du sommet de la colline).*

**Étape 5 : Comparaison et commentaire**

L'énergie libérée par une fission unique est d'environ 200 MeV. C'est environ 10 fois moins que l'énergie de liaison totale estimée (2295 MeV).
**Commentaire :** La fission ne « détruit » pas la matière pour la convertir intégralement en énergie. Elle casse un gros noyau en deux fragments de taille moyenne. Ces fragments restent fortement liés (ils sont même *mieux* liés par nucléon que le noyau initial, car plus proches du sommet de la courbe). L'énergie de 200 MeV correspond uniquement à la **différence** de défaut de masse entre le noyau lourd initial et les fragments finaux. Le reste de l'énergie de liaison (plus de 2000 MeV) demeure « emprisonné » dans la cohésion des nouveaux noyaux formés.

## Chapitre 2 — E=mc^2 et la comptabilité du défaut

### Exercice 1 — Du débit de réactions à la puissance thermique

## Données et hypothèses

- Débit de fissions : $\dot{N} = 2{,}0 \times 10^{19}\ \text{fissions\,s}^{-1}$.
- Énergie libérée par fission (neutrinos **non** déduits, hypothèse simplificatrice explicitement posée) : $E_{\text{fiss}} = 200\ \mathrm{MeV}$.
- Conversion : $1\ \mathrm{MeV} = 1{,}602 \times 10^{-13}\ \mathrm{J}$.
- Taux de change masse–énergie : $c^{2} = 8{,}99 \times 10^{16}\ \mathrm{J\,kg^{-1}}$.
- Durée d'une journée : $\Delta t = 24\ \mathrm{h} = 86\,400\ \mathrm{s}$.
- Énergie massique de l'U-235 à $200\ \mathrm{MeV}$ (valeur du chapitre, neutrinos inclus) : $e_{200} = 8{,}2 \times 10^{13}\ \mathrm{J\,kg^{-1}}$.

---

## Étape 1 — Convertir l'énergie par fission en joules

$$E_{\text{fiss}} = 200 \times 1{,}602 \times 10^{-13}\ \mathrm{J} = 3{,}204 \times 10^{-11}\ \mathrm{J} \approx 3{,}20 \times 10^{-11}\ \mathrm{J}.$$

On garde trois chiffres significatifs, cohérents avec la donnée « $200\ \mathrm{MeV}$ ».

---

## Étape 2 — Puissance thermique

La puissance est un débit d'énergie :

$$P_{\text{th}} = \dot{N} \times E_{\text{fiss}} = (2{,}0 \times 10^{19})\times (3{,}20 \times 10^{-11})\ \mathrm{J\,s^{-1}} = 6{,}4 \times 10^{8}\ \mathrm{W}.$$

$$\boxed{P_{\text{th}} \approx 640\ \mathrm{MW\ thermiques}.}$$

**Vérification d'ordre de grandeur.** Le chapitre indique qu'un réacteur de $1\ \mathrm{GW_{th}}$ exige environ $3{,}3 \times 10^{19}$ fissions/s. Ici, avec $2{,}0 \times 10^{19}$ fissions/s (soit environ $60\,\%$ de ce débit), on s'attend à environ $60\,\%$ de $1\ \mathrm{GW}$, soit $600\ \mathrm{MW}$ : $640\ \mathrm{MW}$ est bien cohérent.

---

## Étape 3 — Énergie produite en vingt-quatre heures

$$E_{\text{jour}} = P_{\text{th}} \times \Delta t = 6{,}4 \times 10^{8} \times 86\,400\ \mathrm{J} = 5{,}53 \times 10^{13}\ \mathrm{J}.$$

En unités de réseau : $\displaystyle \frac{5{,}53 \times 10^{13}}{3{,}6 \times 10^{12}} \approx 15{,}4\ \mathrm{GWh_{th}}$.

---

## Étape 4 — Masse convertie en vingt-quatre heures

C'est la masse au repos qui a réellement « changé de porte », obtenue par $E = mc^{2}$ :

$$m_{\text{conv}} = \frac{E_{\text{jour}}}{c^{2}} = \frac{5{,}53 \times 10^{13}}{8{,}99 \times 10^{16}}\ \mathrm{kg} \approx 6{,}15 \times 10^{-4}\ \mathrm{kg}.$$

$$\boxed{m_{\text{conv}} \approx 0{,}61\ \mathrm{g}.}$$

---

## Étape 5 — Masse d'uranium 235 fissionnée sur la même journée

Puisque l'hypothèse est ici $200\ \mathrm{MeV}$ par fission (neutrinos non déduits), il faut utiliser l'énergie massique correspondante, $e_{200} = 8{,}2 \times 10^{13}\ \mathrm{J\,kg^{-1}}$, et **non** $7{,}8 \times 10^{13}\ \mathrm{J\,kg^{-1}}$ qui correspond à $190\ \mathrm{MeV}$ déposés.

$$m_{\text{U}} = \frac{E_{\text{jour}}}{e_{200}} = \frac{5{,}53 \times 10^{13}}{8{,}2 \times 10^{13}}\ \mathrm{kg} \approx 0{,}674\ \mathrm{kg}.$$

$$\boxed{m_{\text{U}} \approx 0{,}67\ \mathrm{kg\ d'U\text{-}235\ fissionn\acute{e}s\ en\ 24\ h}.}$$

---

## Étape 6 — Contrôle croisé (fermeture du bilan)

La fraction de masse convertie à $200\ \mathrm{MeV}$ par fission d'un noyau d'environ $219\,000\ \mathrm{MeV}/c^{2}$ vaut :

$$f = \frac{200}{219\,000} \approx 9{,}13 \times 10^{-4}.$$

On vérifie :

$$m_{\text{U}} \times f = 0{,}674\ \mathrm{kg} \times 9{,}13 \times 10^{-4} \approx 6{,}15 \times 10^{-4}\ \mathrm{kg} = 0{,}61\ \mathrm{g},$$

ce qui retombe exactement sur la masse convertie de l'étape 4. **Le bilan se ferme** : deux routes de calcul indépendantes donnent le même résultat, c'est le critère comptable du chapitre.

---

## Résultat final synthétique

| Grandeur | Valeur |
|---|---|
| Puissance thermique | $640\ \mathrm{MW_{th}}$ |
| Énergie sur 24 h | $5{,}5 \times 10^{13}\ \mathrm{J} \approx 15{,}4\ \mathrm{GWh_{th}}$ |
| Masse convertie (défaut) | $\approx 0{,}61\ \mathrm{g}$ |
| Masse d'U-235 fissionnée | $\approx 0{,}67\ \mathrm{kg}$ |

**Remarque de méthode.** On retient bien la distinction : le *kilogramme* est du côté du combustible fissionné, le *gramme* du côté de la masse convertie. Confondre les deux (piège n°6 du chapitre) introduirait une erreur d'un facteur mille.

### Exercice 2 — Ordre de grandeur de la masse convertie

## Données et hypothèses

- Besoin thermique saisonnier : $E_{\text{th}} = 10\ \mathrm{GWh}$.
- Conversion : $1\ \mathrm{GWh} = 3{,}6 \times 10^{12}\ \mathrm{J}$, donc $10\ \mathrm{GWh} = 3{,}6 \times 10^{13}\ \mathrm{J}$.
- Taux de change : $c^{2} = 8{,}99 \times 10^{16}\ \mathrm{J\,kg^{-1}}$.
- Énergie massique de l'U-235 (chaleur déposée, $190\ \mathrm{MeV}$) : $e_{190} = 7{,}8 \times 10^{13}\ \mathrm{J\,kg^{-1}}$.
- Rendement thermique de conversion chaleur → électricité : $\eta = 1/3$.

On traite successivement les deux cas demandés.

---

# Partie A — $10\ \mathrm{GWh}$ de **chaleur**

### A.1 — Masse de matière convertie

La masse convertie ne dépend que de l'énergie totale, via $E = mc^{2}$, et non du type de réaction :

$$m_{\text{conv}} = \frac{E_{\text{th}}}{c^{2}} = \frac{3{,}6 \times 10^{13}}{8{,}99 \times 10^{16}}\ \mathrm{kg} \approx 4{,}00 \times 10^{-4}\ \mathrm{kg}.$$

$$\boxed{m_{\text{conv}} \approx 0{,}40\ \mathrm{g}.}$$

### A.2 — Masse d'U-235 fissionnée

On divise l'énergie demandée par l'énergie massique du combustible (chaleur déposée, $190\ \mathrm{MeV}$) :

$$m_{\text{U}} = \frac{E_{\text{th}}}{e_{190}} = \frac{3{,}6 \times 10^{13}}{7{,}8 \times 10^{13}}\ \mathrm{kg} \approx 0{,}462\ \mathrm{kg}.$$

$$\boxed{m_{\text{U}} \approx 0{,}46\ \mathrm{kg}.}$$

### A.3 — Contrôle de cohérence

La fraction convertie en fission (chaleur déposée) vaut $f = 8{,}7 \times 10^{-4}$. On vérifie :

$$0{,}462\ \mathrm{kg} \times 8{,}7 \times 10^{-4} \approx 4{,}02 \times 10^{-4}\ \mathrm{kg} = 0{,}40\ \mathrm{g}.$$

Le bilan se ferme.

---

# Partie B — $10\ \mathrm{GWh}$ d'**électricité**

### B.1 — Chaleur qu'il faut produire en amont de la turbine

Le rendement thermique lie chaleur fournie $Q$ et travail électrique $W$ par $W = \eta\,Q$, donc :

$$Q = \frac{W}{\eta} = \frac{10\ \mathrm{GWh}}{1/3} = 30\ \mathrm{GWh}.$$

En joules : $30 \times 3{,}6 \times 10^{12} = 1{,}08 \times 10^{14}\ \mathrm{J}$.

> **Point pédagogique clé.** C'est ici que se joue la différence entre « énergie électrique » et « énergie thermique ». La multiplication par trois n'est pas un artifice : elle traduit la contrainte thermodynamique (plafond de Carnot + pertes de la turbine) rappelée dans le chapitre : « environ deux tiers de la chaleur restent sous forme de chaleur ».

### B.2 — Masse convertie

$$m_{\text{conv}} = \frac{Q}{c^{2}} = \frac{1{,}08 \times 10^{14}}{8{,}99 \times 10^{16}}\ \mathrm{kg} \approx 1{,}20 \times 10^{-3}\ \mathrm{kg}.$$

$$\boxed{m_{\text{conv}} \approx 1{,}2\ \mathrm{g}.}$$

### B.3 — Masse d'U-235 fissionnée

$$m_{\text{U}} = \frac{Q}{e_{190}} = \frac{1{,}08 \times 10^{14}}{7{,}8 \times 10^{13}}\ \mathrm{kg} \approx 1{,}38\ \mathrm{kg}.$$

$$\boxed{m_{\text{U}} \approx 1{,}4\ \mathrm{kg}.}$$

### B.4 — Contrôle

$$1{,}38\ \mathrm{kg} \times 8{,}7 \times 10^{-4} \approx 1{,}20 \times 10^{-3}\ \mathrm{kg} = 1{,}2\ \mathrm{g}. \quad \checkmark$$

---

## Résultat final synthétique

| Cas | Chaleur à produire | Masse convertie | U-235 fissionné |
|---|---|---|---|
| $10\ \mathrm{GWh_{th}}$ | $10\ \mathrm{GWh}$ | $0{,}40\ \mathrm{g}$ | $0{,}46\ \mathrm{kg}$ |
| $10\ \mathrm{GWh_{e}}$ ($\eta = 1/3$) | $30\ \mathrm{GWh}$ | $1{,}2\ \mathrm{g}$ | $1{,}4\ \mathrm{kg}$ |

**Leçon de l'exercice.** Passer d'un besoin thermique à un besoin électrique multiplie les quantités de combustible et de défaut de masse par $1/\eta \approx 3$. Ce facteur trois est **le rendement**, pas une fantaisie d'arrondi : c'est la traduction chiffrée du piège n°2 du chapitre (« passer du mégawattheure thermique au mégawattheure électrique sans multiplier par le rendement »).

### Exercice 3 — Le mot « énergie » et ses déguisements.

**Corrigé détaillé.**

Le texte proposé contient plusieurs glissements sémantiques autour du mot « énergie » et des confusions entre les grandeurs (masse, énergie, puissance). Voici l'analyse des quatre erreurs principales, en cohérence avec les « pièges » identifiés dans le chapitre :

1. **« L'énergie du noyau est colossale : un kilogramme représenterait vingt-cinq gigawattheures. »** 
   Ici, le texte confond la masse de combustible et la masse convertie, et se trompe d'ordre de grandeur pour cette dernière. D'après le chapitre, **un gramme** de masse intégralement convertie ($E=mc^2$) équivaut à $25 \mathrm{GWh}$. Par conséquent, **un kilogramme** de masse convertie équivaut à $25 \mathrm{TWh}$ (térawattheures), et non $25 \mathrm{GWh}$ (erreur d'un facteur $1000$). Si l'auteur pensait à un kilogramme de *combustible* (uranium 235), celui-ci libère environ $22 \mathrm{GWh}$ de chaleur déposée : le chiffre de $25 \mathrm{GWh}$ est alors à peu près correct pour le combustible (facteur $\approx 1,1$), mais la formulation reste ambiguë et reproduit une erreur d'unité sur la masse convertie (Piège n°1).

2. **« Notre réacteur fournit une énergie d'un gigawatt en régime stable »** 
   Le gigawatt ($\mathrm{GW}$) est une **puissance** (un débit d'énergie), et non une énergie. L'énergie produite pendant une heure à ce régime serait d'un gigawattheure ($\mathrm{GWh}$). Confondre le débit et le solde est une erreur classique de comptabilité (Piège n°3).

3. **« et cette énergie électrique alimente le réseau »** 
   Le texte passe silencieusement de la puissance thermique à la puissance électrique. La chaleur déposée dans le cœur ne devient pas intégralement de l'électricité : elle doit subir une conversion thermodynamique dont le rendement est d'environ un tiers (le reste étant rejeté à la source froide). Annoncer l'électricité sans mentionner ce rendement est un saut conceptuel injustifié (Piège n°2 et rappel du chapitre 4 sur le plafond de Carnot).

4. **« une partie de l'énergie s'échappe avec les neutrinos, et que l'énergie restante doit encore passer par la turbine. »** 
   Le premier mot « énergie » désigne l'énergie totale *libérée* par la réaction nucléaire (environ $200 \mathrm{MeV}$ par fission), dont les $\approx 10 \mathrm{MeV}$ des antineutrinos s'échappent sans chauffer le cœur. Le second mot « énergie » désigne la **chaleur déposée** (environ $190 \mathrm{MeV}$), qui est une énergie thermique. Cette chaleur devra en effet passer par la turbine pour être transformée en travail mécanique, puis en électricité, avec les pertes associées (Piège n°4 et n°5).

**Exemple de reformulation rigoureuse :**
> « L'équivalence masse-énergie est colossale : un gramme de masse convertie représente vingt-cinq gigawattheures (soit vingt-cinq térawattheures pour un kilogramme). Notre réacteur fissionne environ un kilogramme d'uranium 235 par jour pour délivrer une *puissance thermique* d'un gigawatt. Après déduction de l'énergie emportée par les antineutrinos, la chaleur déposée est convertie en électricité avec un rendement d'environ un tiers, pour finalement alimenter le réseau. »

**Critères d'une bonne réponse :**
- Identifier explicitement la confusion entre masse convertie ($1 \mathrm{g} \to 25 \mathrm{GWh}$) et masse de combustible ($1 \mathrm{kg} \to \approx 22 \mathrm{GWh}$).
- Corriger l'erreur d'unité sur la masse convertie ($1 \mathrm{kg} \to 25 \mathrm{TWh}$, et non $\mathrm{GWh}$).
- Distinguer puissance ($\mathrm{GW}$) et énergie ($\mathrm{GWh}$).
- Mentionner le rendement thermodynamique (environ $1/3$) lors du passage du thermique à l'électrique.
- Distinguer l'énergie nucléaire libérée ($200 \mathrm{MeV}$), la chaleur déposée ($190 \mathrm{MeV}$) et le travail électrique.

## Chapitre 3 — Les neutrons : monnaie du réacteur

### Exercice 1 — Classer dix événements

**Corrigé détaillé :**

La règle de comptabilité fixée par le chapitre est de considérer la frontière d'une génération : tout ce qui crée un neutron est un gain, tout ce qui le détruit ou le laisse s'échapper est une perte, et tout ce qui le modifie sans changer le compte est un effet neutre.

1. **Gain.** La fission thermique de l'U235 crée de nouveaux neutrons (en moyenne $\nu \approx 2,4$), ce qui augmente le bilan.
2. **Perte.** Bien que ce soit un investissement fertile à long terme (création de Pu239), la capture par l'U238 retire un neutron à la génération en cours sans provoquer de fission.
3. **Effet neutre.** La diffusion élastique modifie l'énergie et la direction du neutron, mais il survit ; le nombre total de neutrons reste inchangé.
4. **Perte.** La fuite hors du cœur et du réflecteur est une perte pure pour la réaction en chaîne.
5. **Effet neutre.** Le neutron est renvoyé vers le combustible et survit (il évite la fuite), mais aucun nouveau neutron n'est créé lors de ce renvoi.
6. **Perte.** Le xénon 135 est un poison neutronique ; sa capture est une perte sèche et immédiate pour la génération.
7. **Gain.** La fission rapide de l'U238 (liée au facteur $\varepsilon$) produit de nouveaux neutrons qui s'ajoutent au bilan.
8. **Effet neutre.** Comme pour toute diffusion, le neutron survit avec moins d'énergie ; c'est un changement de coordonnées, pas une disparition.
9. **Gain.** L'émission d'un neutron retardé ajoute un neutron à la population, participant au surplus de la fission (fraction $\beta$).
10. **Perte.** Les barres de contrôle sont des absorbeurs intentionnels destinés à retirer des neutrons du bilan pour le piloter.

### Exercice 2 — Un bilan simplifié à quatre termes

**Exercice 2 — Un bilan simplifié à quatre termes**

**1. Calcul de $k$ et état du cœur**
La formule du facteur de multiplication dans ce modèle simplifié est :
$$k = \eta \cdot f \cdot p \cdot P$$
En remplaçant par les valeurs numériques fournies :
$$k = 2{,}07 \times 0{,}65 \times 0{,}78 \times 0{,}93$$
Calculons étape par étape pour éviter toute erreur d'arrondi :
- $2{,}07 \times 0{,}65 = 1{,}3455$
- $1{,}3455 \times 0{,}78 = 1{,}04949$
- $1{,}04949 \times 0{,}93 = 0{,}9760257$
On arrondit généralement à trois décimales, soit $k \approx 0{,}976$.
**Conclusion :** Puisque $k < 1$, la population de neutrons diminue d'une génération à l'autre. Le cœur est donc **sous-critique**.

**2. Augmentation de $f$ pour atteindre la criticalité**
On cherche la valeur cible $f_{\text{cible}}$ pour que $k = 1$, les autres paramètres restant inchangés. L'équation devient :
$$1 = \eta \cdot f_{\text{cible}} \cdot p \cdot P \implies f_{\text{cible}} = \frac{1}{\eta \cdot p \cdot P}$$
Calculons d'abord le produit des trois autres termes :
$$\eta \cdot p \cdot P = 2{,}07 \times 0{,}78 \times 0{,}93 = 1{,}501578$$
On en déduit $f_{\text{cible}}$ :
$$f_{\text{cible}} = \frac{1}{1{,}501578} \approx 0{,}6660$$
L'augmentation absolue requise (exprimée en points de pourcentage, $f$ étant une fraction sans dimension) est :
$$\Delta f = f_{\text{cible}} - f = 0{,}6660 - 0{,}65 = 0{,}0160$$
Il faut donc augmenter $f$ de **0,0160** (soit 1,60 points de pourcentage). En valeur relative, cela représente une hausse d'environ $\frac{0{,}0160}{0{,}65} \approx 2{,}5\,\%$.

**3. Signification physique d'un changement de $P$**
Le paramètre $P$ regroupe les probabilités de non-fuite rapide et thermique ($P = P_{\mathrm{FNL}} \times P_{\mathrm{TNL}}$). Passer de $0{,}93$ à $0{,}96$ signifie que l'on réduit la proportion de neutrons qui s'échappent du cœur.
**Paramètres physiques modifiés :** Pour améliorer cette probabilité de non-fuite sans changer la composition isotopique du milieu, on peut agir sur :
- **La géométrie du cœur** : en augmentant son volume par rapport à sa surface (par exemple en l'agrandissant ou en optimisant sa forme pour la rapprocher d'une sphère), on diminue le rapport surface/volume, ce qui réduit statistiquement les chances pour un neutron d'atteindre une paroi.
- **L'ajout ou l'amélioration d'un réflecteur** : une couche de matériau peu absorbant autour du cœur renvoie une partie des neutrons fuyards vers le combustible, augmentant ainsi la probabilité globale qu'ils participent à la génération suivante.

### Exercice 3 — Bon modérateur, mauvais absorbeur

**Exercice 3 — Bon modérateur, mauvais absorbeur**

**Critères d'une bonne réponse :**
Une réponse complète doit mobiliser les grandeurs $\xi$ (incrément logarithmique moyen d'énergie), $\Sigma_s$ (section efficace macroscopique de diffusion) et $\Sigma_a$ (section efficace macroscopique d'absorption). Elle doit introduire la figure de mérite du modérateur, le **rapport de modération** $\frac{\xi \Sigma_s}{\Sigma_a}$, et expliquer le compromis entre le nombre de chocs nécessaires et la probabilité de survie du neutron.

**Exemple de réponse modèle :**

Le rôle d'un modérateur est de ralentir les neutrons rapides jusqu'au domaine thermique sans les absorber. Cette double exigence se résume par le **rapport de modération**, défini comme $\frac{\xi \Sigma_s}{\Sigma_a}$. Un bon modérateur doit avoir un rapport élevé, ce qui signifie qu'il offre beaucoup de ralentissement ($\xi$ et $\Sigma_s$ grands) pour très peu d'absorption ($\Sigma_a$ faible).

1. **Le cas du graphite :** Le graphite possède un $\xi$ très faible ($\approx 0{,}16$). Il cède donc peu d'énergie par collision, ce qui oblige le neutron à subir un très grand nombre de chocs (une longue marche aléatoire) pour se thermaliser. Cependant, son $\Sigma_a$ est extrêmement faible. Les neutrons survivent donc à ce long parcours sans être capturés, ce qui en fait un excellent modérateur.

2. **Le cas de l'eau lourde ($D_2O$) :** Contrairement à une idée reçue, le deutérium ne possède pas un $\xi$ « faible » au sens du graphite ; son $\xi$ est tout à fait respectable ($\approx 0{,}7$), permettant une perte d'énergie moyenne significative à chaque choc. L'excellence de l'eau lourde réside dans son $\Sigma_a$ extraordinairement faible, bien inférieur à celui de l'eau légère. Son rapport de modération est ainsi exceptionnel, permettant de thermaliser les neutrons très efficacement et presque sans aucune perte par capture.

3. **Le cas de l'eau légère ($H_2O$) et la nécessité de l'enrichissement :** L'hydrogène léger est le champion du ralentissement par choc, avec $\xi \approx 1$. Il faut donc très peu de collisions pour thermaliser un neutron. En revanche, l'eau légère possède un $\Sigma_a$ nettement plus élevé que l'eau lourde ou le graphite. Par conséquent, le modérateur lui-même absorbe (capture) une part non négligeable des neutrons au cours de leur ralentissement.
Dans la comptabilité du réacteur, cette absorption parasite fait chuter le **facteur d'utilisation thermique $f$** (la fraction des absorptions thermiques ayant lieu dans le combustible). Pour compenser cette perte et maintenir le facteur de multiplication $k \ge 1$, il faut augmenter la probabilité de fission dans le combustible. C'est pourquoi un réacteur à eau légère exige un **combustible enrichi** en isotope fissile (uranium 235), tandis que l'eau lourde ou le graphite permettent d'utiliser de l'uranium naturel.

## Chapitre 4 — De la chaleur au travail : le plafond de Carnot

### Exercice 1 — Rendement maximal théorique

**Données de l'énoncé :**
- Température de source chaude : $T_h = 590\,\text{K}$ (soit environ 317 °C).
- Température de puits froid : $T_c = 300\,\text{K}$ (soit environ 27 °C).
- Puissance thermique du réacteur : $P_{\text{th}} = 3\,000\,\text{MW}$.

Les deux températures sont déjà exprimées en kelvins, condition indispensable rappelée au chapitre pour appliquer la formule de Carnot.

---

### (a) Rendement de Carnot

La formule du plafond de Carnot, établie au chapitre, est :

$$\eta_{\text{Carnot}} = 1 - \frac{T_c}{T_h}$$

Application numérique :

$$\eta_{\text{Carnot}} = 1 - \frac{300}{590} = 1 - \frac{30}{59} = \frac{29}{59}$$

$$\boxed{\eta_{\text{Carnot}} = \frac{29}{59} \approx 0{,}4915 \quad \text{soit environ } 49{,}2\,\%}$$

**Vérification d'ordre de grandeur :** on s'attend à un rendement inférieur à 50 % pour un réacteur à eau sous pression classique, car l'écart de température entre source chaude et puits froid reste modéré (290 K). Le résultat est cohérent.

---

### (b) Puissance électrique maximale autorisée par la thermodynamique

Dans le cas idéal d'un cycle parfaitement réversible (aucune irréversibilité), la puissance électrique maximale s'obtient en multipliant la puissance thermique par le rendement de Carnot :

$$P_{\text{élec,max}} = \eta_{\text{Carnot}} \times P_{\text{th}} = \frac{29}{59} \times 3\,000$$

$$P_{\text{élec,max}} = \frac{87\,000}{59} \approx 1\,474{,}6\,\text{MW}$$

$$\boxed{P_{\text{élec,max}} \approx 1\,475\,\text{MW}}$$

**Interprétation :** même dans le meilleur des mondes théoriques, plus de la moitié de la chaleur produite (ici environ 1 525 MW) devrait être rejetée au puits froid. C'est la « rançon du second principe » évoquée au chapitre : aucune ingénierie, aussi avancée soit-elle, ne peut contourner cette contrainte.

---

### (c) Puissance électrique nette du cycle réel

L'énoncé indique que le cycle réel atteint 72 % du rendement de Carnot. Ce facteur de 72 % est cohérent avec la fourchette empirique de 60 à 80 % du rendement de Carnot mentionnée au chapitre pour des cycles thermiques classiques bien conçus.

Le rendement réel du cycle vaut donc :

$$\eta_{\text{réel}} = 0{,}72 \times \eta_{\text{Carnot}} = 0{,}72 \times \frac{29}{59} \approx 0{,}3539$$

$$\boxed{\eta_{\text{réel}} \approx 35{,}4\,\%}$$

La puissance électrique nette est alors :

$$P_{\text{élec,nette}} = \eta_{\text{réel}} \times P_{\text{th}} = 0{,}3539 \times 3\,000 \approx 1\,062\,\text{MW}$$

$$\boxed{P_{\text{élec,nette}} \approx 1\,062\,\text{MW}}$$

**Vérification par une autre voie :** $P_{\text{élec,nette}} = 0{,}72 \times P_{\text{élec,max}} = 0{,}72 \times 1\,474{,}6 \approx 1\,062\,\text{MW}$. On retrouve bien la même valeur.

**Interprétation :** environ un tiers de la chaleur produite devient électricité ; les deux autres tiers sont rejetés au condenseur et aux tours de refroidissement. Cette perte n'est ni un défaut de conception ni un gaspillage évitable : elle est imposée par le second principe de la thermodynamique, puis amplifiée par les irréversibilités du cycle réel (échangeurs, pompes, turbine, condenseur).

### Exercice 3 — Réécrire une phrase promotionnelle

Il s'agit d'un exercice de rédaction et d'analyse critique. Le corrigé propose une **réponse modèle** et des **critères** pour juger de la qualité d'une réponse.

---

### (a) Affirmations physiquement inexactes ou trompeuses

La phrase originale :

> *« Grâce à notre technologie de pointe, notre réacteur convertit près de la moitié de la chaleur produite en électricité, repoussant les limites de la thermodynamique. »*

On peut relever au moins trois problèmes :

1. **« Convertit près de la moitié de la chaleur produite en électricité »** — Cette affirmation est trompeuse pour la quasi-totalité des réacteurs en service. Le chapitre indique qu'un réacteur à eau sous pression a un rendement réel de l'ordre de 32 à 36 %, soit *environ le tiers*, et non *près de la moitié*. Un rendement proche de 50 % n'est envisageable que pour des filières à très haute température (hélium, sels fondus) qui ne sont pas déployées massivement à l'échelle industrielle. Annoncer « près de la moitié » sans préciser la filière et la température de source induit le lecteur en erreur.

2. **« Repoussant les limites de la thermodynamique »** — C'est **faux** au sens strict. Le plafond de Carnot ($\eta \leq 1 - T_c/T_h$) est une borne supérieure *absolue* : aucune ingénierie, aucun fluide, aucune technologie ne peut la dépasser pour des températures de source et de puits données. Le chapitre l'énonce explicitement : « aucun agencement de turbines, aucun fluide miracle, aucune ingénierie future ne permettra de dépasser cette limite ». On peut *s'approcher* de la limite, mais on ne la *repousse* pas.

3. **« Technologie de pointe »** (sous-entendu : cause du rendement) — La formulation suggère que le rendement dépend principalement du savoir-faire technologique, alors qu'il est d'abord dicté par la *température de source*, elle-même contrainte par la métallurgie, la chimie du caloporteur et la sûreté (cf. section « Pourquoi les filières nucléaires ne sont pas toutes à la même température »). Un réacteur à eau sous pression standard, aussi bien conçu soit-il, ne peut pas atteindre 50 % de rendement sans changer fondamentalement de température de fonctionnement.

**Critères d'une bonne réponse à (a) :** identifier au moins deux des trois problèmes ci-dessus, en les reliant explicitement à des éléments du chapitre (plafond de Carnot, ordres de grandeur de rendement, contraintes matériaux). Une réponse qui se contenterait de dire « c'est exagéré » sans justification physique est insuffisante.

---

### (b) Réécriture thermodynamiquement prudente

**Exemple de réponse modèle :**

> *« Notre réacteur atteint un rendement de conversion de l'ordre du tiers de la chaleur produite, ce qui correspond aux performances des installations les plus efficaces de sa catégorie, dans le respect du plafond de Carnot imposé par ses températures de fonctionnement et malgré les irréversibilités inhérentes à tout cycle réel. »*

**Variantes acceptables :**

- *« Le rendement électrique de notre réacteur, d'environ un tiers, est proche de la meilleure performance permise par les températures de sa source chaude et de son puits froid, compte tenu des irréversibilités inévitables des échangeurs, de la turbine et du condenseur. »*
- *« Notre installation convertit environ le tiers de sa chaleur en électricité — une valeur conforme aux ordres de grandeur établis pour un cycle à eau sous pression, bornée par le plafond de Carnot et réduite par les irréversibilités du cycle réel. »*

**Critères d'une bonne réécriture :**
- Le chiffre avancé est cohérent avec les ordres de grandeur du chapitre (un tiers, ou une fourchette 32–36 %, ou 40–45 % seulement si la filière HTGR est explicitement invoquée).
- La formulation mentionne explicitement le *plafond* (et non son dépassement) et/ou les *irréversibilités*.
- Aucune promesse de dépasser les lois physiques.
- Le ton reste informatif et non promotionnel.

---

### (c) Pourquoi « repousser les limites de la thermodynamique » est problématique

**Exemple de phrase modèle :**

> *« La formulation "repousser les limites de la thermodynamique" est problématique parce que le plafond de Carnot est une borne absolue découlant du second principe : aucune technologie, si avancée soit-elle, ne peut convertir en travail plus d'exergie que la fraction $1 - T_c/T_h$ de la chaleur prélevée, et prétendre le contraire revient à promettre ce que la physique interdit. »*

**Critères d'une bonne réponse :** la phrase doit faire apparaître au moins deux des idées suivantes : (i) le plafond de Carnot est une *loi* (second principe), non une limitation technologique contingente ; (ii) on peut *s'en approcher* mais pas le *dépasser* ; (iii) même métaphorique, la formulation entretient une confusion nuisible entre progrès d'ingénierie et violation d'une loi physique.

### Exercice 4 — Réécrire une affirmation sur la criticité

Il s'agit d'un exercice de rédaction et d'analyse critique, articulé avec les notions du chapitre 5 (multiplicateur $k_{\text{eff}}$, réactivité $\rho$, neutrons prompts et retardés). Le corrigé propose une **réponse modèle** et les **critères** d'une bonne réponse.

---

### (a) Les trois erreurs ou imprécisions

La phrase :

> *« Puisque le réacteur est critique, il est en équilibre ; il ne peut donc ni monter en puissance ni s'arrêter, et surtout il ne peut pas y avoir d'accident de réactivité. »*

**Erreur 1 — « il est en équilibre » (au sens d'équilibre statique)**

Le chapitre 5 précise explicitement : « Il ne faut pas imaginer un équilibre statique : c'est un équilibre activement maintenu, une marche en équilibre instable ». Un réacteur critique ($k_{\text{eff}} = 1$) est le siège d'une réaction en chaîne qui se renouvelle à chaque génération ; sa puissance est constante *parce que* des mécanismes de contrôle (barres, bore, contre-réactions) compensent en permanence l'évolution du combustible et des poisons. Le mot « équilibre », pris seul, suggère une stabilité passive qui est physiquement fausse.

**Erreur 2 — « il ne peut donc ni monter en puissance ni s'arrêter »**

C'est faux. Un réacteur critique peut être amené en régime surcritique ($k_{\text{eff}} > 1$) pour monter en puissance, ou en régime sous-critique ($k_{\text{eff}} < 1$) pour s'arrêter, par simple action sur les absorbants de contrôle. La criticité est un *état choisi et ajusté*, non une propriété figée du cœur. Le chapitre rappelle que le régime surcritique est « normal pendant le démarrage ou le rechargement, à condition d'être faible et maîtrisé ».

**Erreur 3 — « il ne peut pas y avoir d'accident de réactivité »**

C'est la plus grave des trois. Le chapitre mentionne explicitement que « l'histoire de l'énergie nucléaire comporte des excursions de puissance, des transitoires rapides, des accidents où le cœur a été endommagé ». Une insertion intempestive de réactivité (éjection de barre de contrôle, refroidissement brutal du modérateur, variation de concentration en bore, etc.) peut faire basculer un cœur critique en surcritique, éventuellement prompte critique si $\rho$ dépasse $\beta_{\text{eff}}$. Nier cette possibilité revient à confondre le régime nominal et l'ensemble des régimes accessibles.

**Critères d'une bonne réponse :** identifier trois erreurs distinctes, chacune rattachée à une notion précise du chapitre (équilibre instable, trois régimes $k<1$, $k=1$, $k>1$, et existence d'accidents de réactivité). Une réponse qui ne relève qu'une ou deux erreurs, ou qui les énonce sans référence à la physique neutronique, est incomplète.

---

### (b) Réécriture prudente

**Exemple de réponse modèle :**

> *« Un réacteur nucléaire en fonctionnement normal est maintenu à l'état critique ($k_{\text{eff}} \approx 1$), c'est-à-dire dans un équilibre dynamique activement contrôlé par les absorbants et les contre-réactions. Il peut être volontairement rendu sous-critique ($k_{\text{eff}} < 1$) pour réduire sa puissance ou l'arrêter, ou légèrement surcritique ($k_{\text{eff}} > 1$) pour monter en puissance, tant que la réactivité insérée reste inférieure à la fraction de neutrons retardés $\beta_{\text{eff}}$. Des accidents de réactivité restent possibles si une insertion positive non maîtrisée survient ; toute la sûreté du réacteur consiste à les rendre extrêmement improbables et à en limiter les conséquences. »*

**Critères d'une bonne réécriture :**
- Distinguer explicitement les trois régimes (sous-critique, critique, surcritique).
- Mentionner le caractère *activement contrôlé* du régime critique.
- Faire apparaître la notion de réactivité et, idéalement, la frontière $\beta_{\text{eff}}$ des neutrons retardés.
- Reconnaître que les accidents de réactivité sont possibles sans les présenter comme inévitables.
- Éviter toute formulation qui laisserait croire que la criticité équivaut à un danger ou, à l'inverse, à une immunité.

---

### (c) Pourquoi un système « en équilibre » peut subir une excursion

**Exemple de phrase modèle :**

> *« L'équilibre d'un réacteur critique est un équilibre instable activement maintenu : une insertion positive et rapide de réactivité — par exemple l'éjection d'une barre de contrôle ou un refroidissement brutal du modérateur — peut faire basculer le cœur en surcriticalité, voire en prompte criticité si $\rho$ dépasse $\beta_{\text{eff}}$, et la puissance croît alors sur une échelle de temps très courte. »*

**Critères d'une bonne réponse :** la phrase doit contenir au moins (i) l'idée d'*équilibre instable* ou *activement maintenu*, (ii) la mention d'une *cause* plausible d'insertion de réactivité, et (iii) la référence au seuil $\beta_{\text{eff}}$ au-delà duquel la cinétique devient très rapide. Une réponse purement qualitative, sans ancrage dans les grandeurs du chapitre ($k_{\text{eff}}$, $\rho$, $\beta_{\text{eff}}$), perd en rigueur.

## Chapitre 5 — La réaction en chaîne : critique, pas explosive

### Exercice 1 — Simuler cinq générations sur papier

**a) Calcul du nombre de neutrons par génération**

On utilise la relation de récurrence $N_{n+1} = k_{\text{eff}} \times N_n$ avec $N_0 = 1\,000$ et $k_{\text{eff}} = 1{,}004$.

- $N_1 = 1\,000 \times 1{,}004 = 1\,004$
- $N_2 = 1\,004 \times 1{,}004 = 1\,008{,}016$
- $N_3 = 1\,008{,}016 \times 1{,}004 \approx 1\,012{,}048$
- $N_4 = 1\,012{,}048 \times 1{,}004 \approx 1\,016{,}096$
- $N_5 = 1\,016{,}096 \times 1{,}004 \approx 1\,020{,}161$

**b) Rapport et perceptibilité**

Le rapport vaut : $$\frac{N_5}{N_0} = \frac{1\,020{,}161}{1\,000} \approx 1{,}020$$
La population a crû d'environ 2 % en cinq générations.

D'après le chapitre, une génération de neutrons prompts dure environ $10^{-4}$ s. Cinq générations durent donc $5 \times 10^{-4}$ s, soit 0,5 milliseconde. À l'échelle humaine, cette croissance de 2 % en une demi-milliseconde est strictement imperceptible. C'est précisément pour cela que la montée en puissance d'un réacteur ne peut pas être pilotée sur les seuls neutrons prompts.

**c) Calcul avec $k_{\text{eff}} = 1{,}05$ et comparaison**

- $N_1 = 1\,000 \times 1{,}05 = 1\,050$
- $N_2 = 1\,050 \times 1{,}05 = 1\,102{,}5$
- $N_3 = 1\,102{,}5 \times 1{,}05 \approx 1\,157{,}625$
- $N_4 = 1\,157{,}625 \times 1{,}05 \approx 1\,215{,}506$
- $N_5 = 1\,215{,}506 \times 1{,}05 \approx 1\,276{,}282$

Le rapport vaut : $$\frac{N_5}{N_0} = \frac{1\,276{,}282}{1\,000} \approx 1{,}276$$
Soit une croissance de près de 28 % en cinq générations.

**Commentaire :** Bien que $k_{\text{eff}}$ n'ait augmenté que d'un facteur 1,046 (de 1,004 à 1,05), la croissance sur 5 générations passe de 2 % à 28 %. Cela illustre la nature exponentielle de la cinétique neutronique : en régime prompte, une toute petite variation de la réactivité se traduit par des écarts gigantesques en quelques millisecondes. C'est ce qui rend le régime de criticité prompte structurellement incontrôlable et qu'il faut absolument éviter dans un réacteur de puissance.

### Exercice 2 — Une phrase sur les neutrons retardés

**Exemple de réponse modèle :**

« Ils allongent la génération neutronique de $10^{-4}$ à $0{,}1$ seconde, offrant aux systèmes de contrôle et aux opérateurs le temps d'agir. » (21 mots)

**Critères d'une bonne réponse :**
1. **Concision :** Respecter strictement la limite des 25 mots.
2. **Ordre de grandeur temporel :** Mentionner explicitement le passage de l'échelle de la microseconde ($10^{-4}$ s, temps des neutrons prompts) à la dixième de seconde ($0{,}1$ s, temps moyen avec les retardés).
3. **Lien avec la conduite :** Expliquer que ce délai est ce qui rend l'observation, la décision et l'action humaine (ou automatique) possibles. Sans eux, la cinétique serait trop rapide pour tout système de régulation.

### Exercice 3 — Mini-table des trois états

Voici le tableau complété, suivi des justifications pédagogiques pour chaque ligne.

| État | Condition sur $k_{\text{eff}}$ | Condition sur $\rho$ | Évolution de la population neutronique | Exemple de situation |
|---|---|---|---|---|
| Sous-critique | $k_{\text{eff}} < 1$ | $\rho < 0$ | Décroît exponentiellement ; le flux résiduel n'est entretenu que par une source externe. | Réacteur à l'arrêt, barres de commande insérées, phase de refroidissement. |
| Critique | $k_{\text{eff}} = 1$ | $\rho = 0$ | Reste strictement constante d'une génération à l'autre. | Fonctionnement nominal sur un palier de puissance stable (ex: 100 %). |
| Supercritique (retardé) | $1 < k_{\text{eff}} < \frac{1}{1-\beta}$ | $0 < \rho < \beta$ | Croît de façon exponentielle, mais lentement (période de l'ordre de la seconde à la minute). | Montée en puissance entre deux paliers lors du démarrage du réacteur. |

**Justifications pédagogiques :**

- **Sous-critique :** La réactivité $\rho = (k_{\text{eff}}-1)/k_{\text{eff}}$ est négative. Chaque génération produit moins de neutrons que la précédente. Le réacteur ne peut pas s'entretenir seul et la réaction en chaîne s'éteint (hors apport d'une source externe).
- **Critique :** C'est l'état d'équilibre dynamique recherché pour produire de l'énergie de façon stable. $\rho = 0$ signifie que les pertes (absorption, fuites) compensent exactement les créations. C'est un équilibre fragile qui nécessite des micro-corrections permanentes.
- **Supercritique retardé :** La condition $k_{\text{eff}} < \frac{1}{1-\beta}$ (soit $\rho < \beta$) est fondamentale. Elle garantit que la réaction en chaîne ne peut s'entretenir *sans* l'apport des neutrons retardés. C'est ce qui impose la « cinétique lente » et rend le réacteur pilotable. Pour l'U-235, $\beta \approx 0{,}0065$, la marge avant la criticité prompte est donc très fine (moins de 1 % de $k_{\text{eff}}$).

## Chapitre 7 — Familles de réacteurs : une taxonomie des compromis

### Exercice 1 — Grille à quatre colonnes — Cascade, Fournaise, Miroir

## Méthode

Chaque famille est caractérisée par cinq entrées (spectre + modérateur, caloporteur + pression, circuits, géométrie/combustible, compromis). On remplit les cases manquantes en appliquant les cohérences internes du chapitre : un caloporteur donné impose une plage de pression et un spectre compatible ; un nombre de circuits donné révèle la topologie des barrières.

## Tableau complété

| Famille | Spectre et modérateur | Caloporteur et pression | Cycle, barrières et compromis assumé |
|---|---|---|---|
| **Cascade** | Spectre **thermique**, modérateur **eau légère** | **Eau liquide** primaire, ~$15\ \text{MPa}$ | Trois circuits (primaire / secondaire vapeur / tertiaire de refroidissement) ; compromis : **la haute pression acceptée pour conserver l'eau liquide et modératrice** |
| **Fournaise** | Spectre **thermique à épithermique** (peu modéré), modérateur **graphite** | **Hélium**, pression de l'ordre de **$3$ à $7\ \text{MPa}$** | Cycle de **Brayton direct** (turbine à gaz sur le primaire) ; compromis : **la qualité thermique obtenue au prix du débit de gaz et de la difficulté des échangeurs compacts** |
| **Miroir** | Spectre **thermique**, modérateur **eau lourde** | **Eau légère** (ou $\text{D}_2\text{O}$) dans les tubes de force, **basse à moyenne pression** (~$10\ \text{MPa}$), modérateur froid séparé | Circuit de caloporteur **distinct** du modérateur, chargement en marche possible ; compromis : **la liberté neutronique (uranium naturel) gagnée au prix du nombre de tubes, des joints et de la gestion du deutérium** |

## Phrases de compromis (reformulation finale)

- **Cascade** : la filière achète une modération efficace et un rendement industriel éprouvé en consentant une cuve épaisse sous $15{,}5\ \text{MPa}$ et une eau qui participe au bilan neutronique — toute variation de densité du caloporteur déplace la réactivité.
- **Fournaise** : la filière obtient une température de sortie élevée (utile pour la chaleur industrielle ou un haut rendement électrique) en acceptant un caloporteur de faible densité, qu'il faut faire circuler à grand débit avec des compresseurs consommateurs d'une part de la puissance.
- **Miroir** : la filière s'autorise l'uranium naturel et le rechargement en marche grâce à la transparence neutronique du deutérium, en contrepartie d'une multiplication des tubes de force, des joints et des opérations de manutention, ainsi que d'un coût et d'une logistique du deutérium.

## Points de vigilance

- **Fournaise** : on aurait pu hésiter entre spectre thermique et rapide. Le graphite modère, mais modérément si le rapport modérateur/combustible est faible ; l'hélium, lui, ne modère quasiment pas. Le spectre est donc **thermique à épithermique**, pas rapide.
- **Cascade** : la pression de $15\ \text{MPa}$ est une signature quasi univoque du réacteur à eau pressurisée. Trois circuits impliquent un générateur de vapeur et un circuit tertiaire avec tour ou échangeur final.
- **Miroir** : la dissociation entre caloporteur (dans les tubes) et modérateur (cuve froide à basse pression) est la signature des réacteurs à tubes de force à eau lourde.

### Exercice 2 — De la température à la contrainte de matériau — chaînes causales

## Principe général

Chaque chaîne relie une sollicitation thermique à une dégradation mécanique ou chimique, en passant par un phénomène intermédiaire identifié dans le chapitre. On complète en respectant la causalité : le premier terme est la **cause physique**, le second le **mécanisme déclenché**, le troisième la **conséquence fonctionnelle**.

---

### Chaîne 1 — Pastille et gaine (combustible solide)

$$\uparrow\ \text{température centrale de la pastille} \ \longrightarrow\ \uparrow\ \text{pression interne} \ \longrightarrow\ \boxed{\text{relâchement de gaz de fission}} \ \longrightarrow\ \uparrow\ \text{pression sous gaine} \ \longrightarrow\ \boxed{\text{fluage}}$$

**Justification.** Lorsque la température centrale de la pastille d'$\text{UO}_2$ augmente, les produits de fission gazeux (xénon, krypton) sont davantage relâchés hors de la matrice et migrent dans l'espace libre sous gaine (plénum). La pression interne du crayon monte. La gaine, soumise à une contrainte mécanique et à l'irradiation, **flue** : elle se déforme lentement, ce qui peut conduire à un contact pastille–gaine (interaction PCI) puis à une rupture.

---

### Chaîne 2 — Eau primaire et tubes

$$\uparrow\ \text{température de l'eau primaire} \ \longrightarrow\ \downarrow\ \boxed{\text{marge à l'ébullition}} \ \longrightarrow\ \text{risque de dépression thermique (crise d'ébullition)} \ \longrightarrow\ \boxed{\text{étanchéité}} \ \text{des tubes compromise}$$

**Justification.** Dans un cœur à eau pressurisée, l'eau primaire est maintenue liquide grâce à la pression. Si sa température augmente, elle se rapproche de la température de saturation : la **marge à l'ébullition** (écart entre $T_{\text{locale}}$ et $T_{\text{sat}}$) diminue. Une ébullition locale en paroi (crise d'ébullition, ou DNB) peut former un film de vapeur isolant, faire monter brutalement la température de gaine et compromettre l'**étanchéité** du crayon combustible — première barrière de confinement.

---

### Chaîne 3 — Graphite et particules (combustible en dispersion)

$$\uparrow\ \text{température du graphite} \ \longrightarrow\ \boxed{\text{dilatation différentielle}} \ \text{entre matrice et particules} \ \longrightarrow\ \text{micro-fissures} \ \longrightarrow\ \boxed{\text{relâchement}} \ \text{des produits de fission}$$

**Justification.** Dans un combustible à particules (TRISO) noyées dans une matrice de graphite, les différents matériaux (noyau d'oxyde, couches de pyrocarbone, carbure de silicium, matrice) ont des coefficients de dilatation distincts. Un gradient thermique élevé engendre une **dilatation différentielle** qui fissure les interfaces. Les couches de confinement des particules peuvent alors laisser échapper des produits de fission gazeux ou volatils — d'où le **relâchement**.

---

### Chaîne 4 — Sodium et solidification

$$\downarrow\ \text{température du sodium} \ \longrightarrow\ \text{approche du } \boxed{\text{point de fusion}}\ (\approx 98\ ^\circ\text{C}) \ \longrightarrow\ \text{risque de blocage du débit} \ \longrightarrow\ \boxed{\text{perte de conductivité}} \ \text{locale du refroidissement du combustible}$$

**Justification.** Le sodium se solidifie vers $98\ ^\circ\text{C}$ : si la température baisse trop (arrêt prolongé, panne de traçage thermique), le caloporteur peut se figer dans un tronçon, bloquer le débit et priver localement le combustible de son évacuation de chaleur. La **perte de conductivité** thermique effective (plus précisément la perte de convection forcée) fait alors monter la température locale du crayon.

---

### Chaîne 5 — Sel fondu et corrosion

$$\uparrow\ \text{température du sel} + \text{déséquilibre du } \boxed{\text{potentiel d'oxydoréduction}} \ \longrightarrow\ \boxed{\text{corrosion}} \ \text{accélérée} \ \longrightarrow\ \text{perte d'} \boxed{\text{étanchéité}} \ \text{de la paroi}$$

**Justification.** Dans un réacteur à sels fondus, la corrosion des structures métalliques est pilotée par le **potentiel d'oxydoréduction** (redox) du sel. Un déséquilibre (par exemple un excès d'espèces oxydantes issues des produits de fission) attaque les parois, accélère la **corrosion**, amincit les tôles et finit par compromettre l'**étanchéité** de la cuve ou des échangeurs — ce qui, pour un sel chargé en matières radioactives, constitue un déplacement de la frontière de confinement.

---

## Récapitulatif des termes placés

| Chaîne | Terme 1 | Terme 2 | Terme 3 |
|---|---|---|---|
| 1 | relâchement de gaz de fission | fluage | — |
| 2 | marge à l'ébullition | étanchéité | — |
| 3 | dilatation différentielle | relâchement | — |
| 4 | point de fusion | perte de conductivité | — |
| 5 | potentiel d'oxydoréduction | corrosion | étanchéité |

Note : le vocabulaire est réutilisable — « étanchéité » et « relâchement » apparaissent chacun deux fois, conformément à l'énoncé.

### Exercice 3 — Notice de 200 mots — Famille « Sillage »

## Corrigé de l'exercice 3

### 1. Analyse de la consigne

La notice doit satisfaire simultanément **neuf contraintes indépendantes** :

1. Longueur : **exactement 200 mots**.
2. Préciser le **spectre** des neutrons.
3. Préciser le **modérateur éventuel** (ou son absence).
4. Préciser le **caloporteur** avec sa **plage de pression**.
5. Préciser le **nombre de circuits** entre le cœur et la turbine.
6. Préciser la **forme du combustible**.
7. Énoncer un **compromis assumé**.
8. Énoncer une **incertitude explicitement reconnue**.
9. Terminer par une **question adressée au concepteur**.

Quatre mots ou expressions sont interdits : « révolutionnaire », « sûr à 100 % », « zéro déchet », « sans risque ».

### 2. Convention de comptage des mots

Avant de rédiger, il faut **choisir et annoncer** une convention, faute de quoi le comptage devient arbitraire — c'est précisément ce qui a fait échouer une première version du corrigé. On adopte ici la convention des traitements de texte courants (type Word) :

- Une forme élidée compte pour **un seul mot avec le mot qui suit** : *l'uranium* = 1 mot, *d'un* = 1 mot, *d'urgence* = 1 mot.
- Un mot composé à trait d'union compte pour **un mot** : *retenez-vous* = 1 mot.
- Un nombre écrit en chiffres compte pour un mot (*0,1* = 1 mot) ; écrit en lettres, chaque terme compte (*sept cents* = 2 mots).
- La ponctuation (virgules, points, deux-points, points d'interrogation) ne compte pas.

### 3. Choix physiques cohérents avec le chapitre

Le chapitre fournit les ingrédients suivants, qu'il faut assembler sans contradiction :

- **Spectre thermique** → modérateur léger nécessaire, combustible peu enrichi possible.
- **Graphite** comme modérateur → peu absorbant, compatible avec un caloporteur qui ne modère pas.
- **Sels fondus de fluorures** (section « ce que le caloporteur change ») → basse pression, température élevée, corrosion pilotée par le potentiel d'oxydoréduction.
- **Combustible dissous** → perte de neutrons retardés hors cœur, extraction continue possible.
- **Deux circuits** → barrière contre la contamination de la turbine, comme discuté pour les sels fondus.

Le compromis naturel : haute température (rendement et chaleur industrielle) contre tenue des matériaux à la corrosion saline. L'incertitude naturelle : la maîtrise du potentiel redox en régime transitoire, point explicitement souligné par le chapitre.

### 4. Notice rédigée (200 mots exactement, convention ci-dessus)

> Sillage est un réacteur à neutrons thermiques, modéré par un empilement ordonné de graphite, dont le caloporteur est un sel fondu de fluorures circulant sous pression quasi atmosphérique, entre 0,1 et 0,3 mégapascal. Le combustible, de l'uranium faiblement enrichi dissous directement dans le sel, traverse le cœur puis les échangeurs avant de revenir. Deux circuits séparent la zone active de la turbine : le primaire radioactif cède sa chaleur à un sel secondaire propre, qui alimente ensuite un générateur de vapeur classique. Ce choix implique un cœur plus grand que celui des filières rapides. Le compromis assumé concerne la température : sortir à sept cents degrés autorise un rendement élevé et la fourniture de chaleur industrielle, mais exige des matériaux résistant à la corrosion saline pendant des décennies. L'incertitude explicitement reconnue porte sur le potentiel d'oxydoréduction du sel en régime transitoire : sa maîtrise conditionne la durée de vie des structures et la rétention des produits de fission volatils. Les bilans neutroniques présentés supposent un nettoyage continu du sel, une opération jamais pleinement démontrée à l'échelle industrielle. Avant d'engager une tête de série, retenez-vous la démonstration publique d'un fonctionnement stable en charge suivie, incluant les transitoires de xénon et les arrêts d'urgence répétés ?

### 5. Vérification mot à mot

| Segment | Mots | Cumul |
|---|---:|---:|
| Sillage est un réacteur à neutrons thermiques, modéré par un empilement ordonné de graphite, dont le caloporteur est un sel fondu de fluorures circulant sous pression quasi atmosphérique, entre 0,1 et 0,3 mégapascal. | 33 | 33 |
| Le combustible, de l'uranium faiblement enrichi dissous directement dans le sel, traverse le cœur puis les échangeurs avant de revenir. | 20 | 53 |
| Deux circuits séparent la zone active de la turbine : le primaire radioactif cède sa chaleur à un sel secondaire propre, qui alimente ensuite un générateur de vapeur classique. | 28 | 81 |
| Ce choix implique un cœur plus grand que celui des filières rapides. | 12 | 93 |
| Le compromis assumé concerne la température : sortir à sept cents degrés autorise un rendement élevé et la fourniture de chaleur industrielle, mais exige des matériaux résistant à la corrosion saline pendant des décennies. | 33 | 126 |
| L'incertitude explicitement reconnue porte sur le potentiel d'oxydoréduction du sel en régime transitoire : sa maîtrise conditionne la durée de vie des structures et la rétention des produits de fission volatils. | 30 | 156 |
| Les bilans neutroniques présentés supposent un nettoyage continu du sel, une opération jamais pleinement démontrée à l'échelle industrielle. | 18 | 174 |
| Avant d'engager une tête de série, retenez-vous la démonstration publique d'un fonctionnement stable en charge suivie, incluant les transitoires de xénon et les arrêts d'urgence répétés ? | 26 | **200** |

### 6. Tableau de conformité aux contraintes

| Contrainte | Présence | Localisation dans la notice |
|---|---|---|
| Longueur 200 mots | ✓ | Comptage ci-dessus, convention Word |
| Spectre | ✓ | « neutrons thermiques » |
| Modérateur | ✓ | « empilement ordonné de graphite » |
| Caloporteur + plage de pression | ✓ | « sel fondu de fluorures … entre 0,1 et 0,3 mégapascal » |
| Nombre de circuits | ✓ | « Deux circuits séparent la zone active de la turbine » |
| Forme du combustible | ✓ | « uranium faiblement enrichi dissous directement dans le sel » |
| Compromis assumé | ✓ | 700 °C (rendement + chaleur industrielle) contre corrosion saline des matériaux |
| Incertitude reconnue | ✓ | Potentiel d'oxydoréduction en régime transitoire ; nettoyage continu du sel non démontré à l'échelle |
| Question finale au concepteur | ✓ | Dernière phrase : « retenez-vous la démonstration publique … ? » |
| Mots interdits absents | ✓ | Aucun de « révolutionnaire », « sûr à 100 % », « zéro déchet », « sans risque » |

### 7. Critères d'une bonne réponse (exercices ouverts de rédaction)

Une notice réussie n'est **pas un texte promotionnel** mais un **énoncé de compromis**. Le correcteur vérifie :

- **Cohérence physique interne** : un caloporteur à basse pression ne doit pas être associé à une cuve épaisse ; un spectre thermique suppose un modérateur ; un combustible dissous implique que la barrière est chimique et non géométrique.
- **Réciprocité du compromis** : chaque avantage annoncé doit être payé par une contrainte identifiable ailleurs dans le système. Ici : la basse pression est payée par la corrosion ; la haute température, par la tenue des matériaux ; la transparence neutronique du graphite, par la taille du cœur.
- **Incertitude non cosmétique** : elle doit porter sur un paramètre dont dépend réellement la sûreté ou la disponibilité, pas sur un détail de communication. Le potentiel redox du sel fondu est un choix pertinent car le chapitre en fait un équivalent fonctionnel de la pression dans un réacteur à eau.
- **Question finale précise** : elle doit pointer une démonstration manquante (ici : transitoires de xénon et arrêts répétés en sel circulant), pas une généralité.

### 8. Erreurs fréquentes à éviter

- Compter les mots **sans convention annoncée** : deux correcteurs obtiennent alors deux résultats différents.
- Annoncer « 200 exactement » **sans vérification mot à mot** : c'est l'erreur de la première version du corrigé, où l'auto-validation avait été faite de tête et donnait en réalité 201 ou 202 mots selon la convention implicite.
- Écrire « spectre épithermique » plutôt que « thermique » ou « rapide » : le chapitre utilise le partage binaire thermique / rapide, mieux vaut s'y tenir.
- Oublier le **nombre de circuits**, contrainte pourtant explicitement listée.
- Utiliser « zéro risque » au lieu de « sans risque » en pensant contourner l'interdiction : l'esprit de la consigne est d'interdire toute formule d'assurance absolue.

## Chapitre 10 — Brûler : évolution isotopique et bilan de masse

### Exercice 2 — Comparer deux scénarios de burnup

**Objectif pédagogique** : Comprendre que le burnup n'est pas seulement un chiffre, mais qu'il dicte la composition isotopique, la charge thermique et les contraintes de manutention. On utilise ici des règles de proportionnalité et les ordres de grandeur du chapitre.

**Données** : Enrichissement initial de 4,2 % (42 kg d'U-235). Scénario A : 33 GWd/tU. Scénario B : 55 GWd/tU.

### Étape 1 : Estimation de la masse fissionnée
Le chapitre indique qu'à 45 GWd/tU, environ 47 kg de matière lourde ont fissionné. La masse fissionnée est approximativement proportionnelle au burnup :
$$M_{fiss} \approx \frac{BU}{45} \times 47 \text{ kg}$$
- **Scénario A (33 GWd/tU)** : $M_{fiss} \approx \frac{33}{45} \times 47 \approx 34,5 \text{ kg}$
- **Scénario B (55 GWd/tU)** : $M_{fiss} \approx \frac{55}{45} \times 47 \approx 57,4 \text{ kg}$

### Étape 2 : Uranium 235 résiduel
L'U-235 est consommé par fission et capture. Plus le burnup est élevé, plus il est épuisé.
- **Scénario A** : La consommation est modérée. Il reste environ 1,2 % de l'uranium initial, soit $\sim 12 \text{ kg}$.
- **Scénario B** : La consommation est poussée. Il reste moins de 0,5 %, soit $< 5 \text{ kg}$.

### Étape 3 : Plutonium total et vecteur isotopique
Le plutonium naît de l'U-238. Sa production croît avec la fluence, mais les captures successives (vers ²⁴⁰Pu, ²⁴¹Pu, ²⁴²Pu) s'accentuent à haut burnup.
- **Scénario A** : $\sim 0,8 \%$ de la masse lourde, soit $\sim 8 \text{ kg}$ de plutonium total.
- **Scénario B** : $\sim 1,3 \text{ à } 1,4 \%$, soit $\sim 13 \text{ à } 14 \text{ kg}$. Le vecteur est « dégradé » : il contient une plus forte proportion d'isotopes pairs (²⁴⁰Pu, ²⁴²Pu) qui capturent sans fissionner en spectre thermique et émettent des neutrons spontanés.

### Étape 4 : Produits de fission et actinides mineurs
- **Produits de fission** : Ils suivent la masse fissionnée. $\sim 35 \text{ kg}$ pour A contre $\sim 57 \text{ kg}$ pour B.
- **Actinides mineurs** (Np, Am, Cm) : Ils nécessitent des captures multiples (sur U, puis Pu, puis Am). Leur croissance est donc **plus que linéaire** par rapport au burnup. On passe d'environ 0,03 % ($\sim 0,3 \text{ kg}$) pour A à 0,10 % ($\sim 1 \text{ kg}$) pour B.

### Étape 5 : Chaleur résiduelle et réponses aux questions

**1. Lequel contient le plus de matière fissile résiduelle ?**
C'est une question piège. L'assemblage A contient beaucoup plus d'**U-235** résiduel ($\sim 12 \text{ kg}$ contre $< 5 \text{ kg}$). En revanche, l'assemblage B contient **plus de plutonium fissile** (²³⁹Pu + ²⁴¹Pu) en valeur absolue, mais noyé dans un vecteur isotopique global moins favorable (plus de ²⁴⁰Pu et ²⁴²Pu). Si l'on parle de « qualité » pour un recyclage, A est plus propre ; si l'on parle de quantité brute de noyaux fissiles générés, B en a produit davantage.

**2. Lequel dégage le plus de chaleur ?**
**L'assemblage B (55 GWd/tU)**. La chaleur résiduelle à un an est dominée par les produits de fission à vie moyenne (¹³⁷Cs, ⁹⁰Sr) et les actinides (notamment le curium 244). Comme les masses de PF et d'actinides mineurs sont nettement supérieures dans B, sa puissance thermique résiduelle est beaucoup plus élevée.

**3. Lequel sera le plus pénalisant pour la manutention ?**
**L'assemblage B**. La manutention est contrainte par deux facteurs : la **chaleur** (qui impose des limites de dissipation dans les châteaux de transport et les piscines) et l'**activité neutronique**. Le curium 244 et le ²⁴⁰Pu (fission spontanée) sont beaucoup plus abondants à 55 GWd/tU, ce qui augmente le débit de dose neutronique et complique la radioprotection.

### Exercice 3 — Pourquoi deux combustibles « usés » peuvent être très différents

**Objectif** : Montrer que l'étiquette « usé » masque des réalités physiques et isotopiques très différentes selon l'historique de l'assemblage (irradiation et refroidissement).

**Exemple de réponse modèle en cinq points :**

1. **Enrichissement initial et burnup atteint**
L'assemblage A (3,5 %) et l'assemblage B (4,5 %) n'ont pas le même potentiel initial. L'assemblage B, conçu pour un cycle de 18 mois, atteindra probablement un burnup plus élevé, ce qui signifie une masse fissionnée plus importante, une production de plutonium accrue et un vecteur isotopique global plus riche en isotopes pairs (comme le $^{240}$Pu) et en actinides mineurs.

2. **Gestion du spectre et présence de poisons consommables**
L'assemblage B contient des poisons consommables (ex. gadolinium) pour maîtriser la réactivité sur un cycle plus long. Ces poisons modifient le spectre neutronique local et les taux de capture. À burnup égal, la présence de gadolinium ou une gestion différente du bore soluble altèrent la quantité et la qualité du plutonium produit par rapport à l'assemblage A.

3. **Temps de refroidissement et inventaire des produits de fission**
C'est une différence radiologique majeure. L'assemblage A est arrêté depuis 6 mois (environ 180 jours). L'iode 131 ($T_{1/2} = 8$ jours) a subi plus de 22 demi-vies et a **totalement disparu** (activité résiduelle $< 10^{-6}$). En revanche, le césium 134 ($T_{1/2} = 2,06$ ans) est encore présent à ~85 % et domine, avec le $^{137}$Cs, le débit de dose gamma.
L'assemblage B, arrêté depuis 30 ans, a vu disparaître tous ses produits de fission à vie courte et moyenne (le $^{134}$Cs a subi environ 14 demi-vies et est indétectable). Son inventaire gamma est dominé uniquement par le $^{137}$Cs et les rayonnements des actinides.

4. **Évolution du vecteur Plutonium et croissance de l'Américium**
Le plutonium 241 ($T_{1/2} = 14,3$ ans) se désintègre par émission $\beta^-$ en américium 241.
- Pour l'assemblage A (6 mois), le $^{241}$Pu est quasi intact.
- Pour l'assemblage B (30 ans), le nombre de demi-vies écoulées est $30 / 14,3 \approx 2,1$. La fraction désintégrée est $1 - (1/2)^{2,1} \approx 76 \%$.
L'assemblage B contient donc massivement de l'$^{241}$Am (un actinide mineur émetteur alpha et gamma), ce qui modifie profondément sa radiotoxicité, sa chaleur résiduelle et les conditions de sa manutention par rapport à A.

5. **Fluence, dommages matériaux et « rim effect »**
La durée d'irradiation (12 mois pour A contre 18 mois pour B) et les flux associés impliquent des fluences neutroniques différentes. L'assemblage B aura subi une fluence plus forte, accentuant les dommages structuraux (déplacements par atome) et le « rim effect » en périphérie des pastilles (restructuration, porosité, accumulation locale de plutonium). Bien que le bilan de masse global ne le montre pas, la géographie interne et la rétention des gaz de fission sous gaine seront très différentes.

**Critères d'une bonne réponse :**
- **Identification des paramètres** : Ne pas se limiter au temps, mais croiser enrichissement, burnup, fluence et temps de refroidissement.
- **Rigueur sur les échelles de temps** : Ne pas commettre l'erreur de citer l'iode 131 comme actif après 6 mois. Utiliser les périodes radioactives du chapitre (I-131 : 8 j ; Cs-134 : 2,06 ans ; Pu-241 : 14,3 ans) pour justifier les présences et absences.
- **Calculs de désintégration** : Montrer le calcul de la fraction de Pu-241 transformée en Am-241 sur 30 ans (~76 %).
- **Conséquences pratiques** : Relier l'inventaire isotopique à la chaleur résiduelle, à la radiotoxicité, à la manutention et à la microstructure (rim effect).
- **Conclusion synthétique** : Affirmer que le combustible irradié n'est pas un « déchet unique » mais un objet dont l'identité dépend de son historique complet, condition sine qua non pour aborder le crédit de burnup ou le retraitement.

## Chapitre 11 — Recycler, fermer, transmuter : promesses et limites

### Exercice 1 — Classer six affirmations

## Corrigé détaillé

Cet exercice teste votre capacité à distinguer trois niveaux de maturité technologique définis dans le chapitre : **établi** (industriel courant), **en développement** (pilote ou démonstrateur), et **spéculatif** (cohérent sur le papier mais non réalisé à l'échelle annoncée).

### Affirmation 1
**« Le procédé PUREX permet de séparer à l'échelle industrielle l'uranium et le plutonium du combustible usé. »**

**Réponse : Établi.**

**Justification :** Le chapitre indique explicitement que la séparation PUREX de l'uranium et du plutonium figure dans le tableau des procédés établis, avec des qualifications et contrôles en place à l'échelle industrielle. Des usines fonctionnent dans plusieurs pays depuis des décennies.

---

### Affirmation 2
**« Des assemblages MOX sont fabriqués et irradiés dans des réacteurs à eau légère en service. »**

**Réponse : Établi.**

**Justification :** Le texte précise que la fabrication et l'irradiation de combustible MOX dans des réacteurs à eau légère constituent un exemple solide de fermeture partielle, avec des usines qui fabriquent ces assemblages et des réacteurs qui les irradient. C'est une réalité industrielle, pas un projet.

---

### Affirmation 3
**« Des procédés de type DIAMEX ou SANEX sont étudiés pour séparer les actinides des lanthanides à l'échelle pilote. »**

**Réponse : En développement.**

**Justification :** Le chapitre classe ces procédés dans la catégorie « en développement » : ils sont étudiés et testés à l'échelle du laboratoire ou du pilote, mais ne constituent pas aujourd'hui une filière industrielle courante. Le mot-clé ici est « étudiés », qui correspond bien à ce niveau de maturité.

---

### Affirmation 4
**« Des combustibles contenant des actinides mineurs ont fait l'objet d'irradiations expérimentales. »**

**Réponse : Établi** (comme fait expérimental, non comme filière industrielle).

**Justification :** Le texte mentionne que quelques irradiations de combustibles contenant des actinides mineurs ont été menées dans des réacteurs prototypes ou de recherche. C'est un fait avéré, donc établi en tant qu'expérience réalisée. Cependant, la nuance est essentielle : cela ne signifie pas qu'il existe une filière industrielle de tels combustibles. Une bonne réponse doit préciser cette distinction pour éviter la confusion entre « irradiation expérimentale réussie » et « déploiement industriel ».

---

### Affirmation 5
**« L'électroraffinage en sels fondus d'un combustible de réacteur rapide est exploité à l'échelle industrielle courante. »**

**Réponse : Spéculatif.**

**Justification :** Le chapitre indique clairement que le traitement pyrochimique (électroraffinage en sels fondus) reste à un stade de recherche avancée et de pilote, pas de démonstration industrielle à grande échelle. L'expression « industrielle courante » fait basculer cette affirmation dans le spéculatif. Si l'affirmation avait parlé de « pilote » ou de « démonstrateur », elle serait devenue « en développement ».

---

### Affirmation 6
**« Une filière industrielle de partitionnement et transmutation pourrait supprimer le recours au stockage géologique en quelques décennies. »**

**Réponse : Spéculatif.**

**Justification :** Le chapitre insiste sur le fait que la transmutation est une promesse de réduction, pas d'effacement. Même dans des scénarios optimisés, il resterait des produits de fission, des résidus de séparation, des structures activées et des pertes de procédé. L'idée de « supprimer le recours au stockage géologique » est le type même de promesse que le texte invite à reformuler avant de la discuter. Une filière industrielle complète de P&T n'existe pas, et le slogan de « zéro déchet » appliqué au cycle nucléaire figure explicitement dans le tableau des éléments spéculatifs.

---

### Synthèse

| N° | Affirmation | Classification | Mot-clé décisif |
|---|---|---|---|
| 1 | PUREX industriel | Établi | « échelle industrielle » |
| 2 | MOX en REP | Établi | « en service » |
| 3 | DIAMEX/SANEX | En développement | « étudiés », « échelle pilote » |
| 4 | Irradiations actinides | Établi (fait) | « ont fait l'objet » (passé) |
| 5 | Électroraffinage industriel | Spéculatif | « industrielle courante » (non vérifié) |
| 6 | P&T supprime stockage | Spéculatif | « supprimer » (non démontré) |

**Point de vigilance :** L'exercice teste votre capacité à lire les mots précis. « Échelle industrielle courante » n'est pas synonyme de « démonstration en laboratoire ». De même, un fait expérimental ponctuel (affirmation 4) peut être établi sans que la filière correspondante le soit.

### Exercice 2 — Schéma de flux à trois boucles

**Complétion du schéma :**
L'étudiant doit ajouter des flèches de « pertes » (effluents, solvants dégradés, adhérence sur les parois, résidus de filtration) partant de chaque bloc de séparation (PUREX, traitement pyrochimique, DIAMEX/SANEX) et aboutissant toutes au bloc `[ conditionnement ] → stockage`. C'est la représentation graphique de l'asymptote de fermeture : à chaque étape, une fraction infime échappe aux filets et rejoint les déchets ultimes.

**Réponses aux questions :**

1. **Quelle boucle est déjà industrielle ?**
   La **Boucle 1** (Uranium/plutonium en réacteur thermal). La séparation PUREX et la fabrication/irradiation de MOX en REP sont des procédés industriels établis.

2. **Laquelle est la plus gourmande en neutrons ?**
   La **Boucle 3** (Actinides mineurs / P&T). Les actinides mineurs ont des sections efficaces de fission moins favorables et capturent beaucoup de neutrons sans fissionner (surtout en spectre thermique). Leur transmutation exige un flux neutronique intense (spectre rapide ou source externe type ADS) et consomme une part sévère du budget neutronique du cœur, au détriment de la surconversion ou de la production d'énergie.

3. **Laquelle dépend le plus du nombre de passages successifs ?**
   La **Boucle 3**. C'est ici qu'il faut distinguer rigoureusement deux grandeurs souvent confondues :
   - $T$ : le **taux de transmutation par passage** (fraction des noyaux cibles qui fissionnent).
   - $R$ : le **rendement de récupération de la boucle** (fraction de la matière non transmutée qui est effectivement séparée et reconditionnée pour le cycle suivant).

   *Modélisation pédagogique :* Soit $M_0$ la masse initiale. À chaque passage $i$ :
   - Masse transmutée : $M_{trans, i} = M_{i-1} \times T$
   - Masse perdue (envoyée au conditionnement final) : $M_{perte, i} = M_{i-1} \times (1 - T) \times (1 - R)$
   - Masse retournée au passage suivant : $M_i = M_{i-1} \times (1 - T) \times R$

   La masse restante après $n$ passages est $M_n = M_0 \times [R(1 - T)]^n$. La fraction totale transmutée est :
   $$ f_{trans} = T \frac{1 - [R(1 - T)]^n}{1 - R(1 - T)} $$
   Et la fraction totale perdue dans les déchets est :
   $$ f_{perte} = (1 - T)(1 - R) \frac{1 - [R(1 - T)]^n}{1 - R(1 - T)} $$

   *Exemple numérique :* Avec $T = 0,80$ (80 % transmuté) et $R = 0,95$ (95 % récupéré), sur 100 kg initiaux, le passage 1 transmute 80 kg, perd 1 kg en déchet et en recycle 19 kg. Le passage 2 transmute 15,2 kg, perd 0,19 kg et en recycle 3,61 kg.
   **Conclusion :** La performance globale est le produit de performances imparfaites. Multiplier les passages n'est utile que si $R$ est très proche de 1. Sinon, les pertes de procédé s'accumulent dans le conditionnement final sans être transmutées, ce qui limite drastiquement le gain réel de la multi-transmutation.

### Exercice 3 — Refuser le mot

**Critères d'une bonne réponse :**
1. Respect de la contrainte de longueur (120 à 180 mots).
2. Absence stricte de l'expression « zéro déchet ».
3. Mention d'au moins un résidu matériel (ex: raffinaire vitrifié, gaines, effluents).
4. Mention d'une institution de contrôle (ex: autorités nationales, inspecteurs internationaux).
5. Distinction d'au moins deux échelles de temps (ex: les siècles pour la thermique, l'horizon millénaire pour les actinides).
6. Utilisation d'un vocabulaire mesurable (réduire, raccourcir, contrôler) plutôt que d'un vocabulaire d'effacement.

**Exemple de réponse modèle (144 mots) :**
> Je préfère parler de flux résiduels et de responsabilité prolongée. Après le retraitement, l'uranium repart vers l'enrichissement et le plutonium vers la fabrication de combustible MOX ; le raffinaire, lui, est vitrifié, tout comme les effluents traités et les gaines compactées. Ces colis restent à entreposer puis à placer dans un stockage géologique, dont la conception dépend de la chaleur dégagée par l'américium et le curium. Des registres sont tenus, des scellés sont posés, des mesures sont répétées sous le contrôle des autorités nationales et des inspecteurs internationaux. Sur les premiers siècles, la charge thermique domine ; au-delà, ce sont les actinides résiduels qui fixent l'horizon de surveillance. Un cycle mieux fermé réduit des quantités et raccourcit des durées. Il ne soustrait ni la matière, ni le temps, ni l'obligation de rendre des comptes. Ce qui s'éclaire, ce sont les angle morts, pas les résidus.

**Étape de relecture (correction des mots suggérant une suppression) :**
Dans une première ébauche, un étudiant aurait pu écrire : « Il ne **supprime** ni la matière... Ce qui **disparaît**, ce sont les angle morts... ».
L'étape de relecture exige de souligner ces deux mots car ils suggèrent une suppression totale, ce qui est physiquement faux et non mesurable :
- **supprime** doit être remplacé par **soustrait** (ou *ne réduit pas à néant*), car la matière est conservée.
- **disparaît** doit être remplacé par **s'éclaire** (ou *se résorbe*), car les incertitudes de comptabilité diminuent, mais les résidus, eux, demeurent.
Le texte final ci-dessus intègre ces corrections pour rester fidèle à la thermodynamique et à la comptabilité matière du chapitre.

## Chapitre 14 — Analyser le risque : arbres, scénarios et fréquences

### Exercice 1 — Construire un arbre d'événements à trois branches

## Corrigé de l'exercice 1

### 1. Définition des trois systèmes de sauvegarde

Suite à l'événement initiateur **« Perte du réseau électrique externe »**, nous définissons trois lignes de défense successives :

- **S1 : Démarrage du groupe diesel de secours principal** — Ce générateur doit démarrer automatiquement et alimenter les circuits électriques vitaux du site.
- **S2 : Mise en service de la pompe de refroidissement d'appoint sur batteries dédiées** — Ce système dispose de sa propre source d'énergie (batteries indépendantes) pour refroidir les installations critiques, même si S1 échoue.
- **S3 : Intervention humaine de dernier recours** — L'opérateur doit effectuer des manœuvres manuelles de stabilisation (ouverture de vannes de décharge, bascule vers un circuit de refroidissement passif).

**Note importante sur les dépendances :** Bien que S1 et S2 soient techniquement indépendants pour leur alimentation électrique, ils partagent le même local technique. Un incendie ou une inondation dans ce local pourrait les affecter simultanément — c'est ce que le chapitre appelle une **défaillance de cause commune**, que nous analyserons en fin d'exercice.

---

### 2. Arbre d'événements avec 8 états finaux

L'arbre se développe en $2^3 = 8$ séquences. Chaque branche se divise en **Oui** (succès, probabilité $p$) et **Non** (échec, probabilité $1-p$).

```
Événement initiateur : Perte du réseau électrique externe
│
├─ S1 (Groupe diesel) ?
│  ├─ Oui (S1 réussi)
│  │  └─ S2 (Pompe sur batteries) ?
│  │     ├─ Oui (S2 réussi)
│  │     │  └─ S3 (Intervention humaine) ?
│  │     │     ├─ Oui → Séquence 1 : État sûr optimal (redondance maximale)
│  │     │     └─ Non → Séquence 2 : État sûr (automatismes suffisants)
│  │     └─ Non (S2 échoué)
│  │        └─ S3 ?
│  │           ├─ Oui → Séquence 3 : État sûr (diesel + humain compensent)
│  │           └─ Non → Séquence 4 : État dégradé (diesel seul, risque de surchauffe)
│  └─ Non (S1 échoué)
│     └─ S2 ?
│        ├─ Oui (S2 réussi)
│        │  └─ S3 ?
│        │     ├─ Oui → Séquence 5 : État sûr (batteries + humain)
│        │     └─ Non → Séquence 6 : État dégradé (batteries seules, autonomie limitée)
│        └─ Non (S2 échoué)
│           └─ S3 ?
│              ├─ Oui → Séquence 7 : État dégradé critique (humain seul, moyens limités)
│              └─ Non → Séquence 8 : ÉCHEC TOTAL (fusion du cœur)
```

**Tableau récapitulatif des 8 séquences :**

| Séquence | S1 | S2 | S3 | État final | Probabilité |
|----------|----|----|----|-----------|-------------|
| 1 | Oui | Oui | Oui | État sûr optimal | $0{,}95 \times 0{,}95 \times 0{,}95 = 0{,}857$ |
| 2 | Oui | Oui | Non | État sûr | $0{,}95 \times 0{,}95 \times 0{,}05 = 0{,}045$ |
| 3 | Oui | Non | Oui | État sûr | $0{,}95 \times 0{,}05 \times 0{,}95 = 0{,}045$ |
| 4 | Oui | Non | Non | État dégradé | $0{,}95 \times 0{,}05 \times 0{,}05 = 0{,}0024$ |
| 5 | Non | Oui | Oui | État sûr | $0{,}05 \times 0{,}95 \times 0{,}95 = 0{,}045$ |
| 6 | Non | Oui | Non | État dégradé | $0{,}05 \times 0{,}95 \times 0{,}05 = 0{,}0024$ |
| 7 | Non | Non | Oui | État dégradé critique | $0{,}05 \times 0{,}05 \times 0{,}95 = 0{,}0024$ |
| 8 | Non | Non | Non | **Échec total** | $0{,}05 \times 0{,}05 \times 0{,}05 = 1{,}25 \times 10^{-4}$ |

**Logique de propagation :**
- Si **S1 et S2 réussissent**, les automatismes suffisent (séquences 1 et 2).
- Si **un seul des deux échoue** (séquences 3, 4, 5, 6), l'intervention humaine (S3) peut compenser ou aggraver la situation.
- Si **les deux échouent** (séquences 7 et 8), l'humain est le dernier rempart. Son succès mène à un état dégradé critique (séquence 7), son échec à la catastrophe (séquence 8).

---

### 3. Calcul de la probabilité de l'échec total et analyse

**Probabilités attribuées :**
- $P(S1_{\text{succès}}) = 0{,}95$, donc $P(S1_{\text{échec}}) = 0{,}05$
- $P(S2_{\text{succès}}) = 0{,}95$, donc $P(S2_{\text{échec}}) = 0{,}05$
- $P(S3_{\text{succès}}) = 0{,}95$, donc $P(S3_{\text{échec}}) = 0{,}05$

**Calcul de la séquence 8 (échec total) :**

En supposant l'indépendance des trois branches :

$$
P(\text{Séquence 8}) = P(S1_{\text{échec}}) \times P(S2_{\text{échec}}) \times P(S3_{\text{échec}})
$$

$$
P(\text{Séquence 8}) = 0{,}05 \times 0{,}05 \times 0{,}05 = 0{,}000125 = 1{,}25 \times 10^{-4}
$$

**Résultat :** La probabilité de l'échec total est de $\boxed{1{,}25 \times 10^{-4}}$ par événement initiateur.

---

### Analyse critique : l'impact de la dernière branche et les dépendances cachées

**1. Impact de l'intervention humaine (S3) lorsque les deux premières branches ont échoué :**

Si S1 et S2 ont échoué (séquences 7 et 8), l'opérateur se retrouve dans une situation de **stress extrême** :
- Plus d'alimentation électrique générale (S1 échoué).
- Plus de refroidissement automatique (S2 échoué).
- Nécessité d'agir manuellement, dans l'urgence, avec des moyens dégradés.

Le chapitre insiste sur le fait que **la fiabilité humaine ne se réduit pas à un facteur multiplicateur constant**. Dans ces conditions, la probabilité de succès de S3 ($0{,}95$) est probablement **surestimée**. Le stress, la confusion, la fatigue (intervention à 3 heures du matin après une semaine de travaux) et la complexité de la situation peuvent faire chuter cette probabilité bien en dessous de $0{,}95$.

**2. Dépendance S1 → S2 : la défaillance de cause commune :**

L'hypothèse d'indépendance entre S1 et S2 est **probablement fausse dans la réalité**. Le chapitre souligne que *« si le premier groupe diesel échoue à cause d'un incendie dans le local commun, la probabilité que le second groupe diesel (situé dans le même local) démarre n'est plus celle d'un succès indépendant ; elle s'effondre ».*

Dans notre exercice :
- S1 (groupe diesel) et S2 (batteries) sont physiquement situés dans le **même local technique**.
- Un **incendie**, une **inondation** ou une **erreur de maintenance commune** pourrait les rendre indisponibles simultanément.
- Dans ce cas, la probabilité conjointe $P(S1_{\text{échec}} \cap S2_{\text{échec}})$ n'est plus le produit $0{,}05 \times 0{,}05 = 2{,}5 \times 10^{-3}$, mais une valeur bien plus élevée, proche de $0{,}05$ si la cause commune est le facteur dominant.

**3. Conséquence sur le calcul de risque :**

Si nous introduisons une probabilité de cause commune $P(\text{cause commune}) = 0{,}02$ (incendie du local), alors :

$$
P(S1_{\text{échec}} \cap S2_{\text{échec}}) \approx P(\text{cause commune}) + P(\text{pannes indépendantes})
$$

$$
P(S1_{\text{échec}} \cap S2_{\text{échec}}) \approx 0{,}02 + (0{,}05 \times 0{,}05) = 0{,}02 + 0{,}0025 = 0{,}0225
$$

La probabilité de l'échec total devient alors :

$$
P(\text{Séquence 8}) \approx 0{,}0225 \times 0{,}05 = 1{,}125 \times 10^{-3}
$$

Soit **9 fois plus élevée** que le calcul indépendant ($1{,}25 \times 10^{-4}$).

**Conclusion :** L'arbre d'événements révèle la **vulnérabilité cachée** du système. La dernière branche (intervention humaine) est un rempart fragile lorsque les automatismes ont échoué. Plus grave encore, les **défaillances de cause commune** (incendie, inondation, erreur de procédure commune) peuvent anéantir la redondance supposée par les portes ET. Comme l'écrit le chapitre : *« la porte ET s'effondre, et la redondance devient une illusion optique »*. L'analyse probabiliste ne consiste pas seulement à multiplier des chiffres ; elle exige de **cartographier les dépendances physiques et organisationnelles** que le modèle mathématique tend à masquer.

### Exercice 2 — Calculer un ordre de grandeur de fréquence

### 1. Probabilité d'indisponibilité (Porte OU)
La porte OU modélise la vulnérabilité : la vanne est indisponible si elle est mécaniquement bloquée (A) OU si l'opérateur oublie de la réarmer (B).
La formule exacte de l'union est $P(A \cup B) = P(A) + P(B) - P(A \cap B)$.
Pour de très faibles probabilités, le terme $P(A \cap B)$ est négligeable, et les probabilités s'additionnent :
$$P_{\text{indispo}} \approx P_A + P_B = 10^{-3} + 10^{-2} = 0,001 + 0,01 = 0,011$$
**Ordre de grandeur :** $10^{-2}$.
*Analyse :* La porte OU est dominée par l'événement le plus probable. Ici, l'erreur humaine ($10^{-2}$) dégrade fortement la fiabilité mécanique intrinsèque ($10^{-3}$).

### 2. Défaillance du système à deux vannes (Porte ET)
Avec deux vannes en série, le système global n'est bloqué que si la vanne 1 ET la vanne 2 sont indisponibles simultanément. En supposant une indépendance totale, on multiplie les probabilités d'indisponibilité de chaque vanne (calculées à la question 1) :
$$P_{\text{système}} = P_{\text{indispo}} \times P_{\text{indispo}} = (1,1 \times 10^{-2})^2 = 1,21 \times 10^{-4}$$
**Ordre de grandeur :** $10^{-4}$.
*Analyse :* La porte ET agit comme un bouclier (redondance), faisant chuter la probabilité de défaillance de deux ordres de grandeur.

### 3. Question de réflexion : l'illusion de l'indépendance
L'hypothèse d'indépendance totale est fausse car elle ignore les **défaillances de cause commune**. Dans la réalité d'une salle de maintenance :
- Les deux vannes sont souvent entretenues par le même opérateur ou la même équipe, lors de la même campagne de maintenance.
- Ils utilisent la même procédure écrite. Si la procédure est ambiguë ou erronée, l'oubli de réarmement sera commis sur les deux vannes simultanément.
- Des facteurs environnementaux communs (éclairage défaillant, fatigue de fin de quart, interruption par une alarme) affectent les deux actions.
Par conséquent, la probabilité que les deux vannes soient laissées non réarmées est bien supérieure au produit mathématique de leurs probabilités individuelles. La redondance physique est annulée par la vulnérabilité organisationnelle.

### Exercice 3 — Distinguer risque individuel, risque collectif et perception du risque

### Critères d'une bonne réponse
Une réponse complète doit :
1. **Angle 1** : Citer que $10^{-6}$ par an correspond au seuil réglementaire internationalement reconnu pour le risque individuel de cancer supplémentaire, le rendant "acceptable" d'un point de vue purement technique.
2. **Angle 2** : Appliquer la logique de l'espérance mathématique ($R \approx F \times C$) sur la durée. Multiplier un risque faible par une population future potentiellement grande et une durée de 100 000 ans génère un risque collectif (nombre de victimes potentielles) qui soulève un problème éthique intergénérationnel.
3. **Angle 3** : Contraster le risque subi (déchet imposé sans consentement) avec le risque choisi (route, tabac). Souligner l'asymétrie entre le bénéfice global (énergie pour le pays) et l'absence de bénéfice local (stigmatisation du territoire).

### Exemple de réponse modèle
« D'un point de vue technique (Angle 1), le régulateur validera le projet car le risque individuel de $10^{-6}$ par an se situe en deçà des seuils réglementaires internationaux, garantissant une protection sanitaire jugée adéquate pour l'individu le plus exposé.

Cependant, l'analyse probabiliste atteint ses limites face au temps long (Angle 2). Sur 100 000 ans, l'équation $R \approx F \times C$ doit intégrer l'évolution démographique. Une urbanisation future multipliant la population exposée transforme un risque individuel négligeable en un risque collectif significatif (nombre total de cancers potentiels), posant la question éthique de l'héritage toxique laissé aux générations futures.

Enfin, la perception sociale (Angle 3) rejette souvent cette rationalité mathématique. Contrairement au risque choisi et quotidien de la route, le risque nucléaire est un risque subi, invisible et anxiogène. De plus, il existe une forte asymétrie : le bénéfice de l'énergie est global et national, tandis que les riverains supportent seuls la charge mentale et la stigmatisation territoriale, sans compensation perçue. L'acceptabilité nulle ne reflète pas une ignorance des statistiques, mais un refus légitime de servir de variable d'ajustement à un modèle technocratique. »

## Chapitre 15 — Apprendre des accidents sans les spectacles

### Exercice 1 — Décrire un scénario fictif en cinq états sans nommer de site

## Objectif de l'exercice

Il s'agit de pratiquer le **langage froid et factuel** de l'ingénierie des incidents : décrire une séquence physique en cinq états successifs, sans nom de site, sans terme dramatique, en restant sur les paramètres mesurables (température, pression, intégrité des filtres, ventilation).

**Mots proscrits** : explosion, catastrophe, inferno, héroïque, drame, panique.
**Verbes et notions privilégiés** : monter, baisser, saturation, condensation, ablation, migration, dérive, seuil, dégradation.

---

## Modèle de réponse en cinq états

### État 1 — Régime nominal

L'installation fonctionne dans son domaine de conception. La température dans les conteneurs de déchets de haute activité est stable, par autour de $T_1 \approx 40\,^{\circ}\mathrm{C}$ à $60\,^{\circ}\mathrm{C}$, entretenue par la décroissance thermique des déchets et évacuée par la ventilation forcée du stockage. La pression dans les galeries est proche de la pression atmosphérique, $P_1 \approx 10^5\,\mathrm{Pa}$. Les filtres de la ventilation sont dans leur plage de fonctionnement ; leur perte de charge $\Delta P_f$ est inférieure au seuil d'alerte. Aucune alarme n'est active.

**Justification** : on décrit d'abord la référence. Sans état nominal, aucun écart ne peut être défini. On note des ordres de grandeur plausibles pour une telle installation, sans inventer de mesure d'un site réel.

---

### État 2 — Défaillance initiale : arrêt de la ventilation

La ventilation forcée s'arrête (panne électrique du circuit de service). La température dans la galerie principale commence à monter : $T$ passe de $T_1$ à $T_2 > T_1$. La puissance thermique résiduelle $P_{\text{therm}}$ des déchets, qui ne dépend ni de la ventilation ni de l'exploitant, continue d'être libérée. La pression $P$ augmente légèrement par dilatation des gaz et par émission continue des conteneurs. L'intégrité des filtres n'est pas encore en cause : ils ne sont plus traversés, mais pas dégradés.

**Justification** : c'est la rupture de l'équilibre thermique, analogue à la perte de refroidissement du chapitre. L'énergie s'accumule faute d'évacuation. On utilise un verbe d'état (« commence à monter ») et une inégalité simple, pas un qualificatif.

---

### État 3 — Saturation de la capacité d'absorption

Sans renouvellement, l'humidité relative dans la galerie augmente. À partir d'un certain moment, la condensation se produit sur les parois froides et sur les parois des conteneurs. La pression de vapeur saturante $P_{\text{sat}}(T)$, qui croît rapidement avec $T$ (loi de Clausius–Clapeyron), tend à rapprocher la pression totale de $P_{\text{sat}}$. Les filtres, s'ils sont de nouveau sollicités par une tentative de redémarrage partiel, voient leur perte de charge augmenter : dépassement possible du seuil $\Delta P_f > \Delta P_{f,\text{seuil}}$. La ventilation, si elle redémarre, fonctionne en régime dégradé.

**Justification** : on introduit un phénomène physique précis (condensation, pression saturante) plutôt qu'un adjectif. On peut écrire, pour la croissance de la pression de vapeur saturante :

$$P_{\text{sat}}(T) \propto \exp\!\left(-\frac{L_v}{R_v T}\right)$$

où $L_v$ est la chaleur latente de vaporisation et $R_v$ la constante spécifique de la vapeur d'eau. La température monte donc la pression de vapeur de façon exponentielle : c'est un mécanisme, pas une métaphore.

---

### État 4 — Dégradation de la première barrière physique

La température locale sur la paroi d'un conteneur dépasse le seuil de conception. Les joints de fermeture du conteneur subissent une contrainte thermique : dilatation différentielle entre le conteneur et son couvercle. Une dégradation locale des joints apparaît (fuite de conduction gazeuse). Des gaz issus de la matrice du déchet migrent vers la galerie. La concentration en espèces gazeuses dans la galerie augmente. Les filtres de traitement de l'air, s'ils sont en service, commencent à saturer : leur efficacité de rétention $\eta$ diminue quand la charge de particules augmente.

**Justification** : on reste sur des grandeurs physiques : température, dilatation, migration, efficacité de filtration. On peut exprimer la rétention par

$$\eta = 1 - \frac{C_{\text{aval}}}{C_{\text{amont}}}$$

où $C$ est la concentration en espèces à retenir. La chute de $\eta$ est une dégradation mesurable, non un drame.

---

### État 5 — Dégradation d'une barrière : atteinte au niveau de confinement interne

Malgré la mise en service de la ventilation de secours, la capacité d'évacuation thermique reste inférieure à la puissance résiduelle :

$$P_{\text{évac}} < P_{\text{therm}}$$

La température continue de monter. Les joints du conteneur dégradé sont hors spécification. La pression dans la galerie dépasse la consigne $P > P_{\text{cons}}$. La barrière d'étanchéité de la galerie (liner) est sollicitée au-delà de sa plage de conception. La fonction de filtration n'est plus assurée pour l'ensemble du débit d'air. L'état de l'installation est désormais **hors domaine de dimensionnement** ; une ligne de défense indépendante doit être sollicitée pour interrompre la séquence (cf. exercice 2).

**Justification** : l'exercice demande d'arriver à la « dégradation d'une barrière ». On le dit sans adjectif : on compare les puissances, on dépasse un seuil, on quitte le domaine de conception.

---

## Grille de lecture attendue (critères de correction)

| Critère | Ce qui est attendu | Ce qui est pénalisé |
|---|---|---|
| Cinq états | Exactement cinq, successifs et chronologiques | Quatre ou six états, sauts logiques |
| Paramètres physiques | $T$, $P$, $\Delta P_f$, $\eta$, $P_{\text{évac}}$ vs $P_{\text{therm}}$ | Aucune grandeur mesurable |
| Vocabulaire | Verbes d'état, seuils, inégalités | « explosion », « catastrophe », « inferno » |
| Anonymat | Aucun nom de site, de pays, d'époque | Nom propre ou indice géopolitique |
| Cohérence avec le chapitre | Perte d'évacuation de chaleur, dégradation de barrières successive | Séquence sans lien avec la physique décrite |

## Erreurs fréquentes

1. **Sensationnaliser** : remplacer « montée en température » par « surchauffe catastrophique ». Le chapitre punit ces mots.
2. **Oublier l'état nominal** : sans référence, impossible de parler de dégradation.
3. **Inventer des mesures réelles** : ce scénario est fictif ; les valeurs sont des ordres de grandeur de démonstration, pas des relevés.
4. **Mélanger barrières et causes** : l'état 5 décrit une barrière dégradée, pas « le coupable ».
5. **Négliger la puissance résiduelle** : dans le chapitre, la chaleur de désintégration ($\approx 7\,\%$ de la puissance nominale dans les premières minutes pour un réacteur) est le moteur de la séquence ; ici, c'est la décroissance thermique des déchets qui joue ce rôle, indépendamment de toute action humaine.

## Résultat final à retenir

Un scénario conforme est une **chaîne de cinq états physiques** : régime nominal → arrêt de l'évacuation thermique → saturation/condensation → dégradation locale d'un conteneur → franchissement d'un seuil de barrière. Chaque état se lit sur des instruments, pas sur des émotions.

### Exercice 2 — Repérer trois points où une barrière aurait pu agir

## Démarche attendue

L'exercice 2 s'appuie sur le scénario rédigé à l'exercice 1 (stockage profond de déchets de haute activité, décrit en cinq états). La consigne demande d'identifier **trois moments précis** où une ligne de défense indépendante aurait interrompu la séquence, en précisant à chaque fois :

1. **Le point d'arrêt** dans la chronologie de l'incident.
2. **Le principe physique** (ou organisationnel) sur lequel repose la barrière.
3. **L'indépendance** vis-à-vis de la défaillance initiale.

Le chapitre insiste : une barrière efficace n'est pas un ajout d'ingéniosité *après coup*, mais une fonction déjà présente qui n'a pas été sollicitée, ou qui a été neutralisée par une **cause commune**. La bonne réponse déplace donc l'attention du « qui a fauté » vers le « où le système aurait pu résister ».

---

## Scénario de référence (rappel de l'exercice 1)

On suppose le scénario suivant, rédigé sans nom de site ni terme dramatique :

- **État 1 — Nominal.** Colis de déchets vitrifiés entreposés dans des alvéoles creusées dans la couche géologique. Ventilation mécanique active, filtres à haute efficacité en service, température et pression surveillées en continu.
- **État 2 — Perte de ventilation.** Une panne électrique prolongée interrompt les ventilateurs mécaniques assurant le balayage d'air des alvéoles.
- **État 3 — Montée en température.** La chaleur de désintégration résiduelle des colis n'est plus évacuée ; la température de l'air de l'alvéole monte lentement.
- **État 4 — Dégradation des filtres.** La condensation et la corrosion thermique altèrent l'intégrité des filtres en amont.
- **État 5 — Migration.** Des aérosols et gaz résiduels migrent vers la galerie de service.

---

## Exemple de réponse modèle — trois barrières indépendantes

### Barrière 1 — Convection naturelle par cheminée thermique (barrière passive)

**Moment d'intervention :** entre l'état 2 (perte des ventilateurs) et l'état 3 (montée en température).

**Principe physique :** la poussée d'Archimède dans un fluide chauffé crée un tirage naturel. La différence de pression motrice s'écrit, en première approximation :

$$\Delta P \simeq \rho\, g\, h\, \frac{\Delta T}{T_{\text{amb}}}$$

où $\rho$ est la masse volumique de l'air, $g$ l'accélération de pesanteur, $h$ la hauteur de la cheminée reliant l'alvéole à la surface, et $\Delta T$ l'écart de température entre l'air de l'alvéole et l'extérieur. Dès que l'alvéole s'échauffe, le tirage s'établit **sans aucune source d'énergie externe** et évacue la chaleur résiduelle vers un échangeur atmosphérique passif.

**Indépendance :** cette barrière ne dépend ni du réseau électrique (en panne à l'état 2), ni d'un opérateur, ni d'un capteur. Elle repose uniquement sur la gravité et la différence de densité de l'air — deux lois fondamentales insensibles à la défaillance initiale.

---

### Barrière 2 — Barrière géologique et surconteneur (barrière mécanique passive)

**Moment d'intervention :** entre l'état 4 (dégradation des filtres) et l'état 5 (migration vers la galerie).

**Principe physique :** chaque colis est enfermé dans un surconteneur en alliage résistant à la corrosion, lui-même placé dans une couche d'argile à très faible perméabilité ($k \sim 10^{-12}\,\text{m·s}^{-1}$). Même en cas de rupture des filtres et de la ventilation, le transport des espèces radioactives vers la biosphère est limité par **diffusion moléculaire** à travers la barrière argileuse, sur des échelles de temps de l'ordre du millier d'années.

**Indépendance :** cette barrière est purement matérielle et géométrique. Elle ne dépend ni de l'état des filtres (défaillants à l'état 4), ni d'une alarme, ni d'une action humaine. Elle existait avant l'incident et continue d'agir après.

---

### Barrière 3 — Procédure d'inspection périodique des joints d'alvéole (barrière organisationnelle)

**Moment d'intervention :** en amont de l'état 2, pendant la phase nominale.

**Principe :** une procédure planifiée impose, à intervalle fixe, le comptage des outils, la vérification visuelle des joints et la consignation datée de chaque inspection dans un registre indépendant du système de contrôle-commande. Un joint dégradé ou un capteur saturé est ainsi détecté **avant** qu'il ne contribue à une séquence d'incident.

**Indépendance :** cette barrière ne dépend d'aucun capteur, d'aucune alarme, d'aucune alimentation électrique. Elle dépend uniquement d'une organisation qui prend le temps de vérifier. Comme l'écrit le chapitre : *« Une procédure de comptage des outils, aussi humble soit-elle, ne dépend d'aucun capteur du tout : elle dépend d'une organisation qui prend le temps de vérifier. »*

---

## Critères d'une bonne réponse

- Les trois barrières couvrent au moins **deux natures différentes** (passive, mécanique, organisationnelle) pour illustrer la diversité exigée par la défense en profondeur.
- Chaque barrière est explicitement reliée à un **état précis** du scénario de l'exercice 1.
- L'indépendance est argumentée en citant ce dont la barrière **ne dépend pas** (électricité, opérateur, capteur, alarme).
- Les verbes employés sont des verbes d'état ou de processus (*diffuser, condenser, migrer, s'établir*), jamais des termes dramatiques (*exploser, s'effondrer, ravager*).
- Aucun nom propre de site n'apparaît.

---

## Erreurs fréquentes

1. **Confondre redondance et indépendance.** Proposer « trois pompes de secours identiques » ne constitue pas trois barrières indépendantes : elles partagent la même cause commune (panne électrique, inondation du local). Le chapitre insiste : l'indépendance exige la *diversité* et la *séparation*.
2. **Proposer une barrière qui dépend de l'action humaine sous stress.** La dernière ligne de défense ne doit jamais reposer sur un opérateur fatigué ni sur un réseau électrique intact ; elle doit reposer sur des lois fondamentales (gravité, convection, condensation).
3. **Oublier les barrières organisationnelles.** Une procédure humble (comptage d'outils, registre d'inspection) est souvent la barrière la plus robuste, car elle ne dépend d'aucun composant technique.
4. **Négliger la séparation géographique.** Deux barrières situées dans le même local (même galerie, même nappe de câbles) peuvent être neutralisées simultanément par un incendie ou une inondation locale.
5. **Attribuer la défaillance à un opérateur plutôt qu'à une physique.** L'exercice demande de « redescendre vers une physique », non de remonter vers une intention ou une faute.

## Chapitre 16 — Démanteler, assainir, transmettre

### Exercice 1 — Élaboration d'un plan de démantèlement fictif en six phases

**Critères d'une bonne réponse :**
- Respect de la logique soustractive (du plus mobile et contaminé au plus fixe et activé).
- Prise en compte de la radioprotection (ventilation en dépression, travail sous eau).
- Cohérence entre les opérations décrites et la nature des déchets générés.

**Exemple de réponse modèle :**

**Phase 1 : Assainissement des circuits fluides et des effluents**
1. **Objectif** : Éliminer les sources mobiles de radioactivité et les risques chimiques.
2. **Systèmes concernés** : Circuit primaire, circuits auxiliaires, bâches d'effluents, systèmes de traitement des eaux.
3. **Risque dominant** : Contamination interne et externe par des liquides ou aérosols, risque chimique.
4. **Déchets générés** : Effluents liquides (traités et concentrés), résines échangeuses d'ions usées (FMA-VC).

**Phase 2 : Décontamination chimique des circuits**
1. **Objectif** : Dissoudre la magnétite et les dépôts de surface pour abaisser le débit de dose ambiant.
2. **Systèmes concernés** : Tuyauteries primaires, pompes, échangeurs.
3. **Risque dominant** : Exposition aux produits chimiques corrosifs, génération d'aérosols contaminés.
4. **Déchets générés** : Effluents liquides secondaires, boues de décontamination.

**Phase 3 : Démantèlement des internes de cuve et équipements mobiles**
1. **Objectif** : Vider la cuve du réacteur de ses structures internes.
2. **Systèmes concernés** : Internes de cuve, pompes primaires.
3. **Risque dominant** : Forte exposition externe (opérations réalisées sous eau), risque de manutention sous-marine.
4. **Déchets générés** : Déchets métalliques de Moyenne Activité (MA) ou FMA-VC.

**Phase 4 : Découpe et évacuation de la cuve**
1. **Objectif** : Fragmenter et extraire le composant le plus massif et activé.
2. **Systèmes concernés** : Cuve en acier inoxydable.
3. **Risque dominant** : Dispersion de fumées métalliques contaminées (nécessite cascades de filtration et dépression dynamique).
4. **Déchets générés** : Ferrailles activées (FMA-VC voire MA-VL), filtres THE usagés.

**Phase 5 : Démantèlement du génie civil et assainissement des sols**
1. **Objectif** : Démolir les structures en béton, scarifier les sols.
2. **Systèmes concernés** : Bouclier biologique, bâtiment réacteur, dalles.
3. **Risque dominant** : Inhalation de poussières de béton, risques industriels de démolition.
4. **Déchets générés** : Gravats de béton (TFA pour la majorité, FMA-VC pour les zones activées).

**Phase 6 : Caractérisation finale et déclassement**
1. **Objectif** : Vérifier l'absence de contamination résiduelle et obtenir le décret de déclassement.
2. **Systèmes concernés** : Ensemble du site, sols, structures résiduelles.
3. **Risque dominant** : Risque industriel classique, aucun risque radiologique majeur.
4. **Déchets générés** : Déchets conventionnels, très faibles quantités de TFA résiduels.

### Exercice 3 — Rédaction d'une note de cadrage sans promesse de coût garanti

**Critères d'une bonne réponse :**
- Structure de note administrative claire (objet, contexte, analyse, recommandations).
- Explication vulgarisée mais rigoureuse du taux d'actualisation.
- Calcul exact des valeurs présentes pour les deux taux.
- Présence **impérative** et explicite de la clause de non-garantie (disclaimer).
- Ton professionnel, éthique et transparent.

**Exemple de réponse modèle :**

**NOTE DE CADRAGE**
**À l'attention du Ministère de l'Énergie**
**Objet :** Mécanismes de provisionnement pour le démantèlement de la flotte de réacteurs et gouvernance des fonds dédiés.

**1. Contexte et mécanisme du taux d'actualisation**
Le démantèlement de notre parc nucléaire représente un passif futur certain mais différé dans le temps. Pour respecter le principe du pollueur-payeur, les exploitants doivent constituer des provisions dès aujourd'hui. Le mécanisme financier utilisé est l'actualisation : il permet de déterminer la Valeur Présente (VP) d'un coût futur, en postulant que l'argent placé aujourd'hui générera des intérêts composés. Plus le taux d'actualisation est élevé, plus la somme à provisionner aujourd'hui est faible.

**2. Illustration par le calcul**
Prenons l'hypothèse d'un coût de démantèlement estimé à $C = 10$ milliards d'euros, payable dans $t = 40$ ans. La valeur présente $VP$ se calcule par la formule :
$$VP = \frac{C}{(1 + r)^t}$$
- **Scénario A (Taux de 3 %) :**
$$VP_{3\%} = \frac{10}{(1,03)^{40}} \approx \frac{10}{3,262} \approx 3,066 \text{ milliards d'euros}$$
- **Scénario B (Taux de 5 %) :**
$$VP_{5\%} = \frac{10}{(1,05)^{40}} \approx \frac{10}{7,040} \approx 1,420 \text{ milliards d'euros}$$
*Analyse :* Passer de 3 % à 5 % divise par plus de deux l'effort d'épargne immédiat, mais double l'exposition au risque de défaut si les marchés ne délivrent pas ce rendement sur 40 ans.

**3. Recommandations de gouvernance**
- **Ségrégation stricte des actifs :** Les fonds doivent être placés sur des comptes indépendants du bilan d'exploitation courant, inaccessibles aux créanciers en cas de faillite.
- **Stress-tests réguliers :** Réévaluer tous les 5 ans le passif en intégrant les retours d'expérience des chantiers en cours et simuler des scénarios de crise des marchés.

**4. Avertissement et limites de l'exercice (Clause de non-garantie)**
*Il est impératif de stipuler que les projections financières et les calculs d'actualisation présentés dans cette note sont des modèles théoriques à visée strictement pédagogique et informative. Ils ne constituent en aucun cas une garantie de rendement, un conseil en investissement personnalisé, ni une certitude budgétaire pour l'État. Les coûts réels du démantèlement nucléaire sont soumis à des aléas technologiques, réglementaires et géopolitiques futurs imprévisibles, et les rendements des marchés financiers sur un demi-siècle ne peuvent être présumés stables. Toute décision de politique publique doit intégrer cette incertitude structurelle.*

## Chapitre 17 — La fusion et le critère de Lawson

### Exercice 1 — Comparaison de scénarios de confinement

## Corrigé de l'exercice 1

### Étape 1 : Rappel de la grandeur à calculer

Le **triple produit de Lawson** est :

$$n \cdot \tau_E \cdot T$$

Ses unités, en utilisant $n$ en $\text{m}^{-3}$, $\tau_E$ en $\text{s}$ et $T$ en $\text{keV}$, sont $\text{keV} \cdot \text{s} \cdot \text{m}^{-3}$, exactement les unités du seuil donné : $3 \times 10^{21} \text{ keV} \cdot \text{s} \cdot \text{m}^{-3}$. Aucune conversion d'unité n'est nécessaire : les températures sont déjà exprimées en keV, comme le veut la convention du chapitre.

### Étape 2 : Scénario A (tokamak avancé)

Données : $n = 1,5 \times 10^{20} \text{ m}^{-3}$, $\tau_E = 3,0 \text{ s}$, $T = 15 \text{ keV}$.

$$n \tau_E T = (1,5 \times 10^{20}) \times 3{,}0 \times 15$$

On calcule d'abord les facteurs numériques : $1{,}5 \times 3{,}0 \times 15 = 67{,}5$.

Puis la puissance de 10 : $10^{20} \times 1 = 10^{20}$.

Donc :

$$n \tau_E T = 67{,}5 \times 10^{20} = 6{,}75 \times 10^{21} \text{ keV} \cdot \text{s} \cdot \text{m}^{-3}$$

**Comparaison au seuil :**

$$6{,}75 \times 10^{21} \geq 3 \times 10^{21} \quad \checkmark$$

Le scénario A franchit le seuil, avec un facteur $\frac{6{,}75}{3} = 2{,}25$, soit environ 2,2 fois le seuil.

### Étape 3 : Scénario B (compression inertielle par faisceaux d'ions)

Données : $n = 5{,}0 \times 10^{31} \text{ m}^{-3}$, $\tau_E = 2{,}0 \times 10^{-11} \text{ s}$, $T = 10 \text{ keV}$.

$$n \tau_E T = (5{,}0 \times 10^{31}) \times (2{,}0 \times 10^{-11}) \times 10$$

Facteurs numériques : $5{,}0 \times 2{,}0 \times 10 = 100$.

Puissances de 10 : $10^{31} \times 10^{-11} = 10^{20}$.

Donc :

$$n \tau_E T = 100 \times 10^{20} = 1{,}0 \times 10^{22} \text{ keV} \cdot \text{s} \cdot \text{m}^{-3}$$

**Comparaison au seuil :**

$$1{,}0 \times 10^{22} \geq 3 \times 10^{21} \quad \checkmark$$

Le scénario B franchit aussi le seuil, avec un facteur $\frac{1{,}0 \times 10^{22}}{3 \times 10^{21}} \approx 3{,}3$, soit environ 3,3 fois le seuil.

### Étape 4 : Réponse à la question de synthèse

**Résultats finaux :**

| Scénario | $n\tau_E T$ (keV·s·m⁻³) | Seuil $3\times10^{21}$ ? | Marge |
|---|---|---|---|
| A (tokamak) | $6{,}75 \times 10^{21}$ | Franchi | ×2,25 |
| B (inertiel) | $1{,}0 \times 10^{22}$ | Franchi | ×3,3 |

**Les deux scénarios franchissent le seuil de Lawson.**

**Ce que nous apprend cette comparaison :** le seuil $n\tau_E T$ n'impose aucune voie unique. On peut y parvenir de deux manières radicalement opposées :

- **Confinement magnétique (A)** : densité modeste ($\sim 10^{20} \text{ m}^{-3}$, comparable aux ordres de grandeur du chapitre) compensée par un temps de confinement long (quelques secondes).
- **Confinement inertiel (B)** : densité extrême ($\sim 10^{31} \text{ m}^{-3}$, des centaines de fois la densité du plomb solide) compensée par un temps de confinement infinitésimal ($\sim 10^{-11}$ s, le temps de traversée de l'onde de choc).

Le triple produit est donc un **arbitre impartial** : ce qui compte, c'est le produit final, pas la manière dont chacun des trois facteurs y contribue. Une faible densité exige un long confinement ; un temps de confinement minuscule exige une densité colossale. C'est précisément la flexibilité physique décrite dans le chapitre.

**Erreurs fréquentes :**
- Oublier de multiplier par $T$ et ne calculer que $n\tau_E$.
- Mal gérer les puissances de 10 dans le scénario B ($10^{31} \times 10^{-11} = 10^{20}$, pas $10^{42}$ ni $10^{22}$).
- Comparer le résultat à un mauvais seuil, ou exprimer $T$ en kelvins alors que le seuil est donné en keV.
- Conclure que « plus grand est toujours mieux » sans remarquer que les deux scénarios dépassent le seuil malgré des ordres de grandeur de $n$ et $\tau_E$ opposés.

### Exercice 2 — L'illusion du rendement

## Corrigé de l'exercice 2

### Étape 1 : Distinguer $Q_{plasma}$ et gain global (ingénierial)

D'après le chapitre, ces deux grandeurs ne mesurent pas la même chose :

**Le gain scientifique du plasma :**

$$Q_{plasma} = \frac{P_{fusion}}{P_{chauffage\ injecté\ dans\ le\ plasma}}$$

Ici, $Q_{plasma} = 1{,}2 > 1$ : c'est le *breakeven* scientifique. Le plasma produit légèrement plus d'énergie de fusion que l'énergie des micro-ondes injectées pour le maintenir chaud. C'est une démonstration physique, **pas** un bilan de centrale.

**Le gain d'ingénierie / bilan mural (wall-plug) :**

$$Q_{eng} = \frac{P_{électrique\ utile\ produite}}{P_{électrique\ totale\ prélevée\ sur\ le\ réseau}}$$

Il faut y intégrer **tous** les auxiliaires (aimants, cryogénie, pompes à vide, refroidissement, traitement du tritium) et **toutes** les étapes de conversion (captage de la chaleur, rendement des turbines), conformément à la leçon du chapitre sur « l'illusion du bilan mural ».

La confusion de l'article consiste à faire passer $Q_{plasma} = 1{,}2$ pour « l'électricité gratuite », alors que ce coefficient ignore la facture globale.

### Étape 2 : Puissance électrique réellement produite

Le réacteur génère $P_{fusion} = 40 \text{ MW}$ de chaleur de fusion. Seule une partie est captée :

$$P_{captée} = 15 \text{ MW}$$

(les $40 - 15 = 25 \text{ MW}$ restants ne sont pas convertis dans ce scénario : pertes, auto-chauffage alpha non récupéré, etc.).

Cette puissance thermique alimente une turbine au rendement thermodynamique $\eta = 35\% = 0{,}35$ :

$$P_{électrique} = \eta \times P_{captée} = 0{,}35 \times 15 \text{ MW}$$

$$\boxed{P_{électrique} = 5{,}25 \text{ MW}}

### Étape 3 : Puissance nette de l'installation

Les auxiliaires consomment en continu :

$$P_{auxiliaires} = 50 \text{ MW}$$

La puissance électrique nette envoyée (ou retirée) du réseau est :

$$P_{net} = P_{électrique} - P_{auxiliaires} = 5{,}25 - 50$$

$$\boxed{P_{net} = -44{,}75 \text{ MW}}$$

**Le signe est négatif :** l'installation est **déficitaire de 44,75 MW**. Elle prélève bien plus sur le réseau qu'elle n'en renvoie.

### Étape 4 : L'article a-t-il raison ?

**Non, l'article a tort sur les deux points.**

1. **Ni gratuite ni excédentaire :** le bilan électrique net est négatif ($-44{,}75 \text{ MW}$). Il faudrait capter toute la chaleur de fusion et disposer d'auxiliaires bien moins gourmands pour seulement approcher le bilan nul.
2. **Le chiffre $Q = 1{,}2$ est hors sujet pour la conclusion de l'article :** il ne concerne que le plasma. En dimensionnant le $Q_{eng}$ approximatif sur la seule chaîne chauffage plasma :

$$P_{chauffage\ plasma} = \frac{P_{fusion}}{Q_{plasma}} = \frac{40}{1{,}2} \approx 33{,}3 \text{ MW}$$

mais même en ne retenant que le chauffage plasma comme charge, la centrale ne produit que $5{,}25 \text{ MW}$ électriques : le bilan reste très négatif. Le chapitre insiste justement sur ce point : avec un rendement thermique de l'ordre de 40 %, il faut une puissance de fusion brute largement supérieure à la puissance des auxiliaires pour qu'un seul watt net soit envoyé sur le réseau.

**Conclusion :** le titre de l'article commet l'erreur classique confondue dans le chapitre : faire d'un $Q_{plasma}$ légèrement supérieur à 1 la preuve d'une rentabilité industrielle. La démonstration scientifique ($Q_{plasma} > 1$) et la viabilité commerciale ($Q_{eng} > 1$, puis rentabilité économique) sont deux étapes radicalement différentes.

**Erreurs fréquentes :** confondre $Q_{plasma}$ et $Q_{eng}$ ; oublier le rendement de la turbine ($\times 0{,}35$) ; ne retenir que 15 MW au lieu des 40 MW de chaleur de fusion ; calculer $40 \times 0{,}35$ en oubliant que seule une fraction est captée ; conclure à un bilan positif alors que $5{,}25 < 50$.

### Exercice 3 — Classification des concepts

## Corrigé de l'exercice 3

### Méthode

Pour chaque affirmation, on confronte le texte du chapitre à la définition des trois catégories :

- **Établi** : démontré expérimentalement et validé par les pairs.
- **En développement** : faisable sur le papier, prototypes en cours, mais verrous majeurs restants.
- **Spéculatif** : hypothèses non vérifiées ou technologies inexistantes à ce jour.

---

### 1. « Pic de section efficace D-T autour de 65 keV dans le centre de masse »

**Classification : Établi**

**Justification :** le chapitre présente ce pic de résonance comme un fait établi de la physique nucléaire : « La section efficace de la réaction D-T présente un pic de réonance immense à une énergie relativement “basse” (environ 65 keV dans le centre de masse, ce qui correspond à une température de plasma d'environ 10 à 20 keV). » Il s'agit d'une propriété mesurée de la réaction nucléaire elle-même, indépendante de toute machine de confinement. C'est précisément cette donnée expérimentale qui justifie le choix pragmatique du D-T comme « voie royale » des premiers réacteurs. Aucun verrou technologique n'est en jeu : la section efficace existe et est connue.

---

### 2. « Réacteur commercial p-B11 connecté au réseau, en régime continu »

**Classification : Spéculatif**

**Justification :** le chapitre décrit le p-B11 comme « le rêve anéutronique ultime », mais dresse un triple obstacle non résolu : (i) température exigée « vertigineuse » (plus de 100 keV) ; (ii) pertes par *Bremsstrahlung* si importantes que « le plasma risque de s'éteindre de lui-même avant même d'atteindre l'ignition » ; (iii) maîtrise du confinement et des pertes radiatives qui « dépasse nos capacités actuelles ». De plus, le régime continu figure explicitement parmi « ce qui reste à faire » même pour le D-T (le régime permanent reste un verrou majeur). Un réacteur commercial p-B11 connecté au réseau n'existe donc pas, n'a pas de prototype démontrant ces conditions, et repose sur des hypothèses non vérifiées : c'est le cas typique du **spéculatif**.

---

### 3. « Couverture fertile au lithium-6 pour régénérer le tritium avec les neutrons de 14,1 MeV »

**Classification : En développement**

**Justification :** le principe est physiquement solide et retenu comme « la voie privilégiée » du chapitre : entourer le plasma de lithium-6, où les neutrons de 14,1 MeV engendrent du tritium — c'est la voie retenue pour la couverture tritigène d'ITER et des concepts de réacteurs. C'est « faisable sur le papier », la physique neutronique est comprise. Mais le chapitre est explicite sur les verrous restants : « aucun réacteur n'a démontré un cycle complet autosuffisant », le TBR $> 1{,}05$ est « un objectif d'ingénierie, pas une valeur mesurée », et ses prédictions comportent des incertitudes (données nucléaires, géométrie, enrichissement, pertes, inventaire). Le prototype reste donc en cours de développement, avec des verrous majeurs : c'est le cas typique de **en développement**.

---

### Tableau récapitulatif

| Affirmation | Catégorie | Mot-clé dans le chapitre |
|---|---|---|
| 1. Pic de résonance D-T à ~65 keV | **Établi** | fait physique mesuré, base du choix du D-T |
| 2. Réacteur commercial p-B11 en régime continu | **Spéculatif** | « dépasse nos capacités actuelles », Bremsstrahlung fatale |
| 3. Couverture lithium-6 pour le tritium | **En développement** | « aucun réacteur n'a démontré un cycle complet autosuffisant » |

**Erreurs fréquentes :** classer l'affirmation 3 comme « Établi » au motif que la réaction $^{6}\text{Li} + n \rightarrow {}^{4}\text{He} + {}^{3}\text{H}$ est bien connue — la physique de la réaction est établie, mais la **démonstration d'un cycle tritium autosuffisant en réacteur** ne l'est pas ; classer l'affirmation 2 comme « En développement » alors qu'aucun prototype p-B11 ne franchit les conditions de température et de pertes radiatives requises.

## Chapitre 18 — Confinement magnétique : tenir un plasma sans toucher

### Exercice 1 — La giration magnétique

### Corrigé détaillé

**Objectif** : Visualiser le mouvement hélicoïdal et comprendre l'effet de la masse et de la charge sur le rayon de Larmor.

**1. Le cadre physique**
Dans un champ magnétique uniforme $\vec{B}$ (représenté par l'axe horizontal), une particule chargée possède une vitesse $\vec{v}$ qui se décompose en :
- Une composante parallèle $v_{\parallel}$ (constante, le long de l'axe).
- Une composante perpendiculaire $v_{\perp}$ (responsable de la rotation).
La combinaison des deux crée une trajectoire en **hélice** (spirale).

**2. Le rayon de Larmor ($r_L$)**
La formule du rayon de giration est :
$$r_L = \frac{m v_{\perp}}{|q| B}$$
- **Pour l'électron ($e^-$)** : Sa masse $m_e$ est très faible. Le texte précise que son rayon est "minuscule" (fraction de millimètre). Sur le dessin, la spirale doit être très serrée, presque collée à la ligne de champ.
- **Pour l'ion deutérium ($D^+$)** : Sa masse est environ 3670 fois supérieure à celle de l'électron. Son rayon est donc beaucoup plus grand (quelques millimètres). Sur le dessin, la spirale doit être large et ample.

**3. Le sens de rotation**
La force de Lorentz $\vec{F} = q(\vec{v} \times \vec{B})$ dépend du signe de la charge $q$.
- L'électron (négatif) et l'ion (positif) doivent tourner en **sens opposés** autour de l'axe.

---
**Description du schéma attendu (Résultat final) :**
1.  Tracez une ligne horizontale fléchée représentant $\vec{B}$.
2.  Dessinez une **spirale très fine et serrée** autour de cette ligne pour l'électron.
3.  Dessinez une **spirale large** autour de la même ligne pour l'ion.
4.  Ajoutez des flèches courbes sur les spires pour montrer que l'électron tourne, par exemple, dans le sens horaire, tandis que l'ion tourne dans le sens anti-horaire.

### Exercice 2 — L'insuffisance du tore simple

## Corrigé de l'exercice 2 — Pourquoi un champ purement toroïdal perd le confinement

### 1. Rappel du point de départ : la géométrie du tore

Le tore est une chambre à vide en forme de beignet. Dans un champ **purement toroïdal**, les lignes de champ magnétique forment de simples cercles concentriques autour de l'axe central de la machine : elles ne quittent jamais le plan horizontal où elles sont tracées, et elles ne se « croisent » jamais.

On note :

- $B$ l'intensité du champ magnétique toroïdal ;
- $r$ la distance à l'axe central du tore (le « petit rayon » variable, à ne pas confondre avec le grand rayon $R$ du tore) ;
- $
abla B$ le gradient du champ magnétique, c'est-à-dire la direction et le taux de variation de $B$ dans l'espace.

---

### 2. Étape obligatoire : le gradient de champ entre l'intérieur et l'extérieur du tore

**Justification géométrique.** Dans un tore, la longueur du cercle de champ situé à la distance $r$ de l'axe est :

$$L(r) = 2\pi r$$

Le périmètre du cercle intérieur (petit $r$, côté « proche de l'axe central ») est donc **plus court** que le périmètre du cercle extérieur (grand $r$). Or les lignes de champ doivent se refermer sur elles-mêmes : elles sont **plus tassées, plus denses, à l'intérieur qu'à l'extérieur**.

**Conséquence :** le champ est **plus fort du côté intérieur du tore et plus faible du côté extérieur**. Symboliquement :

$$B_{\text{intérieur}} > B_{\text{extérieur}}, \qquad \frac{\partial B}{\partial r} < 0$$

C'est ce que l'on appelle le **gradient de champ magnétique** ($\nabla B$). Ce gradient est inhérent à la forme toroïdale : on ne peut pas l'éliminer dans un tore simple.

---

### 3. Étape suivante : les dérives (grad-B et courbure)

Rappel : la particule tourne autour de la ligne de champ selon un rayon de Larmor

$$r_L = \frac{m v_\perp}{|q| B}$$

où $m$ est la masse, $v_\perp$ la vitesse perpendiculaire au champ et $|q|$ la valeur absolue de la charge.

**Mécanisme de la dérive grad-B.** Quand la particule giratoire passe dans la zone de champ **fort** (intérieur du tore), $r_L$ **diminue** ; quand elle passe dans la zone de champ **faible** (extérieur), $r_L$ **augmente**. Cette asymétrie microscopique, répétée des milliards de fois par seconde, se traduit par une **translation macroscopique de la particule, perpendiculaire au champ $B$ et au gradient $\nabla B$** : c'est la **dérive grad-B**.

**Ajout : la dérive de courbure.** Les lignes de champ étant des cercles (courbes), elles imposent aux particules qui les suivent une force centrifuge, qui produit une dérive supplémentaire, dite **dérive de courbure**.

**Point crucial :** ces deux dérives **dépendent du signe de la charge électrique $q$**.

---

### 4. Étape décisive : la séparation des charges

Parce que les dérives grad-B et de courbure changent de sens avec le signe de la charge :

- les **ions**, chargés **positivement**, dérivent **vers le haut** du tore ;
- les **électrons**, chargés **négativement**, dérivent **vers le bas** du tore.

**Conséquence immédiate :** très rapidement, le **haut du tore se charge positivement** et le **bas du tore se charge négativement**. Un **champ électrique vertical $E$** apparaît donc au sein du plasma, entre le haut et le bas du tore.

---

### 5. Étape finale : la dérive $E \times B$, indépendante du signe de la charge

En présence **simultanée** d'un champ électrique $E$ et d'un champ magnétique $B$, les particules subissent la **dérive $E \times B$**, dont la vitesse s'écrit :

$$\vec{v}_{E \times B} = \frac{\vec{E} \times \vec{B}}{B^2}$$

**Pourquoi cette dérive est-elle commune à tous ?** Dans l'équation du mouvement, la charge $q$ multiplie à la fois la force électrique $q\vec{E}$ et la force de Lorentz $q\vec{v} \times \vec{B}$ ; elle se simplifie donc dans l'expression de la vitesse de dérive. Le résultat **ne dépend pas du signe de la charge** : ions et électrons, positifs ou négatifs, partent **dans la même direction**.

Dans la géométrie du tore, cette dérive unique et collective pousse **l'ensemble du plasma vers l'extérieur**, c'est-à-dire **contre la paroi externe de la chambre à vide**.

---

### 6. Conclusion : pourquoi le tore simple condamne le plasma

La chaîne logique complète est donc :

1. géométrie toroïdale $\Rightarrow$ lignes de champ plus denses à l'intérieur $\Rightarrow$ $B$ plus fort à l'intérieur, plus faible à l'extérieur ($\nabla B \neq 0$) ;
2. $\nabla B$ + courbure $\Rightarrow$ dérives grad-B et de courbure, **dépendantes du signe de la charge** ;
3. ions vers le haut, électrons vers le bas $\Rightarrow$ **séparation de charges** $\Rightarrow$ **champ électrique vertical** $E$ ;
4. $E$ et $B$ coexistants $\Rightarrow$ **dérive $E \times B$, indépendante du signe de la charge**, orientée vers l'extérieur ;
5. tout le plasma est ainsi poussé **contre la paroi externe**, où les particules se recombinent, se refroidissent et détruisent le confinement.

Le plasma s'échappe donc **en une fraction de milliseconde** : la bouteille fuit non par ses extrémités, mais **par son flanc extérieur**.

**En une phrase :** un champ purement toroïdal est incapable de confiner un plasma, car il crée un gradient de champ qui sépare verticalement les charges, laquelle séparation engendre un champ électrique dont la dérive $E \times B$ commune à toutes les particules les éjecte vers la paroi externe. Il manque une **torsion** — un champ poloïdal, donc un champ hélicoïdal — pour relier le haut et le bas du tore, court-circuiter la séparation de charges et annuler cette fuite.

---

### Exemple de réponse rédigée (modèle)

> Dans un tore simple, les lignes de champ toroïdal sont des cercles concentriques. Leur périmètre étant plus court à l'intérieur du tore ($L = 2\pi r$ avec $r$ plus petit), les lignes y sont plus denses : le champ magnétique est donc plus fort à l'intérieur et plus faible à l'extérieur, ce qui constitue un gradient de champ $\nabla B$. Une particule en giration voit son rayon de Larmor $r_L = m v_\perp/(|q|B)$ varier au cours de sa rotation : il est plus petit dans le champ fort, plus grand dans le champ faible. Cette asymétrie, associée à la courbure des lignes de champ, produit des dérives perpendiculaires au champ. Ces dérives dépendant du signe de la charge, les ions positifs dérivent vers le haut du tore et les électrons négatifs vers le bas : un champ électrique vertical apparaît. La dérive $E \times B$, elle, est indépendante du signe de la charge : ions et électrons sont tous poussés dans la même direction, vers l'extérieur du tore. Le plasma est alors projeté contre la paroi externe de la chambre à vide et perd son confinement en une fraction de milliseconde. Un champ purement toroïdal ne peut donc pas confiner un plasma : il faut une torsion (un champ poloïdal) pour empêcher cette séparation de charges fatale.

---

### Erreurs fréquentes à éviter

- **Inventer ou déformer une durée** : le chapitre indique que le plasma s'échappe **« en une fraction de milliseconde »**. Il ne faut écrire ni « quelques microsecondes », ni « quelques secondes » : ces affirmations sont incohérentes avec le texte et décalées d'environ deux ordres de grandeur par rapport à la valeur donnée.
- **Inverser le gradient** : dire que le champ est plus fort *à l'extérieur* est faux ; c'est l'inverse, parce que les lignes de champ sont plus tassées à l'intérieur ($B \sim 1/r$).
- **Confondre les deux types de dérives** : les dérives **grad-B** et de **courbure** dépendent du signe de la charge (elles *créent* la séparation de charges) ; la dérive **$E \times B$** n'en dépend pas (elle *déplace* le plasma entier).
- **Oublier l'étape du champ électrique vertical** : sans séparation des charges, pas de champ $E$, donc pas de dérive $E \times B$. Le raisonnement doit être enchaîné étape par étape.
- **Oublier la conclusion** : le problème n'est pas que le plasma sorte par les extrémités du tore (cela arriverait si les lignes étaient droites et ouvertes) ; ici les lignes sont fermées, c'est **le flanc extérieur** qui fuit.
- **Confondre $r$ et $R$** : $r$ est le petit rayon (distance à l'axe), $R$ le grand rayon du tore ; le gradient porte sur $r$.

### Exercice 3 — Le bilan des pertes

### Corrigé détaillé

Le confinement magnétique n'est jamais parfait. Voici trois mécanismes distincts par lesquels le plasma perd son énergie, classés de l'échelle microscopique à macroscopique.

**1. Le Rayonnement (Pertes radiatives)**
*   **Description** : Les particules chargées émettent de la lumière (photons) lorsqu'elles sont accélérées ou déviées. Cette énergie quitte définitivement le système.
*   **Détails** : On distingue le **Bremsstrahlung** (rayonnement de freinage dû aux collisions électrons-ions) et le rayonnement **synchrotron** (ou cyclotron, dû à la giration des électrons autour des lignes de champ). Ces pertes sont inévitables et dominent à très haute température.

**2. Le Transport Anormal (Turbulence)**
*   **Description** : C'est le mécanisme de perte dominant dans les réacteurs actuels. La chaleur ne diffuse pas lentement par collisions (théorie classique), mais s'échappe rapidement par **turbulence**.
*   **Détails** : Le plasma est le siège de micro-instabilités (tourbillons, ondes de dérive) qui mélangent le cœur chaud et le bord froid, agissant comme une convection géante qui transporte l'énergie vers les parois.

**3. Les Instabilités Macroscopiques (MHD)**
*   **Description** : Des événements violents qui dégradent brutalement le confinement ou éjectent de la matière.
*   **Détails** : Cela inclut les **disruptions** (effondrement total du courant plasma dans un tokamak, libérant une énergie colossale sur les parois) et les **ELMs** (Edge Localized Modes), qui sont des explosions périodiques en bordure de plasma, comparables à des éruptions solaires miniatures, érodant le divertor.

## Chapitre 20 — Le génie manquant : tritium, parois, couverture

### Exercice 1 — Bilan simplifié de tritium

## Exercice 1 — Bilan simplifié de tritium

### 1. Masse de tritium consommée en un an

**Données.** Puissance thermique du réacteur : $P_{\text{th}} = 500\ \text{MW} = 5{,}00\times 10^{8}\ \text{W}$, fonctionnant en continu pendant $\Delta t = 1\ \text{an} = 365\ \text{j} = 3{,}1536\times 10^{7}\ \text{s}$. Énergie libérée par réaction D–T : $E_{\text{r}} = 17{,}6\ \text{MeV} = 17{,}6\times 1{,}602\times 10^{-13}\ \text{J} = 2{,}819\times 10^{-12}\ \text{J}$. Masse molaire du tritium : $M_{\text{T}} = 3{,}016\ \text{g\,mol}^{-1}$. Nombre d'Avogadro : $N_{\text{A}} = 6{,}022\times 10^{23}\ \text{mol}^{-1}$.

**Énergie totale produite en un an :**
$$E_{\text{an}} = P_{\text{th}}\,\Delta t = 5{,}00\times 10^{8}\times 3{,}1536\times 10^{7} = 1{,}577\times 10^{16}\ \text{J}.$$

**Nombre de réactions (donc d'atomes de T consommés) :**
$$N_{\text{T}} = \frac{E_{\text{an}}}{E_{\text{r}}} = \frac{1{,}577\times 10^{16}}{2{,}819\times 10^{-12}} = 5{,}59\times 10^{27}\ \text{atomes}.$$

**Masse de tritium consommée :**
$$m_{\text{cons}} = \frac{N_{\text{T}}\,M_{\text{T}}}{N_{\text{A}}} = \frac{5{,}59\times 10^{27}\times 3{,}016}{6{,}022\times 10^{23}} \simeq 2{,}80\times 10^{4}\ \text{g} = \boxed{28{,}0\ \text{kg/an}}.$$

**Vérification d'ordre de grandeur.** Ramenée à une puissance électrique de $1\ \text{GW}_{\text{e}}$ avec un rendement thermique de $35\ \%$ (soit $P_{\text{th}}\approx 2{,}86\ \text{GW}_{\text{th}}$), cette valeur deviendrait $\approx 160\ \text{kg/an}$, ce qui dépasse la fourchette de $50$ à $100\ \text{kg/an}$ citée dans le chapitre pour $1\ \text{GW}_{\text{e}}$. L'écart ne peut pas être expliqué par les pertes de traitement, qui *augmentent* la consommation apparente et non la diminuent. Il s'explique par le fait que le chapitre fait implicitement référence à des réacteurs de plus grande puissance thermique ($\sim 2$–$3\ \text{GW}_{\text{th}}$) avec des rendements et des facteurs de charge optimisés, tandis que notre exercice est volontairement simplifié (burn fraction supposée unitaire, puissance modeste). Le résultat de $28{,}0\ \text{kg}$ reste cohérent pour le cas particulier étudié ici ($500\ \text{MW}_{\text{th}}$).

---

### 2. Production annuelle avec un TBR de 1,08

$$m_{\text{prod}} = \text{TBR}\times m_{\text{cons}} = 1{,}08\times 28{,}0 = 30{,}2\ \text{kg/an}.$$

**Surproduction brute :**
$$\Delta m_{\text{brut}} = m_{\text{prod}} - m_{\text{cons}} = 30{,}2 - 28{,}0 = 2{,}24\ \text{kg/an}.$$

---

### 3. Inventaire minimal à détenir en début d'année

Le temps moyen de traitement est $\tau = 30\ \text{j}$. Pendant ce délai, le réacteur consomme du tritium sans que la production fraîchement générée ne soit encore disponible : il faut donc un **stock tampon** couvrant au moins $30$ jours de consommation.

$$m_{\text{tampon}} = m_{\text{cons}}\times \frac{30}{365} = 28{,}0\times \frac{30}{365} \simeq 2{,}30\ \text{kg}.$$

Ce stock tampon subit lui-même la désintégration annuelle ($5{,}5\ \%$ par an). Pour qu'il en reste $2{,}30\ \text{kg}$ utilisables après prise en compte de cette perte, l'inventaire minimal en début d'année vaut :
$$\boxed{I_{\min} = \frac{m_{\text{tampon}}}{1 - 0{,}055} = \frac{2{,}30}{0{,}945} \simeq 2{,}43\ \text{kg}.}$$

La perte annuelle par désintégration sur cet inventaire est :
$$m_{\text{dés}} = 0{,}055\times I_{\min} \simeq 0{,}055\times 2{,}43 \simeq 0{,}13\ \text{kg/an}.$$

---

### 4. Surplus disponible en fin d'année — distinction année 1 / régime établi

**En régime établi (année 2 et suivantes).** Une fois le cycle du tritium en régime permanent, la totalité de la production annuelle est livrée, et le bilan net s'écrit :
$$\Delta m_{\text{net}} = \Delta m_{\text{brut}} - m_{\text{dés}} = 2{,}24 - 0{,}13 \simeq \boxed{2{,}11\ \text{kg/an}}.$$

Ce surplus est effectivement disponible pour constituer l'inventaire de démarrage d'un réacteur jumeau.

**En première année (démarrage à froid).** Le décalage de $30\ \text{j}$ imposé par le temps de traitement n'est pas neutre la première année : pendant les $30$ premiers jours, le réacteur consomme sans recevoir de tritium fraîchement traité. La production *effectivement livrée* au cours de la première année civile ne correspond donc qu'à environ $335$ jours de production traitée :
$$m_{\text{prod,livré}}^{(1)} = m_{\text{prod}}\times \frac{335}{365} \simeq 30{,}2\times 0{,}918 \simeq 27{,}8\ \text{kg},$$
ce qui est *inférieur* à la consommation de $28{,}0\ \text{kg}$. La première année se solde donc par une légère consommation nette du stock initial ($\approx 0{,}2\ \text{kg}$ hors désintégration). Le surplus de $2{,}11\ \text{kg}$ ne devient disponible qu'à partir de la deuxième année, une fois le régime établi atteint. C'est une raison supplémentaire pour laquelle le TBR doit être strictement supérieur à $1$ : il faut à la fois compenser les pertes, la désintégration **et** le remplissage initial du cycle de traitement.

---

### 5. Sensibilité à une baisse du TBR de 1,08 à 1,03

Avec $\text{TBR} = 1{,}03$ :
$$m_{\text{prod}}' = 1{,}03\times 28{,}0 = 28{,}84\ \text{kg/an},\qquad \Delta m_{\text{brut}}' = 0{,}84\ \text{kg/an}.$$

L'inventaire tampon reste dimensionné par la consommation ($2{,}43\ \text{kg}$), donc la perte par désintégration reste $\approx 0{,}13\ \text{kg/an}$. Le surplus net devient :
$$\Delta m_{\text{net}}' = 0{,}84 - 0{,}13 \simeq \boxed{0{,}71\ \text{kg/an}}.$$

**Baisse relative :**
$$\frac{2{,}11 - 0{,}71}{2{,}11} \simeq 0{,}66 = \boxed{66\ \%}.$$

**Commentaire.** Une baisse de seulement $5$ points de TBR ($1{,}08 \to 1{,}03$, soit $\approx 5\ \%$) ampute le surplus net de $\approx 66\ \%$. La raison est purement arithmétique : le surplus est une *différence* entre deux grands nombres voisins, donc très sensible à toute variation du TBR. À $\text{TBR} = 1{,}005$, le surplus net deviendrait pratiquement nul, et à $\text{TBR} < 1{,}005$ le réacteur serait déficitaire. C'est exactement la « discipline impitoyable » évoquée dans le chapitre : la marge apparente de $5$ à $15\ \%$ sur le TBR n'est pas une marge confortable, mais le strict nécessaire pour couvrir désintégration, traitement, fuites par perméation et constitution du stock de démarrage du réacteur suivant.

### Exercice 2 — Chaîne énergétique du plasma au réseau

## Exercice 2 — Chaîne énergétique du plasma au réseau

### 1. Schéma de la chaîne énergétique (représentation textuelle)

```
┌─────────────────────────────────────────────────────────────┐
│           PUISSANCE DE FUSION DANS LE PLASMA                │
│                   P_fus = 2 000 MW                          │
└──────────────────────────┬──────────────────────────────────┘
                           │
            ┌──────────────┴──────────────┐
            │                             │
            ▼                             ▼
  ┌─────────────────┐         ┌───────────────────┐
  │ Puissance alpha │         │ Puissance neutrons│
  │  P_α = 400 MW   │         │  P_n = 1 600 MW   │
  │   (20 % de P)   │         │   (80 % de P)     │
  └────────┬────────┘         └─────────┬─────────┘
           │                            │
           ▼                            ▼
  Chauffage interne            ┌─────────────────┐
  du plasma (auto-             │   COUVERTURE    │
  entretien partiel)           │ (ralentissement,│
                               │  conversion en  │
                               │    chaleur)     │
                               └────────┬────────┘
                                        │
                                        ▼
                               ┌─────────────────┐
                               │ Chaleur extraite│
                               │  ~ 2 000 MW     │
                               └────────┬────────┘
                                        │
                    ┌───────────────────┬┘
                    │                   │
                    ▼                   ▼
        ┌───────────────────┐   ┌──────────────┐
        │ Conversion thermal│   │ Pertes therm.│
        │   η = 35 %        │   │  (rejet)     │
        │ → P_élec brute    │   │  ~1 300 MW   │
        │   = 700 MW        │   └──────────────┘
        └─────────┬─────────┘
                  │
                  ▼
        ┌───────────────────┐
        │ Consommations     │
        │ auxiliaires       │
        │ (cryogénie,       │
        │  chauffage,       │
        │  pompes,          │
        │  traitement T)    │
        │ → P_aux           │
        └─────────┬─────────┘
                  │
                  ▼
        ┌───────────────────┐
        │ PUISSANCE NETTE   │
        │ sur le réseau     │
        │ P_net = P_brute   │
        │      - P_aux      │
        └───────────────────┘
```

**Répartition de la puissance de fusion :**
- Réaction D-T : $D + T \to {}^4\text{He}\ (3{,}5\ \text{MeV}) + n\ (14{,}1\ \text{MeV})$
- Fraction alpha : $\frac{3{,}5}{17{,}6} \approx 20\ \%$
- Fraction neutrons : $\frac{14{,}1}{17{,}6} \approx 80\ \%$

$$P_\alpha = 0{,}20 \times 2\,000 = 400\ \text{MW}$$
$$P_n = 0{,}80 \times 2\,000 = 1\,600\ \text{MW}$$

---

### 2. Calcul avec Q plasma = 30

**Données :**
- $P_{\text{fus}} = 2\,000\ \text{MW}$
- $\eta = 35\ \%$
- Auxiliaires de base (hors chauffage) : $25\ \%$ de $P_{\text{fus}}$, soit $500\ \text{MW}$
- $Q_{\text{plasma}} = 30$

**Puissance de chauffage additionnel :**
$$P_{\text{chauf}} = \frac{P_{\text{fus}}}{Q} = \frac{2\,000}{30} \approx 67\ \text{MW}$$

*Note :* cette puissance est incluse dans les 500 MW d'auxiliaires (elle en constitue une partie). On considère ici que les 500 MW englobent l'ensemble des auxiliaires, chauffage compris.

**Puissance électrique brute :**
$$P_{\text{élec, brute}} = \eta \times P_{\text{fus}} = 0{,}35 \times 2\,000 = 700\ \text{MW}$$

**Puissance nette sur le réseau :**
$$P_{\text{nette}} = P_{\text{élec, brute}} - P_{\text{aux}} = 700 - 500 = 200\ \text{MW}$$

> **Résultat avec Q = 30 : la puissance nette injectée sur le réseau est $P_{\text{nette}} = 200\ \text{MW}$.**

---

### 3. Calcul avec Q plasma = 10

Le chauffage additionnel augmente significativement :
$$P_{\text{chauf}} = \frac{P_{\text{fus}}}{Q} = \frac{2\,000}{10} = 200\ \text{MW}$$

La différence par rapport au cas Q = 30 est :
$$\Delta P_{\text{chauf}} = 200 - 67 = 133\ \text{MW}$$

Cette puissance supplémentaire doit être fournie électriquement. Les auxiliaires totaux deviennent :
$$P_{\text{aux}} = 500 + 133 = 633\ \text{MW}$$

*Justification :* les auxiliaires hors chauffage restaient à $500 - 67 = 433\ \text{MW}$ (cryogénie, pompes, traitement du tritium, etc.). On ajoute le nouveau chauffage de 200 MW, ce qui donne $433 + 200 = 633\ \text{MW}$.

**Puissance nette sur le réseau :**
$$P_{\text{nette}} = 700 - 633 = 67\ \text{MW}$$

> **Résultat avec Q = 10 : la puissance nette injectée sur le réseau est $P_{\text{nette}} = 67\ \text{MW}$.**

---

### 4. Synthèse et commentaire

| Paramètre | Q = 30 | Q = 10 |
|-----------|--------|--------|
| Puissance de fusion | 2 000 MW | 2 000 MW |
| Chauffage additionnel | 67 MW | 200 MW |
| Auxiliaires totaux | 500 MW | 633 MW |
| Électricité brute | 700 MW | 700 MW |
| **Puissance nette** | **200 MW** | **67 MW** |

**Commentaire :**

Passer de Q = 30 à Q = 10 divise la puissance nette par environ 3 (de 200 MW à 67 MW), alors même que la puissance de fusion dans le plasma reste identique. Cela illustre un point central du chapitre : un Q plasma de 10, comme celui visé par ITER, est un accomplissement scientifique majeur mais ne suffit pas à produire de l'électricité nette de manière significative.

Avec Q = 10, les auxiliaires (633 MW) représentent 90 % de l'électricité brute (700 MW). La marge nette est si faible qu'elle ne laisse aucune room pour les arrêts de maintenance, les transitoires, ou les imprévus. Un réacteur à Q = 10 serait, en termes électriques, pratiquement à l'équilibre — voire déficitaire en tenant compte des périodes d'arrêt.

C'est pourquoi les études de réacteurs démo visent $Q \geq 30$, et idéalement un régime de *burning plasma* avancé où les particules alpha suffisent à entretenir le plasma (Q → ∞ en termes de chauffage externe). Ce n'est qu'à ces conditions que le bilan électrique global devient robuste et que la centrale peut injecter une puissance nette significative sur le réseau.

### Exercice 3 — Réécrire une promesse

## Exercice 3 — Réécrire une promesse

### Méthode (exercice ouvert)

L'exercice ne demande pas de commenter une annonce réelle (pas de marque, pas d'entreprise nommée), mais de construire une **réponse modèle** sur une annonce fictive générique, puis d'en dégager les critères d'une bonne copie. La démarche attendue est la suivante :

1. Formuler une promesse fictive, mais *crédible*, du type de celles que relaie la presse spécialisée.
2. La découper en six jalons vérifiables, dans l'ordre chronologique imposé par l'énoncé.
3. Pour chaque jalon : date annoncée, installation supposée le réaliser, état actuel du financement (acquis / partiel / inexistant), et distance à l'état de l'art.
4. Conclure sur la cohérence d'ensemble.

---

### Exemple de réponse modèle

**Annonce fictive retenue.** *« La société Aurora Fusion annonce la mise en service d'une centrale de fusion commerciale de 500 MW électriques raccordée au réseau en 2036. »*

| # | Jalon | Date annoncée (cohérente avec 2036) | Installation supposée | État du financement | État de l'art / distance |
|---|---|---|---|---|---|
| 1 | Plasma D–T avec $Q > 1$ | 2028 | Prototype interne de la société | Partiel (levée de fonds annoncée, pas de construction actée) | **Non démontré à ce jour (décembre 2026).** Le record en confinement magnétique D–T est $Q \approx 0{,}67$ obtenu sur JET en 1997, donc en dessous du seuil $Q>1$. ITER vise $Q\geq 10$, mais son premier plasma D–T n'est pas attendu avant le milieu des années 2030. Un jalon 2028 est donc en contradiction ouverte avec l'état de l'art. |
| 2 | TBR $> 1$ en conditions réelles | 2030 | Module de couverture fertile sur le prototype | Inexistant (aucun budget de couverture fertile dans le périmètre annoncé) | **Jamais démontré.** ITER n'aura qu'une couverture partiellement fertile, non destinée à l'autosuffisance. Aucun dispositif intégré n'a produit de tritium avec TBR $> 1$. Le jalon 2030 est incompatible avec le calendrier d'ITER et des DEMO. |
| 3 | Paroi tenant $20\ \text{dpa}$ | 2031 | Banc d'irradiation + première paroi du prototype | Inexistant (pas d'IFMIF-DIA encore en service à cette date) | **Non démontré.** Les aciers EUROFER et les composites SiC/SiC sont caractérisés jusqu'à quelques dpa, mais la source de neutrons $14\ \text{MeV}$ nécessaire (IFMIF-DIA) n'aura pas encore produit de campagnes longues en 2031 selon le calendrier actuel. |
| 4 | Bilan électrique net sur $24\ \text{h}$ | 2033 | Prototype intégré | Inexistant (le prototype n'existe pas en 2026, pas de terrain, pas d'autorisation) | **Non démontré.** Ce jalon exige que les jalons 1, 2 et 3 soient acquis, avec en sus un cycle thermodynamique complet et des auxiliaires intégrés. |
| 5 | Mise en service d'un prototype | 2034 | Prototype de démonstration | Partiel (études d'avant-projet) | Aucune installation de ce type n'est en construction en 2026. |
| 6 | Mise en service d'une tête de série | 2036 | Centrale Aurora-1 | Inexistant | Aucune tête de série de centrale de fusion n'est planifiée à cette échelle de temps, même par les programmes publics (DEMO vise les années 2050). |

**Verdict sur la promesse.** La chaîne des jalons est *internement incohérente* : chaque jalon dépend du précédent, or le jalon 1 ($Q>1$ en D–T) n'est pas démontré aujourd'hui et ne le sera, dans le meilleur des cas publics, qu'au milieu des années 2030 par ITER. Les jalons 2 et 3 n'ont pas d'installation identifiée ni de financement acquis. La promesse de 2036 exige, pour être crue, que la société réalise en dix ans ce que la feuille de route internationale (chap. 20) place prudemment dans les années 2050, sans disposer d'aucun des prérequis expérimentaux. Elle ne « tient » pas au sens de l'exercice.

---

### Critères d'une bonne réponse

Une copie satisfaisante devra présenter, pour **chaque** jalon :

- **Une date précise**, cohérente avec la date finale promise (rétroplanning).
- **Une installation identifiée** (prototype, banc d'essai, dispositif international) — une annonce qui ne nomme pas l'installation est un signal d'alarme.
- **Un état du financement** parmi : *acquis* (budget public ou privé engagé, contrat signé), *partiel* (levée de fonds, avant-projet), *inexistant* (aucune ligne budgétaire identifiée).
- **Une distance à l'état de l'art**, en rappelant les valeurs clés du chapitre : $Q\approx 0{,}67$ sur JET (record D–T), TBR jamais $>1$ en conditions réelles, $10$–$20\ \text{dpa/an}$ sur la première paroi, bilan électrique net nécessitant $Q\gtrsim 30$.
- **Un jugement de cohérence** : un jalon non précédé de ses prérequis est automatiquement fragilisé.

**Erreurs fréquentes à éviter :**

- Confondre $Q_{\text{plasma}}$ et bilan électrique net : $Q_{\text{plasma}} = 10$ (objectif ITER) ne suffit pas à produire de l'électricité nette, les auxiliaires consommant l'équivalent de la production nette espérée.
- Citer comme « réalisé » le jalon $Q>1$ en D–T : le record de JET est $Q\approx 0{,}67$ (donc inférieur à 1), et le NIF a obtenu un gain cible $>1$ en confinement inertiel, ce qui n'est pas transposable directement à un réacteur D–T magnétique.
- Omettre la question du financement : une annonce sans budget identifié pour chaque jalon est structurellement faible, indépendamment de sa date.
- Ne pas vérifier l'enchaînement logique : le jalon « tête de série » suppose un prototype validé, qui suppose un bilan net, qui suppose un TBR $>1$, qui suppose $Q>1$ en D–T. Tout raccourci dans cette chaîne doit être signalé.

## Chapitre 21 — Rendement thermique et facteur de charge

### Exercice 1 — Calculer une énergie annuelle

### Question 1 : Énergie totale produite sur l'année

**Démarche :**
L'énergie produite $E_{réelle}$ est le produit de la puissance nette $P_{nette}$ par la durée de fonctionnement effective.

1. **Calcul du temps de fonctionnement :**
   - Durée totale de l'année : $365$ jours (année non bissextile).
   - Jours d'arrêt : $35$ jours (maintenance) $+ 15$ jours (fortuits) $= 50$ jours.
   - Jours de fonctionnement : $365 - 50 = 315$ jours.
   - Heures de fonctionnement : $315 \times 24 = 7560$ heures.

2. **Calcul de l'énergie :**
   $$ E_{réelle} = P_{nette} \times t_{fonctionnement} $$
   $$ E_{réelle} = 1300 \text{ MWe} \times 7560 \text{ h} = 9\,828\,000 \text{ MWh} $$

3. **Conversion en TWh :**
   Sachant que $1 \text{ TWh} = 10^6 \text{ MWh}$ :
   $$ E_{réelle} = \frac{9\,828\,000}{10^6} = 9,828 \text{ TWh} $$

**Résultat :** L'énergie totale produite est de **9,828 TWh**.

---

### Question 2 : Facteur de charge annuel

**Démarche :**
Le facteur de charge $FC$ est le rapport entre l'énergie réellement produite et l'énergie théorique maximale si le réacteur avait tourné à pleine puissance pendant toute l'année ($\Delta t = 8760$ h).

$$ FC = \frac{E_{réelle}}{P_{nette} \times \Delta t} $$
$$ FC = \frac{9\,828\,000 \text{ MWh}}{1300 \text{ MWe} \times 8760 \text{ h}} = \frac{9\,828\,000}{11\,388\,000} $$

*Astuce de calcul :* On peut simplifier directement par le rapport des temps, puisque la puissance est constante pendant les périodes de fonctionnement :
$$ FC = \frac{7560}{8760} \approx 0,8630 $$

**Résultat :** Le facteur de charge annuel est d'environ **86,3 %**.

---

### Question 3 : Nouveau facteur de charge avec modulation

**Démarche :**
Le temps de fonctionnement total reste de 7560 heures, mais le profil de puissance change :
- $2000$ heures à $80\,\%$ de la puissance nominale.
- Le reste du temps, soit $7560 - 2000 = 5560$ heures, à $100\,\%$.

1. **Nouvelle énergie produite :**
   $$ E_{new} = (P_{nette} \times 5560) + (0,80 \times P_{nette} \times 2000) $$
   $$ E_{new} = (1300 \times 5560) + (1040 \times 2000) $$
   $$ E_{new} = 7\,228\,000 + 2\,080\,000 = 9\,308\,000 \text{ MWh} = 9,308 \text{ TWh} $$

2. **Nouveau facteur de charge :**
   $$ FC_{new} = \frac{E_{new}}{P_{nette} \times \Delta t} = \frac{9\,308\,000}{11\,388\,000} \approx 0,81735 $$

**Résultat :** Le nouveau facteur de charge serait d'environ **81,7 %**. On constate ici l'impact direct du suivi de charge (dispatching) sur le facteur de charge, bien que la disponibilité technique de la centrale soit restée identique.

### Exercice 2 — Comparer deux profils de production sur une journée

### Question 1 : Énergie produite en 24 heures

**Démarche :**
L'énergie $E$ est l'intégrale de la puissance sur le temps, ce qui se simplifie ici en une somme de produits (puissance $\times$ durée) pour chaque palier.

- **Centrale A (fonctionnement en base) :**
  $$ E_A = 900 \text{ MWe} \times 24 \text{ h} = 21\,600 \text{ MWh} $$

- **Centrale B (suivi de charge) :**
  $$ E_B = (900 \text{ MWe} \times 12 \text{ h}) + (400 \text{ MWe} \times 12 \text{ h}) $$
  $$ E_B = 10\,800 + 4\,800 = 15\,600 \text{ MWh} $$

**Résultat :** La centrale A produit **21 600 MWh** et la centrale B produit **15 600 MWh**.

---

### Question 2 : Facteur de charge quotidien

**Démarche :**
On applique la formule du facteur de charge sur la période $\Delta t = 24$ h :
$$ FC = \frac{E_{réelle}}{P_{nette} \times 24} $$

- **Centrale A :**
  $$ FC_A = \frac{21\,600}{900 \times 24} = \frac{21\,600}{21\,600} = 1 $$
  Soit **100 %**.

- **Centrale B :**
  $$ FC_B = \frac{15\,600}{21\,600} = \frac{13}{18} \approx 0,7222 $$
  Soit environ **72,2 %**.

**Résultat :** $FC_A = 100\,\%$ et $FC_B \approx 72,2\,\%$.

---

### Question 3 : Avantage systémique et coût technique

**Avantage systémique pour le réseau (Centrale B) :**
La centrale B pratique le **suivi de charge** (*load following*). En réduisant sa puissance la nuit, elle s'adapte à la baisse structurelle de la consommation électrique. Cela présente plusieurs avantages majeurs pour le gestionnaire de réseau :
- **Équilibre offre-demande :** Elle évite les situations de surproduction nocturne qui pourraient déstabiliser la fréquence du réseau.
- **Intégration des ENR :** Elle libère de l'espace sur le réseau pour absorber d'autres productions (par exemple, l'éolien qui peut être très productif la nuit) sans avoir à les écrêter.
- **Économie de moyens :** Elle évite de devoir utiliser des moyens de stockage coûteux ou des solutions d'écrêtement (qui gaspillent de l'énergie) pour maintenir l'équilibre.

**Coût technique pour l'exploitant (Centrale B) :**
Comme détaillé dans le chapitre, cette flexibilité a un coût physique important :
- **Fatigue thermomécanique :** Les variations de puissance induisent des gradients de température dans les matériaux (cuve, tuyauteries, gaines du combustible). Les cycles répétés de dilatation et de contraction provoquent une fatigue des matériaux, réduisant leur durée de vie.
- **Complexité de conduite :** Moduler la puissance nécessite de déplacer les grappes de contrôle et d'ajuster la concentration en bore pour compenser les effets de rétroaction (comme l'empoisonnement au xénon).
- **Risques locaux :** La modification du flux neutronique peut altérer la distribution de puissance dans le cœur et créer des points chauds locaux sur les crayons combustibles, imposant des limites de pilotage strictes pour éviter la rupture de gaine.

**Conclusion :** D'un point de vue systémique, la centrale B rend un service inestimable au réseau, mais d'un point de vue microéconomique, l'exploitant subit une usure accélérée de son outil industriel et une perte de volume de production (et donc de chiffre d'affaires).

### Exercice 3 — Le facteur de charge est-il une garantie économique ?

### Critères d'une bonne réponse

Pour réussir cet exercice de rédaction, l'étudiant doit :
1. **Adopter un ton professionnel** et pédagogique, adapté à un investisseur.
2. **Distinguer clairement la performance technique** (le facteur de charge, qui mesure un volume de production) **de la rentabilité financière** (qui dépend du couple coûts/revenus).
3. **Mobiliser au moins trois concepts économiques** parmi ceux proposés, en les appliquant correctement aux spécificités de l'industrie nucléaire (forte intensité capitalistique, temps long, exposition aux marchés de gros).
4. **Conclure de manière nuancée** : le facteur de charge est une condition nécessaire (il permet d'amortir les coûts fixes) mais non suffisante pour garantir la rentabilité.

---

### Exemple de réponse modèle

**Objet : Analyse de la rentabilité du projet de centrale nucléaire – Limites du facteur de charge comme indicateur unique**

Monsieur l'investisseur,

Les ingénieurs du projet vous présentent un facteur de charge prévisionnel de 92 %, ce qui constitue effectivement une performance technique et industrielle exceptionnelle pour un réacteur nucléaire. Cela démontre une grande maîtrise de la maintenance et une haute disponibilité de l'outil de production. Cependant, en tant qu'investisseur, il est crucial de comprendre que la rentabilité économique d'une centrale ne se résume pas à la maximisation du volume d'électricité produit. Un haut facteur de charge est un atout, mais il ne constitue pas, à lui seul, une garantie de retour sur investissement. Voici pourquoi, en nous appuyant sur trois concepts fondamentaux de l'économie de l'énergie.

**1. Le poids des coûts fixes d'investissement (CAPEX) et des taux d'intérêt**
L'énergie nucléaire est une industrie à très forte intensité capitalistique. La majorité du coût de l'électricité nucléaire provient des coûts fixes d'investissement initiaux (CAPEX : construction, ingénierie, sûreté), et non du combustible. Pour financer ces milliards d'euros, le projet devra lever de la dette. Si les **taux d'intérêt** (ou le coût du capital) sont élevés au moment de la construction, la charge financière alourdira considérablement le coût de revient de chaque mégawattheure produit. Un facteur de charge de 92 % permet d'étaler ces coûts fixes sur un plus grand nombre de MWh, ce qui est favorable, mais si le coût du capital est trop élevé, le seuil de rentabilité pourrait ne jamais être atteint, indépendamment de la performance technique du réacteur.

**2. Le prix de marché de l'électricité et la valeur temporelle du MWh**
Vous indiquez que « la centrale produira le maximum d'électricité possible ». Encore faut-il que cette électricité soit vendue à un prix rémunérateur. Sur les marchés de gros de l'électricité, le prix n'est pas constant : il fluctue en fonction de l'offre et de la demande. Un facteur de charge de 92 % implique que la centrale tournera à plein régime presque en permanence, y compris pendant les heures creuses (nuits, week-ends, étés) où la demande est faible et où les prix de marché peuvent s'effondrer, voire devenir négatifs. Si la centrale n'est pas couverte par un contrat d'achat à long terme garantissant un prix fixe, son revenu moyen par MWh pourrait être bien inférieur au prix moyen annuel du marché. Produire beaucoup ne sert à rien si l'on vend à perte pendant une grande partie de l'année.

**3. Le coût actualisé de l'énergie (LCOE) et les coûts de démantèlement**
Pour évaluer la rentabilité réelle, les économistes utilisent le **coût actualisé de l'énergie (LCOE)**, qui ramène l'ensemble des coûts du projet (construction, exploitation, maintenance, et fin de vie) à une valeur actualisée par MWh produit sur la durée de vie de l'installation. Le nucléaire a une durée de vie très longue (60 ans ou plus), ce qui rend le LCOE extrêmement sensible au taux d'actualisation. De plus, le LCOE doit intégrer les **coûts de démantèlement** et de gestion des déchets radioactifs. Bien que ces coûts surviennent en toute fin de vie, les provisions financières qui doivent être constituées dès le début de l'exploitation pèsent sur la trésorerie et la rentabilité globale du projet. Un facteur de charge élevé sur les 20 premières années ne préjuge pas de la capacité du projet à couvrir ces passifs de long terme si le LCOE global est supérieur aux revenus actualisés.

**Conclusion**
Un facteur de charge de 92 % est la promesse d'un outil industriel robuste et bien exploité. C'est une condition nécessaire pour amortir le CAPEX massif du nucléaire. Toutefois, la garantie de votre rentabilité réside dans l'adéquation entre le LCOE du projet (fortement dépendant des taux d'intérêt) et le profil des prix de marché (ou le niveau du tarif garanti) sur l'ensemble de la durée de vie de l'actif. Je vous recommande donc d'examiner le plan de financement, la structure de couverture des prix de vente et le provisionnement des coûts de fin de vie avant de valider cet investissement.

## Chapitre 22 — Coût actualisé : le temps dans la facture

### Exercice 2 — L'art du scepticisme face aux communiqués de presse

## Corrigé détaillé

L'affirmation compare deux LCOE ($35\ \text{€/MWh}$ solaire vs $55\ \text{€/MWh}$ nucléaire « historique ») pour en tirer une conclusion systémique (« la transition est gagnée »). Cette comparaison est méthodologiquement **invalide** pour planifier un réseau fiable en hiver, car au moins quatre hypothèses critiques sont cachées ou absentes.

---

### Hypothèse cachée n°1 — La valeur temporelle de l'électron est ignorée

Le LCOE traite **tous les électrons comme parfaitement interchangeables**, indépendamment du moment où ils sont injectés sur le réseau (cf. chapitre : « le défaut fondamental du LCOE »).

- Le solaire produit massivement **en milieu de journée et en été**, précisément quand la demande peut être faible → valeur systémique faible, voire prix spot négatifs.
- Le nucléaire (et l'hydraulique de lac) fournit de la puissance **pilotable lors du pic de 19 h en hiver**, moment où la survie du réseau se joue.

**Ce qui manque** : la **valeur capacitaire** de l'électron hivernal et la capacité à couvrir le pic de demande.

---

### Hypothèse cachée n°2 — Les coûts systémiques d'intégration sont exclus

Un parc solaire massif impose au système des coûts non inclus dans le LCOE de $35\ \text{€/MWh}$ :

- **Back-up gaz** indispensable quand le soleil ne brille pas (plusieurs jours d'affilée en hiver, phénomène d'*anticyclones hivernaux*).
- **Renforcement des réseaux** de transport et de distribution pour absorber une production décentralisée et intermittente.
- **Stockage intersaisonnier** (batteries, STEP, hydrogène) pour lisser la variabilité, aujourd'hui coûteux et limité.

**Ce qui manque** : le **coût système complet** (LCOE + intégration + back-up + réseau), seul pertinent pour un gestionnaire de réseau.

---

### Hypothèse cachée n°3 — La durée de vie retenue est ambiguë et potentiellement asymétrique

Le LCOE est extrêmement sensible à la durée d'amortissement (chapitre, section « L'épreuve de la sensibilité »).

- Pour le solaire, la durée de vie typique est de **25 à 30 ans** (dégradation des modules, onduleurs à remplacer).
- Pour le « nucléaire historique » mentionné, l'amortissement a souvent été réalisé sur **40 ans**, et les programmes de « grand carénage » permettent de prolonger à **60 voire 80 ans**.
- Un réacteur dont le CAPEX est déjà amorti produit une électricité à **coût marginal très bas** (actif « vache à lait » du système), ce qui rend le $55\ \text{€/MWh}$ potentiellement très conservateur.

**Ce qui manque** : la **durée de vie exacte** utilisée pour chaque technologie et la prise en compte des prolongations.

---

### Hypothèse cachée n°4 — Le coût du capital ($r$) n'est pas précisé

Le taux d'actualisation est la variable **la plus explosive** du LCOE. Un lobby a intérêt à :

- Calculer le LCOE solaire avec un **taux bas** (3–4 %), favorable aux technologies à CAPEX initial.
- Calculer le LCOE nucléaire avec un **taux élevé** (8–10 %), pénalisant les projets à construction longue.

Comparer $35$ et $55\ \text{€/MWh}$ sans connaître les $r$ respectifs revient à comparer des masses mesurées avec des balances différentes.

**Ce qui manque** : le **WACC** (coût moyen pondéré du capital) utilisé pour chaque technologie, et s'il reflète un financement public garanti ou un financement de marché.

---

### Réponse synthétique (à retenir)

Les quatre hypothèses manquantes sont :
1. **Valeur temporelle** de l'électron (solaire jour/été vs pic hivernal).
2. **Coûts systémiques** d'intégration (back-up, réseau, stockage).
3. **Durée de vie** retenue pour chaque technologie.
4. **Taux d'actualisation** ($r$) appliqué à chaque LCOE.

Tant que ces quatre paramètres ne sont pas **explicités et harmonisés**, la comparaison $35$ vs $55\ \text{€/MWh}$ est une **illusion d'optique comptable** (expression du chapitre) impropre à fonder une politique énergétique.

### Exercice 3 — La mise en garde

## Corrigé détaillé

### Nature de l'exercice

Exercice ouvert de rédaction : il s'agit de produire une **mise en garde méthodologique** d'environ **150 mots**, adressée à un décideur politique, sur les limites du LCOE comme critère unique d'investissement public. Une bonne réponse doit être :

- **Directe et hiérarchique** (un décideur lit vite).
- **Techniquement juste** sans jargon excessif.
- **Centrée sur les risques pour la résilience du système électrique** (pas seulement sur la critique académique du LCOE).
- **Conclusive** : elle doit proposer une alternative ou une condition, pas seulement alerter.

---

### Exemple de réponse modèle (~150 mots)

> Monsieur le Ministre,
>
> Orienter exclusivement les investissements publics vers les technologies à plus bas LCOE expose le système électrique national à trois risques majeurs.
>
> Premièrement, le LCOE **ignore la valeur temporelle de l'électron** : un mégawattheure solaire produit en été à midi n'a pas la même utilité systémique qu'un mégawattheure pilotable lors du pic hivernal de 19 heures. Piloter au LCOE, c'est optimiser un système qui n'existe pas.
>
> Deuxièmement, le LCOE **exclut les coûts d'intégration** : back-up gaz, renforcement des réseaux, stockage intersaisonnier. Ces coûts, supportés par la collectivité, peuvent inverser le classement apparent des technologies.
>
> Troisièmement, le LCOE est **ultra-sensible au taux d'actualisation** et à la durée de vie retenue — paramètres conventionnels, non physiques, aisément manipulables.
>
> Je recommande de subordonner tout investissement public à une **analyse systémique** (valeur capacitaire, résilience hivernale, indépendance en combustible, sûreté), et non au seul LCOE.

---

### Critères d'évaluation d'une bonne réponse

| Critère | Exigence |
|---|---|
| **Longueur** | $150 \pm 20$ mots (ni télégraphique, ni dissertation). |
| **Structure** | Au moins 2 à 3 limites distinctes, clairement identifiées. |
| **Contenu technique** | Mention de la valeur temporelle de l'électron, des coûts systémiques, et de la sensibilité à $r$ (au moins deux sur trois). |
| **Ton** | Adapté à un décideur : ferme, clair, non polémique. |
| **Ouverture** | Propose une alternative (analyse systémique, critères multiples) — une mise en garde purement négative est insuffisante. |
| **Cohérence avec le chapitre** | Réemploi des notions clés : LCOE, actualisation, valeur capacitaire, coûts d'intégration, résilience. |

---

### Erreurs fréquentes à éviter

- **Hors sujet** : partir sur une critique politique ou idéologique du solaire/éolien au lieu d'une critique méthodologique de l'indicateur.
- **Oubli de la dimension résilience** : le ministre doit comprendre que le risque est un **black-out hivernal**, pas seulement une mauvaise allocation budgétaire.
- **Absence de proposition** : une mise en garde sans alternative laisse le décideur sans outil de substitution.
- **Jargon excessif** : utiliser « WACC », « FOAK/NOAK » ou « coût marginal » sans les expliciter perd le lecteur non spécialiste.

## Chapitre 23 — Comparer sans classer : énergie, matériaux, territoires

### Exercice 1 — Construire un tableau de comparaison à cinq critères sans note globale

## Démarche attendue

L'exercice impose une discipline précise : **choisir d'abord les critères, remplir le tableau avec des ordres de grandeur tirés du chapitre, et surtout ne produire aucune note globale, aucun classement, aucune moyenne pondérée**. Le tableau est un *outil de lecture multidimensionnelle*, pas un verdict. La méthode en trois temps du chapitre s'applique ici :

1. **Lister** les critères sans en exclure a priori.
2. **Reconnaître les unités incompatibles** : on ne somme pas des grammes de CO₂-eq, des hectares, des années de radiotoxicité et des indices de dépendance géopolitique.
3. **Présenter des profils**, non des notes agrégées.

## Choix des cinq sources

On retient, parmi celles citées dans le chapitre : **fission à eau légère**, **éolien terrestre**, **solaire photovoltaïque**, **gaz naturel à cycle combiné**, **fusion tokamak (projection)**. La *géothermie profonde* est volontairement écartée ici : le chapitre ne fournit pas, pour elle, de valeurs chiffrées comparables sur les cinq critères (notamment émissions et occupation), ce qui rendrait le tableau asymétrique et mal sourcé.

## Choix des cinq critères

- $C_1$ : Émissions de gaz à effet de serre sur le cycle de vie, en $\text{g CO}_2\text{-eq/kWh}$.
- $C_2$ : Occupation au sol (emprise rapportée à la puissance ou à l'énergie livrée).
- $C_3$ : Facteur de charge typique (en $\%$).
- $C_4$ : Durée de vie des déchets ou résidus critiques.
- $C_5$ : Dépendance à un matériau géographiquement concentré.

## Tableau (ordres de grandeur tirés du chapitre)

| Source | $C_1$ Émissions (g CO₂-eq/kWh) | $C_2$ Occupation au sol | $C_3$ Facteur de charge | $C_4$ Déchets / résidus critiques | $C_5$ Dépendance matérielle concentrée |
|---|---|---|---|---|---|
| **Fission à eau légère** | $3{,}7$–$110$, médiane $\approx 12$ (GIEC) | Quelques hectares pour alimenter une ville de plusieurs centaines de milliers d'habitants (très forte densité) | $> 90\,\%$ dans les parcs bien gérés | Haute activité à vie longue : actinides, radiotoxicité sur des **centaines de milliers d'années** | Uranium (Australie, Kazakhstan, Canada, Russie, Namibie, Niger) + enrichissement ; zirconium, acier spécial, béton |
| **Éolien terrestre** | Fourchette **similaire** à la fission ($\approx 3{,}7$–$110$) | Vastes étendues ; une partie du sol reste utilisable pour l'agriculture | Variable, dépend du régime de vent (pas de chiffre unique dans le chapitre) | Pales en composites : recyclabilité problématique (le chapitre ne donne **pas d'horizon temporel** chiffré) | Terres rares pour aimants à entraînement direct : néodyme, dysprosium — extraction très majoritairement localisée en Chine |
| **Solaire photovoltaïque** | $20$–$50$ selon technologie et localisation | $100$ à $1000 \times$ la surface de la fission pour la même puissance moyenne annuelle | Dépend de la latitude et de la nébulosité, largement indépendant du réseau | Modules en fin de vie (le chapitre n'attribue pas d'horizon de radiotoxicité) | Silicium de haute pureté, argent, aluminium ; couches minces : tellurure de cadmium ou CIGS |
| **Gaz naturel (cycle combiné)** | $\approx 490$ | Emprise de la centrale elle-même compacte ; le chapitre **ne quantifie pas** l'occupation globale incluant l'amont | Pilotable, modulable selon la demande | Externalité diffuse : CO₂ atmosphérique persistant (pas de « déchet » au sens du chapitre) | Le chapitre ne traite pas de dépendance à un matériau critique spécifique ; dépendance aux gisements et aux infrastructures d'approvisionnement |
| **Fusion tokamak (projection)** | Non établie dans le chapitre (technologie non déployée industriellement) | Densité **comparable à celle de la fission** (projection) | Pilotable en principe ; flexibilité de modulation potentiellement limitée en premières générations | Déchets activés de moyenne et basse activité, **horizon en siècles** (pas d'actinides à vie longue) | Béryllium, tungstène, lithium (couverture tritigène), supraconducteurs $\text{Nb}_3\text{Sn}$ ou terres rares à haute $T_c$ ; chaîne peu diversifiée |

> **Remarque de méthode.** Là où le chapitre ne fournit pas de valeur (occupation du gaz, facteur de charge de l'éolien et du PV, horizon temporel des pales d'éoliennes), le tableau indique explicitement « non quantifié » plutôt qu'une estimation inventée. C'est la règle posée par le chapitre : distinguer le mesurable de la projection, de l'espoir ou de la crainte.

## Lecture du tableau — profils, pas podium

- **Sur $C_1$ (émissions)** : fission, éolien et solaire forment un groupe bas ($\lesssim 50\text{ g}$ en médiane/typique) ; le gaz est environ **un ordre de grandeur** au-dessus ($\approx 490$).
- **Sur $C_2$ (occupation)** : la fission et, en projection, la fusion dominent en densité ; le PV exige $100$ à $1000 \times$ plus de surface ; l'éolien occupe de vastes étendues mais partage le sol.
- **Sur $C_3$ (facteur de charge / disponibilité)** : la fission dépasse $90\,\%$ en base ; le gaz est pilotable ; l'éolien et le PV sont variables ; la fusion serait pilotable en principe, avec une flexibilité contrainte par les parois et le plasma.
- **Sur $C_4$ (déchets)** : la fission se distingue par une responsabilité intergénérationnelle de centaines de milliers d'années ; la fusion ramènerait l'horizon à des siècles ; l'éolien et le PV soulèvent une question de recyclabilité industrielle ; le gaz émet un CO₂ diffus et persistant.
- **Sur $C_5$ (dépendance matérielle)** : chaque technologie a *sa propre* géographie de vulnérabilité — uranium et enrichissement pour la fission, terres rares chinoises pour certains aimants d'éoliennes, silicium/argent/CIGS pour le PV, chaîne peu diversifiée (béryllium, $\text{Nb}_3\text{Sn}$, terres rares HTC) pour la fusion.

### Réponse aux deux questions finales

- **Quelles technologies dominent sur un critère et sont en retrait sur un autre ?** La fission combine très basses émissions, très forte densité et haut facteur de charge, mais elle porte la charge intergénérationnelle la plus longue ($C_4$). L'éolien partage la basse émission mais pâtit sur $C_2$ (emprise étendue) et $C_3$ (variabilité). Le PV est sobre en eau et bas-carbone, mais fortement pénalisé sur $C_2$. Le gaz est pilotable mais très émetteur sur $C_1$. La fusion promet un profil favorable sur $C_1$, $C_2$ et $C_4$, mais n'existe pas encore industriellement et bute sur $C_5$.
- **Une source domine-t-elle sur les cinq axes simultanément ?** **Non.** Aucun profil n'est uniformément avantageux sur les cinq critères. C'est précisément la leçon du chapitre : *comparer, oui ; classer une fois pour toutes, non.* Le tableau révèle des compromis, non un vainqueur.

### Exercice 2 — Démonter un classement simpliste en trois phrases

**Méthode générale**

L'exercice impose une structure en trois phrases exactement, avec une fonction précise pour chacune :

1. Phrase 1 — identifier le critère implicite qui porte l'affirmation.
2. Phrase 2 — introduire un critère alternatif qui contredit ou nuance le premier.
3. Phrase 3 — reformuler l'affirmation sous forme conditionnelle, en explicitant la dépendance au cadre.

Le but n'est ni de défendre ni d'attaquer une technologie, mais de montrer que tout classement présuppose un choix d'axes.

**Exemple traité : « Le solaire est la seule solution d'avenir. »**

*Phrase 1 (critère implicite)* — Cette affirmation repose implicitement sur le critère des émissions de gaz à effet de serre rapportées au kilowattheure, où le photovoltaïque se situe dans une fourchette basse de $20$ à $50\ \text{g CO}_2\text{-eq/kWh}$ sur le cycle de vie, et sur l'abondance de la ressource solaire à l'échelle planétaire.

*Phrase 2 (critère alternatif)* — Du point de vue de l'occupation spatiale, toutefois, le solaire photovoltaïque exige, pour une même puissance moyenne annuelle, des surfaces cent à mille fois plus étendues que la fission, ce qui rend son déploiement massif structurellement difficile dans les territoires denses, contraints ou soumis à une concurrence d'usage des sols.

*Phrase 3 (reformulation conditionnelle)* — Selon le critère des émissions de $\text{CO}_2$, le solaire présente un profil favorable comparable à celui de l'éolien et de la fission, mais selon le critère de la densité énergétique par mètre carré et de la variabilité temporelle, le jugement se nuance et la pertinence de cette technologie devient conditionnelle au territoire, aux infrastructures de réseau et aux capacités de stockage mobilisables.

**Critères d'une bonne réponse**

- Trois phrases exactement, ni deux ni quatre : la contrainte formelle fait partie de l'exercice.
- Phrase 1 : le critère implicite est nommé explicitement et rattaché à une grandeur mesurable ou à un fait du chapitre.
- Phrase 2 : le critère alternatif est réel (pas un faux-semblant) et il modifie effectivement l'ordre des technologies.
- Phrase 3 : la reformulation emploie une structure « selon X… mais selon Y… » et ne conclut ni pour ni contre ; elle rend le jugement dépendant du cadre.
- Aucun verdict global (« donc le solaire est… ») ne vient refermer le raisonnement.

**Variantes possibles** (mêmes structures, autres affirmations)

- « Le nucléaire est la pire source d'énergie » : critère implicite = risque et déchets HA-VL ; critère alternatif = émissions de $\text{CO}_2$ et densité spatiale ; reformulation conditionnelle selon l'horizon temporel et le territoire.
- « La fusion résoudra tout » : critère implicite = promesse physique d'une énergie abondante et faiblement émettrice ; critère alternatif = état d'ingénierie non démontré à l'échelle industrielle, dépendance au béryllium, au lithium et aux supraconducteurs, déchets activés à horizon séculaire ; reformulation conditionnelle selon l'horizon temporel de la promesse et le calendrier climatique effectif.

### Exercice 3 — Écrire une conclusion qui dit « selon le critère » plutôt que « le meilleur »

## Démarche attendue

L'exercice est une contrainte d'écriture *formelle* autant que de fond. Il faut :

- rédiger **un paragraphe de 5 à 8 lignes** (environ 80 à 140 mots en format standard),
- comparer **deux sources** au choix,
- **interdire** les six mots : *meilleur, pire, gagnant, perdant, supérieur, inférieur*,
- employer au moins **trois fois** la construction « selon le critère… » ou « du point de vue de… »,
- terminer par une phrase explicite reconnaissant qu'**aucun critère ne prévaut objectivement** et que la pondération relève d'un **choix de société**,
- mobiliser **uniquement des valeurs présentes dans le chapitre** et **pertinentes pour les deux sources comparées** (pas de valeur issue d'une troisième technologie introduite « pour faire joli »).

## Exemple de réponse modèle (fission vs. éolien terrestre)

> Entre la fission à eau légère et l'éolien terrestre, aucun profil ne s'impose uniformément. **Selon le critère** des émissions de cycle de vie, les deux technologies se situent dans une fourchette basse et comparable, la médiane de la fission s'établissant autour de $12\text{ g CO}_2\text{-eq/kWh}$. **Du point de vue** de l'occupation au sol, la fission concentre sa production sur quelques hectares, tandis que l'éolien mobilise de vastes étendues, en partie compatibles avec l'agriculture. **Selon le critère** de la disponibilité temporelle, la fission offre un facteur de charge dépassant $90\,\%$, là où l'éolien dépend du régime de vent et appelle des compléments de stockage ou d'interconnexion. **Du point de vue** des externalités de long terme, la fission engage des déchets de haute activité sur des centaines de millénaires, alors que l'éolien soulève la question de la recyclabilité de ses pales en composites. Aucune de ces dimensions ne prévaut objectivement sur les autres : leur pondération relève d'un choix de société.

*Longueur : environ 135 mots, 7 lignes en format standard — dans la fourchette demandée.*

## Vérification des contraintes

| Contrainte | Vérification |
|---|---|
| 5 à 8 lignes | $\approx 7$ lignes (OK) |
| Fourchette indicative 80–140 mots | $\approx 135$ mots (OK) |
| Mots interdits absents | *meilleur, pire, gagnant, perdant, supérieur, inférieur* — aucun n'apparaît (OK) |
| Comparatif borderline évité | Pas de « plus grave », « plus problématique », etc. (OK) |
| $\geq 3$ constructions « selon le critère / du point de vue » | 4 occurrences : deux « selon le critère » + deux « du point de vue » (OK) |
| Valeurs mobilisées issues du chapitre | $12\text{ g CO}_2\text{-eq/kWh}$ (médiane fission), quelques hectares, $> 90\,\%$, pales composites — toutes présentes dans le chapitre et toutes pertinentes pour les deux sources comparées (OK) |
| Pas de valeur étrangère à la comparaison | Aucune référence au solaire (pas de fourchette $20$–$50$) ni au gaz (OK) |
| Phrase finale sur le choix de société | Présente, explicite (OK) |

## Critères d'une bonne réponse (grille pour l'auto-évaluation)

1. **Respect mécanique des contraintes formelles** : longueur, absence des six mots interdits, nombre de constructions « selon le critère / du point de vue ».
2. **Comparaison effectivement bilatérale** : chaque critère est appliqué aux *deux* sources choisies, pas à une troisième introduite en contrepoint.
3. **Valeurs sourcées et pertinentes** : tout chiffre ou ordre de grandeur provient du chapitre et éclaire la paire comparée.
4. **Équilibre du traitement** : chaque source reçoit des éléments favorables et défavorables — aucun profil n'est construit comme un repoussoir.
5. **Clôture normative explicite** : la dernière phrase reconnaît l'incommensurabilité partielle des critères et renvoie la pondération à un choix collectif, sans déguiser ce choix en résultat technique.
6. **Ton descriptif, non prescriptif** : le paragraphe *décrit des profils*, il ne *désigne* pas une source à privilégier.

## Erreurs fréquentes à éviter

- **Déguiser un verdict** en remplaçant « meilleur » par un synonyme (« préférentiel », « plus vertueux ») : l'esprit de la contrainte est de *penser en profils*, pas de ruser avec le vocabulaire.
- **Introduire une troisième source** pour « montrer qu'elle est pire » : cela recrée subrepticement un classement.
- **Mobiliser des valeurs hors-sujet** (par exemple citer la médiane de $12\text{ g}$ pour la fission dans un paragraphe qui compare éolien et solaire) : les chiffres doivent servir la paire choisie.
- **Conclure par une recommandation** (« il faut donc privilégier… ») : la phrase finale doit rester sur la reconnaissance de l'incommensurabilité et du choix de société.
- **Dépasser 8 lignes** en ajoutant un exemple supplémentaire : la contrainte de longueur fait partie de l'exercice — elle oblige à choisir ce qui est essentiel.

