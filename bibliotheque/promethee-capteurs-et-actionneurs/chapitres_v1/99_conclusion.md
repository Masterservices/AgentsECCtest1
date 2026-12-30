## Conclusion — Anatomie d'une machine qui perçoit, estime et agit

### Le bilan d'un parcours : six parties, un seul geste

J'ai écrit ce livre avec l'idée qu'une machine autonome ne se comprend pas en additionnant des composants, mais en suivant une circulation. Une grandeur physique devient signal, le signal devient estimation, l'estimation devient décision, la décision devient effort, et l'effort revient modifier le monde qui l'a vu naître. Wiener a nommé et théorisé ce geste dans *Cybernetics: Or Control and Communication in the Animal and the Machine*, en 1948. Nous l'avons décliné sous vingt-quatre formes. Les six parties que vous venez de lire ne sont pas six sujets voisins : ce sont six coupes dans un même organisme.

La première s'est tenue à la frontière du physique et du signal, la deuxième a parcouru nos sens étendus, la troisième a transformé des mesures imparfaites en état utilisable, la quatrième a fermé la boucle, la cinquième lui a donné des muscles, la sixième a rappelé qu'une boucle qui fonctionne n'est pas encore une machine acceptable. Ce qui suit ne recommence rien : il dégage la structure, assume les limites et ouvre les directions qui me paraissent se dessiner.

### Partie I — Convertir, mesurer, douter

Le premier apport de la transduction est presque brutal : une machine ne touche jamais le réel, elle touche une tension, un courant, un comptage, une image. Le capteur n'est pas un miroir, c'est une traduction. Chaque traduction choisit ce qui sera gardé et ce qui sera perdu — bande passante, résolution, plage, délai. Le bruit n'est pas un accident surajouté à la mesure : il est la signature de la bande laissée ouverte. Shannon, dans *A Mathematical Theory of Communication* en 1948, a donné le vocabulaire de cette limite : nous transmettons des bits, jamais du sens pur.

L'étalonnage est le moment où la machine accepte que sa traduction puisse être fausse. La dérive n'est pas l'exception, c'est la norme lente. Les capteurs inertiels en sont l'illustration la plus fidèle : le gyroscope intègre un biais en angle, l'accéléromètre l'intègre en vitesse puis en position. Deux intégrations, et une petite négligence devient un écart spatial. La métrologie embarquée n'est pas un luxe de laboratoire : c'est la condition pour qu'une estimation reste honnête pendant toute la durée de vie du système.

### Partie II — Les sens étendus

Encodeurs, ultrasons, laser, radar, caméras, cellules de force : chaque sens étend la portée de la machine et apporte son angle mort. L'encodeur est précis jusqu'au jour où le jeu mécanique ou le patinage contredit son code. La télémétrie donne une distance, mais avec une géométrie, un cône, une atténuation, un écho multiple. La vision offre une richesse énorme et une fragilité égale : lumière, texture, occlusion. Le capteur de force mesure le contact au moment précis où ce contact change la structure qu'il prétendait mesurer.

La leçon tient en une phrase : il n'existe pas de capteur universel, mais des capteurs compatibles avec une hypothèse. Choisissez celui dont l'hypothèse est la moins coûteuse à réfuter ici. Un encodeur sur un joint sans jeu est excellent ; le même sur une transmission élastique devient un mensonge précis. La précision sans pertinence est une erreur particulièrement séduisante.

### Partie III — Fusionner pour estimer

Le filtre de Kalman, tel que Kalman le formula en 1960 dans *A New Approach to Linear Filtering and Prediction Problems*, repose sur l'idée que je considère comme le cœur intellectuel de ce livre : l'état n'est pas mesuré, il est inféré. Nous maintenons une croyance — une moyenne et une covariance — puis nous la laissons corriger par ce que les capteurs racontent, dans la mesure exacte où ils sont crus. Le gain n'est pas un réglage arbitraire : c'est l'arbitrage entre la confiance dans le modèle et la confiance dans la mesure.

Le SLAM a poussé cette idée à son point le plus déroutant : carte et pose sont estimées ensemble, chacune servant de preuve à l'autre. La redondance, loin d'être un simple vote à trois capteurs, est devenue une discipline de suspicion : qui vote, avec quelle latence, avec quelle dérive, et ce qui se passe quand les trois sont d'accord parce qu'ils partagent la même cause d'erreur. Le vote protège contre les pannes indépendantes, pas contre les modes communs. Estimer, en définitive, est une architecture de confiance.

### Partie IV — Fermer la boucle

