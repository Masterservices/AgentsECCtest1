# Corrigés détaillés des exercices

Chaque corrigé a été rédigé puis relu par un second correcteur ; les calculs numériques ont été recalculés. Pour les exercices expérimentaux, le corrigé décrit la démarche et les résultats attendus, sans inventer de mesures.

## Chapitre 2 — Le zoom mécanique : anatomy d'un objectif à focale variable

### Exercice 2 — Mesurer la variation d'exposition d'un zoom à ouverture variable

## Corrigé détaillé

### 1. Démarche attendue et protocole
L'exercice vise à matérialiser la formule du nombre d'ouverture : $N = \frac{f}{D}$. 
- **Exposition manuelle stricte** : Vitesse, ISO et éclairage verrouillés pour que toute variation de l'histogramme ne soit due qu'à l'objectif.
- **Cadrage constant de la mire** : La surface neutre doit occuper *tout* le champ. Si on zoome sur un sujet plus petit que le cadre, on mesure un changement de lumière environnementale, et non la transmission de l'objectif.

### 2. Calculs et valeurs théoriques
Prenons l'exemple d'un zoom 18–55 mm f/3,5–5,6 :
- À 18 mm (grand angle) : $D = \frac{18}{3,5} \approx 5,1$ mm.
- À 55 mm (télé) : $D = \frac{55}{5,6} \approx 9,8$ mm.
La pupille d'entrée a presque doublé ($\frac{9,8}{5,1} \approx 1,9$), mais la focale a triplé ($\frac{55}{18} \approx 3,06$). Le rapport $N$ a donc augmenté.

Calculons la perte de lumière en stops :
$$ \text{Perte} = 2 \times \log_2\left(\frac{5,6}{3,5}\right) = 2 \times \log_2(1,6) \approx 1,36 \text{ stop} $$
**Note sur les arrondis** : La valeur exacte est d'environ 1,36 stop. Le chapitre l'arrondit à $\approx 1,4$ stop (par excès, pour prévoir une marge de sécurité), tandis que l'énoncé de l'exercice l'arrondit à 1,3 stop (par défaut). L'ordre de grandeur retenu est bien « un peu plus d'un stop ».

Pour un zoom à ouverture constante (ex. 24–70 mm f/2,8), le chapitre indique que la pupille doit passer d'environ 8,6 mm ($\frac{24}{2,8}$) à 25 mm ($\frac{70}{2,8}$), ce qui explique son encombrement et son prix.

### 3. Ce qu'on doit observer
- **En photo/manuel** : Le pic de l'histogramme se décale vers la gauche (sous-exposition) au fur et à mesure du zoom.
- **En vidéo/auto-exposition** : Le gain (ISO) monte automatiquement pour compenser, créant un « pumping » du bruit numérique.

### 4. Application au zoom compensé et erreurs fréquentes
Le chapitre est formel concernant la préparation d'un zoom compensé (dolly zoom) : pour éviter qu'une dérive d'exposition non voulue ne se lise comme une erreur de lumière, il recommande de privilégier **« une focale constante et une exposition verrouillée manuellement »**.
- **Erreur fréquente** : Penser qu'un zoom à ouverture variable est inutilisable en vidéo. Il est utilisable, à condition de verrouiller l'exposition manuellement et d'accepter une légère dérive ou de la corriger au montage.
- **Erreur de mesure** : Ne pas remplir le cadre avec la mire neutre, ce qui fausse complètement la lecture du posemètre.

## Chapitre 3 — Le recadrage numérique : ce que le zoom n'est pas

### Exercice 1 — Comparer un zoom optique 50 → 100 mm et un crop 2× d'une image 50 mm

## Corrigé de l'exercice 1

### Démarche attendue et protocole
1. **Installation** : Fixer la caméra sur un trépied lourd pour garantir une immobilité stricte. C'est la condition sine qua non pour que les distances objet $s$ et $s_b$ restent rigoureusement constantes.
2. **Mesures** : Placer le sujet à $s = 3\text{ m}$ et le mur de briques à $s_b = 15\text{ m}$.
3. **Captures** : Tourner le plan A à $f = 50\text{ mm}$, puis le plan B à $f = 100\text{ mm}$.
4. **Post-production** : Appliquer un recadrage (crop) de facteur $2\times$ sur le plan A pour obtenir le plan C, en s'alignant parfaitement sur le cadrage du plan B.

### Valeurs théoriques et justifications
- **Taille relative des plans** : D'après l'approximation des lentilles minces, le grandissement est $m = \frac{f}{s - f}$. Le rapport des grandissements entre le sujet et le mur vaut :
$$ \frac{m_{\text{sujet}}}{m_{\text{mur}}} = \frac{s_b - f}{s - f} \approx \frac{s_b}{s} $$
dès que $s, s_b \gg f$. Ici, le rapport vaut $\frac{15}{3} = 5$. Ce rapport est **indépendant de la focale $f$**. Par conséquent, la taille relative d'une brique par rapport au sujet doit être strictement identique entre le plan B (100 mm optique) et le plan C (50 mm cropé).
- **Résolution et surface utile** : Le plan B utilise $100\,\%$ de la surface du capteur. Le plan C, issu d'un crop linéaire de facteur $2\times$, n'utilise que $\left(\frac{1}{2}\right)^2 = \frac{1}{4}$ de la surface, soit $25\,\%$ des pixels utiles.
- **Bokeh et pupille d'entrée** : Le diamètre de la pupille d'entrée est $D = \frac{f}{N}$ (où $N$ est le nombre d'ouverture). À $f/2,8$, $D_{50} \approx 17,8\text{ mm}$ et $D_{100} \approx 35,7\text{ mm}$. Le plan B aura un bokeh aux cercles de confusion plus grands et un micro-contraste différent, tandis que le plan C ne fait qu'agrandir les aberrations sphériques du 50 mm.

### Ce qu'on doit observer
- Le piqué sur l'œil du sujet sera supérieur en B.
- Le grain dans les ombres sera plus grossier et le bruit amplifié en C.
- Les liserés d'aberration chromatique sur le col seront magnifiés en C.

### Erreurs fréquentes
- Ne pas verrouiller l'exposition ou la balance des blancs, ce qui fausse la comparaison du bruit.
- Mal aligner le crop : si le sujet fait $101\,\%$ de sa taille en B, la comparaison de l'arrière-plan est biaisée.
- Oublier la variante (ordre des opérations) : réduire puis recadrer génère un rééchantillonnage destructif avant le crop, tandis que recadrer dans le master puis réduire préserve l'antialiasing des diagonales du mur.

## Chapitre 4 — Perception humaine du mouvement optique

### Exercice 1 — Le couloir ambigu

## Démarche attendue

L'objectif est de rendre *observable* la différence perceptive entre un zoom (flux radial pur) et un travelling (flux de translation avec parallaxe), à cadrage final strictement identique. Le protocole se décompose en quatre étapes :

1. **Choix du lieu** : un couloir avec sol carrelé (gradient de texture lisible), un obstacle à mi-distance (radiateur, pilier) et une porte au fond. Ces trois plans — proche, moyen, lointain — sont indispensables pour fournir au cerveau des *témoins d'occlusion*.
2. **Tournage du plan A (zoom)** : caméra sur trépied fixe, focale de départ courte, zoom lent et régulier sur $6$ à $8\,\text{s}$ jusqu'au cadrage final voulu. La distance de prise de vue $d$ reste constante.
3. **Tournage du plan B (travelling)** : on recule la caméra d'une distance $\Delta d$ connue (par exemple $3\,\text{m}$) et on choisit une focale de départ plus courte de sorte que, en avançant de $\Delta d$ à vitesse constante sur la même durée, le cadrage d'arrivée coïncide exactement avec celui du plan A. Le sujet principal doit occuper la même portion du cadre à $t_{\text{fin}}$.
4. **Projection en aveugle** : les deux plans sont montrés séparément à $5$ ou $6$ sujets naïfs, dans un ordre contrebalancé. On pose deux questions fermées puis on laisse décrire librement.

## Ce que l'on doit observer et pourquoi

- **Question « Combien de mètres la caméra a-t-elle parcourus ? »** : les estimations pour le travelling se regroupent autour de la valeur réelle $\Delta d$ (par exemple $2{,}5$ à $3{,}5\,\text{m}$). Pour le zoom, les réponses se concentrent près de $0\,\text{m}$, parfois avec des formules du type « elle n'a pas bougé, c'est l'image qui a grossi ».
- **Question « Avancer ou voir grossir ? »** : le travelling est massivement décrit comme un déplacement *dans* le lieu ; le zoom comme un resserrement *sur* le lieu.
- **Analyse image par image** :
  - Travelling : les joints de carreaux au sol glissent les uns par rapport aux autres (parallaxe de mouvement) ; le radiateur finit par *masquer* une portion de la porte (événement d'occlusion irréversible) ; le gradient de texture change de *pente* d'un bord à l'autre du cadre.
  - Zoom : aucun bord nouveau n'apparaît jamais. Le radiateur et la porte grandissent dans le même rapport $k(t)$ ; la pile de calques reste identique, seules les tailles varient. C'est la signature du flux radial pur décrite au § *Indicateurs de profondeur*.

## Valeurs théoriques calculables

Si l'on note $d_1$ la distance au premier plan (radiateur) et $d_2$ la distance au fond (porte) au départ du travelling, le rapport des tailles apparentes vaut $d_2/d_1$. À l'arrivée, après avance de $\Delta d$, il devient $(d_2-\Delta d)/(d_1-\Delta d)$, qui est *plus grand* : le proche grossit plus vite que le lointain. Pour le zoom, ce rapport reste $d_2/d_1$ pendant toute la durée, puisque $d_1$ et $d_2$ ne changent pas. C'est cette différence de *variation du rapport* qui permet au cerveau de trancher.

## Erreurs fréquentes

- **Cadrages finaux non superposables** : même un décalage de $2\,\%$ suffit à ce que les sujets attribuent la différence au cadrage et non au mouvement. Vérifier par transparence au montage.
- **Vitesse non constante** : un travelling avec accélérations trahit le mouvement corporel ; un zoom avec à-coups introduit des micro-tremblements qui deviennent eux-mêmes des indices de « caméra qui bouge ». Utiliser un chariot motorisé ou une tête fluide de qualité.
- **Biais d'attente** : ne jamais dire aux sujets qu'il y a un zoom et un travelling avant la projection, sinon ils cherchent à « deviner » au lieu de rapporter leur percept.
- **Absence d'obstacle à mi-distance** : sans radiateur ni pilier, l'occlusion ne peut pas se produire, et l'exercice perd une grande partie de sa force démonstrative.

### Exercice 2 — Seuil de détection sur fond uniforme

## Démarche attendue

Il s'agit de tracer une **courbe psychométrique** reliant le taux d'agrandissement $r$ (en $\%/\text{s}$) au taux de détection correcte. Le protocole se déroule en deux séries :

1. **Série 1 — fond gris uni** : mur, carton ou toile sans aucune texture. Une petite croix noire très contrastée au centre sert d'unique repère. Pour chaque plan de $4\,\text{s}$, le taux d'agrandissement $r \in \{0{,}5\,\% ; 1\,\% ; 2\,\% ; 5\,\% ; 10\,\%\}$ par seconde est appliqué, plus un plan témoin à $r=0$. L'ordre de présentation est randomisé pour chaque sujet.
2. **Réponse forcée** : après chaque plan, le sujet choisit entre « la croix a grandi » ou « la croix est restée identique ». On note $1$ pour une réponse correcte, $0$ sinon.
3. **Série 2 — fond texturé** : même protocole sur un mur de briques, un tissu ou une page de journal.
4. **Tracé** : pour chaque valeur de $r$, on calcule le taux de réussite $P(r) = \frac{\text{réponses correctes}}{\text{nombre de sujets}}$ et on porte $P$ en ordonnée, $r$ en abscisse (échelle logarithmique recommandée).

## Ce que l'on doit observer et pourquoi

- Sur **fond uni**, la courbe $P(r)$ reste proche de $0{,}5$ (hasard de la réponse forcée) pour $r \leq 1\,\%/\text{s}$, puis monte progressivement. Le seuil de détection consciente (par exemple $P = 0{,}75$) se situe généralement entre $2$ et $5\,\%/\text{s}$. Explication : sans texture, le cerveau ne dispose d'aucun *témoin* pour comparer la taille de la croix à son environnement — la rétine ne mesure qu'une vitesse angulaire, et un disque isolé qui grandit peut être interprété comme un objet qui se rapproche sans que sa taille change.
- Sur **fond texturé**, la même courbe est décalée vers la gauche : le seuil baisse, souvent autour de $1$ à $2\,\%/\text{s}$. Les motifs (briques, lignes de texte) offrent des rapports de taille stables avec la croix, ce qui permet au cerveau de détecter la variation relative — conformément à la logique de la **loi de Weber-Fechner** évoquée au chapitre : nous sommes plus sensibles à une variation *relative* qu'à une variation absolue.
- Le plan témoin à $r=0$ doit donner un taux de fausses alarmes proche de $0{,}5$ en réponse forcée, ce qui valide que les sujets ne trichent pas en répondant toujours « a grandi ».

## Valeurs théoriques calculables

Pour un zoom de taux $r$ appliqué pendant $\Delta t = 4\,\text{s}$, le facteur d'agrandissement final est
$$
k = (1 + r)^{\Delta t}.
$$
Par exemple, à $r = 2\,\%/\text{s}$ pendant $4\,\text{s}$, $k \approx 1{,}082$, soit une augmentation de $8{,}2\,\%$ de la taille de la croix — bien au-dessus du seuil différentiel usuel de $2$ à $3\,\%$ pour une taille isolée. À $r = 0{,}5\,\%/\text{s}$, $k \approx 1{,}020$, soit $2\,\%$ seulement, ce qui frôle le seuil différentiel et explique les taux de réussite faibles.

## Biais à surveiller

- **Effet d'apprentissage** : après quelques essais, les sujets comprennent qu'il y a un plan témoin et deviennent plus prudents, ou au contraire devinent la structure. *Contremesure* : randomiser l'ordre pour chaque sujet et insérer quelques leurres supplémentaires.
- **Fatigue visuelle** : la tâche de fixation prolongée assèche la cornée et fait baisser la performance au fil des essais. *Contremesure* : pauses de $30$ à $60\,\text{s}$ toutes les $6$ à $8$ présentations, clignements encouragés entre les plans.
- **Biais de réponse** : certains sujets ont tendance à répondre « a grandi » par défaut. Le taux de fausses alarmes sur le plan témoin permet de le repérer et, si besoin, d'exclure le sujet de l'analyse.
- **Éclairage non constant** : une variation de luminance entre les plans peut être interprétée comme un indice de mouvement. Utiliser un éclairage stabilisé (lumière du jour indirecte ou LED à courant constant).

### Exercice 3 — Confort d'un zoom compensé trop rapide

## Démarche attendue

L'exercice vise à établir un **indicateur subjectif de confort** en fonction de la durée $T$ d'un zoom compensé (dolly-zoom). Trois versions du même plan sont tournées :

| Version | Durée $T$ | Vitesse moyenne de variation |
|---|---|---|
| A | $2\,\text{s}$ | rapide |
| B | $5\,\text{s}$ | intermédiaire |
| C | $9\,\text{s}$ | lente |

Dans les trois cas, la caméra recule d'une distance $\Delta d$ pendant que la focale augmente de $f_1$ à $f_2$, de sorte que la taille angulaire du sujet reste constante. Le protocole est :

1. **Préparation éthique** : prévenir les cinq sujets qu'ils peuvent interrompre la projection à tout moment, sans justification à donner. Respecter cette règle sans discussion — c'est une condition de validité de l'exercice autant qu'une précaution.
2. **Ordre contrebalancé** : chaque sujet voit les trois versions dans un ordre différent (par exemple A-B-C, B-C-A, C-A-B, …) pour neutraliser l'effet de présentation.
3. **Mesure** : après chaque plan, le sujet remplit une échelle d'inconfort de $0$ à $10$ et répond à trois questions descriptives : « le visage a-t-il changé de taille ? », « l'arrière-plan a-t-il grandi ou rétréci ? », « avez-vous eu l'impression de reculer ? ». On note aussi les remarques spontanées.
4. **Comparaison** : on calcule la note moyenne $\bar{N}(T)$ pour chaque durée et on observe la dispersion.

## Ce que l'on doit observer et pourquoi

- **Version A ($T = 2\,\text{s}$)** : notes d'inconfort élevées (souvent $\geq 6/10$), remarques du type « pression derrière les yeux », « le mur pousse », « besoin de cligner », parfois étourdissement. Le conflit sensoriel décrit par le modèle de Reason est maximal : l'expansion radiale brutale de l'arrière-plan contredit la stabilité fovéale du sujet, et le système vestibulaire — qui ne détecte aucune accélération linéaire chez le spectateur immobile — ne peut arbitrer. Les canaux semi-circulaires et les otolithes envoient « je suis immobile » pendant que la périphérie rétinienne crie « expansion rapide ».
- **Version B ($T = 5\,\text{s}$)** : inconfort modéré ($2$ à $5/10$). Le sujet sert d'*ancre* fovéale, la périphérie a le temps d'intégrer l'expansion comme un événement intentionnel plutôt que comme une agression. Les descriptions deviennent plus narratives (« on s'éloigne mais il reste là »).
- **Version C ($T = 9\,\text{s}$)** : inconfort faible ($0$ à $3/10$), parfois remplacé par une impression d'*humeur diffuse* ou de respiration, conformément aux repères du § *Seuils de perception*. Le plan risque même, si le taux d'agrandissement est faible, de passer sous le seuil conscient.
- **Réponses descriptives** : « le visage n'a pas changé » est la réponse attendue (puisque le cadrage sujet est compensé) ; « l'arrière-plan a grandi » ou « s'est éloigné » selon le sens du mouvement ; « impression de reculer » souvent rapportée dans les versions B et C, rarement dans A où le vertige domine.

## Valeurs théoriques calculables

Pour un zoom compensé conservant la taille angulaire du sujet, la relation entre focale et distance de prise de vue est, en première approximation (sujet à distance $d \gg f$) :
$$
\frac{f(t)}{d(t)} = \text{constante} = \frac{f_1}{d_1}.
$$
La vitesse angulaire d'un point de l'arrière-plan situé à $D \gg d$ vaut approximativement
$$
\omega_{\text{fond}}(t) \approx \frac{\dot{f}(t)}{f(t)} \cdot \theta_{\text{fond}},
$$
où $\theta_{\text{fond}}$ est son angle par rapport à l'axe optique. Plus le point est excentré, plus $\omega$ est grand — ce qui explique pourquoi l'inconfort vient surtout des bords du cadre et non du centre.

## Recommandations de montage tirées de l'exercice

- Si la version A est mal tolérée par plusieurs sujets, **allonger la durée** plutôt que d'ajouter un effet correctif en post-production.
- **Adoucir les extrémités** de la courbe de zoom (accélération et décélération progressives) : les à-coups produisent des accélérations imprévisibles qui aggravent le conflit sensoriel.
- Ménager une **ancre fovéale** nette et stable (un regard, une main) pour que l'œil ait un point de retour.
- Éviter de répéter le même plan compensé sans temps de récupération visuelle : la fatigue s'accumule.

## Erreurs fréquentes

- **Ne pas randomiser l'ordre** : un sujet qui voit A puis B puis C rapporte une impression contaminée par le contraste avec le plan précédent.
- **Ignorer les demandes d'interruption** : outre l'aspect éthique, un sujet qui a eu un malaise et qu'on force à continuer fausse toute la suite de ses réponses.
- **Confondre inconfort et efficacité dramatique** : un plan peut être inconfortable *et* réussi artistiquement. L'exercice ne dit pas « il faut éviter A », il dit « il faut savoir qu'on le choisit en connaissance de cause ».
- **Chercher un « truc » de post-production** (flou, stabilisation, recadrage) pour sauver une version rapide mal tolérée : le conflit est perceptif, il se règle à la source — durée, courbe, ancrage.

## Chapitre 5 — Courbes de mouvement : la focale qui glisse

### Exercice 1 — Tracer la courbe pour un zoom 35 → 85 mm en 4 secondes

**Rappel de l'énoncé.** On considère un zoom avant de $f_0 = 35\ \text{mm}$ à $f_1 = 85\ \text{mm}$, de durée $T = 4\ \text{s}$, suivant la courbe cubique smoothstep $S(\tau) = 3\tau^2 - 2\tau^3$. On demande les focales et les vitesses aux instants $t \in \{0\ ;\ 0{,}5\ ;\ 1\ ;\ 2\ ;\ 3\ ;\ 3{,}5\ ;\ 4\}\ \text{s}$, ainsi que la vitesse au milieu du plan.

---

### Étape 1 — Identifier les paramètres

- Focale initiale : $f_0 = 35\ \text{mm}$
- Focale finale : $f_1 = 85\ \text{mm}$
- Amplitude : $\Delta f = f_1 - f_0 = 50\ \text{mm}$
- Durée totale : $T = 4\ \text{s}$

### Étape 2 — Écrire les expressions de $\tau$, $f(t)$ et $v(t)$

Le temps normalisé vaut :
$$\tau = \frac{t - t_0}{T} = \frac{t}{4}$$
puisque l'on prend $t_0 = 0$.

La focale suit :
$$f(t) = f_0 + (f_1 - f_0)\,S(\tau) = 35 + 50\,(3\tau^2 - 2\tau^3)$$

La vitesse instantanée s'obtient en dérivant par rapport à $t$. D'après le chapitre :
$$f'(t) = \frac{6(f_1 - f_0)}{T}\,\tau(1-\tau) = \frac{6 \times 50}{4}\,\tau(1-\tau) = 75\,\tau(1-\tau)\quad(\text{mm/s})$$

> **À retenir.** Le facteur $75\ \text{mm/s}$ est la vitesse maximale *non atteinte* : il est multiplié par $\tau(1-\tau)$, qui vaut au plus $0{,}25$ (à $\tau = 0{,}5$).

### Étape 3 — Calculer ligne par ligne

On applique systématiquement les trois formules : $\tau = t/4$, $S(\tau) = 3\tau^2 - 2\tau^3$, $f = 35 + 50\,S$, $v = 75\,\tau(1-\tau)$.

- **$t = 0{,}0\ \text{s}$** : $\tau = 0$, $S(0) = 0$, $f = 35{,}0\ \text{mm}$, $v = 0\ \text{mm/s}$.
- **$t = 0{,}5\ \text{s}$** : $\tau = 0{,}125$, $S = 3\times 0{,}015625 - 2\times 0{,}001953 = 0{,}04297$, $f = 35 + 50\times 0{,}04297 \approx 37{,}1\ \text{mm}$, $v = 75\times 0{,}125\times 0{,}875 \approx 8{,}2\ \text{mm/s}$.
- **$t = 1{,}0\ \text{s}$** : $\tau = 0{,}25$, $S = 0{,}15625$, $f \approx 42{,}8\ \text{mm}$, $v \approx 14{,}1\ \text{mm/s}$.
- **$t = 2{,}0\ \text{s}$** : $\tau = 0{,}5$, $S = 0{,}5$, $f = 60{,}0\ \text{mm}$, $v = 75\times 0{,}25 = 18{,}75\ \text{mm/s}$.
- **$t = 3{,}0\ \text{s}$** : $\tau = 0{,}75$, $S = 0{,}84375$, $f \approx 77{,}2\ \text{mm}$, $v \approx 14{,}1\ \text{mm/s}$.
- **$t = 3{,}5\ \text{s}$** : $\tau = 0{,}875$, $S \approx 0{,}957$, $f \approx 82{,}9\ \text{mm}$, $v \approx 8{,}2\ \text{mm/s}$.
- **$t = 4{,}0\ \text{s}$** : $\tau = 1$, $S = 1$, $f = 85{,}0\ \text{mm}$, $v = 0\ \text{mm/s}$.

### Tableau récapitulatif

| $t$ (s) | $\tau$ | $S(\tau)$ | $f(t)$ (mm) | $v(t)$ (mm/s) |
|---:|---:|---:|---:|---:|
| 0,0 | 0,000 | 0,000 | 35,0 | 0,0 |
| 0,5 | 0,125 | 0,043 | 37,1 | 8,2 |
| 1,0 | 0,250 | 0,156 | 42,8 | 14,1 |
| 2,0 | 0,500 | 0,500 | 60,0 | 18,75 |
| 3,0 | 0,750 | 0,844 | 77,2 | 14,1 |
| 3,5 | 0,875 | 0,957 | 82,9 | 8,2 |
| 4,0 | 1,000 | 1,000 | 85,0 | 0,0 |

### Étape 4 — Vitesse au milieu du plan

Le milieu du plan correspond à $t = T/2 = 2\ \text{s}$, donc $\tau = 0{,}5$. On vient de calculer :
$$v_{\max} = 75 \times 0{,}5 \times 0{,}5 = 18{,}75\ \text{mm/s}$$

On retrouve la formule du chapitre :
$$v_{\max} = \frac{3(f_1 - f_0)}{2T} = \frac{3 \times 50}{2 \times 4} = \frac{150}{8} = 18{,}75\ \text{mm/s}$$

C'est bien $1{,}5$ fois la vitesse moyenne $\Delta f / T = 50/4 = 12{,}5\ \text{mm/s}$.

### Étape 5 — Lecture graphique et point d'inflexion

La courbe $f(t)$ a la forme d'un **S symétrique** :

- De $t = 0$ à $t = 2\ \text{s}$, la courbe est **convexe** (la vitesse augmente, la focale « prend son élan »).
- De $t = 2\ \text{s}$ à $t = 4\ \text{s}$, la courbe est **concave** (la vitesse diminue, la focale « se pose »).

Le **point d'inflexion** est exactement à $t = 2\ \text{s}$, c'est-à-dire $\tau = 0{,}5$, conformément à $f''(t) = 0 \Leftrightarrow \tau = 0{,}5$. En ce point, la concavité change de signe : c'est le sommet de la vitesse et le cœur de la « respiration » du zoom.

### Résultat final

- Focales : $35{,}0\ ;\ 37{,}1\ ;\ 42{,}8\ ;\ 60{,}0\ ;\ 77{,}2\ ;\ 82{,}9\ ;\ 85{,}0\ \text{mm}$.
- Vitesse au milieu ($t = 2\ \text{s}$) : $\boxed{18{,}75\ \text{mm/s}}$.
- Point d'inflexion : $t = 2\ \text{s}$, $f = 60\ \text{mm}$.

> **Erreur fréquente.** Confondre $v_{\max}$ et la vitesse moyenne. La vitesse moyenne sur les 4 secondes vaut $12{,}5\ \text{mm/s}$, mais la vitesse de pointe, celle que l'œil perçoit vraiment au centre du mouvement, est $18{,}75\ \text{mm/s}$.

### Exercice 2 — Comparer cinq courbes d'easing sur un même mouvement

**Rappel de l'énoncé.** On applique cinq courbes d'interpolation différentes à un même zoom $35 \to 85\ \text{mm}$ en $T = 4\ \text{s}$. On demande les focales à $t = 1\ \text{s}$ ($\tau = 0{,}25$), $t = 2\ \text{s}$ ($\tau = 0{,}5$) et $t = 3\ \text{s}$ ($\tau = 0{,}75$), puis un classement du plus mécanique au plus organique.

---

### Étape 1 — Rappeler les cinq formules normalisées

Toutes les courbes transforment un $\tau \in [0 ; 1]$ en une valeur $S(\tau) \in [0 ; 1]$. On obtient la focale par $f = 35 + 50\,S(\tau)$.

| Courbe | Formule $S(\tau)$ |
|---|---|
| Linéaire | $\tau$ |
| Cubique smoothstep | $3\tau^2 - 2\tau^3$ |
| Sinusoïdale | $\dfrac{1 - \cos(\pi\tau)}{2}$ |
| Exponentielle *ease in* | $\tau^2$ |
| Exponentielle *ease out* | $1 - (1-\tau)^2$ |

### Étape 2 — Calculer $S(\tau)$ pour $\tau \in \{0{,}25\ ;\ 0{,}5\ ;\ 0{,}75\}$

**Linéaire** : $S = \tau$ donne directement $0{,}25\ ;\ 0{,}5\ ;\ 0{,}75$.

**Cubique smoothstep** : $S = 3\tau^2 - 2\tau^3$.
- $\tau = 0{,}25$ : $S = 3\times 0{,}0625 - 2\times 0{,}015625 = 0{,}15625$.
- $\tau = 0{,}5$ : $S = 0{,}5$.
- $\tau = 0{,}75$ : $S = 3\times 0{,}5625 - 2\times 0{,}421875 = 0{,}84375$.

**Sinusoïdale** : $S = (1 - \cos(\pi\tau))/2$.
- $\tau = 0{,}25$ : $\cos(\pi/4) = \sqrt{2}/2 \approx 0{,}7071$, donc $S \approx (1 - 0{,}7071)/2 \approx 0{,}1464$.
- $\tau = 0{,}5$ : $\cos(\pi/2) = 0$, donc $S = 0{,}5$.
- $\tau = 0{,}75$ : $\cos(3\pi/4) = -\sqrt{2}/2$, donc $S \approx (1 + 0{,}7071)/2 \approx 0{,}8536$.

**Exponentielle ease in** : $S = \tau^2$.
- $\tau = 0{,}25$ : $S = 0{,}0625$.
- $\tau = 0{,}5$ : $S = 0{,}25$.
- $\tau = 0{,}75$ : $S = 0{,}5625$.

**Exponentielle ease out** : $S = 1 - (1-\tau)^2$.
- $\tau = 0{,}25$ : $S = 1 - 0{,}75^2 = 1 - 0{,}5625 = 0{,}4375$.
- $\tau = 0{,}5$ : $S = 1 - 0{,}5^2 = 0{,}75$.
- $\tau = 0{,}75$ : $S = 1 - 0{,}25^2 = 1 - 0{,}0625 = 0{,}9375$.

### Étape 3 — Convertir en focales ($f = 35 + 50\,S$)

| Courbe | $f(1\ \text{s})$ | $f(2\ \text{s})$ | $f(3\ \text{s})$ |
|---|---:|---:|---:|
| Linéaire | $35 + 50\times 0{,}25 = 47{,}5$ | $60{,}0$ | $72{,}5$ |
| Cubique smoothstep | $35 + 50\times 0{,}15625 \approx 42{,}8$ | $60{,}0$ | $\approx 77{,}2$ |
| Sinusoïdale | $\approx 42{,}3$ | $60{,}0$ | $\approx 77{,}7$ |
| Exponentielle ease in ($\tau^2$) | $\approx 38{,}1$ | $47{,}5$ | $\approx 63{,}1$ |
| Exponentielle ease out | $\approx 56{,}9$ | $72{,}5$ | $\approx 81{,}9$ |

> **Note sur une coquille fréquente.** Certaines versions de l'énoncé indiquent $48{,}8$ et $71{,}3$ au milieu pour les deux exponentielles. Ces valeurs ne correspondent pas aux formules $\tau^2$ et $1-(1-\tau)^2$ définies dans le chapitre, qui donnent rigoureusement $47{,}5$ et $72{,}5$. On s'en tient ici aux formules du chapitre.

### Étape 4 — Lecture et classement

**Linéaire.** La focale progresse régulièrement de $12{,}5\ \text{mm}$ par seconde. Pas de retenue au départ, pas de décélération à l'arrivée : le mouvement paraît mécanique, moteur. C'est la référence du « zoom visible ».

**Exponentielle ease in ($\tau^2$).** À $t = 2\ \text{s}$, on n'a parcouru que $25\ \%$ du trajet ($47{,}5\ \text{mm}$ au lieu de $60$). Le départ est long, presque immobile. En revanche, à $t = 3\ \text{s}$, on n'est encore qu'à $63{,}1\ \text{mm}$ : la fin est donc très rapide, et l'arrivée se fait presque à pleine vitesse. Sensation : hésitation puis emballement.

**Exponentielle ease out.** Symétrique inverse : à $t = 1\ \text{s}$, on est déjà à $56{,}9\ \text{mm}$ (plus de $43\ \%$ du trajet effectué). Le départ est brutal, l'arrivée très douce. Sensation : déclenchement soudain puis installation.

**Cubique smoothstep.** Retenue initiale ($42{,}8\ \text{mm}$ à 1 s, soit seulement $15{,}6\ \%$ du trajet), accélération médiane, décélération symétrique. Les deux bouts sont « doux » : vitesse nulle au départ et à l'arrivée. Sensation : respiration équilibrée.

**Sinusoïdale.** Quasiment indiscernable de la cubique ($42{,}3$ vs $42{,}8$ ; $77{,}7$ vs $77{,}2$). Légèrement plus ronde au centre (vitesse de pointe $\pi/2 \approx 1{,}57$ fois la moyenne, contre $1{,}5$ pour la cubique).

### Classement du plus mécanique au plus organique

1. **Linéaire** — le plus mécanique, vitesse constante, aucun *easing*.
2. **Exponentielle ease in** ($\tau^2$) — asymétrique, arrivée brutale.
3. **Exponentielle ease out** — asymétrique, départ brutal.
4. **Cubique smoothstep** — équilibrée, organique.
5. **Sinusoïdale** — très proche de la cubique, un soupçon plus fluide.

### Résultat final

Tableau synthétique :

| Courbe | $f(1\ \text{s})$ | $f(2\ \text{s})$ | $f(3\ \text{s})$ | Lecture |
|---|---:|---:|---:|---|
| Linéaire | 47,5 | 60,0 | 72,5 | Régulier, moteur visible |
| Cubique smoothstep | 42,8 | 60,0 | 77,2 | Retenu, équilibré, respiré |
| Sinusoïdale | 42,3 | 60,0 | 77,7 | Très proche de la cubique |
| Exp. ease in ($\tau^2$) | 38,1 | 47,5 | 63,1 | Long départ, arrivée brutale |
| Exp. ease out | 56,9 | 72,5 | 81,9 | Départ brutal, arrivée douce |

> **Critère d'une bonne réponse.** Au-delà du classement, l'étudiant doit justifier *pourquoi* une courbe paraît mécanique ou organique : symétrie, vitesse nulle aux extrémités, rapport vitesse de pointe / vitesse moyenne. La « meilleure » courbe n'existe pas dans l'absolu : elle dépend de l'intention du plan (un zoom de révélation peut préférer l'*ease in* ; un zoom d'accompagnement, l'*ease out*).

