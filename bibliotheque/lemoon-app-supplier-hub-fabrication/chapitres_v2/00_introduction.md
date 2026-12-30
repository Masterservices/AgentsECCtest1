## Introduction

### Le fil et le feed

Une vidéo courte, un mouvement de tissu, une coupe qui accroche l'œil, et puis rien : pas de marque, pas de prix, pas de composition, pas de moyen de savoir si le vêtement existe vraiment, ni qui pourrait le reproduire. C'est ce « rien » que ce livre prend au sérieux. Il ne s'agit pas de rajouter un bouton « acheter » à un feed, ni de promettre qu'une intelligence artificielle transformera un jour n'importe quelle image en dossier industriel prêt à coudre. Il s'agit de rendre lisible une chaîne qui existe déjà, morceau par morceau, entre le contenu, le produit, le fournisseur, l'atelier et la personne qui décide — et de se demander ce qu'on peut honnêtement mesurer avant d'automatiser quoi que ce soit.

Le document de cadrage du projet Lemoon, *Fashion Ecosystem*, version 1.0, formule la vision en une phrase que je garde en tête tout au long de ces pages : « du contenu au vêtement, du vêtement à la création, de la création à la production ». Cette phrase est une direction, pas une garantie. Le même document rappelle qu'il ne remplace ni les spécifications techniques, ni les maquettes, ni les contrats, ni les études de faisabilité, et que les éléments avancés — reconnaissance automatique, génération vidéo fidèle, patronage automatique, routage industriel et achats automatisés — doivent être évalués et prototypés. Je n'écris donc pas un manuel d'installation. J'écris une cartographie de travail, avec ses zones connues, ses zones floues et ses points de décision.

Je signe ce livre en tant qu'Oussama Ghorbel, auteur de *Du fil au feed*. Je n'y ajoute ni parcours personnel vérifiable, ni anecdote de terrain, ni chiffre de succès. Ce que j'y apporte est une discipline de lecture : nommer les objets, distinguer ce qui est observé de ce qui est déclaré, séparer ce qui est décidé de ce qui reste ouvert, et refuser de faire passer une hypothèse pour une vérité opérationnelle. C'est une posture modeste, mais c'est la seule qui permette de parler fabrication sans mentir.

### Le sujet : une chaîne, pas une fonctionnalité de plus

L'erreur la plus fréquente, quand on parle d'une application de mode, est de raisonner en écrans. Un feed, une fiche produit, un panier, un tableau de bord. Ces écrans existent dans Lemoon, et le cadrage les décrit précisément. Mais ils ne sont pas le sujet de ce livre. Le sujet, c'est ce qui les relie : la transformation d'une inspiration en objet exploitable, puis en objet vérifiable, puis — seulement si les données, les droits et les capacités le permettent — en objet fabriqué.

Le parcours différenciant du projet est décrit simplement dans le cadrage : l'utilisateur ouvre le feed, regarde une vidéo, active la sélection d'un vêtement ou touche un tag produit, ouvre une fiche avec le nom, la marque, le prix, les tailles, les couleurs, la disponibilité et le vendeur, consulte un modèle 3D s'il existe, puis choisit d'acheter l'original, de voir une alternative, d'enregistrer le look, de personnaliser ou de demander une fabrication. La commande et l'attribution de commission sont ensuite enregistrées selon les règles de tracking.

Chacune de ces étapes suppose une chose invisible mais indispensable : une donnée fiable, datée, versionnée et attribuable. Le tag suppose un produit réellement référencé. Le prix suppose une source et une date. La disponibilité suppose un stock mesuré. La commission suppose une attribution convenue. La fabrication suppose un dossier technique, des mesures, une nomenclature, une gamme, un atelier capable et un devis accepté. Si l'un de ces maillons manque, le parcours ne « plante » pas toujours techniquement : il devient trompeur. C'est pire. Un utilisateur peut croire acheter un vêtement disponible alors que le stock est une déclaration ancienne ; un créateur peut croire gagner une commission alors que la fenêtre d'attribution n'a jamais été définie ; un atelier peut recevoir une demande que sa machine ne sait pas exécuter.