La stabilité n'appartient à aucun composant : elle appartient à la relation. Un moteur excellent, un capteur excellent et un calculateur excellent peuvent former une boucle instable si le délai de l'un traverse la phase de l'autre. La marge de phase n'est pas une décoration de cours de commande : c'est le budget de temps que la machine s'accorde avant de croire son propre retard.

Le régulateur PID, $u=K_p e+K_i\int e\,dt+K_d\dot e$, condense trois rapports au temps. Le terme proportionnel regarde l'instant, l'intégral regarde l'histoire, le dérivé anticipe. Le régulateur ne supprime pas l'erreur : il négocie avec elle. Le retour d'état et l'observateur ont prolongé le même mouvement : quand une variable n'est pas mesurable, on ne renonce pas à la commander, on la reconstruit. Ce dernier chapitre referme la boucle sur la partie III : estimer, c'était déjà commander en silence.

### Partie V — Produire le mouvement

Le moteur électrique nous a rappelé que la commande ne s'écrit pas en newtons mais en courants, et que l'électronique de puissance traduit un calcul basse tension en réalité haute énergie. Le réducteur, souvent traité comme un accessoire, change l'inertie vue par le régulateur : un choix mécanique est un choix de commande. L'hydraulique et la pneumatique ont ajouté la compressibilité et la sécurité intrinsèque des fluides. Les actionneurs souples ont brouillé la frontière : quand le matériau absorbe l'écart, le contrôleur n'a plus à tout corriger, il cohabite avec une structure qui participe à la régulation.

L'actionneur n'est pas la fin de la chaîne, il est le début du retour. La force qu'il produit revient exciter le capteur qui l'a vue naître. Toute la difficulté d'une boucle fermée tient dans cette circularité concrète : le remède modifie la mesure du mal.

### Partie VI — Limites, sûreté et autonomie

Une boucle stable n'est pas automatiquement sûre ; une boucle précise n'est pas automatiquement acceptable. La sûreté de fonctionnement exige de raisonner sur ce qui arrive quand la boucle se rompt, quand le capteur se fige, quand l'actionneur sature, quand le superviseur interprète autrement ce que la machine a fait. Les niveaux d'autonomie ne sont pas une échelle de valeur, mais une cartographie des délégations : qui décide, sur quelle durée, avec quelle possibilité de reprise.

Le cycle de vie a clos le propos par une vérité simple : l'usure fait partie du modèle. Le jeu augmente, l'isolant vieillit, le biais bouge. Un système qui n'a pas prévu sa vieillesse sera brillant quelques semaines, puis trompeur. La maintenance n'est pas une annexe de l'autonomie ; elle en est la condition silencieuse.

### Le fil rouge : la mesure est déjà une décision

Si je devais réduire ce livre à une seule phrase, ce serait celle-ci : mesurer, c'est déjà décider de ce qui comptera. Le choix d'un capteur, d'une fréquence d'échantillonnage, d'une échelle, d'un filtre, est un choix très concret de ce qui est admissible comme preuve. La boucle fermée ne reçoit pas le monde tel qu'il est ; elle reçoit le monde tel qu'elle a accepté de l'entendre.

C'est pourquoi j'ai refusé de séparer la métrologie de la commande et la commande de l'estimation. Un bruit de quantification mal compris devient un cycle limite. Une dérive non modélisée devient un biais de position. Un retard ignoré devient une oscillation. Les frontières entre chapitres sont des commodités de lecture ; dans la machine, tout se tient. L'anatomie décrite ici n'est pas un assemblage d'organes isolés, mais un système nerveux où sensation, croyance et action circulent dans le même sang.

### Le second fil : le doute est une fonction

Le doute n'est pas un défaut de la machine autonome ; c'est une de ses fonctions. Une covariance est une forme de politesse épistémique : elle dit « je crois ceci, dans telle mesure ». Un signal de saturation est une forme d'honnêteté : il dit « je ne peux plus suivre ». Un détecteur de panne est une forme de lucidité : il dit « cette source mérite moins de confiance que d'habitude ».

Le capteur le plus dangereux n'est pas celui qui tombe en panne, c'est celui qui continue de fournir une valeur plausible pendant que le monde a changé. Un gyroscope figé à zéro, une caméra éblouie, un encodeur qui compte les dents d'un pneu qui patine : tous restent dans leur plage nominale. C'est là que l'estimation doit être armée. Redondance, contrôle de cohérence, tests de taux de variation, bornes physiques connues du procédé ne sont pas des filets ajoutés après coup : ils font partie de la définition même d'une mesure exploitable. Douter, ici, n'est pas hésiter ; c'est continuer à agir avec une confiance calibrée.

### Trois leçons à emporter

