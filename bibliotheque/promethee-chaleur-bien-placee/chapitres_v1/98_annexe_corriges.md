# Corrigés détaillés des exercices

Chaque corrigé a été rédigé puis relu par un second correcteur ; les calculs numériques ont été recalculés. Pour les exercices expérimentaux, le corrigé décrit la démarche et les résultats attendus, sans inventer de mesures.

## Chapitre 1 — Trois questions avant toute machine

### Exercice 1 — Décrire un chauffage domestique en trois lignes

## Consigne de méthode

L'exercice est **ouvert** : il n'y a pas une mais plusieurs réponses possibles. Le corrigé propose donc un **exemple de réponse modèle** (différent de l'exemple donné dans l'énoncé), puis les **critères d'une bonne réponse**.

### Rappel des attentes

Il faut répondre aux trois questions du chapitre, dans l'ordre, en trois lignes maximum, sans marque ni modèle :

1. **Source** : d'où vient la chaleur ?
2. **Puits** : où va-t-elle ?
3. **Travail** : quelle forme d'énergie ordonnée est consommée pour réaliser le transfert ?

### Exemple de réponse modèle (chaudière à gaz et radiateurs)

> **Source** : l'énergie chimique du gaz naturel, libérée par la combustion (rupture et recomposition de liaisons chimiques).
> **Puits** : l'eau du circuit de chauffage, qui restitue la chaleur à l'air des pièces.
> **Travail** : très faible — seul le circuit de régulation et la pompe de circulation consomment de l'électricité (énergie ordonnée) ; le déplacement de chaleur n'exige pas de travail important car la chaleur est libérée sur place par combustion, et non extraite d'une source froide à contre-sens.

### Piste alternative (chauffage par résistance électrique)

> **Source** : le réseau électrique (énergie électrique transportée par des électrons ordonnés sous tension).
> **Puits** : l'air de la pièce à chauffer.
> **Travail** : l'électricité traversant la résistance, convertie intégralement en chaleur (rendement de conversion de 100 %, comme le précise le chapitre).

### Piste alternative 2 (pompe à chaleur sol-eau)

> **Source** : le sol à quelques mètres de profondeur.
> **Puits** : l'eau du circuit de plancher chauffant.
> **Travail** : l'électricité entraînant le compresseur.

### Critères d'une bonne réponse