Ce livre part donc d'un principe énoncé dans le cadrage et que je répète souvent : le vêtement est l'objet central de l'expérience, et non un simple argument commercial ajouté à un réseau social. Un feed saturé de publicités détruit la qualité de la découverte. Un catalogue qui mélange original, alternative inspirée et création personnalisée sans les distinguer détruit la confiance. Un réseau d'ateliers présenté comme « automatisé » alors que personne n'a validé la capacité réelle détruit la crédibilité du projet. La chaîne vaut moins par sa longueur que par la solidité de ses jointures.

### Le périmètre : ce que ce livre couvre, et ce qu'il laisse au cadrage

Le cadrage recommande un MVP précis : inscription, profils et rôles de base ; feed vertical vidéo et publication ; follow, likes, commentaires, sauvegarde et partage ; tags produits ajoutés manuellement ; fiches produits avec images, variantes, prix et fournisseur ; liens d'achat ou checkout limité à un périmètre contrôlé ; affiliation de base, attribution, dashboard créateur et commissions ; espace fournisseur minimal ; outils admin, modération et analytics. Il diffère ensuite la reconnaissance automatique de chaque vêtement, la 3D universelle et la personnalisation complexe, la génération IA de vidéos parfaitement fidèles, le patronage automatique industriel, l'achat automatique de matières, le routage complet, la production multi-ateliers et les commandes groupées automatisées à grande échelle.

Je respecte cette frontière. Ce livre ne propose pas de déplacer la 3D, l'IA ou la fabrication dans le MVP « parce que c'est attrayant ». Il s'intéresse à ce qui les rendraient un jour utilisables : la qualité des données produit, la traçabilité des fichiers, la mesure des capacités, la clarté des règles d'attribution et la possibilité de dire non.

Mon propos se resserre autour de quatre objets que le sous-titre annonce. Le **Supplier Hub**, d'abord : comment rendre l'offre lisible et vérifiable, sans inventer de partenaire ni de stock. Le **Manufacturing Engine**, ensuite : comment transformer un modèle numérique en dossier technique discutable, en gardant présent à l'esprit qu'un fichier de visualisation n'est pas un fichier industriel. Le **réseau d'ateliers**, ensuite encore : comment apparier un besoin et une capacité avec un score explicable, comparer des devis et n'acheter de matières qu'après autorisation. Enfin la **recommandation vérifiable** : comment passer du produit à l'atelier sans manipuler le feed, sans transformer l'attention en marchandise opaque et sans confondre une similarité visuelle avec une identité de référence.

Le reste du cadrage — réseaux sociaux, commerce, creator wallet, campagnes, AI Content Studio, profil stylistique, KPI, modèle économique — reste la référence commune. Je ne le réécris pas ; je m'y reporte. Quand une question sort de mon périmètre, je la signale plutôt que d'y répondre à sa place.

### La démarche : rendre visible, mesurable et réversible

Trois gestes structurent le livre.

Le premier est de **rendre visible**. Une chaîne qu'on ne peut pas dessiner ne peut pas être discutée. C'est pourquoi la première partie cartographie le trajet complet, du feed à l'atelier, avant toute optimisation. On n'améliore raisonnablement que ce qu'on peut nommer. Les entités du cadrage — User, Video, Product, ProductVariant, Supplier, 3DAsset, Pattern, BOM, Quote, ProductionOrder, QCRecord, Commission, Payout, AuditLog — ne sont pas là pour impressionner : elles sont les noms des boîtes entre lesquelles circulent les responsabilités. Les rendre visibles, c'est déjà réduire le risque qu'une responsabilité se perde entre deux boîtes.

Le deuxième geste est de **rendre mesurable**. Le cadrage le dit clairement : les données de qualité, de délais et de capacité doivent être mesurables, et non uniquement déclaratives ; les données financières et de production doivent être historisées et versionnées ; une commission, un prix ou un fichier technique ne doit pas être modifié rétroactivement sans traçabilité. Un banc d'essai n'est pas un luxe réservé aux laboratoires. C'est un moyen de transformer une discussion d'opinion en discussion de résultat. « Ce fournisseur est fiable » n'est pas mesurable. « Sur les douze derniers devis, dix ont été confirmés dans le délai annoncé, écart médian mesuré, deux litiges ouverts » est mesurable. Je préfère la seconde phrase, même si elle est moins flatteuse.