Il n'est d'abord pas d'estimation sans modèle, ni de modèle sans erreur. Nous avons écrit et réécrit $x_{k+1}=f(x_k,u_k)+w_k$ et $z_k=h(x_k)+v_k$ comme on répète un geste de base. Ces deux lignes avouent que la dynamique est approximative et l'observation bruitée. Toute la sophistication du filtre vient de cet aveu assumé. Un modèle qui prétend être exact interdit à la machine de se corriger ; un modèle qui reconnaît son imprécision lui donne les moyens de rester dans le réel.

La stabilité est ensuite une propriété de la boucle, pas du composant. On ne la rend pas en achetant meilleur, mais en vérifiant comment délais, gains, compliances et saturations s'enchaînent. L'autonomie, enfin, est une relation, pas une absence. Elle se mesure à la qualité de la supervision, à la clarté des reprises, à la capacité de la machine à rendre des comptes. Une autonomie sans responsabilité n'est qu'une vitesse sans volant.

### Ce que ce livre ne prétend pas

Je n'ai pas écrit un catalogue de capteurs, ni un manuel de réglage, ni une recette de rendement. Aucun résultat ici ne garantit une performance : gains, marges et architectures dépendent du procédé, de l'environnement et des contraintes réelles. Les développements ont volontairement simplifié certaines hypothèses — gaussianité, indépendance des bruits, linéarité locale, échantillonnage synchrone — pour rendre les mécanismes visibles. Celui qui recopie une formule sans discussion a manqué l'intention du livre ; celui qui en retire une habitude de questionnement l'a comprise.

J'ai laissé de côté le déterminisme temps réel, la sécurité logicielle, les architectures distribuées et l'économie de la série. Ces omissions sont des choix de périmètre. Le livre s'arrête là où commence l'ingénierie détaillée, assez tôt pour laisser la place au jugement.

### Perspective — Des capteurs qui savent qu'ils doutent

La première direction qui me paraît féconde est celle d'un capteur qui ne livre plus une seule valeur, mais une valeur accompagnée de son état de confiance. Température interne, niveau de signal, historique de dérive, résultat d'autotest, incertitude estimée : autant de métadonnées qui transforment une mesure muette en témoignage explicable. Les capteurs numériques embarquant une partie du conditionnement vont dans ce sens.

La boucle s'en trouve changée. Le filtre ne reçoit plus une observation aveugle, mais une observation qui porte déjà sa covariance ; la détection de pannes remonte d'un niveau, d'un vote entre sources vers un dialogue entre sources et leur propre histoire. Le capteur de demain ne dira pas seulement « je vois 2,41 volts » : il dira « je vois 2,41 volts, je suis proche de ma limite haute, et mon biais a augmenté depuis la dernière maintenance ». C'est une phrase plus longue, mais une phrase sur laquelle on peut raisonner.

### Perspective — L'estimation hybride

Le cadre de Kalman reste une colonne vertébrale remarquable parce qu'il dit clairement où entre la confiance. Mais les bruits réels sont rarement gaussiens, indépendants et stationnaires. Des modèles appris peuvent enrichir $f$ et $h$, apprendre une covariance variable, reconnaître un mode de fonctionnement, détecter une signature que le modèle analytique ignorait. Filtres informés par la physique, observateurs neuronaux, estimateurs à inférence bayésienne approximative explorent cette voie.

Je formule cette perspective avec une réserve essentielle : un estimateur appris doit rester borné par le bon sens physique. Une position ne sort pas d'une plage impossible, une vitesse ne change pas de signe sans force, une température ne descend pas sous zéro absolu. L'apprentissage peut réduire l'erreur là où les données abondent ; il ne doit pas devenir une excuse pour supprimer les garde-fous. La machine doit pouvoir dire : « ce que tu proposes contredit ce que je sais du monde ». L'hybridation réussie ne remplace pas la physique, elle la met en dialogue avec les données.

### Perspective — Commande sous contraintes et certificats

Les régulateurs étudiés raisonnent surtout en erreur à corriger ; les systèmes critiques raisonnent aussi en ensembles à ne pas quitter. Commande prédictive, fonctions de barrière, analyse d'accessibilité et supervision en ligne visent à maintenir un certificat : quoi qu'il arrive dans les prochaines millisecondes, la trajectoire reste dans un domaine sûr. Autour d'un contrôleur appris, on imagine une couche garde-fou qui n'a pas à être intelligente, seulement à être correcte.

