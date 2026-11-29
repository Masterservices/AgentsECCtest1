## Introduction — Le vêtement comme système

### Une vidéo, un vêtement, une question

Tout commence par un geste très ordinaire. Un écran, une vidéo courte, un mouvement de tissu, une coupe qui accroche l'œil, et cette question immédiate : *où trouver ce vêtement ?* La question paraît simple. Elle ne l'est pas. Derrière elle se trouvent des dizaines de décisions qui n'apparaissent pas à l'écran : qui a publié la vidéo, qui a tagué le produit, à qui appartient la fiche produit, quelle variante est montrée, quel prix est affiché, quelle commission sera attribuée, si le fournisseur a réellement le stock, si le modèle 3D correspond bien à l'article réel, et si une demande de personnalisation peut un jour devenir un dossier de fabrication. Le document de cadrage de Lemoon résume cette ambition en une formule que je fais mienne : « du contenu au vêtement, du vêtement à la création, de la création à la production ».

Cette formule est une vision. Elle n'est pas encore une architecture. C'est précisément l'écart que ce livre se propose de traverser. Il ne s'agit pas de raconter une application imaginede plus, ni de dessiner des écrans supplémentaires. Il s'agit de rendre la vision **exécutable** : de transformer une idée juste — le contenu fait découvrir le vêtement, le vêtement ouvre un parcours — en modules délimités, en propriétaires de données identifiés, en contrats écrits, en événements partagés, en livrables vérifiables et en étapes que l'on peut réellement cocher.

J'ai adopté un titre qui peut surprendre : *Le vêtement comme système*. Ce n'est pas un titre de styliste. C'est un titre d'architecte. Un vêtement, dans Lemoon, n'est jamais seulement une image ni seulement un article de catalogue. C'est un objet traverse : il apparaît dans une vidéo, il reçoit un tag, il pointe vers une fiche, il acquiert des variantes, il est éventuellement visualisé en trois dimensions, il est acheté, attribué, payé, retourné, et — dans une phase ultérieure —-il devient un patron, une nomenclature, une gamme de montage, une commande envoyée à un atelier. À chaque traversée, il change de forme sans changer d'identité. C'est cette continuité, et non la beauté d'un rendu, qui fait la difficulté réelle du projet.

Le lecteur doit donc être prévenu dès la première page : ce livre n'est pas un manuel de mode, ni un manuel de couture, ni un plan marketing déguisé en récit. C'est un manuel d'architecture appliqué à un cas concret et exigeant. Le cas est Lemoon. La méthode est la modularité. Le résultat attendu n'est pas une promesse de succès, mais une suite de décisions traçables.

### Ce que ce livre n'est pas

Il faut commencer par retirer quelques malentendus, car ils coûtent cher en réunions et en refontes.

Ce livre n'est pas une critique de la mode. Il ne dira pas ce qui se porte, ni ce qui se portera. Il ne contient aucun conseil de style, aucun classement de marques, aucun pronostic de tendance. Les vêtements qui y sont évoqués servent d'exemples de données, pas de sujets d'admiration.

Ce livre n'est pas non plus un catalogue de fonctionnalités. Il ne s'agit pas d'énumérer tout ce que l'on pourrait construire — feed, stories, danse, avatars, défilés, avis, badges, challenges — et de laisser le lecteur croire que l'addition produit un système. Le document de cadrage liste généreusement ces possibilités, mais il avertit lui-même que le périmètre complet constitue une vision de long terme et ne doit pas être livré dans un seul premier lancement. Un inventaire n'est pas une architecture. Une architecture commence quand on décide qui possède quoi, qui dépend de qui, et ce qui peut changer sans tout casser.

Ce livre n'est pas un dossier d'investissement. Le cadrage évoque des taux, des budgets, des paliers de prix, des économies de volume, des coûts de génération et des modèles de revenus. Il les qualifie explicitement d'hypothèses, pas d'engagements. Je reprends cette prudence à mon compte, et je la renforce : les valeurs évoquées ici sont des repères à valider, non des garanties de marge. Les commissions se négocient, les coûts se mesurent, les hypothèses se testent. Rien de plus.