Le troisième geste est de **rendre réversible**. C'est le point le plus important pour un projet de cette ampleur. Le cadrage multiplie les garde-fous : génération de patrons assistée et validée par des professionnels, affectation d'atelier et achats de matières soumis à seuils, validations, budgets, annulation et traçabilité, attribution des conversions selon des règles définies, contrôle des contenus IA avant publication commerciale. Réversible signifie qu'un humain peut toujours comprendre pourquoi le système a proposé quelque chose, vérifier la proposition et la refuser sans casser l'historique. L'agent ne tranche pas seul ce que le métier, le juridique ou le client doit trancher.

Ces trois gestes donnent au livre sa forme. Chaque chapitre part d'un objet concret — un champ, une règle, un seuil, un test —, explique pourquoi il existe, montre comment il s'insère dans la chaîne, puis se termine par une consigne d'exécution adressée à un agent IA. Cette dernière section n'est pas un appendice décoratif : elle impose de transformer la prose en tâches vérifiables, en fichiers attendus, en critères d'acceptation et en tests. Une idée qui ne survit pas à cette transformation est probablement une idée de présentation, pas une idée de produit.

### Fidélité au cadrage et traitement des hypothèses

Le document de cadrage est la référence obligatoire de ce livre. Je ne le contredis pas. Quand il recommande le tagging manuel pour le MVP, je ne propose pas la reconnaissance automatique comme raccourci. Quand il distingue le 3D visuel du modèle prêt à fabriquer, je ne réunis pas les deux notions sous un seul mot commode. Quand il refuse la vente de contrefaçons ou de produits utilisant des marques sans autorisation, je ne présente pas une « alternative inspirée » comme une copie permissible. Quand il rappelle que les taux de commission évoqués sont illustratifs et non des engagements, je n'écris aucun taux comme s'il était négocié.

Cette fidélité a une conséquence éditoriale : je signale ce que le cadrage laisse ouvert. Le nom d'usage de l'application est Lemoon ; la confirmation juridique de la marque reste à traiter parmi les décisions à prendre. Le pays de lancement, la combinaison iOS/Android/web, le périmètre exact du MVP et ses critères de succès, la répartition des responsabilités marketplace (vendeur, stock, paiement, livraison, retours), la fenêtre d'attribution, les taux, les règles multi-touch, le seuil de paiement, les labels pour le sponsorisé et l'IA, les formats 3D et les sources des modèles, le fournisseur de génération vidéo, les ateliers et fournisseurs pilotes, le catalogue initial, le budget, l'équipe, le calendrier, les KPI retenus et les responsabilités juridiques sont autant de points que je mentionne comme décisions humaines, pas comme conclusions.

Un chiffre, dans ces pages, est toujours étiqueté. Un palier de prix est une hypothèse à confirmer par l'atelier. Une économie de volume est une hypothèse à valider. Une proportion de contenu fashion dans le feed est une hypothèse éditoriale, pas une règle fixe. Un coût de génération, un délai de production, un taux de défaut sont des grandeurs à mesurer dans un pilote, pas des valeurs à recopier d'un projet à l'autre. Cette discipline peut donner l'impression de ralentir la lecture. Elle évite surtout de construire un plan sur des chiffres qui n'existent pas encore.

### Le public visé

Ce livre s'adresse d'abord aux personnes qui doivent transformer le cadrage en livrables. Les product owners et chefs de projet y trouveront une manière de prioriser sans confondre « désirable » et « déjà prouvé ». Les designers UX/UI y trouveront des parcours qui tiennent compte des états dégradés : référence non confirmée, stock inconnu, 3D indisponible, devis en attente, attribution contestée, option de personnalisation non autorisée. Les développeurs front et mobile, les équipes backend et API, les responsables infrastructure et DevOps y liront des contraintes de versionnage, de journal d'audit et de traçabilité qui influencent directement le modèle de données. Les spécialistes vidéo et 3D y verront pourquoi la qualité d'unasset conditionne la promesse faite à l'utilisateur. Les équipes IA/ML y trouveront une exigence de fidélité et de garde-fous plutôt qu'une liste de modèles à brancher.