Cette architecture me paraît plus prometteuse que l'opposition entre « classique » et « intelligent ». La sûreté par construction n'interdit pas l'apprentissage, elle l'encadre : le contrôleur optimal propose, le certificat dispose. Le PID lui-même retrouve une actualité inattendue, sa simplicité en faisant un excellent plan de repli quand la couche savante devient incertaine. Le progrès ne consistera pas toujours à remplacer le simple par le complexe, mais parfois à garder le simple comme filet sous le complexe.

### Perspective — Corps souples et temps long

Les actionneurs souples, les muscles artificiels et les matériaux à changement de forme remettent en cause une séparation tacite : d'un côté le contrôleur qui décide, de l'autre la mécanique qui obéit. Quand le corps filtre, amortit et distribue l'effort, une part du calcul est déléguée à la matière. J'espère voir se généraliser une co-conception où capteur, estimateur, loi de commande et géométrie sont choisis ensemble : un robot souple n'est pas un robot rigide auquel on aurait ajouté du caoutchouc, c'est une autre grammaire de l'action.

Cette co-conception rejoint le temps long. Le jumeau numérique, quand il n'est pas un simple cousin graphique du réel, devient un espace où l'on simule la dérive avant qu'elle ne devienne panne. On y injecte usure, température, cycles de charge, raideur changeante. La maintenance passe de la logique de calendrier à la logique d'état, puis de pronostic. La dérive n'est pas une panne, c'est une lente négociation avec le temps.

### Perspective — L'autonomie comme relation de confiance

Une autonomie bien conçue produit une confiance calibrée, non une confiance maximale. Celle-ci endort le superviseur ; celle-là s'appuie sur des signaux lisibles, des incertitudes affichées, des décisions explicables et des limites annoncées avant d'être atteintes.

Une machine digne de confiance sait dire « je ne sais pas », et le dit à temps. Elle ne cache pas son incertitude derrière une précision affichée avec trop de décimales ; elle ne transforme pas un échec de perception en silence. Elle rend à l'opérateur un récit exploitable : ce que j'ai vu, ce que j'en ai inféré, ce que j'ai fait, pourquoi j'ai renoncé. L'autonomie n'efface pas l'humain, elle réorganise sa place en déplaçant la vigilance du geste vers le jugement. C'est un déplacement exigeant, et c'est peut-être le vrai travail qui reste devant nous.

### Une dernière image

Le capteur est une oreille tendue vers le monde ; l'estimateur est une mémoire qui corrige ce que l'oreille a entendu ; le régulateur est une main qui répond ; l'actionneur en est le muscle ; la sûreté est la règle qui empêche la main d'aller trop loin ; la maintenance est le soin apporté à l'oreille et au muscle pour qu'ils continuent longtemps à travailler ensemble. Aucun de ces éléments ne suffit isolément. L'oreille sans mémoire entend des bruits ; la mémoire sans oreille se raconte des histoires ; la main sans règle frappe fort ; la règle sans main reste une intention.

La valeur d'une machine autonome ne tient pas à l'intelligence supposée d'un organe, mais à la qualité de leur conversation. La boucle fermée est cette conversation rendue permanente. Elle est fragile, bruitée, retardée, parfois contradictoire — et c'est précisément parce qu'elle est fragile qu'elle doit être conçue avec soin. Un système qui perçoit, estime et agit n'est pas un être parfait : c'est un être organisé pour se tromper moins longtemps que son environnement ne le punit.

### Mot final au lecteur

À présent, chaque fois que vous verrez un bras robotisé ajuster sa prise, un drone corriger un assaut de vent, une voiture rejoindre sa voie ou une montre lire votre pouls, je vous souhaite de ne pas voir seulement un objet. Voyez la chaîne invisible : la grandeur devenue signal, le signal devenu croyance, la croyance devenue effort, l'effort revenu interroger le monde. Voyez les petites décisions accumulées — échelle de mesure, covariance, marge de phase, seuil de saturation — qui tiennent ensemble une action apparemment simple.

Ne retenez pas les formules comme des talismans. Retenez l'attitude qu'elles portent : formuler une hypothèse, lui donner une incertitude, la confronter, corriger, recommencer. C'est cette attitude, plus que n'importe quel composant, qui distingue une machine réglée d'une machine comprise. J'ai écrit *Le Corps Électrique* pour rendre cette architecture visible et défendre une idée modeste : la robustesse n'est pas un supplément ajouté à l'intelligence, elle en est la première condition.

Merci d'avoir traversé ces pages avec attention. Que ce livre vous serve moins comme une réponse que comme une habitude de regard : celle qui, devant une boucle fermée, cherche d'abord où passe la mesure, où naît le doute et où se prend la décision. Le reste — gains, capteurs, architectures — viendra ensuite, et vous le reconnaîtrez.