Enfin, ce livre n'est pas la Bible du projet. Le document de cadrage le dit clairement : il ne remplace pas les spécifications techniques, les maquettes, les contrats ou les études de faisabilité. Je ajoute une précision d'auteur : mon texte ne remplace pas davantage le jugement des équipes. Il propose une grille de travail. Il signale les points que le cadrage laisse ouverts — le pays de lancement, les plateformes, la stack technique exacte, la fenêtre d'attribution, les seuils de paiement, les fournisseurs pilotes, les formats 3D retenus — et il s'interdit d'y répondre à leur place. Là où le cadrage ne tranche pas, je ne tranche pas non plus : je montre comment rendre la décision explicite, datée et réversible.

### Le sujet : rendre la vision exécutable

Le sous-titre de ce livre annonce la méthode : *Lemoon, mode d'emploi d'une architecture modulaire : de la vidéo au dossier de fabrication, en 24 étapes exécutables*. Trois mots portent tout le poids : **modulaire**, **exécutable**, **vingt-quatre**.

**Modulaire**, d'abord. Le cadrage propose treize blocs fonctionnels — Identity & Access, Social, Content, Product Catalog, Fashion Scan, 3D Viewer, Commerce, Affiliate, Campaigns, AI Studio, Supplier, Manufacturing, Admin & Trust. Ce ne sont pas des dossiers dans un dépôt : ce sont des responsabilités. Une architecture modulaire, dans notre acception, repose sur trois règles simples à énoncer et difficiles à tenir : chaque module possède ses données ; les échanges passent par des contrats explicites ; le graphe des dépendances reste acyclique. Dès qu'un service lit directement la table d'un autre, dès qu'une commission est réécrite rétroactivement, dès qu'un atelier dépend d'une vue du feed, la modularité devient un mot décoratif. Le cadrage insiste sur l'historisation et la versionnage des données financières et de production : un prix, une commission, un fichier technique ne se modifient pas en silence. Je transforme cette exigence en contrainte d'architecture.

**Exécutable**, ensuite. Une étape est exécutable lorsqu'elle produit un objet que l'on peut relire, tester et contester : un fichier Markdown, un schéma, un événement documenté, un script qui échoue ou passe, une tâche numérotée avec un critère d'acceptation. « Ajouter la 3D » n'est pas exécutable. « Définir quels formats 3D sont acceptés, comment le fallback image est déclenché, et qui valide qu'un modèle visuel n'est pas présenté comme prêt à fabriquer » l'est davantage. Le livre s'efforce de rester à ce niveau de précision, sans jamais prétendre remplacer les spécifications détaillées que chaque intervenant devra produire.

**Vingt-quatre**, enfin. Les vingt-quatre chapitres ne sont pas vingt-quatre idées : ce sont vingt-quatre pas. Ils suivent un ordre qui n'est pas arbitraire. On ne dessine pas un événement avant de savoir qui possède la donnée. On ne parle pas d'attribution avant d'avoir fixé la frontière entre Commerce et Affiliate. On n'automatise pas un routage d'atelier avant d'avoir un dossier technique validé par un professionnel. L'ordre du livre est donc un ordre de dépendances, pas un ordre de confort.

Le fil conducteur reste le même que celui du cadrage : valider d'abord le parcours vidéo → vêtement → fiche produit → achat, et la capacité à rémunérer correctement les créateurs. Tout le reste — 3D, IA, personnalisation, manufacturing — vient ensuite, par étapes, avec des pilotes et des critères de qualité. Ce livre ne contredit pas cette priorité. Il lui donne une forme de travail.

### La démarche : lire, découper, relier, produire, faire vivre

J'ai organisé la réflexion en cinq mouvements, que le lecteur retrouvera dans le plan détaillé plus loin.

Le premier mouvement est **lire**. Avant de dessiner quoi que ce soit, il faut accepter la discipline du cadrage : distinguer la vision des hypothèses, le périmètre cible du premier lancement, les rôles des personnes, les modules des services. Beaucoup d'erreurs d'architecture ne viennent pas d'un mauvais langage de programmation, mais d'une lecture trop rapide du document de départ. On a cru que « reconnaissance automatique » faisait partie du MVP. On a cru qu'un modèle 3D suffisait à lancer une production. Le chapitre 1 pose le contrat de lecture ; les suivants choisissent l'unité d'architecture, recensent les neuf services du premier périmètre et isolent les quatre modules réservés dont aucune dépendance entrante ne doit encore provenir du cœur du système.