Il s'adresse ensuite aux métiers que le projet ne peut pas remplacer. Le fashion product et le technical designer sont ceux qui valident mesures, gradation, patrons et gammes ; leur jugement ne se délègue pas à un générateur. Le business development est celui qui sait si un fournisseur existe réellement, dans quelle zone, avec quelles spécialités et quelles conditions. La finance et les opérations sont celles qui rapprochent commissions, remboursements, paiements, coûts de production et logistique. Le juridique, la privacy et le trust sont ceux qui arbitrent droits d'image, musique, marques, données personnelles, contenus sponsorisés, IA et conformité par pays de lancement.

Il s'adresse enfin, mais autrement, aux acteurs décrits dans le cadrage : créateurs, fournisseurs, marques, ateliers. Ce n'est pas un manuel d'utilisation pour eux. C'est une exposition claire de ce que la plateforme attendra d'eux, de ce qu'elle mesurera, et de ce qu'elle ne pourra pas garantir à leur place. Un atelier qui lit ce livre doit pouvoir dire : « voici ce qu'on me demandera, voici ce que je dois documenter, voici ce que je peux refuser. » Un créateur doit pouvoir dire : « voici comment une vente m'est attribuée, voici ce qui peut l'invalider, voici ce qui reste à négocier. »

Les étudiants, consultants et équipes qui évaluent le projet y trouveront une lecture sobre : ni plaidoyer ni dénigrement, mais une liste de conditions à réunir avant de promettre quoi que ce soit.

### Ce que ce livre n'est pas

Je préfère être direct sur les limites. Ce livre n'est pas une spécification technique : il ne fixe pas de stack, ne choisit pas de base de données, ne dimensionne pas un CDN et ne remplace pas un schéma d'API. Le cadrage lui-même laisse le choix de la stack à l'équipe technique après étude des compétences, des coûts, des volumes et des exigences vidéo et 3D. Il n'est pas non plus une maquette, un contrat, une étude de faisabilité, un avis juridique ou une étude de marché. Il ne contient aucun partenariat annoncé, aucun atelier nommé, aucun budget validé, aucune marge garantie, aucun rendement promis.

Il n'est pas non plus un traité d'automatisation. Le titre du livre dit « du fil au feed », mais le fil ne se transforme pas en feed par magie, et le feed ne se transforme pas en fil par décret. Là où le cadrage parle de fonctions avancées à prototyper, je parle de bancs d'essai et de décisions à prendre. Là où il parle de potentiel de fabrication à la demande, je parle de dossiers techniques validés et de devis acceptés. Le mot « prototype » dans le sous-titre est choisi pour cette raison : il indique un objet destiné à être évalué, pas un produit fini destiné à être vendu.

Enfin, ce livre ne tranche pas les questions que le cadrage met explicitement entre les mains des intervenants. Il les rend visibles, les formule autant que possible en critères, et s'arrête là. C'est une forme de respects des rôles : je ne décide pas à la place du métier, du juridique ou du client.

### La convention éditoriale : la section « Instruction pour l'agent IA »

Ce livre appartient à l'édition Lemoon app : des livres exécutés par un agent IA. Chaque chapitre, y compris cette introduction, se termine donc par une section intitulée exactement « ### Instruction pour l'agent IA ». Elle suit un ordre fixe : **Objectif**, **Entrées**, **Tâches**, **Fichiers à produire**, **Critères d'acceptation**, **Tests** et **Décision humaine**. Les tâches y sont numérotées et vérifiables ; les fichiers y sont désignés par leur chemin exact ; les tests y sont écrits en code exécutable lorsque c'est utile ; la décision humaine y est explicite, ou remplacée par « aucune » quand l'agent peut réellement trancher seul.