- **Les trois mots clés sont bien distingués** : source (milieu d'où l'on extrait), puits (milieu où l'on rejette), travail (énergie ordonnée consommée). Les trois lignes correspondent bien aux trois questions du post-it.
- **La frontière du système est tracée implicitement** : on devine ce qui est à l'intérieur et à l'extérieur du système analysé (premier acte de toute analyse thermique, selon le chapitre).
- **Cohérence physique** : la chaleur va d'un milieu froid (ou d'une source d'énergie) vers le puits ; le travail est bien une forme ordonnée (électricité, arbre mécanique), jamais « de la chaleur ».
- **Pas de marque, pas de modèle, pas d'invention de mesure** : aucune température précise n'est exigée ; si l'étudiant en donne une, elle doit être cohérente (source plus froide que puits pour une pompe à chaleur).
- **Le statut du travail est justifié** : pour une pompe à chaleur, le travail est essential car on déplace la chaleur à contre-sens de son écoulement naturel ; pour une chaudière, il est marginal ; pour une résistance, il est la source elle-même.
- **Vocabulaire du chapitre employé correctement** : on ne dit pas que le système « contient » de la chaleur, mais qu'il reçoit ou cède de la chaleur.

### Erreurs fréquentes

- Confondre **source** et **travail** (écrire « source : électricité » pour une pompe à chaleur : l'électricité est le travail, la source est le milieu froid d'où l'on extrait les calories).
- Confondre **chaleur et température** (écrire « source : 20 °C » sans préciser le milieu).
- Omettre le **travail** ou le décrire comme « de la chaleur ».
- Citer une **marque** ou un **modèle**, ce qui est explicitement interdit.
- Dire que la pompe à chaleur « produit » de la chaleur au lieu de dire qu'elle la **déplace** (le chapitre insiste : elle la **préleve** majoritairement à la source).

### Exercice 2 — Comparer 100 kWh de chaleur : résistance vs pompe à chaleur

## Données

- Chaleur à fournir au logement : $Q_{\text{puits}} = 100\ \mathrm{kWh}$
- **Cas A** : résistance électrique, rendement de conversion $\eta = 100\ \% = 1$
- **Cas B** : pompe à chaleur air-eau, $\mathrm{COP} = 3{,}5$

Convention du chapitre : $\Delta U = Q - W$, où $W$ est le travail **fourni par** le système ; le travail **reçu** par le système (électricité consommée) est donc noté $W < 0$. On travaille ici en valeur absolue sur les énergies facturables.

---

## Cas A — Résistance électrique (conversion pure)

### 1. Travail électrique consommé

La résistance convertit **intégralement** le travail électrique en chaleur : c'est le cas de conversion travail $\rightarrow$ chaleur à rendement 100 %, mentionné dans le chapitre.

$$\eta = \frac{Q_{\text{fournie}}}{W_{\text{élec}}} = 1 \quad \Rightarrow \quad W_{\text{élec}} = \frac{Q_{\text{fournie}}}{\eta}$$

$$W_{\text{élec}} = \frac{100\ \mathrm{kWh}}{1} = \boxed{100\ \mathrm{kWh}}$$

### 2. Chaleur prélevée à la source extérieure

$$\boxed{Q_{\text{source}} = 0\ \mathrm{kWh}}$$

Il n'y a **pas de source froide exploitée** : toute l'énergie restituée provient de la conversion du travail électrique. Le bilan en régime permanent ($\Delta U = 0$) donne $|W| = |Q_{\text{puits}}|$ : les 100 kWh livrés sont exactement les 100 kWh payés.

---

## Cas B — Pompe à chaleur air-eau (déplacement de chaleur)

### 1. Travail électrique consommé

Par définition du coefficient de performance (chapitre 1) :

$$\mathrm{COP} = \frac{|Q_{\text{puits}}|}{|W|}$$

D'où :

$$|W| = \frac{|Q_{\text{puits}}|}{\mathrm{COP}} = \frac{100\ \mathrm{kWh}}{3{,}5} \simeq \boxed{28{,}6\ \mathrm{kWh}}$$

(Exactement : $|W| = \dfrac{200}{7} \approx 28{,}57\ \mathrm{kWh}$.)

### 2. Chaleur prélevée à la source extérieure

Le chapitre donne, en régime permanent ($\Delta U = 0$) :

$$|Q_{\text{puits}}| = Q_{\text{source}} + |W|$$

Cette relation traduit le premier principe appliqué au fluide frigorigène : $Q_{\text{source}} + Q_{\text{puits}} - W = 0$ avec les conventions de signe du chapitre. Donc :

$$Q_{\text{source}} = |Q_{\text{puits}}| - |W| = 100 - 28{,}6$$

$$\boxed{Q_{\text{source}} \simeq 71{,}4\ \mathrm{kWh}}$$

**Vérification** : $71{,}4 + 28{,}6 = 100\ \mathrm{kWh}$ ✓ — l'énergie livrée est bien la somme de l'énergie prélevée gratuitement à la source et du travail payant injecté au compresseur.

---

## Tableau récapitulatif

| | Cas A : résistance | Cas B : pompe à chaleur |
|---|---|---|
| Chaleur livrée $|Q_{\text{puits}}|$ | 100 kWh | 100 kWh |
| Travail électrique $|W|$ | **100 kWh** | **≈ 28,6 kWh** |
| Chaleur prélevée $Q_{\text{source}}$ | **0 kWh** | **≈ 71,4 kWh** |
| Rapport livré/payé | 1 | 3,5 |

---

## Commentaire attendu

1. **Sur la facture** : pour la même chaleur livrée, la pompe à chaleur consomme environ $100 - 28{,}6 = 71{,}4\ \mathrm{kWh}$ d'électricité en moins, soit un facteur $\mathrm{COP} = 3{,}5$ sur la part « déplaçable ».
2. **Sur la nature du transfert** : la résistance effectue une **conversion** intégrale travail $\rightarrow$ chaleur (rendement 100 %, ce qui est permis par le premier principe, mais cela ne veut pas dire « création » : on paie 100 kWh pour en obtenir 100). La pompe à chaleur effectue un **déplacement** : elle ne convertit qu'une partie (28,6 kWh de travail) et **prélève** le reste (71,4 kWh) à la source extérieure, qui fournit des calories déjà présentes.
3. **Sur le COP > 1** : ce n'est pas une violation de la conservation de l'énergie, car le COP rapporte la chaleur **livrée** (qui inclut la chaleur **prélevée**) au seul travail **payé**. Le bilan $|Q_{\text{puits}}| = Q_{\text{source}} + |W|$ est parfaitement satisfait.
4. **Conséquence de la troisième question du chapitre** : « combien de travail a-t-il fallu pour déplacer la chaleur ? » — ici : 100 kWh pour convertir contre 28,6 kWh pour déplacer. Le déplacement à contre-sens coûte du travail, mais bien moins que la conversion pure dans ces conditions.
5. **Mise en garde pédagogique** : la pompe à chaleur « ne produit pas » de chaleur, elle la **déplace** ; le chapitre rappelle d'ailleurs que dire « produire » efface la source. Le COP $= 3{,}5$ est valable « dans les conditions de l'installation » : en conditions réelles variables, il évolue (le chapitre classe d'ailleurs les performances réelles en conditions variables sous le tampon *en développement*).

### Erreurs fréquentes

- Calculer $100 \times 3{,}5$ au lieu de $100 / 3{,}5$ (inversement le rôle du COP).
- Oublier $Q_{\text{source}} = |Q_{\text{puits}}| - |W|$ ou poser $Q_{\text{source}} = |W|$ (ce serait le cas d'un groupe frigorifique sans récupération, pas d'une pompe à chaleur à usage de chauffage).
- Affirmer que la pompe à chaleur « crée » de l'énergie ou viole le premier principe.
- Confondre COP et rendement : un rendement ne dépasse pas 100 %, un COP peut dépasser 1 parce qu'il compare une sortie (chaleur) à une entrée qui n'est pas la seule source d'énergie.
- Négliger l'unité : les résultats restent en kWh, aucune conversion en kWh électrique supplémentaire n'est nécessaire.

### Exercice 3 — Repérer une confusion chaleur-température

## Analyse de la phrase problématique

### Identification de l'erreur

L'expression fautive est : **« conserve une chaleur de 20 °C »**.

Cette formulation commet deux confusions majeures :

1. **Confusion entre chaleur et température** : 20 °C est une température, c'est-à-dire une mesure de l'agitation moléculaire moyenne. Ce n'est pas une quantité de chaleur. La chaleur $Q$ est un transfert d'énergie qui s'exprime en joules (ou en kWh), pas en degrés Celsius.

2. **Confusion entre stock et flux** : Le verbe « conserver » suggère que la chaleur serait une substance que l'on peut emmagasiner et retenir. Or, comme le précise le chapitre, la chaleur n'existe qu'au moment où elle traverse une frontière. Un corps ne « contient » pas de chaleur ; il possède une énergie interne $U$ et une température $T$.

### Ce que l'isolation fait réellement

Selon le chapitre 1 : « L'isolation ralentit le flux de chaleur. Elle ne stocke rien. Elle ne garde rien. Elle résiste. » L'isolation augmente la résistance thermique des parois, ce qui réduit le flux de chaleur sortant $|Q_{\text{déperdition}}|$ pour un écart de température donné.

En termes de bilan : si le bâtiment ne reçoit aucun apport de chaleur (pas de chauffage, pas d'apports solaires, pas d'occupation), alors $\Delta U = Q < 0$ et la température finira inévitablement par baisser vers la température extérieure. L'isolation ne fait que ralentir cette baisse.

---

## Propositions de reformulation

### Reformulation 1 (précise et concise)

> « Grâce à son isolation renforcée, cette maison maintient une température intérieure de 20 °C pendant plusieurs heures même en hiver, sans chauffage, car les déperditions thermiques à travers les parois sont très faibles. »

**Pourquoi c'est correct :**
- On parle de **température** (20 °C), pas de chaleur.
- On précise la dimension temporelle (« pendant plusieurs heures »), car sans apport d'énergie, l'équilibre thermique finira par s'établir.
- On explique le mécanisme : les déperditions sont faibles, donc $|Q_{\text{déperdition}}|$ est petit, donc $\Delta U$ diminue lentement.

### Reformulation 2 (plus pédagogique)

> « Grâce à son isolation renforcée, cette maison perd très peu de chaleur vers l'extérieur. En hiver, elle peut ainsi conserver une température confortable de 20 °C pendant une durée prolongée sans apport de chauffage. »

**Pourquoi c'est correct :**
- On distingue clairement la **chaleur** (qui se perd, c'est un flux) et la **température** (qui se maintient temporairement, c'est un état).
- On utilise « perd de la chaleur » au lieu de « conserve de la chaleur », ce qui respecte le statut de transfert.
- On introduit la notion de durée (« durée prolongée »), essentielle pour éviter de laisser croire que l'isolation crée un équilibre permanent sans apport d'énergie.

---

## Critères d'une bonne réponse

Pour obtenir un corrigé complet, votre réponse doit satisfaire les critères suivants :

1. **Identification précise de l'erreur** : Vous devez pointer explicitement l'expression « une chaleur de 20 °C » comme étant la confusion entre chaleur (transfert) et température (état).

2. **Explication conceptuelle** : Vous devez rappeler que la chaleur $Q$ est un flux d'énergie qui traverse une frontière, tandis que la température $T$ est une propriété d'état du système. Vous pouvez vous appuyer sur l'analogie bancaire du chapitre : on ne « contient » pas ses dépôts, on a un solde.

3. **Correction du rôle de l'isolation** : Vous devez expliquer que l'isolation ne « garde » pas la chaleur, mais **réduit le flux de déperdition** $|Q_{\text{déperdition}}|$. Autrement dit, améliorer l'isolation revient à augmenter la résistance thermique des parois, ce qui diminue la puissance thermique perdue pour un écart de température donné.

4. **Prise en compte du temps** : Une bonne réponse mentionne que sans apport d'énergie (chauffage, soleil, occupation), la température finira par s'équilibrer avec l'extérieur. L'isolation « achète du temps », comme le dit le chapitre, mais ne crée pas un état stationnaire sans source de chaleur.

5. **Reformulation thermodynamiquement correcte** : Vos propositions doivent utiliser « température » pour 20 °C, « chaleur » pour les transferts, et éviter les verbes comme « conserver la chaleur » ou « garder la chaleur » qui suggèrent un stockage.

---

## Erreurs fréquentes à éviter

- **Écrire « la maison stocke la chaleur »** : Non, elle stocke de l'énergie interne $U$, pas de la chaleur.
- **Oublier la dimension temporelle** : Sans préciser que le maintien de la température est temporaire, on laisse croire que l'isolation crée un équilibre perpétuel.
- **Confondre puissance et énergie** : Dire « l'isolation réduit la chaleur perdue » est ambigu. Il vaut mieux dire « l'isolation réduit le flux de chaleur » ou « la puissance thermique perdue ».
- **Ne pas mentionner le bilan** : Une réponse complète fait référence au bilan $\Delta U = Q$ (avec $Q < 0$ pour les déperditions) pour expliquer pourquoi la température baisse inévitablement sans apport.

---

## Résultat final

**Expression fautive identifiée :** « conserve une chaleur de 20 °C »

**Correction thermodynamique :** La phrase confond chaleur (transfert d'énergie, noté $Q$) et température (propriété d'état, notée $T$). L'isolation ne conserve pas la chaleur, elle ralentit le flux de chaleur sortant, permettant ainsi de maintenir temporairement une température intérieure donnée.

**Exemple de reformulation correcte :**
> « Grâce à son isolation renforcée, cette maison maintient une température intérieure de 20 °C pendant plusieurs heures même en hiver, sans chauffage, car les déperditions thermiques à travers les parois sont très faibles. »

## Chapitre 2 — Température, chaleur et la tentation du thermomètre

### Exercice 1 — Convertir et justifier

**Étape 1 — Conversion en kelvin**

L'échelle Celsius est une échelle affine ; on passe à l'échelle absolue par le décalage d'origine, sans changer la longueur des pas :

$$T(\mathrm{K}) = t(\mathrm{°C}) + 273{,}15$$

Pour $t = 20\ \mathrm{°C}$ :

$$T = 20 + 273{,}15 = 293{,}15\ \mathrm{K}$$

Un kelvin vaut exactement un degré Celsius : l'intervalle est inchangé.

**Étape 2 — Pourquoi le COP de Carnot ne se calcule pas en °C**

Le COP idéal en chauffage s'écrit :

$$COP_{\text{idéal}} = \frac{T_{\text{chaud}}}{T_{\text{chaud}} - T_{\text{froid}}}$$

- Le **numérateur** est un **niveau absolu** : il multiplie des températures entre elles via un rapport, il doit donc être exprimé en kelvin (règle du chapitre : *chaque fois qu'on multiplie ou qu'on divise une température, on passe en kelvin*).
- Le **dénominateur** est un **écart** : une différence de température est identique en °C et en K, on peut donc rester en Celsius dans le dénominateur — mais pour clarté, on convertit tout en kelvin.

**Étape 3 — Application : prélèvement à $-5\ \mathrm{°C}$, restitution à $35\ \mathrm{°C}$**

Niveaux absolus :

$$T_{\text{chaud}} = 35 + 273{,}15 = 308{,}15\ \mathrm{K}$$
$$T_{\text{froid}} = -5 + 273{,}15 = 268{,}15\ \mathrm{K}$$

Écart (identique sur les deux échelles) :

$$\Delta T = T_{\text{chaud}} - T_{\text{froid}} = 308{,}15 - 268{,}15 = 40\ \mathrm{K} = 40\ \mathrm{°C}$$

COP idéal en chauffage :

$$COP_{\text{idéal}} = \frac{308{,}15}{40} \approx 7{,}7$$

C'est un plafond théorique : aucune machine réelle ne l'atteint.

**Étape 4 — L'absurdité du calcul en Celsius**

Si l'on écrit naïvement en gardant les chiffres Celsius :

$$COP = \frac{35}{35 - (-5)} = \frac{35}{40} = 0{,}875 < 1$$

On obtiendrait une pompe à chaleur qui chaufferait *moins* qu'une simple résistance électrique — absurde. Le dénominateur est correct (un écart est le même en °C et en K), mais le numérateur est faux : on a divisé un niveau mesuré à partir d'un zéro arbitraire par un intervalle.

**Règle à retenir :** dès qu'on multiplie ou divise une température, on convertit en kelvin ; dès qu'on soustrait deux températures, on peut rester en Celsius. Un rapport de températures n'a de sens que sur une échelle absolue.

### Exercice 2 — Estimer une montée en température

**Étape 1 — Masse d'eau**

Un litre d'eau pèse à peu près un kilogramme :

$$m \approx 200\ \mathrm{kg}$$

**Étape 2 — Écart de température**

$$\Delta T = 50 - 15 = 35\ \mathrm{K}$$

Inutile de convertir ici : il s'agit d'une différence, identique en °C et en K.

**Étape 3 — Capacité thermique massique**

D'après le chapitre, pour l'eau aux températures domestiques :

$$c \approx 4{,}18\ \mathrm{kJ/(kg \cdot K)}$$

**Étape 4 — Chaleur à fournir**

$$Q = m \cdot c \cdot \Delta T = 200 \times 4{,}18 \times 35$$

$$Q \approx 29\ 260\ \mathrm{kJ} \approx 29\ \mathrm{MJ}$$

**Étape 5 — Conversion en kWh**

$1\ \mathrm{kWh} = 3600\ \mathrm{kJ}$, donc :

$$Q \approx \frac{29\ 260}{3600} \approx 8{,}1\ \mathrm{kWh}$$

**Résultat final :** il faut environ **29 MJ**, soit environ **8,1 kWh**.

**Précision essentielle : s'agit-il d'électricité ?**

**Non.** Ces 8,1 kWh sont de la **chaleur reçue par l'eau**, pas de l'électricité consommée. La consommation électrique dépend :
- du rendement de la machine (pompe à chaleur, résistance, etc.) ;
- des pertes vers l'extérieur pendant la montée en température ;
- de la durée de chauffe (si l'on chauffe progressivement sur plusieurs heures, une partie de l'énergie s'échappe en route).

Le calcul ci-dessus ne détermine donc pas la facture d'électricité. Un ballon réel demande un peu plus d'énergie que ce bilan idéal sans pertes.

### Exercice 3 — Classer les modes de transfert

**Rappel des trois grammaires (chapitre) :**

- **Conduction** : transfert par contact, sans déplacement macroscopique de matière (conductivité $\lambda$).
- **Convection** : transfert par un fluide en mouvement — naturel (différences de densité) ou forcé (ventilateur, pompe) ; coefficient $h$.
- **Rayonnement** : transfert par ondes électromagnétiques, sans contact, traverse le vide ; loi $\Phi = \varepsilon \sigma A (T_1^4 - T_2^4)$.

**(1) Main sur une vitre froide**

**Dominante : conduction.** Le contact direct entre la peau et la surface froide établit un flux d'énergie à travers les tissus par conduction. En complément, la main cède aussi un flux de **rayonnement** vers le verre froid, mais le contact est le mécanisme qui domine la sensation d'« entrée » du froid dans la paume.

**(2) Air tiède montant le long d'un radiateur**

**Dominante : convection naturelle.** L'air chauffé au contact du radiateur devient moins dense et monte ; le mouvement naît des seules différences de densité, sans ventilateur ni pompe — définition même de la convection naturelle.

**(3) Chaleur d'un mur ensoleillé sans le toucher**

**Dominante : rayonnement.** Aucun contact et aucun fluide porteur ne sont nécessaires : l'énergie voyage sous forme d'ondes (essentiellement infrarouges) émises par le mur chaud vers la personne. C'est exactement pourquoi la chaleur du Soleil nous atteint à travers le vide.

## Chapitre 3 — Le premier principe comptable

### Exercice 1 — Où passent les 8 kWh manquants ?

## Raisonnement pas à pas

**Étape 1 — Définir le système et la frontière.**

Comme le rappelle le chapitre, tout bilan commence par « dessiner le périmètre ». Ici, on prend comme **système** la chaudière elle-même, sa flamme et ses circuits ; la **frontière** est la surface de la chaudière (parois, fumivore, dissipateurs) ; le **voisinage** est le local technique et l'atmosphère d'une part, le circuit d'eau de chauffage d'autre part.

Deux types d'énergie traversent cette frontière :
- de l'énergie chimique du gaz qui entre (on la compte comme une **entrée**, puisqu'elle est entièrement convertie en chaleur dans la chaudière) ;
- de la chaleur qui ressort vers l'eau utile (sortie utile) ;
- de la chaleur qui ressort vers le local technique (pertes parasites, sorties non utiles).

**Étape 2 — Appliquer la conservation de l'énergie.**

Le premier principe impose, pour un fonctionnement en régime permanent (la chaudière ne chauffe pas indéfiniment, donc $\Delta U = 0$) :

$$E_{entrée} = E_{sortie, utile} + E_{sortie, pertes}$$

$$100 \text{ kWh} = 92 \text{ kWh} + E_{pertes}$$

**Étape 3 — Calculer les pertes.**

$$E_{pertes} = 100 - 92 = 8 \text{ kWh}$$

Le bilan complet s'écrit donc :

$$100 \text{ kWh (gaz)} = 92 \text{ kWh (eau)} + 8 \text{ kWh (pertes)}$$

Aucun joule n'a disparu : les 8 kWh sont simplement ressortis ailleurs que dans le circuit d'eau.

**Étape 4 — Identifier les postes de pertes.**

Les 8 kWh se répartissent en trois postes (les ordres de grandeur sont ceux du chapitre) :

1. **Pertes par les fumées : environ 5 à 6 kWh.** Les gaz de combustion quittent la chaudière encore chauds (120 à 180 °C pour une chaudière standard) et emportent cette chaleur par le conduit de fumée. C'est le poste dominant, et c'est celui qu'on réduit en condensant la vapeur d'eau des fumées (d'où le rendement élevé des chaudières à condensation).

2. **Pertes par les parois : environ 1 à 2 kWh.** Le corps de la chaudière est chaud et rayonne vers le local technique. Cette chaleur quitte la frontière sans jamais atteindre l'eau.

3. **Pertes en standby et auxiliaires : environ 0,5 à 1 kWh.** Veilleuse, circulateur, électronique de commande : ces organes consomment de l'énergie qui n'est pas non plus livrée à l'eau chaude.

Vérification de la somme : $5 + 1{,}5 + 0{,}5 = 7$ à $8$ kWh, compatible avec les 8 kWh.

**Étape 5 — Calculer le rendement.**

Le rendement utile est le rapport entre l'énergie utile et l'énergie fournie :

$$\eta = \frac{E_{utile}}{E_{entrée}} = \frac{92}{100} = 0{,}92 = 92 \,\%$$

C'est typique d'une chaudière gaz à condensation moderne. Une chaudière ancienne plafonne autour de 70 à 80 %, avec des pertes par les fumées bien plus importantes.

---

## Résultat final

$$\boxed{100 \text{ kWh} = 92 \text{ kWh (eau)} + 8 \text{ kWh (pertes)}, \quad \eta = 92 \,\%}$$

Les 8 kWh manquants sont répartis entre les **fumées (~5 à 6 kWh)**, les **parois de la chaudière (~1 à 2 kWh)** et le **standby / les auxiliaires (~0,5 à 1 kWh)**. Ils ne sont pas perdus au sens de la conservation : ils sont dissipés vers le local technique et l'atmosphère.

---

## Erreurs fréquentes

- Écrire « les 8 kWh ont été perdus » : l'énergie ne disparaît pas, elle change de destination. Il faut dire qu'elle est **dissipée en pertes**.
- Oublier le poste auxiliaires (veilleuse, circulateur) alors que l'indice le signale explicitement.
- Confondre puissance et énergie : ici tout est en kWh, ce qui est déjà une énergie ; aucune durée n'est donnée, on ne peut donc pas raisonner en kW.
- Négliger le bilan d'entrée : le gaz entre aussi par la frontière et doit être compté.

### Exercice 2 — Durée de fonctionnement

## Raisonnement pas à pas

**Étape 1 — Identifier la relation à utiliser.**

Le chapitre rappelle la relation entre énergie, puissance et durée :

$$E = P \times t$$

avec $E$ en kWh, $P$ en kW et $t$ en heures. C'est exactement la « durée oubliée » dont parle le chapitre : la puissance seule ($3$ kW) ne dit rien de la consommation sans la durée.

**Étape 2 — Repérer les données et leurs unités.**

- Puissance : $P = 3 \text{ kW}$
- Énergie : $E = 12 \text{ kWh}$
- Durée : $t = ?$

Les unités sont cohérentes (kW et kWh), donc le quotient sera bien en heures.

**Étape 3 — Inverser la relation.**

$$t = \frac{E}{P} = \frac{12 \text{ kWh}}{3 \text{ kW}} = 4 \text{ h}$$

**Étape 4 — Convertir en minutes.**

$$t = 4 \text{ h} \times 60 \text{ min/h} = 240 \text{ min}$$

**Étape 5 — Contrôle de cohérence (cas limites et ordres de grandeur).**

Vérification en remplaçant : $P \times t = 3 \text{ kW} \times 4 \text{ h} = 12 \text{ kWh}$, ce qui retrouve bien l'énergie donnée. Si $P$ avait doublé ($6$ kW) pour la même énergie, la durée serait divisée par deux ($2$ h), ce qui est logique : plus l'appareil est puissant, moins il met de temps à livrer la même énergie.

---

## Résultat final

$$\boxed{t = \frac{E}{P} = \frac{12 \text{ kWh}}{3 \text{ kW}} = 4 \text{ heures} = 240 \text{ minutes}}$$

L'appareil a fonctionné pendant **4 heures**, soit **240 minutes**.

**Lecture physique :** un appareil puissant ($3$ kW) mais peu utilisé (4 h) ne consomme que $12$ kWh. Un appareil de $1$ kW tournant en continu $24$ h consommerait $24$ kWh, soit deux fois plus : c'est bien la durée qui fait la différence, pas la puissance seule.

---

## Erreurs fréquentes

- Multiplier au lieu de diviser : $3 \times 12 = 36$ n'a aucun sens ici (les unités kW × kWh ne donnent pas des heures).
- Oublier la conversion en minutes ($4 \times 60 = 240$, pas $40$).
- Mélanger les unités : si $E$ était en joules, il faudrait $1 \text{ kWh} = 3{,}6 \times 10^{6} \text{ J}$, et $P$ en watts, pour obtenir le temps en secondes. La cohérence des unités est la première chose à vérifier.

## Chapitre 5 — Carnot comme boussole

### Exercice 1 — COP de Carnot et part minimale du travail

### Étape 1 : Conversion des températures en kelvin

La première règle absolue en thermodynamique est de travailler en températures absolues pour évaluer les niveaux d'entropie. On utilise la relation de conversion $T\,[\mathrm{K}] = t\,[\mathrm{°C}] + 273{,}15$.

- Température de la source froide : $T_c = 10 + 273{,}15 = 283{,}15\,\mathrm{K}$
- Température du puits chaud : $T_h = 35 + 273{,}15 = 308{,}15\,\mathrm{K}$
- Écart de température (saut) : $\Delta T = T_h - T_c = 35 - 10 = 25\,\mathrm{K}$ (ou $308{,}15 - 283{,}15 = 25\,\mathrm{K}$).

### Étape 2 : Calcul du COP de Carnot en chauffage

En régime de chauffage, le service rendu est la chaleur livrée au puits chaud ($Q_h$). Le COP maximal théorique (plafond de Carnot) s'écrit :

$$COP_{\text{Carnot, ch}} = \frac{T_h}{T_h - T_c}$$

Application numérique :

$$COP_{\text{Carnot, ch}} = \frac{308{,}15}{25} \approx 12{,}3$$

### Étape 3 : Calcul du COP de Carnot en froid

En régime de froid, le service rendu est la chaleur prélevée à la source froide ($Q_c$). Le plafond de Carnot s'écrit :

$$COP_{\text{Carnot, froid}} = \frac{T_c}{T_h - T_c}$$

Application numérique :

$$COP_{\text{Carnot, froid}} = \frac{283{,}15}{25} \approx 11{,}3$$

*Vérification :* On retrouve bien la relation fondamentale liant les deux régimes pour une même machine et les mêmes limites : $COP_{\text{ch}} = COP_{\text{froid}} + 1$ (soit $11{,}3 + 1 = 12{,}3$).

### Étape 4 : Part minimale du travail dans la chaleur livrée

Le COP de chauffage est défini par $COP_{\text{ch}} = Q_h / W$. La part du travail $W$ dans la chaleur totale livrée $Q_h$ est donc l'inverse du COP :

$$\frac{W}{Q_h} = \frac{1}{COP_{\text{Carnot, ch}}} = \frac{1}{12{,}326} \approx 0{,}081$$

**Conclusion :** La part minimale du travail est d'environ **8,1 %**. Cela signifie que pour fournir 1 kWh de chaleur à 35 °C, il faut dépenser au minimum 0,081 kWh d'électricité (travail). Les 91,9 % restants sont gratuitement prélevés à la source à 10 °C.

### Exercice 2 — Comparaison de deux sources de chaleur et facteur de dégradation

### Étape 1 : Paramètres communs et conversion

Le puits chaud est commun aux deux cas : $T_h = 40\,\mathrm{°C}$, soit $T_h = 40 + 273{,}15 = 313{,}15\,\mathrm{K}$.

### Étape 2 : Cas A – Source à 20 °C

- Source froide : $T_c = 20 + 273{,}15 = 293{,}15\,\mathrm{K}$
- Saut de température : $\Delta T = 40 - 20 = 20\,\mathrm{K}$

Calcul des COP de Carnot :

$$COP_{\text{Carnot, ch}} = \frac{313{,}15}{20} \approx 15{,}7$$
$$COP_{\text{Carnot, froid}} = \frac{293{,}15}{20} \approx 14{,}7$$

### Étape 3 : Cas B – Source à 0 °C

- Source froide : $T_c = 0 + 273{,}15 = 273{,}15\,\mathrm{K}$
- Saut de température : $\Delta T = 40 - 0 = 40\,\mathrm{K}$

Calcul des COP de Carnot :

$$COP_{\text{Carnot, ch}} = \frac{313{,}15}{40} \approx 7{,}8$$
$$COP_{\text{Carnot, froid}} = \frac{273{,}15}{40} \approx 6{,}8$$

### Étape 4 : Commentaire sur le facteur de dégradation

En passant d'une source à 20 °C à une source à 0 °C, le saut de température $\Delta T$ double (de 20 K à 40 K). Observons l'impact sur les plafonds :

1. **En chauffage :** Le numérateur ($T_h$) reste strictement identique ($313{,}15\,\mathrm{K}$). Puisque le dénominateur ($\Delta T$) double, le COP de chauffage est **exactement divisé par deux** ($15{,}66 / 7{,}83 = 2$).
2. **En froid :** Le numérateur ($T_c$) diminue (de $293{,}15\,\mathrm{K}$ à $273{,}15\,\mathrm{K}$) tandis que le dénominateur ($\Delta T$) double. Le COP subit donc une **double peine** et est divisé par un facteur supérieur à deux ($14{,}66 / 6{,}83 \approx 2{,}15$).

**Conclusion :** À consigne de chauffage égale, la dégradation des performances due à une source plus froide est sévère. Le facteur de dégradation montre que la qualité de la source (sa température) est un levier au moins aussi puissant que la température de consigne du puits.

## Chapitre 7 — Le fluide frigorigène : un véhicule, pas un combustible

### Exercice 1 — Lire une table pression-température générique

**Étape 1 : Conversion des pressions relatives en pressions absolues**

La règle fondamentale énoncée dans le chapitre est que les tables de saturation utilisent des pressions absolues. Un manomètre ordinaire indique une pression relative (par rapport à la pression atmosphérique).
$$P_{\text{abs}} = P_{\text{rel}} + P_{\text{atm}}$$
- Aspiration : $P_{\text{asp}} = 2,2 + 1,0 = 3,2 \text{ bar abs}$.
- Refoulement : $P_{\text{ref}} = 13,8 + 1,0 = 14,8 \text{ bar abs}$.

**Étape 2 : Températures de saturation**

- Évaporation : Pour $P_{\text{asp}} = 3,2 \text{ bar abs}$, la table donne $T_{\text{evap}} = -10 \text{ °C}$.
- Condensation : Pour $P_{\text{ref}} = 14,8 \text{ bar abs}$, la table donne $T_{\text{cond}} = 40 \text{ °C}$.

**Étape 3 : Analyse de la surchauffe et du sous-refroidissement (et détection des incohérences)**

- *Surchauffe* : La surchauffe est définie par $\Delta T_{\text{sc}} = T_{\text{sortie évap}} - T_{\text{evap}}$.
L'énoncé indique $T_{\text{sortie évap}} = -15 \text{ °C}$. On aurait donc $\Delta T_{\text{sc}} = -15 - (-10) = -5 \text{ K}$.
*Analyse critique* : Une surchauffe négative est physiquement impossible pour de la vapeur en sortie d'évaporateur. Cela signifierait que la température de la vapeur est inférieure à sa température de saturation à la pression donnée, ce qui impliquerait la présence de liquide (rosée ou brouillard). C'est un fonctionnement anormal (retour de liquide) ou une erreur de mesure. Si l'on corrige l'hypothèse avec une sortie à $-5 \text{ °C}$ (comme suggéré par la logique de l'exercice), la surchauffe serait $\Delta T_{\text{sc}} = -5 - (-10) = +5 \text{ K}$, ce qui est une valeur normale.
- *Sous-refroidissement* : Le sous-refroidissement est défini par $\Delta T_{\text{sr}} = T_{\text{cond}} - T_{\text{sortie cond}}$.
L'énoncé indique $T_{\text{sortie cond}} = 41 \text{ °C}$. On aurait $\Delta T_{\text{sr}} = 40 - 41 = -1 \text{ K}$.
*Analyse critique* : Un sous-refroidissement négatif est également impossible. Un liquide à $41 \text{ °C}$ sous une pression de saturation correspondant à $40 \text{ °C}$ serait en réalité à l'état de vapeur (ou de mélange diphasique), ce qui contredit l'hypothèse d'un liquide quittant le condenseur.
*Conclusion* : Quand les températures lues contredisent la carte (la table P-T), c'est la mesure ou l'hypothèse qu'il faut interroger.

**Étape 4 : Rapport de compression**

Le rapport de compression $\tau$ se calcule exclusivement avec des pressions absolues :
$$\tau = \frac{P_{\text{ref, abs}}}{P_{\text{asp, abs}}} = \frac{14,8}{3,2} = 4,625$$
Un calcul avec les pressions relatives ($13,8 / 2,2 \approx 6,27$) n'aurait aucun sens physique.

### Exercice 2 — Pourquoi le fluide ne se consomme pas

**1. Pourquoi la masse de fluide est inchangée après 1000 h**

Le fluide frigorigène est un **véhicule**, pas un combustible : il transporte de la chaleur, il ne la fabrique pas et il ne se consume pas.

Dans un circuit étanche, la matière est confinée : à chaque tour du cycle, le même fluide change d'état et d'enthalpie, mais sa quantité de matière est conservée.

- À l'évaporateur, le liquide s'évapore en absorbant de la chaleur :
  $$\dot{Q}_{\text{évap}} = \dot{m}\,(h_1 - h_4)$$
  où $\dot{m}$ est le débit massique, $h_1$ l'enthalpie de la vapeur sortante et $h_4$ l'enthalpie du liquide après détente.
- Au compresseur, le fluide est comprimé : le travail $\dot{W}$ lui est fourni.
- Au condenseur, la vapeur se condense en restituant la chaleur.
- Par la détente, le fluide revient à la pression basse et retourne à l'évaporateur.

**L'énergie traverse le circuit** (elle y entre sous forme de travail du compresseur et sort sous forme de chaleur au condenseur, selon le bilan du cycle) ; **la matière, elle, reste** et revient au même point à chaque tour. D'où la mesure : même masse au début et après 1000 h, pourvu que le circuit reste étanche.

**2. Ce qui se passerait en cas de fuite**

Une fuite retire de la matière du circuit. Conséquences en chaîne :

1. la **charge** de fluide diminue ;
2. la **pression basse** chute (moins de matière pour saturer le volume de l'évaporateur) ;
3. la **capacité** $\dot{Q}_{\text{évap}}$ baisse, car $\dot{m}$ diminue ;
4. le fluide perdu peut entraîner de l'huile, ce qui nuit au compresseur.

**3. Pourquoi l'air entrant dans un circuit en dépression est plus gênant qu'une simple perte de fluide**

Si la fuite est située dans une partie du circuit dont la pression est **inférieure à la pression atmosphérique**, l'air est aspiré vers l'intérieur : le circuit « perd » du fluide **et** gagne de l'air.

Or l'air est un **non-condensable** : aux pressions de service du cycle, il ne se condense pas. Il s'accumule alors dans le condenseur et provoque :

- une **perte de surface d'échange** utile (l'air occupe du volume) ;
- une **augmentation de la pression haute**, car la pression totale s'additionne : $p_{\text{tot}} = p_{\text{fluide}} + p_{\text{air}}$ ;
- un **travail du compresseur** plus élevé ;
- une **baisse de capacité** du cycle.

On perd donc **deux fois** : par manque de fluide (charge réduite) **et** par présence d'un non-condensable qui dégrade l'échange et force la pression haute. C'est plus grave qu'une simple perte de charge, qui au moins ne pollue pas le condenseur.

---

**Résultat final.** Le fluide ne se consomme pas parce que le circuit est une boucle fermée : l'énergie le traverse, la matière y reste. Une fuite fait chuter la charge, la pression basse et la capacité ; une fuite en dépression laisse en plus entrer de l'air, **non-condensable** qui s'accumule au condenseur, fait monter la pression haute et dégrade encore le cycle.

### Exercice 3 — Comparer deux fluides hypothétiques sur trois critères

**Rappel des données**

| Critère | Fluide A | Fluide B |
|---|---|---|
| Pression de saturation à −10 °C | 2,4 bar abs | 4,6 bar abs |
| Chaleur latente à −10 °C | 180 kJ/kg | 290 kJ/kg |
| Température critique | 42 °C | 96 °C |

Applications :
- **(a)** chambre à −10 °C, condenseur à 35 °C ;
- **(b)** pompe à chaleur, condenseur à 70 °C.

---

**1. Comparaison sur les trois critères**

**(i) Pression de saturation à −10 °C**

- A : 2,4 bar abs → environ 1,4 bar relatif ($2,4 - 1$) : **à peine au-dessus de l'atmosphère**.
- B : 4,6 bar abs → environ 3,6 bar relatif : pression d'évaporation nettement **supérieure à 1 bar abs**, donc confortable pour éviter l'entrée d'air.

Le chapitre demande une pression de saturation **modérément supérieure à la pression atmosphérique** à la température d'évaporation : B répond mieux ; A est limite (risque que des fuites aspirent de l'air si la pression relative devient nulle ou négative localement).

**(ii) Chaleur latente à −10 °C**

- A : $L_A = 180\ \mathrm{kJ/kg}$
- B : $L_B = 290\ \mathrm{kJ/kg}$

À chaleur déplacée $\dot{Q}$ donnée, le débit massique est approximativement $\dot{m} \approx \dot{Q}/L$ : B nécessite **moins de masse** pour le même transport d'énergie → compresseur et tuyauteries potentiellement moins sollicités en débit massique.

**(iii) Température critique**

Il faut une marge nette entre $T_c$ et la température de condensation $T_{\text{cond}}$ :

- **Application (a)**, $T_{\text{cond}} = 35\ \mathrm{°C}$ :
  - A : $T_c - T_{\text{cond}} = 42 - 35 = 7\ \mathrm{K}$ seulement → très près du point critique ; la chaleur latente y est fortement réduite, le plateau de condensation tend à disparaître (changement de régime, comme le décrit le chapitre).
  - B : $T_c - T_{\text{cond}} = 96 - 35 = 61\ \mathrm{K}$ → **marge confortable**.
- **Application (b)**, $T_{\text{cond}} = 70\ \mathrm{°C}$ :
  - A : $T_c = 42\ \mathrm{°C} < 70\ \mathrm{°C}$ → **impossible de condenser** à 70 °C : la condensation exige $T_{\text{cond}} < T_c$.
  - B : $T_c - T_{\text{cond}} = 96 - 70 = 26\ \mathrm{K}$ → marge correcte.

---

**2. Choix pour chaque application**

**(a) Chambre à −10 °C, condenseur à 35 °C : fluide B**

- Pression d'évaporation plus élevée et clairement au-dessus de l'atmosphère → moins de risque d'entrée d'air.
- Marge critique de 61 K vs 7 K pour A → condensation sous-critique ordinaire avec plateau de chaleur latente utile.
- Latente plus élevée (290 vs 180 kJ/kg) → débit massique plus faible pour un même $\dot{Q}$.

**Réserve indispensable** : l'énoncé ne donne pas le **volume massique** de la vapeur à l'aspiration, ni la **capacité volumétrique**. Or c'est elle qui commande la taille du compresseur, pas la latente seule. On ne peut donc pas conclure sur le compresseur sans ces données — limite volontaire de l'exercice.

**(b) Pompe à chaleur, condenseur à 70 °C : fluide B (A éliminé)**

- A est **écarté d'emblée** : $T_c = 42\ \mathrm{°C} < 70\ \mathrm{°C}$, la condensation à 70 °C est thermodynamiquement impossible pour ce fluide.
- B reste seul candidat ($T_c = 96\ \mathrm{°C}$, marge de 26 K), malgré une pression d'aspiration plus élevée qu'A à −10 °C.

---

**Résultat final.**
- **(a) → fluide B**, sous réserve de vérifier la capacité volumétrique (donnée absente).
- **(b) → fluide B** par défaut, A étant éliminé car $T_c < T_{\text{cond}}$.

On retrouve la leçon du chapitre : il n'y a pas de « meilleur fluide » en absolu, c'est la **compatibilité entre les propriétés et les niveaux de température demandés** qui décide. Un vrai choix exige en plus le volume massique, la compatibilité huile–matériaux et les classes de sécurité : trois colonnes ne suffisent jamais.

## Chapitre 8 — Compresseur : le prix du saut de pression

### Exercice 1 — Estimer la puissance électrique pour 3 kW thermiques à COP 4

## Énoncé

Une pompe à chaleur fournit $P_{\text{thermique}} = 3\ \text{kW}$ de chaleur dans la maison avec un COP de 4. Quelle est la puissance électrique appelée ? Que devient ce chiffre si, par grand froid, le COP tombe à 2,5 pour le même service thermique ?

---

## Rappel du chapitre

La relation centrale du chapitre 8 est :

$$P_{\text{électrique}} = \frac{P_{\text{thermique}}}{\mathrm{COP}}$$

La puissance **thermique** est le service rendu (chaleur déplacée vers la maison). La puissance **électrique** est ce que l’on paie à la prise. Le COP relie les deux ; il n’est pas une constante intrinsèque de l’appareil.

---

## Étape 1 — Cas nominal : COP = 4

On applique directement la formule :

$$P_{\text{électrique}} = \frac{P_{\text{thermique}}}{\mathrm{COP}} = \frac{3\ \text{kW}}{4} = 0{,}75\ \text{kW}$$

**Interprétation :** la machine déplace $3\ \text{kW}$ de chaleur vers la maison en appelant $0{,}75\ \text{kW}$ d’électricité. Les autres $2{,}25\ \text{kW}$ ne sont pas « fabriqués » par le compresseur : ils sont prélevés sur la source extérieure (air, eau, sol), conformément au second principe.

**Résultat intermédiaire :**

$$\boxed{P_{\text{électrique}} = 0{,}75\ \text{kW} \quad (\mathrm{COP} = 4)}$$

---

## Étape 2 — Grand froid : COP = 2,5, même service thermique

On garde $P_{\text{thermique}} = 3\ \text{kW}$, on remplace le COP :

$$P'_{\text{électrique}} = \frac{3\ \text{kW}}{2{,}5} = 1{,}2\ \text{kW}$$

**Variation relative :**

$$\frac{\Delta P}{P} = \frac{1{,}2 - 0{,}75}{0{,}75} = \frac{0{,}45}{0{,}75} = 0{,}60 = +60\ \%$$

Le rapport des puissances électriques est aussi simplement l’inverse des COP :

$$\frac{P'_{\text{électrique}}}{P_{\text{électrique}}} = \frac{\mathrm{COP}_{\text{nominal}}}{\mathrm{COP}_{\text{grand froid}}} = \frac{4}{2{,}5} = 1{,}6$$

**Résultat final :**

$$\boxed{P_{\text{électrique}} = 1{,}2\ \text{kW} \quad (\mathrm{COP} = 2{,}5), \quad +60\ \% \text{ par rapport au cas nominal}}$$

---

## Ce que cet exercice montre

1. **Un COP n’est pas une constante de l’appareil.** C’est une valeur attachée à un point de fonctionnement : température de source (extérieur), température de destination (maison), débit, état des échangeurs.
2. **Par grand froid, le même service coûte plus cher.** La source est plus froide, le rapport de pression $\tau = p_{\text{refoulement}} / p_{\text{aspiration}}$ augmente, le travail par kilogramme augmente et le COP chute (lien avec le chapitre 9 et la boussole de Carnot du chapitre 5).
3. **L’ordre de grandeur est important pour le dimensionnement électrique :** $0{,}75\ \text{kW}$ en régime courant contre $1{,}2\ \text{kW}$ en pointe froide, à puissance thermique utile inchangée.

---

## Erreurs fréquentes

- Utiliser $P_{\text{électrique}} = P_{\text{thermique}} \times \mathrm{COP}$ (on multiplierait au lieu de diviser : $3 \times 4 = 12\ \text{kW}$, absurde).
- Confondre puissance thermique appelée et puissance électrique appelée.
- Croire que le COP reste identique quelle que soit la température extérieure.

**Réponse finale claire :** $0{,}75\ \text{kW}$ pour COP 4 ; $1{,}2\ \text{kW}$ pour COP 2,5, soit une hausse de $60\ \%$ pour exactement le même confort thermique.

### Exercice 2 — Comparer une marche continue à faible régime et des cycles marche-arrêt fréquents.

**1. Analyse de la première solution (vitesse fixe)**

Le compresseur délivre une puissance thermique de $P_{\text{th, marche}} = 6 \text{ kW}$ avec un $\text{COP}_1 = 3,2$.
La puissance électrique qu'il appelle lorsqu'il est en marche vaut :
$$P_{\text{élec, marche}} = \frac{P_{\text{th, marche}}}{\text{COP}_1} = \frac{6}{3,2} = 1,875 \text{ kW}$$
Puisque la maison ne demande que $P_{\text{th}} = 2 \text{ kW}$, le compresseur ne peut pas tourner en continu sans dépasser la consigne. Il fonctionne par cycles. Le rapport cyclique $r$ (fraction du temps de marche) est dicté par le bilan d'énergie sur une période complète :
$$r = \frac{P_{\text{th}}}{P_{\text{th, marche}}} = \frac{2}{6} = \frac{1}{3}$$
La machine tourne donc un tiers du temps. Sa puissance électrique moyenne sur l'heure (ou la journée) est :
$$P_{\text{élec, moy1}} = P_{\text{élec, marche}} \times r = 1,875 \times \frac{1}{3} = 0,625 \text{ kW}$$

**2. Analyse de la seconde solution (vitesse variable)**

Le variateur de fréquence adapte la vitesse du compresseur pour que la puissance thermique délivrée corresponde exactement à la demande : $P_{\text{th}} = 2 \text{ kW}$ en continu. Le $\text{COP}_2$ s'établit à $4$.
La puissance électrique appelée est alors constante :
$$P_{\text{élec, moy2}} = \frac{P_{\text{th}}}{\text{COP}_2} = \frac{2}{4} = 0,5 \text{ kW}$$

**3. Comparaison énergétique et confort**

L'écart de puissance électrique moyenne est :
$$\Delta P = P_{\text{élec, moy1}} - P_{\text{élec, moy2}} = 0,625 - 0,5 = 0,125 \text{ kW}$$
Sur une journée de 24 heures (en supposant cette demande constante, ce qui est une hypothèse d'école), l'économie d'énergie réalisée par la seconde solution est :
$$\Delta E = 0,125 \times 24 = 3 \text{ kWh par jour}$$

*Sur le plan du confort*, la solution à vitesse fixe impose des oscillations de température (la maison chauffe puis refroidit), des appels de courant importants à chaque démarrage, des à-coups de pression dans les tuyauteries et une usure mécanique accrue. La solution à vitesse variable maintient une température stable, supprime les pics de courant et, en mode refroidissement, permet une marche prolongée à faible régime qui favorise la condensation de l'humidité sur l'évaporateur, améliorant ainsi le confort ressenti.

**4. Discussion : quand l'avantage de la vitesse variable disparaît-il ?**

Le gain de la vitesse variable ne vient pas de l'électronique elle-même, mais du fait qu'à débit réduit, les échangeurs travaillent plus près des températures de source, ce qui abaisse le rapport de pression $\tau$ et améliore le COP. Cet avantage peut s'annuler dans plusieurs cas :
- **Contrainte de retour d'huile** : Un compresseur ne peut pas ralentir indéfiniment. Il doit maintenir une vitesse minimale suffisante pour que la vitesse du gaz dans les conduites entraîne l'huile vers le carter. Si la charge thermique demandée est très faible, la machine atteint cette vitesse minimale et doit repasser en cycles marche-arrêt, annulant le bénéfice de la modulation.
- **Sous-dimensionnement des échangeurs** : Si les surfaces d'échange sont trop justes, réduire le débit de fluide ne permet pas de rapprocher suffisamment les pressions d'aspiration et de refoulement. Le rapport $\tau$ ne baisse pas, et le COP ne s'améliore pas à faible régime.
- **Pertes de la carcasse et de l'électronique** : Le variateur et le moteur génèrent des pertes électriques qui se dissipent en chaleur. Si le compresseur est installé dans le volume chauffé, ces pertes participent au chauffage (la frontière du bâtiment les inclut). S'il est dans un local non chauffé ou à l'extérieur, ces pertes sont évacuées vers l'air ambiant et constituent une dégradation du rendement global, particulièrement pénalisante à très faible régime où le rendement du moteur peut chuter.

*Conclusion* : Le raisonnement correct porte donc sur le *système* complet (compresseur, échangeurs, régulation et emplacement) et non sur le seul variateur de fréquence.

### Exercice 3 — Expliquer pourquoi un compresseur chaud n’est pas un chauffage gratuit

## Énoncé

Après une longue marche, la carcasse d’un compresseur est chaude. Quelqu’un affirme : « Tant mieux, cette chaleur s’ajoute gratuitement au chauffage. » Réfutez cette affirmation en distinguant **la source d’énergie**, **la source de chaleur** et **le comptage du COP**.

---

## Rappels du chapitre

- $w = h_2 - h_1$ : le compresseur reçoit du travail ; il ne crée pas d’énergie.
- $\eta_{\text{is}} = (h_{2s} - h_1)/(h_2 - h_1) < 1$ : une partie du travail réel reste dans le gaz sous forme de chaleur ($h_2 - h_{2s}$).
- Dans une machine hermétique, les pertes du moteur se retrouvent dans le gaz et dans la carcasse.
- $P_{\text{électrique}} = P_{\text{thermique}} / \mathrm{COP}$ : le COP compte le service utile, pas les fuites de chaleur vers l’environnement du compresseur.

---

## Étape 1 — D’où vient la chaleur de la carcasse ?

Deux origines, **toutes deux déjà payées** :

1. **Pertes électriques et mécaniques du groupe motocompresseur :** frottements, résistances du moteur, pertes dans le variateur. Ces pertes proviennent de l’électricité appelée au bornier.
2. **Chaleur du gaz refoulé et surchauffe de décharge :** le gaz sort à $h_2 > h_{2s}$ ; l’irréversibilité $h_2 - h_{2s}$ a été payée par le travail du compresseur et réchauffe le gaz, qui transmet ensuite une partie de cette chaleur à la carcasse.

Aucune de ces deux contributions n’apparaît « sans contrepartie ». Le compresseur est un **transporteur** (et un dissipateur partiel), pas une **source d’énergie**.

---

## Étape 2 — Source d’énergie vs source de chaleur

| Notion | Rôle dans le cycle | Caractère |
|---|---|---|
| **Source d’énergie** | Électricité au bornier (+ chaleur prélevée sur la source extérieure via l’évaporateur) | Ce que l’on paie / ce que l’on prélève |
| **Source de chaleur « utile »** | Sortie du condenseur vers la maison | Service rendu, compté dans $P_{\text{thermique}}$ |
| **Chaleur de carcasse** | Dissipation vers l’environnement immédiat du compresseur | Pertes du système de compression |

L’affirmation confond **source d’énergie** et **source de chaleur** : la carcasse émet bien de la chaleur, mais cette chaleur est une **dégradation d’énergie déjà entrée** dans le système, pas un apport supplémentaire gratuit.

---

## Étape 3 — Bilan du premier principe

Sur un volume de contrôle englobant la pompe à chaleur :

$$\underbrace{Q_{\text{maison}}}_{\text{condenseur}} + \underbrace{Q_{\text{cercle}}}_{\text{chaleur de carcasse et pertes hors cycle}} = W_{\text{élec}} + \underbrace{Q_{\text{source}}}_{\text{évaporateur}}$$

avec $W_{\text{élec}} > 0$ et $Q_{\text{source}} > 0$ pour une pompe à chaleur en chauffage.

- Si la carcasse est **à l’intérieur** du volume chauffé : $Q_{\text{cercle}}$ est **récupéré** dans la pièce. Cela améliore légèrement le bilan **global bâtiment**, mais :
  - ce n’est pas une création d’énergie ;
  - ces pertes **ne doivent pas être comptées deux fois** (une fois comme « chauffage gratuit », une fois dans le COP) ;
  - elles ne changent pas la définition $\mathrm{COP} = Q_{\text{maison}} / W_{\text{élec}}$ sur le service **nominal** du cycle, sauf à redéfinir une frontière qui inclut la carcasse.
- Si la carcasse est **dehors** : la même chaleur est perdue dans l’air ambiant et ne contribue en rien au service rendu.

Dans les deux cas, l’énergie totale entrée ($W_{\text{élec}} + Q_{\text{source}}$) reste égale à l’énergie totale sortie : le premier principe est intact. On ne peut pas « inventer » un apport thermique sans le déduire de l’électricité ou de la source extérieure.

---

## Étape 4 — Comptage du COP

Le COP du chapitre mesure le **service thermique utile** rapporté à l’**électricité appelée** :

$$\mathrm{COP} = \frac{P_{\text{thermique utile (condenseur)}}}{P_{\text{électrique}}}$$

- La chaleur de carcasse n’entre **ni** au numérateur (ce n’est pas le service rendu au condenseur, sauf si l’on change délibérément la frontière du bilan), **ni** au dénominateur en plus de $W_{\text{élec}}$.
- « Compter » la chaleur de carcasse comme un gain gratuit, tout en comptant le COP sur le seul condenseur, reviendrait à **double comptage** : la même énergie apparaîtrait deux fois dans les sorties.
- Si l’on inclut volontairement la carcasse dans le « chauffage utile », il faut recalculer le bilan sur cette nouvelle frontière : le COP apparent monte un peu, mais l’électricité appelée ne diminue pas — on ne gagne rien « gratuitement », on change juste la définition de ce que l’on appelle service utile.

---

## Étape 5 — Un compresseur anormalement chaud est un symptôme, pas un avantage

Une température de carcasse ou de refoulement anormalement élevée signale plutôt :

- un **rapport de pression $\tau$ trop grand** (condenseur encrassé, évaporateur sous-alimenté) ;
- un **rendement isentropique dégradé** (irréversibilités, fuites internes) ;
- une **température de refoulement excessive** (huile, matériaux, surchauffe à évacuer au condenseur) ;
- un **défaut d’huile** ou de lubrification.

Transformer ce symptôme en « chauffage gratuit » revient à confondre **inefficacité dissipée** et **service utile**.

---

## Réponse modèle (rédaction attendue)

> La chaleur de la carcasse n’est pas gratuite : elle provient de l’électricité consommée (pertes moteur, frottements) et du gaz refoulé surchauffé par le travail de compression déjà payé. Le compresseur n’est pas une source d’énergie, seulement un élément du circuit qui dissipe une partie de l’input. Si la carcasse est dans le volume chauffé, cette chaleur est récupérée, mais elle ne crée rien : le premier principe impose que la somme des chalurs délivrées reste égale à l’électricité plus la chaleur prélevée sur la source. Compter deux fois cette chaleur (dans le COP et comme apport supplémentaire) est une erreur. Si la carcasse est à l’extérieur, la chaleur est perdue. Enfin, une carcasse anormalement chaude est plutôt le signe d’un $\tau$ trop élevé, d’un rendement isentropique dégradé ou d’un problème d’huile — un défaut, pas un avantage.

---

## Critères d’une bonne réponse

1. **Distinction explicite** source d’énergie / source de chaleur utile / pertes de carcasse.
2. **Bilan du premier principe** énoncé (entrées = sorties), sans énergie créée.
3. **Comptage du COP** clarifié : pas de double comptage ; service utile vs pertes.
4. **Deux cas d’emplacement** intérieur (récupération de pertes) vs extérieur (perte totale).
5. **Lien avec le chapitre :** $h_2 - h_{2s}$, $\eta_{\text{is}}$, pertes hermétiques, éventuellement $\tau$ et température de refoulement.
6. **Conclusion ferme :** le compresseur chaud n’est pas un chauffage gratuit ; l’énergie est conservée et déjà payée.

---

## Erreurs fréquentes

- Dire « l’électricité devient de la chaleur donc c’est gratuit » : c’est exactement ce que paie l’utilisateur, ce n’est pas gratuit.
- Oublier la chaleur prélevée sur la source extérieure dans le bilan global.
- Compter la chaleur de carcature deux fois (COP et apport additionnel).
- Confondre « température élevée = bonne performance » alors que le chapitre associe plutôt le refoulement chaud à un $\tau$ élevé ou à un $\eta_{\text{is}}$ dégradé.
- Invoquer un « COP avec chaleur de carcasse » sans redéfinir la frontière du bilan.

**Réponse finale claire :** la chaleur de carcasse est une **récupération de pertes déjà payées** (ou une perte si le compresseur est hors de la zone chauffée), pas une création d’énergie. Elle ne s’ajoute pas « gratuitement » au service rendu sans risque de double comptage ; le premier principe et la définition du COP restent inchangés. Un compresseur anormalement chaud est d’abord un **signal d’alerte** (refoulement trop chaud, $\tau$ trop grand, $\eta_{\text{is}}$ dégradé, condenseur encrassé), pas un avantage.

## Chapitre 9 — COP : bien le définir, bien le lire

### Exercice 1 — COP froid, COP chauffage et pertes hors fluide

**Données de l'énoncé**

- Chaleur prélevée à l'évaporateur (côté froid) : $Q_c = 3\;\text{kW}$
- Travail électrique fourni au compresseur : $W = 1\;\text{kW}$
- On suppose d'abord un compresseur hermétique dont les pertes sont intégralement récupérées dans le fluide.

---

### 1. Calcul du $COP_{\text{froid}}$

Par définition donnée au chapitre :

$$COP_{\text{froid}} = \frac{Q_c}{W}$$

Application numérique :

$$COP_{\text{froid}} = \frac{3}{1} = 3$$

> **Résultat :** $COP_{\text{froid}} = 3$ (sans unité, c'est un rapport de puissances).

---

### 2. Calcul du $COP_{\text{chauffage}}$

Le premier principe appliqué au cycle, avec pertes du compresseur récupérées dans le fluide, donne :

$$Q_h = Q_c + W$$

$$Q_h = 3 + 1 = 4\;\text{kW}$$

Par définition :

$$COP_{\text{chauffage}} = \frac{Q_h}{W} = \frac{4}{1} = 4$$

On vérifie la relation mise en évidence dans le chapitre :

$$COP_{\text{chauffage}} = COP_{\text{froid}} + 1 \quad \Longrightarrow \quad 4 = 3 + 1 \;\checkmark$$

> **Résultat :** $COP_{\text{chauffage}} = 4$.

---

### 3. Prise en compte d'une perte de 0,1 kW vers la salle de machine

On découvre que sur le 1 kW absorbé par le compresseur, une fraction $W_{\text{perte}} = 0{,}1\;\text{kW}$ est dissipée directement dans l'air de la salle de machine et **n'est pas récupérée dans le fluide frigorigène**. Le bilan énergétique sur le fluide devient :

$$Q_h^{\text{(fluide)}} = Q_c + (W - W_{\text{perte}}) = 3 + (1 - 0{,}1) = 3{,}9\;\text{kW}$$

Le périmètre du COP chauffage « au condenseur » (chaleur effectivement transmise au circuit d'eau ou d'air de distribution) utilise ce $Q_h$ réduit, mais le dénominateur reste la puissance électrique totale tirée au bornier, soit $W = 1\;\text{kW}$ :

$$COP_{\text{chauffage, condenseur}} = \frac{3{,}9}{1} = 3{,}9$$

> **Résultat :** le COP chauffage baisse à $3{,}9$.

---

### 4. Interprétation physique et piège à éviter

- Les $0{,}1\;\text{kW}$ perdus **réchauffent la salle de machine**. Si cette salle fait partie du volume chauffé utile, cette chaleur peut être comptée comme service rendu, et le COP « bâtiment » retrouverait 4. Si la salle est un local technique non chauffé (garage, extérieur), cette chaleur est perdue.
- La relation $COP_{\text{chauffage}} = COP_{\text{froid}} + 1$ reste vraie **pour le flux qui traverse effectivement le cycle thermodynamique** (ici $3{,}9/0{,}9 = 4{,}33$ et $3/0{,}9 = 3{,}33$, différence = 1). Elle ne s'applique plus au rapport mesuré au bornier quand une partie du travail fuit hors du fluide avant d'atteindre le condenseur.
- **Leçon de périmètre :** dès qu'une puissance quitte le contour « machine + fluide », il faut expliciter où elle est comptée. Un COP sans périmètre précisé devient illisible.

---

**Récapitulatif final**

| Grandeur | Valeur |
|---|---:|
| $COP_{\text{froid}}$ | $3$ |
| $COP_{\text{chauffage}}$ (pertes récupérées) | $4$ |
| $COP_{\text{chauffage}}$ (0,1 kW perdu hors fluide) | $3{,}9$ |

### Exercice 2 — Réconciliation d'un COP unité de 4 et d'un COP installation de 2,8

## Objectif

L'exercice demande de passer, par un calcul explicite, d'un **COP unité de 4** (chiffre de fiche technique) à un **COP installation de 2,8** (chiffre relevé sur site), en ajoutant progressivement les postes qui séparent les deux périmètres. La démarche consiste à élargir, étape par étape, le contour de comptage, au numérateur comme au dénominateur, en restant cohérent avec la règle d'or du chapitre : *numérateur et dénominateur mesurés au même endroit, pendant le même temps, avec la même unité*.

---

## Étape 1 — Clarifier le périmètre du « COP unité = 4 »

Le chapitre rappelle que le COP machine se lit « au bornier de l'unité », ce qui inclut en principe le compresseur et les ventilateurs qui équipent les échangeurs. Or l'énoncé fournit séparément la puissance du compresseur ($1{,}00$ kW) et celle du ventilateur extérieur ($0{,}10$ kW). Deux lectures sont possibles :

- **Lecture A (retenue ici, cohérente avec la suite numérique de l'énoncé)** : le « COP unité » annoncé est construit sur le seul compresseur. On a alors $W_{\text{comp}} = 1{,}00$ kW et, par définition du COP chauffage, $Q_h = COP \times W = 4 \times 1{,}00 = 4{,}00$ kW au condenseur.
- **Lecture B (périmètre machine au sens strict du chapitre)** : le ventilateur extérieur serait déjà inclus dans le COP de 4, ce qui conduirait à un $W$ machine de $1{,}10$ kW et à un $Q_h$ de $4{,}40$ kW. Cette lecture n'est pas compatible avec les valeurs numériques fournies pour la suite, et l'énoncé invite clairement à traiter le ventilateur comme un auxiliaire à ajouter. On l'écarte donc, mais on la signale : face à une fiche réelle, la question « ce 4 inclut-il le ventilateur ? » doit être posée.

On retient donc :

$$Q_{h,\text{condenseur}} = 4{,}00 \text{ kW}, \qquad W_{\text{comp}} = 1{,}00 \text{ kW}, \qquad COP_{\text{unité (comp.)}} = 4{,}00.$$

---

## Étape 2 — Ajouter les auxiliaires électriques (COP système intermédiaire)

On élargit le dénominateur à tous les postes électriques qui participent au fonctionnement de l'installation, hors dégivrage et appoint :

| Poste | Puissance |
|---|---:|
| Compresseur | $1{,}00$ kW |
| Ventilateur extérieur | $0{,}10$ kW |
| Pompe primaire (côté source) | $0{,}08$ kW |
| Pompe secondaire (côté distribution) | $0{,}12$ kW |
| Régulation, actionneurs, veille active | $0{,}03$ kW |
| **Sous-total auxiliaires** | **$0{,}33$ kW** |
| **Total électricité (hors dégivrage/appoint)** | **$1{,}33$ kW** |

Le numérateur reste, à ce stade, la chaleur mesurée au condenseur ($4{,}00$ kW). On obtient un COP système intermédiaire :

$$COP_{\text{interm.}} = \frac{4{,}00}{1{,}33} \approx 3{,}01.$$

> **Remarque sur la chaleur dissipée par les auxiliaires.** Les pertes des pompes et du ventilateur intérieur réchauffent légèrement le fluide ou l'air qu'ils traversent : une partie de leur électricité se retrouve donc *déjà* dans le flux thermique mesuré en aval si les capteurs sont placés après eux. Le chapitre recommande de compter cette électricité **une fois au dénominateur, et de ne pas la créditer une seconde fois au numérateur**, pour éviter un double comptage flatteur. On conserve donc $Q_h = 4{,}00$ kW au numérateur.

Le COP a déjà perdu presque un point, sans qu'aucune pièce de la machine n'ait changé : seul le crayon a changé de contour.

---

## Étape 3 — Intégrer les pertes de distribution

L'énoncé indique que $5\,\%$ de la chaleur produite n'arrive pas au local (pertes dans les tuyauteries, ballons, gaines). Sur $4{,}00$ kW au condenseur :

$$Q_{\text{perdue}} = 0{,}05 \times 4{,}00 = 0{,}20 \text{ kW},$$
$$Q_{\text{livrée}} = 4{,}00 - 0{,}20 = 3{,}80 \text{ kW}.$$

Le dénominateur reste, à ce stade, $1{,}33$ kW. On aurait alors :

$$COP_{\text{avec pertes}} = \frac{3{,}80}{1{,}33} \approx 2{,}86.$$

---

## Étape 4 — Traiter le dégivrage et l'appoint (point délicat)

L'énoncé groupe sous un seul poste « dégivrage et appoint moyennés » une puissance de $0{,}03$ kW. Ce regroupement mérite discussion, car les deux phénomènes n'ont pas le même statut thermodynamique :

- **Le dégivrage** (inversion de cycle ou gaz chaud) consomme de l'électricité *sans livrer de chaleur utile au bâtiment* pendant sa durée : tout passe au dénominateur, rien au numérateur.
- **L'appoint électrique** (résistance dans le ballon) obéit à la règle posée explicitement au chapitre : *une résistance électrique a un COP de 1*, c'est-à-dire qu'un kWh électrique entré ressort intégralement en kWh thermique. Il doit donc être compté **à la fois au dénominateur et au numérateur**.

L'énoncé ne précisant pas la répartition entre dégivrage et appoint, on examine deux cas limites pour montrer que le résultat final est robuste.

### Cas 1 — Les $0{,}03$ kW sont intégralement du dégivrage

$$W_{\text{total}} = 1{,}33 + 0{,}03 = 1{,}36 \text{ kW}, \qquad Q_{\text{utile}} = 3{,}80 \text{ kW}.$$

$$COP_{\text{install}} = \frac{3{,}80}{1{,}36} \approx 2{,}79.$$

### Cas 2 — Les $0{,}03$ kW sont intégralement de l'appoint électrique (COP = 1)

L'appoint apporte alors $0{,}03$ kW de chaleur utile en plus des $3{,}80$ kW de la PAC :

$$W_{\text{total}} = 1{,}36 \text{ kW}, \qquad Q_{\text{utile}} = 3{,}80 + 0{,}03 = 3{,}83 \text{ kW}.$$

$$COP_{\text{install}} = \frac{3{,}83}{1{,}36} \approx 2{,}82.$$

### Conclusion de l'étape

Dans les deux cas limites, l'arrondi à un chiffre après la virgule donne **$2{,}8$**. Toute répartition intermédiaire (par exemple $0{,}02$ kW de dégivrage + $0{,}01$ kW d'appoint) conduit à un résultat compris entre $2{,}79$ et $2{,}82$, donc au même $2{,}8$ affiché. C'est ce qui permet à l'énoncé d'affirmer un COP installation de $2{,}8$ sans avoir à préciser la part exacte du dégivrage et de l'appoint — mais cette robustesse doit être **démontrée**, et non supposée.

---

## Étape 5 — Synthèse et réconciliation

| Périmètre | Numérateur (kW) | Dénominateur (kW) | COP |
|---|---:|---:|---:|
| Unité (compresseur seul) | $4{,}00$ | $1{,}00$ | $4{,}00$ |
| + auxiliaires | $4{,}00$ | $1{,}33$ | $\approx 3{,}01$ |
| + pertes de distribution | $3{,}80$ | $1{,}33$ | $\approx 2{,}86$ |
| + dégivrage / appoint | $3{,}80$ à $3{,}83$ | $1{,}36$ | $\approx 2{,}79$ à $2{,}82$ |

Arrondi à une décimale, le COP d'installation vaut **$2{,}8$**, conformément au relevé de l'énoncé.

**Les deux chiffres — 4 et 2,8 — ne se contredisent pas : ils répondent à deux questions différentes.** Le premier décrit la machine seule, au banc d'essai, à régime stabilisé, dans un périmètre restreint. Le second décrit l'installation réelle, avec ses auxiliaires, ses pertes de distribution, ses épisodes de dégivrage et son éventuel appoint, sur la période considérée. Aucun des deux n'est « faux » ; prétendre que l'un « corrige » l'autre serait confondre le périmètre du constructeur et celui de l'exploitant.

---

## Ce qu'il faut retenir (critères d'une bonne réponse)

- **Décomposer** le passage du COP unité au COP installation en étapes identifiables (auxiliaires, pertes, dégivrage/appoint), et non sauter directement au résultat.
- **Justifier chaque déplacement de contour** : ce qui entre au dénominateur, ce qui entre au numérateur, et pourquoi.
- **Arrondir correctement** les rapports intermédiaires ($4/1{,}33 \approx 3{,}01$ et non $3{,}00$).
- **Discuter l'hypothèse** sur le poste « dégivrage + appoint » au lieu de la traiter comme allant de soi, en rappelant la règle du chapitre : une résistance d'appoint a un COP de 1 et doit figurer aussi au numérateur.
- **Conclure sur la cohérence des périmètres**, et non sur une supériorité d'un chiffre sur l'autre : un COP sans périmètre est un chiffre en voyage sans adresse.

### Exercice 3 — Formulation prudente d'un COP dans un rapport

**Nature de l'exercice** : exercice ouvert de rédaction technique. On attend une phrase (ou un court paragraphe) qui annonce un COP sans le transformer en promesse de facture, en précisant trois éléments obligatoires : **périmètre**, **conditions de mesure**, **distinction valeur de catalogue / valeur observée**.

---

### Critères d'une bonne réponse

Une réponse complète doit impérativement contenir :

1. **Le périmètre du numérateur** : où est mesurée la chaleur utile (condenseur, ballon, émission dans la pièce ?).
2. **Le périmètre du dénominateur** : quelle électricité est comptée (compresseur seul, ou compresseur + auxiliaires + appoint + dégivrage ?).
3. **Les conditions de température** : température de source (air extérieur, eau de nappe…) et température de puits (eau de départ, air soufflé…). Sans ce couple, le chiffre est illisible.
4. **Le régime** : instantané stabilisé, moyenné sur une période, ou saisonnier.
5. **La distinction explicite** entre valeur de catalogue (normée, EN 14511 / EN 14825) et valeur observée sur site.
6. **Un refus clair** de convertir le rapport en prévision de consommation pour un autre bâtiment ou une autre année.
7. Un ton neutre, sans superlatif (« excellent », « exceptionnel ») et sans arrondi flatteur.

Points qui font perdre des points :

- Écrire « rendement » à la place de « coefficient de performance ».
- Oublier l'une des deux températures (source ou puits).
- Confondre COP instantané et SCOP/SPF saisonnier.
- Laisser entendre que le chiffre annoncé garantit la facture future.

---

### Exemple de réponse modèle

> « Sur l'installation étudiée, le coefficient de performance a été évalué à deux niveaux de périmètre. Au niveau de l'unité seule, à régime permanent stabilisé, avec une température d'air extérieur de $+10\;°\text{C}$ et une eau de départ de $+35\;°\text{C}$, le COP mesuré au condenseur vaut $4{,}0$ (auxiliaires et appoint exclus, conditions proches de l'essai normalisé). Au niveau de l'installation complète, auxiliaires de circulation, régulation, pertes de distribution et phases de dégivrage inclus, le COP moyen relevé sur la période du 15 novembre au 15 mars s'établit à $2{,}8$. Ces deux valeurs décrivent le fonctionnement observé dans ce bâtiment, pour ce climat et sur cette période ; elles ne constituent pas une prévision de consommation annuelle ni une garantie de performance pour un autre site, une autre consigne d'eau ou une autre année climatique. »

---

### Pourquoi cette formulation est correcte

- **Périmètres explicités** : « unité seule, au condenseur » vs « installation complète ».
- **Conditions données** : $+10\;°\text{C}$ air / $+35\;°\text{C}$ eau, régime permanent.
- **Régimes distingués** : instantané stabilisé pour la valeur de catalogue, moyenne sur une période datée pour la valeur observée.
- **Liste des postes inclus** : auxiliaires, pertes de distribution, dégivrage — le lecteur sait ce qui entre dans le dénominateur.
- **Refus explicite** de transformer le rapport en promesse : la dernière phrase coupe court à toute extrapolation abusive.
- **Pas d'arrondi flatteur** : on écrit $4{,}0$ et $2{,}8$, pas « environ 4 » qui laisserait croire à une valeur générique.

---

### Variantes acceptables

Toute formulation qui respecte les six critères ci-dessus est acceptable. Par exemple, une version plus courte pour une synthèse :

> « COP unité de $4{,}0$ mesuré à $+10\;°\text{C}$ air / $+35\;°\text{C}$ eau, régime stabilisé, auxiliaires exclus ; COP installation de $2{,}8$ observé sur la saison de chauffage, tous postes électriques et pertes de distribution inclus. Valeurs descriptives du site étudié, non extrapolables à un autre contexte. »

En revanche, une phrase du type « la machine offre un COP de 4, garantissant une faible consommation » serait incorrecte : périmètre flou, conditions absentes, glissement sémantique vers une promesse.

## Chapitre 11 — Les sources et les puits

### Exercice 1 — Comparer air, sol et eau

## Exercice 1 — Corrigé détaillé

### 1. Tableau comparatif

L'exercice demande des données **locales**. Le tableau ci-dessous est donné à titre d'exemple modèle pour un climat tempéré d'Europe de l'Ouest (type bassin parisien, zone H1), en site périurbain sans nappe superficielle accessible. L'étudiant doit le transposer à son propre site en remplaçant chaque entrée par une observation ou une donnée mesurée (station Météo locale, BRGM, piézomètre, etc.).

| Critère | Air extérieur | Sol (sonde verticale ~100 m) | Eau (nappe phréatique) |
|---|---|---|---|
| **Stabilité saisonnière** | Faible : l'air suit la saison avec plusieurs dizaines de kelvins d'amplitude | Forte : à partir de ~10 m de profondeur, la température varie peu sur l'année (autour de la moyenne annuelle, ~11–13 °C en zone H1) | Très forte : température quasi constante proche de la moyenne annuelle, tant que le débit et le niveau piézométrique sont maintenus |
| **Amplitude journalière** | Forte : 5 à 15 K entre nuit et jour selon la saison et la nébulosité | Quasi nulle au-delà de quelques mètres | Quasi nulle pour une nappe captive ; faible pour une rivière (quelques kelvins au plus) |
| **Température au moment du besoin maximal (pic hivernal)** | Peut descendre à −5 à −10 °C (voire −15 °C en épisode froid), précisément quand le bâtiment appelle le plus de chaleur | Reste voisine de 10–12 °C en début d'hiver, mais peut baisser en fin de saison si le bilan annuel est déficitaire | Reste voisine de 11–13 °C tant que la nappe est alimentée ; risque de gel ou de baisse de niveau uniquement en surface |
| **Complexité d'accès** | Faible : unité extérieure, ventilateur, quelques mètres de liaison frigorifique ou hydraulique | Élevée : forage, comblement, circuit avec fluide antigel, circulateur, étude du sous-sol, démarches administratives | Très élevée : forage de captage + puits de réinjection, double échangeur souvent indispensable, autorisations, surveillance de la qualité |
| **Entretien prévisible** | Nettoyage de l'évaporateur, surveillance du dégivrage, vérification des filtres et du ventilateur, bruit | Quasi nul sur la sonde elle-même ; entretien du circulateur et du circuit antigel ; contrôle du bilan annuel sur plusieurs saisons | Filtration, lutte contre l'encrassement et l'entartrage, surveillance de la réinjection, maintenance des pompes immergées |

### 2. Réponse rédigée : la stabilité suffit-elle à choisir une source ?

**Une source très stable peut être un mauvais choix** lorsque son coût d'accès, sa réversibilité ou ses contraintes opérationnelles dépassent le bénéfice thermodynamique qu'elle procure. Une nappe phréatique offre une température remarquablement stable, mais exiger deux forages (captage et réinjection), un double échangeur pour protéger la machine, une surveillance de la qualité de l'eau et des autorisations administratives peut rendre le projet irréalisable ou trop coûteux pour un petit bâtiment. De même, un champ de sondes verticales constitue un investissement quasi irréversible : une erreur de dimensionnement (bilan annuel déficitaire, sondes trop proches les unes des autres, interaction entre champs voisins en zone dense) ne se corrige pas sans travaux lourds, et la dégradation peut rester invisible pendant plusieurs saisons avant de se manifester par une chute du COP. La stabilité thermique ne compense pas automatiquement ces risques.

**Une source variable peut au contraire constituer un excellent choix**, dès lors que la variabilité est correctement traitée par la conception. L'air extérieur, bien que très variable en température et en humidité, reste la source la plus accessible, la moins coûteuse à installer et la plus réversible : une erreur se corrige en déplaçant l'unité, sans toucher au sous-sol. Dans les climats doux, ou pour des bâtiments où le besoin de rafraîchissement estival domine, l'air devient même thermodynamiquement favorable, car l'écart à vaincre reste modeste une grande partie de l'année. De plus, la variabilité n'est pas un problème en soi : c'est la **coïncidence temporelle** entre le besoin et la température de la source qui compte. Si les heures de pointe de froid sont rares et brèves, un appoint électrique ou une hybridation suffit, et la machine travaille le reste du temps dans des conditions très favorables. En résumé, une source ne se juge pas sur sa stabilité seule, mais sur l'ensemble formé par l'écart aux heures difficiles, le coût d'accès, la réversibilité d'une erreur et l'adéquation avec le puits côté bâtiment.

### Exercice 2 — Estimer en ordre de grandeur la longueur de capteurs enterrés

## Exercice 2 — Corrigé détaillé

### Données

- Puissance moyenne prélevée : $P = 6\,\text{kW} = 6\,000\,\text{W}$.
- Durée de la saison de chauffage : $t = 1\,800\,\text{h}$.
- Capacité de prélèvement durable (hypothèse pédagogique) : $q \in \{30\ ;\ 40\ ;\ 50\}\,\text{W/m}$ de sonde verticale.

> **Rappel important** : cette capacité n'est pas une valeur universelle. Elle dépend du sol (conductivité thermique, teneur en eau, porosité), du type de sonde, du coulis de comblement, du régime d'exploitation et surtout du **bilan annuel**. Sur un projet réel, elle doit être validée par une étude géologique et, pour les installations importantes, par un **test de réponse thermique** (TRT). L'exercice vise uniquement à montrer la sensibilité du résultat à une seule hypothèse.

---

### 1. Longueur totale de sonde pour 30, 40 et 50 W/m

La longueur requise s'obtient simplement en divisant la puissance demandée par la capacité linéique :

$$
L = \frac{P}{q}
$$

- Pour $q = 30\,\text{W/m}$ : $L = \dfrac{6\,000}{30} = 200\,\text{m}$.
- Pour $q = 40\,\text{W/m}$ : $L = \dfrac{6\,000}{40} = 150\,\text{m}$.
- Pour $q = 50\,\text{W/m}$ : $L = \dfrac{6\,000}{50} = 120\,\text{m}$.

**Conclusion partielle.** Le résultat varie presque d'un facteur deux (de 120 à 200 m) selon la seule hypothèse sur $q$. C'est la démonstration chiffrée de l'avertissement du chapitre : un ordre de grandeur n'est pas un dimensionnement.

---

### 2. Nombre de sondes de 100 m, avec marge raisonnable

Une sonde mesure 100 m. On arrondit au nombre entier supérieur pour conserver une marge, car :

- la capacité réelle peut être inférieure à l'hypothèse ;
- le champ de sondes subit des interactions thermiques (bulles froides qui se recouvrent, cf. chapitre) ;
- on ne souhaite pas solliciter le sol à sa limite pour préserver le bilan pluriannuel.

| $q$ (W/m) | Longueur calculée | Nombre de sondes de 100 m | Longueur installée | Marge |
|---|---|---|---|---|
| 30 | 200 m | **2** sondes | 200 m | faible (juste le besoin) |
| 40 | 150 m | **2** sondes | 200 m | confortable (~33 %) |
| 50 | 120 m | **2** sondes | 200 m | très confortable (~67 %) |

Dans les trois cas, **deux sondes de 100 m** permettent de couvrir le besoin, mais la signification de ce choix change radicalement : suffisant tout juste à 30 W/m, largement dimensionné à 50 W/m. On retient typiquement $q \approx 40\,\text{W/m}$ comme valeur médiane pédagogique, d'où **2 sondes de 100 m avec marge**.

---

### 3. Énergie totale prélevée sur la saison

$$
E = P \times t = 6\,\text{kW} \times 1\,800\,\text{h} = 10\,800\,\text{kWh}
$$

Soit $E \approx 10{,}8\,\text{MWh}$ par saison. En joules : $10\,800 \times 3{,}6 \times 10^{6} \approx 3{,}9 \times 10^{10}\,\text{J}$, soit environ $39\,\text{GJ}$.

**Ordre de grandeur cohérent ?** Pour une maison individuelle récente ou bien rénovée, 10 à 12 MWh de chaleur par saison est un ordre de grandeur réaliste. Pour une passoire thermique, ce serait insuffisant. Cette vérification d'ordre de grandeur fait partie du travail de l'étudiant.

---

### 4. Effet d'une recharge estivale

Le chapitre insiste : le sol est un **compte bancaire thermique**. Prélever 10 800 kWh l'hiver sans rien rendre l'été creuse un déficit qui se traduit, année après année, par un refroidissement progressif du volume de sol autour des sondes, donc par une baisse de la température de source et une dégradation du COP.

Une **recharge estivale** (par exemple via le free cooling du bâtiment, par un champ solaire thermique, ou par récupération de chaleur de condensation d'un groupe froid) modifie le raisonnement à trois niveaux :

1. **Bilan annuel** : si l'on restitue une fraction significative de l'énergie prélevée (disons 60 à 100 %), le sol ne se dégrade pas sur le long terme. La température moyenne du champ reste stable sur 10 ou 20 ans.
2. **Dimensionnement** : on peut alors accepter de solliciter davantage le sol en hiver, donc réduire la longueur totale de sonde, car la recharge estivale « rembourse » le prélèvement. Le critère devient le bilan annuel net, et non la seule puissance hivernale.
3. **Performance estivale** : le free cooling procure un rafraîchissement quasi gratuit (seul le circulateur consomme) et, en plus, prépare le sol pour l'hiver suivant.

En résumé, la recharge estivale **déplace le critère de dimensionnement** de la pointe hivernale vers le bilan annuel, ce qui est exactement la philosophie du chapitre.

---

### 5. Reprise avec des capteurs horizontaux

Le chapitre rappelle que les capteurs horizontaux « subissent davantage les variations saisonnières et demandent beaucoup plus de terrain ». Leur capacité linéique est nettement inférieure à celle d'une sonde verticale, car l'échange se fait avec un sol moins profond, plus exposé aux variations de surface, et parce que la géométrie en serpentin ou en tranchée limite la densité de prélèvement par mètre carré de terrain.

À titre purement pédagogique (valeur à vérifier pour chaque site), on retient souvent un ordre de grandeur de $q_{\text{horiz}} \approx 15$ à $25\,\text{W/m}$ de tranchée. En reprenant le calcul avec $q_{\text{horiz}} = 20\,\text{W/m}$ :

$$
L_{\text{horiz}} = \frac{6\,000}{20} = 300\,\text{m de tranchée}
$$

Avec un espacement typique entre tuyaux de l'ordre de 0,5 à 1 m, cela représente une **surface de terrain mobilisée** de l'ordre de $150$ à $300\,\text{m}^{2}$, à laquelle il faut ajouter les contraintes d'usage : cette surface ne doit pas être plantée d'arbres à racines profondes, construite, ni imperméabilisée.

**Commentaire.** Le coût unitaire du mètre de capteur horizontal est inférieur à celui du mètre de sonde verticale (pas de forage profond), mais la **surface nécessaire** devient un facteur limitant en zone dense ou sur petite parcelle. Le choix entre vertical et horizontal ne se réduit donc pas à un coût au mètre : il dépend de la surface disponible, de la nature du sol de surface, de l'usage futur du terrain et de la sensibilité aux variations saisonnières (l'horizontal étant plus exposé, le COP hivernal peut être plus faible en fin de saison).

### Exercice 3 — Décrire un puits de chaleur compatible avec un fonctionnement basse température

## Corrigé détaillé de l'exercice 3

### 1. Description d'un puits cohérent avec une eau de départ à 30–35 °C

Le chapitre rappelle que **le puits fixe la température de condensation**, donc l'écart à vaincre, donc le COP. Concevoir un puits compatible basse température, c'est accepter de livrer la chaleur avec beaucoup de surface et peu de kelvins d'écart avec le local.

#### a) Nature et surface des émetteurs

Pour une maison rénovée de besoin $P \approx 5\ \text{kW}$, l'émetteur privilégié est le **plancher chauffant** (ou, à défaut, des surfaces rayonnantes étendues : plafond, paroi). Le chapitre le qualifie de « puits rêvé de la pompe à chaleur : beaucoup de mètres carrés, peu de kelvins ».

Avec une surface $S = 150\ \text{m}^2$, le flux surfacique vaut :

$$
\varphi = \frac{P}{S} = \frac{5\,000\ \text{W}}{150\ \text{m}^2} \approx 33\ \text{W/m}^2
$$

C'est précisément l'ordre de grandeur donné dans le chapitre (« Un plancher de 150 m² peut absorber 5 kW, soit environ 33 W/m² ») et rappelé dans la piste. À ce niveau de flux, une eau de départ de l'ordre de $30$ à $35\ \text{°C}$ suffit, ce qui maintient la température de condensation basse et le COP élevé.

> Remarque : demander le double de puissance sur la même surface obligerait à monter la température de l'eau, donc la condensation, et à dégrader la performance. C'est le couplage puissance–température souligné par le chapitre.

#### b) Mode de régulation

Le plancher possède une **inertie** forte : il met du temps à monter en température et du temps à redescendre. Le chapitre insiste sur ce point : « on ne "pousse" pas un plancher comme on pousse un radiateur ». La régulation recommandée est donc :

- une **courbe de chauffe** (loi d'eau) réglée en fonction de la température extérieure, qui fixe la température de départ en anticipation plutôt qu'en réaction ;
- une **limitation de la température de départ** (pour rester dans la zone basse température, typiquement $\leq 35\ \text{°C}$ au départ, valeur à confirmer par le calcul de l'émetteur) ;
- une **consigne stable**, sans relance nerveuse à chaque demi-degré perdu, pour éviter les cycles courts et les oscillations.

#### c) Intérêt d'un volume tampon

Un volume tampon hydraulique entre la pompe à chaleur et le plancher joue trois rôles :

1. **Allonger les cycles** du compresseur : la machine travaille sur le volume d'eau du ballon, ce qui évite les démarrages/arrêts fréquents nuisibles au COP et à la durée de vie.
2. **Découpler** le débit de la machine (souvent fixe ou peu variable) du débit variable du plancher.
3. **Lisser** les petits appels de chaleur transitoires, en exploitant l'inertie hydraulique plutôt que de solliciter le compresseur.

Le chapitre rappelle que « la pompe à chaleur aime les longs cycles à puissance modérée — c'est exactement ce que l'inertie du plancher lui offre ». Le ballon tampon prolonge cette logique côté hydraulique.

#### d) Traitement de l'eau chaude sanitaire (ECS)

L'ECS est « souvent l'exigence la plus haute du bâtiment » et impose une température de condensation pénalisante si on la demande directement à la pompe à chaleur. Deux stratégies saines, citées par le chapitre :

- **Préchauffage basse température + étage complémentaire** : la pompe à chaleur préchauffe un ballon à un niveau modéré (bon COP), et un dernier étage (résistance, autre générateur) assure le complément sanitaire.
- **Priorité ECS aux heures favorables** avec stockage : on produit l'ECS au moment où la source est la plus chaude, puis on stocke.

Dans les deux cas, on retient que « l'eau chaude ne coûte rien » est une promesse fausse : elle coûte un écart de température, payé au compresseur.

---

### 2. Énergie stockée dans un ballon de 200 L avec un écart de 10 K

Données : $V = 200\ \text{L} = 0{,}200\ \text{m}^3$ ; masse volumique de l'eau $\rho \approx 1\,000\ \text{kg/m}^3$ d'après le chapitre ; capacité massique $c \approx 4{,}18\ \text{kJ/(kg\cdot K)}$ ; écart $\Delta T = 10\ \text{K}$.

Masse d'eau :
$$
m = \rho \, V = 1\,000 \times 0{,}200 = 200\ \text{kg}
$$

Énergie stockée :
$$
E = m \, c \, \Delta T = 200 \times 4{,}18 \times 10 = 8\,360\ \text{kJ}
$$

Conversion en kilowattheures ($1\ \text{kWh} = 3\,600\ \text{kJ}$) :
$$
E = \frac{8\,360}{3\,600} \approx 2{,}32\ \text{kWh}
$$

Ordre de grandeur : environ **2,3 kWh**, cohérent avec la valeur de la piste.

**Autonomie indicative** à $P = 5\ \text{kW}$ :
$$
\Delta t = \frac{E}{P} = \frac{2{,}32\ \text{kWh}}{5\ \text{kW}} \approx 0{,}46\ \text{h} \approx 28\ \text{min}
$$

Le ballon seul ne couvre donc pas un épisode froid prolongé : il joue un rôle de **tampon** et de **lissage**, pas de stockage saisonnier. C'est cohérent avec la logique du chapitre : « l'inertie n'est pas seulement un confort dans le bâtiment, c'est un outil de gestion des flux ».

---

### 3. Si l'on remplace le plancher par des radiateurs anciens dimensionnés pour une eau beaucoup plus chaude

On ne pose pas de « chiffre miracle » ; on raisonne sur les mécanismes décrits dans le chapitre.

- **Écart de température.** Les radiateurs anciens, dimensionnés pour un régime haute température (par exemple $70/50\ \text{°C}$), exigent, pour livrer les $5\ \text{kW}$, une température de départ bien supérieure à $35\ \text{°C}$. L'écart entre la source (air, sol, eau) et la condensation **augmente fortement**. Or, rappel du chapitre : « la performance dépend de cet écart davantage que de la température absolue ».
- **COP.** L'écart accru dégrade directement le COP (Carnot au chapitre 5, COP réel au chapitre 9). La machine consomme davantage d'électricité pour livrer la même chaleur.
- **Nombre de cycles.** Si les radiateurs ont peu d'inertie et que la régulation réagit vite, la pompe à chaleur subit des **cycles courts**, fréquents, usants et énergivores. À l'inverse, un plancher offrait à la machine les « longs cycles à puissance modérée » qu'elle préfère.
- **Confort.** Des à-coups de température, des parois encore froides avec un air brièvement chaud, et un sentiment d'inconfort malgré une consigne atteinte par à-coups. Le confort n'est pas seulement une question de moyenne, mais de régularité.

---

### 4. Deux remèdes possibles (sans chiffre miracle)

Le chapitre propose une grille de questions (notamment la question 7) pour traiter ce cas. Deux remèdes typiques :

**Remède A — Augmenter la surface d'émission pour baisser la température de départ.**
Remplacer ou compléter les radiateurs par des émetteurs de plus grande surface (radiateurs surdimensionnés, ventilo-convecteurs basse température, plancher ou plafond rayonnant ajouté). Avec plus de surface, la même puissance $5\ \text{kW}$ peut être livrée avec une eau moins chaude, ce qui **rabaisse la condensation** et restaure un COP correct. C'est la logique même du chapitre : le puits doit accepter la chaleur « bas et long ».

**Remède B — Séparer le besoin sanitaire du besoin de chauffage, et limiter la température de départ par une courbe de chauffe.**
On réserve un régime chaud (et pénalisant) au seul besoin ECS via un étage dédié (préchauffage PAC + complément), tandis que le chauffage des locaux reste en régime basse température grâce à une **courbe de chauffe** correctement réglée et, si besoin, à l'ajout d'un volume tampon pour allonger les cycles. Ainsi, la pompe à chaleur ne monte en température que pour une petite fraction de l'énergie annuelle.

D'autres pistes mentionnées par le chapitre (également recevables) : hybrider avec un appoint pour les heures les plus froides, ou améliorer l'enveloppe du bâtiment pour réduire le besoin et permettre aux radiateurs existants de fonctionner à eau plus tiède.

---

### 5. Critères d'une bonne réponse (rappel)

Une réponse complète doit :

1. **Décrire** clairement les émetteurs (nature, surface, flux surfacique autour de $33\ \text{W/m}^2$ pour $150\ \text{m}^2$ et $5\ \text{kW}$).
2. **Justifier** la régulation par courbe de chauffe et la patience de consigne au nom de l'inertie du plancher.
3. **Expliquer** l'intérêt du tampon hydraulique (cycles longs, découplage).
4. **Séparer** le traitement de l'ECS (préchauffage + complément, ou priorité aux heures favorables).
5. **Calculer** $E = m\,c\,\Delta T = 8\,360\ \text{kJ} \approx 2{,}3\ \text{kWh}$ et en tirer une interprétation (tampon, pas stockage).
6. **Raisonner qualitativement** sur l'effet de radiateurs anciens (écart ↑, COP ↓, cycles courts, inconfort).
7. **Proposer** au moins deux remèdes cohérents avec la logique du chapitre : on choisit le puits **avec** la source, pas après elle.

## Chapitre 12 — Le bâtiment est une frontière, pas un contenant

### Exercice 1 — Bilan de pertes simplifié pour une maison de 100 m²

**Question 1 : Calculer la conductance de transmission $H_{\text{tr}}$**

La conductance de transmission regroupe les pertes par les parois opaques, les vitrages et les ponts thermiques. La formule issue du chapitre est :
$$H_{\text{tr}} = \sum U_i A_i + \sum \psi_j L_j$$

Calculons d'abord la somme des produits $U \times A$ pour chaque paroi :
- Murs opaques : $85 \times 0{,}25 = 21{,}25 \text{ W/K}$
- Vitrages : $15 \times 1{,}30 = 19{,}50 \text{ W/K}$
- Toiture : $100 \times 0{,}20 = 20{,}00 \text{ W/K}$
- Plancher bas : $100 \times 0{,}25 = 25{,}00 \text{ W/K}$

La somme des conductances surfaciques est donc : $21{,}25 + 19{,}50 + 20{,}00 + 25{,}00 = 85{,}75 \text{ W/K}$.

On y ajoute la conductance des ponts thermiques ($\sum \psi L = 8 \text{ W/K}$) :
$$H_{\text{tr}} = 85{,}75 + 8 = 93{,}75 \text{ W/K}$$

---

**Question 2 : Calculer la conductance d'air $H_{\text{air}}$**

Le chapitre donne l'approximation pour le renouvellement d'air (avec $Q_v$ en m³/h) :
$$H_{\text{air}} \approx 0{,}33 \times Q_v$$
$$H_{\text{air}} = 0{,}33 \times 100 = 33 \text{ W/K}$$

---

**Question 3 : En déduire la conductance totale $H$**

La conductance globale du bâtiment est la somme de la conductance de transmission et de la conductance d'air :
$$H = H_{\text{tr}} + H_{\text{air}} = 93{,}75 + 33 = 126{,}75 \text{ W/K}$$

---

**Question 4 : Puissance de perte à $\Delta T = 20 \text{ K}$**

La puissance perdue (le flux thermique sortant) s'obtient en multipliant la conductance totale par l'écart de température :
$$\Phi = H \times \Delta T = 126{,}75 \times 20 = 2535 \text{ W}$$
Cela représente une perte de **2,535 kW** qu'il faut compenser par le chauffage pour maintenir la température intérieure.

---

**Question 5 : Énergie brute sur la période**

L'énergie perdue s'obtient en intégrant la puissance sur le temps. Avec des degrés-heures $D$, la formule est $E = H \times D$ :
$$E = 126{,}75 \times 50\,000 = 6\,337\,500 \text{ Wh}$$
Soit une énergie brute de **6337,5 kWh** sur la période considérée.

---

**Question 6 : Nouveau scénario avec récupération de chaleur**

Le chapitre précise qu'un échangeur ne supprime pas le renouvellement, mais en réduit le coût net. Le débit d'air total se divise ici en deux flux aux coûts thermiques différents :
1. **Les infiltrations** (40 m³/h) : l'air entre directement à la température extérieure. Son coût thermique est plein : $0{,}33 \times 40$.
2. **La ventilation soufflante** (80 m³/h) : la chaleur est récupérée à 60 %. L'air entrant est donc préchauffé et il ne reste que 40 % de l'écart de température à compenser par le système de chauffage. Son coût thermique est : $0{,}33 \times 80 \times (1 - 0{,}60)$.

La nouvelle conductance d'air est :
$$H_{\text{air, new}} = (0{,}33 \times 40) + (0{,}33 \times 80 \times 0{,}40)$$
$$H_{\text{air, new}} = 13{,}2 + 10{,}56 = 23{,}76 \text{ W/K}$$

La nouvelle conductance totale devient :
$$H_{\text{new}} = H_{\text{tr}} + H_{\text{air, new}} = 93{,}75 + 23{,}76 = 117{,}51 \text{ W/K}$$

**Nouvelles pertes :**
- Puissance : $\Phi_{\text{new}} = 117{,}51 \times 20 = 2350{,}2 \text{ W}$ (soit 2,35 kW).
- Énergie : $E_{\text{new}} = 117{,}51 \times 50\,000 = 5\,875\,500 \text{ Wh}$, soit **5875,5 kWh**.

*Conclusion :* Le traitement de l'étanchéité à l'air et l'ajout d'un échangeur permettent d'économiser 462 kWh sur la période, soit une baisse d'environ 7 % des déperditions totales, uniquement sur le poste air.

### Exercice 2 — Repérer un pont thermique sur une coupe de paroi schématique

**Question 1 — Tracé mental des lignes de flux**

Les lignes de flux thermiques (qui vont du chaud vers le froid, donc de l'intérieur vers l'extérieur en hiver) se concentrent et convergent vers la zone où la résistance thermique est la plus faible. Ici, elles se resserrent au niveau de la **dalle en béton** qui traverse la paroi. Le béton étant beaucoup plus conducteur que l'isolant, il offre un « chemin préférentiel » : la chaleur s'y engouffre comme de l'eau trouvant une brèche dans une digue.

**Question 2 — Élément interrompant la continuité**

C'est la **dalle en béton** du plancher intermédiaire. Elle s'insère physiquement dans l'épaisseur du mur et coupe la couche d'isolant, créant une discontinuité géométrique et matérielle dans l'enveloppe isolante.

**Question 3 — Limites du modèle $U A \Delta T$**

Le modèle $U A \Delta T$ repose sur l'hypothèse d'un flux **unidimensionnel**, c'est-à-dire perpendiculaire aux couches planes et parallèles de la paroi. À la jonction mur/plancher, la géométrie devient bidimensionnelle (voire tridimensionnelle) : les lignes de flux se courbent pour contourner l'isolant et rejoindre la dalle. Les isothermes ne sont plus planes. Le modèle 1D sous-estimerait donc la perte réelle, c'est pourquoi on doit lui ajouter un terme correctif linéique $\psi L \Delta T$.

**Question 4 — Calcul de la conductance et de la perte**

- **Conductance supplémentaire du pont thermique :**
  $$H_{\text{pont}} = \psi \times L = 0{,}25 \times 12 = 3 \text{ W/K}$$

- **Perte thermique pour $\Delta T = 20$ K :**
  $$\Phi_{\text{pont}} = H_{\text{pont}} \times \Delta T = 3 \times 20 = 60 \text{ W}$$

- **Ordre de grandeur et comparaison :**
  Une perte de 60 W correspond à la puissance dissipée par une ancienne ampoule à incandescence classique. C'est aussi l'équivalent des déperditions d'environ **15 m² d'un mur bien isolé** (pour un mur avec $U \approx 0{,}20$ W/m²·K, on a $U \times A = 0{,}20 \times 15 = 3$ W/K). L'erreur fréquente serait de croire que 60 W ne représentent qu'un petit mètre carré de paroi : en réalité, ce pont thermique localisé équivaut à une très grande surface de mur ordinaire. Le pont n'est donc pas un détail négligeable.

**Question 5 — Modifications de détail pour traiter le pont**

L'objectif est d'augmenter la résistance locale sans toucher à la structure porteuse. Deux solutions classiques :

1. **Pose d'un rupteur de pont thermique** : il s'agit d'un boîtier structurel isolant placé en about de dalle, entre le mur et le plancher. Il assure la transmission des efforts mécaniques (reprise des charges) tout en intercalant une forte résistance thermique sur le chemin du flux.
2. **Enveloppement par l'isolation (ex. Isolation Thermique par l'Extérieur - ITE)** : au lieu d'arrêter l'isolant au niveau de la dalle, on fait passer la couche d'isolant *devant* la tranche de la dalle (en façade). L'isolant « enveloppe » ainsi la dalle et rétablit la continuité de la barrière thermique. (En isolation par l'intérieur, on peut aussi désolidariser thermiquement la dalle avec une chape isolante ou un doublage de plafond/plancher).

### Exercice 3 — Isolation, étanchéité à l'air, ventilation

**Nature de l'exercice :** Exercice de rédaction et de synthèse conceptuelle.

**Critères d'une bonne réponse :**
- Chaque définition doit tenir en une phrase claire et distincte.
- **Isolation** : doit faire référence à la *résistance thermique*, aux *matériaux/parois* et au *ralentissement du flux de chaleur* (conduction/rayonnement).
- **Étanchéité** : doit faire référence à la *maîtrise des fuites*, aux *infiltrations non choisies* et aux *défauts de l'enveloppe*.
- **Ventilation** : doit faire référence au *renouvellement volontaire*, à la *qualité de l'air (hygiène)* et au *débit choisi*.
- L'étudiant doit montrer qu'il a compris que l'étanchéité et la ventilation sont deux facettes du même poste (le renouvellement d'air), l'une subie, l'autre choisie.

**Exemple de réponse modèle :**

1. **L'isolation thermique** : C'est l'ensemble des matériaux et des techniques qui ajoutent une résistance thermique à l'enveloppe du bâtiment pour ralentir le flux de chaleur à travers les parois opaques et les vitrages.

2. **L'étanchéité à l'air** : C'est le traitement des discontinuités, des fissures et des jonctions de l'enveloppe visant à supprimer les infiltrations d'air parasites et non maîtrisées.

3. **La ventilation** : C'est le système qui assure de manière délibérée et dimensionnée le renouvellement de l'air intérieur pour évacuer les polluants et garantir la qualité de l'air, idéalement en récupérant la chaleur de l'air extrait.

## Chapitre 13 — Isolation : ralentir le flux, pas le supprimer

### Exercice 1 — Coefficient $U$ d'une paroi à partir de couches génériques

## Exercice 1 — Corrigé détaillé

### 1. Résistances de chaque couche et résistance totale

On applique la formule $R = e/\lambda$ pour chaque couche matérielle, en convertissant systématiquement les épaisseurs en mètres. Les films de surface sont donnés directement.

| Couche | Épaisseur $e$ (m) | $\lambda$ (W/(m·K)) | Résistance $R$ (m²·K/W) |
|---|---|---|---|
| Film intérieur | — | — | $R_{si} = 0{,}13$ |
| Revêtement intérieur | $0{,}015$ | $0{,}25$ | $0{,}015/0{,}25 = 0{,}060$ |
| Isolant | $0{,}16$ | $0{,}038$ | $0{,}16/0{,}038 \approx 4{,}211$ |
| Bloc | $0{,}20$ | $0{,}40$ | $0{,}20/0{,}40 = 0{,}500$ |
| Film extérieur | — | — | $R_{se} = 0{,}04$ |

**Résistance totale** (couches en série, on additionne) :

$$R_\text{tot} = 0{,}13 + 0{,}060 + 4{,}211 + 0{,}500 + 0{,}04 = 4{,}941\ \text{m²·K/W}$$

> **Remarque pédagogique.** L'isolant contribue à $4{,}211/4{,}941 \approx 85\ \%$ de la résistance totale. C'est cohérent avec la règle du chapitre : *les couches les plus résistantes dominent le résultat*.

---

### 2. Coefficient $U$

Par définition, $U = 1/R_\text{tot}$ :

$$U = \frac{1}{4{,}941} \approx 0{,}202\ \text{W/(m²·K)}$$

---

### 3. Flux à travers 80 m² pour $\Delta T = 18$ K

On applique $\dot Q = U\,A\,\Delta T$ :

$$\dot Q = 0{,}202 \times 80 \times 18 \approx 291\ \text{W}$$

**Résultat :** $\dot Q \approx 290\ \text{W}$ (ordre de grandeur : quelques centaines de watts, cohérent pour une paroi bien isolée de taille moyenne).

---

### 4. Calcul sans l'isolant et commentaire

Sans isolant, on retire la couche $R = 4{,}211$ :

$$R_\text{tot,sans} = 0{,}13 + 0{,}060 + 0{,}500 + 0{,}04 = 0{,}730\ \text{m²·K/W}$$

$$U_\text{sans} = \frac{1}{0{,}730} \approx 1{,}370\ \text{W/(m²·K)}$$

$$\dot Q_\text{sans} = 1{,}370 \times 80 \times 18 \approx 1\,973\ \text{W}$$

**Commentaire.** L'ajout de 16 cm d'isolant fait passer le flux de ~1 970 W à ~290 W, soit une réduction d'environ **85 %**, proportionnelle à la part de l'isolant dans la résistance totale. L'isolant n'a pas *supprimé* le flux (il en subsiste 290 W), il l'a *ralenti* d'un facteur ~7. C'est exactement la thèse du chapitre : « l'isolation achète du temps à la chaleur, elle ne la supprime pas ».

### Exercice 2 — Comparer 10, 20 et 30 cm en gain relatif

## Exercice 2 — Corrigé détaillé

### 1. Tableau des $U$ et des flux

Données : $R_0 = 0{,}20\ \text{m²·K/W}$, $\lambda = 0{,}035\ \text{W/(m·K)}$, $A = 120\ \text{m²}$, $\Delta T = 20\ \text{K}$.

Pour chaque épaisseur, $R_\text{tot} = R_0 + e/\lambda$, puis $U = 1/R_\text{tot}$ et $\dot Q = U\,A\,\Delta T$.

| $e$ (cm) | $e/\lambda$ (m²·K/W) | $R_\text{tot}$ (m²·K/W) | $U$ (W/(m²·K)) | $\dot Q$ (W) |
|---|---|---|---|---|
| 0 | 0 | $0{,}20$ | $5{,}000$ | $12\,000$ |
| 10 | $2{,}857$ | $3{,}057$ | $0{,}327$ | $785$ |
| 20 | $5{,}714$ | $5{,}914$ | $0{,}169$ | $406$ |
| 30 | $8{,}571$ | $8{,}771$ | $0{,}114$ | $274$ |

> **Vérification d'ordre de grandeur.** Sans isolant, $U=5$ est typique d'une paroi très légère (films seuls) : le flux est énorme (~12 kW pour 120 m²). Avec 30 cm, $U \approx 0{,}11$ correspond à une paroi très performante.

---

### 2. Gains absolus et relatifs par tranche de 10 cm

Le gain absolu est la différence de flux entre deux lignes successives. Le gain relatif est rapporté au flux **avant** l'ajout (c'est-à-dire au flux restant au début du pas).

| Pas | Gain absolu (W) | Gain relatif |
|---|---|---|
| 0 → 10 cm | $12\,000 - 785 = 11\,215$ | $11\,215/12\,000 \approx 93{,}5\ \%$ |
| 10 → 20 cm | $785 - 406 = 379$ | $379/785 \approx 48{,}3\ \%$ |
| 20 → 30 cm | $406 - 274 = 132$ | $132/406 \approx 32{,}5\ \%$ |

On retrouve les ordres de grandeur du tableau du chapitre : le premier pas est spectaculaire, les suivants s'amenuisent.

---

### 3. Pourquoi le gain relatif diminue alors que la physique n'a pas changé

La loi locale de conduction ($\lambda$ constant, addition en série des résistances) est **identique** à chaque pas : ajouter 10 cm apporte toujours $\Delta R = 0{,}10/0{,}035 \approx 2{,}86\ \text{m²·K/W}$, où qu'on les place.

Ce qui change, c'est le **point de départ**. Le flux s'écrit $\dot Q = A\,\Delta T / R_\text{tot}$ : il est inversement proportionnel à $R_\text{tot}$. Ajouter un $\Delta R$ constant à un $R_\text{tot}$ déjà grand modifie peu son inverse ; l'ajouter à un $R_\text{tot}$ petit le modifie beaucoup. Mathématiquement :

$$\frac{dU}{de} = -\frac{1}{\lambda\,(R_0+e/\lambda)^2}$$

La valeur absolue de la pente décroît comme $1/R_\text{tot}^2$. C'est une propriété **hyperbolique** de la relation $U=1/R$, pas une défaillance du matériau. En clair : *un flux déjà ralenti est plus difficile à ralentir encore*.

> **Piège à éviter.** Ne pas conclure que « les derniers centimètres ne servent à rien ». Ils réduisent encore le flux, mais chaque watt économisé coûte le même prix en matériau : la question devient économique, pas physique.

---

### 4. Épaisseur à partir de laquelle le gain marginal passe sous 100 W

On cherche $e$ tel que le gain sur un pas de $\delta e = 0{,}10\ \text{m}$ soit inférieur à 100 W. En approximant le pas fini par la dérivée :

$$\Delta \dot Q \approx \left|\frac{d\dot Q}{de}\right| \delta e = \frac{A\,\Delta T}{\lambda}\cdot\frac{\delta e}{(R_0+e/\lambda)^2}$$

Application numérique :

$$\frac{A\,\Delta T}{\lambda}\cdot\delta e = \frac{120\times 20}{0{,}035}\times 0{,}10 \approx 6\,857\ \text{W·(m²·K/W)²}$$

On veut $6\,857/R_\text{tot}^2 < 100$, soit $R_\text{tot}^2 > 68{,}6$, donc $R_\text{tot} \gtrsim 8{,}3\ \text{m²·K/W}$.

Or $R_\text{tot} = 0{,}20 + e/0{,}035$, d'où :

$$e \gtrsim (8{,}3 - 0{,}20)\times 0{,}035 \approx 0{,}28\ \text{m}$$

**Ordre de grandeur :** autour de **30 cm** d'isolant, le gain marginal d'une tranche supplémentaire de 10 cm passe sous la barre des 100 W pour cette paroi.

**Vérification par le tableau** : entre 20 et 30 cm, le gain vaut 132 W (> 100) ; entre 30 et 40 cm (calculable : $R=11{,}63$, $U=0{,}086$, $\dot Q=206$ W), le gain vaut $274-206=68$ W (< 100). Le basculement a donc bien lieu **entre 20 et 30 cm**, et notre estimation de ~28 cm est cohérente.

## Chapitre 14 — Inertie : la chaleur a une mémoire

### Exercice 1 — Temps de réponse approximatif d'une masse de 10 tonnes de béton

## Objectif
Estimer l'ordre de grandeur du temps caractéristique avec lequel une masse de béton échange sa chaleur avec une pièce, à partir d'un bilan capacité / couplage.

## 1. Capacité thermique totale de la masse

On part de la définition donnée au chapitre : $C = mc$.

- Masse : $m = 10\,000\ \text{kg}$ (10 tonnes)
- Capacité thermique massique du béton : $c \approx 900\ \text{J/(kg\cdot K)}$

$$
C = 10\,000 \times 900 = 9{,}0 \times 10^{6}\ \text{J/K}
$$

**Vérification d'unité** : $[\text{kg}]\times[\text{J/(kg\cdot K)}] = [\text{J/K}]$. Cohérent.

**Ordre de grandeur** : $9\ \text{MJ/K}$, ce qui correspond bien à la valeur du tableau du chapitre ($\rho c \approx 2\ \text{MJ/(m}^3\cdot\text{K)}$ pour le béton, et 10 t de béton représentent environ $4{,}2\ \text{m}^3$, soit $\sim 8{,}4\ \text{MJ/K}$).

## 2. Coefficient d'échange global $UA$

Le couplage entre la masse et la pièce est modélisé par un coefficient global de la forme : $$UA = h \times A$$ avec :
- $h$ : coefficient d'échange surfacique (convection + rayonnement) en $\text{W/(m}^2\cdot\text{K)}$,
- $A$ : surface d'échange en $\text{m}^2$.

### Cas A — Masse bien couplée
- $A = 100\ \text{m}^2$
- $h = 8\ \text{W/(m}^2\cdot\text{K)}$

$$
UA = 8 \times 100 = 800\ \text{W/K}
$$

### Cas B — Couplage plus faible
On prend directement $UA \approx 200\ \text{W/K}$ (surface moindre, revêtement plus résistant, convection réduite).

## 3. Temps caractéristique $\tau = C/UA$

Le modèle mono-capacitif donne un temps de relaxation : $$\tau = \frac{C}{UA}$$

### Cas A
$$
\tau_A = \frac{9{,}0 \times 10^{6}}{800} = 1{,}125 \times 10^{4}\ \text{s} \approx 11\,250\ \text{s}
$$
Conversion en heures : $11\,250 / 3\,600 \approx 3{,}1\ \text{h}$, soit **environ 3 heures**.

### Cas B
$$
\tau_B = \frac{9{,}0 \times 10^{6}}{200} = 4{,}5 \times 10^{4}\ \text{s} \approx 12{,}5\ \text{h}
$$
soit **environ 12 heures**.

## 4. Interprétation : quand la réponse est-elle « faite » ?

Pour un système du premier ordre, l'écart à l'état final décroît comme $e^{-t/\tau}$ :
- à $t = \tau$ : environ 63 % du régime final est atteint ;
- à $t = 3\tau$ : environ 95 % ;
- à $t = 5\tau$ : plus de 99 %.

Donc : cas A → régime quasi établi en $3\tau_A \approx 9\ \text{h}$ ; cas B → $3\tau_B \approx 37\ \text{h}$, soit plus d'une journée et demie.

## 5. Limite du modèle : diffusion interne

Le calcul ci-dessus suppose la masse « bien mélangée » (température uniforme). Pour une dalle épaisse de demi-épaisseur $L$, la diffusion interne introduit un retard propre de l'ordre de :
$$
t_{\text{diff}} \sim \frac{L^2}{a}
$$
Avec $a \approx 1 \times 10^{-6}\ \text{m}^2/\text{s}$ pour le béton et $L = 0{,}10\ \text{m}$, on trouve $t_{\text{diff}} \approx 10^4\ \text{s} \approx 3\ \text{h}$, du même ordre que $\tau_A$. Pour des parois très épaisses, la diffusion interne devient le facteur limitant, et la masse centrale participe peu aux échanges journaliers (masse « inaccessible » au sens du chapitre).

## Résultat final
- $C = 9 \times 10^6\ \text{J/K}$.
- $\tau \approx 3\ \text{h}$ si $UA \approx 800\ \text{W/K}$ ; $\tau \approx 12\ \text{h}$ si $UA \approx 200\ \text{W/K}$.
- Temps de réponse effectif $\approx 3\tau$, à comparer au pas de temps de la sollicitation (jour/nuit) pour juger si l'inertie est utile ou piégeuse.

### Exercice 2 — Déphasage et confort d'été : raisonnement qualitatif

## Objectif
Relier, sans calcul, le déphasage d'une paroi, l'atténuation et la stratégie de ventilation nocturne au confort ressenti sur 24 h.

## 1. Données et hypothèses
- Maximum de température extérieure : $t_{\text{ext,max}} \approx 15\ \text{h}$.
- Déphasage de la paroi : $\Delta t \approx 7\ \text{h}$.
- Atténuation : « sensible » (amplitude intérieure nettement plus faible qu'à l'extérieur).
- On suppose la pièce fermée le jour (pas de ventilation traversante en journée chaude).

## 2. Position du pic intérieur

Le maximum transmis par la paroi arrive environ à :
$$
t_{\text{int,max}} \approx 15\ \text{h} + 7\ \text{h} = 22\ \text{h}
$$
La pointe de chaleur ressentie à l'intérieur se situe donc en **début de nuit**, et non l'après-midi.

## 3. Scénario A — Ventilation nocturne efficace

**Démarche attendue.** Dès que $T_{\text{ext}} < T_{\text{int}}$ (typiquement en fin de soirée et une partie de la nuit), on ouvre en grand pour créer un balayage d'air. L'air frais :  
1. refroidit directement l'air de la pièce ;  
2. vient lécher les surfaces massives (dalle, murs), qui **cèdent** une partie de leur chaleur stockée ;  
3. abaisse la température moyenne de la masse avant le lever du soleil.

**Ce qu'on observe.**
- En fin d'après-midi et début de soirée, la température intérieure est modérée (la vague extérieure est encore en transit dans la paroi).
- Vers 22 h, la pointe arrive mais avec une amplitude atténuée ; la ventilation la limite encore.
- Au petit matin, la masse est « purgée » : elle repart de plus bas. La journée suivante dispose à nouveau d'un volant frais.

**Pourquoi ça marche.** L'inertie joue alors son rôle de *déplacement temporel* : la chaleur du milieu d'après-midi est rendue le soir, à un moment où l'on peut l'évacuer par l'air extérieur frais. L'atténuation réduit l'amplitude ; la purge nocturne **réinitialise** la moyenne.

**Erreurs fréquentes.**
- Ouvrir trop tard (après 23 h) alors que l'air extérieur n'est plus assez frais.
- Oublier de refermer le matin : l'air chaud du jour suivant entre et recharge la masse.
- Compter sur la seule atténuation sans purger : la moyenne monte jour après jour.

## 4. Scénario B — Pas de ventilation nocturne

**Démarche attendue.** Le bâtiment reste clos nuit et jour. La chaleur entrée le jour reste piégée : l'atténuation réduit le pic, mais rien ne vide la mémoire.

**Ce qu'on observe.**
- En début de soirée, la température intérieure semble acceptable (le pic extérieur est passé, la paroi n'a pas encore tout transmis).
- Vers 22 h, la pointe déphasée arrive : inconfort au moment du coucher.
- Pendant la nuit, l'air intérieur ne se refroidit pas franchement ; la masse continue de restituer.
- Le lendemain matin, la température de départ est plus élevée que la veille : la **moyenne** a monté.
- Sur plusieurs jours de canicule, l'empilement des apports conduit à une dérive : le pic quotidien est toujours atténué, mais le plateau devient de plus en plus lourd.

**Pourquoi ça coince.** L'inertie a bien fait son travail — diffuser, atténuer, retarder — mais on ne lui a pas donné d'« oubli ». La mémoire sature. Le confort peut être meilleur en début de soirée (grâce au retard) et franchement mauvais au réveil (à cause de la moyenne qui monte).

## 5. Synthèse — critères d'une bonne réponse

Une réponse complète doit :
1. **Situer le pic intérieur** (ici $\approx 22\ \text{h}$) à partir du déphasage.
2. **Distinguer amplitude et moyenne** : l'atténuation écrête le pic, mais seule l'évacuation (purge, ventilation, puits frais) fait baisser la moyenne.
3. **Décrire la boucle journalière** : charge le jour, décharge la nuit. Sans décharge, la mémoire s'accumule.
4. **Relier au confort réel** : moment du coucher, qualité du sommeil, sensation au réveil — et non seulement à une valeur maximale instantanée.
5. Mentionner que « l'inertie n'est pas une climatisation gratuite » (formule du chapitre) : elle déplace la chaleur dans le temps, elle ne la supprime pas.

## Exemple de réponse modèle (résumée)
> Avec un déphasage de 7 h, le pic extérieur de 15 h se retrouve vers 22 h à l'intérieur, atténué. Si la pièce est ventilée efficacement la nuit, la masse cède sa chaleur à l'air extérieur plus frais et repart plus basse le lendemain : le confort du soir et du matin est préservé. Sans purge nocturne, la chaleur reste stockée, la moyenne augmente jour après jour, et le pic décalé de 22 h tombe au moment du coucher. L'atténuation aide à limiter l'amplitude, mais elle ne remplace pas l'évacuation : sans oubli, la mémoire thermique sature.

### Exercice 3 — Où placer l'inertie dans un plancher ? Trois configurations comparées

## Objectif
Comparer trois positions de la masse dans un plancher au regard du confort de la pièce, en s'appuyant sur la notion de **masse accessible** (couplée à l'air et au rayonnement intérieurs).

## 1. Critère de jugement

D'après le chapitre, une inertie n'est *utile* au confort que si elle vérifie trois verbes : **recevoir, coupler, évacuer**. Le critère décisif ici est le **couplage** : la masse doit être *du côté intérieur* de l'isolation et en contact thermique direct (conduction + rayonnement) avec la pièce. Sinon, elle stocke « comptablement » mais participe peu aux échanges rapides.

## 2. Analyse des trois configurations

### Configuration 1 — Dalle massive **sous** l'isolation
- La dalle est placée du côté froid (ou extérieur / sous le vide sanitaire), **en dessous** de l'isolant.
- Du point de vue de la pièce, l'isolant fait écran : les variations de température intérieure ne parviennent à la dalle qu'après un fort filtrage.
- **Résultat** : la dalle a une grande capacité *totale* ($\rho c V$ élevée), mais une **masse accessible très faible**. Elle répond lentement, ne lisse pas efficacement les apports solaires internes, et n'améliore guère le confort radiant.
- **Usage éventuel** : structure porteuse, inertie annuelle (sol profond), mais pas confort journalier.
- **Erreur fréquente** : croire qu'une grosse masse « compte » quel que soit son emplacement. Non : derrière l'isolant, elle est exclue du jeu journalier.

### Configuration 2 — Dalle massive **au-dessus** de l'isolation, avec finition mince et conductrice
- La dalle est du côté chaud, dans le volume isolé.
- Elle est recouverte d'un revêtement mince et conducteur (carrelage, pierre) : la résistance thermique de surface est faible.
- **Résultat** : la masse est **bien couplée** à l'air et au rayonnement intérieurs. Elle reçoit les apports solaires (si le plancher est frappé par le soleil), lisse les pointes, et peut servir d'émetteur à un chauffage ou rafraîchissement basse température (plancher rayonnant).
- **Bénéfices concrets** :
  - Amplitude de température d'air réduite en journée ;
  - Température de surface stable, favorable au confort radiant ;
  - Compatibilité avec une pompe à chaleur à basse température (chapitre 14, section sur le créneau de fonctionnement).
- **Points de vigilance** :
  - Risque de condensation en été si on y fait circuler un fluide froid sous le point de rosée ;
  - Nécessité d'une stratégie de purge nocturne pour ne pas saturer la masse en période chaude.

### Configuration 3 — Dalle massive **masquée** par un revêtement très isolant
- La dalle existe bien du côté intérieur, mais elle est recouverte d'un revêtement à forte résistance thermique (tapis épais, liège, moquette épaisse, parquet flottant sur sous-couche isolante).
- **Résultat** : la masse est *présente* mais *découplée*. Le revêtement agit comme un filtre qui empêche les échanges rapides. La surface de contact avec la pièce est thermiquement « légère », même si la dalle en dessous est lourde.
- **Conséquences** :
  - La dalle stocke peu les apports solaires journaliers (ils sont absorbés par le revêtement, qui s'échaffe localement) ;
  - Sensation de plancher « chaud » au toucher en été (inconfort radiant) ;
  - Réponse lente à un plancher chauffant/rafraîchissant, avec risque de dépassement de consigne.
- **Note** : le tapis n'est pas « mauvais » en soi — il modifie le *chemin* de la chaleur et peut améliorer le confort des pieds en hiver. Mais il retire une grande partie du bénéfice inertiel.

## 3. Tableau synthétique

| Configuration | Masse du bon côté ? | Couplage | Inertie utile au confort journalier |
|---|---|---|---|
| 1. Dalle sous isolation | Non | Très faible | Faible |
| 2. Dalle au-dessus + finition conductrice | Oui | Fort | **Élevée** |
| 3. Dalle masquée par revêtement isolant | Oui | Faible | Moyenne à faible |

## 4. Choix recommandé et justification

**La configuration 2 est la meilleure** pour tirer parti de l'inertie au service du confort : la masse est du côté intérieur, accessible à l'air, au rayonnement et aux apports solaires, et son couplage est renforcé par une finition mince et conductrice.

Justification en trois verbes (chapitre 14) :
- **Recevoir** : la dalle reçoit les apports solaires et internes directement ;
- **Coupler** : la finition conductrice assure une faible résistance de surface ;
- **Évacuer** : la même surface peut être rafraîchie par ventilation nocturne ou par un circuit d'eau tiède/fraîche.

## 5. Critères d'une bonne réponse (exercice ouvert)

Une réponse complète doit :
1. Rappeler que l'inertie utile doit être **du côté intérieur de l'isolation**.
2. Expliquer le rôle du **revêtement de surface** (conducteur vs isolant) comme interface de couplage.
3. Distinguer **capacité totale** et **masse accessible** (vocabulaire du chapitre).
4. Mentionner au moins un usage (plancher rayonnant, apports solaires passifs) et une précaution (condensation en été si rafraîchissement actif).
5. Conclure clairement sur la configuration recommandée et la raison physique (couplage).

## Exemple de réponse modèle (résumée)
> Pour que l'inertie serve le confort, la masse doit être placée du côté intérieur de l'isolation et en contact direct avec la pièce. La configuration 2 (dalle au-dessus de l'isolation, finition mince et conductrice) réunit ces conditions : la dalle reçoit les apports, les lisse et les restitue, et peut être activée en chauffage ou rafraîchissement basse température. La configuration 1 place la masse du mauvais côté : elle stocke mais ne participe pas aux échanges journaliers. La configuration 3 conserve la masse du bon côté mais la découple par un revêtement isolant, ce qui réduit fortement son efficacité. Le choix final dépend aussi de l'usage (ensoleillement direct, ventilation nocturne, risque de condensation).

## Chapitre 15 — Ventilation : renouveler l'air sans jeter la chaleur

### Exercice 1 — Estimer la puissance nécessaire pour chauffer 300 m³/h d'air neuf de 10 K

**Objectif :** Calculer la puissance thermique sensible pour chauffer un flux d'air, et comprendre les limites de ce calcul.

**Méthode 1 : Utilisation du coefficient pratique volumique**
Le chapitre fournit une capacité thermique volumique approchée de l'air : $0,33 \text{ Wh/(m}^3\cdot\text{K)}$. Cela signifie qu'il faut $0,33 \text{ W}$ pendant une heure pour élever d'un kelvin un mètre cube d'air.
La puissance s'écrit :
$$P \approx 0,33 \times Q \times \Delta T$$
Avec $Q = 300 \text{ m}^3\text{/h}$ et $\Delta T = 10 \text{ K}$ :
$$P \approx 0,33 \times 300 \times 10 = 990 \text{ W}$$
Soit environ **$1 \text{ kW}$**.

**Méthode 2 : Calcul à partir du débit massique**
On convertit d'abord le débit volumique en débit massique ($\dot{m}$) en utilisant la masse volumique $\rho \approx 1,2 \text{ kg/m}^3$ et en divisant par $3600$ pour passer des heures aux secondes :
$$\dot{m} = \frac{\rho \times Q}{3600} = \frac{1,2 \times 300}{3600} = 0,1 \text{ kg/s}$$
La puissance thermique sensible s'obtient avec la capacité thermique massique $c_p \approx 1\,005 \text{ J/(kg}\cdot\text{K)}$ :
$$P = \dot{m} \times c_p \times \Delta T = 0,1 \times 1\,005 \times 10 = 1\,005 \text{ W}$$
*Remarque :* On retrouve bien le même ordre de grandeur. Le coefficient $0,33$ provient de $\frac{1,2 \times 1\,005}{3600} \approx 0,335 \text{ W/(m}^3\text{/h}\cdot\text{K)}$, arrondi à $0,33$ pour simplifier les estimations.

**Ce que ce résultat exclut :**
Ce calcul ne représente que la **charge thermique du seul flux d'air sec** (chaleur sensible). Il exclut :
- L'énergie nécessaire pour humidifier l'air (chaleur latente), car l'air froid extérieur est très sec et son humidité relative chute drastiquement une fois chauffé à $20 \text{ °C}$.
- Les pertes thermiques à travers les parois du bâtiment.
- Le rendement de l'émetteur de chauffage (par exemple, les pertes d'un radiateur ou d'un plancher chauffant).
- La consommation électrique des ventilateurs nécessaires pour déplacer cet air.

### Exercice 2 — Comparer sur une journée un bilan avec et sans récupération

**Objectif :** Quantifier l'impact d'un échangeur de chaleur sur la consommation énergétique journalière et analyser sa sensibilité aux conditions réelles.

**1. Bilan sans récupération de chaleur**
L'énergie nécessaire sur une durée $t$ (en heures) s'exprime en $\text{kWh}$ par la formule :
$$E \approx 0,000335 \times Q \times \Delta T \times t$$
Pour $Q = 300 \text{ m}^3\text{/h}$, $\Delta T = 10 \text{ K}$ et $t = 24 \text{ h}$ :
$$E_{\text{sans}} = 0,000335 \times 300 \times 10 \times 24 \approx 24,1 \text{ kWh}$$
Soit environ **$24 \text{ kWh}$** thermiques par jour.

**2. Bilan avec récupération ($\eta = 0,70$)**
L'échangeur restitue $70 \%$ de l'écart de température à l'air neuf. L'écart de température restant à fournir par le système de chauffage est :
$$\Delta T_{\text{restant}} = \Delta T \times (1 - \eta) = 10 \times (1 - 0,70) = 3 \text{ K}$$
L'énergie nécessaire devient :
$$E_{\text{avec } 0,70} = 0,000335 \times 300 \times 3 \times 24 \approx 7,2 \text{ kWh}$$
**Économie thermique :** $24 - 7,2 = \mathbf{16,8 \text{ kWh}}$ (soit environ $17 \text{ kWh}$) sur la journée.

**3. Bilan avec dégradation due au givre ($\eta = 0,50$)**
Si le rendement chute à $50 \%$, l'écart restant passe à $5 \text{ K}$ :
$$E_{\text{avec } 0,50} = 0,000335 \times 300 \times 5 \times 24 \approx 12,1 \text{ kWh}$$
**Économie thermique :** $24 - 12,1 = \mathbf{11,9 \text{ kWh}}$ (soit environ $12 \text{ kWh}$). L'économie est réduite de près d'un tiers par rapport au rendement nominal.

**4. Cas d'une ventilation intermittente ($12 \text{ h}$ au lieu de $24 \text{ h}$)**
Le temps de fonctionnement est divisé par deux, les besoins énergétiques le sont donc également :
- Sans récupération : $24 / 2 = \mathbf{12 \text{ kWh}}$.
- Avec $\eta = 0,70$ : $7,2 / 2 = \mathbf{3,6 \text{ kWh}}$.

**Commentaire :**
Ce calcul met en évidence deux enseignements majeurs :
1. **L'efficacité de la récupération :** Elle permet de diviser par plus de trois la charge thermique liée au renouvellement d'air dans des conditions nominales.
2. **La sensibilité aux conditions réelles :** La dégradation hivernale (givre, nécessitant un dégivrage ou un bypass) impacte lourdement le bilan. Le rendement saisonnier réel compte bien plus que le rendement de fiche. 
Enfin, il ne faut pas convertir hâtivement ces $\text{kWh}$ thermiques en euros : il s'agit d'un besoin thermique brut, qui doit être replacé dans le bilan global du bâtiment (incluant les apports gratuits, l'inertie, et le rendement de la chaîne de production de chaleur) et mis en regard du coût réel du système de ventilation (électricité des ventilateurs, maintenance).

### Exercice 3 — Expliquer pourquoi « bien fermé » et « bien ventilé » ne s'opposent pas

**Objectif :** Rédiger une explication structurée montrant la complémentarité entre l'étanchéité à l'air et le renouvellement de l'air.

**Exemple de réponse modèle :**

« Bien fermé » et « bien ventilé » sont deux exigences qui ne s'opposent pas, mais qui s'articulent pour maîtriser les flux du bâtiment. 

Premièrement, il faut distinguer l'**infiltration** de la **ventilation**. Une enveloppe « bien fermée » signifie que les passages involontaires d'air (fissures, jonctions, traversées) sont réduits et connus. On ne laisse plus le vent ou le tirage thermique décider du renouvellement. À l'inverse, « bien ventilé » signifie que ce renouvellement est organisé : l'entrée d'air neuf est filtrée, le chemin de l'air est prévu, et l'extraction se fait à la source dans les pièces humides. 

Deuxièmement, ces deux concepts sont indissociables pour garantir la **qualité de l'air**. Une enveloppe très étanche mais sans ventilation maîtrisée laisserait s'accumuler les productions internes (CO₂, humidité, composés volatils), transformant le logement en bocal. À l'inverse, ajouter une ventilation mécanique dans une enveloppe perméable revient à payer deux fois le renouvellement : une fois par les fuites subies, une fois par le système contrôlé, tout en créant des déséquilibres de pression néfastes.

Enfin, la **récupération de chaleur** n'a de sens que si le bâtiment est bien fermé. Elle ne supprime pas le besoin d'air neuf, mais évite de jeter la chaleur de l'air extrait. Si l'air s'échappe par des fuites dispersées, il contourne l'échangeur et rend la récupération impossible. 

En conclusion, la vraie opposition n'est pas entre « fermer » et « ventiler », mais entre *subir* les flux et les *gouverner*. On peut et on doit être exigeant sur l'étanchéité tout en étant exigeant sur la ventilation.

**Critères d'une bonne réponse :**
- **Clarté des définitions :** L'étudiant doit bien séparer l'infiltration (subie, aléatoire, non filtrée) de la ventilation (choisie, dimensionnée, filtrée).
- **Compréhension du bilan thermique :** Mentionner que l'air qui fuit par les parois échappe à l'échangeur de chaleur, rendant la récupération inefficace.
- **Enjeu sanitaire :** Expliquer que l'étanchéité sans ventilation dégrade la qualité de l'air intérieur (accumulation de polluants et d'humidité).
- **Synthèse :** Conclure sur la notion de « frontière maîtrisée » où l'on remplace le hasard par un système conçu et équilibré.

## Chapitre 16 — Régler le chauffage : la température comme consigne

### Exercice 1 — Construire une courbe de chauffe simple

## Objectif de l'exercice

Il s'agit de déterminer l'équation d'une courbe de chauffe à partir de deux points de fonctionnement, puis de l'interpréter pour un plancher chauffant dans un bâtiment RT 2012.

---

### Étape 1 — Identifier les deux points de fonctionnement

On note :
- Point froid $F$ : $T_{\text{ext},F} = -5\,°\text{C}$, $T_{\text{eau},F} = 35\,°\text{C}$
- Point chaud $C$ : $T_{\text{ext},C} = +15\,°\text{C}$, $T_{\text{eau},C} = 25\,°\text{C}$

La courbe de chauffe lie la température de départ d'eau $T_{\text{eau}}$ à la température extérieure $T_{\text{ext}}$ par une loi affine :

$$T_{\text{eau}} = a \cdot T_{\text{ext}} + b$$

où $a$ est la pente (en $\text{K}_{\text{eau}}/\text{K}_{\text{ext}}$) et $b$ l'ordonnée à l'origine (température d'eau pour $T_{\text{ext}} = 0\,°\text{C}$).

---

### Étape 2 — Calculer la pente $a$

Par définition :

$$a = \frac{\Delta T_{\text{eau}}}{\Delta T_{\text{ext}}} = \frac{T_{\text{eau},C} - T_{\text{eau},F}}{T_{\text{ext},C} - T_{\text{ext},F}} = \frac{25 - 35}{15 - (-5)} = \frac{-10}{20} = -0{,}5 \ \text{K}_{\text{eau}}/\text{K}_{\text{ext}}$$

**Interprétation** : la pente vaut $-0{,}5$. Autrement dit, pour chaque kelvin de *refroidissement* extérieur, la température de départ d'eau *monte* d'un demi-kelvin. En valeur absolue, la « pente de chauffe » est de $0{,}5\ \text{K d'eau par K extérieur}$.

---

### Étape 3 — Déterminer l'ordonnée à l'origine $b$

On utilise l'un des deux points, par exemple le point froid :

$$35 = a \cdot (-5) + b \quad\Longrightarrow\quad b = 35 + 0{,}5 \times 5 = 35 + 2{,}5 = 37{,}5\,°\text{C}$$

Vérification avec le point chaud : $25 = -0{,}5 \times 15 + b \Rightarrow b = 25 + 7{,}5 = 32{,}5$ ? Non — refaisons le calcul :

$$-0{,}5 \times 15 = -7{,}5 \quad\Longrightarrow\quad b = 25 + 7{,}5 = 32{,}5$$

Il y a ici une incohérence apparente qui mérite attention. Reprenons avec la forme point-pente pour lever toute ambiguïté :

$$T_{\text{eau}} - T_{\text{eau},F} = a\,(T_{\text{ext}} - T_{\text{ext},F})$$
$$T_{\text{eau}} = 35 - 0{,}5\,(T_{\text{ext}} + 5) = 35 - 0{,}5\,T_{\text{ext}} - 2{,}5 = 32{,}5 - 0{,}5\,T_{\text{ext}}$$

Donc $b = 32{,}5\,°\text{C}$ (et non $37{,}5$ : l'erreur venait d'un signe mal reporté). **L'équation finale est :**

$$\boxed{T_{\text{eau}} = 32{,}5 - 0{,}5 \cdot T_{\text{ext}}}$$

Vérification :
- $T_{\text{ext}} = -5\,°\text{C}$ : $T_{\text{eau}} = 32{,}5 + 2{,}5 = 35\,°\text{C}$ ✓
- $T_{\text{ext}} = +15\,°\text{C}$ : $T_{\text{eau}} = 32{,}5 - 7{,}5 = 25\,°\text{C}$ ✓

---

### Étape 4 — Calculer $T_{\text{eau}}$ pour $T_{\text{ext}} = 10\,°\text{C}$

$$T_{\text{eau}}(10) = 32{,}5 - 0{,}5 \times 10 = 32{,}5 - 5 = 27{,}5\,°\text{C}$$

On peut aussi raisonner en écart par rapport au point froid : entre $-5\,°\text{C}$ et $+10\,°\text{C}$, l'écart extérieur est de $+15\ \text{K}$, donc l'eau baisse de $0{,}5 \times 15 = 7{,}5\ \text{K}$, soit $35 - 7{,}5 = 27{,}5\,°\text{C}$.

---

### Étape 5 — Cohérence avec l'objectif de $30\,°\text{C}$

L'objectif mentionné dans l'énoncé est $30\,°\text{C}$ d'eau. Or on obtient $27{,}5\,°\text{C}$ pour $T_{\text{ext}} = 10\,°\text{C}$, soit **$2{,}5\ \text{K}$ en dessous de l'objectif**.

**Interprétation** : la courbe est légèrement « basse » pour cet objectif. Deux lectures possibles :
1. La surface d'échange du plancher chauffant est généreuse, et une eau à $27{,}5\,°\text{C}$ suffit à maintenir le confort — c'est une bonne nouvelle pour le COP.
2. Les déperditions réelles du bâtiment sont supérieures aux hypothèses, et il faudra relever la courbe (translation parallèle, ou « pied de courbe ») pour atteindre $30\,°\text{C}$ à $10\,°\text{C}$ extérieur.

---

### Étape 6 — Tracé et pertinence pour un bâtiment RT 2012

**Tracé** : la droite passe par $(-5 ; 35)$ et $(+15 ; 25)$. Elle est décroissante, de pente modérée.

| $T_{\text{ext}}$ (°C) | $T_{\text{eau}}$ (°C) |
|:---:|:---:|
| −5 | 35 |
| 0 | 32,5 |
| 5 | 30 |
| 10 | 27,5 |
| 15 | 25 |

**Pertinence RT 2012** :
- Un bâtiment RT 2012 est bien isolé, avec des déperditions faibles et une surface d'émetteurs souvent généreuse (plancher chauffant sur toute la dalle).
- Une pente de $0{,}5$ est **cohérente** pour ce type de bâtiment : les besoins en relèvement de température d'eau par grand froid sont modérés.
- À titre de comparaison, un bâtiment ancien mal isolé requerrait une pente de $0{,}8$ à $1{,}2$ (radiateurs devant compenser de fortes déperditions).
- Les températures d'eau restent partout $\leq 35\,°\text{C}$, ce qui est idéal pour le COP d'une PAC sur plancher chauffant basse température.

**Conclusion** : la courbe obtenue est thermodynamiquement pertinente pour un bâtiment RT 2012 équipé d'un plancher chauffant. Si l'occupant vise strictement $30\,°\text{C}$ à $10\,°\text{C}$ extérieur, une translation verticale de $+2{,}5\ \text{K}$ (pied de courbe) suffit, sans toucher à la pente.

### Exercice 2 — Ordre de grandeur d'un abaissement de consigne

## Objectif de l'exercice

Estimer rapidement, par une règle empirique, l'économie réalisée en abaissant la consigne de $1\ \text{K}$, puis convertir cette économie thermique en économie électrique via le COP. Enfin, discuter les limites de la règle selon le type de bâtiment.

---

### Étape 1 — Donnée de départ

- Consommation annuelle de chauffage : $E_{\text{th}} = 12\,000\ \text{kWh}_{\text{th}}$
- Saison de chauffage : $220$ jours (information contextuelle, non nécessaire au calcul direct)
- Abaissement : $\Delta T_{\text{cons}} = 20 - 19 = 1\ \text{K}$
- Règle empirique : $7\ \%$ d'économie thermique par kelvin en climat tempéré

---

### Étape 2 — Économie thermique annuelle

$$E_{\text{th, éco}} = 0{,}07 \times E_{\text{th}} = 0{,}07 \times 12\,000 = 840\ \text{kWh}_{\text{th}}/\text{an}$$

**Résultat** : l'abaissement permanent de $1\ \text{K}$ économise **$840\ \text{kWh}$ thermiques par an**.

---

### Étape 3 — Conversion en économie électrique

La pompe à chaleur restitue $E_{\text{th}}$ en prélevant $E_{\text{élec}} = E_{\text{th}} / \text{COP}$ sur le réseau électrique. Avec un COP saisonnier de $3{,}5$ :

$$E_{\text{élec, éco}} = \frac{E_{\text{th, éco}}}{\text{COP}} = \frac{840}{3{,}5} = 240\ \text{kWh}_{\text{élec}}/\text{an}$$

**Résultat** : l'économie d'électricité est de **$240\ \text{kWh}_{\text{élec}}$ par an**.

---

### Étape 4 — Traduction monétaire (ordre de grandeur)

Avec un tarif de l'ordre de $0{,}25\ € / \text{kWh}$ (valeur indicative, cohérente avec les ordres de grandeur du chapitre) :

$$\text{Gain} \approx 240 \times 0{,}25 \approx 60\ € / \text{an}$$

Ce montant est modeste en valeur absolue, mais le geste technique est **gratuit** : il suffit d'un réglage sur le thermostat, sans investissement matériel.

---

### Étape 5 — Discussion critique de la règle des $7\ \%$

La règle empirique de $7\ \%$ par kelvin est une approximation valable en climat tempéré et pour un bâtiment « moyen ». Sa pertinence varie fortement selon le niveau d'isolation.

#### Cas 1 — Bâtiment très isolé (type RT 2012, RE 2020, passif)

- Les besoins de chauffage sont faibles (par exemple $15$ à $30\ \text{kWh}/\text{m}^2.\text{an}$).
- Les **apports gratuits** (solaire par les vitrages, métabolisme des occupants, appareils électriques) couvrent une fraction importante, parfois majoritaire, des déperditions.
- Dans ce cas, abaisser la consigne de $1\ \text{K}$ peut avoir un effet relatif **inférieur à $7\ \%$**, car une partie des degrés est « offerte » par les apports gratuits : baisser la consigne ne réduit que la fraction des besoins couverte par la PAC.
- En contrepartie, le gain en confort d'été et la réduction des surchauffes peuvent justifier l'abaissement même si l'économie thermique est modeste.

#### Cas 2 — Bâtiment très déperditif (ancien mal isolé, passoires thermiques)

- Les déperditions sont proportionnelles à $\Delta T = T_{\text{int}} - T_{\text{ext}}$ avec un coefficient $U \cdot A$ élevé.
- Les apports gratuits sont négligeables devant les pertes.
- Chaque kelvin de consigne pèse **pleinement** sur le bilan, et la règle des $7\ \%$ peut même **sous-estimer** le gain réel, notamment en climat rigoureux où les heures très froides sont nombreuses.
- Un abaissement de $1\ \text{K}$ peut alors représenter $8$ à $10\ \%$ de la facture.

#### Autres limites de la règle

- La règle suppose un abaissement **permanent** (24 h/24, 7 j/7). Un abaissement uniquement nocturne ou en période d'absence donne un gain inférieur.
- Elle ne tient pas compte de l'effet du COP : or, abaisser la consigne peut aussi permettre à la PAC de produire une eau légèrement plus froide, donc d'améliorer son COP, ce qui **amplifie** le gain électrique au-delà du simple calcul thermique.
- Elle ignore les effets de **relance** : si l'abaissement est intermittent, la puissance de relance peut dégrader le COP instantané et réduire le bénéfice.

---

### Synthèse

| Grandeur | Valeur |
|:---|:---:|
| Économie thermique | $840\ \text{kWh}_{\text{th}}/\text{an}$ |
| Économie électrique (COP = 3,5) | $240\ \text{kWh}_{\text{élec}}/\text{an}$ |
| Gain monétaire indicatif | $\sim 60\ € / \text{an}$ |

**À retenir** : la règle des $7\ \%$ par kelvin est un outil de première estimation, utile pour sensibiliser un occupant ou dimensionner rapidement un gisement d'économies. Elle doit être affinée par une étude thermique complète dans les bâtiments à faible besoin ou à très forte déperdition.

### Exercice 3 — Deux stratégies d'abaissement nocturne

## Objectif de l'exercice

Comparer deux stratégies de gestion nocturne de la consigne sur une nuit de huit heures : maintien à $20\,°\text{C}$ (stratégie A) ou abaissement à $17\,°\text{C}$ avec relance (stratégie B — l'énoncé comporte une coquille en nommant deux fois « A »). Calculer les énergies thermique et électrique pour chacune, puis discuter les hypothèses simplificatrices.

---

### Données

- Durée de la nuit : $\Delta t = 8\ \text{h}$
- Déperditions du bâtiment : $G = 120\ \text{W/K}$
- Température extérieure moyenne nocturne : $T_{\text{ext}} = 5\,°\text{C}$
- PAC : puissance $P_{\text{PAC}} = 6\ \text{kW}$, COP moyen $= 3{,}8$
- Stratégie A : $T_{\text{int}} = 20\,°\text{C}$ maintenue $8\ \text{h}$
- Stratégie B : abaissement à $17\,°\text{C}$ pendant $7\ \text{h}$, puis relance de $17\,°\text{C}$ à $20\,°\text{C}$ en $1\ \text{h}$

---

## Stratégie A — Maintien à $20\,°\text{C}$

### Étape A1 — Écart de température

$$\Delta T_A = T_{\text{int}} - T_{\text{ext}} = 20 - 5 = 15\ \text{K}$$

### Étape A2 — Déperditions horaires

$$\dot{Q}_A = G \cdot \Delta T_A = 120 \times 15 = 1\,800\ \text{W}$$

### Étape A3 — Énergie thermique perdue sur $8\ \text{h}$

$$E_{\text{th},A} = \dot{Q}_A \times 8 = 1\,800 \times 8 = 14\,400\ \text{Wh} = 14{,}4\ \text{kWh}_{\text{th}}$$

### Étape A4 — Énergie électrique consommée

$$E_{\text{élec},A} = \frac{E_{\text{th},A}}{\text{COP}} = \frac{14{,}4}{3{,}8} \approx 3{,}79\ \text{kWh}_{\text{élec}}$$

---

## Stratégie B — Abaissement à $17\,°\text{C}$ puis relance

L'énoncé indique « abaissement pendant huit heures, avec une relance d'une heure avant le réveil ». La lecture cohérente avec la nuit de $8\ \text{h}$ au total est : $7\ \text{h}$ d'abaissement + $1\ \text{h}$ de relance $= 8\ \text{h}$.

### Phase 1 — Abaissement ($7\ \text{h}$)

#### Étape B1 — Température intérieure moyenne

La température intérieure décroît de $20\,°\text{C}$ à $17\,°\text{C}$. En première approximation (décroissance linéaire), la moyenne est :

$$T_{\text{int, moy}} = \frac{20 + 17}{2} = 18{,}5\,°\text{C}$$

*Remarque* : le corrigé-type du chapitre utilise une estimation légèrement différente ($(18{,}5 + 17)/2 - 5 = 12{,}75\ \text{K}$), qui correspond à une décroissance un peu plus rapide en début de nuit. Nous conservons ici l'approche linéaire standard pour la clarté, puis nous donnerons la valeur du corrigé-type.

#### Étape B2 — Écart moyen et déperditions

Approche linéaire standard :
$$\Delta T_{\text{moy}} = 18{,}5 - 5 = 13{,}5\ \text{K}$$
$$\dot{Q}_{\text{moy}} = 120 \times 13{,}5 = 1\,620\ \text{W}$$

Valeur du corrigé-type (décroissance pondérée) :
$$\Delta T_{\text{moy}} = 12{,}75\ \text{K} \quad\Longrightarrow\quad \dot{Q}_{\text{moy}} = 120 \times 12{,}75 = 1\,530\ \text{W}$$

#### Étape B3 — Énergie thermique perdue pendant $7\ \text{h}$

Avec la valeur du corrigé-type :
$$E_{\text{th, abaiss}} = 1\,530 \times 7 = 10\,710\ \text{Wh} \approx 10{,}7\ \text{kWh}_{\text{th}}$$

### Phase 2 — Relance ($1\ \text{h}$)

#### Étape B4 — Énergie de relance

Pendant la relance, la PAC doit :
1. Compenser les déperditions (proches de celles du régime $20\,°\text{C}$, soit $1\,800\ \text{W}$).
2. Remonter la température intérieure de $17$ à $20\,°\text{C}$, donc recharger l'inertie du bâtiment.

**Hypothèse simplificatrice** (explicitement posée dans l'énoncé) : on néglige l'inertie. Dans ce cas, la relance ne coûte que les déperditions à $20\,°\text{C}$ :

$$E_{\text{th, relance}} \approx 1\,800 \times 1 = 1{,}8\ \text{kWh}_{\text{th}}$$

*Note critique* : cette hypothèse est forte. En réalité, la relance doit fournir en plus l'énergie stockée dans les murs et la dalle pendant la descente en température.

#### Étape B5 — Énergie thermique totale de la nuit (stratégie B)

$$E_{\text{th},B} = E_{\text{th, abaiss}} + E_{\text{th, relance}} \approx 10{,}7 + 1{,}8 = 12{,}5\ \text{kWh}_{\text{th}}$$

#### Étape B6 — Énergie électrique consommée

$$E_{\text{élec},B} = \frac{E_{\text{th},B}}{\text{COP}} = \frac{12{,}5}{3{,}8} \approx 3{,}29\ \text{kWh}_{\text{élec}}$$

---

## Comparaison et économie

| Grandeur | Stratégie A | Stratégie B |
|:---|:---:|:---:|
| Énergie thermique | $14{,}4\ \text{kWh}_{\text{th}}$ | $12{,}5\ \text{kWh}_{\text{th}}$ |
| Énergie électrique | $3{,}79\ \text{kWh}_{\text{élec}}$ | $3{,}29\ \text{kWh}_{\text{élec}}$ |

Économie électrique sur la nuit :

$$\Delta E_{\text{élec}} = 3{,}79 - 3{,}29 \approx 0{,}5\ \text{kWh}_{\text{élec}}$$

Soit un gain relatif d'environ :

$$\frac{0{,}5}{3{,}79} \approx 13\ \%$$

---

## Discussion des hypothèses simplificatrices

### 1. Inertie négligée

C'est l'hypothèse **la plus fragile**. Un bâtiment à « moyenne inertie » stocke typiquement plusieurs dizaines de $\text{kWh}$ par kelvin (masse de la dalle, des murs, des meubles). La descente de $20$ à $17\,°\text{C}$ libère cette énergie, qui *réduit* les pertes pendant l'abaissement (la température baisse moins vite qu'attendu) mais *alourdit* la relance (il faut recharger la masse thermique). Si l'inertie est forte :
- la relance demande plus que $1{,}8\ \text{kWh}_{\text{th}}$ ;
- la durée de relance peut dépasser $1\ \text{h}$ ;
- le confort au réveil n'est pas garanti (sensation de parois froides).

### 2. Puissance de relance non bornée

Le calcul suppose que la PAC peut fournir instantanément la puissance nécessaire à la relance. Or la PAC est limitée à $P_{\text{PAC}} = 6\ \text{kW}$. Si la relance demande, par exemple, $4\ \text{kW}_{\text{th}}$ pour les déperditions + $3\ \text{kW}_{\text{th}}$ pour recharger l'inertie $= 7\ \text{kW}_{\text{th}}$, la PAC sature et la montée en température prend plus d'une heure. L'appoint électrique (résistance) peut alors se déclencher, avec un COP de $1$, ce qui **détruit** le bénéfice de l'abaissement.

### 3. COP supposé constant

En réalité, pendant la relance, la PAC doit produire une eau **plus chaude** pour transmettre rapidement la puissance aux émetteurs. Or un $T_{\text{eau}}$ plus élevé dégrade le COP (condensation à plus haute pression). Un COP qui passerait de $3{,}8$ à $3{,}0$ pendant la relance grèverait significativement l'économie :

$$E_{\text{élec, relance, COP dégradé}} = \frac{1{,}8}{3{,}0} = 0{,}6\ \text{kWh}_{\text{élec}} \quad\text{au lieu de}\quad \frac{1{,}8}{3{,}8} \approx 0{,}47\ \text{kWh}_{\text{élec}}$$

### 4. Autres hypothèses implicites

- $T_{\text{ext}}$ supposée constante à $5\,°\text{C}$ toute la nuit (or elle baisse souvent en fin de nuit, ce qui aggrave les déperditions au moment de la relance).
- Apports gratuits nuls (pas de vent, pas d'occupation, pas de métabolisme nocturne significatif).
- Zonage uniforme (toutes les pièces suivent la même loi).

---

## Conclusion

Le calcul donne une **économie théorique d'environ $13\ \%$** sur la nuit en faveur de la stratégie B (abaissement nocturne). Ce résultat est **robuste en ordre de grandeur** pour un bâtiment à inertie moyenne et une PAC correctement dimensionnée.

Il devient **fragile** dès que l'inertie est forte (bâtiment lourd, plancher chauffant sur dalle pleine) : dans ce cas, la relance est longue, coûteuse, et potentiellement inconfortable. C'est exactement ce que souligne le chapitre : « *Un piège classique est l'abaissement nocturne trop agressif dans un plancher chauffant* ».

**Recommandation pratique** :
- Inertie faible à moyenne (radiateurs, bâtiment léger) → abaissement nocturne de $2$ à $3\ \text{K}$ généralement gagnant.
- Inertie forte (plancher chauffant sur dalle béton) → abaissement modéré de $1$ à $2\ \text{K}$, amorcé tôt en soirée et stoppé avant le réveil, pour laisser la dalle « pousser » lentement.

## Chapitre 17 — Le froid commercial : une chaîne, pas un frigo

### Exercice 1 — Établir un bilan simplifié

## Exercice 1 : Établir un bilan simplifié

### Partie 1 : Meuble fermé

**Données :**
- Charge utile : $\dot{Q}_{\text{utile}} = 500 \text{ W}$
- Pertes parois et joints : $\dot{Q}_{\text{parois}} = 300 \text{ W}$
- Renouvellement d'air : $\dot{Q}_{\text{air}} = 800 \text{ W}$
- Dégivrage (moyenne 24 h) : $\dot{Q}_{\text{dégivrage}} = 200 \text{ W}$
- COP moyen : $\text{COP} = 2{,}5$

**Étape 1 : Charge thermique totale**

La charge thermique totale $\dot{Q}_{\text{total}}$ que l'évaporateur doit extraire est la somme de toutes les charges :

$$\dot{Q}_{\text{total}} = \dot{Q}_{\text{utile}} + \dot{Q}_{\text{parois}} + \dot{Q}_{\text{air}} + \dot{Q}_{\text{dégivrage}}$$

$$\dot{Q}_{\text{total}} = 500 + 300 + 800 + 200 = 1800 \text{ W}$$

**Étape 2 : Puissance électrique consommée**

Le COP (Coefficient de Performance) est défini comme le rapport entre la chaleur extraite et l'énergie électrique consommée :

$$\text{COP} = \frac{\dot{Q}_{\text{total}}}{\dot{W}_{\text{élec}}}$$

D'où la puissance électrique moyenne :

$$\dot{W}_{\text{élec}} = \frac{\dot{Q}_{\text{total}}}{\text{COP}} = \frac{1800}{2{,}5} = 720 \text{ W}$$

**Résultat meuble fermé :** $\dot{Q}_{\text{total}} = 1800 \text{ W}$ et $\dot{W}_{\text{élec}} = 720 \text{ W}$.

---

### Partie 2 : Meuble ouvert équivalent

**Nouvelle donnée :**

Pour un meuble ouvert, la charge liée au renouvellement d'air est multipliée par 3 (cf. chapitre : « un meuble ouvert peut consommer deux à trois fois plus qu'un meuble fermé »).

$$\dot{Q}_{\text{air, ouvert}} = 3 \times 800 = 2400 \text{ W}$$

**Étape 1 : Nouvelle charge totale**

Les autres charges restent identiques :

$$\dot{Q}_{\text{total, ouvert}} = 500 + 300 + 2400 + 200 = 3400 \text{ W}$$

**Étape 2 : Nouvelle puissance électrique**

En supposant le même COP moyen (hypothèse simplificatrice, voir discussion ci-dessous) :

$$\dot{W}_{\text{élec, ouvert}} = \frac{3400}{2{,}5} = 1360 \text{ W}$$

**Résultat meuble ouvert :** $\dot{Q}_{\text{total, ouvert}} = 3400 \text{ W}$ et $\dot{W}_{\text{élec, ouvert}} = 1360 \text{ W}$.

---

### Partie 3 : Surcoût annuel

**Étape 1 : Différence de puissance électrique**

$$\Delta \dot{W} = \dot{W}_{\text{élec, ouvert}} - \dot{W}_{\text{élec, fermé}} = 1360 - 720 = 640 \text{ W} = 0{,}64 \text{ kW}$$

**Étape 2 : Énergie supplémentaire consommée par an**

Fonctionnement continu : 24 h/jour, 365 jours/an.

$$E_{\text{suppl}} = \Delta \dot{W} \times 24 \times 365 = 0{,}64 \times 8760 = 5606{,}4 \text{ kWh/an}$$

**Étape 3 : Surcoût financier**

Prix de l'électricité : $0{,}15 \text{ €/kWh}$.

$$\text{Surcoût} = 5606{,}4 \times 0{,}15 = 840{,}96 \text{ €/an}$$

Soit environ **841 € par an** pour un seul meuble.

---

### Discussion et vérifications

**Hypothèse COP constant :**

Nous avons supposé que le COP restait inchangé à 2,5. En réalité, un meuble ouvert impose à l'évaporateur de travailler à plus basse température pour compenser l'afflux continu d'air chaud, ce qui dégrade le COP réel (cf. exercice 2 sur Carnot). Le surcoût réel serait donc **supérieur** à 841 €/an.

**Ordre de grandeur :**

Un supermarché moyen compte des dizaines de meubles réfrigérés. Si plusieurs sont ouverts, le surcoût annuel peut atteindre plusieurs milliers d'euros, ce qui justifie l'installation de portes ou de rideaux de nuit.

**Cas limite :**

Si le magasin fermait 8 h par nuit avec des rideaux baissés sur les meubles ouverts, la charge de renouvellement d'air chuterait pendant ces heures. L'économie dépendrait de la durée effective de fermeture et de l'efficacité du rideau, mais ne peut être chiffrée sans données supplémentaires.

**Homogénéité des unités :**

Toutes les puissances sont en watts (W), l'énergie en kilowattheures (kWh), le coût en euros (€). Les conversions W → kW ont été effectuées avant le calcul énergétique.

**Réponse finale :**
- Meuble fermé : $1800 \text{ W}$ à extraire, $720 \text{ W}$ électriques.
- Meuble ouvert : $3400 \text{ W}$ à extraire, $1360 \text{ W}$ électriques.
- Surcoût annuel : **841 €** (sous hypothèse COP constant).

### Exercice 2 — Expliquer pourquoi fermer une porte change le COP observé

## Données du problème

- Consigne intérieure du meuble : $T_{\text{consigne}} = +4\ °\text{C}$
- Température ambiance magasin : $T_{\text{mag}} = +22\ °\text{C}$
- Température de rejet (extérieur) : $T_{\text{ext}} = +30\ °\text{C}$
- Température d'évaporation, meuble ouvert : $T_{\text{evap, ouv}} = -5\ °\text{C}$
- Température d'évaporation, meuble fermé : $T_{\text{evap, fer}} = +1\ °\text{C}$

Formule de Carnot (machine frigorifique) :

$$\text{COP}_{\text{Carnot}} = \frac{T_{\text{froide}}}{T_{\text{chaude}} - T_{\text{froide}}}$$

avec toutes les températures en **kelvins**.

---

## 1. Conversion des températures

On ajoute $273{,}15$ à chaque température Celsius :

| Grandeur | Valeur (°C) | Valeur (K) |
|---|---|---|
| $T_{\text{chaude}}$ (rejet) | $+30$ | $303{,}15$ |
| $T_{\text{evap, ouv}}$ | $-5$ | $268{,}15$ |
| $T_{\text{evap, fer}}$ | $+1$ | $274{,}15$ |

---

## 2. COP idéal — meuble ouvert

$$\text{COP}_{\text{ouv}} = \frac{268{,}15}{303{,}15 - 268{,}15} = \frac{268{,}15}{35} \approx 7{,}66$$

---

## 3. COP idéal — meuble fermé

$$\text{COP}_{\text{fer}} = \frac{274{,}15}{303{,}15 - 274{,}15} = \frac{274{,}15}{29} \approx 9{,}45$$

---

## 4. Comparaison et gain relatif

$$\frac{\text{COP}_{\text{fer}}}{\text{COP}_{\text{ouv}}} = \frac{9{,}45}{7{,}66} \approx 1{,}23$$

Le COP idéal est amélioré d'environ **23 %** simplement en relevant la température d'évaporation de 6 K (de -5 °C à +1 °C), grâce à la fermeture du meuble.

À charge thermique égale, la puissance électrique requise serait donc divisée par 1,23, soit une économie d'environ 19 %.

---

## 5. Interprétation physique

- **Meuble ouvert** : l'air chaud du magasin entre en continu. Pour absorber cette charge, l'évaporateur doit présenter un fort écart de température avec l'air ambiant → on descend $T_{\text{evap}}$ à $-5\ °\text{C}$. Or, plus $T_{\text{froide}}$ est basse, plus l'écart $T_{\text{chaude}} - T_{\text{froide}}$ est grand, et plus le travail de compression est coûteux (Carnot).
- **Meuble fermé** : les pertes sont limitées aux parois et aux brèves ouvertures. L'évaporateur peut se contenter de $+1\ °\text{C}$ tout en maintenant la consigne de $+4\ °\text{C}$ (écart de 3 K raisonnable pour l'échange).

**Conclusion :** fermer la porte agit sur **deux leviers cumulés** :

1. **Réduction de la charge thermique** (moins d'air chaud à refroidir) ;
2. **Amélioration du COP** (température d'évaporation plus haute).

C'est la combinaison de ces deux effets qui explique pourquoi un meuble fermé consomme typiquement deux à trois fois moins qu'un meuble ouvert équivalent, bien au-delà de ce que la seule réduction de charge laisserait prévoir.

---

## 6. Vérifications

- Unités : températures en K dans Carnot ✓
- Signe : $T_{\text{chaude}} > T_{\text{froide}}$, dénominateur positif ✓
- Ordre de grandeur : un COP de Carnot de 7 à 10 pour du froid positif est typique ; le COP réel (exerc. 1 : 2,5) est nettement plus bas à cause des irréversibilités (compression réelle, détendeur, ventilateurs, pertes électriques).
- Cas limite : si $T_{\text{evap}} \to T_{\text{chaude}}$, le COP tend vers l'infini, mais il n'y a alors plus d'échange thermique possible. La consigne $+4\ °\text{C}$ impose $T_{\text{evap}} < 4\ °\text{C}$.

### Exercice 3 — Dessiner une chaîne à cinq maillons

## 1. Schéma de la chaîne du froid (produit surgelé)

```
[1] Usine de production  ──►  [2] Camion frigorifique  ──►  [3] Plateforme logistique
                                       │
                                       ▼
            [5] Meuble de vente  ◄──  [4] Réserve magasin
```

Pour un produit surgelé, la consigne typique est de l'ordre de $-18\ °\text{C}$ (froid négatif) sur l'ensemble de la chaîne.

---

## 2. Caractérisation des cinq maillons

| # | Maillon | Type de machine frigorifique | Principale source de charge thermique | Point de rupture possible |
|---|---|---|---|---|
| 1 | Usine de production | Groupe central à compresseurs (souvent en salle des machines), évaporateurs dans tunnels de surgélation et chambres froides | Charge utile (surgélation rapide du produit chaud ou tiède) + pertes parois | Panne compresseur principal, fuite de fluide frigorigène, sonde de régulation défaillante |
| 2 | Camion frigorifique | Groupe autonome (moteur diesel ou électrique auxiliaire), parfois alimenté par le moteur du véhicule | Renouvellement d'air (ouvertures de portes lors des livraisons) + pertes parois + ensoleillement de la caisse | Panne du groupe en route, joint de porte défaillant, oubli de branchement à quai, carburant épuisé |
| 3 | Plateforme logistique | Groupe central industriel, évaporateurs à grande portée, quais à sas | Renouvellement d'air (trafic chariots, ouvertures de quais) + dégivrage | Porte de quai laissée ouverte, panne ventilateur évaporateur, dégivrage mal synchronisé |
| 4 | Réserve du magasin | Groupe central du magasin ou condensing unit dédiée, chambre froide négative | Pertes parois + ouvertures de porte (réassort vers la surface de vente) | Porte de chambre froide mal refermée, sonde HS, surcharge empêchant la circulation d'air |
| 5 | Meuble de vente | Groupe autonome intégré (petit compresseur en partie basse) ou raccordé au groupe central | Renouvellement d'air (clients), rayonnement ambiant, dégivrage, éclairage | Porte laissée ouverte, surcharge bloquant les grilles de soufflage, givre excessif, thermostat déréglé |

---

## 3. Réflexion : une panne de deux heures entraîne-t-elle la perte du produit ?

La réponse n'est **pas automatique** : elle dépend de plusieurs facteurs que l'étudiant doit identifier.

### Critère de décision
Le produit est perdu si, à l'issue des deux heures, sa **température à cœur** est sortie de la plage acceptable (par exemple $T_{\text{cœur}} > -12\ °\text{C}$ pour un surgelé, selon la réglementation et le produit). Or, la température à cœur évolue selon un **transitoire thermique** gouverné par l'inertie.

### Facteurs déterminants

1. **Inertie thermique du produit**
   $$\tau \sim \frac{m \cdot c_p}{h \cdot S}$$
   Plus la masse $m$ et la chaleur massique $c_p$ sont grandes, plus le produit met du temps à se réchauffer. Un carton de plusieurs kilogrammes de surgelés se réchauffe beaucoup plus lentement qu'un yaourt individuel.

2. **Température ambiante autour du produit**
   Un produit dans une chambre froide à $+5\ °\text{C}$ (panne du groupe négatif) se réchauffe bien plus lentement que le même produit sorti à l'air libre à $+25\ °\text{C}$.

3. **Isolation du contenant**
   Une palette filmée, dans une caisse isotherme de camion, ou dans une chambre froide aux parois isolées (panneaux sandwich, $e \sim 10$–$15\ \text{cm}$ de polyuréthane) bénéficie d'une **barrière thermique** qui prolonge l'autonomie froide.

4. **État initial du produit**
   Un produit à $-22\ °\text{C}$ dispose d'une « marge » de plusieurs degrés avant d'atteindre $-18\ °\text{C}$, puis d'une **marge de chaleur latente** considérable lors de la fusion de la glace contenue dans l'aliment.

5. **Redondance et rapidité de réaction**
   - Présence d'une alarme (télésurveillance, GTC) permettant d'intervenir vite.
   - Existence d'un groupe de secours, ou possibilité de transférer les produits vers un autre maillon.

### Conclusion

Pour un produit surgelé conditionné en cartons sur palette, dans une chambre froide ou un camion **fermé et isolé**, deux heures de panne n'entraînent **généralement pas** la perte du produit : l'inertie thermique (masse + chaleur latente de fusion de la glace) et l'isolation des parois suffisent à maintenir la température à cœur dans la plage acceptable. En revanche, dans un **meuble de vente ouvert** (maillon 5), sans porte ni inertie, la température de surface des produits exposés peut sortir de la plage en moins d'une heure si le froid est coupé.

---

## 4. Critères d'une bonne réponse (exercice ouvert)

Une réponse complète doit :

- **Identifier les cinq maillons** dans l'ordre logique (production → transport → logistique → réserve → vente).
- **Attribuer à chaque maillon** une technologie frigorifique plausible (groupe central vs autonome) cohérente avec son échelle.
- **Distinguer charge utile et charges parasites** (parois, renouvellement d'air, dégivrage).
- **Citer au moins un point de rupture réaliste** par maillon, en lien avec son fonctionnement (ex. : « porte de quai ouverte » pour la plateforme, et non « panne de centrale nucléaire »).
- **Mobiliser la notion d'inertie thermique** pour répondre à la question de la panne : masse, isolation, température initiale, chaleur latente.
- **Éviter les réponses binaires** (« oui/non le produit est perdu ») et raisonner en termes de *conditions* et de *plages acceptables*, en écho au chapitre qui insiste sur le fait qu'on ne vise pas une température parfaite mais une plage tolérable.
- **Ne pas inventer de valeurs chiffrées** non fournies : rester sur des ordres de grandeur et des raisonnements qualitatifs justifiés.

## Chapitre 18 — Chaîne du froid : le maillon le plus faible

### Exercice 1 — Estimer la montée en température d'une masse tampon après une courte coupure

## Exercice 1 — Estimer la montée en température d'une masse tampon après une courte coupure

### 1. Énergie entrée pendant 2 heures

Le flux thermique moyen traversant l'isolation est $\dot{Q} = 25\ \text{W} = 25\ \text{J·s}^{-1}$.

La durée de la coupure est $\Delta t = 2\ \text{h} = 2 \times 3600\ \text{s} = 7200\ \text{s}$.

L'énergie thermique entrée dans la caisse s'obtient par :$$E = \dot{Q} \times \Delta t = 25 \times 7200 = 180\,000\ \text{J} = 180\ \text{kJ}$$

**Résultat :** $E = 180\ \text{kJ}$.

### 2. Masse de glace fondue

La chaleur latente de fusion de l'eau est $L_f = 334\ \text{kJ·kg}^{-1}$. Pendant le changement de phase, toute l'énergie entrée sert à fondre la glace, sans élever la température. La masse fondue vaut donc :$$m_{\text{fondue}} = \frac{E}{L_f} = \frac{180}{334} \approx 0{,}539\ \text{kg} \approx 540\ \text{g}$$

**Résultat :** environ $540\ \text{g}$ de glace ont fondu.

### 3. Conclusion sur la température de la masse tampon après 2 heures

La caisse contenait initialement $20\ \text{kg}$ de glace. Après 2 heures, il reste $20 - 0{,}539 = 19{,}46\ \text{kg}$ de glace en équilibre avec l'eau de fusion.

**Température de la masse tampon :** tant qu'il subsiste de la glace dans le mélange, la température reste à $0\ °\text{C}$ (changement de phase isotherme à pression atmosphérique). La masse tampon n'a donc subi **aucune excursion** de température.

**Conséquence pour les produits :** les vaccins en contact avec la masse tampon sont maintenus à une température proche de $0\ °\text{C}$. Ils n'ont pas subi d'excursion thermique. Remarque pratique : pour des vaccins dont la consigne est typiquement $+2\ °\text{C}$ à $+8\ °\text{C}$, une masse tampon à $0\ °\text{C}$ peut même poser un risque de gel ; le dimensionnement doit prévoir une interface isolante entre la glace et le produit.

### 4. Raisonnement pour une coupure de 8 heures

Même méthode, avec $\Delta t = 8 \times 3600 = 28\,800\ \text{s}$ :$$E = 25 \times 28\,800 = 720\,000\ \text{J} = 720\ \text{kJ}$$$$m_{\text{fondue}} = \frac{720}{334} \approx 2{,}16\ \text{kg}$$

Il reste $20 - 2{,}16 = 17{,}84\ \text{kg}$ de glace. La température de la masse tampon est **toujours de $0\ °\text{C}$**, puisqu'il reste largement de la glace.

### 5. Commentaire sur la différence de nature entre les deux situations

**Sur le plan thermique**, les deux situations sont qualitativement identiques : dans les deux cas, la masse tampon n'est pas épuisée et sa température reste bloquée à $0\ °\text{C}$ par le changement de phase. Il n'y a donc eu aucune excursion thermique pour le tampon, ni pour les produits protégés. La notion de « récupération thermique » ne s'applique même pas ici, puisqu'il n'y a rien à récupérer : le service de froid a été rendu en continu.

**Sur le plan sanitaire**, en revanche, le chapitre insiste sur une asymétrie fondamentale : *la récupération thermique est réelle ; la récupération sanitaire est un mythe*. Si la coupure avait été beaucoup plus longue (par exemple plusieurs jours, épuisant toute la glace puis réchauffant l'eau de fusion jusqu'à $+10\ °\text{C}$), les vaccins auraient subi une excursion. Les remettre ensuite au froid stopperait la dégradation, mais **n'effacerait pas** les réactions biochimiques, enzymatiques ou immunologiques activées pendant l'excursion. Le produit aurait une mémoire de l'incident, et ce même si l'afficheur indique à nouveau une température correcte.

C'est cette mémoire qui fait toute la différence : la chaîne du froid se juge sur un film, pas sur une photo.

### 6. Vérifications et erreurs fréquentes

- **Unités :** $\text{W} = \text{J·s}^{-1}$, il faut donc impérativement convertir les heures en secondes. Confondre heures et minutes, ou W et kW, est l'erreur la plus fréquente.
- **Ordre de grandeur :** 25 W est un flux faible (comparable à une petite ampoule), 2 h est une durée courte ; obtenir seulement 540 g de glace fondue sur 20 kg est cohérent.
- **Cas limite :** si l'énergie entrée avait dépassé $m_{\text{totale}} \times L_f = 20 \times 334 = 6680\ \text{kJ}$, toute la glace aurait fondu et l'eau serait ensuite montée en température. On aurait alors dû appliquer $E_{\text{restante}} = m_{\text{eau}} \times c_{\text{eau}} \times \Delta T$ avec $c_{\text{eau}} \approx 4{,}18\ \text{kJ·kg}^{-1}\text{·K}^{-1}$.

### Exercice 2 — Distinguer température de l'air et température du produit dans un même meuble

## Exercice 2 — Distinguer température de l'air et température du produit dans un même meuble

### 1. Pourquoi les deux mesures ne sont pas contradictoires

Les deux sondes ne mesurent **ni la même grandeur, ni au même endroit, ni sur le même milieu**.

- La **sonde de régulation** mesure la température de l'**air** dans la zone protégée par le rideau d'air froid (généralement dans le retour d'air ou en partie basse du meuble). Cet air, de faible masse et de faible capacité thermique, est rapidement refroidi par l'évaporateur et maintenu à la consigne.
- La **sonde de contact** mesure la température de **surface** d'un **produit** (viande hachée) situé **au-delà de la ligne de chargement**, c'est-à-dire en dehors de la zone protégée par le rideau d'air. Ce produit échange avec l'air ambiant du magasin ($+20\ °\text{C}$ à $+25\ °\text{C}$) et reçoit du rayonnement thermique (éclairage, clients, surfaces voisines).

Le chapitre le formule ainsi : « l'air fait le yo-yo ; le produit dérive ». Ici, le produit en position exposée dérive lentement vers la température ambiante, tandis que l'air du meuble reste à la consigne. Les deux mesures racontent **deux histoires différentes** d'un même meuble : elles ne sont donc pas contradictoires, elles sont complémentaires. L'écart de $6\ \text{K}$ entre les deux lectures n'est pas une anomalie de capteur, c'est une anomalie de chargement.

### 2. Zones où l'air est représentatif ou non (schéma mental)

**Zones où l'air est représentatif du froid produit :**
- Au cœur du volume utile du meuble, dans le flux du rideau d'air froid.
- Dans le retour d'air vers l'évaporateur (emplacement usuel de la sonde de régulation).
- En partie basse, loin des ouvertures et des parois vitrées.

**Zones où l'air n'est pas représentatif :**
- Juste derrière le rideau d'air, côté ambiant : zone de mélange air froid / air chaud.
- **Au-delà de la ligne de chargement** : air ambiant du magasin, pas d'air froid.
- En partie haute du meuble ouvert : l'air froid, plus dense, a tendance à tomber ; l'air chaud stagne.
- Près des parois vitrées : apports radiatifs et ponts thermiques.
- Près des portes (meuble fermé) : perturbations à chaque ouverture.

### 3. Modifications proposées pour réduire l'écart

**Modification de chargement (prioritaire) :**
- Respecter strictement la **ligne de chargement** : ne pas empiler les barquettes au-delà. C'est la mesure la plus efficace, car elle replace le produit dans la zone protégée par le rideau d'air.
- Réduire la hauteur de pile pour favoriser la circulation d'air froid autour des produits.

**Modification de positionnement des sondes :**
- Placer une sonde de surveillance **dans la position la plus défavorable** du meuble : typiquement en haut de pile, en avant, près de la ligne de chargement.
- Idéalement, utiliser une sonde plongée dans une **masse tampon** reproduisant la thermique du produit (barquette d'eau gélifiée, produit factice), placée en position exposée. On obtient alors une mesure qui reflète ce que vit réellement le produit le plus vulnérable.

Ces deux actions combinées réduisent l'écart : le produit est mieux protégé (chargement correct) et la surveillance reflète fidèlement l'état sanitaire réel (sonde bien placée).

### 4. Discussion réglementaire : quelle sonde regarder ?

Si la réglementation exige que **le produit** soit à moins de $+4\ °\text{C}$, c'est la **température du produit** qu'il faut regarder, ou à défaut celle d'une masse tampon représentative placée dans les mêmes conditions que le produit.

**Pourquoi la sonde de régulation ne suffit pas :**
- Elle mesure l'air, pas le produit. Or l'air a très peu d'inertie : il peut être à $+3\ °\text{C}$ alors que le produit, lui, monte lentement vers $+10\ °\text{C}$ ou plus.
- Elle est placée dans une zone représentative du fonctionnement du groupe froid, mais pas de l'état sanitaire du produit le plus exposé.
- Elle ne voit pas les excursions subies par les produits au-delà de la ligne de chargement, ni ceux exposés au rayonnement, ni ceux dont l'emballage isole mal.

Le chapitre le dit explicitement : « Mesurer l'air seul, c'est regarder le messager. » Pour juger de la conformité sanitaire, il faut mesurer **ce qui compte** : le produit, ou un substitut thermique fidèle. Se fier uniquement à l'afficheur du meuble, c'est confondre le froid affiché et le froid tenu.

### 5. Erreurs fréquentes à éviter

- Croire qu'un afficheur à $+3\ °\text{C}$ garantit que tous les produits du meuble sont à $+3\ °\text{C}$. C'est une confusion dangereuse, particulièrement dans les meubles ouverts en libre-service.
- Penser que « remettre le produit au froid » après une excursion annule l'effet de l'excursion. Le chapitre le rappelle : la récupération thermique est réelle, mais la récupération sanitaire est un mythe.
- Négliger le rayonnement : la température de surface d'un produit exposé aux lumières du magasin ou à une baie vitrée peut être bien supérieure à celle de l'air qui l'entoure.

## Chapitre 21 — Quand froid et chaud se rendent service

### Exercice 2 — Lister trois questions à poser avant de parler de réseau

## Corrigé détaillé – Exercice 2

### Objectif de l'exercice

Le chapitre insiste : *« cette carte [des besoins] est rarement dessinée avant qu'on ne parle de tuyaux. Or c'est elle qui détermine si un couplage est pertinent ou s'il relève de l'affichage. »* Les trois questions demandées doivent donc **précéder** toute discussion technique sur les équipements. On suit les trois pistes proposées par l'énoncé.

---

### Question 1 — Simultanéité réelle des besoins

**Formulation** :
> *« Sur une année complète, pendant combien d'heures les besoins de chaud et de froid existent-ils **en même temps**, avec quelles plages horaires et quelle saisonnalité ? »*

**Pourquoi elle est indispensable** :
Le chapitre pose un principe central : *« un couplage thermique n'a de sens que si le besoin de chaud et le besoin de froid existent au même moment »*. Sans cette donnée, on ne peut pas situer le projet par rapport aux repères donnés ($< 2\,000\,\text{h/an}$ rarement rentable sans subvention, $> 5\,000\,\text{h/an}$ très attractif, zone intermédiaire $2\,000$–$5\,000\,\text{h}$ dépendante des prix et du coût d'investissement). C'est la condition *sine qua non* du couplage direct, avant même de parler d'échangeur ou de stockage.

**Critères d'une bonne réponse** :
- Demander un profil horaire, pas seulement un total annuel.
- Distinguer les jours de semaine, week-ends, périodes de fermeture.
- Ne pas inventer de chiffre : si l'information n'existe pas, la poser comme hypothèse étiquetée.

---

### Question 2 — Compatibilité et variabilité des températures

**Formulation** :
> *« Quelles sont les températures **disponibles** aux points de rejet et les températures **demandées** par chaque usage, avec quelle tolérance et quelle variabilité au cours du temps ? »*

**Pourquoi elle est indispensable** :
Le chapitre rappelle que *« la compatibilité thermique est la première condition du couplage, avant toute considération économique »*, et que la hiérarchie des qualités impose d'affecter chaque flux au besoin le plus exigeant qu'il peut satisfaire. Un réseau classique distribue entre $60$ et $110\,°\text{C}$, un réseau basse température entre $40$ et $50\,°\text{C}$, un data center rejette entre $30$ et $40\,°\text{C}$ : sans connaître précisément ces températures, on ne peut ni dimensionner l'échangeur, ni décider s'il faut une PAC intermédiaire, ni éviter de gaspiller de l'exergie en livrant trop chaud à un besoin tiède.

**Critères d'une bonne réponse** :
- Citer les températures **des deux côtés** (source et puits), pas seulement la demande.
- Mentionner la variabilité (été/hiver, pleine charge/charge partielle).
- Rappeler que la qualité de la chaleur doit correspondre à la qualité du besoin (chapitre 4, second principe).

---

### Question 3 — Acteurs et gouvernance

**Formulation** :
> *« Qui sont les propriétaires, exploitants et abonnés des différents nœuds du réseau, et **quelle structure contractuelle** garantit la pérennité du couplage sur la durée de vie du matériel (de l'ordre de vingt ans pour un échangeur à plaques bien maintenu, selon le chapitre) ? »*

**Pourquoi elle est indispensable** :
Le chapitre le dit clairement dans la section spéculative : *« un réseau couplé implique plusieurs propriétaires, plusieurs contrats, plusieurs responsabilités juridiques. Qui paie la chaleur fatale ? Qui est responsable si la température livrée baisse de $3\,°\text{C}$ pendant une heure ? Ces questions ne sont pas thermodynamiques, mais elles conditionnent la faisabilité. »* Un couplage techniquement parfait peut mourir en deux ans si l'un des acteurs change d'activité, si le prix de la chaleur n'est pas indexé, ou si la responsabilité de la maintenance n'est pas attribuée. La technique ne fait pas le projet.

**Critères d'une bonne réponse** :
- Identifier au minimum : le propriétaire de la source, le propriétaire du puits, l'exploitant du lien, le garant contractuel.
- Poser la question du prix de la chaleur fatale (gratuite, indexée sur le gaz, indexée sur l'électricité ?).
- Anticiper les scénarios de rupture (fermeture d'un site, changement de process, rachat).

---

### Exemple de réponse modèle (cas fictif : data center + réseau de chaleur urbain)

1. **Simultanéité** : un data center rejette de la chaleur $24\,\text{h}/24$ et $365\,\text{j/an}$, soit $8\,760\,\text{h/an}$ potentielles ; côté réseau de chaleur, la demande est maximale en hiver et quasi nulle en été — la simultanéité effective dépend donc du profil de chauffage urbain et doit être chiffrée heure par heure, et non posée comme un fait général.
2. **Températures** : le data center rejette entre $30$ et $40\,°\text{C}$ (valeur du chapitre) ; un réseau de chaleur classique attend $60$ à $110\,°\text{C}$ — il faut donc soit une PAC intermédiaire, soit un réseau basse température ($40$–$50\,°\text{C}$), soit un usage direct type plancher chauffant.
3. **Gouvernance** : le data center et le gestionnaire du réseau sont des entités juridiques distinctes ; un contrat de long terme (15–20 ans) avec clause de température minimale et prix indexé est indispensable, sous peine de voir le couplage abandonné à la première renégociation.

### Erreurs fréquentes

- Poser des questions purement techniques (quel fluide ? quelle puissance ?) avant les trois questions structurantes : c'est mettre la charrue avant les bœufs.
- Avancer des chiffres de simultanéité « typiques » sans les étiqueter comme hypothèses du cas étudié.
- Oublier la dimension juridique : un couplage sans contrat clair est un couplage fragile, même thermodynamiquement optimal.

### Exercice 3 — Classer trois affirmations en établi, en développement et spéculatif

### Démarche attendue

Pour chaque affirmation, il faut :

1. identifier le **type de claim** (technologique, algorithmique, de performance garantie dans le temps) ;
2. le confronter aux éléments factuels donnés dans le chapitre ;
3. attribuer un statut : **établi** (acquis industriel confirmé), **en développement** (démonstrateurs fonctionnels, passage à l'échelle non prouvé), ou **spéculatif** (promesse sans preuve consolidée à l'échelle et à l'horizon annoncés) ;
4. rédiger une justification en deux phrases.

---

### Corrigé détaillé

#### a) « Un échangeur à plaques permet de transférer la chaleur du condenseur d'un groupe froid vers un ballon d'eau chaude sanitaire, avec un rendement de transfert supérieur à 90 %. »

**Classement : Établi.**

**Justification :** Les échangeurs à plaques sont des équipements industriels matures, disponibles chez de nombreux fabricants, dont les efficacités thermiques dépassent couramment $90\,\%$ en régime établi grâce à la grande surface d'échange et aux faibles $\Delta T$ accessibles. Le chapitre lui-même cite l'échangeur à plaques comme solution de couplage direct ayant « une durée de vie de vingt ans et un taux de panne quasi nul », ce qui en fait un acquis technologique et non une promesse.

---

#### b) « Un algorithme de contrôle prédictif peut optimiser en temps réel les flux d'un réseau thermique multi-nœuds de plus de deux cents bâtiments, en garantissant une réduction de 30 % de la consommation primaire sur vingt ans. »

**Classement : Spéculatif.**

**Justification :** Le chapitre range explicitement l'« optimisation par intelligence artificielle de réseaux thermiques hétérogènes » dans le domaine spéculatif : les démonstrateurs existent à petite échelle, mais le passage à l'échelle de plusieurs centaines de nœuds hétérogènes et la robustesse sur vingt ans ne sont pas démontrés. Le terme « garantissant » est particulièrement problématique : aucune publication consolidée ne peut garantir un gain de $30\,\%$ sur deux décennies pour un système aussi complexe, soumis à des évolutions d'usage, de climat et de parc immobilier.

---

#### c) « Le stockage saisonnier par champ de sondes géothermiques permet de conserver de la chaleur estivale pour un usage hivernal, avec un rendement aller-retour typiquement compris entre 50 et 70 %. »

**Classement : Établi.**

**Justification :** Le chapitre cite explicitement les champs de sondes géothermiques, les aquifères et les cuves enterrées comme des technologies existantes, et donne le rendement aller-retour de $50$ à $70\,\%$ comme valeur typique confirmée par l'expérience. De nombreux champs de sondes (notamment en Scandinavie, au Canada, en Suisse et en Allemagne) fonctionnent depuis plus de vingt ans, ce qui inscrit cette affirmation dans le domaine des acquis, malgré des pertes saisonnières significatives.

> **Remarque pédagogique :** on pourrait légitimement discuter si le stockage saisonnier doit être classé « établi » ou « en développement » selon les contextes géologiques ; l'important ici est de reconnaître que la *technologie de principe* et l'ordre de grandeur du rendement sont confirmés, ce qui la distingue nettement de l'affirmation (b).

---

### Tableau récapitulatif

| Affirmation | Statut | Motif principal |
|---|---|---|
| (a) Échangeur à plaques, $\eta > 90\,\%$ | Établi | Technologie mature, citée comme acquis par le chapitre |
| (b) Contrôle prédictif, 200 bâtiments, $-30\,\%$ sur 20 ans | Spéculatif | Échelle et horizon non démontrés, garantie non tenable |
| (c) Stockage saisonnier géothermique, $\eta = 50$–$70\,\%$ | Établi | Technologies existantes, rendement confirmé par le retour d'expérience |

---

### Critères d'une bonne réponse

- Le classement de (a) et (c) en **établi** et de (b) en **spéculatif** est attendu ; une réponse classant (c) en « en développement » peut être acceptée si la justification s'appuie sur la variabilité géologique, à condition de ne pas le classer spéculatif.
- La justification de (b) doit impérativement pointer **deux fragilités** : l'échelle (200 bâtiments) et l'horizon temporel (20 ans) combinés au mot « garantissant ».
- La justification s'appuie sur des éléments du chapitre, pas sur des références extérieures ou des marques.
- Les deux phrases demandées sont respectées : une phrase de classement/contexte, une phrase de justification technique.

### Erreurs fréquentes

- Classer (b) en « en développement » au motif que le contrôle prédictif existe : c'est oublier que l'affirmation porte sur une **garantie de performance à grande échelle et long terme**, ce qui la fait basculer dans le spéculatif.
- Confondre « la technologie existe en laboratoire » et « la performance est garantie à l'échelle industrielle ».
- Justifier par une opinion (« je pense que… ») au lieu de s'appuyer sur les faits du chapitre ou sur des ordres de grandeur thermodynamiques.

## Chapitre 23 — Énergie, puissance et temps : lire les chiffres sans se faire avoir

### Exercice 1 — Convertir sans additionner

## Corrigé détaillé

### 1. Rappel de la définition utilisée

Dans ce chapitre, le COP annuel est défini comme le rapport entre la **chaleur livrée au bâtiment** et l'**électricité appelée par le compresseur** :

$$COP = \frac{Q_{livrée}\ [\text{kWh}_{th}]}{W_{comp}\ [\text{kWh}_{el}]}$$

Les deux grandeurs sont de natures différentes (kWhₜₕ ≠ kWhₑₗ) : on ne les additionne jamais. On passe de l'une à l'autre par division ou multiplication par le COP.

### 2. Cas COP = 3,0

Données : $Q_{livrée} = 12\,000\ \text{kWh}_{th}$, $COP = 3{,}0$.

$$W_{comp} = \frac{Q_{livrée}}{COP} = \frac{12\,000}{3{,}0} = 4\,000\ \text{kWh}_{el}$$

**Résultat :** le compresseur appelle $\boxed{4\,000\ \text{kWh}_{el}}$ sur l'année.

Vérification d'ordre de grandeur : une PAC air/eau sur logement individuel consomme typiquement quelques milliers de kWhₑₗ pour ~10–15 MWhₜₕ ; 4 000 kWhₑₗ est cohérent.

### 3. Cas COP = 4,0

$$W_{comp} = \frac{12\,000}{4{,}0} = 3\,000\ \text{kWh}_{el}$$

**Résultat :** $\boxed{3\,000\ \text{kWh}_{el}}$.

Remarque pédagogique : la chaleur livrée reste **identique** (12 000 kWhₜₕ) dans les deux cas — c'est le service rendu. Ce qui change, c'est le prélèvement électrique. On ne dit donc pas « on économise 1 000 kWh de chaleur », mais « l'électricité appelée passe de 4 000 à 3 000 kWhₑₗ ».

### 4. Ajout des auxiliaires (cas COP compresseur = 3,0)

Les auxiliaires (pompes de circulation, régulation, ventilateur) consomment $W_{aux} = 150\ \text{kWh}_{el}$ par an. L'électricité **totale** de l'installation est :

$$W_{tot} = W_{comp} + W_{aux} = 4\,000 + 150 = 4\,150\ \text{kWh}_{el}$$

Le COP de l'installation complète (COP système) se calcule avec l'électricité totale au dénominateur :

$$COP_{système} = \frac{Q_{livrée}}{W_{tot}} = \frac{12\,000}{4\,150} \approx 2{,}89$$

**Résultat :** $\boxed{COP_{système} \approx 2{,}89}$.

### 5. Piège à éviter

Il ne faut **jamais** écrire « consommation totale = 12 000 + 4 000 = 16 000 kWh ». Cette somme additionnerait des kWhₜₕ et des kWhₑₗ, deux positions différentes de l'énergie (chapitre 4). On sépare toujours les colonnes :

| Grandeur | Valeur |
|---|---|
| Chaleur livrée | $12\,000\ \text{kWh}_{th}$ |
| Électricité compresseur | $4\,000\ \text{kWh}_{el}$ |
| Électricité auxiliaires | $150\ \text{kWh}_{el}$ |
| Électricité totale | $4\,150\ \text{kWh}_{el}$ |

Le service rendu (12 000 kWhₜₕ) est identique ; seul le prélèvement sur le réseau change.

### Exercice 2 — Lire un facteur de charge

## Corrigé détaillé

### 1. Données et définition

- Puissance thermique nominale : $P_{th,nom} = 8\ \text{kW}$.
- Heures équivalentes pleine charge : $h_{eq} = 2\,000\ \text{h}$.
- Durée d'une année : $8\,760\ \text{h}$.
- $COP_{annuel} = 3{,}0$.

Le facteur de charge est défini dans le chapitre par :

$$FC = \frac{E_{annuelle}}{P_{nom} \times 8\,760} = \frac{h_{eq}}{8\,760}$$

### 2. Énergie thermique annuelle

Par définition des heures équivalentes pleine charge :

$$E_{th} = P_{th,nom} \times h_{eq} = 8 \times 2\,000 = 16\,000\ \text{kWh}_{th}$$

**Résultat :** $\boxed{E_{th} = 16\,000\ \text{kWh}_{th}}$.

### 3. Facteur de charge

$$FC = \frac{2\,000}{8\,760} \approx 0{,}2283 \approx 23\ \%$$

**Résultat :** $\boxed{FC \approx 0{,}23\ \text{soit}\ 23\ \%}$.

Interprétation : la machine est disponible 100 % du temps mais n'est utilisée, en moyenne énergétique, qu'environ un quart du temps. Ce n'est pas un « score » de mauvais usage : c'est le prix du dimensionnement pour la nuit la plus froide.

### 4. Électricité consommée (COP annuel = 3,0)

$$W_{el} = \frac{E_{th}}{COP} = \frac{16\,000}{3{,}0} \approx 5\,333\ \text{kWh}_{el}$$

**Résultat :** $\boxed{W_{el} \approx 5\,333\ \text{kWh}_{el}}$.

### 5. Puissance électrique moyenne sur l'année

La puissance moyenne est l'énergie divisée par la durée totale de l'année (8 760 h), et non par les heures de marche :

$$\overline{P_{el}} = \frac{W_{el}}{8\,760} = \frac{5\,333}{8\,760} \approx 0{,}609\ \text{kW} \approx 610\ \text{W}$$

**Résultat :** $\boxed{\overline{P_{el}} \approx 0{,}61\ \text{kW}}$.

Vérification par une autre voie : puissance électrique nominale $P_{el,nom} = P_{th,nom}/COP = 8/3 \approx 2{,}67\ \text{kW}$. Puissance moyenne $= 2{,}67 \times FC = 2{,}67 \times 0{,}228 \approx 0{,}61\ \text{kW}$. Cohérent.

### 6. Pourquoi « 2 000 heures de fonctionnement » est ambigu

L'expression seule ne précise pas s'il s'agit :

- d'**heures de marche** du compresseur (le temps pendant lequel il tourne, éventuellement à charge partielle), ou
- d'**heures équivalentes pleine charge** (une énergie rapportée à la puissance nominale).

Deux scénarios peuvent produire exactement la même énergie annuelle de 16 000 kWhₜₕ et le même facteur de charge de 23 % :

| Scénario | Heures de marche | Charge moyenne | Heures éq. pleine charge |
|---|---:|---:|---:|
| A | 2 000 h | 100 % | 2 000 h |
| B | 4 000 h | 50 % | 2 000 h |
| C | 8 000 h | 25 % | 2 000 h |

Le facteur de charge est un **descripteur énergétique**, pas un compteur de cycles. Il ne dit rien du nombre de démarrages, de la modulation, ni de l'usure. C'est pourquoi, devant toute mention d'heures, la question systématique est : **« heures de marche ou heures équivalentes ? »**, et à quelle puissance moyenne pendant ces heures.

### Exercice 3 — Réécrire une annonce

## Corrigé détaillé — exercice de rédaction

### 1. Diagnostic de l'annonce initiale

Le texte à réécrire : *« Notre pompe à chaleur vous fait économiser jusqu'à 70 % sur votre facture, avec un COP de 5 toute l'année et un retour sur investissement garanti en 4 ans. »*

Problèmes identifiés, conformément aux règles du chapitre :

| Formulation | Problème |
|---|---|
| « jusqu'à 70 % » | Scénario unique le plus favorable, sans fourchette ni référence |
| « sur votre facture » | Base floue : finale ? primaire ? prix ? TVA ? |
| « COP de 5 toute l'année » | Confusion entre COP nominal (conditions d'essai) et COP saisonnier réel |
| « retour garanti en 4 ans » | Promesse contractuelle impossible — les prix et l'usage varient |
| Absence de périmètre | Pas de surface, pas de consigne, pas d'occupation, pas de météo |

### 2. Réponse modèle (exemple de réécriture vérifiable)

> *« Pour un logement de référence de 120 m², consigne 19 °C, occupation inchangée, climat de la zone H1-a et prix de l'énergie fixés à la date de l'étude, la simulation estime un besoin de chauffage d'environ 12 000 kWhₜₕ par an. Dans la situation existante (chaudière gaz, rendement saisonnier 0,95 sur PCI), la consommation finale est d'environ 12 630 kWh de gaz. Avec la pompe à chaleur proposée, l'électricité appelée par le compresseur est estimée à 4 000 kWhₑₗ, à laquelle s'ajoutent environ 150 kWhₑₗ d'auxiliaires, soit 4 150 kWhₑₗ au total. La réduction d'énergie finale achetée pour le chauffage est d'environ 67 % sur ce scénario de référence ; la plage des scénarios explorés (consigne, occupation, météo) donne une fourchette de 45 à 70 %.*
>
> *Le COP nominal de 5,0 est celui mesuré en conditions d'essai déclarées (par ex. A7/W35). Le COP saisonnier estimé sur le profil de ce logement est de l'ordre de 3,0, auxiliaires compris.*
>
> *Le temps de retour calculé, aux hypothèses de prix, de maintenance et de durée de vie énoncées en annexe, est d'environ 9 ans. Ce chiffre est une estimation, non une garantie : il dépend de l'évolution des tarifs, des usages réels et du bon réglage de l'installation. Il doit être confronté aux factures après une première année d'exploitation. La comparaison en énergie primaire figure en annexe avec le facteur conventionnel retenu (2,3 pour l'électricité, 1,05 pour le gaz). »*

### 3. Critères d'une bonne réponse

Une réponse complète doit impérativement contenir les éléments suivants, dans l'ordre ou non :

1. **Base d'économie** : préciser s'il s'agit d'énergie finale, d'énergie primaire, de facture ou d'émissions. Ici, énergie finale achetée pour le chauffage.
2. **Référence explicite** : quel système est remplacé (chaudière gaz, rendement donné, sur PCI ou PCS), quel logement, quelle consigne, quelle météo.
3. **Conditions du COP** : distinguer COP nominal (conditions d'essai normalisées, par ex. A7/W35) et COP saisonnier estimé sur le profil réel. Inclure ou exclure les auxiliaires, et le dire.
4. **Fourchette plutôt que borne unique** : remplacer « jusqu'à 70 % » par une plage de scénarios (ex. 45–70 %).
5. **Nature du temps de retour** : présenté comme un calcul sous hypothèses (prix, durée de vie, maintenance), jamais comme une garantie. Mentionner la nécessité d'une confrontation aux factures réelles.
6. **Réserves d'usage** : occupation, consigne, météo, réglage de la courbe de chauffe, effet rebond.
7. **Séparation des colonnes** : kWhₜₕ livrés, kWhₑₗ appelés, kWhₚc en annexe si besoin.
8. **Vocabulaire prudent** : *estimé*, *calculé*, *dans l'hypothèse*, *sous réserve*, *ordre de grandeur*, *sur la base finale*.

### 4. Ce qui est sanctionné

- Conserver « garanti », « jusqu'à » sans fourchette, ou « COP 5 toute l'année ».
- Mélanger énergie finale et énergie primaire dans la même phrase sans étiquette.
- Donner un pourcentage d'économie sans préciser par rapport à quoi (système de référence, rendement, périmètre).
- Oublier les auxiliaires dans le COP annoncé.
- Présenter un chiffre unique sans hypothèses en regard.

Le geste attendu est exactement celui du chapitre : **garder le chiffre, rendre la phrase honnête**. Le lecteur doit pouvoir vérifier chaque terme, et surtout comprendre qu'un résultat de simulation est un scénario plausible, pas une promesse.