Le deuxième mouvement est **découper**. Découper, ce n'est pas séparer pour séparer : c'est attribuer une propriété. Qui possède l'identité ? Qui possède le média avant que le social ne l'agrège ? Qui est propriétaire de la vérité produit quand le catalogue et l'espace fournisseur semblent tous deux la détenir ? Le cadrage donne les acteurs ; les chapitres 6 à 11 leur donnent des frontières. Le tagging manuel y est traité comme un socle fiable, précisément parce que la reconnaissance visuelle peut être imprécise et doit prévoir correction, avertissement et validation humaine.

Le troisième mouvement est **relier**. Une fois les propriétés posées, il faut organiser les passages : le graphe de dépendances, les événements de domaine, les contrats synchrones et asynchrones. L'affiliation illustre parfaitement l'enjeu : une commission n'est pas un chiffre, c'est une chaîne — identifiant créateur, vidéo, produit, campagne, clic, conversion, fenêtre d'attribution, retours, réversibilité. Admin & Trust, lui, observe sans posséder : c'est un service transverse qui ne doit jamais devenir un cycle. Ce mouvement produit le diagramme de composants, la règle d'acyclicité et le catalogue des événements partagés.

Le quatrième mouvement est **produire**. Une architecture qui reste dans la tête des participants ne survit pas à la première iteration. Les chapitres 18 à 21 décrivent les objets concrets : `architecture/modules.md` comme pièce maîtresse, `architecture/events.yaml` comme contrat vivant, un script de validation du graphe, et la numérotation des tâches qui permet de transformer chaque contrat en travail planifiable. Ce sont ces fichiers, plus que les schémas, qui font la durabilité du système.

Le cinquième mouvement est **faire vivre**. Un graphe propre le premier jour peut se dégrader en quelques semaines si personne ne teste, ne rejoue, ne vérifie l'idempotence et ne rappelle les arbitrages humains. Les chapitres 22 à 24 referment la boucle : tests et rejeu, risques et fonctions différées, puis « chapitre zéro » — exécuter le livre, vérifier le livre. Ce dernier chapitre est un renversement volontaire : le livre se donne à vérifier par la même discipline qu'il recommande au projet.

À travers ces cinq mouvements, une même attitude revient : je préfère une frontière explicite à une intégration commode, un événement documenté à un appel direct, une hypothèse datée à une certitude implicite. Ce n'est pas du perfectionnisme. C'est la seule manière de pouvoir dire, six mois plus tard, pourquoi telle décision a été prise et ce qui l'a rendue réversible.

### À qui s'adresse ce livre

Aux **product owners et chefs de projet**, d'abord. Le cadrage leur demande des PRD, une priorisation, des user stories, des critères d'acceptation, une roadmap et des décisions. Ce livre leur offre la charpente sur laquelle poser ces livrables, et une manière de distinguer ce qui relève du MVP de ce qui relève d'un pilote ultérieur. Ils y trouveront une réponse claire à la question : « par quoi commençons-nous, et qu'excluons-nous explicitement ? »

Aux **UX/UI designers**, ensuite. Le feed n'est pas un écran comme les autres : c'est un assembleur de projections. Une fiche produit n'est pas une page : c'est le point où le tag, le catalogue, le stock et l'attribution se rencontrent. Comprendre la propriété des données permet de dessiner des états honnêtes — produit indisponible, référence non confirmée, alternative similaire et non identique, contenu sponsorisé signalé, modèle 3D disponible ou fallback image. Le design system gagne à connaître ces distinctions avant la maquette, pas après.

Aux **développeurs front, mobile, backend et DevOps**. Le livre ne choisit pas la stack à leur place — le cadrage laisse ce choix à l'équipe technique après étude des compétences, des coûts, des volumes et des exigences vidéo et 3D. Il leur propose en revanche une cartographie des services, un modèle de données partagé et une règle d'acyclicité qu'ils pournt traduire en API, en files d'événements et en tests de contrat. Le passage du transcodage au CDN, du stockage média au monitoring, y est traité comme une responsabilité de service, pas comme un détail d'infrastructure.