Cette convention a une fonction pédagogique. Elle oblige chaque propos à se convertir en something contrôlable. « Améliorer la lisibilité du catalogue » devient « produire un fichier de schéma avec ces champs, puis vérifier que chaque champ obligatoire est renseigné ou explicitement marqué inconnu ». « Renforcer la confiance » devient « vérifier que chaque devis conservé possède une date, un émetteur, une devise et un statut ». Ce passage du vague au vérifiable est, à mes yeux, la contribution la plus utile qu'un livre de cadrage puisse apporter à un projet produit.

Les blocs qui suivent cette convention sont syntaxiquement valides. Le YAML, le JSON, le Python et les diagrammes Mermaid sont écrits pour être lus par une machine autant que par une personne. Lorsqu'une structure est décrite librement — une liste de chapitres, une grille de décisions, un enchaînement de responsabilités — elle est placée dans un bloc `text` plutôt que dans un faux langage de programmation. Ce choix évite les fausses promesses de compilation et garde au texte sa lisibilité.

### Avertissement

Certains chapitres abordent des commissions, des budgets de campagne, des coûts de production, des paliers de prix, des taux de commission, des frais de paiement, du ROI ou des hypothèses de modèle économique. Ces éléments sont présentés comme des grandeurs à définir, à négocier et à mesurer dans le cadre du projet Lemoon. **Avertissement : ce contenu est informatif et ne constitue pas un conseil financier personnalisé.** Il ne doit être utilisé ni pour décider d'un investissement, ni pour déterminer un taux, un budget ou une répartition de revenus sans l'intervention des fonctions financières, juridiques et contractuelles compétentes.

### Annonce du plan

Le livre suit cinq parties et vingt-quatre chapitres. La progression est volontaire : on ne parle score d'appariement qu'après avoir parlé de données vérifiables ; on ne parle d'achat de matières qu'après avoir parlé de devis et d'autorisation ; on ne parle de commandes groupées qu'après avoir parlé de capacité réelle. Le plan est indicatif dans son esprit, comme la roadmap du cadrage : les phases pourront se chevaucher selon les ressources, les partenaires, les risques et les résultats des pilotes.

```text
Partie I — Repérer la chaîne avant de l'automatiser
  Chapitre 1  – Du feed au vêtement fabriqué : cartographier la chaîne de production
  Chapitre 2  – Modèle de données industriel : entités, versions et contraintes
  Chapitre 3  – Bancs d'essai mesurables : définir avant d'optimiser
  Chapitre 4  – Gouvernance des décisions : humain, agent et seuils

Partie II — Supplier Hub : rendre l'offre lisible et vérifiable
  Chapitre 5  – Profil professionnel et onboarding : vérifier sans inventer de partenaire
  Chapitre 6  – Catalogue professionnel : produit, variantes et alternatives
  Chapitre 7  – Stocks et disponibilité : mesurer plutôt que promettre
  Chapitre 8  – Prix, devis et conditions : versions, devises et validité
  Chapitre 9  – Documents du Hub : fiche technique, certificats et contrats de données

Partie III — Manufacturing Engine : prototype à évaluer
  Chapitre 10 – Du modèle 3D au dossier technique : ce que le 3D ne prouve pas
  Chapitre 11 – Mesures, tailles et gradation : fabriquer l'échelle
  Chapitre 12 – Patron assisté et pièces de coupe : proposition, pas vérité
  Chapitre 13 – Nomenclature et gamme opératoire : BOM, opérations et machines
  Chapitre 14 – Qualité et tolérances du prototype : banc de validation manufacturing

Partie IV — Supply Network : apparier, comparer et acheter sans automatisation sauvage
  Chapitre 15 – Critères d'appariement : construire un score explicable
  Chapitre 16 – Algorithme d'appariement testable : entrées, score et explications
  Chapitre 17 – Capacité et délais : du créneau au plan de production
  Chapitre 18 – Devis et comparaison : demander, lire et vérifier
  Chapitre 19 – Achats de matières et traçabilité : autorisation avant action

Partie V — Confiance, groupement, recommandation et livre d'or opérationnel
  Chapitre 20 – Commandes groupées : seuils, paliers et prudence commerciale
  Chapitre 21 – Anti-fraude du réseau et de l'affiliation : signaux, pas accusations
  Chapitre 22 – Recommandation du feed : du produit à l'atelier, sans manipulation
  Chapitre 23 – Assembler le prototype : chaîne exécutable de bout en bout
  Chapitre 24 – Livre d'or du praticien : synthèse, décisions à prendre et limites
```