### Exercice 3 — Ajuster la durée pour qu'un zoom 24 → 200 mm reste confortable

**Rappel de l'énoncé.** On considère un zoom avant de $f_0 = 24\ \text{mm}$ à $f_1 = 200\ \text{mm}$. On demande :
1. le nombre d'octaves focales $n$ ;
2. la vitesse de pointe (en octaves/s) si le zoom dure $4\ \text{s}$ avec une courbe smoothstep ;
3. une durée $T$ ramenant cette vitesse de pointe vers $0{,}6\ \text{octave/s}$ ;
4. les repères de focale aux quarts de cette nouvelle durée.

---

### Étape 1 — Calcul du nombre d'octaves

Par définition du chapitre :
$$n = \log_2\!\left(\frac{f_1}{f_0}\right) = \log_2\!\left(\frac{200}{24}\right) = \log_2(8{,}333\ldots)$$

En passant par le logarithme naturel :
$$n = \frac{\ln(200/24)}{\ln 2} = \frac{\ln(8{,}333)}{0{,}6931} \approx \frac{2{,}1203}{0{,}6931} \approx 3{,}06\ \text{octaves}$$

> **Interprétation.** Passer de $24$ à $200\ \text{mm}$, c'est un peu plus de trois doublements de focale ($24 \to 48 \to 96 \to 192 \to 200$). La perception humaine de l'amplitude est donc nettement supérieure à celle d'un zoom $35 \to 85\ \text{mm}$ ($n \approx 1{,}28$ octave).

### Étape 2 — Vitesse de pointe en 4 secondes

Pour une courbe smoothstep, la vitesse de pointe *en octaves par seconde* vaut environ :
$$v_{\text{pic}}^{(\text{oct})} \approx \frac{1{,}5 \times n}{T}$$

Avec $n = 3{,}06$ et $T = 4\ \text{s}$ :
$$v_{\text{pic}}^{(\text{oct})} \approx \frac{1{,}5 \times 3{,}06}{4} = \frac{4{,}59}{4} \approx 1{,}15\ \text{octave/s}$$

D'après le chapitre, un pic entre $0{,}4$ et $0{,}7\ \text{octave/s}$ correspond à un registre contemplatif ; entre $0{,}8$ et $1{,}2$, à un registre énergique. **$1{,}15\ \text{octave/s}$ est donc à la limite du choc** pour une amplitude aussi grande. Sur un zoom compensé, l'arrière-plan subirait une transformation trop rapide pour être lue confortablement.

### Étape 3 — Durée cible pour un pic de $0{,}6\ \text{octave/s}$

On inverse la relation :
$$T \geq \frac{1{,}5 \times n}{v_{\text{cible}}} = \frac{1{,}5 \times 3{,}06}{0{,}6} = \frac{4{,}59}{0{,}6} \approx 7{,}65\ \text{s}$$

On choisit une durée pratique $T = 7{,}5\ \text{s}$ (ou $8\ \text{s}$), compatible avec les repères du chapitre (durée contemplative pour une très forte amplitude : $6{,}5$ à $8\ \text{s}$).

**Vérification à $T = 7{,}5\ \text{s}$.**

- Vitesse de pointe en mm/s (formule du chapitre $v_{\max} = 1{,}5\,\Delta f / T$) :
$$v_{\max} = \frac{1{,}5 \times (200 - 24)}{7{,}5} = \frac{1{,}5 \times 176}{7{,}5} = \frac{264}{7{,}5} \approx 35{,}2\ \text{mm/s}$$

- Vitesse de pointe en octaves/s :
$$v_{\text{pic}}^{(\text{oct})} = \frac{1{,}5 \times 3{,}06}{7{,}5} = \frac{4{,}59}{7{,}5} \approx 0{,}61\ \text{octave/s}$$

On retombe bien dans la zone contemplative ($0{,}4$–$0{,}7$).

### Étape 4 — Repères de focale aux quarts de la durée

On utilise la courbe smoothstep aux valeurs $\tau \in \{0\ ;\ 0{,}25\ ;\ 0{,}5\ ;\ 0{,}75\ ;\ 1\}$, avec $f_0 = 24\ \text{mm}$ et $\Delta f = 176\ \text{mm}$ :
$$f(\tau) = 24 + 176 \times S(\tau)$$

- $\tau = 0{,}00$, $S = 0$ : $f = 24\ \text{mm}$.
- $\tau = 0{,}25$, $S = 0{,}15625$ : $f = 24 + 176 \times 0{,}15625 = 24 + 27{,}5 = 51{,}5\ \text{mm}$.
- $\tau = 0{,}50$, $S = 0{,}5$ : $f = 24 + 176 \times 0{,}5 = 24 + 88 = 112\ \text{mm}$.
- $\tau = 0{,}75$, $S = 0{,}84375$ : $f = 24 + 176 \times 0{,}84375 = 24 + 148{,}5 = 172{,}5\ \text{mm}$.
- $\tau = 1{,}00$, $S = 1$ : $f = 200\ \text{mm}$.

Les temps correspondants pour $T = 7{,}5\ \text{s}$ sont $t = \tau \times 7{,}5$.

### Tableau récapitulatif

| Temps $t$ (s) | $\tau$ | Focale $f$ (mm) |
|---:|---:|---:|
| 0,0 | 0,00 | 24 |
| 1,875 | 0,25 | 51,5 |
| 3,75 | 0,50 | 112 |
| 5,625 | 0,75 | 172,5 |
| 7,5 | 1,00 | 200 |

### Étape 5 — Que faire si l'outil plafonne à 6 secondes ?

Deux stratégies conformes au chapitre :

- **Réduire l'amplitude.** Par exemple $24 \to 160\ \text{mm}$ : $n = \log_2(160/24) \approx 2{,}74$ octaves, et pour $T = 6\ \text{s}$, $v_{\text{pic}}^{(\text{oct})} = 1{,}5 \times 2{,}74 / 6 \approx 0{,}68\ \text{octave/s}$, ce qui reste confortable.
- **Découper le mouvement en deux plans** qui se répondent, par exemple $24 \to 85\ \text{mm}$ puis $85 \to 200\ \text{mm}$, chacun durant $3$ à $4\ \text{s}$. Le montage conserve deux respirations lisibles plutôt qu'une seule comprimée.

### Résultat final

- Nombre d'octaves : $\boxed{n \approx 3{,}06}$.
- Pic en 4 s : $\approx 1{,}15\ \text{octave/s}$ (trop rapide, registre énergique limite choc).
- Durée recommandée : $\boxed{T \approx 7{,}5\ \text{à}\ 8\ \text{s}}$.
- À $T = 7{,}5\ \text{s}$, $v_{\max} \approx 35{,}2\ \text{mm/s}$ et pic perceptif $\approx 0{,}61\ \text{octave/s}$.
- Repères aux quarts : $24\ ;\ 51{,}5\ ;\ 112\ ;\ 172{,}5\ ;\ 200\ \text{mm}$.

> **Erreur fréquente.** Raisonner en millimètres linéaires et croire qu'un zoom de $176\ \text{mm}$ dure simplement « quatre fois plus » qu'un zoom de $50\ \text{mm}$. La perception est logarithmique : c'est le nombre d'octaves, pas l'écart en mm, qui gouverne la durée confortable.

## Chapitre 6 — Stabilité du cadre pendant le zoom

### Exercice 1 — Filmer une grille orthogonale en zoom et mesurer la dérive

## Objectif de l'exercice

Mettre en évidence, mesurer et séparer les différentes origines de la dérive d'un zoom (défaut optique interne, stabilisation électronique, intervention humaine, accessoire). L'exercice ne vise pas un chiffre unique, mais la construction d'une **courbe de dérive en fonction de la focale**, qui deviendra la signature de votre objectif.

---

## 1. Préparation et géométrie de la scène

### 1.1 Dimensions de la grille sur le capteur

La grille mesure $60 \times 80\ \text{cm}$, placée à $D = 2{,}5\ \text{m}$ de la caméra. Pour une focale $f$ très petite devant $D$, la taille projetée sur le capteur suit la relation de grandissement linéaire :

$$g = \frac{f}{D}$$

Largeur projetée sur le capteur :

$$w_{\text{cap}} = g \times w_{\text{grille}} = \frac{f}{D} \times 600\ \text{mm}$$

- À $f = 24\ \text{mm}$ : $w_{\text{cap}} = \dfrac{24}{2500} \times 600 = 5{,}76\ \text{mm}$
- À $f = 120\ \text{mm}$ : $w_{\text{cap}} = \dfrac{120}{2500} \times 600 = 28{,}8\ \text{mm}$

### 1.2 Conversion en pixels

Sur un capteur $24 \times 36\ \text{mm}$ de $6000$ pixels de large, la définition linéaire est :

$$p = \frac{36\ \text{mm}}{6000\ \text{px}} = 6\ \mu\text{m/px}$$

La grille occupe donc :
- à $24\ \text{mm}$ : $\dfrac{5{,}76}{36} \times 6000 \approx 960\ \text{px}$ de large
- à $120\ \text{mm}$ : $\dfrac{28{,}8}{36} \times 6000 \approx 4800\ \text{px}$ de large

La croix centrale, qui couvre quelques millimètres à $24\ \text{mm}$, reste donc mesurable sur toute la plage.

---

## 2. Valeurs théoriques de la dérive optique

Le chapitre distingue deux composantes de la dérive interne. On les calcule séparément pour savoir ce qu'on doit observer.

### 2.1 Translation du centre optique

Une translation de $30\ \mu\text{m}$ du point principal image produit un décalage constant, indépendant de la focale :

$$\Delta_{\text{trans}} = \frac{30\ \mu\text{m}}{6\ \mu\text{m/px}} = 5\ \text{px}$$

**Signature attendue** : un décalage fixe, présent dès $24\ \text{mm}$ et qui ne croît pas.

### 2.2 Inclinaison de l'axe optique

Une inclinaison $\alpha = 0{,}02^{\circ}$ produit un déplacement $\Delta = f \cdot \tan(\alpha)$, amplifié par la focale :

$$\tan(0{,}02^{\circ}) \approx 3{,}49 \times 10^{-4}$$

| Focale | $\Delta$ sur capteur | En pixels |
|---|---|---|
| $24\ \text{mm}$ | $24 \times 3{,}49\times 10^{-4} = 8{,}4\ \mu\text{m}$ | $\approx 1{,}4\ \text{px}$ |
| $50\ \text{mm}$ | $17{,}5\ \mu\text{m}$ | $\approx 2{,}9\ \text{px}$ |
| $85\ \text{mm}$ | $29{,}7\ \mu\text{m}$ | $\approx 5{,}0\ \text{px}$ |
| $120\ \text{mm}$ | $41{,}9\ \mu\text{m}$ | $\approx 7{,}0\ \text{px}$ |

**Signature attendue** : une courbe quasi linéaire en fonction de $f$, nulle au grand angle, maximale au téléobjectif. C'est elle qui fait « s'emballer » la dérive en fin de zoom.

### 2.3 Dérive totale attendue (ordre de grandeur)

