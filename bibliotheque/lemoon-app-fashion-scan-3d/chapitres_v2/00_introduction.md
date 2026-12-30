## Introduction

### Un vêtement qui cesse d'être une image

Il y a quelques années, on a regardé une vidéo de quelques secondes — une silhouette qui tournait dans une lumière dorée, un manteau qui accrochait le regard par sa coupe, sa matière, quelque chose d'indéfinissable qui donnait envie de le toucher. On a cherché ce manteau. On a ouvert trois applications, tapé des mots-clés approximatifs, comparé des images floues. On ne l'a jamais retrouvé. Ce vêtement existait dans la vidéo, il existait dans notre attention, mais il n'existait nulle part où l'on pouvait le saisir, l'explorer, le retourner, le comprendre.

Cette frustration est devenue une question : que se passerait-il si le vêtement, au moment même où il apparaît dans un contenu, devenait un objet numérique vivant — sélectionnable, explorable, modifiable, achetable ? Non pas une simple vignette cliquable, mais un véritable jumeau numérique que l'on peut tourner en trois dimensions, dont on peut changer la couleur, la matière, la longueur, et que l'on peut, à terme, envoyer en fabrication.

C'est cette question qui structure l'ensemble de ce livre. Le vêtement vivant, ce n'est pas un slogan. C'est un programme technique, fonctionnel et humain : transformer un pixel de vidéo en une fiche produit, une fiche produit en un modèle 3D, un modèle 3D en une expérience de personnalisation, et une personnalisation en une décision d'achat ou de fabrication. Du pixel à la décision humaine. Chaque étape de cette chaîne possède ses propres contraintes, ses propres outils, ses propres risques. Ce livre les parcourt une à une.

### Le sujet : trois disciplines au service d'un objet

Le sous-titre de cet ouvrage annonce clairement son périmètre : *Concevoir, prototyper et évaluer les modules avancés de Fashion Scan, de visualisation 3D et de personnalisation contrôlée — du pixel à la décision humaine.*

Trois disciplines techniques se croisent ici.

La **vision par ordinateur** appliquée à la mode. Détecter un vêtement dans une vidéo, le segmenter, en extraire les attributs — couleur, matière, forme, style — et le relier à un produit existant dans un catalogue. Ce domaine a connu des progrès considérables depuis une décennie, mais il reste semé d'embûches : un vêtement porté, en mouvement, partiellement occlus, sous un éclairage variable, n'a rien à voir avec une photographie studio sur fond blanc. Les architectures existent ; leur adaptation au contexte réel d'un feed vidéo social exige des choix, des compromis et une boucle de correction humaine.