La Partie I pose le terrain. Elle dessine la chaîne complète, fixe les règles de nommage et de versionnage des données, introduit l'idée de banc d'essai et sépare ce que l'agent peut faire de ce qu'un humain doit valider. C'est la partie la plus conceptuelle, mais elle évite les malentendus les plus coûteux.

La Partie II entre dans le Supplier Hub. Elle traite de la vérification du profil professionnel, du catalogue et de ses variantes, de la distinction entre original et alternative, de la mesure du stock, de la version des prix et des devis, puis des documents qui doivent accompagner l'offre sans devenir des promesses contractuelles non négociées.

La Partie III ouvre le Manufacturing Engine comme un prototype à évaluer, pas comme une usine déjà réglée. Elle explique pourquoi un modèle 3D de visualisation ne prouve ni la mesure, ni le patron, ni la gamme, puis construit progressivement le dossier technique : gradation, pièces de coupe assistées, nomenclature, opérations, tolérances et contrôle qualité.

La Partie IV s'attaque au Supply Network. Elle construit un score d'appariement explicable, le rend testable, relie la capacité annoncée à un créneau réel, apprend à lire un devis sans en avaliser aveuglément le coût total, et pose la règle la plus importante du réseau : aucune commande de matières sans autorisation, budget et traçabilité.

La Partie V referme la boucle. Elle examine les commandes groupées avec la prudence commerciale qui s'impose, sépare les signaux de fraude des accusations, replace la recommandation au service de la découverte plutôt que de la manipulation, assemble une chaîne exécutable de bout en bout, puis livre une synthèse des décisions à prendre et des limites à ne pas franchir.

### Comment lire ce livre

Les chapitres peuvent être lus dans l'ordre, et c'est la lecture que je recommande pour une première passe : elle respecte la dépendance des sujets. Ils peuvent aussi être consultés isolément. Un ingénieur qui reçoit une demande de score d'appariement peut ouvrir directement la partie correspondante, à condition d'accepter que les mots « capacité », « qualité » et « délai » y aient le sens qui leur a été donné en amont. Un métier qui doit signer un devis peut lire la partie sur les devis, mais gagnera à consulter la partie sur les versions de prix. Un décideur qui doit arbitrer leMVP peut commencer par la première partie et par la synthèse finale.

Dans tous les cas, je propose une règle de lecture simple : à chaque fois que le texte emploie un mot comme « fiable », « compatible », « disponible », « conforme » ou « rentable », demandez-vous quelle donnée le rend mesurable et qui a le droit de le confirmer. Si la réponse n'est pas dans le chapitre, c'est souvent qu'elle appartient à une décision humaine listée en fin de chapitre. Ce réflexe est plus utile qu'une bonne mémoire.

J'espère que ce livre servira moins à rassurer qu'à rendre le travail plus net. Le projet Lemoon a une vision ample et un cadrage prudent. La meilleure façon de le servir n'est pas d'ajouter des promesses, mais de rendre chaque promesse vérifiable, chaque hypothèse datée et chaque décision attribuée. Du fil au feed, il y a une chaîne. Ce livre ne la remplace pas : il apprend à la lire.

### Instruction pour l'agent IA

**Objectif** : Rédiger l'introduction du livre « Du fil au feed » à partir du document de cadrage Lemoon, en présentant le sujet, la démarche, le public visé et le plan, sans inventer de partenaire, de taux ni de décision non prise.

**Entrées** : `reference/cadrage-lemoon-v1.0.md` (document de cadrage Fashion Ecosystem, version 1.0) ; `reference/plan-du-livre.md` (plan en cinq parties et vingt-quatre chapitres).

