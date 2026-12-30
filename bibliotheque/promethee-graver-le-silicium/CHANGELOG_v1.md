# Version rectifiée (v1) — La Grille et le Grain

La version 0 reste intacte (`chapitres_v0/` et le PDF d'origine). La v1 (`chapitres_v1/`, PDF suffixé `-v1`) applique
des retouches ciblées proposées par un rédacteur et acceptées par un vérificateur d'un autre modèle.

**16 retouches appliquées** sur 30 remarques des jurys.

## Retouches appliquées

### Chapitre 1 — R1 (grand public, Directeur commercial)
Remarque : Alléger ou aérer les passages les plus techniques ( SRAM, HCI ) sans trahir la rigueur  
Rédaction : qwen-3.7-max-thinking · vérification : xiaomi-mimo-2.6 (corrigée par le vérificateur)

> Avant : À une concentration de l'ordre de 10¹⁷ à 10¹⁸ atomes par cm³, il est des millions de fois plus abondant que le dopant volontaire.

> Après : À une concentration de l'ordre de 10¹⁷ à 10¹⁸ atomes par cm³, il est de dix à dix mille fois plus abondant que le dopant volontaire.

### Chapitre 5 — R1 (grand public, Directeur commercial)
Remarque : Alléger ou aérer les passages les plus techniques ( SRAM, HCI ) sans trahir la rigueur  
Rédaction : deepseek-v4.1-flash · vérification : qwen-3.7-max

> Avant : Le transistor « hors tension » n’est pas un fil interrompu mécaniquement ; c’est une configuration électrostatique qui interdit aux porteurs de trouver un chemin continu.

> Ajout : Pour fixer les notations, je reprends la coupe avec les trois bornes repérées.  ```              G (grille)                   │         ┌─────────┴─────────┐         │       oxyde       │   isolant : E ≠ 0, J_G ≈ 0         ├───────────────────┤   n+    │       canal       │    n+   S ────┘                   └──── D         substrat p (corps, B) ```  G : grille, borne de commande ; S : source ; D : drain ; B : substrat p ou corps, indiqué à part. Le canal est la zone d’inversion n formée sous l’oxyde entre les deux zones n+ ; les trois bornes du schéma simplifié sont G, S et D.

### Chapitre 5 — R1 (grand public, Directeur commercial)
Remarque : Alléger ou aérer les passages les plus techniques ( SRAM, HCI ) sans trahir la rigueur  
Rédaction : deepseek-v4.1-flash · vérification : qwen-3.7-max (corrigée par le vérificateur)

> Avant : Elle se garde de promettre une précision que la formule ne peut pas fournir.

> Ajout : **Ce que tu peux désormais dire ou vérifier.** Tu peux expliquer pourquoi une grille isolée commande le canal par champ sans courant de grille notable en régime statique idéal, tout en rappelant que la charge de sa capacité coûte de l’énergie à chaque commutation. Tu peux aussi vérifier qu’un « seuil » n’est pas un interrupteur parfait : sa valeur dépend de la convention de mesure, et la pente sous le seuil ne descend pas sous environ 60 mV/décade à température ambiante dans un MOS conventionnel. Enfin, tu peux situer la loi quadratique : elle vaut pour un canal long en saturation, et elle surestime la croissance du courant quand le canal devient court.

### Chapitre 6 — R1 (grand public, Directeur commercial)
Remarque : Alléger ou aérer les passages les plus techniques ( SRAM, HCI ) sans trahir la rigueur  
Rédaction : qwen-3.7-max-thinking · vérification : xiaomi-mimo-2.6

> Avant : Je retiens de tout cela une idée simple. La grille n'a pas faibli ; c'est le canal qui s'est rapproché de ses ennemis. Et quand les ennemis sont à quelques nanomètres, la géométrie devient une partie de la physique. Le chapitre suivant changera donc le point de vue : au lieu de demander à la grille de mieux regarder depuis le haut, il demandera comment l'envelopper autour du canal pour que le drain n'ait plus le dernier mot.

> Après : Je retiens de tout cela une idée simple. La grille n'a pas faibli ; c'est le canal qui s'est rapproché de ses ennemis. Et quand les ennemis sont à quelques nanomètres, la géométrie devient une partie de la physique. Pourquoi la grille perd-elle le contrôle quand le canal se raccourcit ? Parce que son champ, venu du haut, s'atténue au même moment où les influences latérales du source et du drain recouvrent le territoire où elle seule commandait. Le chapitre suivant changera donc le point de vue : au lieu de demander à la grille de mieux regarder depuis le haut, il demandera comment l'envelopper autour du canal pour que le drain n'ait plus le dernier mot.

### Chapitre 13 — R1 (grand public, Directeur commercial)
Remarque : Alléger ou aérer les passages les plus techniques ( SRAM, HCI ) sans trahir la rigueur  
Rédaction : deepseek-v4.1-flash · vérification : qwen-3.7-max

> Avant : Elle se compose de six transistors.

> Ajout : [Schéma légendé de la cellule SRAM à six transistors : deux inverseurs croisés formés par quatre transistors (deux pull-up P1, P2 et deux pull-down N1, N2), deux transistors d'accès A1, A2 reliant les nœuds internes Q et Q̄ aux lignes de bit BL et BL̄. La ligne de mot WL commande les grilles des transistors d'accès.]

### Chapitre 13 — R1 (grand public, Directeur commercial)
Remarque : Alléger ou aérer les passages les plus techniques ( SRAM, HCI ) sans trahir la rigueur  
Rédaction : deepseek-v4.1-flash · vérification : qwen-3.7-max

> Avant : Une cellule DRAM classique contient un transistor d'accès et un condensateur de stockage.

> Ajout : [Schéma légendé de la cellule DRAM à un transistor et un condensateur : un transistor d'accès T dont la grille est connectée à la ligne de mot WL, le drain à la ligne de bit BL, et la source au nœud de stockage ; un condensateur de stockage Cₛ connecté entre le nœud de stockage et la masse.]

### Chapitre 13 — R16 (académique, Pédagogue universitaire)
Remarque : Corriger les artefacts de génération (ex. caractère « 当 » au chapitre 20) et harmoniser la terminologie franco-anglophone (sense amplifier, marge, node) pour un usage académique stable.  
Rédaction : deepseek-v4.1-flash · vérification : qwen-3.7-max

> Avant : La lecture ne mesure pas la charge avec un instrument parfait : elle demande à un amplificateur de sens — un *sense amplifier* — de décider.

> Après : La lecture ne mesure pas la charge avec un instrument parfait : elle demande à un amplificateur de sens (sense amplifier) de décider.

### Chapitre 20 — R1 (grand public, Directeur commercial)
Remarque : Alléger ou aérer les passages les plus techniques ( SRAM, HCI ) sans trahir la rigueur  
Rédaction : qwen-3.7-max-thinking · vérification : xiaomi-mimo-2.6

> Avant : Près du drain,当 la différence de potentiel entre la source et le drain devient importante

> Après : Près du drain, lorsque la différence de potentiel entre la source et le drain devient importante

### Chapitre 20 — R1 (grand public, Directeur commercial)
Remarque : Alléger ou aérer les passages les plus techniques ( SRAM, HCI ) sans trahir la rigueur  
Rédaction : qwen-3.7-max-thinking · vérification : xiaomi-mimo-2.6

> Avant : Dans une grille très mince, cette fuite participate à la consommation statique.

> Après : Dans une grille très mince, cette fuite participe à la consommation statique.

### Chapitre 20 — R1 (grand public, Directeur commercial)
Remarque : Alléger ou aérer les passages les plus techniques ( SRAM, HCI ) sans trahir la rigueur  
Rédaction : qwen-3.7-max-thinking · vérification : xiaomi-mimo-2.6

> Avant : les interfaces entre couches métalliques et barrières concentrates concentrent la contrainte.

> Après : les interfaces entre couches métalliques et barrières concentrent la contrainte.

### Chapitre 20 — R1 (grand public, Directeur commercial)
Remarque : Alléger ou aérer les passages les plus techniques ( SRAM, HCI ) sans trahir la rigueur  
Rédaction : qwen-3.7-max-thinking · vérification : xiaomi-mimo-2.6

> Avant : Ces facteurs sont utililes, mais ils sont toujours conditionnels

> Après : Ces facteurs sont utiles, mais ils sont toujours conditionnels

### Chapitre 20 — R1 (grand public, Directeur commercial)
Remarque : Alléger ou aérer les passages les plus techniques ( SRAM, HCI ) sans trahir la rigueur  
Rédaction : qwen-3.7-max-thinking · vérification : xiaomi-mimo-2.6

> Avant : Ce point choud peut vieillir plus vite que ses voisins.

> Après : Ce point chaud peut vieillir plus vite que ses voisins.

### Chapitre 20 — R16 (académique, Pédagogue universitaire)
Remarque : Corriger les artefacts de génération (ex. caractère « 当 » au chapitre 20) et harmoniser la terminologie franco-anglophone (sense amplifier, marge, node) pour un usage académique stable.  
Rédaction : qwen-3.7-max-thinking · vérification : xiaomi-mimo-2.6

> Avant : Deux puces sorties du même wafer, placées dans deux machines différentes

> Après : Deux puces sorties de la même tranche (wafer), placées dans deux machines différentes

### Chapitre 20 — R16 (académique, Pédagogue universitaire)
Remarque : Corriger les artefacts de génération (ex. caractère « 当 » au chapitre 20) et harmoniser la terminologie franco-anglophone (sense amplifier, marge, node) pour un usage académique stable.  
Rédaction : qwen-3.7-max-thinking · vérification : xiaomi-mimo-2.6

> Avant : les structures de type « lightly doped drain », les isolants de meilleure qualité

> Après : les structures de type drain légèrement dopé (lightly doped drain), les isolants de meilleure qualité

### Chapitre 21 — R1 (grand public, Directeur commercial)
Remarque : Alléger ou aérer les passages les plus techniques ( SRAM, HCI ) sans trahir la rigueur  
Rédaction : deepseek-v4.1-flash · vérification : qwen-3.7-max (corrigée par le vérificateur)

> Avant : Il y a des formules qui survivent à leur objet.

> Après : Le ralentissement de la densité que l'on observe aujourd'hui s'éclaire par les limites physiques décrites au chapitre 6, mais il ne s'y réduit pas : ces limites rendent chaque pas plus coûteux, elles ne fixent pas seules le calendrier industriel. Il y a des formules qui survivent à leur objet.

### Chapitre 21 — R1 (grand public, Directeur commercial)
Remarque : Alléger ou aérer les passages les plus techniques ( SRAM, HCI ) sans trahir la rigueur  
Rédaction : deepseek-v4.1-flash · vérification : qwen-3.7-max

> Avant : Évitez le mot « garantie » autrement que pour la réfuter, et terminez par une phrase qui transforme l'attente en question sur le coût.

> Ajout : **Ce que vous pouvez désormais dire ou vérifier.** Vous pouvez distinguer une observation, une extrapolation et une réinterprétation commerciale, puis demander devant un graphique quelle grandeur est mesurée et « par rapport à quoi ? ». Vous pouvez rappeler que l'observation de 1965 portait sur les composants par puce, et celle de 1975 sur le coût minimum par composant, non sur la fréquence ni sur le prix. Vous pouvez enfin dire que [fait mesuré] les durées entre générations se sont allongées, sans en faire une annonce d'arrêt : la question devient « quel prix payer pour le prochain point ? ».

## Remarques reportées ou non appliquées

- R1-Critique-1 : doublon de R1-VF-1
- R1-Critique-2 () :  — **reportée** : La règle absolue interdit d'ajouter une référence bibliographique sans auteur, année et titre exact nommés par le jury. Or aucune entrée précise n'est fournie. Une actualisation bibliographique exige un travail de recherche documentaire externe qui dépasse la retouche éditoriale.
- R1-Pédagogue-1 : doublon de R1-VF-1
- R1-Pédagogue-3 : doublon de R1-Critique-2
- R1-ÉdGP-1 : doublon de R1-VF-1
- R1-ÉdGP-2 : doublon de R1-Critique-3
- R1-DirCo-1 : doublon de R1-VF-1
- R1-DirCo-2 : doublon de R1-Pédagogue-2
- R1-DirCo-3 : doublon de R1-Critique-3
- R16-Métho-1 : doublon de R1-Critique-2
- R16-Métho-3 : doublon de R1-VF-3
- R16-Biblio-1 : doublon de R1-Critique-2
- R16-Biblio-2 : doublon de R1-VF-3
- R16-Biblio-3 () :  — **reportée** : L'ajout d'objectifs pédagogiques et d'exercices transformerait l'essai narratif en manuel universitaire, modifiant le public cible et la structure de chaque chapitre. La partie « coquilles » est déjà couverte par R1-VF-1. La refonte demandée dépasse la retouche locale autorisée.
- R16-Prof-1 : doublon de R1-Critique-2
- R16-Prof-2 : doublon de R1-VF-3
- R16-Épistémo-1 () :  — **reportée** : Insérer des renvois numérotés exige des références précises (auteur, année, titre). Aucune référence nouvelle n'est nommée par le jury avec ces trois éléments ; la règle absolue interdit d'en inventer. La demande ne peut être satisfaite sans un travail de sourcing externe.
- R16-Épistémo-2 : doublon de R16-Prof-3
- R16-Épistémo-3 () :  — **reportée** : La remarque propose d'exclure du périmètre la lithographie EUV et les mémoires non volatiles avancées, or le chapitre 10 consacre une section à l'EUV et le chapitre 13 traite la FLASH. Appliquer cette exclusion contredirait le plan existant et supprimerait du contenu déjà rédigé.
- R16-PédagoUniv-1 : doublon de R1-Critique-2
- R16-PédagoUniv-2 : doublon de R16-Épistémo-1
- R16-PédagoUniv-3 : doublon de R16-Prof-3
- R1-VF-3 (chapitre 1) : rejetée par le vérificateur : La retouche corrige à juste titre le comptage (« neuf à onze « 9 » » : 99,9999999 % et 99,999999999 % contiennent bien neuf et onze 9 au total, alors que « chiffres après la virgule » était faux) et les conversions d'impureté (10⁻⁹ à 10⁻¹¹, soit 1 à 0,01 ppb) sont exact
- R1-VF-3 (chapitre 1) : non traitée par le rédacteur : Le chapitre 1 ne contient aucune valeur sur le nombre d'électrons stockés par bit DRAM ni sur l'énergie kT/C en joules ; ces deux points ne peuvent donc pas être vérifiés ni annotés sans introduire un contenu nouveau, ce que la consigne interdit.
- R1-VF-2 (chapitre 5) : non traitée par le rédacteur : Les schémas SRAM/DRAM du chapitre 13 et le glossaire alphabétique de fin d’ouvrage ne peuvent pas être insérés dans cette réponse : seul le chapitre 5 est fourni. La partie concernant le chapitre 5 est traitée ci-dessus.
- R1-Pédagogue-2 (chapitre 5) : non traitée par le rédacteur : Le paragraphe de fin de chapitre 21 ne peut pas être ajouté : seul le chapitre 5 est fourni. La partie concernant la fin du chapitre 5 est traitée ci-dessus.
- R1-ÉdGP-3 (chapitre 6) : non traitée par le rédacteur : La partie de la consigne visant le chapitre 21 (ouverture reliant les limites physiques du chapitre 6 au ralentissement de la densité) n'est pas applicable ici : seul le texte du chapitre 6 a été fourni, et je n'invente aucun contenu pour un chapitre absent.
- R1-VF-3 (chapitre 13) : rejetée par le vérificateur : La retouche proposée brise la voix littéraire et le registre du livre en insérant une parenthèse technique de style note de bas de page ou cahier des charges (« hypothèse : … ; incertitude : … ») au milieu d’un paragraphe narratif. Elle alourdit inutilement la phrase al
- R1-VF-3 (chapitre 13) : rejetée par le vérificateur : La retouche introduit une incohérence numérique majeure : pour C ≈ 1 fF et T = 300 K, le bruit thermique √(kT/C) vaut environ 64 mV, et non 2 mV. La valeur de 2 mV correspondrait à une capacité d'environ 1 pF, ce qui contredit l'hypothèse posée. De plus, l'insertion d'u
- R1-Critique-3 (chapitre 13) : rejetée par le vérificateur : La retouche introduit une analogie de la balançoire qui contredit le fonctionnement physique décrit dans le chapitre. Le texte original explique correctement que la lecture perturbe la cellule car les transistors d'accès connectent les nœuds internes aux lignes de bit p
- R16-Prof-3 (chapitre 13) : rejetée par le vérificateur : La retouche introduit une terminologie française ('marteau de ligne') qui n'est pas d'usage dans la littérature technique francophone sur les semi-conducteurs, où le terme anglais 'row hammer' est conservé comme nom propre du phénomène physique. De plus, cette modificat
- R1-VF-2 (chapitre 13) : non traitée par le rédacteur : Le glossaire alphabétique en fin d'ouvrage ne peut être traité ici car il nécessite une vue d'ensemble de tous les chapitres, pas seulement du chapitre 13.
- R1-Critique-3 (chapitre 13) : non traitée par le rédacteur : L'encadré sur l'injection de porteurs chauds (HCI) concerne le chapitre 20, qui n'est pas fourni dans ce contexte.
- R1-VF-1 (chapitre 20) : ancre absente ou ambiguë
- R1-VF-1 (chapitre 20) : ancre absente ou ambiguë
- R1-VF-1 (chapitre 20) : ancre absente ou ambiguë
- R1-VF-1 (chapitre 20) : ancre absente ou ambiguë
- R1-Critique-3 (chapitre 20) : ancre absente ou ambiguë
- R16-Prof-3 (chapitre 20) : rejetée par le vérificateur : vérification impossible : xiaomi-mimo-2.6 : pas de réponse
- R16-Métho-2 (chapitre 21) : rejetée par le vérificateur : La retouche propose d'insérer le marqueur méta-textuel '[approximation pédagogique]' directement dans le corps du chapitre. Cela viole la règle absolue de ne pas bouleverser le livre et de conserver la même voix : cette balise est une instruction éditoriale ou un commen
- R16-Métho-2 (chapitre 21) : rejetée par le vérificateur : L'ajout du marqueur '[approximation pédagogique]' en début de phrase brise la voix narrative et le registre littéraire du livre. Le texte original est déjà formulé comme une explication qualitative et non comme une loi physique rigoureuse ; cette précision méta-textuell
- R16-Métho-2 (chapitre 21) : rejetée par le vérificateur : L'ajout du marqueur '[approximation pédagogique]' en début de paragraphe brise la voix narrative et le registre littéraire du livre. Le texte original est une explication conceptuelle destinée à corriger une image reçue ; le qualifier explicitement d'approximation dans 
- R16-Métho-2 (chapitre 21) : rejetée par le vérificateur : L'ajout de la mention '[approximation pédagogique]' est une méta-annotation qui brise la voix narrative et le registre du livre. Le texte original est déjà factuellement correct et cohérent avec le reste du chapitre ; cette précision n'apporte aucune valeur au contenu e
- R16-Métho-2 (chapitre 21) : rejetée par le vérificateur : L'ajout du marqueur '[approximation pédagogique]' entre crochets brise la voix narrative et le registre littéraire du livre. Le texte original est déjà factuellement correct et cohérent avec le contexte ; cette insertion métadiscursive est inutile et contraire au style 
- R16-Métho-2 (chapitre 21) : rejetée par le vérificateur : L'ajout de la balise '[fait mesuré]' en début de phrase est une annotation méta-textuelle qui ne respecte pas le registre littéraire et analytique du livre. Elle introduit un marqueur formel absent du reste de l'ouvrage et brise la fluidité de la voix narrative. Le text
- R16-Métho-2 (chapitre 21) : rejetée par le vérificateur : L'ajout du marqueur '[approximation pédagogique]' en tête de phrase brise la voix narrative et le registre littéraire du livre. Le texte original est déjà factuellement correct et nuancé ; l'étiquette méta-textuelle est inutile, intrusive et contraire à la règle de ne p
- R16-Métho-2 (chapitre 21) : rejetée par le vérificateur : L'ajout du marqueur méta-textuel '[approximation pédagogique]' entre crochets brise la voix narrative et le registre littéraire du livre. Le texte original est déjà factuellement exact et cohérent avec le contexte ; cette annotation est superflue et contrevient à la règ
- R16-Métho-2 (chapitre 21) : rejetée par le vérificateur : L'ajout des balises sémantiques '[approximation pédagogique]' et '[projection]' en plein corps de texte rompt la voix narrative et le registre littéraire du livre. Ces métadonnées relèvent d'une annotation technique ou éditoriale, non du texte lui-même. De plus, elles a
- R16-Métho-2 (chapitre 21) : rejetée par le vérificateur : L'insertion de '[fait mesuré]' entre deux points est syntaxiquement incorrecte et brise le rythme littéraire du paragraphe. De plus, cette précision est redondante : la phrase précédente ('Or une observation mesure ce qu'elle mesure') et le contexte immédiat établissent
- R1-Pédagogue-2 (chapitre 21) : non traitée par le rédacteur : Le volet « fin de chapitre 5 » n'est pas traité : le texte du chapitre 5 n'est pas fourni, et une insertion à l'aveugle risquerait de rompre le plan ou de contredire le chapitre. Le volet « fin de chapitre 21 » est traité ci-dessus.
- R1-ÉdGP-3 (chapitre 21) : non traitée par le rédacteur : Le volet « chapitre 6 » n'est pas traité : le texte du chapitre 6 n'est pas fourni, donc la phrase de transition finale ne peut pas être renforcée sans risque d'incohérence. Le volet « ouverture du chapitre 21 » est traité ci-dessus.
- R16-Métho-2 (chapitre 24) : non traitée par le rédacteur : La consigne demande explicitement d'intervenir « au chapitre 21 » en faisant précéder chaque affirmation sur le ralentissement de Moore d'une mention typographique. Or, le texte fourni est uniquement le chapitre 24. Le chapitre 21 n'étant pas disponible, il est impossi
