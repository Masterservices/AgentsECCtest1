## Conclusion — Du flux au schéma, sans figer le produit

J’ai voulu ce livre comme un pont entre deux mondes que l’on sépare trop souvent : le flux vivant des vidéos, des looks et des envies, et le schéma plus discret des tables, des contrats, des rôles et des transactions. Le document de cadrage le formule ainsi : « du contenu au vêtement, du vêtement à la création, de la création à la production ». Toute la difficulté du projet Lemoon tient à cette continuité. Il ne s’agit pas d’ajouter une boutique à un réseau social, ni d’ajouter un réseau social à un catalogue. Il s’agit de faire en sorte qu’un vêtement aperçu dans une vidéo devienne un objet identifié, explorable, comparable, achetable, puis — seulement lorsque les données, les droits et les partenaires le permettront — une création fabriquée.

Ce livre n’a pas cherché à figer le produit. Il a cherché à poser des fondations que l’on puisse vérifier, discuter, migrer et faire évoluer. C’est pourquoi j’ai traité le cadrage comme une contrainte de socle, pas comme une prophétie. J’ai retenu ce qu’il recommande — le MVP d’abord, le tagging manuel, le checkout limité, l’affiliation de base, la modération et les analytics — et j’ai laissé explicitement de côté ce qu’il diffère : reconnaissance automatique, 3D universelle, génération IA fidèle, patronage industriel, achats de matières automatisés et commandes groupées à grande échelle.

### Ce que la première partie a établi

La première partie a posé un principe simple : choisir un socle, ce n’est pas choisir une croyance. Une stack backend ou mobile n’est pas une identité ; c’est un ensemble de compromis pondérés. J’ai proposé une grille de décision plutôt qu’un verdict technique, parce que le cadrage lui-même laisse le choix exact à l’équipe après étude des compétences, des coûts, des volumes, des exigences vidéo, 3D et des intégrations.

Le premier apport est donc méthodologique : écrire les critères avant d’écrire le nom du framework. Coût d’exploitation, courbe d’apprentissage, capacité à servir des médias, robustesse des transactions, qualité du typage, écosystème de migration, observabilité et vitesse de livraison doivent être comparés sur des faits. Le deuxième apport est plus concret : le SQL d’abord. Avant d’orchestrer des services, il faut savoir où sont les faits, comment ils se nomment, comment ils se versionnent et comment on revient en arrière. Un dialecte de migration choisi tôt n’enferme pas l’avenir ; il évite surtout l’improvisation destructive.

La recommandation de socle reste une décision humaine. L’agent peut préparer la grille, simuler les scénarios et documenter les conséquences. Il ne tranche pas seul le budget, l’équipe, les plateformes ni l’hébergement. C’est une posture cohérente avec le cadrage : le projet avance par décisions tracées, pas par catalyse implicite.

### Ce que la deuxième partie a mis en ordre

La deuxième partie a transformé la vision en agrégats. J’ai commencé par les frontières, parce qu’une mauvaise frontière entre `User`, `Profile`, `Creator` et `Role` se paie pendant des années en permissions ambiguës. Puis j’ai placé la vidéo au centre du parcours sans en faire une table fourre-tout : `Video`, `MediaAsset`, `ContentTag` et le tag produit manuel gardent des responsabilités distinctes. Le cadrage recommande le tagging manuel pour le MVP ; le modèle de données doit donc le rendre simple, auditable et corrigeable, sans prétendre reconnaître automatiquement chaque vêtement.

Le catalogue suit la même logique. `Supplier`, `Brand`, `Product`, `ProductVariant` et `Stock` permettent de distinguer l’original, l’alternative et la création personnalisée sans glisser vers la contrefaçon. Cette distinction n’est pas seulement juridique : elle structure la fiche produit, le prix, la disponibilité et la confiance. Enfin, `Cart`, `Order`, `OrderLine`, `Payment`, `Refund` et `Commission` ferment la boucle commerciale. Une commission n’est pas un chiffre que l’on recalcule discrètement ; c’est un fait historisé, rattaché à une attribution, à une commande et à une règle valide à ce moment-là.