Aux **spécialistes vidéo, 3D et IA/ML**. Le cadrage est sans ambiguïté sur les points sensibles : la fidélité du vêtement dans une vidéo générée est une exigence critique ; les dérives de logos, textures, couleurs et coupes doivent être contrôlées ; une validation humaine ou automatisée est nécessaire avant publication commerciale ; les droits de musique, voix, personnages, images et marques doivent être vérifiés. Un modèle destiné à la visualisation n'est pas un modèle prêt à fabriquer. Ce livre ne leur apprend pas leur métier, il leur donne la place exacte de leur métier dans le système.

Aux **fashion product managers, designers techniques, patronage et contrôle qualité**. Le chapitre sur le manufacturing ne promet pas un patronage automatique. Il décrit un dossier technique — fiche, pièces de coupe, nomenclature, gamme opératoire, mesures, tolérances, contrôle qualité — et rappelle que la génération assistée doit être validée par des professionnels. Le 3D visuel n'est pas, à lui seul, un fichier industriel : cette phrase du cadrage mérite d'être affichée dans chaque réunion de conception.

Aux **équipes business, finance et opérations**. Elles y trouveront la chaîne complète : catalogue, commandes, remboursements, rapprochement, campagnes, coûts IA, logistique, obligations fiscales. Elles y trouveront aussi des limites explicites : pas de prix garanti avant confirmation des coûts et quantités, pas d'achat de matières sans autorisation, pas de commission modifiable sans traçabilité.

Aux **juridiques, privacy et trust**. La revue juridique et de sécurité adaptée aux pays de lancement couvre le e-commerce, les paiements, les données personnelles, les contenus sponsorisés, les contenus générés par IA, la propriété intellectuelle, la consommation et la fabrication. Ce livre ne la remplace pas ; il indique où les points de contrôle doivent être intégrés au lieu d'être ajoutés après coup.

Enfin, aux **étudiants, consultants et lecteurs curieux** qui veulent comprendre comment on passe d'une belle idée à une architecture discutable. Le cas Lemoon est suffisamment riche pour servir d'exemple d'école : il contient du social, du commerce, de la donnée financière, de la production et de l'IA, donc tous les pièges classiques du couplage. Il n'est pas nécessaire de travailler sur la mode pour lire ce livre. Il suffit d'accepter que les systèmes se jugent à leurs frontières.

### Les règles du jeu

Avant d'entrer dans les chapitres, je fixe les règles que je me suis imposées et que je demande au lecteur de garder en tête.

Première règle : **aucune contradiction avec le document de cadrage**. Quand le cadrage dit que la reconnaissance automatique est avancée et que le tagging manuel est recommandé pour le MVP, je n'écris rien qui laisse croire le contraire. Quand il dit que les paliers de prix ne sont affichés que s'ils sont confirmés par le fournisseur, je ne transforme pas une hypothèse en promesse. Quand il laisse une décision ouverte, je la signale comme ouverte. La fidélité à la source n'est pas un exercice de style : c'est ce qui permet aux intervenants de se retrouver autour du même texte.

Deuxième règle : **séparer les faits, les hypothèses et les décisions**. Un taux de commission est une hypothèse de négociation. Une fenêtre d'attribution est une décision à prendre. Une commande enregistrée est un fait. Mélanger les trois registres produit des documents rassurants et des projets fragiles. Chaque fois que ce sera utile, je préciserai le registre auquel j'appartiens.

Troisième règle : **citer court, attribuer, ne rien reproduire**. Le texte est original. Les quelques formules empruntées au document de cadrage sont courtes et attribuées à leur source. Je ne cite pas de textes.protégés par le droit d'auteur et je ne présente pas des idées empruntées comme miennes. C'est une exigence de méthode autant que de probité.