En combinant les deux composantes (somme vectorielle selon l'axe de défaut) :

$$\Delta_{\text{tot}}(f) \approx \Delta_{\text{trans}} + f \cdot \tan(\alpha)$$

À $120\ \text{mm}$ : $5 + 7 = 12\ \text{px}$, ce qui reste **sous le seuil de 18 px** fixé par l'énoncé pour un objectif en bon état.

---

## 3. Protocole de mesure au montage

### 3.1 Superposition de la grille numérique

- Importer le plan dans le logiciel de montage.
- Créer un calque de grille identique (pas de $60 \times 80\ \text{cm}$, croix centrale) à $10\ \%$ d'opacité.
- **Ne pas animer** cette grille : elle représente le référentiel du premier fondu.

### 3.2 Points de suivi

Suivre, image par image ou par sous-échantillonnage de $1$ sur $5$ :
1. l'intersection centrale $C$,
2. une intersection haute $H$ (même colonne que $C$),
3. une intersection gauche $G$ (même ligne que $C$),
4. une intersection bas-droite $BD$.

### 3.3 Trois grandeurs à extraire

- **Dérive centrale** : $\lVert C(t) - C(0) \rVert$ en pixels, pour tout $t$.
- **Écart de convergence** : différence horizontale entre $H$ et la verticale passant par $C$, comparée à la même quantité en bas de grille. Seuil : $< 6\ \text{px}$.
- **Variation d'horizon** : ordonnée de la ligne horizontale passant par $C$. Seuil : $< 12\ \text{px}$.

Tracer les trois courbes en fonction du temps (ou, mieux, en fonction de la focale estimée, linéaire sur $10\ \text{s}$ de $24$ à $120\ \text{mm}$, soit $9{,}6\ \text{mm/s}$).

---

## 4. Ce qu'on doit observer — et pourquoi

### 4.1 Prise 1 — stabilisation coupée

- Une dérive lente, **monotone croissante**, quasi linéaire avec $f$.
- La courbe démarre vers $5\ \text{px}$ (translation) et grimpe jusqu'à $10$–$15\ \text{px}$ à $120\ \text{mm}$.
- Les verticales restent parallèles entre elles (pas de roulis), mais l'ensemble du motif translate.
- **Interprétation** : défaut interne de l'objectif, typique d'un zoom grand public.

### 4.2 Prise 2 — stabilisation activée

- La dérive centrale **ne diminue pas**, car la stabilisation (capteur ou optique) compense une rotation, pas une translation du point principal image.
- Apparition possible d'un « nage » : micro-oscillations de $1$–$3\ \text{px}$ autour de la courbe moyenne, dues à la boucle d'asservissement.
- Parfois, la dérive **augmente** : le gyroscope interprète le changement d'échelle du zoom comme un travelling avant et applique une compensation inverse.
- **Conclusion pédagogique** : la stabilisation n'est pas un remède universel ; elle a un domaine d'action précis (rotations parasites) et peut aggraver un défaut qu'elle ne sait pas lire.

### 4.3 Prise 3 — appui de doigt sur la barre de panoramique

- Dérive faible au début, puis **accélération nette** à partir d'une focale seuil (souvent entre $70$ et $100\ \text{mm}$).
- Rappel du chapitre : une rotation parasite de $0{,}1^{\circ}$ produit $f \cdot \tan(0{,}1^{\circ})$, soit $\approx 7\ \text{px}$ à $24\ \text{mm}$ et $\approx 58\ \text{px}$ à $200\ \text{mm}$. L'erreur est multipliée par $\approx 8$ entre les deux extrémités.
- La **focale seuil** à laquelle la courbe s'emballe est votre zone de prudence personnelle pour cet objectif.

### 4.4 Variante — filtre épais

Un filtre mal vissé ou trop épais introduit une micro-inclinaison de la face avant. La dérive supplémentaire suit la loi $f \cdot \tan(\alpha_{\text{filtre}})$ : invisible à $24\ \text{mm}$, flagrante à $120\ \text{mm}$. Comparer les deux courbes permet d'isoler la part du défaut de monture.

---

## 5. Erreurs fréquentes

- **Mise au point automatique activée** : la respiration de mise au point ajoute un agrandissement parasite qu'on confond avec une dérive. Toujours en manuel.
- **Exposition automatique** : les variations de luminosité modifient le contraste des traits et faussent le suivi au montage. Toujours en manuel.
- **Trépied mal serré** : la tête fluide « respire » sous le couple du zoom. Vérifier le serrage avant chaque prise.
- **Grille non plane** : un papier mal tendu introduit une fausse convergence. Utiliser du papier mat épais, fixé sur toute sa surface.
- **Oubli du niveau à bulle** : une inclinaison de $1^{\circ}$ produit une convergence des verticales qui parasite la mesure de dérive centrale.
- **Confondre distorsion et dérive** : le barillet à $24\ \text{mm}$ courbe les lignes extérieures sans déplacer le centre. Ne pas mesurer la dérive sur une intersection de bord sans correction préalable de la distorsion.

---

## 6. Critères de réussite

| Grandeur | Seuil (capteur 6000 px) | Interprétation si dépassé |
|---|---|---|
| Dérive centrale | $< 18\ \text{px}$ | Défaut optique important ou stabilisation contre-productive |
| Écart de convergence | $< 6\ \text{px}$ | Roulis ou inclinaison de monture |
| Déplacement d'horizon | $< 12\ \text{px}$ | Tangage, trépied qui s'affisse, ou filtre incliné |

Un objectif qui respecte ces trois seuils sur toute la plage $24$–$120\ \text{mm}$ est considéré comme stable pour un usage professionnel. La **focale à partir de laquelle la courbe dépasse la moitié du seuil** devient votre repère de tournage : au-delà, vous savez qu'il faut soit verrouiller mécaniquement, soit prévoir un recadrage en post-production.

### Exercice 2 — Corriger un zoom décentré par recadrage dynamique

## Objectif de l'exercice

Apprendre à corriger une dérive de zoom **sans trahir la géométrie** du plan : garder les droites droites, les parallèles parallèles, et accepter une tolérance résiduelle plutôt qu'un verrouillage chirurgical qui produit un « décor flottant ». L'exercice construit une méthode reproductible et une règle personnelle de tolérance.

---

## 1. Choix du plan source

Reprendre, parmi les prises de l'exercice 1, celle qui présente la **plus forte dérive centrale** (généralement la prise avec stabilisation activée ou avec appui de doigt). Ce choix est pédagogique : plus le défaut est marqué, plus la correction révèle ses propres limites.

Vérifier avant toute opération :
- que la distorsion a été corrigée **avant** le tracking (sinon le point d'ancrage migrera à chaque changement de focale) ;
- que le plan dispose d'une marge de recadrage suffisante (idéalement $3\ \%$ d'overscan sur chaque bord).

---

## 2. Mise en place du calque de transformation 2D

### 2.1 Nature de la transformation

On utilise une **transformation 2D rigide** composée de :
- une translation $(t_x, t_y)$,
- éventuellement une rotation $\theta$ (si un deuxième point d'ancrage révèle un roulis),
- une mise à l'échelle uniforme $s$ (uniquement pour compenser une respiration de mise au point).

On **interdit** :
- le *corner pin* (quatre sommets indépendants),
- le *warp* de flux optique,
- la mise à l'échelle séparée $(s_x, s_y)$.

**Pourquoi ?** Une transformation 2D rigide préserve le parallélisme : les droites restent droites. Toute déformation locale courbe les lignes sur les bords, ce qui trahit immédiatement la correction.

### 2.2 Choix du point d'ancrage

Ancrer le calque sur **l'intersection centrale de la grille**. C'est un point sémantique, géométriquement stable, et c'est le point que l'œil humain surveille en priorité. Éviter le centre global calculé par un stabilisateur automatique, qui interprète souvent le zoom comme un travelling avant.

### 2.3 Animation image par image

Deux passes sont demandées :

**Passe 1 — interpolation linéaire** : des images-clés posées toutes les $10$ à $20$ images, avec interpolation linéaire entre elles. Résultat : des segments droits dans la courbe de position, lisibles mais légèrement saccadés.

**Passe 2 — courbe souple ( Bézier / ease )** : lisser les images-clés avec des tangentes continues. Résultat : une compensation fluide, sans à-coups.

Comparer les deux versions en split-screen : la passe 2 est presque toujours préférable, sauf si la dérive source était elle-même saccadée (moteur de zoom à jeu de denture), auquel cas la passe 1 épouse mieux la réalité.

---

## 3. Gestion des bords et de la respiration

### 3.1 Suréchantillonnage

Ajouter un agrandissement uniforme de $2\ \%$ pour prévenir tout bord noir lors des translations maximales. Ce suréchantillonnage réduit très légèrement la résolution effective, mais à ce niveau, l'œil ne le perçoit pas.

### 3.2 Compensation de la respiration de mise au point

Si la grille a « gonflé » en cours de zoom (signature de la respiration), appliquer une mise à l'échelle uniforme $s$ telle que :

$$1 \leq s \leq 1{,}015$$

soit $1{,}5\ \%$ au maximum. Animer $s$ de façon monotone sur la durée du plan, jamais par paliers.

**Règle absolue** : $s_x = s_y$. Une mise à l'échelle séparée transforme les carrés de la grille en rectangles et trahit la correction.

---

## 4. Contrôle qualité

### 4.1 Grille témoin en mode différence

Superposer à nouveau la grille numérique à $10\ \%$ d'opacité, en mode de fusion **différence**. Dans ce mode :
- un trait parfaitement aligné produit du noir ;
- un décalage de $1\ \text{px}$ produit un liseré clair ;
- une courbure apparaît comme un halo le long du trait.

Vérifier en particulier :
- que les verticales restent parallèles sur toute la hauteur ;
- que l'horizon ne monte ni ne descend ;
- que l'intersection centrale reste fixe à $\pm 1\ \text{px}$ près.

### 4.2 Split-screen avant / après

Exporter un comparatif côte à côte. Ce que l'on doit voir :
- **Avant** : la croix centrale dérive, les bords semblent stables.
- **Après** : la croix centrale est verrouillée, les bords peuvent bouger légèrement (c'est inévitable, le recadrage ne recrée pas le point de vue).

### 4.3 Test sans grille — le jugement sensoriel

Regarder le plan corrigé **seul, sans grille, plusieurs fois de suite**. C'est l'étape la plus importante. Trois cas possibles :

1. **Le plan semble naturel** : la correction est validée.
2. **Le plan semble « flottant »** : le décor glisse sous un sujet trop verrouillé. C'est le signe d'une correction excessive.
3. **Le plan semble « figé »** : la correction est chirurgicale mais morte, elle a supprimé le léger flottement organique qui rend un plan vivant.

Dans les cas 2 et 3, appliquer la **règle de réduction de $30\ \%$** :

$$\Delta_{\text{corrigé}} = 0{,}7 \times \Delta_{\text{initial}}$$

Concrètement, multiplier toutes les images-clés de translation par $0{,}7$. Une dérive résiduelle de l'ordre de $2\ \text{px}$ est souvent préférable à une correction parfaite.

---

## 5. Formulation de la tolérance personnelle

En fin de séance, rédiger en quelques lignes la règle que vous adoptez pour ce type de plan. Exemple de réponse modèle :

> « Pour un zoom sur sujet humain centré, j'accepte jusqu'à $2\ \text{px}$ de dérive résiduelle sur le point d'ancrage, $1\ \text{px}$ sur l'horizon, et $1\ \text{px}$ d'écart haut/bas sur une verticale. Au-delà, je corrige. En deçà, je ne touche pas. Si la correction dépasse $10\ \text{px}$ de translation cumulée, je la réduis de $30\ \%$ pour préserver le flottement organique. »

**Critères d'une bonne réponse** :
- elle donne des **seuils chiffrés** (en pixels) ;
- elle distingue l'ancrage, l'horizon et les verticales ;
- elle prévoit un **cas de réduction** (décor flottant) ;
- elle est **réaliste** (pas de « zéro dérive » absolu, qui est impossible et sensoriellement contre-productif).

---

## 6. Limites morales de la correction

Rappel essentiel du chapitre : **le recadrage ne recrée pas le point de vue**. Si la caméra a physiquement reculé pendant le zoom (faux zoom compensé involontaire), la parallaxe entre premier plan et arrière-plan est fausse. Le recadrage 2D recentre le sujet, mais l'arrière-plan reste « détendu » dans la mauvaise direction. Aucun réglage de calque ne corrigera cette incohérence : il faut refaire le plan.

La correction de l'exercice 2 est donc un **rattrapage**, pas une solution. Elle fonctionne pour une dérive d'origine optique (quelques micromètres) ; elle échoue pour une erreur de conception du point de vue (quelques centimètres).

### Exercice 3 — Générer une vidéo IA avec et sans contrainte de stabilité

## Objectif de l'exercice

Construire, par comparaison systématique, une **bibliothèque personnelle de formulations** capables d'imposer à un modèle de génération vidéo les trois invariants d'un zoom propre : centre stable, lignes maintenues, horizon de niveau. L'exercice ne vise pas une vidéo parfaite, mais l'identification des formulations qui tiennent sur plusieurs graines.

---

## 1. Préparation des trois versions

### 1.1 Prompt de base (commun)

> « portrait d'une personne au centre d'un couloir aux lignes nettes, zoom optique progressif, plan unique de cinq secondes »

### 1.2 Version A — sans clause de stabilité

Utiliser le prompt de base seul. C'est la référence « naïve » qui révèle comment le modèle interprète spontanément le mot *zoom*.

### 1.3 Version B — avec contraintes explicites

Ajouter, **au début et à la fin** du prompt (les modèles pondèrent souvent davantage les tokens finaux) :

> « centre de gravité stable, lignes architecturales maintenues, verticales parallèles, horizon de niveau, aucun déplacement de caméra, uniquement la focale qui change »

Ajouter le *negative prompt* anglais :

> « child, teenager, minor, camera shake, drifting frame, unintended pan, camera tilt, rolling horizon, converging verticals, lens warp, fisheye, push-in, dolly move, crop zoom, jitter, flicker, subject off-center, morphing, cut, jump cut »

### 1.4 Version C — avec image de référence

Même prompt que B, mais avec une **image de départ** contenant une grille orthogonale ou un bâtiment aux lignes nettes. Ajouter la clause :

> « conserver la géométrie de l'image de référence, en particulier les verticales et l'horizon »

### 1.5 Contrôle des variables

- **Même graine** pour A et B (et C si l'outil le permet).
- **Même image de départ** si le modèle en accepte une.
- **Même durée** ($5\ \text{s}$).
- **Même résolution** et même format.

---

## 2. Grille d'évaluation

Noter chaque vidéo de $0$ à $4$ sur cinq critères :

| Critère | $0$ | $2$ | $4$ |
|---|---|---|---|
| **Centrage du regard** | Le visage sort du cadre | Dérive visible mais contenue | Les yeux restent au même pixel du cadre |
| **Stabilité de l'horizon** | Horizon qui bascule ou monte | Flottement de quelques pixels | Horizon rigoureusement fixe |
| **Parallélisme des verticales** | Murs qui convergent ou divergent | Légère variation | Verticales strictement parallèles |
| **Absence de distorsion** | Bords courbés, effet fisheye | Distorsion fluctuante | Lignes droites sur toute la durée |
| **Différence sujet / couloir** | Les deux grandissent ensemble (push-in) | Le couloir change peu | Le sujet reste de taille constante, le couloir se dilate |

Le score maximal est $20$. Un score $\geq 16$ indique un prompt fiable pour cette graine.

---

## 3. Résultats attendus — ce qu'on doit observer

### 3.1 Version A (sans contrainte)

- Le modèle interprète *zoom* comme un **push-in** : la caméra avance, le sujet grandit, les murs convergent vers un point de fuite qui se rapproche.
- Le visage dérive latéralement de plusieurs dizaines de pixels.
- L'horizon bascule souvent légèrement.
- Score typique : $4$ à $8$ sur $20$.
- **Interprétation** : en l'absence de contrainte explicite, le modèle applique le stéréotype cinématographique du zoom, qui est en réalité un travelling.

### 3.2 Version B (avec contraintes textuelles)

- Le centrage du regard s'améliore nettement ($+2$ à $+3$ points).
- Les verticales tiennent mieux, mais **l'arrière-plan se trompe souvent de comportement** : il reste figé au lieu de se dilater, ou se dilate dans la mauvaise direction.
- C'est le **défaut le plus fréquent des prompts de zoom compensé** : le modèle comprend « sujet stable » mais ne comprend pas « arrière-plan qui change de perspective ».
- Score typique : $10$ à $15$ sur $20$.

### 3.3 Version C (avec image de référence)

- La géométrie de départ est mieux respectée, car l'image est une contrainte forte (le modèle doit « continuer » une géométrie existante).
- Le centre et les lignes tiennent souvent sur les $3$ premières secondes, puis dérivent en fin de plan.
- Score typique : $13$ à $18$ sur $20$.

---

## 4. Test de robustesse sur plusieurs graines

Répéter l'expérience avec **deux autres graines** (donc trois graines au total). Classer les formulations :

- **Robuste** : la contrainte tient sur les trois graines. À conserver.
- **Fragile** : la contrainte tient sur une ou deux graines seulement. À reformuler.
- **Inefficace** : la contrainte ne tient sur aucune graine. À abandonner ou à remplacer par une image de référence.

### 4.1 Reformulation concrète d'une contrainte fragile

Si « centre de gravité stable » ne tient pas, le remplacer par une description **géométrique et mesurable** :

> « le centre des yeux reste exactement au même endroit du cadre à chaque image »

Si « lignes architecturales maintenues » échoue, le doubler de :

> « les montants verticaux du couloir restent parfaitement parallèles du début à la fin, aucun point de fuite ne se déplace »

**Principe** : un modèle de génération répond mieux à une description de *pixels* (position, parallélisme) qu'à un concept abstrait (*stabilité*, *gravité*).

---

## 5. Exemple de réponse modèle pour la synthèse finale

> « Sur trois graines testées, la formulation “le centre des yeux reste exactement au même endroit du cadre à chaque image” tient dans $100\ \%$ des cas, tandis que “centre de gravité stable” ne tient que dans $33\ \%$. La contrainte sur les verticales (“montants parallèles du début à la fin”) tient dans $66\ \%$ des cas, mais échoue dès que le couloir s'éloigne : je la double alors d'une image de référence contenant une grille, ce qui la fait passer à $100\ \%$. La dilatation de l'arrière-plan reste le point faible : aucun prompt textuel ne la garantit, seul le contrôle par carte de profondeur y parvient. Ma bibliothèque personnelle se compose donc de trois formulations : (1) ancrage du regard par coordonnée absolue, (2) parallélisme des verticales + image de référence, (3) horizon de niveau par négation explicite (“aucune bascule, aucun roulis”). »

### Critères d'une bonne synthèse

- Elle distingue ce qui tient **toujours**, **parfois**, **jamais**.
- Elle identifie le **défaut récurrent** (dilatation de l'arrière-plan).
- Elle propose des **reformulations concrètes** en langage de pixels.
- Elle reconnaît les **limites** du texte seul et mentionne les outils complémentaires (image de référence, carte de profondeur, flux optique).
- Elle reste **honnête** : un prompt peut produire une image stable mais optiquement fausse (arrière-plan qui grandit sans que la perspective suive). La stabilité des lignes est une condition nécessaire, pas une garantie de vérité optique.

---

## 6. Erreurs fréquentes à éviter

- **Changer plusieurs variables à la fois** (graine + prompt + image) : impossible de savoir ce qui a agi.
- **Se contenter d'une seule graine** : une contrainte qui ne survit qu'à une graine n'est pas une contrainte.
- **Accepter un push-in comme un zoom** : si le sujet grandit, c'est un travelling, pas un zoom. Le *negative prompt* « push-in, dolly move » est indispensable.
- **Oublier les tokens de fin de prompt** : de nombreux modèles accordent plus de poids aux dernières instructions. Répéter les invariants en clôture.
- **Surcontraindre** : empiler dix négations produit des images figées, sans vie, parfois incohérentes. Choisir trois contraintes fortes plutôt que quinze faibles.

---

## 7. Conclusion pédagogique

L'équivalent d'un trépied de niveau, en vidéo générée, se compose de **trois outils textuels** :

1. la formulation qui **tient le centre** (ancrage du regard) ;
2. la formulation qui **tient les lignes** (parallélisme + image de référence) ;
3. la formulation qui **tient la perspective** (dilatation contrôlée de l'arrière-plan, éventuellement par carte de profondeur).

Ces trois outils ne remplacent pas l'œil : ils le précèdent. Comme en tournage réel, la stabilité se vérifie ensuite image par image, sur une grille superposée, avec la même exigence de $2\ \text{px}$ de dérive maximale. La rigueur de mesure ne change pas ; seul le matériau change.

## Chapitre 7 — Zoom avant lent : l'attention qui se resserre

### Exercice 3 — Exercice 3 : L'analyse comparative

**Critères d'une bonne réponse**
Une excellente copie ne se contente pas de lister des films. Elle doit :
1. Identifier précisément les 4 paramètres (durée, sujet, intention, PDC).
2. Justifier le lien entre la technique optique et l'effet narratif.
3. Ne pas inventer de mesures : si l'étudiant n'a pas de chronomètre, il doit donner une estimation raisonnée (ex: "environ 8 secondes, correspondant au temps d'une micro-expression").
4. S'appuyer sur des œuvres réelles vues par l'étudiant (aucun film fictif ne doit être présenté comme réel).

**Exemple de réponse modèle (Grille d'analyse)**
*Note pédagogique : Les exemples ci-dessous sont des archétypes génériques pour illustrer la méthode d'analyse. L'étudiant doit les remplacer par les mesures réelles issues de ses propres visionnages.*

| Genre | Sujet ciblé | Intention narrative | Durée approx. | Impact de la PDC |
|---|---|---|---|---|
| **Thriller** | Objet symbolique | Révélation (sacralisation de l'objet) | $\sim 10\text{ s}$ | L'arrière-plan se désintègre dans le flou pour isoler la menace. |
| **Drame intimiste** | Visage (regard) | Prise de conscience | $\sim 8\text{ s}$ | Passage d'un flou léger à un bokeh prononcé, mimant l'hyper-focus cognitif. |
| **Western** | Horizon / Paysage | Focalisation (menace, immensité) | $\sim 12\text{ s}$ | Compression écrasante des plans lointains, l'espace devient une entité menaçante. |

**Comparaison des maîtres du cinéma (Synthèse)**
L'analyse doit aboutir à une comparaison des intentions, comme suggéré dans le chapitre :
- **L'approche de Steven Spielberg :** Le zoom lent est souvent utilisé pour créer de l'émerveillement ou de la terreur. Le resserrement de l'attention force le spectateur à partager le choc ou la fascination du personnage face à l'inconnu. La PDC réduite isole le sujet de son environnement pour amplifier l'émotion immédiate.
- **L'approche de Hou Hsiao-hsien :** Le zoom lent y est employé pour créer de la distance et de la mélancolie. Plutôt que d'envahir l'intimité du personnage, le zoom agit comme un regard qui se penche avec retenue sur la condition humaine, transformant le visage ou le paysage en un tableau contemplatif où le temps semble suspendu.

*Conclusion du corrigé :* Le zoom avant lent est bien un « caméléon émotionnel ». Sa maîtrise réside dans l'alignement parfait entre la physique de la lentille (focale, PDC, temps) et la psychologie du récit.

## Chapitre 8 — Zoom arrière révélateur : dévoiler le contexte

### Exercice 3 — Générer trois variations d'un prompt de zoom arrière révélateur

## Démarche attendue

L'exercice est ouvert : il s'agit de montrer que l'étudiant sait **orienter la tonalité émotionnelle** d'une même structure narrative (zoom arrière révélant une présence) en variant les paramètres descriptifs du prompt, tout en conservant lisiblement le principe de révélation. Une bonne réponse fournit trois prompts **clairement différenciés**, chacun mobilisant les leviers identifiés par le chapitre : lumière, couleurs, nature du second élément révélé, durée et courbe du mouvement.

## Exemple de réponse modèle

### Variation 1 — Menace

> « Plan poitrine d'un homme seul dans une pièce sombre aux murs de béton, 85 mm, f/2.8, lumière latérale froide et contrastée, teintes bleu-vert désaturées. Zoom arrière régulier sur 7 secondes jusqu'à 35 mm. À partir de la sixième seconde, une silhouette immobile d'un second personnage se dévoile dans l'encadrement d'une porte au fond, le visage dans l'ombre, posture rigide. Ambiance tendue, silence, style thriller cinématographique photoréaliste, 24 i/s. »

**Leviers mobilisés** : couleurs froides, lumière contrastée, second personnage menaçant (posture, invisibilité du visage), mouvement lent qui ménage une latence avant la révélation.

### Variation 2 — Mélancolie

> « Plan rapproché sur une femme assise près d'une fenêtre, 100 mm, lumière douce de fin d'après-midi, couleurs chaudes mais désaturées, grain pellicule subtil. Zoom arrière très lent sur 9 secondes jusqu'à 40 mm. Le cadre s'élargit et révèle, posé sur une chaise vide au fond de la pièce, un manteau d'homme et une photographie encadrée, comme un souvenir laissé là. Ambiance intimiste, silencieuse, style drame cinématographique doux. »

**Leviers mobilisés** : lumière douce, couleurs chaudes désaturées, révélation non d'un personnage mais d'**objets-souvenirs** (variante cohérente avec le prolongement demandé), durée étirée (9 s) pour une contemplation progressive.

### Variation 3 — Surprise joyeuse

> « Plan poitrine d'un enfant seul dans un salon, 85 mm, lumière vive et diffuse, couleurs saturées et chaudes. Zoom arrière légèrement accéléré en milieu de course sur 5 secondes jusqu'à 35 mm. Dans le dernier tiers du mouvement, un grand chien joyeux entre dans le cadre par la droite, suivi d'un ami adulte souriant qui ouvre les bras. Ambiance festive, style cinématographique lumineux, 24 i/s. »

**Leviers mobilisés** : lumière vive, couleurs saturées, courbe de mouvement plus incisive (accélération en milieu de course), révélation de personnages souriants, durée plus courte pour un effet de surprise dynamique.

## Critères d'une bonne réponse

1. **Différenciation émotionnelle effective** : un observateur non averti doit identifier sans ambiguïté la tonalité (menace / mélancolie / joie) à la seule lecture du prompt, avant même de voir la vidéo.
2. **Principe narratif préservé** : dans les trois cas, la structure reste *cadre initial serré → zoom arrière → élément nouveau révélé*. Si un prompt abandonne cette structure, il sort du sujet.
3. **Leviers identifiés et explicités** : le prompt mobilise au moins trois des leviers suivants — lumière (dure/douce, chaude/froide), palette de couleurs (saturées/désaturées), nature de l'élément révélé (personnage menaçant, objet-souvenir, être vivant joyeux), durée du mouvement (5 s vs 9 s), courbe (linéaire, accélérée, ralentie en fin), ambiance sonore implicite.
4. **Cohérence optique** : les plages de focales et les durées restent dans les ordres de grandeur du chapitre (85→35 mm, 100→40 mm, 5–9 s pour un personnage). Une variation qui proposerait un 200→16 mm en 2 s serait incohérente avec la lisibilité exigée.
5. **Précision technique** : le prompt mentionne la focale de départ, la focale d'arrivée, la durée, la courbe de mouvement et la nature de la révélation — c'est ce qui sépare un prompt opérationnel d'un prompt vague.

## Éléments du prompt ayant le plus d'impact sur la tonalité finale (ordre décroissant)

1. **Nature du second élément révélé** (personnage menaçant / objet-souvenir / être vivant joyeux) : c'est le levier narratif principal, celui qui détermine le sens de la révélation.
2. **Lumière** (froide contrastée / douce chaude / vive diffuse) : elle conditionne immédiatement le registre émotionnel perçu.
3. **Palette de couleurs** (désaturées froides / chaudes désaturées / saturées) : elle renforce la lumière et ancre la tonalité.
4. **Durée et courbe du mouvement** : un zoom lent (9 s) favorise la contemplation ou la mélancolie ; un zoom plus court (5 s) avec accélération favorise la surprise.
5. **Ambiance sonore implicite et détails de style** (grain pellicule, silence, etc.) : ils parachèvent la tonalité mais ne la déterminent pas seuls.

## Prolongement — Révélation d'un objet

Lorsque la révélation porte sur un **objet** (lettre, arme, photographie), la narration visuelle s'adapte de trois manières :

1. **Le cadre final doit être composé pour que l'objet soit lisible**, ce qui impose souvent un plan plus large ou un objet de taille significative. Une lettre posée au sol, par exemple, exige un angle plongant ou une focale finale assez courte (35–28 mm) pour que le texte ou la forme soit identifiable.
2. **La charge narrative se déplace du personnage à l'objet** : le spectateur doit comprendre, par la seule image, le lien entre le personnage et l'objet révélé. Le prompt doit donc renforcer les indices visuels (regard du personnage dirigé hors champ, main tendue vers l'objet, position significative dans le décor).
3. **La tonalité devient plus symbolique** : un objet porte une charge mémorielle ou dramatique différente d'un personnage — il évoque l'absence, la trace, la preuve. Les variations émotionnelles s'appuient alors davantage sur la lumière et la durée que sur l'expression d'un visage.

**Exemple de prompt (variation « objet — lettre »)** :

> « Plan poitrine d'une femme immobile près d'une table, 85 mm, lumière latérale douce, teintes sépia légères. Zoom arrière lent sur 8 secondes jusqu'à 35 mm. Le cadre s'élargit et révèle, posée sur la table au premier plan, une lettre ouverte à l'encre pâle, à côté d'une alliance. Ambiance mélancolique, silence, style drame intimiste, grain pellicule. »

On observe que la révélation n'est plus *qui est là* mais *ce qui s'est passé* : la narration bascule du spatial au temporel, ce qui rejoint la fonction de « révélation temporelle » décrite dans le chapitre.

## Chapitre 9 — Zoom avant brusque : choc et surprise

### Exercice 1 — Deux durées, un seul plan

## Démarche attendue

Cet exercice est une expérience de perception contrôlée. Vous devez tourner exactement deux fois le même plan, en ne variant **qu'un seul paramètre** : la durée du zoom.

### Préparation du tournage

1. **Choisir le cadrage de départ** : plan moyen ou plan américain à 50 mm, visage occupant environ un quart de la hauteur de l'image, décor identifiable.
2. **Choisir le cadrage d'arrivée** : gros plan à 135 mm, yeux dans le tiers supérieur, regard libre.
3. **Fixer tous les autres paramètres** : même lumière, même acteur, même position de caméra, même son d'ambiance, même déclencheur (un micro-mouvement de l'acteur).
4. **Tourner la version courte** : zoom de 50 à 135 mm en 0,5 seconde.
5. **Tourner la version longue** : même zoom, même amplitude, étiré à 2 secondes.

### Calculs théoriques

À 25 images par seconde, le nombre d'images pour chaque version est :

$$n_{\text{court}} = 0{,}5 \times 25 = 12{,}5 \approx 13 \text{ images}$$

$$n_{\text{long}} = 2 \times 25 = 50 \text{ images}$$

L'amplitude est identique dans les deux cas :

$$\Delta f = 135 - 50 = 85 \text{ mm}$$

La vitesse moyenne de changement de focale est :

$$v_{\text{court}} = \frac{85}{0{,}5} = 170 \text{ mm/s}$$

$$v_{\text{long}} = \frac{85}{2} = 42{,}5 \text{ mm/s}$$

Le rapport des vitesses est donc de $170 / 42{,}5 = 4$. La version courte zoome quatre fois plus vite que la version longue, bien que l'amplitude soit identique.

### Visionnage et observation

Regardez les deux plans à la suite, trois fois de préférence, en vous concentrant sur deux questions précises :

- **Version courte (0,5 s)** : à quelle image avez-vous « reçu » le choc ? Notez le numéro de l'image où la contraction du cadre vous a frappé, avant même que vous n'ayez eu le temps de l'analyser. Selon le chapitre, le choc pur se situe entre 0,3 et 0,5 seconde, soit entre 7 et 13 images. Vous devriez ressentir le choc autour de l'image 8 à 10.

- **Version longue (2 s)** : à quelle image avez-vous commencé à attendre la fin ? Notez le moment où le mouvement cesse d'être un événement pour devenir un processus. Selon le chapitre, au-delà de 1,5 seconde (soit 37 images), on quitte le territoire du zoom brusque. Vous devriez sentir l'attente s'installer autour de l'image 30 à 35, peut-être même avant.

### Exemple de notes attendues (cinq lignes maximum)

Voici un exemple de ce que pourrait donner une observation rigoureuse :

> Version 0,5 s : choc reçu à l'image 9, juste après le battement de paupière de l'acteur. Le visage s'est imposé avant que je comprenne pourquoi. Version 2 s : attente dès l'image 28, j'ai commencé à chercher ce qui allait se passer au lieu de recevoir ce qui arrivait. Le zoom est devenu une explication plutôt qu'une surprise. Conclusion : l'amplitude seule ne crée pas le choc ; c'est la vitesse à laquelle le monde se contracte qui décide si je suis spectateur ou victime.

### Erreurs fréquentes

- **Modifier la courbe entre les deux versions** : si vous utilisez une courbe en S écrasé pour la version courte et une courbe linéaire pour la version longue, vous comparez deux gestes différents, pas deux durées. Gardez la même forme de courbe, simplement étirée.
- **Oublier le temps de réception** : laissez 4 à 6 images de stabilité après l'arrivée du zoom dans les deux versions, sinon vous comparez un plan qui respire à un plan qui étouffe.
- **Changer le son entre les deux prises** : le son doit être identique pour isoler l'effet de la durée optique.
- **Regarder une seule fois** : la première vision est souvent parasitée par l'attention technique. C'est à la deuxième ou troisième que la sensation pure émerge.

### Ce que cet exercice vous apprend

Le chapitre formule la règle ainsi : **l'impact n'est pas une propriété de l'amplitude, mais une propriété de la vitesse de changement.** Un 50 → 135 mm en 0,5 seconde frappe ; le même trajet en 2 secondes installe. Ce n'est pas le même geste, même si les chiffres de départ et d'arrivée sont identiques. La vitesse angulaire perçue — la quantité de monde qui disparaît par seconde — est le vrai paramètre du choc optique.

### Exercice 3 — Lecture du cinéma d'action des années 70

## Démarche attendue

Cet exercice est un travail d'analyse et de mesure. Vous ne devez pas copier les films que vous regardez : vous devez les disséquer pour comprendre comment les réalisateurs de l'époque utilisaient le zoom brusque, et surtout comment ils l'évitaient.

### Choix des films

Sélectionnez deux ou trois films d'action américains des années 1970 accessibles légalement. Le chapitre ne cite volontairement aucun titre ni aucun réalisateur, pour vous laisser libre de vos découvertes. Cherchez des films où le zoom est un geste fréquent, pas exceptionnel. Les polars, les films de poursuite et les thrillers de cette période en regorgent.

### Construction de la table d'observations

Votre table doit contenir six à dix lignes, chacune correspondant à une occurrence précise de zoom brusque (ou d'évitement de zoom brusque). Voici les colonnes attendues :

| # | Film et réalisateur | Timestamp | Durée estimée | Amplitude approximative | Shake | Flash | Déclencheur | Son avant ou après | Commentaire |
|---|---|---|---|---|---|---|---|---|---|
| 1 | *Titre*, Réalisateur | 01:23:45 | 0,4 s | 50 → 135 mm | Non | Oui | Coup reçu | Son après (silence puis grave) | Zoom sur l'épaule, pas sur le visage |
| 2 | *Titre*, Réalisateur | 00:45:12 | 0,8 s | 35 → 85 mm | Oui | Non | Réaction | Son avant (réplique puis zoom) | Déclenchement décalé d'une image |
| … | … | … | … | … | … | … | … | … | … |

### Comment mesurer chaque paramètre

**Durée estimée** : comptez les images si votre lecteur le permet, ou estimez en secondes. Une seconde à 24 i/s correspond à 24 images. Un zoom brusque typique dure entre 0,3 et 1,5 seconde. Si vous tombez sur un mouvement de 2 secondes ou plus, ce n'est plus un zoom brusque au sens du chapitre : notez-le quand même, c'est peut-être un cas intéressant de limite floue.

**Amplitude approximative** : vous ne pouvez pas connaître la focale exacte sans accès aux notes de tournage, mais vous pouvez estimer le rapport de grossissement. Si le sujet double de taille, le rapport est d'environ 2. S'il triple, le rapport est d'environ 3. Convertissez ensuite en focales approximatives : un rapport de 2,7 correspond souvent à 50 → 135 mm ; un rapport de 1,7 correspond souvent à 50 → 85 mm.

**Shake** : observez si le cadre tremble avant ou pendant le zoom. Deux ou trois images de micro-secousse suffisent à compter comme shake.

**Flash** : repérez une ou deux images de surexposition, de blanc, ou de changement brutal de luminosité pendant le trajet du zoom.

**Déclencheur** : identifiez ce qui provoque le zoom. Le chapitre distingue trois usages principaux : la réaction (un personnage reçoit une information), le coup (un impact physique ou symbolique), la prise de conscience soudaine (un personnage comprend quelque chose). Notez aussi les cas où le déclencheur est moins clair : un changement de lumière, un son hors champ, un mouvement d'un autre personnage.

**Son avant ou après** : c'est une question cruciale. Le chapitre explique que si le zoom précède le son, on annonce ; s'il le suit, on atteint. Notez l'ordre précis, même s'il ne dure qu'une ou deux images.

### Exemple de table complète

Voici un exemple de ce à quoi pourrait ressembler une table de huit observations, tirée de films fictifs pour l'exercice :

| # | Film et réalisateur | Timestamp | Durée | Amplitude | Shake | Flash | Déclencheur | Son | Commentaire |
|---|---|---|---|---|---|---|---|---|---|
| 1 | *Film A*, Réal. X | 00:12:34 | 0,4 s | 50 → 135 mm | Non | Non | Réaction | Après | Zoom sur le regard, 2 images après le micro-recul |
| 2 | *Film A*, Réal. X | 00:34:56 | 0,6 s | 35 → 85 mm | Oui | Oui | Coup | Avant | Shake d'amorce, flash au milieu, son de verre brisé |
| 3 | *Film B*, Réal. Y | 01:05:22 | 0,9 s | 50 → 100 mm | Non | Non | Prise de conscience | Après | Courbe douce, pas de choc pur, très lisible |
| 4 | *Film B*, Réal. Y | 01:23:11 | 0,3 s | 70 → 200 mm | Oui | Non | Réaction | Simultané | Compression forte, micro-tremblement visible |
| 5 | *Film C*, Réal. Z | 00:45:03 | 1,2 s | 50 → 85 mm | Non | Non | Faux départ | Avant | Temps mort de 6 images avant le zoom |
| 6 | *Film C*, Réal. Z | 00:58:47 | — | — | — | — | Évitement | — | Cut serré au lieu du zoom, plus supportable |
| 7 | *Film A*, Réal. X | 01:12:09 | 0,5 s | 50 → 135 mm | Non | Oui | Coup | Après | Silence d'une demi-seconde avant le choc |
| 8 | *Film B*, Réal. Y | 01:34:28 | 0,7 s | 24 → 70 mm | Non | Non | Révélation | Avant | Grand angle vers serré, monde qui se referme |

### Paragraphe de synthèse

Votre paragraphe final doit répondre à deux questions : qu'avez-vous décidé d'imiter, et qu'avez-vous décidé de refuser ?

Voici un exemple de paragraphe modèle :

> J'ai décidé d'imiter le décalage d'une ou deux images entre le micro-mouvement de l'acteur et le départ du zoom, que j'ai observé à plusieurs reprises dans *Film A*. Ce léger retard donne l'impression que l'optique réagit au personnage plutôt que l'inverse, et cela rend le choc plus crédible. J'ai aussi retenu l'usage du faux départ — laisser le plan large immobile pendant une demi-seconde de trop avant de lancer le zoom — qui crée un contraste entre l'immobilité et la violence du trajet. En revanche, j'ai décidé de refuser l'empilement systématique du shake, du flash et du zoom dans le même plan, que j'ai vu dans *Film B* à plusieurs reprises. L'effet devient rapidement un tic, et le spectateur finit par anticiper le choc au lieu de le subir. Je préfère réserver le trio complet aux moments de vraie rupture narrative, et utiliser des versions plus sobres pour les réactions courantes.

### Critères d'une bonne réponse

- **Précision des mesures** : les durées et amplitudes sont estimées avec honnêteté, pas inventées. Si vous n'arrivez pas à évaluer une amplitude, notez « rapport ~2 » plutôt qu'une focale fictive.
- **Diversité des observations** : votre table ne contient pas que des zooms sur des visages. Vous avez repéré des zooms sur des objets, des mains, des portes, des épaules.
- **Attention aux évitements** : vous avez noté au moins un ou deux cas où le réalisateur aurait pu faire un zoom brusque et a choisi de ne pas le faire. Ce sont souvent les observations les plus instructives.
- **Réflexion sur le son** : vous avez systématiquement noté si le son précédait ou suivait le zoom, et vous avez réfléchi à ce que cela changeait dans votre perception.
- **Citation rigoureuse** : vous citez les titres et les réalisateurs, vous donnez les timestamps, mais vous ne reproduisez aucun extrait. Vous décrivez ce que vous avez vu.

### Erreurs fréquentes

- **Se contenter de décrire sans mesurer** : « le zoom est rapide » ne suffit pas. Donnez une durée en secondes ou en images.
- **Confondre zoom optique et recadrage numérique** : si le fond et le sujet grandissent ensemble sans que la perspective change, c'est un recadrage, pas un zoom. Le chapitre 3 explique la différence.
- **Oublier les évitements** : l'exercice demande explicitement de repérer les cas où le réalisateur évite le zoom brusque. Ce sont souvent les plus riches d'enseignement.
- **Copier au lieu d'analyser** : l'objectif n'est pas de reproduire les plans que vous avez vus, mais de comprendre pourquoi ils fonctionnent ou pourquoi ils échouent.
- **Inventer des références** : ne citez que des films que vous avez réellement visionnés. Le chapitre ne donne volontairement aucun titre pour vous laisser faire vos propres découvertes.

### Ce que cet exercice vous apprend

Le cinéma d'action des années 1970 a popularisé le zoom brusque, mais il en a aussi montré les limites. En mesurant précisément les occurrences, vous découvrez que les meilleurs réalisateurs ne l'utilisent pas partout : ils le réservent aux moments où le choc optique apporte quelque chose que le montage ou le jeu ne peuvent pas donner. Vous découvrez aussi que l'ordre entre le son et l'image change tout : un zoom qui précède le son annonce, un zoom qui suit le son atteint. Ces subtilités ne s'apprennent pas dans un manuel : elles s'observent, image par image, dans des films qui ont déjà fait leurs preuves.

## Chapitre 10 — Zoom pulsé : respiration optique

### Exercice 1 — Exercice 1 — Trente secondes sur le souffle de l'acteur

## Exercice 1 — Trente secondes sur le souffle de l'acteur

### 1. Données et conversions de base

On reprend strictement les valeurs de l'énoncé et du chapitre :

- Focale centrale : $f_0 = 85\,\text{mm}$
- Amplitude : $\Delta f = \pm 6\,\text{mm}$, donc fenêtre $[79\,;\,91]\,\text{mm}$
- Amplitude relative : $\dfrac{6}{85} \approx 0{,}071 = 7{,}1\,\%$, bien dans la bande de 5 à 12 % recommandée par le chapitre pour un plan rapproché.
- Fréquence : $f = 0{,}25\,\text{Hz}$
- Période (cycle complet aller-retour) : $T = \dfrac{1}{f} = \dfrac{1}{0{,}25} = 4\,\text{s}$
- Durée du plan : $30\,\text{s}$, soit $N = \dfrac{30}{4} = 7{,}5$ cycles.

### 2. Cycle respiratoire de l'acteur et unisson de période

L'acteur effectue : inspiration de $2\,\text{s}$ + expiration de $2\,\text{s}$. Son **cycle respiratoire complet** vaut donc $2 + 2 = 4\,\text{s}$.

On constate que le cycle respiratoire de l'acteur ($4\,\text{s}$) est **exactement égal** à la période $T$ de la pulsation optique ($4\,\text{s}$). Il y a unisson de période : un cycle de focale = un cycle de souffle.

Attention à la terminologie du chapitre : le mot **battement** y désigne le demi-cycle ($T/2 = 2\,\text{s}$), c'est-à-dire une phase (inspiration seule ou expiration seule). Le « battement » de $2\,\text{s}$ n'est donc pas le cycle respiratoire complet, il n'en est que la moitié. L'unisson porte bien sur $T = 4\,\text{s}$, pas sur $T/2$.

### 3. Décalage de phase : position des pics et des creux

Le chapitre recommande un retard de la caméra sur le souffle de l'acteur de 100 à 200 ms. L'énoncé fixe $\tau = 150\,\text{ms} = 0{,}15\,\text{s}$.

Avec la **convention A** (inspiration = zoom avant) :

- L'acteur commence une inspiration à $t = 0\,\text{s}$ ; elle se termine à $t = 2\,\text{s}$.
- L'expiration se termine à $t = 4\,\text{s}$, puis le cycle recommence.
- La caméra étant en retard de $0{,}15\,\text{s}$, **le pic de focale (fin d'inspiration, $f_{\max} = 91\,\text{mm}$) arrive à $t = 2{,}15\,\text{s}$**, et **le creux (fin d'expiration, $f_{\min} = 79\,\text{mm}$) arrive à $t = 4{,}15\,\text{s}$**, puis $6{,}15\,\text{s}$, $8{,}15\,\text{s}$, etc.

La formule exacte de la focale en fonction du temps est une sinusoïde décalée :

$$f(t) = 85 - 6\,\cos\!\left(\frac{2\pi}{4}(t - 0{,}15)\right) = 85 - 6\,\cos\!\left(\frac{\pi}{2}(t - 0{,}15)\right)$$

Vérification :
- $t = 0{,}15\,\text{s}$ : $\cos(0) = 1 \Rightarrow f = 85 - 6 = 79\,\text{mm}$ (creux) ✓
- $t = 2{,}15\,\text{s}$ : $\cos(\pi) = -1 \Rightarrow f = 85 + 6 = 91\,\text{mm}$ (pic) ✓
- $t = 4{,}15\,\text{s}$ : $\cos(2\pi) = 1 \Rightarrow f = 79\,\text{mm}$ (creux) ✓

Le pic de focale ne se produit donc **ni au milieu de l'inspiration** (ce serait $t = 1\,\text{s}$), **ni à $1{,}15\,\text{s}$** : il se produit bien **à la fin de l'inspiration, décalée de $0{,}15\,\text{s}$**, c'est-à-dire à $2{,}15\,\text{s}$. Toute formulation du type « la focale cadre exactement la fin du souffle » sans mention du retard de $150\,\text{ms}$ est incorrecte.

### 4. Perception : pourquoi « après huit secondes, c'est normal »

Le chapitre énonce deux règles :

- une pulsation ne « prend » que si elle a le temps de se répéter **au moins trois fois** ;
- en dessous de huit secondes, mieux vaut renoncer à la pulsation.

À $0{,}25\,\text{Hz}$, trois cycles durent $3 \times 4 = 12\,\text{s}$. Il est donc parfaitement normal que le spectateur (et l'opérateur au visionnage) ne perçoive consciemment la pulsation qu'entre $8\,\text{s}$ et $12\,\text{s}$ : avant, le motif n'est pas encore installé. Ce délai est une propriété structurelle du procédé, pas un défaut.

### 5. Si on ne perçoit jamais : attention à ne pas sortir de la bande

L'énoncé propose de « doubler l'amplitude, pas la fréquence ». Si l'on passe de $\pm 6\,\text{mm}$ à $\pm 12\,\text{mm}$ sur $85\,\text{mm}$ :

$$\frac{12}{85} \approx 0{,}141 = 14{,}1\,\%$$

Or la bande visée par le chapitre est **5 à 12 %**. À 14 %, on sort de la respiration optique pour entrer dans un véritable travelling optique aller-retour — l'arrière-plan commence à « multiplier » le décor derrière l'acteur, comme le chapitre le met en garde. Avant de doubler l'amplitude, il faut donc :

1. vérifier d'abord que la courbe est bien sinusoïdale (et non cubique, qui « claque ») ;
2. vérifier qu'on ne confond pas cycle et battement (erreur fréquente du chapitre) ;
3. si vraiment il faut monter, viser d'abord $\pm 9\,\text{mm}$ ($\approx 10{,}6\,\%$) plutôt que $\pm 12\,\text{mm}$ ;
4. ne **pas** augmenter la fréquence : à $0{,}25\,\text{Hz}$ on est dans le registre « calme mais habité » ; monter à $0{,}5\,\text{Hz}$ changerait radicalement l'état (on passerait à un personnage au bord de la trépidation, registre « traqué ») et trahirait l'intention.

### 6. Les deux conventions : oppression vs apaisement

Le chapitre tranche explicitement :

- **Convention A — inspiration = zoom avant** : « l'air ne suffit pas, le regard se resserre malgré lui ». Émotion produite : **oppression**, intériorité anxieuse, resserrement.
- **Convention B — inspiration = zoom arrière** : « l'expiration ouvre le cadre, et le personnage réintègre la pièce ». Émotion produite : **apaisement**, ouverture, réintégration du monde.

Les deux prises ne sont donc **pas interchangeables** : elles racontent deux états intérieurs opposés. Le chapitre recommande de les conserver toutes deux et de les choisir en fonction de l'état du personnage, non par essai-erreur au montage.

### 7. Résultat final attendu

- $7{,}5$ cycles sinusoïdaux sur $30\,\text{s}$, dans la fenêtre $[79\,;\,91]\,\text{mm}$.
- Pics de focale à $t = 2{,}15\,;\, 6{,}15\,;\, 10{,}15\,;\, 14{,}15\,;\, 18{,}15\,;\, 22{,}15\,;\, 26{,}15\,\text{s}$.
- Creux à $t = 0{,}15\,;\, 4{,}15\,;\, 8{,}15\,;\, 12{,}15\,;\, 16{,}15\,;\, 20{,}15\,;\, 24{,}15\,;\, 28{,}15\,\text{s}$.
- Perception consciente entre $8$ et $12\,\text{s}$.
- Prise A = oppression ; prise B = apaisement.
- Si invisibilité persistante : augmenter prudemment l'amplitude sans dépasser $\approx 10\,\%$ (soit $\pm 8{,}5\,\text{mm}$ sur $85\,\text{mm}$), et surtout ne pas toucher à la fréquence.

### Exercice 2 — Vidéo IA : prompt de zoom pulsé et contrôle de régularité

## Corrigé détaillé — Exercice 2

### 1. Analyse du prompt — pourquoi chaque mot compte

Le prompt proposé se décompose en sept contraintes indépendantes, chacune adressant un défaut connu des modèles de génération vidéo :

| Fragment du prompt | Contrainte adressée | Défaut évité |
|---|---|---|
| « plan rapproché, visage immobile au centre » | Sujet et cadre fixes | Recadrage automatique, travelling caché |
| « zoom avant et arrière très léger et continu » | Type de mouvement | Zoom brusque, saccades |
| « oscillation régulière d'environ trois secondes par cycle aller-retour » | Période explicite | Dérive de fréquence |
| « amplitude faible » | Échelle du mouvement | Zoom complet déguisé en pulsation |
| « sujet parfaitement stable » | Sujet | Micro-mouvements du visage interprétés comme du jeu |
| « pas de travelling, pas de recadrage » | Négation de mouvements parasites | Compensation automatique du cadre |
| « arrière-plan qui se resserre et se détend doucement » | Signature optique du zoom | Flou constant qui trahirait un simple recadrage numérique |

La **négation ajoutée** (« pas de battement de paupières exagéré, pas de tremblement de caméra, pas de changement de taille cumulé d'un cycle à l'autre ») cible trois artefacts spécifiques : le *blink* amplifié par le modèle, le *shaky cam* involontaire, et surtout la **dérive d'amplitude** — ce défaut où le modèle interprète la pulsation comme un zoom avant progressif entrecoupé de « ratés ».

### 2. Valeurs théoriques attendues sur la vidéo générée

- **Durée totale** : $t_{\text{tot}} = 12\ \text{s}$.
- **Période** : $T = 3\ \text{s}$, donc fréquence $f_p = \dfrac{1}{3} \approx 0{,}333\ \text{Hz}$, dans la plage du chapitre (0,2 à 0,5 Hz).
- **Nombre de cycles** : $N = \dfrac{12}{3} = 4$ cycles complets.
- **Amplitude relative** : non précisée dans le prompt, mais « faible » suggère 5 à 10 % de la focale apparente.

### 3. Protocole de mesure — la démarche attendue

On ne se fie **jamais** à l'impression visuelle : l'œil humain est très mauvais pour juger de la régularité d'une oscillation lente. Voici la démarche.

**Étape 1 — Échantillonnage.** Exportez la vidéo et relevez une image toutes les dix images. Si la cadence est $c$ images par seconde, l'intervalle temporel entre deux mesures est :

$$\Delta t = \dfrac{10}{c}.$$

À $c = 24\ \text{fps}$, $\Delta t \approx 0{,}417\ \text{s}$, ce qui donne environ 7 points par cycle de 3 s — suffisant pour reconstituer une sinusoïde. À $c = 25\ \text{fps}$, $\Delta t = 0{,}4\ \text{s}$, soit 7,5 points par cycle.

**Étape 2 — Mesure d'un repère fixe.** Choisissez un repère anatomique ou architectural **dans le plan du sujet** : largeur d'un œil, distance entre les deux pupilles, hauteur d'une oreille, montant d'une fenêtre dans le même plan que le visage. Mesurez cette distance en pixels sur chaque image échantillonnée. Notez $m_k$ la mesure à l'image $k$.

**Étape 3 — Courbe.** Reportez $m_k$ en fonction du temps $t_k = k \cdot \Delta t$. Vous devez obtenir une courbe de la forme :

$$m(t) = m_0 + A \cdot \sin\!\left(\dfrac{2\pi}{T}\,t + \varphi\right)$$

avec :
- $m_0$ : valeur moyenne du repère (largeur moyenne de l'œil, par exemple),
- $A$ : amplitude en pixels,
- $T = 3\ \text{s}$ : période,
- $\varphi$ : phase à l'origine.

### 4. Critères de réussite — ce qu'on doit observer

Une vidéo acceptable satisfait **simultanément** les quatre critères suivants :

1. **Amplitude constante d'un cycle à l'autre** : si on note $A_1$ l'amplitude du cycle 1 et $A_4$ celle du cycle 4, on doit avoir

$$\dfrac{|A_4 - A_1|}{A_1} \leq 0{,}10.$$

Au-delà de 10 % de dérive, la pulsation est ratée.

2. **Période constante** : les quatre pics successifs doivent être espacés de $T = 3\ \text{s}$ à $\pm 0{,}1\ \text{s}$ près.

3. **Pas de dérive de la moyenne** : $m_0$ doit rester stable. Si la moyenne monte d'un cycle à l'autre, c'est que le modèle a ajouté un zoom avant progressif par-dessus la pulsation.

4. **Courbe lisse** : pas de « marche » ni de plateau aux extrémités. Une courbe en trapèze ou en dents de scie trahit une interpolation linéaire ou cubique — on veut une sinusoïde.

### 5. Diagnostic des échecs et corrections

**Cas A — La courbe « monte » d'un cycle sur l'autre.** Le modèle a interprété la pulsation comme un zoom avant avec ratés de retour. Correction du prompt : ajouter explicitement **« retour exact à la taille de départ à chaque cycle »** ou **« oscillation strictement périodique sans accumulation »**. Régénérer.

**Cas B — Courbe irrégulière mais sans dérive.** Le modèle a produit une pulsation de période variable. C'est souvent une affaire de tirage aléatoire. Correction : **changer de graine** (*seed*) et régénérer. La régularité mécanique est rarement obtenue du premier coup.

**Cas C — Amplitude quasi nulle.** Le modèle a ignoré la contrainte « oscillation ». Correction : remplacer « amplitude faible » par une estimation chiffrée, par exemple **« variation de taille du visage de ±6 % autour de la valeur initiale »**.

**Cas D — Tremblement superposé.** Un *shaky cam* haute fréquence se superpose à la pulsation. Correction : renforcer la négation — **« caméra parfaitement fixe sur trépied, aucun mouvement de caméra, aucune vibration »**.

**Cas E — Sujet qui bouge.** L'acteur généré cligne, sourit, tourne la tête. Correction : ajouter **« visage parfaitement immobile, aucune expression changeante, yeux ouverts et fixes »**.

### 6. Résultat final attendu

Une vidéo de 12 secondes dont la courbe de mesure présente :
- **4 cycles** de période $T = 3 \pm 0{,}1\ \text{s}$,
- une amplitude relative stable à $\pm 10\ \%$ près sur toute la durée,
- une forme sinusoïdale lisse,
- aucune dérive de la moyenne,
- aucun mouvement parasite du sujet ni de la caméra.

Si vous obtenez cela, votre prompt est validé et réutilisable. Sinon, itérer en modifiant **une seule contrainte à la fois** pour identifier celle que le modèle n'a pas comprise.

### Exercice 3 — Exercice 3 — Pulsation optique contre pulsation de luminosité

## Exercice 3 — Pulsation optique contre pulsation de luminosité

### 1. Paramètres communs aux trois prises

- Durée du plan : $20\,\text{s}$
- Fréquence : $f = 0{,}25\,\text{Hz}$ (dans la plage $0{,}2$–$0{,}5\,\text{Hz}$ du chapitre)
- Période : $T = \dfrac{1}{0{,}25} = 4\,\text{s}$
- Nombre de cycles : $N = \dfrac{20}{4} = 5$ cycles complets.

La fréquence est fixée à $0{,}25\,\text{Hz}$ pour **les trois prises** A, B et C. Elle ne peut donc pas être invoquée comme cause d'un échec de l'exercice : si les trois prises donnent la même impression, la cause est ailleurs (amplitude, décalage, lecture).

### 2. Prise A — Pulsation optique seule

- Focale centrale : $85\,\text{mm}$
- Amplitude : $\pm 8\,\text{mm}$, fenêtre $[77\,;\,93]\,\text{mm}$
- Amplitude relative : $\dfrac{8}{85} \approx 0{,}094 = 9{,}4\,\%$ (dans la bande 5–12 %).

Formule :

$$f_A(t) = 85 + 8\,\sin\!\left(\frac{2\pi}{4}\,t\right) = 85 + 8\,\sin\!\left(\frac{\pi}{2}\,t\right)$$

Cette prise mobilise uniquement l'échelle du cadre. Le chapitre associe cette variation à **un corps** : l'œil lit une respiration, c'est-à-dire un être vivant derrière l'image.

### 3. Prise B — Lumière pulsée seule, amplitude d'un demi-diaphragme

L'énoncé fixe une amplitude de $\pm 0{,}5\,\text{IL}$ autour de l'exposition correcte $E_0$. Rappel : un indice de lumination (IL) correspond à un facteur 2 d'éclairement. L'éclairement suit donc une loi exponentielle de base 2 :

$$E_B(t) = E_0 \cdot 2^{\,0{,}5\,\sin\!\left(\frac{2\pi}{4}\,t\right)}$$

Valeurs extrêmes :

- Pic lumineux : $E_{\max} = E_0 \cdot 2^{+0{,}5} = E_0\,\sqrt{2} \approx 1{,}414\,E_0$, soit $+41\,\%$.
- Creux lumineux : $E_{\min} = E_0 \cdot 2^{-0{,}5} = \dfrac{E_0}{\sqrt{2}} \approx 0{,}707\,E_0$, soit $-29\,\%$.

**Attention à l'erreur fréquente** : on est parfois tenté d'écrire $\sqrt{\sqrt{2}} \approx 1{,}19$, mais cela correspondrait à $\pm 0{,}25\,\text{IL}$ (un quart de diaphragme), et non à un demi-diaphragme. La bonne racine est $\sqrt{2} \approx 1{,}414$. L'asymétrie $+41\,\%$ / $-29\,\%$ est normale : elle vient de la non-linéarité de l'échelle en IL.

Le chapitre associe une lumière qui respire à **une source instable** (bougie, néon, conscience qui vacille), pas à un corps.

### 4. Prise C — Les deux combinées, décalées d'un quart de cycle

Le quart de cycle vaut :

$$\frac{T}{4} = \frac{4}{4} = 1\,\text{s}$$

Le chapitre recommande que **la lumière pique au moment où la focale traverse son centre**. Concrètement, on décale la sinusoïde de lumière d'un quart de cycle par rapport à celle de la focale :

$$E_C(t) = E_0 \cdot 2^{\,0{,}5\,\sin\!\left(\frac{\pi}{2}\,t + \frac{\pi}{2}\right)} = E_0 \cdot 2^{\,0{,}5\,\cos\!\left(\frac{\pi}{2}\,t\right)}$$

Ainsi, à $t = 0\,\text{s}$, la focale est à $85\,\text{mm}$ (centre, vitesse maximale) et la lumière est à son pic ($+0{,}5\,\text{IL}$). À $t = 1\,\text{s}$, la focale est à son maximum ($93\,\text{mm}$, vitesse nulle) et la lumière repasse par $E_0$. Le chapitre écrit que, dans cette configuration, « l'image semble alors penser en rythme ».

### 5. Lecture et diagnostic des trois prises

Le protocole impose de visionner A, B, C **séparément** et d'associer un mot à chaque prise avant de comparer. Les étiquettes attendues, cohérentes avec le chapitre, sont :

- **A** : « vivant » — l'échelle qui oscille évoque un souffle, donc un corps.
- **B** : « instable » — la lumière qui ondule évoque une source défaillante.
- **C** : « habité » — la combinaison décalée produit une image qui « pense ».

Si A et B reçoivent la même étiquette, deux causes sont possibles, et **seulement deux** :

1. **La pulsation de lumière est trop faible** pour être lue (amplitude IL insuffisante, ou compression du médium qui écrase les basses lumières). Remède : passer à $\pm 0{,}7\,\text{IL}$ ou $\pm 1\,\text{IL}$.
2. **La pulsation optique est trop forte** et empiète sur le territoire de la lumière. Remède : descendre à $\pm 5\,\text{mm}$, soit $\dfrac{5}{85} \approx 5{,}9\,\%$, valeur minimale de la bande recommandée.

La fréquence de $0{,}25\,\text{Hz}$ n'est **pas** en cause, puisqu'elle est commune aux trois prises et se situe dans la plage de travail.

### 6. Objectif pédagogique de l'exercice

Il ne s'agit pas de choisir une technique contre l'autre, mais d'apprendre à **distinguer** ce qui, dans l'image, relève du corps (focale) et de la source (lumière). Une fois cette distinction acquise, on peut combiner les deux à dessein — en particulier le décalage d'un quart de cycle — pour obtenir une image qui respire **et** qui pense, ce que le chapitre présente comme le « vrai luxe » de la technique.

### 7. Résultat final attendu

- 5 cycles sinusoïdaux de $4\,\text{s}$ sur $20\,\text{s}$, à $0{,}25\,\text{Hz}$, pour les trois prises.
- Prise A : $85 \pm 8\,\text{mm}$ ($9{,}4\,\%$), sans variation de lumière.
- Prise B : $E_0 \cdot 2^{\pm 0{,}5}$, soit $[0{,}707\,E_0\,;\,1{,}414\,E_0]$, focale fixe.
- Prise C : les deux, avec pic de lumière calé sur le passage par $85\,\text{mm}$ (décalage de $1\,\text{s}$).
- Étiquettes attendues : A = « vivant », B = « instable », C = « habité ».
- En cas d'échec du diagnostic : agir sur l'amplitude (lumière ou optique), jamais sur la fréquence.

## Chapitre 11 — Zoom et profondeur de champ : isolation progressive

### Exercice 1 — Zoom 50 → 100 mm à f/2.8 constant : observer l'évolution du bokeh

## Corrigé détaillé

### 1. Ce que l'on cherche à vérifier

L'exercice vise à rendre *visible* la loi fondamentale du chapitre : à distance et à nombre d'ouverture constants, la profondeur de champ varie en $1/f^{2}$, et le diamètre du disque de flou d'un point hors du plan de netteté varie approximativement comme $f$ (donc il est multiplié par le rapport de zoom). On vérifie aussi que l'exposition, elle, ne bouge pas, parce que le *nombre* d'ouverture $N$ est maintenu.

### 2. Préparation et réglages attendus

- Capteur plein format, cercle de confusion admis $c = 0{,}03\,\text{mm}$.
- Sujet (visage) à $D = 2{,}5\,\text{m}$, réflecteur ou source ponctuelle à $D_{b} = 5\,\text{m}$, légèrement hors axe pour ne pas masquer le sujet.
- Focale de départ $f_{1} = 50\,\text{mm}$, ouverture $N = 2{,}8$, mise au point verrouillée sur l'œil, autofocus coupé.
- Trépied ou appui ferme : la caméra ne recule pas, sinon on change de perspective (chapitre 13) et on sort du cadre de l'exercice.

### 3. Valeurs théoriques à retrouver

**Profondeur de champ** (approximation $D \ll H$) :

$$\text{PdC} \approx \frac{2\,N\,c\,D^{2}}{f^{2}}$$

- À $50\,\text{mm}$, $f/2{,}8$, $D = 2{,}5\,\text{m}$ : $\text{PdC} \approx 41\,\text{cm}$ (de $2{,}31\,\text{m}$ à $2{,}72\,\text{m}$).
- À $100\,\text{mm}$, $f/2{,}8$, $D = 2{,}5\,\text{m}$ : $\text{PdC} \approx 10\,\text{cm}$ (de $2{,}45\,\text{m}$ à $2{,}55\,\text{m}$).

Le rapport vaut bien $\approx 4$, conformément à $(100/50)^{2} = 4$.

**Diamètre du disque de flou** du réflecteur à $5\,\text{m}$ :

- À $50\,\text{mm}$ $f/2{,}8$ : environ $0{,}18\,\text{mm}$ sur le capteur.
- À $100\,\text{mm}$ $f/2{,}8$ : environ $0{,}74\,\text{mm}$ sur le capteur.

Rapport mesurable sur capture d'écran : $0{,}74 / 0{,}18 \approx 4{,}1$. On attend donc un facteur **proche de quatre**, pas de deux.

**Ouverture physique** (pupille d'entrée) :

$$d = \frac{f}{N}$$

- $d_{1} = 50 / 2{,}8 \approx 17{,}9\,\text{mm}$
- $d_{2} = 100 / 2{,}8 \approx 35{,}7\,\text{mm}$

Le trou a bien doublé de diamètre : c'est la cause physique de l'agrandissement des disques.

### 4. Démarche d'observation, image par image

1. Exporter le plan et l'ouvrir dans un lecteur image par image.
2. Repérer l'instant $t^{*}$ où le réflecteur cesse d'être identifiable comme objet (contours, forme) pour devenir un disque lumineux sans détail. C'est le moment où le diamètre du disque dépasse le seuil de résolution perceptuelle (de l'ordre de quelques pixels sur un capteur moderne).
3. Mesurer le diamètre du disque en début et en fin de zoom sur une capture à taille d'affichage constante (ne pas changer le zoom de l'interface de lecture, sinon la mesure est fausse).
4. Vérifier l'exposition : l'histogramme du plan ne doit pas se déplacer. Si $N$ est constant et que l'éclairage ne change pas, la luminosité moyenne est stable. Un pompage trahit soit un iris automatique, soit un réglage ISO auto.

### 5. Flou *mesuré* vs flou *perçu*

C'est le point pédagogique central. Le disque de flou quadruple en diamètre sur le capteur, mais le sujet a lui aussi doublé de taille dans le cadre (rapport de focale $100/50 = 2$). Rapporté à la taille du sujet, le flou perçu est donc multiplié par :

$$\frac{4}{2} = 2$$

À l'œil, en lecture à vitesse réelle, l'arrière-plan semble *deux fois* plus flou, pas quatre. C'est exactement ce que le chapitre annonce : un quadruplement brut donnerait une image illisible, le rapport 2 correspond à une isolation naturelle et lisible.

### 6. Pièges fréquents

- **Mesurer sur un recadrage** : si on zoome dans l'image pour mesurer, il faut appliquer le même facteur de recadrage aux deux captures, sinon le rapport est faux.
- **Laisser l'autofocus recalculer** : un AF qui chasse pendant le zoom modifie $D$ et brouille la mesure.
- **Fermer l'iris « pour garder du détail »** dans le fond : on sort du protocole, on détruit l'effet.
- **Reculer la caméra** pour recadrer : on change alors la perspective, pas seulement la focale — on n'est plus dans l'exercice.
- **Confondre exposition et flou** : un disque plus grand est *moins lumineux* par unité de surface (même énergie, surface plus grande). Ce n'est pas une baisse d'exposition, c'est une redistribution.

### 7. Résultat final attendu

- Rapport des diamètres de disque mesuré : **$\approx 4$**.
- Rapport de profondeur de champ : **$\approx 1/4$** (de 41 cm à 10 cm).
- Flou perçu à vitesse réelle : **$\times 2$**.
- Exposition : **stable** (histogramme invariant).
- Sens inverse (100 → 50 mm) : les disques rétrécissent en cascade et les détails du fond réapparaissent progressivement — symétrie parfaite du phénomène.

### Exercice 3 — Générer une vidéo IA avec évolution explicite de la profondeur de champ

## Corrigé détaillé

### 1. Objectif de l'exercice

Il ne s'agit pas d'obtenir *une* belle image, mais de comprendre comment un modèle de génération interprète — ou trahit — une trajectoire optique décrite précisément. La méthode imposée (graine fixe, un seul paramètre modifié à la fois) est celle d'un atelier, pas d'une loterie.

### 2. Structure de prompt attendue (réponse modèle)

**Prompt positif** :

> Plan fixe, caméra à hauteur de visage, distance au sujet constante. À $0\,\text{s}$, focale $50\,\text{mm}$, ouverture $f/2{,}8$ : le visage est net, l'arrière-plan est modérément flou. Entre $0$ et $5\,\text{s}$, la focale passe de $50$ à $100\,\text{mm}$ par un véritable zoom optique, l'ouverture reste $f/2{,}8$, la mise au point reste verrouillée sur les yeux. La profondeur de champ se réduit progressivement : les détails du mur derrière l'épaule s'effacent en cascade, les reflets flous grandissent régulièrement, sans coupure ni changement d'exposition. À $5\,\text{s}$, seul le visage est net. Mouvement continu, sans à-coup, sans flou de bougé sur le sujet.

**Prompt négatif** :

> Pas de recadrage numérique, pas de crop, pas de flou global, pas de perte de netteté sur le visage, pas de changement de lumière, pas de coupe, pas de morphing des traits, pas de reflets qui apparaissent ou disparaissent brutalement.

### 3. Protocole de variation

On fixe une graine (*seed*) et on ne la change qu'entre deux séries complètes. Trois essais, chacun ne modifiant qu'un paramètre :

| Essai | Paramètre modifié | Exemple de variation |
|---|---|---|
| 1 | Durée du mouvement | « entre $0$ et $3\,\text{s}$ » au lieu de $5\,\text{s}$ |
| 2 | Ouverture de départ | $f/4$ au lieu de $f/2{,}8$ (départ plus fermé) |
| 3 | Formulation sur la forme des reflets | « disques circulaires réguliers » au lieu de « reflets flous » |

### 4. Grille d'observation (trois questions par essai)

Pour chaque essai, répondre explicitement :

1. **Le sujet reste-t-il net du début à la fin ?**
   - *Bonne réponse* : oui, netteté constante sur les yeux, aucun passage mou.
   - *Défaut typique* : le modèle applique le flou à toute l'image, ou fait osciller la netteté en fin de plan comme s'il hésitait.
   - *Correction* : séparer explicitement « visage net » et « fond flou » dans deux phrases distinctes.

2. **Les disques flous grandissent-ils de façon continue ?**
   - *Bonne réponse* : croissance régulière, pas de saut de taille d'une frame à l'autre.
   - *Défaut typique* : un reflet change brutalement de diamètre ou de position — artefact de génération, pas un style.
   - *Correction* : ajouter « forme cohérente d'une image à l'autre » et réduire l'amplitude du mouvement.

3. **Le fond s'efface-t-il en cascade ou d'un bloc ?**
   - *Bonne réponse* : les détails disparaissent les uns après les autres (mur, rideau, contours), conformément à la réduction progressive de la PdC.
   - *Défaut typique* : un voile uniforme recouvre l'arrière-plan, comme un flou global appliqué en post.
   - *Correction* : reformuler « profondeur de champ réduite » en « les détails du mur derrière l'épaule s'effacent en cascade ».

### 5. Critères d'une bonne réponse à l'exercice

Une copie satisfaisante contient :

- Les trois prompts effectivement utilisés, avec la différence entre eux clairement identifiée (une seule variable à la fois).
- La graine, identique sur les trois essais.
- Pour chaque essai, les trois observations demandées, formulées en phrases complètes (pas juste « oui/non »).
- Au moins une réécriture corrective quand le modèle a produit un défaut identifiable.
- Une comparaison finale avec le plan réel de l'exercice 1.

### 6. Comparaison avec le plan réel (exercice 1) — éléments attendus

La différence entre la génération et le plan réel n'est **pas** un défaut de l'un ou de l'autre. Le chapitre le formule explicitement : ce sont deux manières très différentes de fabriquer le même parcours optique.

Points de comparaison pertinents :

- **Cohérence temporelle des disques** : en réel, un disque de bokeh est un objet optique stable (même forme, même position relative au sujet, sauf déplacement latéral). En IA, la cohérence image par image est le défaut le plus fréquent.
- **Évolution de la luminosité des disques** : en réel, un disque plus grand est *moins lumineux* par unité de surface (redistribution de l'énergie). Les modèles ont tendance à conserver l'éclat, ce qui trahit l'effet.
- **Exposition globale** : en réel, à $N$ constant, elle est strictement stable. En IA, un « flou plus prononcé » s'accompagne parfois d'un assombrissement ou d'un éclaircissement du fond — c'est un artefact.
- **Nature du flou** : en réel, le flou d'arrière-plan est un cercle de défocus physiquement calculable ; en IA, c'est souvent un flou gaussien ou un voile, sans géométrie de disque.

### 7. Exemple de conclusion modèle

> Le plan réel montre une transition optique continue, avec des disques de bokeh stables en forme et cohérents d'une frame à l'autre ; l'exposition ne bouge pas. La génération produit une *impression* d'isolation convaincante à vitesse réelle, mais révèle, image par image, des sauts de forme sur les reflets et une tendance à appliquer le flou globalement plutôt que sélectivement. Ce n'est pas un échec du modèle : c'est la signature d'une fabrication par synthèse, là où le plan réel est la trace d'un parcours optique physique. Pour un plan court et contemplatif, la génération suffit ; pour un plan où les reflets sont des partenaires du mouvement, le tournage réel reste plus fiable.

### 8. Pièges à éviter

- **Changer la graine entre deux essais** : on ne sait plus ce qui vient du prompt et ce qui vient de l'initialisation.
- **Modifier plusieurs paramètres à la fois** : impossible d'attribuer un effet à une cause.
- **Copier-coller le prompt du chapitre sans l'adapter** : l'exercice demande de reprendre la *structure*, pas le texte.
- **Juger sur une seule génération** : un modèle est stochastique ; il faut au moins deux ou trois tirages à graine identique pour évaluer la stabilité d'un réglage.
- **Confondre flou d'arrière-plan et flou global** : si toute l'image s'adoucit, le prompt n'a pas été compris — il faut réécrire en séparant explicitement sujet et fond.

## Chapitre 12 — Zoom et déformation des visages

### Exercice 2 — Tourner un zoom continu de 24 à 135 mm en reculant pour garder la taille du visage

**Objectif :** Maîtriser le zoom compensé (dolly zoom) sur un visage et comprendre son impact émotionnel.

**Préparation et blocking :**
- Le sujet doit être parfaitement immobile (idéalement assis, tête calée si nécessaire).
- Tracer un cadre de référence au feutre effaçable sur le moniteur. La hauteur de la tête doit rester à l'intérieur de ce cadre avec une tolérance de $5\,\%$.
- Marquer au sol les positions du chariot (slider/dolly) correspondant aux distances théoriques pour conserver la taille du sujet. La taille de l'image sur le capteur est proportionnelle à $\frac{f}{d}$. Pour qu'elle soit constante, ce rapport doit rester stable. Les distances annoncées ($0,26 \text{ m}$, $0,39 \text{ m}$, $0,55 \text{ m}$, $0,77 \text{ m}$, $0,94 \text{ m}$, $1,20 \text{ m}$, $1,49 \text{ m}$) maintiennent ce rapport autour de $90$ (par exemple, $\frac{24}{0,26} \approx 92$ et $\frac{135}{1,49} \approx 90$).

**Exécution et courbe :**
- Le mouvement dure 10 secondes. Il faut coordonner le zoom (de 24 à 135 mm) et le recul du chariot.
- *Piège de la mise au point :* La profondeur de champ change et l'objectif peut « respirer ». Il faut faire le point avant le départ (souvent à 50 mm ou 85 mm selon la respiration de l'optique) et utiliser une ouverture fermée (ex. $f/5,6$) pour absorber les écarts.
- *Piège du sujet :* Le comédien a tendance à reculer ou avancer imperceptiblement pour « aider » la caméra. Il doit rester figé sur sa marque.

**Analyse du résultat (avec et sans son) :**
- *Sans le son :* On doit lire une métamorphose optique. Le visage s'aplatit, le nez perd sa saillie, les oreilles avancent, tandis que l'arrière-plan semble s'étirer et grandir (compression de la perspective). Si on lit un simple éloignement, c'est que la compensation de taille a échoué (variation $> 5\,\%$).
- *Avec le son :* L'ajout du son ancre la scène. Si le son est diégétique et stable, le contraste avec l'instabilité visuelle renforce le malaise.

**Courbe inversée (135 $\rightarrow$ 24 mm en avançant) :**
- *Émotion produite :* Le mouvement inverse (téléobjectif vers grand-angle) donne l'impression que le visage « avance » vers le spectateur, que le masque tombe et que la chair reprend ses droits (résurgence du caractère, retour à l'enfance ou à la vulnérabilité). C'est un registre dramatique radicalement différent.

### Exercice 3 — Générer une vidéo IA avec prompt spécifiant « déformation progressive du visage »

**Objectif :** Comprendre la différence entre une déformation de perspective (optique) et un morphing (altération de l'identité) en confrontant la théorie du chapitre aux limites actuelles des modèles de génération vidéo.

**Démarche et ingénierie du prompt :**
- Le prompt fourni sépare explicitement le mouvement de caméra (« la caméra recule lentement pendant que la focale passe de 24 mm à 135 mm ») de l'effet sur le sujet (« la taille du visage reste strictement constante »).
- *Les indications négatives* sont cruciales : les modèles de synthèse ont tendance à interpréter « déformation » comme une altération de la géométrie du visage lui-même (morphing, yeux asymétriques, dents surnuméraires). Il faut forcer le modèle à simuler la *perspective* et non la *chair*.
- *La graine aléatoire (seed)* : Maintenir la même graine permet d'isoler l'effet des modifications de prompt sans que le modèle ne régénère un visage totalement différent.

**Vérification finale (Le test de l'arrière-plan) :**
- *Ce qu'il faut observer :* Dans un vrai zoom compensé (dolly zoom), la caméra s'éloigne physiquement. L'angle de champ de l'arrière-plan est dicté par la focale qui augmente. Par conséquent, les objets en arrière-plan doivent paraître **grandir** et se tasser (compression des plans).
- *L'erreur du modèle :* Si l'arrière-plan reste parfaitement immobile ou si le visage change de morphologie (le nez fond, les yeux s'écartent de manière irréaliste), le modèle a produit un simple recadrage numérique (zoom avant) ou un morphing d'identité.
- *Correction du prompt :* Si le modèle échoue, il faut reformuler en décrivant l'arrière-plan : « l'arrière-plan semble se rapprocher et s'étirer, les objets derrière le sujet grossissent visuellement, tandis que le sujet reste de taille identique et son identité inchangée ».

**Comparaison avec la fiche Z-015 :**
- Une bonne réponse générée doit montrer le nez qui perd sa saillie et les oreilles qui semblent avancer (changement du rapport des distances $R$), tout en conservant le grain de peau, les pores et l'identité stricte du modèle de départ. La différence entre une déformation de perspective (Z-015) et un morphing d'identité (artefact d'IA) doit être flagrante : l'optique modifie les rapports spatiaux, le morphing modifie la biologie du sujet.

**Critères d'une bonne réponse (pour l'étudiant) :**
1. Le visage ne change pas d'identité (pas de morphing).
2. La taille du visage dans le cadre est strictement constante.
3. L'arrière-plan subit une compression visible (les objets grandissent).
4. Les artefacts typiques (doigts, yeux asymétriques) sont absents.

## Chapitre 13 — Principe du zoom compensé : le sujet stable, le monde qui change

### Exercice 1 — Calculer les distances pour un zoom compensé 35 → 70 → 140 mm

**Objectif de l'exercice.** Appliquer la règle fondamentale du zoom compensé — le rapport $D/f$ reste constant — à une série de focales concrètes, puis comprendre ce qui se passe lorsque l'on change le point de départ sans changer le geste.

---

### Partie A — Point de départ : 35 mm à 1,75 m

**Étape 1 : calculer le rapport initial (la « signature » du plan).**

On convertit d'abord toutes les grandeurs dans la même unité, ici le millimètre :

$$D_1 = 1{,}75 \text{ m} = 1750 \text{ mm}, \quad f_1 = 35 \text{ mm}$$

Le rapport qui doit rester constant est :

$$k = \frac{D_1}{f_1} = \frac{1750}{35} = 50$$

Ce nombre sans dimension, $k = 50$, est la signature du plan. Il suffit à lui seul à reconstruire toutes les positions intermédiaires.

**Étape 2 : calculer les distances pour 70 mm et 140 mm.**

La règle du chapitre s'écrit $D = k \times f$, ou, de façon équivalente, $D_2 = D_1 \times \dfrac{f_2}{f_1}$. Appliquons les deux formulations pour vérifier la cohérence.

- Pour $f_2 = 70$ mm :
  $$D_2 = k \times f_2 = 50 \times 70 = 3500 \text{ mm} = 3{,}50 \text{ m}$$
  (vérification : $1{,}75 \times \dfrac{70}{35} = 1{,}75 \times 2 = 3{,}50$ m ✓)

- Pour $f_3 = 140$ mm :
  $$D_3 = k \times f_3 = 50 \times 140 = 7000 \text{ mm} = 7{,}00 \text{ m}$$
  (vérification : $1{,}75 \times \dfrac{140}{35} = 1{,}75 \times 4 = 7{,}00$ m ✓)

On constate que chaque doublement de la focale impose un doublement de la distance : 1,75 m → 3,50 m → 7,00 m. Le trajet total de la caméra est de $7{,}00 - 1{,}75 = 5{,}25$ m.

**Étape 3 : vérifier que le grandissement reste identique.**

On utilise la formule exacte du chapitre : $m = \dfrac{f}{D - f}$.

- Étape 1 : $m_1 = \dfrac{35}{1750 - 35} = \dfrac{35}{1715} \approx 0{,}02041$
- Étape 2 : $m_2 = \dfrac{70}{3500 - 70} = \dfrac{70}{3430} \approx 0{,}02041$
- Étape 3 : $m_3 = \dfrac{140}{7000 - 140} = \dfrac{140}{6860} \approx 0{,}02041$

Les trois valeurs sont identiques aux arrondis près : le verrou est bien tenu.

Pour un sujet de hauteur réelle $H = 50$ cm $= 500$ mm, la hauteur sur le capteur vaut :

$$h = m \times H \approx 0{,}02041 \times 500 \approx 10{,}2 \text{ mm}$$

Cette valeur de 10,2 mm doit rester constante pendant tout le mouvement : c'est le « verrou » du plan.

---

### Partie B — Point de départ modifié : 35 mm à 2,00 m

**Étape 4 : recalculer la signature du plan.**

$$k' = \frac{2000}{35} \approx 57{,}14$$

Le coefficient a changé : on n'est plus dans le même plan.

**Étape 5 : recalculer les distances.**

La proportion entre étapes reste dictée par les rapports de focales (×2, ×4), donc :

- $D_1 = 2{,}00$ m
- $D_2 = 2{,}00 \times 2 = 4{,}00$ m
- $D_3 = 2{,}00 \times 4 = 8{,}00$ m

**Étape 6 : recalculer le grandissement.**

$$m_1 = \frac{35}{2000 - 35} = \frac{35}{1965} \approx 0{,}01781$$

Pour un sujet de 50 cm : $h \approx 0{,}01781 \times 500 \approx 8{,}9$ mm sur le capteur, contre 10,2 mm dans la partie A.

---

### Conclusion — Ce qui change et ce qui ne change pas

| Grandeur | Partie A ($k = 50$) | Partie B ($k \approx 57{,}14$) |
|---|---|---|
| Proportion entre étapes | ×2 puis ×4 | ×2 puis ×4 |
| Distances successives | 1,75 m → 3,50 m → 7,00 m | 2,00 m → 4,00 m → 8,00 m |
| Grandissement | $\approx 0{,}0204$ | $\approx 0{,}0178$ |
| Taille du sujet (50 cm) sur capteur | 10,2 mm | 8,9 mm |

**À retenir.** La *proportion* entre les étapes (le « geste ») est toujours la même : doubler la focale impose de doubler la distance, quelle que soit la situation initiale. En revanche, le *coefficient* $k = D/f$ fixe le cadrage effectif : changer $k$, c'est changer de plan (plus serré ou plus large) sans changer de mécanique. Sur le terrain, on choisit $k$ en fonction de la taille du sujet et du capteur, puis on déroule le mouvement avec la même règle de proportionnalité.

### Exercice 2 — Tourner un zoom compensé manuel sur rails et mesurer l'erreur de taille

**Nature de l'exercice.** Il s'agit d'un exercice pratique de tournage et de mesure. Aucune mesure n'est fournie ici : c'est à vous de les produire en réalisant le plan. Le corrigé décrit la démarche attendue, les valeurs théoriques que vous devez pouvoir calculer *avant* de tourner, ce que vous devez observer, et les erreurs fréquentes à diagnostiquer.

---

### 1. Préparation — Ce qu'il faut faire avant de tourner

**Choisir un sujet stable et mesurable.** Une personne assise, une chaise, une bouteille sur un pied : l'essentiel est que le sujet ne bouge pas pendant les prises et qu'il présente un repère vertical net (sommet de la tête / bord de l'épaule, haut / bas de la bouteille). Un sujet debout est à éviter pour une première tentative : le moindre balancement du corps se traduira par une variation de taille apparente qui parasitera votre mesure.

**Choisir les focales et calculer les distances théoriques.** Avant même de poser la caméra, appliquez l'exercice 1 avec votre propre matériel. Par exemple, si vous partez de $f_1 = 35$ mm à $D_1 = 2{,}00$ m, le rapport est $k = 2000/35 \approx 57{,}14$, et les positions théoriques pour 50 mm et 70 mm seront $D_2 \approx 2{,}86$ m et $D_3 \approx 4{,}00$ m. Notez ces valeurs sur une feuille de route.

**Matérialiser les repères.**

- Au sol : un repère à la distance de départ, un repère à la distance d'arrivée, mesurés au ruban depuis le plan du sujet (et non depuis la caméra, qui a une épaisseur).
- Sur la bague de zoom : une bande de ruban adhésif sur laquelle vous tracez trois traits correspondant aux trois focales choisies. Ces traits sont votre « partition » : ils vous permettent de vérifier visuellement, pendant le mouvement, que la bague est bien à la bonne position.

**Régler et verrouiller la mise au point.** Faites la mise au point sur le sujet à la distance de départ, puis, si votre objectif le permet, verrouillez-la. Si vous ne verrouillez pas, la mise au point devra être suivie pendant le mouvement, ce qui ajoute une difficulté : l'erreur de suivi de point se confondra alors avec l'erreur de compensation.

---

### 2. Tournage — Ce qu'il faut observer pendant le geste

**Le geste.** Une main pousse le chariot, l'autre tourne la bague. Le mouvement doit être continu et régulier, sans à-coups. La difficulté centrale n'est pas mathématique (la règle est simple) mais motrice : synchroniser deux gestes de vitesses différentes.

**Ce que l'on doit observer à l'œil pendant la prise.**

- Le sujet doit rester *visuellement* à la même taille dans le viseur. C'est votre indicateur en temps réel.
- L'arrière-plan doit changer d'échelle (se comprimer si vous reculez et zoomez, se dilater si vous avancez et dézoomez).
- Un premier plan (pied de lumière, branche, cadre de porte) doit défiler rapidement, signalant le déplacement physique de la caméra.

Si le sujet « gonfle » ou « maigrit » à l'œil pendant le mouvement, la compensation est ratée : arrêtez et recommencez.

**Nombre de prises.** Répétez au moins trois fois. La variabilité entre les prises est une information : si les trois prises donnent des erreurs différentes, la cause est la régularité du geste ; si les trois donnent la même erreur dans le même sens, la cause est probablement un biais systématique (mauvais alignement du rail, mauvaise mesure initiale).

---

### 3. Mesure — Ce qu'il faut faire après le tournage

**Extraire trois images** (début, milieu, fin) et mesurer la hauteur du sujet en pixels, toujours entre les mêmes repères anatomiques ou géométriques.

**Remplir le tableau** fourni dans l'énoncé. L'écart en pourcentage se calcule ainsi :

$$\text{Écart (\%)} = 100 \times \frac{h_{\text{image}} - h_{\text{début}}}{h_{\text{début}}}$$

**Valeurs théoriques calculables.** Si la compensation est parfaite, les trois hauteurs mesurées doivent être identiques aux arrondis de mesure près. L'écart théorique est donc **0 %** aux trois étapes. Toute valeur non nulle est une erreur, dont il faut chercher la cause.

**Seuils d'interprétation** donnés par le chapitre :

- $\pm 2$ % : bon résultat pour un tournage manuel. L'erreur est à peine visible à l'œil.
- Au-delà de $\pm 5$ % : l'erreur devient visible, le sujet « respire ». Il faut diagnostiquer.

---

### 4. Diagnostic — Les erreurs fréquentes, dans l'ordre de probabilité

Le chapitre fournit une liste ordonnée. Suivez-la strictement, en ne corrigeant **qu'une seule cause à la fois** entre deux prises :

1. **Rail mal aligné sur le sujet.** Si le rail n'est pas exactement dans l'axe caméra–sujet, la distance réelle parcourue diffère de la distance théorique. Vérifiez au cordeau ou au laser que le rail pointe vers le sujet.
2. **Bague de zoom tournée à une mauvaise vitesse par rapport au chariot.** C'est l'erreur la plus fréquente en début d'apprentissage. Le remède est la répétition : le geste s'apprend comme un instrument.
3. **Sujet qui a bougé.** Même un léger balancement d'une personne debout modifie sa taille apparente. Refaites la prise avec un sujet inanimé pour isoler cette cause.
4. **Mise au point qui « respire ».** Certains objectifs modifient légèrement le cadrage lorsqu'on tourne la bague de mise au point. Si votre objectif présente ce défaut, travaillez à mise au point fixe (verrouillée) et ne la retouchez pas pendant le mouvement.
5. **Vibrations de la caméra.** Un chariot mal serré, un pied instable, un vent latéral : tout ce qui fait trembler l'image rend la mesure de pixels imprécise, même si la compensation est correcte.

---

### 5. Ce que l'exercice doit vous apprendre

La formule du zoom compensé est triviale ; le geste ne l'est pas. L'exercice vous fait toucher du doigt la différence entre *savoir* que $D/f$ doit rester constant et *tenir* cette relation en temps réel, avec deux mains qui font deux choses différentes. C'est cette différence qui sépare un dolly zoom réussi d'un dolly zoom « à peu près » : l'œil tolère mal l'à-peu-près sur le seul élément qui devait rester stable.

### Exercice 3 — Générer une vidéo IA avec le prompt « dolly zoom » et analyser la stabilité du sujet

**Nature de l'exercice.** Exercice ouvert d'analyse critique. Il ne s'agit pas d'obtenir un « beau plan » mais de *mesurer* ce que l'outil a réellement produit, en confrontant le résultat à la définition mathématique du zoom compensé donnée au chapitre 13. Le corrigé ci-dessous propose une démarche modèle et les critères d'une bonne réponse.

---

### 1. Démarche attendue

**Produire trois vidéos selon le protocole de l'énoncé.**

- **Version A** : prompt descriptif explicite, sans terme technique. Exemple : *« caméra qui recule en ligne droite pendant que la focale augmente ; le visage du sujet garde exactement la même taille dans le cadre ; l'arrière-plan se comprime et les lignes deviennent plus parallèles ; mouvement continu, sans coupure »*. Fixer la graine aléatoire et une intensité de mouvement basse pour limiter les déformations.
- **Version B** : prompt réduit au seul terme *« dolly zoom »*, sans précision.
- **Version C** : sens inverse (caméra qui avance, focale qui baisse, arrière-plan qui se dilate).

Si l'outil permet de fournir une image de départ, utilisez la même pour les trois versions afin de pouvoir comparer.

---

### 2. Grille d'analyse — Exemple de réponse modèle

Pour chaque version, remplir le tableau suivant en extrayant trois images (début, milieu, fin) et en mesurant la hauteur du sujet en pixels.

| Critère | Version A (prompt descriptif) | Version B (« dolly zoom » seul) | Version C (sens inverse) |
|---|---|---|---|
| Hauteur sujet début (px) | *à mesurer* | *à mesurer* | *à mesurer* |
| Hauteur sujet milieu (px) | *à mesurer* | *à mesurer* | *à mesurer* |
| Hauteur sujet fin (px) | *à mesurer* | *à mesurer* | *à mesurer* |
| Écart de taille du sujet | *%* | *%* | *%* |
| Évolution de l'arrière-plan | *se comprime / stable / se dilate / autre* | | |
| Défilement d'un premier plan | *oui / non* | | |
| Artefacts observés | *visage qui change, membres surnuméraires, fond qui fond, perspective contradictoire…* | | |
| Diagnostic | *vrai dolly zoom / simple zoom / simple travelling / morphing* | | |

---

### 3. Critères d'une bonne réponse

Une analyse est jugée satisfaisante si elle remplit **tous** les critères suivants :

**(a) La mesure prime sur l'impression.** L'étudiant a effectivement compté les pixels, et ne s'est pas contenté d'une impression visuelle. Le chapitre le rappelle : *« Votre mesure de la hauteur du sujet en pixels tranchera plus sûrement que l'impression visuelle. »* Un écart de $\pm 2$ % est tolérable ; au-delà de 5 %, le verrou n'est pas tenu.

**(b) Le diagnostic est tranché.** L'étudiant identifie, pour chaque version, lequel des quatre cas suivants s'est produit :

- **Vrai dolly zoom** : sujet stable, arrière-plan qui change d'échelle, défilement d'un premier plan visible, perspective cohérente.
- **Simple zoom** : le sujet et l'arrière-plan grandissent (ou rapetissent) ensemble, dans la même proportion. L'effet disparaît.
- **Simple travelling** : la caméra recule (ou avance) sans compensation de focale, le sujet change de taille à l'image.
- **Morphing** : le sujet lui-même se déforme au fil du temps (visage qui se recompose, proportions qui dérivent). Ce n'est plus un effet optique, c'est une transformation de l'identité.

**(c) Les artefacts sont nommés précisément.** Au lieu d'écrire *« la vidéo est bizarre »*, l'étudiant décrit : *« le visage change de forme entre le début et la fin »*, *« un membre surnuméraire apparaît à 2 s »*, *« les lignes de fuite de l'arrière-plan ne convergent pas vers le même point de fuite que le sujet »*. Cette précision montre qu'il a compris la distinction du chapitre entre le sujet (qui doit rester identique à lui-même) et l'espace autour (qui, lui, a le droit de se transformer).

**(d) La leçon du chapitre est formulée.** La conclusion doit reprendre l'idée centrale : *« un dolly zoom n'est pas un mot que l'on donne à une machine, c'est une relation que l'on tient entre deux nombres »*. Si l'outil échoue avec le terme technique (version B), l'étudiant doit expliquer pourquoi : le terme est polysémique dans les données d'entraînement et souvent associé à de simples zooms ou à des effets de style sans rigueur géométrique. Si la version A (prompt descriptif) réussit mieux, c'est parce qu'elle décrit séparément les deux mouvements (recul + augmentation de focale) au lieu de s'en remettre à une étiquette.

---

### 4. Exemple de conclusion modèle

> « Sur les trois versions testées, seule la version A (prompt descriptif) approche un vrai zoom compensé : la hauteur du sujet varie de moins de 3 % entre le début et la fin, et l'arrière-plan se comprime visiblement. La version B, générée avec le seul mot *dolly zoom*, se réduit à un simple zoom numérique : sujet et fond grandissent ensemble, l'effet est absent. La version C (sens inverse) présente un morphing du visage : le sujet n'est plus identique à lui-même, ce qui viole la condition fondamentale du procédé. La leçon est celle du chapitre : la compensation est une relation mathématique entre distance et focale, pas un mot-clé. Pour l'obtenir d'un outil génératif, il faut décrire les deux mouvements séparément et vérifier le résultat au pixel près, comme on le ferait sur un tournage réel. »

---

### 5. Ce qui disqualifie une réponse

- Absence de mesure en pixels (analyse purement subjective).
- Confusion entre « zoom » et « dolly zoom » dans le diagnostic.
- Attribution de l'effet à un « style » ou à une « ambiance » sans référence à la relation $D/f = \text{constante}$.
- Invention de noms d'outils, de marques ou de modèles qui ne figurent pas dans l'énoncé.
- Copie d'un plan de film comme référence esthétique (le chapitre 13 explique explicitement pourquoi cette démarche est stérile).

## Chapitre 15 — Zoom compensé en vidéo générée par IA

### Exercice 1 — Cinq variations d'un même prompt de dolly zoom

## Démarche attendue

Cet exercice vise à isoler l'impact de chaque paramètre sur la qualité du zoom compensé généré. La méthode scientifique consiste à ne modifier qu'une seule variable à la fois, toutes choses égales par ailleurs.

### Étape 1 : Écrire le prompt de base

Le prompt de base doit être minimal mais complet. Il reprend la structure enseignée au chapitre : ancrage du sujet, mouvement de caméra, invariant, transformation de l'espace.

**Exemple de prompt de base :**

```text
A person standing still in a long corridor, full body visible.
Camera pulls back while zooming in, a true dolly zoom.
The person stays exactly the same size and position in frame
from first to last frame. The corridor walls move outward,
the floor tiles change convergence, and the far door grows larger.
Strong parallax between near railing and distant door.
One continuous take, no cut.
```

**Prompt négatif de base :**

```text
no digital crop, no simple zoom, no static camera
```

### Étape 2 : Produire les cinq variations

#### Variation 1 — Synonyme principal

On remplace uniquement le terme technique du mouvement, en gardant tout le reste identique.

- **Version A** : « a true dolly zoom »
- **Version B** : « vertigo effect »
- **Version C** : « camera pulls back while zooming in » (déjà présent dans le base, mais on peut tester « camera tracks backward as the focal length increases »)

**Ce qu'on observe** : Le terme « dolly zoom » active généralement une mémoire cinématographique plus riche. « Vertigo effect » peut attirer une esthétique sombre ou des escaliers. La paraphrase « camera pulls back while zooming in » est souvent la plus robuste car elle décrit deux actions simultanées avec le mot-clé « while » qui force la compensation.

#### Variation 2 — Ancrage du sujet

On modifie uniquement la phrase qui décrit l'invariant du personnage.

- **Version A** : « the person stays exactly the same size »
- **Version B** : « the person's feet stay planted on the same floor point »
- **Version C** : « the shoulders keep the same angle throughout »
- **Version D** : « head, shoulders and feet never shift »

**Ce qu'on observe** : Plus l'ancrage est précis et multiple, moins le modèle a de liberté pour déformer. La formulation « feet stay planted » combat efficacement le glissement. « Shoulders keep the same angle » empêche la rotation parasite du torse.

#### Variation 3 — Repère d'arrière-plan

On change uniquement l'objet géométrique qui témoigne de l'expansion de l'espace.

- **Version A** : « the far door grows larger »
- **Version B** : « the window frames move farther apart »
- **Version C** : « the floor tiles change their convergence »
- **Version D** : « a railing in the foreground and a door in the background »

**Ce qu'on observe** : Les lignes parallèles (carrelage, rambarde, rangée de fenêtres) offrent au modèle des contraintes géométriques fortes. Un décor sans lignes clives (mur uni, fond flou) donne souvent un résultat plat. La combinaison premier plan + arrière-plan renforce la parallaxe.

#### Variation 4 — Courbe de vitesse

On ajoute une phrase décrivant le tempo du mouvement.

- **Version A (linéaire)** : « at a constant, even speed, no acceleration »
- **Version B (ease-in/ease-out)** : « starting very gently, reaching a smooth middle speed, then slowing to a soft stop »
- **Version C (accélérée)** : « the movement slowly accelerates toward the end, an increasing sense of unease »

**Ce qu'on observe** : La courbe linéaire est la plus honnête mais peut paraître mécanique. L'ease-in/ease-out est plus élégante et réduit les artefacts de début et de fin. La courbe accélérée augmente le risque de dérive en fin de plan, car le modèle doit maintenir la compensation à haute vitesse.

#### Variation 5 — Insistance du prompt négatif

On enrichit le négatif en ciblant un seul type d'artefact.

- **Version A (anti-recadrage)** : ajouter « no image scaling, no crop-in, no zoom-only motion »
- **Version B (anti-morphing)** : ajouter « no face morphing, no stretched features, no warped walls »
- **Version C (anti-statique)** : ajouter « no locked-off shot, no tripod, no freeze frame »

**Ce qu'on observe** : Un négatif trop long devient contre-productif (les termes se concurrencent). Cibler l'artefact effectivement observé dans les essais précédents est plus efficace qu'une liste exhaustive.

### Étape 3 : Évaluer avec la grille

Voici un exemple de tableau rempli après génération. Les notes sont indicatives et dépendent du modèle utilisé.

| Variation | Taille du sujet | Expansion arrière-plan | Parallaxe | Continuité | Artefacts | **Total** |
|---|---|---|---|---|---|---|
| Base | 1 | 1 | 1 | 2 | 1 | **6/10** |
| V1 — Paraphrase | 2 | 2 | 2 | 2 | 1 | **9/10** |
| V2 — Pieds ancrés | 2 | 1 | 1 | 2 | 2 | **8/10** |
| V3 — Carrelage | 1 | 2 | 2 | 2 | 1 | **8/10** |
| V4 — Ease-in/out | 2 | 2 | 2 | 2 | 2 | **10/10** |
| V5 — Anti-morphing | 2 | 1 | 1 | 2 | 2 | **8/10** |

### Étape 4 : Analyser les résultats

**Exemple de conclusion attendue :**

> La variation 4 (courbe ease-in/ease-out) obtient le meilleur score car elle combine une géométrie stable (le mouvement doux laisse au modèle le temps de maintenir la compensation) et une lecture psychologique plus naturelle. La variation 1 (paraphrase « camera pulls back while zooming in ») arrive en second, confirmant que décrire deux actions simultanées est plus efficace qu'un seul terme technique. L'ancrage des pieds (V2) et le repère de carrelage (V3) sont utiles mais ne suffisent pas seuls : ils doivent être combinés avec une courbe de vitesse appropriée. Le prompt négatif ciblé (V5) améliore la stabilité du visage mais ne compense pas une mauvaise géométrie de base.

**Critères d'une bonne réponse :**

- Chaque variation ne modifie qu'un seul paramètre, toutes choses égales par ailleurs.
- Le tableau d'évaluation est rempli de manière honnête (pas de notes inventées).
- L'analyse finale identifie quel type de consigne (synonyme, invariant, géométrie, tempo, interdiction) a le plus d'impact.
- La conclusion ne cherche pas « le mot magique » mais comprend que la combinaison de plusieurs paramètres produit le résultat.

### Exercice 2 — Exercice 2 — Comparer trois modèles sur le même prompt

## Objectif pédagogique

Cet exercice vise à faire comprendre qu'un prompt de dolly zoom ne produit pas le même résultat selon le modèle qui l'exécute. L'enjeu n'est pas de désigner un « meilleur modèle » absolu, mais d'identifier la **paire prompt–modèle** la plus adaptée à une scène donnée. Cette distinction change profondément la manière de travailler en production : on ne cherche plus l'outil universel, on cherche l'outil qui répond le mieux à une consigne précise.

---

## 1. Démarche méthodologique attendue

### 1.1 Protocole de test rigoureux

Pour que la comparaison soit honnête, il faut verrouiller toutes les variables sauf le modèle lui-même :

- **Prompt identique** : reprendre *exactement* le prompt positif et le prompt négatif de la fiche Z-017, sans reformulation, sans traduction, sans ajout.
- **Durée identique** : choisir une durée courte (3 à 5 secondes, conformément aux recommandations du chapitre) et l'appliquer aux trois modèles.
- **Format identique** : même résolution, même ratio d'aspect (par exemple $16:9$ ou $1:1$), même fréquence d'images par seconde si le paramètre est accessible.
- **Graine identique** : lorsque l'outil l'autorise, fixer la même valeur de graine (seed) pour réduire la part d'aléatoire. Si un modèle ne permet pas de fixer la graine, le noter explicitement dans la colonne « facilité de réglage ».
- **Nombre de générations** : produire au minimum trois essais par modèle pour pouvoir distinguer un artefact ponctuel d'un comportement structurel.

### 1.2 Pourquoi résister à l'adaptation du prompt ?

Si l'on reformule le prompt pour « aider » un modèle en difficulté, on ne mesure plus la même chose. On passe d'une **comparaison de modèles** à une **comparaison de prompts**, ce qui est l'objet de l'exercice 1 et non de l'exercice 2. La rigueur expérimentale impose ici de tolérer des résultats médiocres plutôt que de biaiser le test.

---

## 2. Grille d'évaluation — rappel des critères

Les cinq critères géométriques sont notés de 0 à 2 chacun, soit un total géométrique sur 10 :

| Critère | 0 | 1 | 2 |
|---|---|---|---|
| Taille du sujet | Change franchement | Change légèrement | Strictement identique |
| Expansion de l'arrière-plan | Aucune | Timide | Nette et lisible |
| Parallaxe des plans | Absente | Suggérée | Convaincante |
| Continuité du plan | Coupure ou saut | Micro-saut | Mouvement unique |
| Artefacts | Visages ou murs déformés | Légers tremblements | Aucun notable |

Les deux colonnes qualitatives (« facilité de réglage » et « temps nécessaire ») ne sont pas notées mais décrites ; elles informent sur le coût réel d'usage du modèle.

---

## 3. Exemple de réponse modèle — tableau comparatif

Voici un exemple de tableau tel qu'un étudiant peut le remplir après avoir testé trois modèles fictifs (nommés A, B, C pour l'exercice — aucune référence réelle). Les valeurs ci-dessous sont **des valeurs plausibles et cohérentes**, pas des mesures inventées comme si elles provenaient d'un test réel : elles illustrent la forme attendue du rendu.

| Critère | Modèle A | Modèle B | Modèle C |
|---|:---:|:---:|:---:|
| Taille du sujet | 1 | 2 | 2 |
| Expansion de l'arrière-plan | 1 | 2 | 1 |
| Parallaxe des plans | 0 | 1 | 1 |
| Continuité du plan | 2 | 2 | 2 |
| Artefacts | 2 | 1 | 1 |
| **Total géométrique (/10)** | **$1+1+0+2+2 = 6$** | **$2+2+1+2+1 = 8$** | **$2+1+1+2+1 = 7$** |
| Facilité de réglage | Très simple, peu de paramètres | Paramètres nombreux mais bien documentés | Interface technique, exige une lecture préalable |
| Temps nécessaire par essai | Court ($\approx 1$ min) | Moyen ($\approx 3$ min) | Long ($\approx 5$–$7$ min) |

**Vérification des sommes** :
- Modèle A : $1+1+0+2+2 = 6$ (et non 4 — une erreur de report est fréquente lorsqu'on additionne mentalement).
- Modèle B : $2+2+1+2+1 = 8$.
- Modèle C : $2+1+1+2+1 = 7$.

---

## 4. Analyse des résultats — ce qu'il faut observer et pourquoi

### 4.1 Lecture typique du tableau

- **Modèle A (total 6/10)** : bonne continuité et peu d'artefacts, mais échec sur la parallaxe et l'expansion de l'arrière-plan. C'est le profil typique d'un modèle « doux pour l'image » qui privilégie la stabilité visuelle au détriment de la géométrie. Il produit un quasi-recadrage déguisé.
- **Modèle B (total 8/10)** : compensation la plus juste, mais présence d'artefacts légers (tremblements, micro-déformations). C'est le profil « rude mais géométriquement fidèle » évoqué dans l'énoncé.
- **Modèle C (total 7/10)** : bon ancrage du sujet mais arrière-plan peu expansif. Profil intermédiaire, souvent le plus facile à corriger en post-production.

### 4.2 Conclusion attendue

L'étudiant doit formuler une conclusion du type :

> « Aucun modèle n'est supérieur en toutes circonstances. Pour une scène de couloir à forte lisibilité géométrique (fiche Z-017), la meilleure paire est le **modèle B associé au prompt Z-017**, malgré ses légers artefacts, parce qu'il respecte la compensation. Le modèle A, plus propre visuellement, échoue sur la parallaxe et ne peut donc pas produire un vrai dolly zoom. »

### 4.3 Ce que le chapitre enseigne

Le chapitre 15 insiste : un modèle de génération ne manipule pas de lentilles, il prédit des images à partir de régularités statistiques. Chaque modèle a été entraîné sur un corpus différent, avec des poids différents accordés au vocabulaire cinématographique. Il est donc **normal** que les réponses divergent. L'exercice rend cette divergence observable et exploitable.

---

## 5. Critères d'une bonne réponse

Une copie complète et satisfaisante doit contenir :

1. **Un tableau rempli** avec les cinq critères notés, le total géométrique correctement additionné, et les deux colonnes qualitatives renseignées.
2. **Une description honnête** : ne pas inventer de résultats parfaits. Signaler si un modèle refuse le prompt, si la graine n'est pas accessible, si le temps de génération varie fortement.
3. **Une analyse comparative** qui classe les modèles *par scénario d'usage* plutôt que de façon absolue. Par exemple : « B pour la géométrie pure, A pour un plan d'ambiance où la compensation n'a pas besoin d'être exacte, C pour un compromis exploitable en post. »
4. **Une conclusion sur la paire prompt–modèle**, en reprenant explicitement la distinction formulée dans l'énoncé.
5. **Un regard critique** sur le protocole : noter ce qui n'a pas pu être égalisé (graine, durée, format) et en tirer les conséquences sur la fiabilité de la comparaison.

---

## 6. Erreurs fréquentes à éviter

- **Erreur d'addition du total géométrique** : la somme doit être refaite critère par critère. Pour le modèle A, $1+1+0+2+2 = 6$, et non $4$. Une lecture trop rapide conduit souvent à sous-estimer les totaux lorsque plusieurs critères sont à 0 ou 1.
- **Adapter le prompt à chaque modèle** : cela transforme l'exercice 2 en exercice 1 et invalide la comparaison.
- **Confondre « beau rendu » et « compensation correcte »** : une image esthétiquement séduisante peut très bien être un recadrage numérique déguisé. Le critère décisif est la variation de l'arrière-plan *à taille de sujet constante*.
- **Oublier la colonne « temps nécessaire »** : elle est déterminante en production réelle. Un modèle deux fois meilleur mais dix fois plus lent n'est pas toujours le bon choix.
- **Généraliser à partir d'un seul essai** : la variance des modèles vidéo est élevée. Trois essais minimum permettent de distinguer l'accident du comportement structurel.
- **Invoquer des noms d'outils réels comme preuve d'autorité** : l'exercice porte sur la méthode, pas sur un classement de produits. Citer un outil réel n'ajoute aucune valeur à l'analyse et contrevient à la consigne de ne pas inventer de références.

---

## 7. Prolongement possible

Une fois l'exercice terminé, l'étudiant peut reprendre le modèle qui a obtenu le meilleur total géométrique (ici B) et lui appliquer les leçons de l'exercice 1 — variations de synonymes, d'invariants, de repères — pour vérifier si le classement des variations reste le même. C'est une manière de tester la **robustesse** du prompt : un bon prompt doit bien fonctionner sur plusieurs modèles, pas seulement sur celui qui lui est le plus favorable.

### Exercice 3 — Construire un prompt négatif complet

## Démarche attendue

Cet exercice transforme le prompt négatif d'une formule magique en un outil de diagnostic. La méthode est itérative : on part du socle minimal, on ajoute ce qui est nécessaire, on retire ce qui est inutile, et on construit trois versions adaptées à différents contextes.

### Étape 1 : Partir du socle

Le socle minimal, défini au chapitre, interdit les trois solutions faciles vers lesquelles les modèles tendent :

```text
no digital crop, no simple zoom, no static camera
```

**Justification :**

- « no digital crop » interdit le recadrage numérique (agrandissement sans mouvement de caméra)
- « no simple zoom » interdit le changement de focale sans translation
- « no static camera » interdit le plan fixe avec animation locale

### Étape 2 : Enrichir progressivement

On ajoute des interdictions par famille, en testant chaque ajout et en notant son impact.

#### Famille 1 — Anti-recadrage

```text
no image scaling, no crop-in, no zoom-only motion, no push-in on the image itself
```

**Test** : Si le personnage grandit franchement dans les essais précédents, cette famille est utile. Si le personnage reste stable, elle est redondante avec « no digital crop » et peut être omise.

#### Famille 2 — Anti-statique

```text
no locked-off shot, no tripod, no freeze frame, no slide transition
```

**Test** : Si la caméra semble fixe ou si des coupures apparaissent, cette famille est nécessaire. Si le mouvement est fluide, elle est inutile.

#### Famille 3 — Anti-déformation

```text
no face morphing, no stretched features, no rubber limbs, no duplicated edges, no ghosting, no warped face
```

**Test** : Si le visage se déforme en fin de plan ou si les membres s'étirent, cette famille est critique. Si le personnage reste intact, elle peut être omise pour alléger le prompt.

#### Famille 4 — Anti-instabilité

```text
no jitter, no flicker, no temporal inconsistency, no rolling shutter wobble, no frame interpolation artifacts
```

**Test** : Si les bords du cadre tremblent ou si des scintillements apparaissent, cette famille est utile. Sinon, elle est inutile.

#### Famille 5 — Anti-parasites

```text
no text, no watermark, no letterbox, no lens flare
```

**Test** : Si des textes ou des logos apparaissent, cette famille est nécessaire. Sinon, elle est optionnelle.

### Étape 3 : Tester la méthode inverse

On retire une famille entière et on observe si le défaut revient.

**Exemple de test :**

- On retire la famille 3 (anti-déformation) et on relance la génération.
- Résultat : le visage se déforme légèrement à $3$ secondes.
- Conclusion : la famille 3 est utile pour cette scène.

- On retire la famille 5 (anti-parasites) et on relance.
- Résultat : aucun texte ou logo n'apparaît.
- Conclusion : la famille 5 est inutile pour cette scène et peut être omise.

### Étape 4 : Construire les trois versions

#### Version courte (essais rapides)

```text
no digital crop, no simple zoom, no static camera, no face morphing
```

**Usage** : Lorsqu'on teste rapidement des variations de prompt positif et qu'on veut seulement éviter les défauts les plus grossiers. Cette version contient le socle minimal plus l'interdiction la plus fréquemment nécessaire (anti-morphing du visage).

#### Version intermédiaire (production courante)

```text
no digital crop, no image scaling, no simple zoom, no static camera,
no locked-off shot, no changing body size, no face morphing,
no sliding feet, no warped walls, no jitter
```

**Usage** : Pour la majorité des générations de dolly zoom. Cette version couvre les défauts les plus courants (recadrage, déformation du visage, pied qui glisse, murs qui fondent, tremblements) sans devenir contre-productive.

#### Version étendue (plans difficiles)

```text
no digital crop, no image scaling, no crop-in, no zoom-only motion,
no push-in on the image itself, no static camera, no locked-off shot,
no tripod, no freeze frame, no changing body size, no face morphing,
no stretched features, no rubber limbs, no duplicated edges, no ghosting,
no warped face, no sliding feet, no warped walls, no jitter, no flicker,
no temporal inconsistency, no text, no watermark
```

**Usage** : Réservée aux plans où le visage ou la géométrie posent problème malgré la version intermédiaire. Cette version est longue (plus de vingt entrées) et peut devenir contre-productive si le modèle commence à ignorer certaines interdictions. À utiliser avec discernement.

### Étape 5 : Organiser la bibliothèque

Les trois versions doivent être conservées dans un fichier de référence, avec des notes sur leur efficacité pour chaque type de scène :

```text
## Bibliothèque de prompts négatifs — Zoom compensé

### Version courte
[contenu]
Usage : essais rapides, scènes simples sans visage

### Version intermédiaire
[contenu]
Usage : production courante, personnage debout ou assis

### Version étendue
[contenu]
Usage : plans difficiles, profil strict, géométrie complexe

### Notes
- La version étendue devient contre-productive au-delà de 25 entrées
- Toujours tester la méthode inverse pour identifier les interdictions inutiles
- Adapter le prompt négatif à la scène, pas au modèle
```

**Critères d'une bonne réponse :**

- Le socle minimal est respecté et justifié.
- Chaque famille d'interdictions est testée séparément, et son impact est noté.
- La méthode inverse (retirer une famille) est effectivement utilisée pour identifier les interdictions inutiles.
- Les trois versions (courte, intermédiaire, étendue) sont produites et leur usage est clairement défini.
- L'étudiant comprend que le prompt négatif est un outil de diagnostic, pas une formule magique à recopier.
- La bibliothèque finale est organisée et réutilisable pour les chapitres suivants.

## Chapitre 16 — Zoom compensé et compression de l'arrière-plan

### Exercice 1 — Dolly zoom dans un couloir avec portes latérales comme repères

**Démarche attendue**

L'objectif est de matérialiser le gradient de compression sans outil de mesure. On place le sujet à $S = 3$ m de la caméra avec une focale initiale $f_0 = 35$ mm. Pour un recul de $d = 1$ m, la focale finale théorique est $f_1 = f_0 \times \frac{S+d}{S} = 35 \times \frac{4}{3} \approx 46,7$ mm.

**Valeurs théoriques calculables**

Pour illustrer le gradient, prenons trois portes situées à $D_1 = 5$ m ($\Delta_1 = 2$ m), $D_2 = 8$ m ($\Delta_2 = 5$ m) et $D_3 = 12$ m ($\Delta_3 = 9$ m). Le rapport de grandissement est donné par la formule du chapitre : $R = \frac{S+d}{S} \times \frac{S+\Delta}{S+\Delta+d}$.
- Porte 1 : $R_1 = \frac{4}{3} \times \frac{5}{6} \approx 1,11$ (soit $+11\,\%$).
- Porte 2 : $R_2 = \frac{4}{3} \times \frac{8}{9} \approx 1,185$ (soit $+18,5\,\%$).
- Porte 3 : $R_3 = \frac{4}{3} \times \frac{12}{13} \approx 1,23$ (soit $+23\,\%$).
- Premier plan à $1,2$ m devant le sujet ($D = 1,8$ m, $\Delta = -1,2$ m) : $R_{pp} = \frac{4}{3} \times \frac{1,8}{2,8} \approx 0,857$ (soit $-14,3\,\%$).

**Ce qu'on doit observer et pourquoi**

Le sujet reste strictement de la même taille (il agit comme charnière optique). Les portes grandissent d'autant plus en pourcentage qu'elles sont loin, mais l'écart de vitesse apparente entre deux portes est maximal près du sujet. Le premier plan rétrécit, créant une contraction symétrique de part et d'autre du comédien.

**Erreurs fréquentes**

- Le comédien qui bouge (modifie $S$ et casse la compensation).
- Un rail mal nivelé qui crée des à-coups verticaux ou latéraux.
- La respiration de l'objectif (focus breathing) qui fausse la taille du sujet lors du changement de focale.
- L'absence de premier plan qui rend l'effet de « dégonflement » invisible à l'œil nu.

### Exercice 2 — Mesurer la variation de taille apparente d'un bâtiment à l'arrière-plan

**Démarche attendue**

Il s'agit de passer de la sensation à la donnée chiffrée. On cadre un bâtiment à $25$ m derrière un sujet à $S = 3,5$ m. On prépare un recul de $d = 1,2$ m. La focale théorique est $f_1 = f_0 \times \frac{4,7}{3,5} \approx 1,34 \times f_0$. On mesure la largeur d'une arête nette (ex. un balcon) en pixels sur l'image de départ et sur l'image finale.

**Valeurs théoriques calculables**

- Bâtiment à $25$ m ($\Delta = 21,5$ m) : $R = \frac{4,7}{3,5} \times \frac{25}{26,2} \approx 1,281$ (soit $+28,1\,\%$).
- *Allongement (bâtiment à 60 m)* : $\Delta = 56,5$ m. $R = \frac{4,7}{3,5} \times \frac{60}{61,2} \approx 1,316$ (soit $+31,6\,\%$).
- *Allongement (bâtiment à 10 m)* : $\Delta = 6,5$ m. $R = \frac{4,7}{3,5} \times \frac{10}{11,2} \approx 1,199$ (soit $+19,9\,\%$).

**Ce qu'on doit observer (Pourcentage vs Pixels)**

Le bâtiment à $60$ m gagne le plus en pourcentage ($+31,6\,\%$), mais s'il occupe initialement $50$ pixels, il ne gagne que $\approx 16$ pixels. Le bâtiment à $10$ m gagne moins en pourcentage ($+19,9\,\%$), mais s'il occupe initialement $200$ pixels, il gagne $\approx 40$ pixels. C'est la distinction fondamentale du chapitre : l'étage méso (proche) a un fort impact visuel en surface occupée, tandis que l'étage macro (lointain) a un fort pourcentage mais une faible surface.

**Erreurs fréquentes**

- Mesurer sur un bord flou ou mal contrasté.
- Ne pas tenir compte de la distorsion en barillet de l'objectif grand-angle initial.
- Le comédien qui avance de quelques centimètres, ce qui modifie $S$ et fausse le calcul de $f_1$.
- Confondre la variation de taille apparente avec un simple zoom numérique.

### Exercice 3 — Générer une vidéo IA avec prompt spécifiant « arrière-plan qui se comprime »

**Exemple de réponse modèle (Prompt optimisé)**

> « Plan fixe sur un homme immobile au centre du cadre, vêtu d'un manteau sombre. Il se tient dans un couloir de béton. Mouvement de caméra : recul continu sur rail pendant sept secondes, compensé par un zoom avant de sorte que la taille de l'homme reste rigoureusement identique du début à la fin. Arrière-plan qui se comprime : les portes situées à six et douze mètres derrière lui paraissent grandir et venir vers lui, tandis qu'un élément de premier plan au sol rétrécit. Perspective stable, axe droit, aucune rotation, éclairage constant, 24 i/s, format 16:9. »

**Critères d'une bonne réponse (Grille de contrôle)**

1. *Sujet verrouillé* : Le visage a exactement la même taille à l'image 1 et à l'image finale.
2. *Arrière-plan gonflé* : Les portes du fond ont visiblement grandi (compression perspective).
3. *Premier plan dégonflé* : L'élément au sol a rétréci.
4. *Intégrité temporelle* : Aucun morphing, fondu ou déformation hallucinée par le modèle entre les images.

**Analyse pédagogique**

Un modèle de génération vidéo ne possède pas de moteur de rendu 3D physique ; il prédit des pixels. Si on lui demande simplement « zoom avant », il agrandira tout le cadre, y compris le sujet. Il faut donc forcer la contrainte géométrique par le texte (« taille strictement constante », « portes à six et douze mètres ») pour qu'il simule la relation $R = \frac{f_1}{f_0} \times \frac{B}{B+d}$.

**Exercice final de synthèse**

La comparaison entre le plan réel (Exercice 1) et le plan généré (Exercice 3) montre que la réalité obéit naturellement à l'optique géométrique (la charnière optique s'impose d'elle-même par la physique de l'objectif), tandis que la génération exige une micro-direction sémantique pour approximer cette physique. C'est la preuve que la compensation n'est pas un filtre stylistique, mais bien une relation géométrique stricte entre trois distances ($S$, $d$ et $\Delta$).

## Chapitre 17 — Zoom compensé et émotion : vertige, révélation, dissociation

### Exercice 2 — Exercice 2 — Évaluation par dix spectateurs

## Démarche générale

L'exercice demande de soumettre les trois versions de l'exercice 1 à dix spectateurs, dans un ordre aléatoire, en recueillant deux données par version et par spectateur : une note d'intensité émotionnelle sur une échelle de 1 à 7, et une réponse à la question ouverte « Qu'avez-vous ressenti ? ». L'objectif est d'évaluer si l'intention narrative de chaque version est perçue de manière convergente.

## 1. Pourquoi cette question ouverte, et non une autre

L'énoncé insiste : « surtout pas "Qu'avez-vous vu ?", qui invite à décrire l'objectif au lieu de l'expérience ». Cette consigne découle directement de la distinction que le chapitre opère entre trois ordres : le fait mesurable (géométrique), l'hypothèse perceptive (tension corporelle) et la convention narrative (vertige, révélation, dissociation). Demander « qu'avez-vous vu ? » conduit le spectateur à commenter le fait mesurable (« le fond a bougé », « la focale a changé »), ce qui ne renseigne pas sur l'effet émotionnel recherché. Demander « qu'avez-vous ressenti ? » oblige à formuler une hypothèse perceptive, qui est précisément ce que le plan cherche à produire.

## 2. Traitement statistique des notes d'intensité

Pour chaque version (A, B, C), on dispose de dix notes entières ou demi-entières sur une échelle de 1 à 7. Deux grandeurs sont à relever selon l'énoncé : **la médiane** et **« l'écart entre les réponses »**.

**La médiane** est la valeur qui sépare les dix notes en deux groupes de cinq. Elle indique le niveau d'intensité typiquement perçu.

**L'écart entre les réponses** peut être mesuré de plusieurs manières, que l'énoncé ne précise pas. Deux choix sont couramment pertinents ici :

- **L'étendue** : $\text{max} - \text{min}$. Simple à calculer, elle est sensible aux valeurs extrêmes.
- **L'écart interquartile (IQR)** : $Q_3 - Q_1$, où $Q_1$ est la médiane des cinq notes inférieures et $Q_3$ la médiane des cinq notes supérieures. Plus robuste, il reflète la dispersion du noyau central des réponses.

Il est important de **préciser, dans le rendu de l'exercice, quelle mesure d'écart on a choisie**, car l'interprétation en dépend. Un IQR de 2 n'a pas le même sens qu'une étendue de 2.

### Exemple de traitement (données fictives, à titre d'illustration de la méthode)

Supposons, pour la version B, les dix notes suivantes (triées) : 2, 3, 3, 4, 4, 5, 5, 6, 6, 7.

- Médiane : moyenne des 5e et 6e valeurs, soit $(4 + 5)/2 = 4{,}5$.
- $Q_1$ (médiane des cinq valeurs inférieures 2, 3, 3, 4, 4) : $3$.
- $Q_3$ (médiane des cinq valeurs supérieures 5, 5, 6, 6, 7) : $6$.
- $\text{IQR} = 6 - 3 = 3$.
- Étendue : $7 - 2 = 5$.

Cet exemple illustre un cas de **médiane moyenne avec grand écart**, situation que l'énoncé décrit ainsi : « le plan est ambigu : certains y lisent un vertige, d'autres une révélation ».

## 3. Traitement des réponses ouvertes

Les réponses à « Qu'avez-vous ressenti ? » doivent être regroupées par **familles sémantiques** avant toute quantification. Le chapitre fournit trois grandes intentions — vertige, révélation, dissociation — mais les mots employés par les spectateurs ne coïncident pas nécessairement avec ces termes. Par exemple, « malaise », « sol qui se dérobe » et « appel du vide » relèvent tous de la famille *vertige* ; « prise de conscience », « souvenir », « quelque chose qui devient clair » relèvent de *révélation* ; « étrangeté », « irréel », « détachement » relèvent de *dissociation*.

Pour chaque version, on compte le nombre de réponses appartenant à la famille attendue. Ce décompte, croisé avec la médiane et l'écart des notes, permet de diagnostiquer le plan :

| Situation | Diagnostic | Correction prioritaire |
|:---|:---|:---|
| Médiane élevée, écart faible, famille attendue majoritaire | Intention claire | Aucune ; vérifier seulement la reproductibilité |
| Médiane moyenne, écart faible, famille attendue faible | Plan émotionnellement tiède | Revoir l'amplitude ou la durée |
| Médiane moyenne, écart élevé, familles dispersées | Plan ambigu | Corriger la direction et le son (voir ci-dessous) |
| Médiane élevée, écart élevé | Plan clivant | Décider si la division sert la scène |

## 4. Correction prioritaire en cas d'ambiguïté

L'énoncé de l'exercice reprend une recommandation du chapitre : « Dans ce cas, ne corrigez pas d'abord l'amplitude. Corrigez la *direction* et le *son*, qui portent le sens bien plus que le chiffre. » Cette phrase ne doit pas être lue comme une formule générale, mais comme une hiérarchie de corrections applicable au cas précis d'un plan ambigu. Le chapitre développe la même idée à plusieurs endroits :

- La direction (recul + zoom avant vs. avancée + zoom arrière) détermine si le fond « vient vers nous » ou « s'ouvre comme une bouche », ce qui sépare le vertige de l'appel du vide du vertige du vide qui s'élargit, et la prise de conscience du souvenir refoulé.
- Le son (basses fréquences, silence, battement) fournit le « deuxième point de vue sur la même scène » et précise l'intention là où l'image reste ouverte.

Modifier d'abord l'amplitude $A$ reviendrait à changer le *degré* de la tension sans en changer la *nature*, ce qui ne résout pas l'ambiguïté.

## 5. Critères d'une bonne réponse à l'exercice

Un corrigé complet de cet exercice doit contenir :

1. Le tableau brut des dix notes pour chaque version, dans l'ordre aléatoire de projection puis réordonné.
2. Le calcul explicite de la médiane et de la mesure d'écart choisie (étendue ou IQR), avec la mention du choix.
3. Le regroupement des réponses ouvertes en familles sémantiques, avec la liste des mots employés par les spectateurs.
4. Un diagnostic par version, croisant les trois sources (médiane, écart, familles).
5. Si une version est ambiguë, une proposition de correction portant sur la direction ou le son, justifiée par le chapitre, et non sur l'amplitude.

## Chapitre 18 — Erreurs fréquentes du zoom compensé et comment les éviter

### Exercice 1 — L'autopsie de dix dolly zooms ratés

## Démarche attendue

Cet exercice est ouvert et observationnel : il ne s'agit pas de produire un résultat numérique unique, mais d'aiguiser un regard analytique. La consigne demande de visionner dix exemples réels présentant des défauts, puis de les classifier selon la terminologie du chapitre 18. Comme les vidéos disponibles évoluent constamment sur les plateformes, le corrigé ne peut pas lister dix liens précis ; il fournit en revanche **dix cas archétypaux** couvrant l'ensemble des erreurs étudiées, ainsi que les **critères d'une bonne analyse** et un **exemple de réponse modèle** pour chaque archetype.

### Méthodologie à suivre

1. **Recherche** : utiliser des mots-clés neutres tels que « dolly zoom fail », « vertigo effect bad », « AI dolly zoom artifact ». Ne pas se limiter à une seule plateforme.
2. **Sélection** : retenir uniquement des extraits où le défaut est manifeste et identifiable dans les premières secondes. Écarter les vidéos trop courtes, trop compressées ou relevant d'un effet volontairement parodique.
3. **Pause et relevé** : mettre en pause sur une frame caractéristique, noter la timestamp, décrire le défaut avec le vocabulaire du chapitre.
4. **Diagnostic** : identifier la **cause racine** (tournage, prompt, post-production, décodage VAE).
5. **Correction** : formuler la contre-mesure précise (repères au sol, prompt positif/négatif, recadrage dynamique, stabilisation optique, etc.).

---

## Exemple de réponse modèle : dix cas archétypaux

### Cas 1 — Sujet qui grandit visiblement (erreur de synchronisation)
- **Observation** : le personnage principal occupe une proportion croissante du cadre au fil du mouvement, alors que l'arrière-plan se comprime correctement.
- **Diagnostic** : la vitesse de modification de la focale a surpassé la vitesse de translation du chariot (dolly out insuffisant par rapport au zoom in).
- **Correction plateau** : tracer des repères au sol et sur la bague de focale, répéter à vide, coordonner dolly grip et pointeur de zoom.
- **Correction prompt** : verrouiller explicitement l'ancrage spatial et l'échelle invariable du sujet.

### Cas 2 — Sujet qui rétrécit (erreur de synchronisation inverse)
- **Observation** : le personnage perd de sa présence dans le cadre, l'arrière-plan paraît « aspiré ».
- **Diagnostic** : le dolly out a été trop rapide par rapport au zoom in.
- **Correction** : recalibrer les vitesses relatives ; en post-production, appliquer un recadrage dynamique inversé (cf. exercice 2).

### Cas 3 — Flou pulsé sur le visage (suivi de point défaillant)
- **Observation** : le sujet alterne entre netteté et flou au cours du mouvement, tandis que l'arrière-plan reste lisible.
- **Diagnostic** : la profondeur de champ s'est réduite avec l'allongement de la focale (ouverture constante), et le suivi de point a décroché.
- **Correction** : fermer le diaphragme vers $f/5.6$ ou $f/8$, coupler un télémètre laser à un moteur de point.

### Cas 4 — Visage en « museau » en début de plan (mauvaise focale de départ)
- **Observation** : au départ, le nez paraît proéminent, les oreilles en retrait, les bords du visage étirés ; le visage se normalise en fin de plan.
- **Diagnostic** : focale de départ trop courte (ex. 18 mm) à trop courte distance, induisant une déformation en perspective cavalière.
- **Correction** : appliquer la **règle du point médian** : démarrer autour de 35–50 mm, zoomer vers 85–100 mm en reculant.

### Cas 5 — Visage aplati puis caricatural (mauvaise focale de départ, sens inverse)
- **Observation** : le visage commence très compressé puis se dilate grotesquement.
- **Diagnostic** : départ au téléobjectif (ex. 135 mm) avec dolly in + dézoom vers 35 mm.
- **Correction** : inverser le sens du mouvement ou choisir une focale de départ plus modérée.

### Cas 6 — Arrière-plan et sujet grandissent ensemble (confusion zoom/dolly)
- **Observation** : toute l'image subit une mise à l'échelle uniforme ; aucun parallaxe entre premier plan et arrière-plan.
- **Diagnostic** : simple zoom optique sans translation, ou translation dans le même sens que le zoom (pas d'opposition).
- **Correction** : appliquer strictement l'opposition (dolly out + zoom in, ou dolly in + zoom out) ; placer des éléments à plusieurs profondeurs pour révéler le parallaxe.

### Cas 7 — Respiration et micro-saccades (instabilité de courbe)
- **Observation** : le mouvement présente des à-coups, l'arrière-plan « pulse ».
- **Diagnostic** : rails mal alignés, bague de zoom avec graisse inégale, ou en IA, incohérence temporelle de l'échantillonnage latent.
- **Correction** : entretien matériel, Cine Lenses à résistance constante ; en post, stabilisation par flux optique et ajout d'un grain fin.

### Cas 8 — Banding sur un ciel crépusculaire (compression)
- **Observation** : bandes de couleurs saccadées dans le dégradé du ciel, qui pulsent avec le mouvement.
- **Diagnostic** : captation 8-bit à compression inter-frame agressive, révélée par la translation des pixels de l'arrière-plan.
- **Correction** : filmer en 10-bit ou RAW ; à l'export 8-bit, appliquer un dithering subtil.

### Cas 9 — Bouillonnement de textures en génération IA (artefacts VAE)
- **Observation** : les briques d'un mur, les néons d'une enseigne « bouillent » d'une frame à l'autre.
- **Diagnostic** : le décodeur VAE peine à reconstruire les basses fréquences spatiales en mouvement ; bruit latent mal corrélé temporellement.
- **Correction** : augmenter le nombre de pas d'inférence, ajouter du grain 35 mm en post, enrichir le prompt positif de micro-textures (`detailed cloudy sky, textured concrete wall, atmospheric haze`).

### Cas 10 — Morphing facial en IA (hallucination anatomique)
- **Observation** : les yeux s'écartent, la mâchoire se dilate puis se contracte au fil du mouvement.
- **Diagnostic** : le modèle a été forcé hors de sa zone d'entraînement (focale extrême type 14 mm), puis doit « dés-halluciner » lorsque la focale virtuelle évolue.
- **Correction** : spécifier `shot on 50mm lens, natural facial proportions`, limiter l'amplitude (50 mm → 85 mm), pondérer `(morphing face:1.8)` dans le prompt négatif.

---

## Critères d'une bonne réponse

Une analyse complète, pour chaque vidéo, doit contenir les cinq éléments suivants :

| Critère | Ce qui est attendu |
|---|---|
| 1. Timestamp | Indiquer la frame ou la seconde où le défaut est maximal. |
| 2. Vocabulaire du chapitre | Utiliser les termes exacts : « erreur de synchronisation », « confusion zoom/dolly », « banding », « respiration », etc. |
| 3. Cause racine | Identifier si la faute incombe au plateau, au prompt, au décodage VAE ou à la post-production. |
| 4. Correction précise | Proposer une contre-mesure actionable, pas un vœu pieux (« améliorer la qualité »). |
| 5. Cohérence optique | La correction proposée doit respecter la règle d'or : sujet de taille et position invariantes, arrière-plan en distorsion. |

## Erreurs fréquentes des étudiants

- Confondre « zoom optique » et « recadrage numérique » : un simple crop progressif n'est pas un zoom compensé.
- Attribuer à l'IA un défaut qui vient d'une compression de plateforme (le banding peut être introduit à l'export ou à l'upload).
- Oublier la dimension **temporelle** : un dolly zoom se juge sur la durée, pas sur une frame fixe.
- Proposer des corrections contradictoires (ex. « ouvrir le diaphragme » alors qu'il faut au contraire fermer pour élargir la profondeur de champ).

### Exercice 2 — Corriger une dérive de taille par recadrage dynamique

## Principe général

On dispose d'un clip dans lequel le sujet, censé conserver une taille constante dans le cadre, subit en réalité une dérive d'échelle due à un défaut de synchronisation entre le dolly et le zoom. L'objectif est de **verrouiller artificiellement** la taille du sujet en post-production, en appliquant à l'image entière une courbe d'échelle inversée de celle mesurée sur le sujet, puis en recadrant pour éliminer les bords noirs.

---

## Étapes détaillées

### Étape 1 — Import et inspection

Importer le clip dans un logiciel de montage ou d'étalonnage professionnel. Vérifier visuellement que le sujet grandit (ou rétrécit) de façon monotone sur la durée du plan. Repérer deux frames de référence : la frame initiale $t_0$ et la frame finale $t_f$.

### Étape 2 — Tracking du sujet

Placer un point de suivi (ou deux, pour mesurer une distance interne) sur un élément anatomique stable du sujet, par exemple la **distance inter-pupillaire** $d(t)$. Lancer l'analyse de mouvement pour obtenir $d(t)$ sur tout le clip.

### Étape 3 — Extraction du facteur de dérive

On définit le facteur d'échelle mesuré du sujet :
$$s(t) = \frac{d(t)}{d(t_0)}$$

Par construction, $s(t_0) = 1$. Si le sujet grandit de 15 % à la fin du clip, on a :
$$s(t_f) = 1{,}15$$

La dérive relative est :
$$\Delta = s(t_f) - 1$$

Pour un clip où le sujet grandit de 10 à 20 %, on a typiquement $\Delta \in [0{,}10\,;\, 0{,}20]$.

### Étape 4 — Courbe d'échelle inversée

Pour compenser, on applique à l'image entière un facteur d'échelle :
$$k(t) = \frac{1}{s(t)}$$

Ainsi, à la frame finale :
$$k(t_f) = \frac{1}{1{,}15} \approx 0{,}8696$$

Cela signifie que l'image est réduite à environ $87\,\%$ de sa taille initiale au moment où le sujet a grandi de $15\,\%$. Le produit des deux effets ramène le sujet à une échelle constante dans le cadre :
$$s(t) \times k(t) = 1 \quad \forall\, t$$

**Interpolation** : si la dérive est approximativement linéaire, on interpole $k(t)$ linéairement de $1$ à $k(t_f)$. Si la dérive présente des inflexions (accélération du dolly, latence moteur), on utilise une interpolation en courbe de Bézier (ease-in / ease-out) pour éviter une « respiration » résiduelle.

### Étape 5 — Gestion des bords noirs et recadrage

L'application de $k(t) < 1$ révèle des bords noirs autour de l'image. La zone utile à la frame $t$ a pour dimensions :
$$W_{\text{utile}}(t) = k(t) \cdot W_0, \qquad H_{\text{utile}}(t) = k(t) \cdot H_0$$

Pour un clip en $1920 \times 1080$ avec $k(t_f) = 0{,}87$ :
$$W_{\text{utile}}(t_f) \approx 1670 \text{ px}, \qquad H_{\text{utile}}(t_f) \approx 940 \text{ px}$$

**Stratégie de recadrage** :
- Si le clip d'origine a été tourné avec une **marge de sécurité** (safe area) d'au moins $15\,\%$, le recadrage est indolore.
- Sinon, on doit accepter une résolution de sortie inférieure, ou upscaler légèrement (au risque de perdre en netteté).
- On centre généralement le recadrage sur le sujet suivi, pour conserver la composition.

### Étape 6 — Validation

Superposer un cadre de référence fixe (cercle autour de la tête, ou grille) sur toute la durée du clip corrigé. Vérifier que :
- le sujet reste à l'intérieur du cadre de référence (taille verrouillée),
- l'arrière-plan continue de glisser (parallaxe préservé),
- aucun bord noir n'apparaît,
- aucun artefact de flux optique (ghosting, étirement) n'est introduit par la transformation.

---

## Exemple numérique complet

Données du clip :
- Résolution : $1920 \times 1080$ px
- Durée : $4$ s, soit $96$ frames à $24$ im/s
- Dérive mesurée : le sujet grandit de $12\,\%$, donc $s(t_f) = 1{,}12$

Calculs :
- $k(t_f) = \dfrac{1}{1{,}12} \approx 0{,}8929$
- Perte marginale : $1 - 0{,}8929 \approx 10{,}7\,\%$ sur chaque axe
- Dimensions utiles finales : $1920 \times 0{,}8929 \approx 1714$ px et $1080 \times 0{,}8929 \approx 964$ px
- Résolution de sortie après recadrage (en conservant le ratio 16:9) : environ $1714 \times 964$ px, soit encore largement exploitable en HD.

Courbe d'animation (interpolation linéaire) :
- Frame 0 : $k = 1{,}000$
- Frame 48 : $k \approx 0{,}946$
- Frame 96 : $k \approx 0{,}893$

---

## Ce qu'on doit observer après correction

- Le sujet **ne dérive plus** en taille : il semble ancré dans le cadre.
- L'arrière-plan **continue** de se comprimer ou de s'étirer, restaurant l'illusion du zoom compensé.
- L'image conserve une netteté acceptable (pas d'upsampling excessif).

## Erreurs fréquentes

- **Inverser le sens de la courbe** : si le sujet grandit, il faut **réduire** l'échelle globale, pas l'augmenter.
- **Appliquer une correction par à-coups** : une courbe en escalier produit une « respiration » artificielle aussi visible que le défaut initial.
- **Oublier le recadrage** : les bords noirs apparaissent dès les premières frames et trahissent la manipulation.
- **Tracker un point instable** : un coin de bouche, une mèche de cheveux ou un bijou bougent indépendamment du visage. Privilégier la distance inter-pupillaire ou la largeur du front.
- **Négliger la résolution de sortie** : si la dérive dépasse $20\,\%$, le recadrage final peut être trop destructif ; il vaut alors mieux regénérer ou retourner le plan.

### Exercice 3 — Générer et valider avec le prompt négatif étendu

## Objectif pédagogique

Cet exercice vise à faire comprendre que la génération d'un zoom compensé par un modèle de diffusion vidéo ne se pilote pas uniquement par le prompt positif : le **prompt négatif** est un garde-fou sémantique aussi important que la description de la scène. L'étudiant doit apprendre à itérer : générer, mesurer les défauts, ajuster les pondérations, régénérer.

---

## Démarche attendue

### Étape 1 — Préparation de l'environnement

Ouvrir un générateur de vidéo par IA offrant un contrôle explicite sur :
- le prompt positif et négatif avec pondérations,
- la graine (seed) de génération,
- le nombre de pas d'inférence,
- l'export en séquence d'images ou en clip non compressé.

### Étape 2 — Prompt positif (donné par le chapitre)

```
Cinematic dolly zoom, camera tracking backward while zooming in telephoto,
a detective standing still in a foggy neon-lit alleyway, background compressing,
psychological thriller atmosphere, shot on 50mm to 85mm, sharp focus on subject,
highly detailed, 8k resolution.
```

Points clés à remarquer :
- La focale de départ est explicitement bornée (50 mm → 85 mm), ce qui respecte la **règle du point médian** pour éviter les déformations faciales grotesques.
- La description impose l'opposition des mouvements : `camera tracking backward while zooming in telephoto`.
- Le sujet est décrit comme immobile (`standing still`), ce qui facilite l'ancrage spatial.

### Étape 3 — Prompt négatif complet (donné par le chapitre)

```
(subject scaling:1.5), (subject growing:1.4), (subject shrinking:1.4),
subject changing size, morphing face, distorted facial features, caricature face,
big nose, stretched edges, facial hallucination, erratic focus, out of focus subject,
blurry subject, shifting focus point, background scaling with subject, simple zoom,
digital crop, 2d zoom, uniform scaling, image breathing, jittery camera,
micro-stutters, shaky cam, non-linear speed, color banding, posterization,
macroblocking, compression artifacts, VAE artifacts, temporal flickering,
boiling textures, morphing background, melting geometry, inconsistent parallax,
flat background, lack of depth, z-fighting, ghosting, motion blur on subject,
warped anatomy.
```

Les pondérations les plus élevées ($1{,}5$ et $1{,}4$) ciblent l'erreur fatale : la variation de taille du sujet.

### Étape 4 — Génération de trois variations

Générer trois clips avec trois graines différentes, notées $S_1, S_2, S_3$. Conserver tous les autres paramètres identiques (pas d'inférence, résolution, durée). L'objectif est d'évaluer la **variance** du modèle face à un même encadrement sémantique.

### Étape 5 — Analyse critique

Importer les trois clips dans un logiciel de montage et procéder à trois tests systématiques.

#### Test A — Stabilité de la taille du sujet

Sur la première frame de chaque clip, tracer un cercle de référence autour de la tête du sujet (ou un rectangle englobant le buste). Étirer ce calque sur toute la durée. Mesurer, à intervalles réguliers, l'écart entre le contour du sujet et le contour de référence.

On définit un indicateur de dérive :
$$\varepsilon(t) = \frac{|d(t) - d(t_0)|}{d(t_0)}$$

où $d(t)$ est une dimension caractéristique du sujet (hauteur de tête, largeur d'épaules). Une génération réussie vérifie :
$$\varepsilon(t) < 3\,\% \quad \forall\, t$$

Au-delà de $5\,\%$, la dérive devient perceptible à l'œil nu.

#### Test B — Proportions faciales

Mettre en pause sur trois frames (début, milieu, fin) et comparer :
- la distance inter-pupillaire,
- le rapport hauteur/largeur du visage,
- la position relative du nez et des oreilles.

Toute variation trahit une hallucination anatomique ou une mauvaise focale virtuelle.

#### Test C — Qualité de l'arrière-plan

Inspecter les zones de dégradé (ciel, murs sombres, néons) pour détecter :
- du **banding** (bandes de couleurs saccadées),
- du **bouillonnement** (boiling) de textures d'une frame à l'autre,
- du **ghosting** autour des contours en mouvement.

---

## Exemple de réponse modèle (fictif, à titre de gabarit)

> **Seed $S_1$** : le sujet reste dans le cercle de référence ($\varepsilon_{\max} \approx 2\,\%$). Le visage conserve ses proportions. Léger bouillonnement sur les néons en fin de plan.  
> **Seed $S_2$** : dérive visible, $\varepsilon_{\max} \approx 8\,\%$, le sujet grandit. Le visage se dilate légèrement à mi-parcours.  
> **Seed $S_3$** : bonne stabilité ($\varepsilon_{\max} \approx 3\,\%$), mais banding marqué sur le mur sombre de l'arrière-plan.

**Ajustements itératifs** :
- Pour $S_2$, augmenter la pondération : `(subject growing:1.6)`, `(morphing face:1.8)`.
- Pour $S_3$, enrichir le prompt positif de micro-textures : `textured concrete wall, subtle dust particles, atmospheric haze`, et ajouter `(color banding:1.5)` au prompt négatif.
- Augmenter le nombre de pas d'inférence pour réduire le bouillonnement de $S_1$.

Relancer la génération jusqu'à obtenir au moins une variation vérifiant simultanément les trois tests.

---

## Critères d'une bonne réponse

| Critère | Attendu |
|---|---|
| 1. Protocole reproductible | Les trois seeds sont notées, les paramètres fixes sont listés. |
| 2. Mesure quantitative | L'étudiant calcule $\varepsilon(t)$ plutôt que de se fier à une impression. |
| 3. Diagnostic par défaut | Chaque défaut observé est nommé avec le vocabulaire du chapitre. |
| 4. Ajustement ciblé | Les pondérations modifiées correspondent précisément aux défauts relevés. |
| 5. Itération documentée | Les générations successives sont conservées et comparées. |

## Valeurs théoriques et ordres de grandeur à retenir

- Amplitude de focale recommandée : $50\,\text{mm} \to 85\,\text{mm}$ (écart modéré, géométrie faciale préservée).
- Dérive tolérable : $\varepsilon < 3\,\%$.
- Dérive perceptible : $\varepsilon > 5\,\%$.
- Au-delà de $10\,\%$, la correction par recadrage dynamique (exercice 2) devient coûteuse en résolution.

## Erreurs fréquentes des étudiants

- **Sur-pondérer le prompt négatif au point d'étouffer le modèle** : cumuler trop de termes à $1{,}5$ ou plus peut conduire le générateur à ignorer le prompt positif ou à produire une image grisâtre et sans relief. Prioriser la première ligne (sujet et géométrie) si le budget de tokens est limité.
- **Changer plusieurs paramètres à la fois** entre deux générations : on ne peut plus attribuer l'amélioration (ou la dégradation) à un ajustement précis.
- **Confondre graine et paramètre de qualité** : changer la seed ne corrige pas un défaut structurel du prompt ; elle ne fait qu'explorer un autre point de l'espace latent.
- **Valider sur une seule frame** : le zoom compensé est un effet temporel, la validation doit porter sur toute la durée du clip.
- **Négliger la compression d'export** : un clip parfait en sortie de générateur peut présenter du banding après ré-encodage dans un format de livraison agressif. Toujours exporter en qualité maximale pour l'analyse, puis appliquer un dithering ou un grain fin avant l'export final.

## Chapitre 19 — Zoom combiné au travelling latéral

### Exercice 1 — Travelling latéral de 5 m avec un zoom 35 → 70 mm

### Démarche attendue et préparation

1. **Installation** : Poser le rail de 5 m parallèlement à la ligne de marche. Mesurer l'écart de 3 m entre le rail et le trottoir. Vérifier le parallélisme au sol avec un mètre pour éviter toute dérive amplifiée par le zoom.
2. **Vérification du cadre** : Avant de tourner, placer la caméra à 70 mm et vérifier que le visage du partenaire (placé à 40 % de la largeur, vers la gauche pour lui laisser de l'espace) ne sort pas du cadre en fin de course.
3. **Tournage** : Le partenaire marche à vitesse constante (environ 1,2 m/s). La caméra le suit à la même vitesse sur le rail.

### Analyse des trois prises (Ce qu'on doit observer)

- **Prise 1 (Mouvements simultanés et linéaires)** : Le rail et le zoom démarrent et s'arrêtent exactement ensemble à vitesse constante.
  - *Observation* : Le mouvement paraît mécanique, voire robotique. Le fond accélère de façon régulière. Le personnage semble « changer de rythme » de manière artificielle, comme si une machine l'entraînait.
- **Prise 2 (Décalage de 0,5 s du zoom)** : Le rail démarre seul, puis le zoom s'active.
  - *Observation* : Le spectateur perçoit d'abord le déplacement physique (le travelling), puis ressent le resserrement optique comme une intensification de l'attention. Le « changement de rythme » psychologique intervient vers 0,5 s - 1,0 s, donnant l'impression que la marche du personnage prend soudain un sens nouveau, une urgence intérieure.
- **Prise 3 (Zoom en ease-out, rail en S)** : Le rail accélère puis décélère doucement (courbe en S). Le zoom démarre vivement puis ralentit jusqu'à l'arrêt (ease-out).
  - *Observation* : C'est la prise la plus organique. Le fond accélère fortement au début puis se stabilise, tandis que la caméra « verrouille » le visage en douceur. Le changement de rythme n'est plus subi mais intériorisé : c'est le regard qui trouve sa cible.

### Erreurs fréquentes

- **Oubli du repérage à 70 mm** : Le personnage sort du cadre à droite en fin de plan car l'espace libre s'est réduit avec le zoom avant.
- **Défaut de parallélisme** : À 70 mm, un écart de quelques centimètres du rail transforme le suivi en rattrapage (le personnage monte ou descend dans le cadre).
- **Respiration de l'objectif** : Si l'optique n'est pas cinéma, la mise au point peut varier légèrement, rendant le visage « mou » en fin de zoom.

### Critère de réussite

Le visage reste parfaitement stable à sa position initiale (ex: à 40 % de la largeur). Le spectateur a l'illusion que le personnage marche plus vite ou avec plus de détermination, alors que ses pas n'ont pas changé de fréquence.

### Exercice 3 — Générer une vidéo IA avec travelling et zoom simultanés

### Démarche attendue (Rédaction du prompt)

L'exercice demande de rédiger une invite de génération (prompt) où les deux mouvements (translation et zoom) sont indissociables. Le texte doit intégrer les contraintes techniques pour forcer le modèle à respecter la physique optique décrite dans le chapitre.

**Exemple de prompt modèle :**

> « Travelling latéral de gauche à droite à hauteur d'épaule, caméra maintenant un piéton au même point du cadre, zoom avant de 35 mm à 70 mm pendant huit secondes, arrière-plan défilant de plus en plus vite, profondeur de champ qui se resserre, cinématographique, lumière naturelle. Sujet verrouillé à 40 % de la largeur du cadre, aucune correction de cadrage, défilement parallèle du décor, vitesse angulaire multipliée par la focale. »

### Critères d'une bonne réponse

1. **Liaison explicite** : Le prompt ne doit pas séparer les actions (« la caméra avance, puis elle zoome »). Les verbes doivent être simultanés (« travelling... zoom avant simultané... »).
2. **Contraintes de cadrage** : Ajout de la mention « sujet verrouillé à 40 % » pour éviter que l'IA ne recentre le personnage ou ne le perde en fin de zoom.
3. **Physique du défilement** : Ajout de « vitesse angulaire multipliée par la focale » pour forcer l'accélération apparente du fond, que les modèles ont tendance à ignorer (ils font souvent un simple zoom sans modifier la vitesse de défilement).

### Analyse des trois points de vérification (Ce qu'on observe sur les générations)

- **Le personnage dérive-t-il horizontalement ?**
  - *Problème fréquent* : L'IA a tendance à recentrer le sujet ou à le laisser dériver vers la droite car elle ne comprend pas la notion de « suivi à vitesse égale ».
  - *Correction* : Si dérive observée, renforcer le prompt avec « sujet strictement ancré à l'intersection des tiers gauche, aucun panoramique ».
- **Le fond accélère-t-il réellement ?**
  - *Problème fréquent* : Le décor zoome mais les éléments (poteaux, passants) défilent à la même vitesse qu'au début. L'effet de « glissement » est absent.
  - *Correction* : Préciser « les éléments du premier plan traversent l'image de plus en plus vite à mesure que la focale augmente ».
- **La focale finale tient-elle le cadre ?**
  - *Problème fréquent* : À 70 mm, le champ est très réduit. L'IA peut générer un visage coupé ou un cadre qui ne correspond plus à une optique de 70 mm (déformation des perspectives incorrecte).
  - *Correction* : Vérifier visuellement que la compression des plans arrière et l'isolement du sujet correspondent bien à une longue focale.

### Erreurs fréquentes dans la rédaction

- Utiliser des termes trop techniques non compris par le modèle (ex: « courbe en S », « profilage ease-out ») au lieu de décrire l'effet visuel (« le mouvement s'intensifie puis se verrouille en douceur »).
- Oublier de préciser la durée (« huit secondes »), ce qui pousse l'IA à générer un mouvement trop rapide, ruinant l'effet de glissement progressif.

## Chapitre 20 — Zoom combiné au panoramique

### Exercice 1 — Panoramique de 90° avec zoom 50 → 100 mm

## Exercice 1 — Corrigé détaillé

### 1. Compréhension de l'objectif

L'exercice demande de **maintenir constante la taille de l'acteur dans le cadre** alors qu'il s'éloigne en diagonale. Puisque la taille apparente d'un sujet est proportionnelle au rapport $\dfrac{f}{d}$ (focale $f$ divisée par la distance $d$), doubler la focale (de 50 mm à 100 mm) impose que la distance du sujet à la caméra **double également** entre le début et la fin du mouvement.

$$\frac{f_{\text{départ}}}{d_{\text{départ}}} = \frac{f_{\text{arrivée}}}{d_{\text{arrivée}}} \quad \Longrightarrow \quad d_{\text{arrivée}} = d_{\text{départ}} \times \frac{f_{\text{arrivée}}}{f_{\text{départ}}}$$

Avec $d_{\text{départ}} = 3\,\text{m}$, $f_{\text{départ}} = 50\,\text{mm}$ et $f_{\text{arrivée}} = 100\,\text{mm}$ :

$$d_{\text{arrivée}} = 3 \times \frac{100}{50} = 6\,\text{m}$$

**Valeur théorique attendue** : l'acteur doit terminer son trajet à environ **6 m** de la caméra pour que le zoom 50 → 100 mm compense exactement son éloignement.

---

### 2. Démarche pratique attendue

1. **Placement initial.** L'acteur est positionné à 3 m de la caméra, légèrement à droite du cadre (par exemple au tiers droit). La caméra est sur trépied à tête fluide, cadrage en plan moyen à 50 mm.
2. **Trajectoire de l'acteur.** Il marche en diagonale vers la **gauche et vers l'arrière**, de sorte qu'en 6 à 8 secondes il traverse le cadre de droite à gauche (panoramique de 90° de la droite vers la gauche) tout en s'éloignant jusqu'à environ 6 m.
3. **Coordination des mouvements.**
   - Le panoramique commence **dès le premier pas** de l'acteur, à vitesse angulaire régulière.
   - Le zoom démarre avec un **léger retard** (environ un dixième de seconde, conformément à la recommandation du chapitre) et se termine légèrement avant la fin du panoramique.
   - Vitesse angulaire indicative : $\dfrac{90°}{7\,\text{s}} \approx 13\,°/\text{s}$.
   - Vitesse moyenne de zoom : $\dfrac{100 - 50}{7} \approx 7{,}1\,\text{mm/s}$.
4. **Fin du mouvement.** L'acteur est centré horizontalement à 100 mm, à 6 m, en plan plus serré qu'au départ mais de **même taille dans le cadre**.

---

### 3. Ce que l'on doit observer

- **Stabilité de la taille** du sujet dans le cadre (tolérance : $\pm 10\,\%$).
- **Fluidité** du panoramique : aucun à-coup, vitesse angulaire constante.
- **Progressivité** du zoom : aucune marche visible, aucune accélération brutale.
- **Centrage horizontal** maintenu : l'acteur reste au centre (ou au tiers) du cadre pendant toute la durée.
- **Transformation des lignes de fuite** : les lignes de l'environnement pivotent et se compriment simultanément (effet décrit dans la section *Lignes de fuite qui pivotent et se compriment* du chapitre).

---

### 4. Erreurs fréquentes à repérer

| Erreur | Cause probable | Correction |
|---|---|---|
| L'acteur grossit dans le cadre | Zoom trop rapide par rapport à l'éloignement réel | Ralentir le zoom, vérifier que $d_{\text{finale}} \approx 6\,\text{m}$ |
| L'acteur rétrécit dans le cadre | Zoom trop lent, ou acteur s'éloignant trop vite | Accélérer légèrement le zoom, ou ralentir l'acteur |
| Saccades visibles | Tête fluide mal réglée ou opérateur crispé | Régler la traînée de la tête fluide, répéter le geste |
| Paliers de zoom | Bague de zoom actionnée par à-coups | Entraînement de la main gauche en rotation continue |
| Zoom qui démarre avant le panoramique | Mauvaise synchronisation | Appliquer le décalage recommandé : zoom démarrant $\approx 0{,}1\,\text{s}$ après le pano |
| Perte du sujet du cadre | Vitesse angulaire mal adaptée à la vitesse de l'acteur | Anticiper en observant les épaules et le regard de l'acteur |

---

### 5. Répétitions et progression

L'énoncé recommande **dix prises minimum**, les trois premières étant normalement ratées. C'est cohérent avec la nature de l'exercice : il s'agit d'un **apprentissage moteur** (cf. conclusion du chapitre, sur la « mémoire musculaire »). Une bonne séance se déroule ainsi :

- Prises 1 à 3 : exploration, identification du défaut principal (souvent la désynchronisation).
- Prises 4 à 6 : correction du défaut, recherche de fluidité.
- Prises 7 à 10 : consolidation, recherche d'organicité (démarrage légèrement retardé du zoom, fin du panoramique stabilisée une fraction de seconde avant la fin du zoom, conformément au chapitre).

---

### 6. Critères de validation finale

Un plan est jugé réussi lorsqu'il satisfait **simultanément** les quatre critères de l'énoncé :

1. $\left|\dfrac{h_{\text{finale}} - h_{\text{initiale}}}{h_{\text{initiale}}}\right| \leq 10\,\%$ (où $h$ désigne la hauteur du sujet dans le cadre) ;
2. panoramique fluide, sans à-coups ;
3. zoom progressif, sans paliers ;
4. acteur centré horizontalement sur toute la durée.

### Exercice 2 — Calcul de la vitesse de zoom compensatoire

## Exercice 2 — Calcul de la vitesse de zoom compensatoire

### Objectif
Déterminer mathématiquement la vitesse de zoom nécessaire pour compenser l'éloignement d'un sujet pendant un panoramique, en maintenant sa taille constante dans le cadre.

---

### Étape 1 : Déterminer la distance finale du personnage

**Données :**
- Vitesse latérale du personnage : $v = 1{,}5$ m/s
- Distance initiale : $d_0 = 4$ m
- Durée du mouvement : $T = 6$ s

Le personnage se déplace perpendiculairement à l'axe initial de la caméra. En 6 secondes, il parcourt une distance latérale :

$$x = v \times T = 1{,}5 \times 6 = 9 \text{ m}$$

Sa distance finale par rapport à la caméra se calcule avec le théorème de Pythagore :

$$d_f = \sqrt{d_0^2 + x^2} = \sqrt{4^2 + 9^2} = \sqrt{16 + 81} = \sqrt{97} \approx 9{,}85 \text{ m}$$

**Résultat :** Le personnage passe de 4 m à environ 9,85 m de la caméra.

---

### Étape 2 : Déterminer le rapport de grossissement nécessaire

La taille d'un sujet dans le cadre est inversement proportionnelle à sa distance et directement proportionnelle à la focale. Pour maintenir cette taille constante lorsque la distance augmente, il faut augmenter la focale dans les mêmes proportions :

$$\frac{f_f}{f_0} = \frac{d_f}{d_0}$$

Le rapport de grossissement nécessaire est donc :

$$k = \frac{d_f}{d_0} = \frac{9{,}85}{4} \approx 2{,}46$$

**Résultat :** Il faut multiplier la focale par un facteur d'environ 2,46.

---

### Étape 3 : Déterminer la focale d'arrivée

Avec une focale de départ de $f_0 = 50$ mm :

$$f_f = f_0 \times k = 50 \times 2{,}46 \approx 123 \text{ mm}$$

**Résultat :** La focale d'arrivée doit être d'environ 123 mm.

---

### Étape 4 : Déterminer la vitesse moyenne de zoom

La variation totale de focale est :

$$\Delta f = f_f - f_0 = 123 - 50 = 73 \text{ mm}$$

Sur une durée de 6 secondes, la vitesse moyenne de zoom est :

$$\bar{v}_z = \frac{\Delta f}{T} = \frac{73}{6} \approx 12{,}2 \text{ mm/s}$$

**Résultat :** La vitesse moyenne de zoom est d'environ 12,2 mm/s.

---

### Analyse approfondie : Vitesse instantanée de zoom

**Nuance importante :** La vitesse de 12,2 mm/s est une moyenne. En réalité, la distance du personnage n'augmente pas linéairement — elle suit une courbe en racine carrée. La vitesse de zoom idéale n'est donc pas constante.

#### Modélisation mathématique

À l'instant $t$, la position latérale du personnage est :

$$x(t) = v \cdot t = 1{,}5 \cdot t$$

Sa distance à la caméra est :

$$d(t) = \sqrt{d_0^2 + x(t)^2} = \sqrt{16 + 2{,}25 \cdot t^2}$$

Pour maintenir la taille constante, la focale doit être proportionnelle à la distance :

$$f(t) = f_0 \cdot \frac{d(t)}{d_0} = 50 \cdot \frac{\sqrt{16 + 2{,}25 \cdot t^2}}{4} = 12{,}5 \cdot \sqrt{16 + 2{,}25 \cdot t^2}$$

La vitesse instantanée de zoom est la dérivée de $f(t)$ par rapport au temps :

$$v_z(t) = \frac{df}{dt} = 12{,}5 \cdot \frac{2{,}25 \cdot t}{\sqrt{16 + 2{,}25 \cdot t^2}} = \frac{28{,}125 \cdot t}{\sqrt{16 + 2{,}25 \cdot t^2}}$$

#### Valeurs remarquables

| Instant $t$ (s) | Distance $d(t)$ (m) | Focale $f(t)$ (mm) | Vitesse $v_z(t)$ (mm/s) |
|:---:|:---:|:---:|:---:|
| 0 | 4,00 | 50,0 | 0,00 |
| 2 | 5,00 | 62,5 | 11,25 |
| 4 | 7,21 | 90,1 | 15,60 |
| 6 | 9,85 | 123,1 | 17,13 |

**Calculs détaillés pour $t = 2$ s :**

$$v_z(2) = \frac{28{,}125 \times 2}{\sqrt{16 + 2{,}25 \times 4}} = \frac{56{,}25}{\sqrt{16 + 9}} = \frac{56{,}25}{\sqrt{25}} = \frac{56{,}25}{5} = 11{,}25 \text{ mm/s}$$

**Calculs détaillés pour $t = 4$ s :**

$$v_z(4) = \frac{28{,}125 \times 4}{\sqrt{16 + 2{,}25 \times 16}} = \frac{112{,}5}{\sqrt{16 + 36}} = \frac{112{,}5}{\sqrt{52}} \approx \frac{112{,}5}{7{,}211} \approx 15{,}60 \text{ mm/s}$$

**Calculs détaillés pour $t = 6$ s :**

$$v_z(6) = \frac{28{,}125 \times 6}{\sqrt{16 + 2{,}25 \times 36}} = \frac{168{,}75}{\sqrt{16 + 81}} = \frac{168{,}75}{\sqrt{97}} \approx \frac{168{,}75}{9{,}849} \approx 17{,}13 \text{ mm/s}$$

#### Interprétation

La vitesse de zoom augmente progressivement au cours du mouvement :
- Elle est nulle au début ($t = 0$), car le personnage ne s'éloigne pas encore radicalement
- Elle atteint 11,25 mm/s à mi-parcours ($t = 2$ s)
- Elle s'accélère pour atteindre 17,13 mm/s à la fin ($t = 6$ s)

Pour un résultat parfait, il faudrait appliquer une courbe d'accélération progressive au zoom. Cependant, dans la pratique, une vitesse constante de 12,2 mm/s donne un résultat tout à fait acceptable, car l'œil humain tolère de légères variations de taille du sujet.

---

### Variante : Éloignement radial (sans panoramique)

**Nouveau scénario :** Le personnage s'éloigne en ligne droite directement loin de la caméra, à la même vitesse de 1,5 m/s, sans déplacement latéral.

Dans ce cas, la distance augmente linéairement :

$$d(t) = d_0 + v \cdot t = 4 + 1{,}5 \cdot t$$

La focale nécessaire est :

$$f(t) = f_0 \cdot \frac{d(t)}{d_0} = 50 \cdot \frac{4 + 1{,}5 \cdot t}{4} = 50 + 18{,}75 \cdot t$$

La vitesse de zoom est la dérivée :

$$v_z(t) = \frac{df}{dt} = 18{,}75 \text{ mm/s}$$

**Résultat :** La vitesse de zoom est constante à 18,75 mm/s.

À $t = 6$ s, la focale atteinte est :

$$f(6) = 50 + 18{,}75 \times 6 = 50 + 112{,}5 = 162{,}5 \text{ mm}$$

**Conclusion :** C'est une différence fondamentale entre l'éloignement radial (vitesse de zoom constante) et l'éloignement diagonal avec panoramique (vitesse de zoom croissante). Dans le second cas, la composante latérale du mouvement fait que le personnage s'éloigne moins vite au début, puis de plus en plus vite à mesure qu'il progresse.

---

### Résumé des résultats

**Cas principal (éloignement diagonal avec panoramique) :**
- Distance finale : $\sqrt{97} \approx 9{,}85$ m
- Facteur de zoom : $\approx 2{,}46$
- Focale d'arrivée : $\approx 123$ mm
- Vitesse moyenne : $\approx 12{,}2$ mm/s
- Vitesse instantanée : croissante, de 0 à 17,13 mm/s

**Variante (éloignement radial sans panoramique) :**
- Distance finale : $4 + 9 = 13$ m
- Focale d'arrivée : 162,5 mm
- Vitesse de zoom : constante à 18,75 mm/s

### Exercice 3 — Générer une vidéo avec panoramique et zoom combinés

## Exercice 3 — Corrigé détaillé

> Exercice pratique et ouvert. On ne peut pas inventer de mesures ni de résultats de génération : ce corrigé décrit la **démarche attendue**, les **critères d'analyse**, les **valeurs théoriques vérifiables**, les **erreurs fréquentes**, et fournit une **réponse modèle** pour chaque étape.

---

### Étape 1 — Rédaction du prompt : analyse du modèle proposé

Le prompt modèle fourni par l'énoncé contient les éléments attendus d'un bon prompt combinant panoramique et zoom :

| Élément du prompt | Rôle technique |
|---|---|
| « plan cinématographique continu, caméra sur trépied » | Impose une caméra fixe en position, excluant travelling et caméra portée |
| « panoramique horizontal de gauche à droite » | Définit la direction et l'axe de rotation |
| « zoom avant progressif de 35 mm à 85 mm » | Spécifie une **variation optique de focale** (et non un recadrage numérique) |
| « sur la durée du plan » | Impose une variation continue sur toute la durée |
| « personnage reste centré » | Contrainte de cadrage |
| « lignes de fuite pivotent et se compriment » | Description de l'effet géométrique attendu (cf. chapitre) |
| « durée : 6 secondes » | Paramètre temporel explicite |

**Valeurs théoriques vérifiables** :
- Rapport de grossissement du zoom : $\dfrac{85}{35} \approx 2{,}43$.
- Variation de focale : $85 - 35 = 50\,\text{mm}$ sur 6 s, soit une vitesse moyenne de $\dfrac{50}{6} \approx 8{,}3\,\text{mm/s}$.
- Angle de champ horizontal approximatif (plein format 24 × 36) : passe d'environ 54° à 35 mm à environ 24° à 85 mm, soit un rétrécissement perceptible de l'espace couvert.

**Exemple de réponse modèle** pour cette étape : l'étudiant doit être capable de **justifier chaque élément** du prompt et, le cas échéant, de l'adapter à une autre situation (par exemple un paysage, un dialogue) en conservant la même structure : *type de plan + sujet + décor + mouvement de caméra + variation de focale + durée + ambiance*.

---

### Étape 2 — Analyse du résultat : grille d'observation

L'étudiant doit visionner la vidéo générée et remplir une grille structurée autour des quatre points de l'énoncé.

#### 2.1 Fluidité du panoramique
- **Attendu** : rotation régulière, vitesse angulaire constante (environ $\dfrac{\Delta\theta}{6}\,°/\text{s}$ selon l'angle parcouru).
- **Défaut typique** : micro-saccades, surtout au-delà de 4 secondes de génération, dues à la difficulté des modèles à maintenir une rotation cohérente sur la durée.
- **Critère** : absence de sauts d'orientation visibles à l'œil nu.

#### 2.2 Nature du zoom
- **Attendu** : véritable variation d'angle de champ (compression des perspectives, modification de la profondeur apparente).
- **Défaut typique** : le modèle interprète « zoom » comme un **recadrage numérique** (cf. chapitre 3). Dans ce cas, les perspectives ne changent pas : seul le cadrage est rogné.
- **Test discriminant** : observer les **lignes de fuite**. Si elles se compriment (convergence plus marquée, fond « rapproché »), c'est un vrai zoom optique. Si elles gardent la même géométrie et que seul le cadre se resserre, c'est un recadrage numérique.

#### 2.3 Cohérence des lignes de fuite
- **Attendu** : les lignes horizontales de la rue pivotent **et** se compriment simultanément (double transformation décrite dans le chapitre).
- **Défaut typique** : torsions irréalistes des façades, droites qui deviennent courbes, incohérences géométriques entre le début et la fin du plan.
- **Critère** : les lignes architecturales restent droites et leur évolution est monotone (pas de retour en arrière).

#### 2.4 Stabilité du personnage
- **Attendu** : proportions corporelles et visage constants pendant toute la durée.
- **Défaut typique** : micro-dérives des proportions aux focales extrêmes (tête qui grossit, membres qui s'allongent), surtout vers 85 mm.
- **Critère** : aucun changement anatomique visible entre la première et la dernière image.

**Exemple de réponse modèle** pour cette étape :

> « Le panoramique est globalement fluide mais présente de légères saccades autour de la 4ᵉ seconde. Le zoom est bien interprété comme une variation optique : les lignes de fuite de la rue se compriment visiblement. En revanche, le visage du personnage se déforme légèrement à partir de 70 mm, et une façade en arrière-plan présente une courbure incohérente pendant le mouvement. »

---

### Étape 3 — Itération : stratégies de reformulation

Pour chaque défaut observé, l'énoncé propose une stratégie précise. Voici leur justification :

| Défaut observé | Reformulation recommandée | Justification |
|---|---|---|
| Panoramique saccadé | Ajouter « mouvement extrêmement fluide, vitesse angulaire constante » | Force le modèle à privilégier une interpolation régulière |
| Zoom interprété comme recadrage | Remplacer par « objectif zoom optique 35-85 mm, variation continue de la focale » | Termine la confusion sémantique autour du mot « zoom » |
| Lignes de fuite incohérentes | Simplifier le décor : « route de campagne bordée d'arbres » | Les arbres offrent des lignes de fuite plus simples et moins texturées que des façades anciennes |
| Personnage instable | Ajouter « apparence du personnage strictement constante » ou réduire l'amplitude du zoom | Limite la plage de focale et donc les dérives de proportions |

**Principe général d'itération** : ne modifier **qu'un seul paramètre** à la fois entre deux générations, afin d'isoler la cause du défaut. Modifier simultanément le décor, la durée et la formulation du zoom rend l'analyse impossible.

**Exemple de réponse modèle** pour un prompt itéré (cas d'un zoom mal interprété) :

> « Plan cinématographique continu, caméra sur trépied. Un homme en manteau sombre marche lentement le long d'une route de campagne bordée d'arbres, en fin d'après-midi, lumière dorée. La caméra effectue un panoramique horizontal de gauche à droite pour le suivre, combiné à une **variation continue de la distance focale d'un objectif zoom optique, passant de 35 mm à 85 mm** sur la durée du plan. Mouvement extrêmement fluide, vitesse angulaire constante. Le personnage reste centré, sa taille augmente légèrement. Durée : 6 secondes. »

---

### Étape 4 — Comparaison : méthode

L'étudiant doit générer **trois versions** et les comparer selon trois axes indépendants :

1. **Fluidité du panoramique** : lequel des trois plans présente la rotation la plus régulière ?
2. **Fidélité du zoom** : lequel reproduit le mieux une variation optique de focale (compression des perspectives, et non simple recadrage) ?
3. **Cohérence spatiale** : lequel maintient le mieux la géométrie du décor et la stabilité du personnage ?

**Méthode recommandée** :
- Générer les trois versions avec des variations **mutuellement exclusives** (une seule différence de formulation à la fois).
- Les visionner **côte à côte**, dans le désordre, pour éviter tout biais de préférence.
- Noter dans un carnet, pour chaque version, les trois critères ci-dessus sous forme de grille.
- Conclure en identifiant la formulation la plus robuste.

**Exemple de réponse modèle** pour cette étape :

> « Version A (prompt initial) : panoramique correct, zoom interprété comme un recadrage, lignes de fuite non comprimées. Version B (ajout de *objectif zoom optique*) : zoom correctement optique, mais saccades vers 4 s. Version C (décor simplifié en route de campagne) : lignes de fuite parfaitement cohérentes, zoom optique, mais personnage légèrement instable. Conclusion : la combinaison des formulations B et C serait idéale pour une itération suivante. »

---

### Erreurs fréquentes à éviter

1. **Inventer des mesures** (par exemple prétendre que « le zoom fait exactement 8,4 mm/s dans la version générée ») : on ne mesure pas sur une vidéo générée, on observe des comportements visuels.
2. **Modifier plusieurs paramètres à la fois** lors de l'itération, ce qui interdit toute conclusion causale.
3. **Confondre recadrage numérique et zoom optique** : bien appliquer le test des lignes de fuite décrit à l'étape 2.
4. **Attribuer au modèle une intention** (« il a compris que… ») : se limiter à décrire ce qui est visible à l'écran.
5. **Négliger l'organicité** mentionnée dans la conclusion du chapitre : un mouvement trop parfaitement linéaire trahit souvent son origine synthétique. Une bonne version générée présente un léger décalage temporel entre le début du panoramique et celui du zoom, conforme à la recommandation du chapitre (démarrage du zoom environ un dixième de seconde après le panoramique).

---

### Critères d'une bonne réponse (synthèse)

Une copie satisfaisante pour cet exercice doit :
- justifier chaque élément du prompt initial par un paramètre technique du chapitre ;
- appliquer la grille d'analyse aux quatre points (fluidité, nature du zoom, lignes de fuite, stabilité) ;
- proposer au moins une itération ciblée sur un seul défaut identifié ;
- comparer les versions selon les trois axes demandés, avec des observations factuelles ;
- ne jamais inventer de mesures ni de noms d'outils.

## Chapitre 21 — Zoom et steadicam : fluidité organique

### Exercice 1 — Plan-séquence de 60 secondes, trois zooms lents

## Corrigé détaillé — Exercice 1

### 1. Vitesses de zoom attendues

L'énoncé impose trois segments de zoom à des instants précis. On calcule la vitesse linéaire de variation de focale $v = \frac{\Delta f}{\Delta t}$ pour chacun :

| Zoom | Intervalle | $\Delta f$ | $\Delta t$ | Vitesse $v$ |
|------|-----------|-----------|-----------|-------------|
| 1 | $t = 10$ s à $t = 20$ s | $50 - 24 = +26$ mm | $10$ s | $v_1 = +2{,}6$ mm/s |
| 2 | $t = 30$ s à $t = 40$ s | $35 - 50 = -15$ mm | $10$ s | $v_2 = -1{,}5$ mm/s |
| 3 | $t = 45$ s à $t = 58$ s | $85 - 35 = +50$ mm | $13$ s | $v_3 \approx +3{,}85$ mm/s |

**Remarque sur la régularité.** Le chapitre indique, pour un zoom manuel en plan-séquence : « L'opérateur doit maintenir une vitesse angulaire constante de la bague de zoom. » La consigne de l'exercice s'inscrit dans cette exigence : sur chaque segment, la vitesse doit être aussi constante que possible. Les courbes expressives (accélération puis décélération) évoquées dans le chapitre concernent une *approche alternative* pour les zooms programmés sur gimbal motorisé, et non la consigne de base du zoom manuel tel que demandé ici.

### 2. Synchronisation respiratoire

Le chapitre situe la fréquence respiratoire au repos entre $0{,}2$ et $0{,}3$ Hz, soit une période de $3{,}3$ à $5$ s. L'énoncé demande de caler chaque zoom sur **4 ou 5 cycles complets**. On en déduit la période respiratoire cible $T$ et la fréquence $f$ pour chaque segment :

| Zoom | Durée | 5 cycles | 4 cycles | Fréquence cible |
|------|-------|----------|----------|-----------------|
| 1 | $10$ s | $T = 2{,}0$ s | $T = 2{,}5$ s | $0{,}40$–$0{,}50$ Hz |
| 2 | $10$ s | $T = 2{,}0$ s | $T = 2{,}5$ s | $0{,}40$–$0{,}50$ Hz |
| 3 | $13$ s | $T = 2{,}6$ s | $T = 3{,}25$ s | $0{,}31$–$0{,}38$ Hz |

**Interprétation.** Pour les zooms 1 et 2 (10 s), l'opérateur doit adopter une respiration légèrement plus rapide que son rythme de repos (environ $0{,}45$ Hz contre $0{,}25$ Hz). Pour le zoom 3 (13 s), la fréquence cible ($0{,}31$–$0{,}38$ Hz) se rapproche davantage du repos. Cette modulation consciente du souffle est précisément ce que le chapitre décrit comme une « synchronisation [qui] transforme le souffle en métronome interne ».

**Cohérence avec le chapitre.** Les micro-oscillations respiratoires transmises au steadicam se situent autour de $0{,}2$–$0{,}3$ Hz au repos. Caler le zoom 3 sur 4 cycles à $3{,}25$ s (soit $0{,}31$ Hz) reste dans une plage compatible avec ces valeurs ; pour les zooms 1 et 2, l'opérateur doit volontairement accélérer son souffle, ce qui demande un entraînement spécifique.

### 3. Critères d'évaluation de la continuité

L'énoncé invite à juger la **continuité** avant la netteté. Trois niveaux de lecture sont attendus au visionnage :

**Niveau 1 — Continuité optique.** Le zoom paraît-il naître du déplacement ou s'impose-t-il comme une opération séparée ? Un zoom organique ne se distingue pas du mouvement de la caméra : les deux forment un seul geste. Si l'œil perçoit un « démarrage » du zoom (un instant où le cadre change de régime sans que le corps n'en soit la cause), le plan est raté.

**Niveau 2 — Dissociation de l'attention.** Le chapitre décrit la répartition de l'attention entre cinq variables (déplacement, cadrage, horizon, fluidité, zoom). L'énoncé demande de repérer « la seconde exacte où votre attention a basculé de la marche vers la bague ». C'est le moment critique : dès que l'opérateur pense au zoom en tant que tel, le geste global perd sa cohérence, car le cerveau ne pilote plus les cinq variables en parallèle mais bascule en mode séquentiel. Cette bascule se traduit souvent par un micro-ralentissement de la marche ou un raidissement du buste, visible à l'image.

**Niveau 3 — Transitions entre zooms.** Les phases de transition (de $t = 20$ à $t = 30$ s, de $t = 40$ à $t = 45$ s, et de $t = 58$ à $t = 60$ s) sont des moments où l'opérateur ne zoome pas mais doit maintenir la continuité du déplacement et du cadrage. Un piège fréquent consiste à « relâcher » l'attention pendant ces intervalles, ce qui se traduit par une dérive du cadre ou un changement de vitesse de marche.

### 4. Erreurs fréquentes

- **Vitesse non constante sur un segment.** Le zoom accélère en milieu de course ou décélère en fin de course. Le chapitre insiste sur la vitesse angulaire constante de la bague ; toute variation involontaire trahit l'effort conscient.
- **Respiration bloquée.** Tenter de bloquer le souffle pour « stabiliser » le plan produit l'effet inverse : tension musculaire, micro-tremblements, et perte de fluidité après quelques secondes. Le chapitre précise qu'« on ne peut pas bloquer sa respiration pendant soixante secondes sans compromettre sa concentration et sa coordination motrice ».
- **Anticipation du zoom suivant.** Pendant le zoom 1, l'opérateur pense déjà au zoom 2. Cette projection mentale se traduit par une accélération involontaire en fin de segment, comme si le corps voulait « en finir » pour passer à la suite.
- **Négligence de l'ergonomie de l'objectif.** Le chapitre souligne que la position de la bague de zoom et sa course conditionnent la faisabilité du geste. Un objectif photographique à course courte rend le zoom ultra-lent (2,6 mm/s) presque impossible sans à-coups, tandis qu'un objectif cinéma à course longue permet un contrôle plus fin.
- **Déséquilibre induit par le zoom.** Le chapitre rappelle que « le zoom en steadicam modifie le centre de gravité de l'ensemble caméra-objectif ». Sur le zoom 3 (50 mm de variation, la plus importante), ce déplacement de masse est maximal et peut provoquer une dérive du cadre si l'opérateur ne l'anticipe pas par des micro-ajustements du cardan.

### 5. Résultat attendu

Un plan réussi présente : trois zooms à vitesses constantes ($+2{,}6$, $-1{,}5$, $+3{,}85$ mm/s), calés sur 4 à 5 cycles respiratoires chacun, sans que l'œil du spectateur ne perçoive de rupture entre le déplacement corporel et la modification optique. Le plan donne la sensation d'un seul geste continu, où le zoom « respire » avec l'opérateur plutôt que de s'y superposer.

### Exercice 2 — Gimbal contre steadicam : évaluation de la stabilité

## Nature de l'exercice

Exercice **expérimental et comparatif**. On ne demande pas de désigner un vainqueur, mais d'établir une grille d'observation rigoureuse et d'interpréter les différences à la lumière de l'intention narrative. Aucune mesure n'est inventée : seules les **valeurs théoriques attendues** et la **démarche** sont décrites.

---

## 1. Protocole expérimental

### Conditions fixes (identiques entre les deux prises)
- Même trajet, même longueur, même vitesse de déplacement.
- Même courbe de zoom (par exemple un zoom avant unique, $24 \rightarrow 70\,\text{mm}$ sur 20 s, soit $v_f = 2{,}3\,\text{mm/s}$).
- Sujet immobile placé à $d = 3\,\text{m}$ de la caméra.
- Repère vertical net dans le cadre (arête de porte, pilier, tronc).
- Même objectif si possible, ou deux objectifs de même plage focale.
- Éclairage identique (tourner les deux prises à la suite, sans changement de lumière).

### Configurations comparées
- **A — Gimbal motorisé + zoom télécommandé** : un opérateur marche, un assistant pilote le zoom à distance.
- **B — Steadicam traditionnel + zoom manuel** : un opérateur unique marche et zoome simultanément.

---

## 2. Les trois critères d'analyse

### Critère 1 — Dérive horizontale du repère
On mesure, image par image, la position horizontale $x(t)$ du repère vertical dans le cadre (en pixels ou en fraction de la largeur). La dérive est l'écart à une position constante :

$$\delta_x(t) = x(t) - x(0)$$

**Valeur théorique attendue :**
- Le **gimbal motorisé** corrige en continu l'axe de lacet grâce à ses moteurs brushless et son contrôle PID : $\delta_x$ reste faible, de l'ordre de quelques pixels, avec des variations hautes fréquences atténuées.
- Le **steadicam** dépend de l'équilibre mécanique du cardan et de la compensation manuelle de l'opérateur : une **dérive lente** peut apparaître, surtout si le centre de gravité se déplace pendant le zoom (groupes optiques internes en mouvement, cf. chapitre).

### Critère 2 — Micro-oscillation verticale
On mesure la position verticale $y(t)$ du repère. Les oscillations respiratoires se situent dans la bande $0{,}2$ à $0{,}3\,\text{Hz}$ (chapitre). L'amplitude crête-à-crête typique est :
- **Steadicam** : de l'ordre de quelques millimètres à l'image, à très basse fréquence, directement liée au souffle de l'opérateur.
- **Gimbal** : l'axe de tangage motorisé absorbe une grande partie de cette oscillation ; il subsiste principalement des micro-vibrations hautes fréquences liées aux moteurs.

**Ordre de grandeur :** à $3\,\text{m}$ de distance et $50\,\text{mm}$ de focale, une oscillation verticale de $5\,\text{mm}$ réels sur le boîtier correspond à environ $0{,}08\,\text{mm}$ sur le capteur plein format, soit quelques pixels — perceptible en visionnage boucle.

### Critère 3 — Sensation de vie du mouvement
Critère **qualitatif**. Il s'évalue en visionnant les deux plans en boucle et en se posant la question : *le mouvement semble-t-il exécuté par un corps vivant ou par un mécanisme ?* Indices observables :
- micro-variations de vitesse (steadicam : oui ; gimbal : très atténuées) ;
- infimes rotations autour de l'axe optique en fin de zoom (steadicam : présentes, amplifiées par la focale longue) ;
- pulsation régulière synchrone du souffle (steadicam uniquement).

---

## 3. Résultats prévisibles (tels qu'annoncés par le chapitre)

| Critère | Gimbal motorisé | Steadicam traditionnel |
|---------|-----------------|------------------------|
| Dérive horizontale | Plus faible | Plus marquée (dérive lente) |
| Micro-oscillation verticale | Très atténuée | Visible, $\sim 0{,}2$–$0{,}3\,\text{Hz}$ |
| Sensation de vie | Clinique, mécanique | Organique, respirante |

Ces tendances sont des **probabilités**, non des certitudes : un opérateur steadicam très expérimenté peut produire un plan plus stable qu'un gimbal mal équilibré, et un gimbal avec courbe de zoom programmée « respirée » peut imiter une partie de l'organicité.

---

## 4. Interprétation narrative — pas de vainqueur, un choix

Le chapitre est explicite : **le choix dépend de l'intention de la scène**, pas de la performance technique.

- **Plan de surveillance, clinique, objectif** → la propreté du gimbal sert l'intention. L'absence de respiration visible renforce la sensation d'observation neutre, presque automatisée.
- **Souvenir, rêve, crise intérieure** → l'imperfection du steadicam sert l'intention. La respiration visible, la dérive lente, les micro-oscillations signalent au spectateur qu'un regard humain filtre la scène. La subjectivité psychologique, le rêve et la mémoire sont les trois registres privilégiés du zoom steadicam (cf. section « Usage : subjectivité, rêve, mémoire »).

**Exemple de réponse modèle (critère de bonne rédaction) :**

> Pour une scène de flashback où un personnage revient dans la maison de son enfance, je choisirais le steadicam. La micro-oscillation verticale à $0{,}25\,\text{Hz}$ et la légère dérive horizontale produisent une sensation de mémoire incarnée, comme si le regard se souvenait en respirant. Le gimbal, trop stable, transformerait le souvenir en image d'archive. À l'inverse, pour une scène de surveillance où le personnage est observé à son insu, le gimbal serait préférable : sa neutralité optique suggère un regard extérieur, désincarné.

Une bonne réponse : (i) nomme le registre narratif précis, (ii) relie un critère technique mesurable à un effet sensible, (iii) ne conclut pas en termes de supériorité mais d'adéquation.

---

## 5. Erreurs fréquentes à éviter

- **Changer de trajet ou de courbe de zoom entre les deux prises** : toute différence invalide la comparaison.
- **Juger sur un seul visionnage** : il faut visionner en boucle au moins 5 à 10 fois pour percevoir les micro-oscillations.
- **Confondre stabilité et qualité** : un plan techniquement plus stable n'est pas nécessairement meilleur pour la scène.
- **Attribuer toutes les différences au matériel** : une partie des variations vient de l'opérateur, de sa fatigue, de sa respiration du moment.

---

## Résultat final attendu

Un tableau comparatif rempli par l'étudiant à partir de son propre visionnage, une interprétation narrative argumentée reliant chaque critère technique à une intention de scène, et la conclusion explicite qu'aucun des deux systèmes n'est supérieur en soi — seul le choix contextuel l'est.

### Exercice 3 — Vidéo IA : prompt de steadicam et zoom organique

## Corrigé détaillé — Exercice 3

### 1. Vitesse de zoom théorique

Le prompt demande un zoom de $28$ mm à $70$ mm en $8$ secondes. La vitesse linéaire de variation de focale est :

$$v = \frac{70 - 28}{8} = \frac{42}{8} = 5{,}25 \text{ mm/s}$$

**Comparaison avec l'exercice 1.** Cette vitesse ($5{,}25$ mm/s) est supérieure aux vitesses calculées dans l'exercice 1 ($2{,}6$ mm/s pour le premier zoom, $3{,}85$ mm/s pour le troisième). Elle reste cependant dans un ordre de grandeur cohérent avec un zoom « très progressif » tel que décrit dans le prompt. La différence s'explique par la durée plus courte (8 s contre 10–13 s) et l'amplitude plus importante (42 mm contre 26–50 mm).

### 2. Analyse du prompt fourni

Le prompt de l'énoncé est structuré autour de plusieurs verrous destinés à contraindre le modèle génératif :

- **Verrou temporel** : « Plan-séquence unique, aucun montage » → interdit les coupes.
- **Verrou de mouvement** : « caméra stabilisée sur bras steadicam, opérateur qui marche à vitesse lente et régulière » → impose un déplacement corporel continu.
- **Verrou optique** : « zoom optique avant très progressif de 28 mm à 70 mm : la focale change réellement tandis que la caméra continue d'avancer » → exige la coexistence des deux mouvements.
- **Verrou de qualité** : « micro-oscillations naturelles, fluidité continue, grain fin » → oriente vers un rendu organique plutôt que mécanique.
- **Verrou négatif** : « Pas de coupe, pas de recadrage numérique, pas de déformation, pas d'accélération soudaine » → élimine les artefacts courants.

### 3. Tests de validation — identification des pièges

Le relecteur doit vérifier trois pièges fréquents des modèles génératifs. Voici la démarche pour chacun.

#### Piège A — Confusion zoom optique / scaling numérique

**Principe physique.** Considérons deux repères verticaux dans la scène : un repère proche (à la distance $d_1$ de la caméra) et un repère lointain (à la distance $d_2$, avec $d_2 > d_1$). La taille image de chaque repère est proportionnelle à $\frac{f}{d}$ (approximation valable pour $d \gg f$).

- **En zoom pur (caméra fixe)** : on fait varier $f$ de $28$ à $70$ mm. Le rapport des tailles image est $\frac{h'_1}{h'_2} = \frac{f/d_1}{f/d_2} = \frac{d_2}{d_1}$. Le facteur $f$ se simplifie : **ce rapport reste constant** quel que soit $f$. Tout l'image est simplement agrandi uniformément.
- **En travelling avant pur (focale fixe)** : la caméra avance d'une distance $\Delta x$. Les nouvelles distances sont $d_1 - \Delta x$ et $d_2 - \Delta x$. Le rapport devient $\frac{d_2 - \Delta x}{d_1 - \Delta x}$, qui **change** au cours du déplacement (le repère proche grossit proportionnellement plus vite que le lointain).
- **En travelling + zoom (cas du prompt)** : les deux effets se combinent. Le rapport des tailles change (à cause du travelling) et les deux repères grossissent (à cause du zoom). C'est la signature d'un vrai mouvement de caméra combiné à un vrai changement de focale.
- **En scaling numérique (agrandissement uniforme de l'image)** : c'est l'équivalent d'un zoom pur sans déplacement. Le rapport des tailles reste constant, et aucun effet de parallaxe n'apparaît.

**Test pratique.** Sur la vidéo générée, mesurer la taille (en pixels) d'un repère proche et d'un repère lointain au début ($t = 0$) et à la fin ($t = 8$ s). Calculer le rapport $\frac{h'_{\text{proche}}}{h'_{\text{lointain}}}$ aux deux instants.

- Si le rapport **reste constant** alors que les deux repères ont grossi → le modèle a produit un **scaling numérique** (ou un zoom pur sans travelling), et non la combinaison demandée.
- Si le rapport **augmente** (le proche grossit proportionnellement plus que le lointain) → le modèle a bien simulé un **déplacement de caméra** vers l'avant.

**Reformulation du prompt** (comme le suggère l'énoncé) : ajouter la précision technique bilingue « *focal length changes from 28 mm to 70 mm while camera position moves forward at constant speed — parallax effect must be visible: foreground elements grow faster than background elements* ». Cette formulation force le modèle à générer l'effet de parallaxe caractéristique du travelling, qu'un simple scaling ne produit pas.

#### Piège B — Distorsion au lieu de changement de focale

Certains modèles simulent le zoom en appliquant une distorsion en barillet ou en coussinet, ou en « gonflant » l'image depuis le centre. Cela se traduit par des lignes droites qui se courbent, ou par un étirement des bords du cadre.

**Test pratique.** Repérer dans la scène des lignes droites connues (bords de troncs, horizon, contours d'objets). Vérifier qu'elles restent droites du début à la fin du plan. Si elles se courbent progressivement, le « zoom » est une distorsion numérique, pas un changement de focale optique.

#### Piège C — Accélération soudaine ou irrégularité

Le prompt exige une vitesse constante ($5{,}25$ mm/s) et une fluidité continue. Les modèles génératifs ont tendance à produire des mouvements qui accélèrent brutalement en fin de course, ou qui marquent des paliers.

**Test pratique.** Suivre un point fixe du sujet (par exemple le bord du visage) et tracer sa position dans le cadre au cours du temps. La courbe doit être régulière, sans palier ni accélération brusque. Toute discontinuité de la dérivée (changement de pente soudain) trahit un artefact de génération.

### 4. Comparaison avec l'exercice 1

L'énoncé demande de comparer la vidéo IA avec le plan réel de l'exercice 1. Plusieurs axes de comparaison sont pertinents :

| Critère | Vidéo IA (si bien générée) | Plan réel (exercice 1) |
|---------|---------------------------|------------------------|
| Régularité du zoom | Parfaite ou quasi parfaite (algorithmique) | Légères variations humaines (imperfections organiques) |
| Micro-oscillations | Simulées, souvent trop régulières | Réelles, liées à la respiration et au pas de l'opérateur |
| Parallaxe | Correct si le modèle comprend le travelling | Naturellement présent (déplacement physique réel) |
| Compression de l'arrière-plan | Correcte si le zoom optique est bien simulé | Réelle (changement physique de focale) |
| Sensation de vie | Peut paraître « trop propre » ou artificiellement imparfaite | Authentiquement organique, avec les hésitations réelles |

**Question ouverte.** Le chapitre souligne que « le cerveau humain perçoit inconsciemment la différence entre un mouvement généré par un algorithme et un mouvement exécuté par un corps vivant ». La vidéo IA peut techniquement satisfaire tous les tests objectifs (parallaxe, compression, régularité) tout en échouant sur le critère subjectif de la « sensation de vie ». Inversement, le plan réel de l'exercice 1 peut présenter des micro-imperfections (légère accélération au zoom 3, respiration audible, micro-dérive du cadre) qui, paradoxalement, renforcent l'immersion subjective.

### 5. Ouverture narrative — la réponse n'est pas donnée d'avance

L'énoncé conclut : « La réponse n'est pas donnée d'avance. Elle dépend de ce que vous vouliez dire. » Cette ouverture invite à réfléchir à la fonction narrative du plan :

- Si l'intention est de créer un **souvenir, un rêve, une mémoire sensorielle** (registres privilégiés du chapitre), les micro-imperfections du plan réel peuvent servir le propos : elles signalent un regard humain, une conscience qui filtre et qui hésite.
- Si l'intention est de créer une **surveillance clinique, une observation froide et détachée**, la propreté de la vidéo IA peut être préférable : elle évoque un regard non humain, une caméra de surveillance ou un œil mécanique.
- Si l'intention est de créer une **immersion subjective profonde** (un personnage qui prend conscience de quelque chose), le plan réel aura souvent l'avantage, car la respiration de l'opérateur se fond dans le zoom et crée cette « pulsation subtile » décrite dans le chapitre.

**Exemple de réponse modèle pour un étudiant.** « Ma vidéo IA réussit le test du parallaxe (le rapport des tailles change entre le premier et l'arrière-plan) et le test des lignes droites (pas de distorsion). Mais les micro-oscillations sont trop régulières, comme un métronome, et le zoom semble démarrer et s'arrêter de manière trop nette — il manque cette qualité de *respiration* que j'ai obtenue dans l'exercice 1 quand mon souffle se calait sur la bague. Pour un plan de souvenir, je choisirais le plan réel ; pour un plan de surveillance, je garderais la vidéo IA. »

**Critères d'une bonne réponse.** L'étudiant doit : (1) identifier au moins deux des trois pièges et décrire un test concret pour chacun ; (2) effectuer le calcul de vitesse ($5{,}25$ mm/s) et le comparer aux vitesses de l'exercice 1 ; (3) formuler une préférence argumentée en lien avec une intention narrative précise, sans se contenter de dire « le réel est meilleur » ou « l'IA est meilleure ».

## Chapitre 22 — Zoom et montage : continuité et rupture

### Exercice 1 — La Triade Temporelle

### 1. Démarche attendue et valeurs théoriques
L'objectif est de créer une ellipse temporelle ou spatiale fluide en utilisant le sujet comme point d'ancrage immuable.
- **Plan 1 (Zoom in)** : La focale passe de $f = 35$ mm à $f = 85$ mm. Le sujet doit être parfaitement centré. À la dernière image, le sujet occupe une proportion $p$ du cadre.
- **Plan 2 (Statique)** : Tourné à $f = 85$ mm. Le sujet doit occuper exactement la même proportion $p$ du cadre, dans un nouvel environnement.
- **Plan 3 (Zoom out)** : La focale repasse de $f = 85$ mm à $f = 35$ mm. La première image doit avoir le sujet occupant la proportion $p$.

**Condition de raccord (Continuité optique)** :
Soit $S$ la taille du sujet à l'écran. Au moment du cut 1 (fin du Plan 1, début du Plan 2), on doit avoir $S_{Plan1}(t_{fin}) = S_{Plan2}(t_{debut})$.
Au moment du cut 2 (fin du Plan 2, début du Plan 3), on doit avoir $S_{Plan2}(t_{fin}) = S_{Plan3}(t_{debut})$.
Puisque le Plan 2 est statique à 85 mm, $S_{Plan2}$ est constant. Le cerveau accepte l'ellipse car le sujet central ne subit aucune friction géométrique.

### 2. Analyse perceptive et sonore
- **Avec nappe sonore continue** : Le son agit comme une amorce (L-cut ou J-cut) ou un liant. Il maintient la continuité psychologique pendant que l'espace visuel se fracture. Le cerveau « colle » les deux réalités grâce à l'ancrage du sujet et la persistance du son.
- **Rupture de symétrie** : Si vous coupez le zoom out du Plan 3 trop tôt (par exemple à $f = 60$ mm au lieu de revenir à $35$ mm), l'énergie optique accumulée par le zoom in initial n'est pas « remboursée ». Le spectateur ressent une frustration, une sensation d'inachèvement ou d'étouffement, car le mouvement de respiration (inspiration/expiration) est amputé.

### 3. Erreurs fréquentes
- **Mauvais calibrage de la taille du sujet** : Si le sujet est 10 % plus gros sur le Plan 2 que sur la fin du Plan 1, le cut créera un saut (jump cut) involontaire qui brise l'illusion de l'ellipse.
- **Oubli de l'audio** : Sans pont sonore, le cut pur à 85 mm peut sembler abrupt et confus, transformant l'ellipse poétique en simple erreur de raccord.
- **Sujet décentré** : Si le sujet n'est pas verrouillé au centre exact du cadre, le glissement de l'arrière-plan semblera déséquilibré et l'effet d'entonnoir attentionnel sera perdu.

### Exercice 2 — Le Portail Vertige

### 1. Démarche attendue et physique du mouvement
Cet exercice repose sur le zoom compensé (dolly zoom) utilisé comme transition élastique entre deux espaces mentaux.
- **Lieu A (Compression)** : La caméra recule (Dolly out) tandis que la focale s'allonge (Zoom in). Le sujet garde une taille constante ($S_{locked}$), mais l'arrière-plan (le couloir) subit une compression des perspectives. Les murs semblent se rapprocher et s'aplatir.
- **Lieu B (Dilatation)** : La caméra avance (Dolly in) tandis que la focale raccourcit (Zoom out). L'arrière-plan (la plage ou le désert) part d'un état compressé et se « déplie » pour retrouver sa profondeur naturelle.

### 2. Le point de Cut (L'Apex du Vertige)
Le montage doit s'opérer sur le point de déformation maximale.
- **Théorie du raccord** : Si l'arrière-plan du Lieu A atteint une compression perçue de 40 % de sa profondeur réelle à l'image $N$, le Lieu B doit commencer à l'image $N+1$ avec un degré de compression géométrique équivalent, même si les textures et les couleurs sont radicalement différentes. C'est la géométrie de l'arrière-plan qui assure le raccord, et non le sujet.
- **Observation** : Le spectateur doit avoir l'impression que l'espace du Lieu B « naît » de l'écrasement du Lieu A, comme un élastique qui se détend.

### 3. Finition et étalonnage
- **Saignement des couleurs (Color bleed)** : En post-production, l'étalonnage doit permettre aux teintes dominantes du Lieu A (ex: tons froids, verdâtres du couloir) de persister ou de « baver » légèrement sur les 10 à 15 premières images du Lieu B. Cela renforce l'idée que le second lieu est une extension psychologique du premier.
- **Erreurs fréquentes** :
  - Couper avant l'apex de la distorsion : la transition ressemble alors à un simple cut géographique raté.
  - Ne pas verrouiller la taille du sujet ($S_{locked}$) : si le sujet grossit ou rétrécit pendant le dolly zoom, l'effet de vertige spatial est annulé par un effet de zoom classique.
  - Utiliser un fondu enchaîné trop long : cela détruit l'impact de la géométrie. Le texte recommande un cross-dissolve très court (10 à 15 images) calé sur le pic de distorsion pour masquer le changement de texture tout en conservant la géométrie.

### Exercice 3 — Le Métronome Optique

### 1. Analyse et modélisation du rythme
L'objectif est de cartographier la relation entre la durée du plan et la vitesse du zoom.
- **Démarche** : Sur la timeline, relevez la durée $t_i$ de chaque plan et estimez la vitesse du zoom $v_i$ (par exemple en mm/s ou sur une échelle qualitative de 1 à 10).
- **Représentation graphique** : L'axe X représente le temps cumulatif de la séquence, l'axe Y représente la vitesse du zoom. Une scène d'action avec des snap zooms montrera des pics étroits et très hauts, tandis qu'une scène contemplative montrera des plateaux bas et étirés.

### 2. Recréation de la « Vague Rythmique »
Vous devez monter 5 plans avec les durées suivantes :
- $t_1 = 10$ s (Zoom très lent, contemplation)
- $t_2 = 4$ s (Zoom moyen, accélération)
- $t_3 = 0,5$ s (Snap zoom, percussion/impact)
- $t_4 = 4$ s (Zoom moyen, récupération)
- $t_5 = 10$ s (Zoom très lent, retour au calme)

**Durée totale de la séquence** : $T = 10 + 4 + 0,5 + 4 + 10 = 28,5$ secondes.

### 3. Montage et observation perceptive
- **Le Snap Zoom comme climax** : Le Plan 3 (0,5 s) agit comme un coup de poing optique. Le cut doit intervenir exactement sur la fin du mouvement (l'impact) ou une image avant pour garder une énergie non résolue.
- **La nécessité de la récupération** : Le cut après le snap zoom (Plan 3) exige un plan de « récupération » (Plan 4, 4 s). Si vous enchaîniez directement un autre snap zoom, vous créeriez une fatigue oculaire et un effet stroboscopique qui épuiserait le spectateur. Le cerveau a besoin de ce temps intermédiaire pour recalibrer sa perception spatiale.
- **Critères d'une bonne réponse / d'un montage réussi** :
  - Le spectateur doit ressentir physiquement l'accélération du rythme cardiaque jusqu'au Plan 3, suivie d'une expiration progressive.
  - Les cuts doivent être calés sur la dynamique interne du zoom (soit à l'apogée, soit en rupture assumée).
- **Erreurs fréquentes** :
  - Couper le Plan 1 (10 s) trop tôt (ex: à 4 s) sous prétexte que « c'est trop long », ce qui tue l'effet de tension sourde et de contemplation.
  - Ne pas marquer de contraste suffisant entre le Plan 2 et le Plan 3 : si le Plan 2 est déjà très rapide, le snap zoom du Plan 3 perd son effet de surprise et de percussion. Le contrepoint est essentiel.

## Chapitre 24 — Bibliothèque de 40 fiches : mode d'emploi

### Exercice 1 — Sélectionner cinq fiches pour une scène de révélation et les enchaîner

## Démarche générale

On procède par contraintes emboîtées : d'abord les familles narratives imposées, ensuite la position courte/éclair en 4ᵉ place, enfin les coutures (focale, vitesse, respiration). La durée totale $T = \sum_{i=1}^{5} t_i$ doit vérifier $18 \le T \le 26$ s.

## Proposition de séquence

| # | Fiche | Nom | Focales | $\Delta$ (mm) | Durée (s) | Famille |
|---|---|---|---|---|---|---|
| 1 | Z-001 | Resserrement lent | 24 → 85 | 61 | 6,0 | Préparation (resserrer) |
| 2 | Z-014 | Révélation de contexte | 85 → 24 + avancée | 61 | 6,0 | **Révéler le contexte** |
| 3 | Z-017 | Plafond qui tombe | 24 → 60 + montée | 36 | 4,5 | **Vertiger, dissocier** |
| 4 | Z-011 | Zoom cassé | 60 → 95 | 35 | 3,5 | Ponctuation (courte) |
| 5 | Z-005 | Isolation douce | 90 → 120 | 30 | 5,0 | Retombée (isoler) |

**Durée totale :** $T = 6{,}0 + 6{,}0 + 4{,}5 + 3{,}5 + 5{,}0 = 25{,}0$ s, conforme à $[18;26]$.

## Vérification des trois points de couture

### 1. Écart de focale à chaque jonction

La règle impose $|f_{\text{fin}}^{(i)} - f_{\text{début}}^{(i+1)}| \le 5$ mm.

- Jonction 1→2 : $|85 - 85| = 0$ mm ✓
- Jonction 2→3 : $|24 - 24| = 0$ mm ✓
- Jonction 3→4 : $|60 - 60| = 0$ mm ✓
- Jonction 4→5 : $|95 - 90| = 5$ mm ✓ (tout juste dans la tolérance)

Aucune coupe n'est lue par l'œil ; la continuité focale est respectée.

### 2. Direction de vitesse compatible

On examine les deux dernières secondes de la fiche $i$ et les deux premières de $i{+}1$.

- **Z-001 → Z-014** : Z-001 est un resserrement *lent*, donc en décélération douce ; Z-014 débute par une avancée régulière. La transition se fait sur un sujet déjà cadré serré (85 mm) qui commence à révéler son environnement : la direction passe de « refermer » à « ouvrir » mais le tempo, lui, reste lent des deux côtés. Couture lisible.
- **Z-014 → Z-017** : Z-014 termine son avancée en régime établi ; Z-017 embraye sur une montée verticale, donc changement d'axe mais pas de tempo. La continuité de vitesse est préservée, seul l'axe pivote.
- **Z-017 → Z-011** : Z-017 s'achève en *ease-out* (le plafond semble se poser). Z-011 commence par un « cassé », c'est-à-dire un arrêt brusque de la course focale en milieu de trajet. C'est une **rupture assumée**, justifiée par la fonction de la fiche 4 : ponctuer. La règle de continuité de vitesse admet cette rupture dès lors qu'elle est narrative et non accidentelle.
- **Z-011 → Z-005** : Z-011 se termine sur un palier (focale figée à 95 mm après la casse) ; Z-005 redémarre très doucement en isolation. L'entrée lente de Z-005 répond au palier de Z-011 : la couture est douce.

### 3. Respiration entre deux fiches extrêmes

Aucune fiche de la séquence n'appartient à la classe *extrême* ($\Delta > 100$ mm). Les deux plus grandes amplitudes sont Z-001 et Z-014 avec $\Delta = 61$ mm (classe *moyen*). Aucun plan de respiration supplémentaire n'est donc requis entre deux extrêmes. On note toutefois que Z-005, avec son $\Delta = 30$ mm (micro), joue naturellement ce rôle de respiration en clôture.

## Contraintes narratives

- Famille *vertiger, dissocier* : Z-017 ✓
- Famille *révéler le contexte* : Z-014 ✓
- Exactement une fiche courte/éclair en 4ᵉ position : Z-011 (3,5 s, classe *courte*) ✓. Les quatre autres fiches appartiennent à la classe *moyenne* (4,1 – 6 s), donc aucune autre fiche courte n'apparaît.

## Image pivot

L'image pivot tombe **à la jonction Z-014 / Z-017**, soit à $t = 12{,}0$ s du début de la séquence. C'est l'instant où le contexte, révélé par l'avancée de Z-014, bascule en oppression par la montée de Z-017.

**Phrase pivot :** *Le spectateur comprend que l'espace qui venait de s'ouvrir ne libère pas le personnage, mais se referme au-dessus de lui.*

C'est précisément ce bascule sémantique — de la révélation à l'oppression — que porte la séquence. Si, au montage, une seule image devait être régénérée ou étalonnée avec un soin particulier, ce serait celle-ci (règle du plan pivot du chapitre).

### Exercice 2 — Adapter une fiche pour un modèle IA spécifique en modifiant le vocabulaire

## Principe de l'exercice

Il s'agit d'un exercice **expérimental** : on ne peut pas inventer les mesures, on décrit la démarche, les valeurs théoriques attendues et les erreurs fréquentes. Les quatre réécritures conservent, mot pour mot, la phrase de sujet stable tirée du champ 5 de Z-013 :

> *Sujet stable — visage et buste, hauteur de tête identique image 1 / image finale.*

## Les quatre versions de Z-013

### Version A — registre cinéphile

> *Sujet stable — visage et buste, hauteur de tête identique image 1 / image finale. Dolly zoom classique sur un homme au centre du cadre, focale 35 mm vers 85 mm en 5 secondes, translation arrière de la caméra de 1,40 m strictement synchronisée à la bague de zoom, couloir qui s'élargit derrière lui. Vitesse constante 10 mm/s, plan-séquence unique, aucune distorsion ajoutée, aucun effet de lens breathing.*

### Version B — registre littéraire

> *Sujet stable — visage et buste, hauteur de tête identique image 1 / image finale. Un homme regarde droit devant lui. Autour de lui, les murs du couloir semblent prendre leurs distances, s'éloigner lentement comme si l'espace se retirait, tandis que son visage reste exactement le même dans le cadre du début à la fin. Cinq secondes d'un seul tenant, lumière ordinaire, aucun effet visible.*

### Version C — registre technique

> *Sujet stable — visage et buste, hauteur de tête identique image 1 / image finale. Sujet centré, taille fixe $h_1 = h_N$. Focale : $35 \to 85$ mm. Vitesse : $10$ mm/s constante. Translation caméra : $-1{,}40$ m sur l'axe Z, synchronisée. Durée : $5{,}0$ s. 24 i/s. Aucune rotation. Aucun recadrage. Intention : vertiger.*

### Version D — keyframes (trois positions)

> *Sujet stable — visage et buste, hauteur de tête identique image 1 / image finale.*
> - *Image 1 ($t=0$ s) : homme en plan moyen, couloir proche, 35 mm.*
> - *Image 2 ($t=2{,}5$ s) : même taille de visage, couloir déjà éloigné, 60 mm.*
> - *Image 3 ($t=5{,}0$ s) : même taille de visage, couloir largement ouvert, 85 mm.*
>
> *Interpolation fluide entre les trois positions, sans changement d'éclairage ni de texture.*

## Démarche de mesure (ce qu'il faut faire, pas ce qu'il faut trouver)

Pour chaque version générée, on mesure **sur l'image 1 et sur l'image finale** les trois grandeurs suivantes :

### 1. Hauteur de la tête dans le cadre

On trace, sur l'image affichée en plein écran, deux repères pixel : le sommet du crâne et le creux du menton. On note $h_1$ et $h_N$ en pixels, puis on calcule la dérive relative :
$$
\delta_h = \frac{h_N - h_1}{h_1} \times 100\,\%.
$$
**Valeur théorique attendue :** $\delta_h = 0\,\%$ (définition même du zoom compensé). **Tolérance acceptable :** $|\delta_h| \le 3\,\%$, au-delà le spectateur perçoit un agrandissement ou un rétrécissement du visage.

### 2. Écart d'arrière-plan perçu

On choisit un repère fixe dans le décor (une poignée de porte, une plinthe, une ligne de fuite). On mesure sa largeur apparente $L_1$ et $L_N$ en pixels. Le rapport
$$
r = \frac{L_1}{L_N}
$$
doit être sensiblement égal au rapport des focales :
$$
r_{\text{théorique}} = \frac{85}{35} \approx 2{,}43.
$$
Si $r < 2$, le modèle a sous-compensé (le décor n'a pas assez reculé). Si $r > 3$, il a surcompensé ou ajouté un zoom numérique.

### 3. Déformation de l'oreille ou de la mâchoire

Observation qualitative, binaire : présence ou absence. On regarde en particulier :
- le lobe de l'oreille (tendance au morphing vers la joue) ;
- la ligne de la mâchoire (tendance à s'épaissir en fin de zoom) ;
- la symétrie des deux yeux en fin de course.

**Erreur fréquente :** les modèles « aident » le mouvement en déformant le visage quand l'amplitude dépasse 50 mm — c'est précisément le cas ici ($\Delta = 50$ mm). Un prompt négatif explicite est donc indispensable.

## Transformation du prompt négatif en phrases affirmatives

Pour le modèle (profil B ou D typiquement) qui ignore le prompt négatif, on réécrit chaque interdit sous forme positive, en application de la **règle 2** du chapitre :

| Interdit (négatif) | Formulation affirmative |
|---|---|
| visage qui grandit | *Le visage conserve exactement la même hauteur dans le cadre à chaque image.* |
| crâne qui se déforme | *Le contour du crâne reste strictement identique de la première à la dernière image.* |
| épaules qui sortent du cadre | *Les épaules demeurent à la même distance des bords latéraux du cadre.* |
| zoom numérique, recadrage | *Le changement de focale est optique, sans interpolation de pixels ni rognage.* |
| arrière-plan fixe | *L'arrière-plan s'éloigne continûment pendant toute la durée du plan.* |
| fond flou qui « respire » | *La profondeur de champ et le flou d'arrière-plan restent constants.* |
| morphing, saccades | *Les transitions entre images sont fluides, sans déformation ni saut.* |
| coupure, texte, filigrane | *Le plan est continu, sans incrustation ni interruption.* |
| speed ramp | *La vitesse du zoom est constante du début à la fin.* |

Le prompt affirmatif complet devient donc une **liste de contraintes positives** placées en fin de prompt, par exemple :

> *Le visage conserve exactement la même hauteur dans le cadre à chaque image. Le contour du crâne reste strictement identique. Les épaules demeurent à la même distance des bords latéraux. Le changement de focale est optique, sans interpolation ni rognage. L'arrière-plan s'éloigne continûment. La profondeur de champ reste constante. Les transitions sont fluides. Le plan est continu. La vitesse du zoom est constante.*

## Critère de choix de la version retenue

La version retenue n'est **pas** celle qui produit la plus belle image, mais celle qui minimise la dérive. Concrètement, on choisit la version pour laquelle :
$$
|\delta_h| \text{ est minimal}, \quad |r - 2{,}43| \text{ est minimal}, \quad \text{et aucune déformation d'oreille/mâchoire n'est visible.}
$$
Si deux versions sont à égalité, on privilégie celle qui demande le moins de régénérations pour converger — c'est elle qui sera la plus fiable dans un pipeline de production.

### Exercice 3 — Créer une fiche personnalisée à partir de la structure fournie

## Exemple de réponse modèle : la fiche Z-041

> **Z-041 — Confidence murmurée**
>
> **Mouvement :** zoom avant linéaire + très léger recul arrière sous-compensé à 85 %, axe optique unique, aucune rotation.
>
> **Focales :** 60 → 95 mm ($\Delta = 35$ mm), équivalent 24 × 36, tolérance ± 2 mm.
>
> **Vitesse :** 7 mm/s constant ; recul synchronisé à 0,21 m/s sur 5 s (1,05 m parcouru, au lieu des 1,23 m qu'exigerait la compensation parfaite).
>
> **Durée :** 5 s, acceptable 4,7 – 5,3 s. Classe : **moyenne**.
>
> **Sujet :** stable — visage de la femme de face, du front au menton, hauteur de tête identique image 1 / image finale. Mobile — bibliothèque derrière elle, dos de livres, ombre portée de la fenêtre.
>
> **Intention :** *confier* (verbe unique).
>
> **Prompt :** *Une femme de face, visage du front au menton de taille rigoureusement identique du début à la fin. La caméra passe de 60 mm à 95 mm en cinq secondes, vitesse constante, tandis qu'elle recule de 1,05 mètre dans l'axe, très légèrement moins que la compensation parfaite, de sorte que le visage paraît imperceptiblement se rapprocher. La bibliothèque derrière elle s'éloigne et se comprime. Lumière de fin d'après-midi, identique du début à la fin, plan unique sans coupe, placé après un silence de deux secondes.*
>
> **Prompt négatif :** *visage qui rétrécit, front qui s'éloigne, épaules qui débordent, zoom numérique, recadrage, arrière-plan immobile, morphing de la mâchoire, déformation de l'oreille, changement de couleur de peau, respiration du buste, speed ramp, coupe, texte.*
>
> **Erreur à surveiller au tournage :** la sous-compensation (85 %) fait grossir le visage d'environ 4 % sur l'ensemble du plan — vérifier au retour vidéo que cette dérive reste invisible à l'œil nu, sinon repasser à 90 %.
>
> **Erreur à surveiller en génération :** les modèles ont tendance à interpréter « confidence » par un changement d'expression (sourire, clin d'œil). Verrouiller l'expression dès le prompt en ajoutant « expression neutre inchangée ».

## Justification des choix

- **Nom :** *Confidence murmurée* (2 mots, ≤ 4). Le nom évoque l'atmosphère sans imposer d'adjectif fourre-tout.
- **Verbe d'intention unique :** *confier*. Un seul verbe, conformément à la **règle 3** du chapitre.
- **Amplitude chiffrée :** $\Delta = 95 - 60 = 35$ mm, classe **micro** (10 – 35 mm). Choix volontaire : les fiches micro sont les plus difficiles (le chapitre le rappelle), mais ce sont aussi les plus discrètes, donc les plus adaptées à une confidence.
- **Classe de durée :** *moyenne* (4,1 – 6 s), avec 5 s comme valeur cible. Cinq secondes laissent le temps à la sous-compensation de s'installer sans devenir pesante.
- **Ordre du prompt :** sujet stable → mouvement → focales → vitesse → durée → intention → lumière → contexte. Respecté mot pour mot.
- **Prompt négatif = envers du sujet :** le champ sujet impose « visage de face, du front au menton, hauteur identique » ; le négatif interdit donc « visage qui rétrécit, front qui s'éloigne, morphing de la mâchoire, déformation de l'oreille ». Cohérence exacte.

## Test à trois vitesses

On génère (ou on tourne) la fiche à $v_1 = 3{,}5$ mm/s (moitié), $v_2 = 7$ mm/s (valeur nominale), $v_3 = 14$ mm/s (double). La durée change en conséquence ($10$ s, $5$ s, $2{,}5$ s) si l'on garde la même amplitude, ou bien on recalcule l'amplitude pour conserver 5 s. On choisit ici de **conserver l'amplitude** et de laisser varier la durée.

| Vitesse | Durée effective | Effet sur l'intention *confier* |
|---|---|---|
| $3{,}5$ mm/s (moitié) | 10 s | La confidence devient **aveu suspendu** : le spectateur attend une parole qui ne vient pas, le silence s'épaissit. |
| $7$ mm/s (nominale) | 5 s | La confidence reste **confidence** : le tempo est celui d'une phrase prononcée à voix basse, l'intention est respectée. |
| $14$ mm/s (double) | 2,5 s | La confidence devient **révélation pressée** : le personnage semble avoir quelque chose d'urgent à dire avant qu'on l'interrompe. |

**Conclusion du test :** la vitesse nominale (7 mm/s) est la seule qui serve fidèlement le verbe *confier*. Les deux autres vitesses déplacent l'intention vers *suspendre* ou *presser*. Si aucune des trois ne convenait, le chapitre est formel : *ce n'est pas la vitesse qu'il faut changer, c'est le verbe*. On remplacerait alors *confier* par *suspendre* (si la version lente était préférée) ou par *avouer* (si la version rapide l'était), et on referait la fiche en conséquence.

## Critères d'une bonne réponse à cet exercice

Une fiche Z-041 réussie vérifie simultanément :

1. **Huit champs présents**, ni sept ni neuf.
2. **Nom court** (≤ 4 mots) et **verbe unique** (pas d'adjectif, pas de double verbe).
3. **Amplitude et classe de durée explicitement chiffrées** et cohérentes avec les index du chapitre ($\Delta$ placé dans une des cinq classes ; durée dans une des quatre classes).
4. **Prompt ordonné** selon la séquence canonique : sujet → mouvement → focales → vitesse → durée → intention → lumière → contexte.
5. **Prompt négatif construit comme l'envers exact du champ sujet**, et non comme une liste générique.
6. **Deux lignes d'erreur** distinctes (tournage ≠ génération), montrant que l'étudiant a compris que les risques ne sont pas les mêmes selon le médium.
7. **Test à trois vitesses décrit en une phrase par vitesse**, avec identification claire de ce qui change dans l'intention — et acceptation, le cas échéant, de changer le verbe plutôt que la vitesse.