La **visualisation 3D temps réel**. Afficher un vêtement en trois dimensions sur un téléphone, le faire tourner, zoomer sur une couture, changer une texture, tout en maintenant une fluidité acceptable sur des appareils aux capacités très hétérogènes. Les formats d'échange se multiplient, les moteurs de rendu évoluent, mais la question n'est jamais uniquement technique : elle est aussi économique (qui produit les modèles ?), qualitative (quel niveau de fidélité est suffisant ?) et juridique (qui détient les droits sur un asset 3D dérivé d'un design protégé ?).

La **personnalisation contrôlée**. Permettre à un utilisateur de modifier une couleur, une matière, une longueur, un détail — mais uniquement dans les limites compatibles avec la fabrication, les droits du fournisseur et la cohérence visuelle du produit. La personnalisation n'est pas un éditeur graphique libre : c'est un espace de possibilités borné, défini par des règles, des contraintes physiques et des validations humaines.

Ces trois disciplines ne vivent pas en silo. Dans Lemoon, l'application Fashion Ecosystem qui sert de cadre à ce livre, elles s'articulent autour d'un parcours unique : une vidéo dans un feed, un vêtement sélectionné via Fashion Scan, une exploration en 3D, une personnalisation éventuelle, puis une décision — acheter, enregistrer, demander un devis, ou simplement continuer à scroller.

### La démarche : du prototype mesurable à la décision humaine

Je tiens à préciser d'emblée ce que ce livre n'est pas. Il n'est pas un manifeste technologique promettant que la reconnaissance automatique de chaque vêtement dans chaque vidéo sera parfaite dès le premier jour. Il n'est pas non plus un catalogue de solutions miracles. Il ne promet aucun rendement, aucun succès commercial garanti, aucune élimination magique de la complexité.

La démarche que je propose est celle de l'ingénierie progressive : partir de ce qui est faisable aujourd'hui avec des garanties mesurables, prototyper, évaluer, itérer. Le document de cadrage de Lemoon le dit explicitement : la reconnaissance automatique, la génération vidéo fidèle, le patronage automatique et le routage industriel sont des fonctions avancées qui doivent être évaluées et prototypées, pas livrées d'emblée. Le MVP repose sur le tagging manuel, un catalogue contrôlé, un parcours d'achat limité et une affiliation de base. Ce livre accompagne cette logique : chaque chapitre construit un prototype évaluable, avec des métriques, des bancs d'essai et des critères d'acceptation.

Le fil conducteur est la **décision humaine**. À chaque étape du pipeline — détection, segmentation, association produit, rendu 3D, personnalisation — l'automatisation propose, mais l'humain valide, corrige, tranche. Un tag incertain doit être signalé. Une personnalisation incompatible avec la fabrication doit être bloquée. Un modèle 3D visuel ne doit jamais être confondu avec un fichier industriel prêt à produire. Cette prudence n'est pas un frein : c'est la condition de la confiance, et sans confiance, aucune plateforme ne survive.

### À qui s'adresse ce livre

Ce livre s'adresse à plusieurs profils, et j'ai essayé de le rendre lisible pour chacun sans sacrifier la rigueur technique.

**Les développeurs et ingénieurs** qui construiront les modules de vision par ordinateur, le viewer 3D et le moteur de personnalisation. Ils trouveront des architectures, des formats, des pipelines, du code et des critères de performance.

**Les product managers et designers** qui doivent comprendre ce que la technique permet, ce qu'elle ne permet pas encore, et où se situent les arbitrages. Ils trouveront des parcours utilisateurs, des contraintes fonctionnelles et des zones de décision.

**Les spécialistes 3D et les fashion technologists** qui produisent les assets, définissent les règles de personnalisation et font le lien entre le numérique et le physique. Ils trouveront des formats, des contraintes de fabrication et des protocoles de validation.

**Les décideurs et porteurs de projet** qui doivent allouer des ressources, prioriser les phases et comprendre les risques. Ils trouveront une roadmap progressive, des indicateurs et des points de vigilance.

Enfin, **les curieux** qui s'intéressent à la rencontre entre la mode, l'intelligence artificielle et la création numérique. Le livre reste pédagogique ; chaque concept technique est introduit avant d'être approfondi.

### Comment lire ce livre

Le livre est organisé en cinq parties et vingt-quatre chapitres. Chaque chapitre suit une structure commune : il expose le sujet, développe les concepts, propose une mise en œuvre concrète, et se termine par une section « Instruction pour l'agent IA » qui transforme le contenu en tâches exécutables, vérifiables et bornées. Cette dernière section est pensée pour un contexte de production assistée : un agent IA peut exécuter les tâches, produire les fichiers, lancer les tests — mais ne tranche jamais seul les décisions stratégiques, juridiques ou créatives qui restent humaines.

Les blocs de code présents dans le livre sont syntaxiquement valides. Les structures décrites librement, qui ne correspondent pas à un langage exécutable, sont présentées dans des blocs de texte brut. Cette convention permet de distinguer immédiatement ce qui peut être copié-exécuté de ce qui relève de la modélisation conceptuelle.

Le livre ne contredit jamais le document de cadrage de Lemoon. Lorsque le cadrage laisse un point ouvert — par exemple le choix exact de la stack technique, les taux de commission, les fournisseurs de génération vidéo —, le livre le signale comme ouvert et propose des critères de choix sans imposer de réponse définitive.

### Le plan : cinq parties, du pixel à la décision

**Partie I — Fondations de la vision par ordinateur appliquée à la mode** (chapitres 1 à 4). Avant de construire Fashion Scan, il faut comprendre le paysage : quelles tâches de vision existent, quelles architectures de détection sont adaptées au vêtement, comment la segmentation sémantique et par instance fonctionne, et comment représenter un vêtement sous forme d'attributs ou de plongements vectoriels. Cette partie pose le vocabulaire et les outils. Elle ne produit pas encore de prototype Lemoon ; elle équipe le lecteur pour la suite.

**Partie II — Fashion Scan : du pixel à la fiche produit** (chapitres 5 à 9). C'est le cœur du parcours différenciant de Lemoon. Comment détecter et segmenter un vêtement dans une vidéo en temps réel ? Comment en extraire les attributs — couleur, matière, forme, style ? Comment retrouver un article similaire dans un catalogue par similarité visuelle ? Comment gérer l'incertitude, la correction humaine et la confiance ? Cette partie aboutit à un prototype Fashion Scan avec un banc d'essai mesurable. Le document de cadrage rappelle que, pour le MVP, le tagging manuel par le créateur est recommandé ; la reconnaissance automatique est une fonction avancée, différée. Cette partie construit néanmoins la compréhension et le prototype nécessaires pour le jour où cette fonction sera activée.

**Partie III — Viewer 3D et formats d'échange** (chapitres 10 à 14). Une fois le vêtement identifié, comment l'afficher en trois dimensions ? Quels formats utiliser — glTF, USD, FBX, autres — et selon quels critères ? Comment construire un pipeline d'assets depuis la création jusqu'au rendu mobile ? Comment optimiser les niveaux de détail, les textures et la performance ? Cette partie aboutit à un prototype de viewer 3D avec son banc d'essai. Le cadrage Lemoon insiste : un modèle 3D destiné à la visualisation n'est pas automatiquement un modèle prêt à fabriquer. Cette distinction traverse tous les chapitres.

**Partie IV — Personnalisation contrôlée : couleurs, matières, tailles** (chapitres 15 à 19). Le vêtement est visible en 3D ; peut-on le modifier ? Oui, mais dans un cadre. Quel modèle de personnalisation adopter ? Comment le moteur de variantes intègre-t-il les contraintes de fabrication ? Comment prévisualiser en temps réel ? Quelles règles de droits et de validation bornent l'espace des possibles ? Cette partie aboutit à un prototype de personnalisation avec son banc d'essai. Le cadrage Lemoon précise que les modifications ne doivent être proposées que si elles sont compatibles avec un modèle, des règles de fabrication et les droits du fournisseur. La personnalisation est une phase 5 de la roadmap ; ce chapitre la prépare.

**Partie V — Intégration, qualité, risques et décision** (chapitres 20 à 24). Les modules existent ; comment les intégrer au catalogue, au feed et au parcours d'achat de Lemoon ? Comment unifier les bancs d'essai et les métriques transversales ? Quels risques de qualité, de droits et de cohérence visuelle faut-il anticiper ? Quelles recommandations finales formuler ? Et quelle feuille de route post-MVP dessiner pour les modules avancés ? Cette partie referme la boucle : elle ramène chaque choix technique à la décision humaine qui le valide ou le rejette.

### Ce que ce livre laisse ouvert

Par fidélité au document de cadrage, plusieurs points restent explicitement ouverts et ne seront pas tranchés dans ces pages :

- Le choix de la stack technique exacte (langages, frameworks, hébergement) relève de l'équipe technique après étude des compétences, coûts et volumes.
- Les taux de commission, les budgets de campagne et les exemples commerciaux sont des hypothèses de travail, pas des engagements.
- Le fournisseur technologique de génération vidéo IA, les droits associés et les limites de fidélité doivent faire l'objet d'une évaluation dédiée.
- Les questions juridiques précises — propriété intellectuelle, droits à l'image, conformité RGPD ou équivalent, obligations de transparence des contenus IA et sponsorisés — nécessitent une revue par des spécialistes du droit applicable aux pays de lancement.
- Le patronage automatique, la gamme de montage industrielle et le routage multi-ateliers sont des horizons de long terme qui exigent des spécialistes du textile et de la production.

Ce livre signale ces ouvertures à chaque fois qu'elles se présentent. Il propose des critères de décision, des questions à poser, des risques à surveiller — mais il ne se substitue pas aux instances qui doivent trancher.

### Une conviction

Si je devais résumer la conviction qui traverse ces vingt-quatre chapitres, ce serait celle-ci : la technologie la plus impressionnante ne vaut rien si elle produit un vêtement numérique que personne ne peut acheter, un modèle 3D que personne ne peut fabriquer, ou une personnalisation que personne n'a le droit de réaliser. Le vêtement vivant n'est vivant que s'il est relié, à chaque étape, à une réalité physique, économique et humaine. Le pixel n'est qu'un point de départ. La décision — acheter, créer, fabriquer, renoncer — appartient toujours à une personne.

Ce livre est un outil pour construire cette chaîne, maillon par maillon, avec honnêteté sur ce qui fonctionne, ce qui échoue et ce qui reste à inventer.

Bonne lecture, et bon travail.

---

### Instruction pour l'agent IA

**Objectif** : Vérifier que l'introduction du livre est cohérente, complète et conforme au format éditorial avant publication.

**Entrées** :
- Fichier `livre/introduction.md` (le présent texte)
- Document de cadrage Lemoon v1.0 (référence obligatoire)
- Plan global du livre (24 chapitres, 5 parties)

**Tâches** :
1. Vérifier que l'introduction annonce les cinq parties et les vingt-quatre chapitres du plan global.
2. Vérifier que le public visé est explicitement identifié (développeurs, product managers, spécialistes 3D, décideurs, curieux).
3. Vérifier que la démarche « du pixel à la décision humaine » est présentée comme fil conducteur.
4. Vérifier qu'aucune promesse irréaliste (succès garanti, perfection immédiate) n'est formulée.
5. Vérifier que les points laissés ouverts par le document de cadrage sont signalés comme tels dans l'introduction.
6. Vérifier que le ton est à la première personne lorsque c'est naturel, sans invention d'anecdotes biographiques vérifiables.
7. Vérifier que le format Markdown utilise `##` pour le titre principal et `###` pour les sections.
8. Vérifier que la longueur est d'environ 3 000 mots (± 10 %).
9. Vérifier que la section « Instruction pour l'agent IA » est présente et contient les sept blocs obligatoires dans l'ordre.

**Fichiers à produire** :
- `livre/introduction.md` : texte final de l'introduction en Markdown, prêt pour intégration dans le pipeline d'édition.
- `livre/metadata/introduction.yaml` : métadonnées du chapitre (titre, auteur, date, version, nombre de mots estimé, mots-clés).

**Critères d'acceptation** :
- [ ] L'introduction est rédigée en français, style clair et pédagogique.
- [ ] Les cinq parties sont annoncées avec leurs numéros de chapitres.
- [ ] Le document de cadrage Lemoon est mentionné comme référence sans être contredit.
- [ ] Aucune reproduction de texte protégé par le droit d'auteur.
- [ ] La section « Instruction pour l'agent IA » est complète et ordonnée.
- [ ] Le fichier YAML de métadonnées est syntaxiquement valide.

**Tests** :
- Test automatisé de validation YAML sur `livre/metadata/introduction.yaml`.
- Test de comptage de mots sur `livre/introduction.md` (cible : 2 700 à 3 300 mots).
- Test de présence des balises `##` et `###` en nombre cohérent avec la structure annoncée.
- Test de non-présence de termes interdits (« garanti », « assuré à 100 % », « rendement certain »).

**Décision humaine** : Le ton général de l'introduction (niveau de familiarité, choix des métaphores, degré de technicité du vocabulaire introductif) est soumis à validation par l'auteur ou l'éditeur avant diffusion. L'agent ne décide pas seul du positionnement éditorial.

## Chapitre 1 – Panorama des tâches de vision pour le vêtement

### Commencer par le vocabulaire, pas par le modèle

Je commence ce premier chapitre par une mise en garde : dans la vision par ordinateur appliquée à la mode, la plupart des confusions naissent d'un vocabulaire imprécis. On dit « détection » pour parler de « reconnaissance », « reconnaissance » pour parler de « recherche d'image similaire », et « segmentation » pour désigner un simple cadre dessiné autour d'un vêtement. Ces mots ne sont pas interchangeables. Ils correspondent à des entrées, des sorties, des modèles et des coûts différents.

Ce manque de précision a des conséquences concrètes dans un projet comme Lemoon. Si l'on annonce « Fashion Scan reconnaît automatiquement les vêtements », on laisse croire que le système sait à la fois localiser un vêtement dans une image, identifier sa catégorie, lire ses attributs, retrouver sa référence exacte dans un catalogue et vérifier que cette référence correspond bien au produit porté. Or ce sont cinq tâches distinctes, dont certaines sont robustes aujourd'hui et d'autres restent fragiles. Le document de cadrage le rappelle avec raison : dans le MVP, le tagging manuel par le créateur ou le fournisseur est recommandé ; la reconnaissance automatique est une fonctionnalité avancée, à prototyper et à évaluer.

Ce chapitre dresse donc la carte des tâches avant d'entrer dans les architectures. Mon objectif n'est pas de convaincre que tout est possible, mais de rendre visibles les frontières entre ce que l'ordinateur voit, ce qu'il devine et ce qu'il peut affirmer. C'est cette frontière qui déterminera, plus tard, où placer la correction humaine.

### Une taxonomie en sept tâches

Je propose de découper le paysage en sept familles. Cette découpe n'est pas la seule possible, mais elle a l'avantage de correspondre aux entités du cadrage Lemoon : `Video`, `ContentTag`, `Garment`, `Product`, `ProductVariant`, `3DAsset` et `AffiliateLink`.

**La classification** attribue une étiquette à une image entière : « veste », « robe », « streetwear ». Elle répond à la question « de quoi s'agit-il ? » sans dire où.

**La détection d'objets** ajoute la localisation : un cadre rectangulaire, une classe et un score de confiance. Elle répond à « où se trouve le vêtement, et quelle est sa catégorie probable ? ».

**La segmentation** descend au niveau du pixel : elle produit un masque qui suit les contours réels du vêtement, et non un rectangle. Elle répond à « quels pixels appartiennent à ce vêtement précis ? ».

**L'estimation de pose** repère les points du corps — épaules, couds, poignets, hanches, chevilles. Elle ne décrit pas le vêtement, mais elle aide à comprendre comment il est porté.

**L'extraction d'attributs** prédit des propriétés fines : couleur, motif, matière, longueur, type de fermeture, coupe. Elle répond à « comment est-ce fait ? ».

**Le plongement visuel et la recherche par similarité** transforment une image en vecteur, puis comparent ce vecteur à ceux des produits du catalogue. Elle répond à « quel article du catalogue ressemble le plus à ceci ? ».

**Le suivi temporel**, enfin, maintient l'identité d'un vêtement d'une image à l'autre dans une vidéo. Il répond à « est-ce toujours le même manteau, trois secondes plus tard ? ».

Aucune de ces tâches ne suffit seule à faire un Fashion Scan. Le module est une composition, avec des portes de confiance entre chaque étape et un droit de veto humain à plusieurs endroits.

```text
Vidéo (Video)
   │
   ├── détection de cadres ──────────► bbox + score
   │                                       │
   ├── suivi temporel ───────────────► identifiant Garment stable
   │                                       │
   ├── segmentation par instance ────► masque du vêtement
   │                                       │
   ├── lecture d'attributs ──────────► catégorie, couleur, matière, coupe
   │                                       │
   └── similarité visuelle ──────────► candidats Produit (Product)
                                           │
                     seuil de confiance + confirmation humaine
                                           │
               ContentTag → Garment → ProductVariant → fiche produit
```

### La détection : trouver le vêtement dans le désordre

La détection d'objets est la tâche la plus connue et la plus documentée. Son format de sortie est simple : un rectangle défini par quatre coordonnables, une étiquette de classe et une probabilité. Cette simplicité est trompeuse. Dans une vidéo de mode, le vêtement n'est jamais isolé.

Prenons une scène banale : une personne marche dans la rue, porte une veste ouverte, un t-shirt imprimé, un jeans, des baskets, un sac en bandoulière. La veste recouvre partiellement le t-shirt. Le sac masque une manche. Le jeans se confond avec une ombre. Le pied en mouvement produit un flou de bougé. La caméra change d'angle d'un plan à l'autre. Dans ces conditions, un détecteur entraîné sur des images propres peut produire des cadres instables, des classes erronées ou des doublons.

J'identifie quatre difficultés propres au vêtement porté.

La première est l'**occlusion**. Un vêtement est rarement visible en entier ; le système doit deviner une présence à partir de fragments. La deuxième est la **variation d'échelle** : un accessoire occupe quelques dizaines de pixels, un manteau plusieurs centaines de milliers. La troisième est la **redondance des catégories** : deux hauts superposés, deux couches, une écharpe qui ressemble à un col. La quatrième est le **mouvement** : la silhouette déforme le vêtement à chaque image, ce qui modifie l'apparence que le modèle a appris à reconnaître.

Ces difficultés expliquent pourquoi la détection, même lorsqu'elle est performante sur des benchmarks généraux, ne doit pas être traitée comme une vérité. Dans Lemoon, un cadre de détection est une **hypothèse de tag**. Il devient un `ContentTag` exploitable seulement après seuillage, stabilisation temporelle et, dans les cas incertains, confirmation par le créateur.

Le chapitre 2 entrera dans les architectures — détecteurs en deux étapes, détecteurs à passe unique, approches sans ancres — et dans les compromis entre précision et coût de calcul sur mobile. Je retiens ici une règle de conception : un score élevé n'est pas une preuve, et un score faible n'est pas une absence. Un vêtement non détecté peut simplement être mal éclairé.

### La segmentation : du rectangle au contour

Là où la détection dessine une boîte, la segmentation dessine une frontière. Cette distinction est décisive pour l'expérience utilisateur de Lemoon. Quand une personne touche un vêtement dans la vidéo pour l'ouvrir en fiche produit, l'interface doit mettre en évidence ce vêtement précis, pas une zone approximative qui englobe le bras et le mur derrière.

On distingue habituellement trois niveaux.

La **segmentation sémantique** classe chaque pixel du cadre selon une catégorie : tous les pixels « veste » reçoivent la même étiquette. Elle ne distingue pas deux vestes différentes. La **segmentation par instance** sépare les objets de même catégorie : la veste A et la veste B ont deux masques distincts. La **segmentation panoptique** combine les deux approches, en traitant aussi les régions sans objet — le fond, le trottoir, la vitrine.

Pour Fashion Scan, c'est la segmentation par instance qui importe. Un outfit comporte fréquemment plusieurs pièces de la même famille : deux sacs, deux paires de lunettes, deux couches superposées. Sans séparation des instances, le système ne sait pas quel masque associer à quel produit.

La qualité du masque a trois effets en aval. Elle détermine la précision du surlignage tactile. Elle influence la qualité de l'extraction d'attributs — si le masque inclut le fond, la couleur dominante mesurée sera fausse. Elle conditionne enfin la comparaison avec un `3DAsset` : un contour propre permet de vérifier que la silhouette du produit numérique correspond à celle du vêtement filmé.

Le chapitre 3 détaillera ces mécanismes. Je signale dès maintenant une limite qui reviendra souvent : un masque peut être visuellement convaincant et techniquement inutilisable s'il manque les bords d'une manche ou s'il fusionne deux pièces. La beauté d'un contour n'est pas une mesure de qualité ; la mesure est l'écart entre ce contour et la réalité du vêtement.

### L'extraction d'attributs : lire ce que le modèle ne nomme pas

Une fois le vêtement isolé, reste à le décrire. C'est la tâche la plus proche du travail d'un curateur ou d'un vendeur : dire si la veste est beige ou grise, si le tissu paraît lisse ou texturé, si la coupe est droite ou cintrée, si le motif est uni, rayé ou imprimé.

Cette tâche est **multi-étiquette** : un même vêtement porte simultanément plusieurs attributs vrais. Elle est aussi **hiérarchique** : « manteau » est plus général que « manteau long », qui est plus général que « manteau long en laine beige ». Enfin, elle est déséquilibrée : certaines couleurs et certaines catégories dominent les jeux d'entraînement, tandis que les motifs rares, les matières techniques et les détails de finition sont sous-représentés.

Je distingue deux familles d'attributs dans Lemoon.

Les attributs **objectifs et vérifiables** — couleur dominante, présence d'un motif, longueur relative — peuvent être proposés automatiquement, puis corrigés. Ils alimentent la fiche produit et le filtre de recherche.

Les attributs **interprétatifs ou engageants** — matière supposée, style, gamme de prix, origine — doivent rester prudents. Deviner « laine » sur une image est une hypothèse ; affirmer « laine » sur une fiche produit engage la responsabilité du vendeur. Le cadrage Lemoon demande que la disponibilité, les matières et la conformité soient renseignées par des sources fiables, pas inférées. L'image peut suggérer ; la fiche doit certifier.

Cette distinction prépare le chapitre 6. Elle prépare aussi le chapitre 18 : une personnalisation de matière ne peut être proposée que si la matière de référence est connue et autorisée par le fournisseur.

Un exemple de sortie structurée, avec ses réserves explicites :

```json
{
  "video_id": "vid_8f21",
  "frame_ms": 1240,
  "garment_id": "gar_0042",
  "task_outputs": {
    "detection": {
      "bbox": [112, 86, 340, 512],
      "score": 0.91
    },
    "segmentation": {
      "mask_ref": "mask://gar_0042@1240",
      "area_px": 48210,
      "contour_quality": "good"
    },
    "attributes": {
      "category": "outerwear",
      "color": "beige",
      "pattern": "solid",
      "material_guess": "wool_blend",
      "material_status": "inferred_not_confirmed"
    },
    "link": {
      "product_id": "prd_1177",
      "match_type": "candidate_pending_review",
      "score": 0.76
    }
  },
  "confidence_gate": "review_required",
  "human_validation": {
    "status": "pending",
    "reviewer_role": "creator"
  }
}
```

Ce document ne dit pas « ceci est un manteau en laine ». Il dit « ceci ressemble à un manteau, la couleur est beige, la matière est une hypothèse, et la liaison produit attend une revue ». Cette honnêteté formelle est, à mes yeux, la base d'une confiance utilisateur durable.

### La similarité visuelle : retrouver un article, pas inventer une correspondance

Vient ensuite la question commerciale : à quel produit du catalogue associer ce vêtement ? La réponse repose sur les plongements visuels. Un modèle transforme une image en vecteur de nombres ; les produits du catalogue sont vectorisés de la même manière ; on cherche les vecteurs les plus proches.

Trois précisions s'imposent.

D'abord, la proximité dans un espace vectoriel n'est pas une identité. Deux manteaux beiges de coupes proches auront des vecteurs proches, même s'ils proviennent de marques différentes. C'est pourquoi le document de cadrage demande de **distinguer clairement les produits similaires des produits identiques**. Un seuil de similarité élevé autorise à parler de référence probable ; un seuil plus bas doit afficher « alternatives de style » sans suggérer qu'il s'agit du même article.

Ensuite, l'identification fiable passe rarement par l'image seule. Un SKU fournisseur, un tag créateur, une correspondance de motifs, une étiquette visible ou une description de campagne sont des signaux plus forts qu'une distance vectorielle. La bonne architecture combine ces signaux et attribue un poids plus élevé aux données déclarées par les acteurs autorisés.

Enfin, le risque juridique est réel. Proposer une « alternative » qui reprend un logo, un motif distinctif ou un design protégé contreviendrait au périmètre défini par Lemoon : l'application n'organise pas la vente de contrefaçons. Le moteur de similarité doit donc être borné par des règles d'exclusion, et pas seulement par un score de distance. Le chapitre 7 traitera de la recherche d'articles similaires ; le chapitre 18 traitera des droits qui la limitent.

### Le suivi temporel et la lecture de scène

Une vidéo n'est pas une succession d'images indépendantes. Si le système réidentifie un vêtement à chaque image, le tag clignote, le score fluctue et l'expérience devient désagréable. Le suivi temporel attribue un identifiant stable à chaque `Garment` entre les images. Il s'appuie sur la proximité spatiale, l'apparence et la cohérence du mouvement.

Ce suivi a une fonction économique. Recalculer détection, segmentation et similarité sur chaque image coûte cher en calcul et en bande passante. Un pipeline bien conçu traite un nombre limité d'images clés, propage les résultats, puis revérifie lorsque la scène change suffisamment. Le chapitre 5 répondra à la question du temps réel, en distinguant le traitement sur appareil et le traitement côté serveur.

La lecture de scène complète ce dispositif. L'estimation de pose permet de savoir si une pièce se trouve au niveau des épaules, des hanches ou des pieds : elle désambiguïse « haut », « pantalon » et « chaussures » bien mieux que l'apparence seule. Le contexte — intérieur, extérieur, défilé, rue — aide à interpréter un look. Le cadrage Lemoon parle d'`Outfit` et de tags de look : ces objets ne sont pas des vêtements isolés, mais des compositions qu'il faut comprendre dans leur ensemble.

Je formule ici une règle simple : le corps est un repère plus stable que le tissu. Quand le vêtement se déforme, la posture du corps reste lisible. Un bon système de Fashion Scan utilise cette stabilité au lieu de la combattre.

### Ce que Fashion Scan compose réellement

Le tableau suivant résume la correspondance entre les tâches de vision, les objets du cadrage et le degré d'automatisation recommandé pour le MVP.

| Tâche | Sortie principale | Entité Lemoon | Automatisation dans le MVP |
|---|---|---|---|
| Détection | Cadre + score | `ContentTag` candidat | Non, tag manuel recommandé |
| Segmentation par instance | Masque | `Garment` | Prototype évalué, non livré |
| Lecture d'attributs | Étiquettes multiples | `Garment`, fiche produit | Suggestion jamais certification |
| Similarité visuelle | Candidats classés | `Product` | Candidats non confirmés automatiquement |
| Suivi temporel | Identifiant stable | `Garment` dans `Video` | Expérimental, banc d'essai requis |
| Estimation de pose | Points du corps | `Outfit` | Aide contextuelle |
| Correction humaine | Validation ou rejet | `ContentTag`, `AuditLog` | Obligatoire sur les cas incertains |

Ce tableau n'est pas une roadmap. C'est une carte de responsabilité. Il indique quelles tâches peuvent produire une suggestion, lesquelles produisent une donnée affichable, et lesquelles exigent une signature humaine.

La configuration ci-dessous montre comment je formaliserais ces choix sans préjuger des modèles retenus. Les seuils sont des hypothèses de départ à calibrer sur un banc d'essai, pas des constants définitives.

```yaml
mvp_mode: manual_tagging
tasks:
  - id: detect_garment
    kind: detection
    output: bbox_with_score
    min_score: 0.65
    automatic_in_mvp: false
  - id: segment_garment
    kind: instance_segmentation
    output: mask
    min_score: 0.70
    automatic_in_mvp: false
  - id: read_attributes
    kind: multi_label_classification
    output: attribute_suggestions
    automatic_in_mvp: false
    certification_allowed: false
  - id: recognize_reference
    kind: visual_retrieval
    output: product_candidate
    min_score: 0.82
    automatic_in_mvp: false
    human_confirmation_required: true
  - id: track_garment
    kind: temporal_tracking
    output: stable_garment_id
    automatic_in_mvp: false
```

Le champ `mvp_mode: manual_tagging` est le plus important. Il rappelle que la sophistication du pipeline ne dispense pas du parcours simple : un créateur qui tague manuellement son vêtement offre aujourd'hui une expérience plus fiable qu'un détecteur approximatif. L'automatisation viendra ensuite, mesurée contre cette référence humaine.

### Mesurer les tâches sans confondre les métriques

Chaque tâche possède sa mesure technique, et ces mesures ne se valident pas entre elles. Une bonne précision de détection ne compense pas un mauvais masque. Un bon masque ne compense pas une erreur de catégorie. Une correspondance visuelle proche ne compense pas l'absence de confirmation du fournisseur.

Je retiens les mesures techniques suivantes, qui seront reprises et unifiées au chapitre 21 : l'intersection sur union pour les cadres et les masques, la précision moyenne par catégorie pour la détection, l'exactitude par attribut pour la lecture fine, le rappel top-k pour la recherche d'articles, et la continuité d'identité pour le suivi.

Mais ces mesures ne suffisent pas à piloter Lemoon. Le document de cadrage donne des indicateurs produits plus parlants : sélections de vêtements, ouvertures de fiches, sessions 3D, ajouts au panier, conversion, retours, taux de disponibilité. À ces indicateurs j'ajoute trois mesures de confiance que chaque prototype devra rapporter :

- le **taux de correction humaine**, c'est-à-dire la proportion de suggestions modifiées ou rejetées ;
- le **taux d'abstention**, c'est-à-dire la proportion de cas où le système refuse de proposer une correspondance ;
- le **taux de fiche correcte**, mesuré après validation par un opérateur ou par le créateur.

Le taux d'abstention mérite un commentaire. Un système qui refuse de répondre quand il n'est pas sûr est souvent perçu comme moins performant qu'un système qui répond toujours. C'est l'inverse. Dans un parcours d'achat, une mauvaise correspondance coûte plus cher qu'une absence de réponse : elle génère un retour, une réclamation et une perte de confiance. La capacité à dire « je ne sais pas » est une fonctionnalité.

### Ce que ce chapitre ne tranche pas

Je respecte ici les ouvertures du document de cadrage. Ce chapitre ne choisit pas de modèle, ne fixe pas de fournisseur technologique, ne décide pas du budget de calcul et ne promet pas que la reconnaissance automatique sera activée à telle date. Il ne tranche pas non plus les questions de droits à l'image, d'étiquetage des contenus ou de responsabilité en cas d'erreur de correspondance.

Il établit seulement un cadre de réflexion : nommer les tâches, séparer l'hypothèse de la certitude, mesurer chaque étape avec sa propre métrique, et laisser à l'humain la décision finale sur ce qui est affiché.

C'est avec ce cadre que j'aborde le chapitre suivant. Maintenant que nous savons *ce que* nous cherchons à détecter, il faut comprendre *comment* les architectures de détection répondent — et ce qu'elles coûtent quand on les transporte d'un serveur vers un téléphone.

### Instruction pour l'agent IA

**Objectif** : Vérifier que le chapitre 1 est conforme au plan, au cadrage Lemoon et au format éditorial avant intégration dans le manuscrit.

**Entrées** :
- Fichier `livre/chapitres/chapitre-01.md` (le présent texte)
- Document de cadrage Lemoon v1.0 (référence obligatoire)
- Fichier `livre/introduction.md` (pour la continuité du ton)
- Glossaire du cadrage (section 29)

**Tâches** :
1. Vérifier que les sept familles de tâches de vision sont définies avec leur sortie respective.
2. Vérifier que chaque tâche est reliée à au moins une entité du cadrage (`Video`, `ContentTag`, `Garment`, `Product`, `Outfit`).
3. Vérifier que le MVP est décrit en mode `manual_tagging` et que l'automatisation est présentée comme différée.
4. Vérifier que la distinction entre produit identique et produit similaire est explicitée.
5. Vérifier que le bloc JSON est syntaxiquement valide et contient un champ d'hypothèse non certifiée.
6. Vérifier que le bloc YAML est syntaxiquement valide et que `mvp_mode` vaut `manual_tagging`.
7. Vérifier que le schéma `text` décrit la chaîne vidéo → fiche produit avec une porte de confirmation humaine.
8. Vérifier qu'aucune promesse de performance irréaliste ni de date d'activation n'est formulée.
9. Vérifier que le chapitre se termine exactement par la section « Instruction pour l'agent IA » avec les sept blocs dans l'ordre.

**Fichiers à produire** :
- `livre/chapitres/chapitre-01.md` : texte final du chapitre en Markdown.
- `livre/metadata/chapitre-01.yaml` : métadonnées (titre, partie, numéro, auteur, version, nombre de mots, mots-clés, dépendances).
- `livre/tests/test_chapitre_01.py` : tests automatisés de conformité.

**Critères d'acceptation** :
- [ ] Le titre principal utilise `##` et toutes les sections utilisent `###`.
- [ ] Les trois blocs de code (JSON, YAML, text) sont syntaxiquement corrects pour leur format.
- [ ] Le tableau des correspondances contient au moins sept lignes de tâches.
- [ ] Le chapiture ne contredit pas le cadrage sur le report de la reconnaissance automatique.
- [ ] La mesure « taux d'abstention » est définie.
- [ ] La dernière section du fichier est bien l'instruction pour l'agent IA.

**Tests** :
- Test de parsing JSON sur le bloc `json` (échec si virgule finale ou clé non citée).
- Test de parsing YAML sur le bloc `yaml` et assertion `mvp_mode == "manual_tagging"`.
- Test de présence des chaînes `ContentTag`, `Garment`, `ProductVariant`, `Outfit`.
- Test d'absence de formulations engageantes du type « reconnaissance parfaite » ou « livrée dès le MVP ».
- Test de comptage de mots avec cible 2 700 – 3 300 mots.

**Décision humaine** : Le choix des seuils de confiance (`min_score`) et l'activation effective de l'une ou l'autre tâche d'automatisation dans le produit relèvent du product owner et de l'équipe technique après banc d'essai. L'agent ne fixe pas ces valeurs seul.