Quatrième règle : **traçabilité et versionnage**. Une commission, un prix, une fiche technique ne se réécrivent pas silencieusement. Un événement publié reste publié. Une correction passe par un nouvel événement ou une version, jamais par une effacement. Cette règle, énoncée dans le cadrage pour les données financières et de production, est étendue ici aux contrats d'architecture eux-mêmes.

Cinquième règle : **acyclicité**. Le graphe des dépendances doit rester sans cycle. Admin & Trust observe ; il ne possède pas. Social assemble ; il ne possède pas le média. Commerce déclenche une attribution ; il ne calcule pas la commission à la place d'Affiliate. Manufacturing consomme un dossier validé ; il ne réécrit pas le catalogue. Ces phrases paraissent simples. Elles sont le cœur du livre.

Sixième règle : **validation humaine là où l'enjeu est réel**. Patronage assisté, gamme assistée, génération vidéo fidèle, affectation d'atelier, achat de matières : l'automatisation est un objectif différé, encadré par des seuils, des budgets, des validations et une journalisation. Le cadrage le répète ; je n'ajoute rien, je souligne.

Septième règle, et non des moindres : **pas de promesse irréaliste**. Le succès d'une plateforme dépend d'un MVP maîtrisé, d'une expérience fluide, de produits fiables, d'un catalogue de qualité et de partenariats réels. Ce sont des conditions, pas des garanties. Je préfère un plan qui dit « à valider » à un plan qui dit « garanti ».

### Partie I — Lire le cadrage avant de dessiner (chapitres 1 à 5)

La première partie pose le socle. Le **chapitre 1 — Le contrat de lecture du cadrage Lemoon** établit la hiérarchie des textes : vision, périmètre, hypothèses, décisions à prendre. Il rappelle que le cadrage n'est ni un cahier des charges technique ni un engagement commercial, et il fixe ce que le lecteur est autorisé à déduire — et ce qu'il ne l'est pas.

Le **chapitre 2 — Module, service, frontière : choisir l'unité d'architecture** s'attaque à une confusion fréquente : un module n'est pas un dossier, un service n'est pas une fonction, et une frontière n'est pas une simple ligne sur un schéma. Nous y retenons l'unité qui permet de répondre à trois questions : qui possède la donnée, qui publie l'événement, qui supporte la régression.

Le **chapitre 3 — Les neuf services du premier périmètre** délimite le cœur : Identity & Access, Content, Social, Product Catalog, Fashion Scan, Commerce, Affiliate, Supplier minimal et Admin & Trust. C'est le terrain du MVP décrit dans le cadrage : profils et rôles de base, feed vidéo, tags manuels, fiches produit, achat limité, affiliation, espace fournisseur minimal, administration.

Le **chapitre 4 — Les quatre modules réservés : frontières sans dépendance entrante** isole 3D Viewer, AI Studio, Campaigns et Manufacturing. Ils existent dans la vision, mais le cœur du système ne doit pas dépendre d'eux pour fonctionner. Le chapitre explique comment garder une place pour ces modules sans créer de cycle, et comment introduire un pilote sans faire du pilote une dépendance.

Le **chapitre 5 — Le langage ubiquitaire : entités, événements, ambiguïtés** uniformise le vocabulaire. Garment, Product, ProductVariant, 3DAsset, Attribution, Commission, TechnicalFile : ces mots sont listés dans le cadrage, mais leur voisinage reste à préciser. Nous y clarifions notamment la différence entre un vêtement sélectionné dans une vidéo, un produit vendu et un modèle numérique destiné à la fabrication.

### Partie II — Découper : propriété des données et contrats (chapitres 6 à 11)

La deuxième partie est la plus opérationnelle : elle attribue chaque donnée à un propriétaire.

Le **chapitre 6 — Identity & Access : le propriétaire de l'identité** traite des comptes, rôles et permissions. Utilisateur, créateur, fournisseur, atelier, administrateur : le cadrage définit ces personas, mais c'est l'identité qui porte les droits associés. Le chapitre montre pourquoi les statuts et badges doivent correspondre à des critères vérifiables et ne pas être confondus avec une garantie de qualité.

Le **chapitre 7 — Content : le média avant le social** sépare l'upload, le transcodage, le stockage, la modération et les métadonnées de la diffusion. Le feed consomme ; Content possède. Cette distinction est décisive dès qu'il faut gérer les coûts de streaming, les formats, la qualité et les droits.