C’est ici que le mot « schéma » prend tout son sens. Un schéma relationnel bien pensé ne raconte pas l’interface. Il raconte les engagements que le système peut tenir. Il permet de répondre : qui a tagged quoi, quel prix était affiché, quelle variante a été commandée, quelle commission a été calculée, et pourquoi.

### Ce que la troisième partie a rendu exécutable

La troisième partie a traité l’API comme un contrat, pas comme un détail d’implémentation. Le MVP expose des ressources reconnaissables — utilisateurs, vidéos, produits, paniers, commandes, liens affiliés, commissions — mais la valeur ne vient pas seulement des chemins REST. Elle vient des conventions : pagination explicite, filtres prévisibles, erreurs stables, identifiants opaques, statuts HTTP cohérents et corps d’erreur lisible par une application comme par un agent.

Un OpenAPI minimal mais complet ne doit pas devenir un document décoratif. Il doit décrire ce que le client peut réellement appeler, les champs qu’il peut attendre et les cas d’échec qu’il doit gérer. Le versionnage, lui, protège la relation entre le serveur et les applications déjà installées. Ajouter un champ sans casser un client est une évolution ; renommer une clé utilisée par une version publiée est une rupture. Distinguer les deux, c’est respecter les utilisateurs qui ne mettent pas à jour leur application le même jour.

J’ai insisté sur les contrats exécutables avant le code, car c’est l’un des moyens les plus simples de réduire l’écart entre la intention produit et la réalité technique. Un schéma validé par un test, un exemple de requête et un exemple de réponse en désaccord sont détectés plus tôt qu’un bug découvert en production.

### Ce que la quatrième partie a sécurisé

La quatrième partie a rappelé que l’identité n’est pas un écran de connexion. C’est une chaîne de responsabilités. Les sessions ne doivent pas promouvoir des secrets ; les rôles doivent être explicites ; les permissions doivent être refusées par défaut. La matrice des rôles du MVP ne doit pas devenir un fourre-tout où un créateur peut modérer, où un fournisseur peut modifier une commande parvenue à un autre vendeur, où un administrateur agit sans trace.

Le journal d’audit et les signaux anti-fraude appartiennent au socle, même dans une première version limitée. Le cadrage est clair sur les risques : vues artificielles, clics suspects, retours abusifs, attribution contestée. On ne les règle pas avec une seule règle magique. On les rend observables : événements datés, contexte de clic, fenêtre d’attribution, changement de statut, action sensible horodatée. L’agent peut préparer ces signaux ; il ne décide pas seul qu’un créateur est fautif ni qu’une commande doit être reversée.

La confidentialité et le périmètre légal ont été traités avec la même prudence. Ce contenu est informatif et ne constitue pas un conseil financier personnalisé. Les taux de commission, les seuils de paiement, les obligations fiscales, les règles de consommation et les responsabilités de marketplace dépendent des pays, des contrats et des autorisations. Le livre donne une structure de raisonnement, pas une assurance juridique ou économique.

### Ce que la cinquième partie a rendu livrable

La cinquième partie a conclu le socle par la question la plus concrète : comment faire pour que le travail soit reproductible ? Une structure de dépôt lisible, des conteneurs qui démarrent localement, une CI minimale et des quality gates transforment une architecture en habitude. Sans cela, chaque développement réinvente son environnement, chaque test devient une discussion et chaque livraison redevient un geste artisanal.

Les livrables attendus dans le cadrage — PRD, user flows, design system, architecture, API, modèle de données, pipeline média, politique de sécurité, modèle financier, plan de pilote — ne sont pas des papiers administratifs. Ce sont les interfaces entre intervenants. Le pont vers le livre 3 ne consiste pas à ajouter des fonctionnalités par-dessus le MVP. Il consiste à transformer ces livrables en scénarios d’exécution : besoins clients, tâches, vérifications, artefacts et décisions humaines.

L’« Instruction pour l’agent IA » n’est donc pas un appendice décoratif. C’est la forme que prend la discipline quand un agent exécute une partie du travail. Elle oblige à dire ce que l’agent doit faire, avec quelles entrées, quels fichiers, quels tests et ce qu’il ne peut pas trancher.

### Ce que le cadrage laisse ouvert