**Tâches** :
1. Lire le cadrage et relever la vision, les principes, le MVP recommandé, les fonctions différées, les entités de données, les risques et les décisions à prendre avant développement.
2. Rédiger l'introduction en français, en environ 3 000 mots, avec un titre principal `##`, des sections `###` et un style clair, pédagogique et engageant.
3. Présenter le sujet comme une chaîne de valeur continue, et non comme une simple succession d'écrans ou de fonctionnalités.
4. Exposer la démarche en trois gestes : rendre visible, rendre mesurable, rendre réversible.
5. Identifier les lecteurs concernés : produit, design, développement, vidéo, 3D, IA, fashion technique, business, finance, juridique, ainsi que créateurs, fournisseurs et ateliers.
6. Signaler explicitement les points laissés ouverts par le cadrage sans les trancher, et classer tout chiffre ou taux comme hypothèse illustrative.
7. Insérer l'avertissement financier exact et terminer par la section normée `### Instruction pour l'agent IA`.
8. Vérifier la conformité au cadrage, l'absence de contradiction et la validité du bloc `text` d'annonce du plan.

**Fichiers à produire** : `livre/introduction.md` — texte intégral de l'introduction, comprenant le titre `## Introduction`, les sections de présentation du sujet, de la démarche, du public, des limites, de la convention éditoriale, de l'avertissement, de l'annonce du plan et du mode de lecture, le bloc `text` listant les vingt-quatre chapitres, puis la section finale `### Instruction pour l'agent IA` avec ses sept rubriques dans l'ordre prescrit.

**Critères d'acceptation** :
- Le texte est en français, original, d'environ 3 000 mots, sans anecdote personnelle vérifiable inventée ni biographie précise ajoutée.
- La vision, le MVP recommandé et les fonctions différées sont décrits conformément au cadrage, sans contradiction.
- Aucun partenaire, atelier, budget, taux de commission, délai ou résultat commercial n'est présenté comme établi.
- Les points ouverts du cadrage sont signalés comme décisions humaines et non résolus par l'agent.
- La phrase d'avertissement financier figure dans le texte : « ce contenu est informatif et ne constitue pas un conseil financier personnalisé ».
- Le plan annoncé contient cinq parties et les vingt-quatre chapitres numérotés de 1 à 24.
- La dernière section du fichier porte exactement le titre `### Instruction pour l'agent IA`, avec les rubriques dans l'ordre : Objectif, Entrées, Tâches, Fichiers à produire, Critères d'acceptation, Tests, Décision humaine.
- Les blocs de code éventuels sont syntaxiquement valides et la structure libre est placée dans un bloc `text`.

**Tests** :
```python
import re
from pathlib import Path

texte = Path("livre/introduction.md").read_text(encoding="utf-8")

assert texte.startswith("## Introduction")
assert texte.count("### ") >= 10

rubriques = [
    "**Objectif**",
    "**Entrées**",
    "**Tâches**",
    "**Fichiers à produire**",
    "**Critères d'acceptation**",
    "**Tests**",
    "**Décision humaine**",
]
positions = [texte.index(rubrique) for rubrique in rubriques]
assert positions == sorted(positions)
assert texte.rstrip().find("### Instruction pour l'agent IA") > positions[0]

numeros = {int(n) for n in re.findall(r"Chapitre (\d+)", texte)}
assert numeros == set(range(1, 25))

assert "ne constitue pas un conseil financier personnalisé" in texte
assert "MVP recommandé" in texte
assert "à prototyper" in texte

assert "```text" in texte
assert texte.count("```text") == texte.count("```") // 2

assert len(texte.split()) >= 2500
```

**Décision humaine** : Le choix du pays de lancement, de la combinaison de plateformes, du périmètre exact du MVP et de ses critères de succès, de la répartition des responsabilités marketplace, de la fenêtre d'attribution, des taux de commission, des règles multi-touch, du seuil de paiement, des règles d'étiquetage du sponsorisé et des contenus IA, des formats 3D et de leurs sources, du fournisseur de génération vidéo, des ateliers et fournisseurs pilotes, du catalogue initial, du budget, de l'équipe, du calendrier, des KPI retenus, de la confirmation juridique de la marque et des responsabilités légales, sécurité et support. L'agent ne tranche aucun de ces points.