Le **chapitre 8 — Social : le feed comme assembleur de projections** explique que le feed n'est pas la source de vérité des produits ni des vidéos. Il assemble des projections à partir de Content, Identity, Product Catalog et Fashion Scan. C'est aussi ici que sont traités l'équilibre éditorial — une hypothèse de moitié de contenu fashion et de moitié de contenu général, non une règle fixe —, la publicité identifiable et les contrôles de l'utilisateur.

Le **chapitre 9 — Product Catalog et Supplier : deux propriétaires, une seule vérité** aborde la tension la plus classique du marketplace. Le catalogue possède la fiche produit ; l'espace fournisseur possède la mise à jour, le stock, les campagnes et les conditions. Nous définissons comment deux propriétaires peuvent coexister sans deux vérités concurrentes, et comment les données de qualité, délais et capacité deviennent mesurables plutôt que déclaratives.

Le **chapitre 10 — Fashion Scan : le tagging manuel comme socle fiable** part du principe énoncé par le cadrage : pour le MVP, le tagging manuel est recommandé afin de fiabiliser le parcours. Le chapitre organise la correction, le tag manuel et l'avertissement lorsque la référence n'est pas confirmée, et il distingue clairement produit identique et produit similaire.

Le **chapitre 11 — Commerce : du tag au panier, puis à la commande** referme la chaîne d'achat. Sélection de la variante, panier, checkout, paiement, confirmation, suivi, annulation, retour, remboursement, litige : chaque état est un contrat. Le chapitre rappelle que l'original, l'alternative et la création personnalisée doivent être distingués, et que la plateforme n'organise pas la vente de contrefaçons.

### Partie III — Relier : graphe, événements et contrats (chapitres 12 à 17)

La troisième partie transforme les propriétés en relations.

Le **chapitre 12 — Affiliate : attribution, ledger et réversibilité** est le chapitre le plus fin du livre. Il suit la vie d'une commission depuis le clic jusqu'au payout, en passant par la fenêtre d'attribution, les règles de priorité, les retours, les commandes frauduleuses et les commissions reversées. Le Wallet du créateur n'est pas un tableau de chiffres : c'est une vue sur un ledger.

Le **chapitre 13 — Admin & Trust : l'observateur transverse sans cycle** montre comment modérer, journaliser, lutter contre la fraude et gérer les litiges sans devenir un propriétaire de données ni un point de passage obligatoire. C'est un service qui voit tout et ne possède rien — la condition pour rester acyclique.

Le **chapitre 14 — Le diagramme de composants Mermaid** donne la représentation visuelle de l'architecture. Le chapitre ne cherche pas l'esthétique du schéma : il cherche la lisibilité des frontières et des flux. Chaque flèche doit pouvoir être justifiée par un contrat.

Le **chapitre 15 — Graphe de dépendances et règle d'acyclicité** formalise l'interdiction des cycles. Il donne une méthode de vérification, pas seulement un principe. C'est ici que l'on comprend pourquoi Campaigns ne doit pas posséder le catalogue et pourquoi Manufacturing ne doit pas écrire dans le feed.

Le **chapitre 16 — Le catalogue des événements domaine partagés** recense les faits que les services s'échangent : vidéo publiée, produit tagué, fiche ouverte, commande confirmée, clic enregistré, attribution calculée, commission validée, devis accepté, dossier technique versionné. Chaque événement reçoit un producteur, des consommateurs et une règle de nommage.

Le **chapitre 17 — Contrats synchrones et asynchrones** arbitre entre appel direct et publication d'événement. Le synchrone sert à la lecture immédiate ; l'asynchrone sert aux changements d'état qui doivent survivre à une panne, être rejoués et rester auditables. Le chapitre donne des critères de choix, dont le principal est la traçabilité.

### Partie IV — Produire les livrables (chapitres 18 à 21)

La quatrième partie convertit la réflexion en fichiers.

Le **chapitre 18 — architecture/modules.md, pièce maîtresse** décrit le document de référence des modules : responsabilité, données possédées, dépendances autorisées, contrats exposés, événements publiés et consommés. C'est le livrable que l'on relit avant chaque nouvelle fonctionnalité.