Je n’ai pas refermé les décisions que le document de cadrage laisse ouvertes, et je n’ai pas fait semblant de les résoudre par élégance technique. Restent à arbitrer : le pays de lancement, l’audience exacte, la combinaison iOS, Android et web, le périmètre exact du MVP et ses critères de succès, le modèle marketplace, la fenêtre d’attribution, les taux, les règles multi-touch, le seuil de paiement, les labels sponsorisés et IA, les formats 3D, le fournisseur de génération vidéo, les fournisseurs pilotes, le catalogue initial, le budget, l’équipe, le calendrier et la répartition des responsabilités juridiques, de sécurité, de support et de litige.

Ces ouvertures ne sont pas des faiblesses. Elles sont la matérialisation des risques réels du projet. Un livre technique honnête ne transforme pas une incertitude commerciale en table SQL, ni une question juridique en endpoint. Il prépare le terrain sur lequel ces décisions pourront être prises avec des éléments comparables.

### Perspectives sans promesse

Les perspectives du projet restent celles de la roadmap indicative. Après le MVP social-commerce, la phase d’interaction fashion peut ajouter un viewer 3D sur une sélection de catalogues, des looks, des alternatives et des collections. Elle ne doit pas transformer chaque modèle visuel en fichier industriel. La phase AI Content Studio peut aider les fournisseurs à produire des clips et des variantes créatives, mais la fidélité des logos, textures, couleurs et coupes doit être validée avant publication. Les campagnes fournisseurs peuvent mesurer vues, clics, panier et ventes, à condition que la publicité reste identifiable et que la fraude soit surveillée. La personnalisation peut apparaître dans un périmètre limité, avec devis et règles de fabrication confirmées. Le réseau de manufacturing, enfin, ne deviendra crédible qu’avec des dossiers techniques, des patrons validés par des professionnels, des matières disponibles, des ateliers évalués et des contrôles qualité mesurables.

À chaque étape, la même discipline s’applique : pilote d’abord, critères de qualité ensuite, généralisation seulement après. Les KPI doivent servir à améliorer l’expérience, la qualité et la viabilité économique, pas uniquement à maximiser l’attention ou la publicité. Un vêtement retrouvé grâce à une vidéo, une commande correctement attribuée, un créateur payé selon une règle claire et un fournisseur capable de livrer ce qu’il annonce sont des signaux plus solides qu’une courbe de temps passé.

### Une dernière exigence de méthode

Ce livre défend une idée\bmodeste : la clarté est une forme de sécurité. Quand un agrégat a un nom clair, une API a un contrat clair, une permission a une matrice claire et une décision humaine est identifiée comme telle, l’équipe gagne du temps sans gagner d’illusion. L’agent gagne aussi en fiabilité, car il exécute contre des artefacts vérifiables plutôt que contre des intentions floues.

J’ai donc préféré les décisions documentées aux décisions tacites, les migrations traçables aux corrections invisibles, les erreurs explicites aux silent failures et les tests écrits aux promesses verbales. Lemoon est un projet de continuité : du flux au vêtement, du vêtement au schéma, du schéma au contrat, du contrat à l’exécution. Cette continuité ne se décrète pas. Elle se construit, table après table, endpoint après endpoint, commit après commit.

### Mot final au lecteur

Si tu retiens une seule chose de ce livre, retiens celle-ci : ne fais pas du socle une fin. Fais-en une promesse tenue. Une promesse modeste, vérifiable et réversible. Le MVP mérite d’être petit, mais il ne mérite pas d’être approximatif. Les fonctions avancées méritent d’être désirables, mais elles ne méritent pas d’être annoncées avant d’être prouvées.

À toi qui lis ces lignes avec un dépôt, un cadrage ou une maquette ouvert à côté, je ne souhaite pas une stack parfaite. Je souhaite une stack honnête : capable de dire ce qu’elle sait faire, ce qu’elle ne sait pas encore faire et à qui revient la décision. Que ton prochain schémaporte une frontière claire, que ton prochain contrat supporte un test, que ton prochain journal d’audit raconte la vérité et que ton prochain pas dans le projet serve réellement la personne qui découvre un vêtement, le créateur qui le présente et le fournisseur qui le rend disponible.