Le **chapitre 19 — architecture/events.yaml, le contrat vivant des événements** présente le registre machine-lisible des événements. « Vivant » signifie qu'il évolue avec le système et qu'il est vérifié, pas qu'il est approximatif. Le chapitre montre comment garder un registre lisible par les humains et exploitable par les outils.

Le **chapitre 20 — Le script de validation du graphe de dépendances** rend la règle d'acyclicité exécutable. Un script échoue ; il ne commente pas. C'est souvent le moyen le plus efficace d'empêcher la dérive architecturale entre deux revues.

Le **chapitre 21 — Les tâches numérotées de 1 à N pour formaliser chaque contrat** transforme chaque frontière en travail planifiable. Numéroter, ce n'est pas administrative : c'est permettre à une équipe de dire « nous avons terminé la tâche 14, la tâche 15 dépend de la 12 » sans rouvrir une discussion entière.

### Partie V — Faire vivre l'architecture (chapitres 22 à 24)

La dernière partie empêche le livre de devenir un artefact de plus.

Le **chapitre 22 — Tests, rejeu et idempotence en pratique** traite de ce qui se passe quand un événement est reçu deux fois, quand un paiement est rejoué, quand un webhook arrive dans le désordre. L'idempotence n'est pas un raffinement : c'est la condition pour qu'un ledger reste crédible.

Le **chapitre 23 — Arbitrages humains, risques et fonctions différées** reprend la liste des risques du cadrage — coût vidéo, fidélité IA, qualité 3D, propriété intellectuelle, fraude, capacité des ateliers, adoption, conformité — et rappelle que chaque risque doit avoir un responsable, une mesure de mitigation, un indicateur et un statut. Il réaffirme le report des fonctions avancées : reconnaissance automatique, 3D universelle, génération fidèle, patronage automatique, achats automatisés, commandes groupées à grande échelle.

Le **chapitre 24 — Chapitre zéro : exécuter le livre, vérifier le livre** ferme la boucle. Il propose de traiter ce livre comme on traite le système : vérifier ses sources, tester ses contradictions, mesurer son utilité réelle. C'est le dernier pas et le premier : on ne comprend une architecture qu'en la mettant à l'épreuve.

### Comment utiliser ce livre

Je suggère une lecture en deux temps. Une première lecture continue, pour saisir le mouvement d'ensemble et ne pas perdre le fil entre la vidéo et le dossier de fabrication. Une seconde lecture par besoin : le product owner reviendra aux chapitres 3, 21 et 23 ; le développeur aux chapitres 14, 15, 17 et 20 ; le designer technique aux chapitres 5, 9 et 23 ; le juriste aux chapitres 6, 11, 12 et 13. Les vingt-quatre chapitres sont assez courts pour être relus séparément et assez liés pour ne pas être compris à contresens.

Gardez une règle en mémoire tout au long de la lecture : **une architecture ne se juge pas à son élégance, mais à la qualité des décisions qu'elle rend possibles**. Une frontière bien placée permet de dire non sans casser le système, oui sans improvise, et « nous ne savons pas encore » sans mentir. C'est cette honnêteté opérationnelle que je souhaite transmettre.

Le vêtement comme système, c'est finalement cela : accepter qu'un objet léger — une veste vue dans une vidéo — porte des responsabilités lourdes. Le contenu le fait découvrir. Le catalogue le nomme. Le commerce le vend. L'affiliation le rémunère. La 3D le montre sans le confondre avec un patron. Le manufacturing le transforme, avec des mains expertes, en un dossier que quelqu'un devra fabriquer. Entre ces moments, il n'y a pas de magie : il y a des contrats, des événements, des versions et des personnes qui décident.

Ce livre est la carte de ce passage. Il ne garantit ni le succès, ni la rentabilité, ni l'absence d'obstacles. Il garantit seulement une chose : si vous le lisez jusqu'au chapitre 24, vous ne pourrez plus regarder une vidéo de mode tout à fait comme avant. Vous verrez un système. Et c'est précisément le point de départ d'une architecture modulaire.