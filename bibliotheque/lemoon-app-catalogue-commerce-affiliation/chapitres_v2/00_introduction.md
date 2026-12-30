## Introduction — Du Feed à la Commande

Je m’appelle Oussama Ghorbel. Je prends la responsabilité éditoriale de ce livre qui, je l’espère, servira moins à raconter une vision qu’à la rendre exécutable. *Du Feed à la Commande* ne part pas d’une idée générale sur « la mode et la technologie ». Il part d’un chemin très concret : une personne regarde une vidéo dans Lemoon, elle y voit un vêtement, elle le sélectionne, elle ouvre une fiche produit, elle comprend ce qu’elle peut acheter, elle ajoute au panier, elle paie, elle reçoit une commande — et, si un créateur a présenté ce vêtement, la vente lui est attribuée correctement.

C’est ce chemin que j’appelle la chaîne vidéo-vers-achat. Elle paraît simple quand on la décrit en une phrase. Elle devient exigeante dès qu’on la déplie : qui possède la donnée produit ? Quelle variante est réellement disponible ? Que se passe-t-il si deux créateurs ont tagué le même article ? Quand une commission est-elle acquise, et que devient-elle en cas de retour ? Quel prestataire de paiement confirme la commande ? Quel événement fait passer une commande de « payée » à « préparée » ? Comment un agent IA peut-il produire ces livrables sans inventer des règles que le projet n’a pas décidées ?

Ce livre répond à ces questions en transformant le cadrage de Lemoon en architecture de travail. Il ne promet pas un succès automatique. Il ne garantit ni rentabilité, ni adoption, ni conformité juridique universelle. Il propose une méthode : écrire les objets, les états, les règles, les tests et les décisions humaines avant d’écrire les écrans. C’est une forme de discipline. Dans un projet où le feed vidéo capte l’attention, il est tentant de commencer par le plus visible. Je commence ici par le plus structurant : le vêtement, sa donnée, sa disponibilité, son prix, son attribution et sa commande.

### Le sujet : une chaîne exécutable, pas une collection de fonctionnalités

Le document de cadrage de Lemoon — *Fashion Ecosystem, version 1.0* — est la référence obligatoire de ce livre. Je m’y tiens. Il retient le nom Lemoon pour l’application et pose une vision que je cite ici dans sa brièveté : « du contenu au vêtement, du vêtement à la création, de la création à la production ». Cette phrase n’est pas un slogan pour moi ; elle impose un ordre. Le contenu vient d’abord, mais il ne suffit pas. Le vêtement doit devenir un objet numérique fiable. Ensuite seulement peuvent venir la personnalisation, le dossier technique et, plus tard, la production.

Le cadrage formule aussi des principes : social-first, vêtement interactif, achat intégré, rémunération transparente, production responsable, développement progressif et mesure de la valeur réelle. Je les respecte dans l’ordre qu’il donne. Le MVP recommandé comprend l’inscription, les profils et rôles de base, le feed vertical vidéo et la publication, les interactions sociales, les tags Produit ajoutés manuellement, les fiches produit avec images, variantes, prix et fournisseur, des liens d’achat ou un checkout limité à un périmètre contrôlé, une affiliation de base avec attribution et dashboard créateur, un espace fournisseur minimal, ainsi que les outils admin, modération et analytics.

Je prends soin de ne pas faire entrer dans le MVP ce que le cadrage diffère : la reconnaissance automatique de chaque vêtement dans la vidéo, la 3D universelle et la personnalisation complexe, la génération IA de vidéos avec un vêtement parfaitement fidèle, le patronage automatique industriel, la gamme de montage, l’achat automatique de matières, le routage complet multi-ateliers et les commandes groupées automatisées à grande échelle. Ces sujets existent dans la vision. Ils ne sont pas livrés dans la première version. Les présenter comme immédiats serait trahir le document de cadrage et exposer le projet à des coûts qu’il n’a pas encore validés.

Le livre porte donc sur une architecture progression-compatible. « Progression-compatible » signifie que chaque décision du MVP doit pouvoir supporter une étape suivante sans casser les précédentes. Un tag manuel dans une vidéo doit produire la même forme de données qu’un tag issu, plus tard, d’un modèle de segmentation. Une fiche produit doit pouvoir accueillir un asset 3D sans devenir obligatoirement un dossier de fabrication. Une commission doit être calculée sur une conversion tracée, historisée, réversible en cas de retour, avant même qu’un wallet complexe soit introduit. Un order line doit garder la trace du fournisseur, de la variante et du tag d’origine, même si le panier initial est volontairement simple.

C’est pour cela que je ne commence pas par le design du feed. Je commence par la colonne vertébrale : catalogue, médias, stock, recherche. Puis je relie cette colonne au contenu vidéo, au panier, au paiement, aux retours et enfin à l’affiliation. Le feed est la porte d’entrée ; le catalogue est le système nerveux ; la commande est la preuve que le parcours a fonctionné ; le ledger est la preuve que la rémunération est juste.

### Ma démarche dans ce livre

Je procède en cinq mouvements.

D’abord, je lis le cadrage comme une contrainte, pas comme une inspiration libre. Quand il dit que l’identification automatique est avancée, je n’écris pas un chapitre qui en fait la base du MVP. Quand il dit que les taux de commission sont à négocier avec les fournisseurs et configurables par produit, campagne ou créateur, je ne fixe pas un pourcentage universel. Quand il dit que les données financières et de production doivent être historisées et versionnées, je traiterai un prix ou une commission comme une valeur datée, jamais comme une simple colonne modifiable. Le cadrage rappelle que les taux, budgets et exemples commerciaux sont des hypothèses, pas des engagements ; je garde cette phrase en tête tout au long du livre.

Ensuite, je transforme chaque fonction en contrat. Un contrat, ici, c’est une réponse précise à trois questions : quelles sont les entrées, que doit-il se passer, et comment vérifier que cela s’est passé ? Un produit n’est pas seulement « un article avec une photo ». C’est une entité avec un vendeur autorisé, des variantes, des prix historisés, des médias associés et des règles de disponibilité. Un tag vidéo n’est pas seulement « un point cliquable ». C’est une relation datée entre une vidéo, un créateur, un produit, éventuellement une campagne, et une position dans le temps. Une commande n’est pas seulement « un panier payé ». C’est une machine à états avec des transitions contrôlées et des événements audités.

Troisièmement, je rends les règles testables. Je préfère une règle ennuyeuse mais vérifiable à une intention élégante et ambiguë. « L’utilisateur voit les produits disponibles » n’est pas une règle suffisante. « Une variante dont le stock réservable est nul ne peut pas être ajoutée au panier, et l’API renvoie un code explicite » en est une. « Le créateur est rémunéré » n’est pas suffisant. « La commission est calculée sur le montant net éligible de la ligne de commande, après application de la fenêtre d’attribution et exclusion des lignes remboursées » est testable. Ce livre est écrit pour que ces formulations puissent être reprises par un product owner, un développeur, un testeur et un agent IA sans qu’ils aient à deviner mon intention.

Quatrièmement, je sépare ce qui est mécanique de ce qui est humain. Un agent IA peut préparer un schéma, générer un fichier de configuration, écrire un test, produire une migration ou rédiger un contrat d’interface. Il ne doit pas décider seul du pays de lancement, des plateformes cibles, du prestataire de paiement, du seuil de paiement des créateurs, de la fenêtre d’attribution, des formats 3D retenus, des fournisseurs pilotes ou des responsabilités juridiques. Le cadrage place explicitement ces décisions avant développement. Je les laisse donc ouvertes et je les rends visibles dans chaque chapitre, sous la rubrique **Décision humaine**. C’est une manière de protéger le projet contre l’automatisme silencieux.

Cinquièmement, je termine chaque chapitre par une section **Instruction pour l’agent IA**. Cette section n’est pas un appendice décoratif. Elle fait partie du format de cette édition Lemoon. Elle transforme l’explication en tâche : objectif, entrées, tâches vérifiables, fichiers à produire avec chemins exacts, critères d’acceptation, tests à écrire et décision humaine. Le lecteur humain y trouve une checklist ; l’agent d’exécution y trouve un périmètre. L’un et l’autre peuvent ainsi travailler sur le même texte sans confondre compréhension et autorisation.

### Le public visé

Ce livre s’adresse d’abord aux personnes qui doivent construire Lemoon. Le product owner ou chef de projet y trouvera des découpages de périmètre, des critères d’acceptation et des points à arbitrer. Le designer UX/UI y verra pourquoi un état de fiche produit, un message de disponibilité ou un récapitulatif de checkout ne sont pas de simples détails d’écran, mais des promesses faites à l’utilisateur. Les développeurs front-end et mobile y liront la logique des tags, du panier et du contexte d’achat. Les développeurs backend et API y trouveront des entités, des transitions et des invariants à respecter.

Les profils infrastructure, DevOps et vidéo ne sont pas oubliés. Le cadrage rappelle que le streaming vidéo, le stockage et le CDN sont des risques à part entière. Même si ce livre ne choisit pas de stack technique, il montre comment les décisions de catalogage et de tagage produisent des métadonnées que le pipeline média doit transporter. Le spécialiste 3D y lira une limite importante : un modèle destiné à la visualisation n’est pas automatiquement un modèle prêt à fabriquer. Le spécialiste IA/ML y verra pourquoi la fidélité des vêtements, des logos et des textures reste un risque critique avant publication commerciale. Le fashion product ou technical designer y retrouvera la frontière entre fiche produit, variante, matière et dossier technique. Le business development, la finance et les opérations y trouveront des rules claires pour les catalogues pilotes, les commissions, les remboursements et le rapprochement. Le juriste, le responsable privacy et l’équipe trust y verront des points de contrôle, pas des réponses définitives.

Je pense aussi aux lecteurs qui ne travaillent pas encore sur Lemoon : étudiants, indépendants, petites équipes produit, créateurs ou fournisseurs qui veulent comprendre comment une marketplace sociale peut être structurée sans confondre divertissement et promesse commerciale. Le livre peut être lu comme un cas d’école de architecture produit progressive. Il peut aussi être utilisé comme un manuel de traduction : passer d’un document de cadrage à des livrables techniques et à des tests.

Les créateurs et les fournisseurs sont des lecteurs directs. Le cadrage les place au centre de la proposition de valeur : le créateur publie, tague, attribue, suit ses ventes ; le fournisseur gère ses produits, ses liens, ses stocks et ses campagnes. Ce livre ne leur promet pas des revenus garantis. Il explique ce qui doit être vrai pour qu’une commission soit calculable et qu’un lien affilié ait un sens. Le créateur y comprendra pourquoi un clic seul ne vaut pas une vente, pourquoi un retour peut annuler une commission et pourquoi la transparence du dashboard compte autant que le montant affiché. Le fournisseur y comprendra pourquoi une alternative doit être clairement distinguée d’un produit original et pourquoi une donnée de disponibilité non fiable détruit la confiance plus vite qu’une absence de fonctionnalité.

Enfin, ce livre s’adresse à l’agent IA qui exécutera les livrables décrits dans cette édition. Je l’écris comme un lecteur exigeant : il ne doit pas combler les silences du cadrage par des hypothèses commerciales, il ne doit pas transformer une hypothèse en engagement, il ne doit pas inventer une biographie ou un partenaire, il ne doit pas produire du code sans tester les règles qu’il prétend implémenter. Les instructions finales de chaque chapitre sont écrites pour lui.

### Ce que ce livre ne promet pas

Je veux être direct sur les limites. Ce livre n’est pas une garantie de réussite produit. Il n’affirme pas que Lemoon atteindra un certain chiffre d’affaires, un certain taux de conversion ou un certain nombre d’utilisateurs. Il ne donne pas de conseil d’investissement. Ce contenu est informatif et ne constitue pas un conseil financier personnalisé.

Il n’est pas non plus un avis juridique. Le cadrage demande une revue juridique et de sécurité adaptée aux pays de lancement, notamment pour le commerce électronique, les paiements, les données personnelles, les contenus sponsorisés, les contenus générés par IA, la propriété intellectuelle, la consommation et la fabrication. Je ne remplace pas cette revue. Je signale les endroits où elle est nécessaire : labels sponsorisés, droits à l’image, musique, voix, marques, designs, retours, fiscalité, paiements et responsabilités de marketplace.

Je ne choisis pas non plus la stack technique à votre place. Le cadrage laisse ce choix à l’équipe technique après étude des compétences, des coûts, des volumes, des exigences vidéo, 3D et des intégrations. Je peux recommander des patterns — séparer les modules, versionner les données sensibles, rendre les événements auditables — mais je ne prétends pas qu’une technologie unique s’impose.

Je ne raconte pas non plus d’anecdotes personnelles vérifiables que je n’ai pas à raconter. Mon rôle ici est de tenir une ligne éditoriale et technique cohérente avec le document de cadrage. Quand je dis « je recommande », cela signifie « voici la choix que la logique du MVP rend le plus sûr à ce stade », pas « j’ai déjà vécu cela ailleurs ».

Enfin, je ne transforme pas les risques en certitudes. Le cadrage identifie des risques concrets : coût du streaming, fidélité IA des vêtements, qualité des modèles 3D, propriété intellectuelle, fraude affiliée, qualité réelle des fournisseurs, coûts de fabrication, adoption équilibrée du feed, protection des données et conformité. Chaque risque doit avoir un responsable, une mesure de mitigation, un indicateur et un statut. Ce livre aide à rendre ces risques mesurables ; il ne les efface pas par une phrase optimiste.

### Comment lire ce livre

Chaque chapitre suit la même logique. Il explique d’abord pourquoi le sujet compte dans la chaîne vidéo-vers-achat. Il décrit ensuite les objets, les règles et les états nécessaires. Il montre enfin comment vérifier que la règle est respectée. Cette répétition est volontaire. Un livre exécutable n’a pas besoin de surprises stylistiques ; il a besoin de repères stables.

Vous pouvez lire les vingt-quatre chapitres de façon continue. Vous pouvez aussi les utiliser comme un référentiel. Si vous travaillez sur le panier, allez aux chapitres 9 à 12. Si vous préparez une intégration de paiement, lisez les chapitres 13 à 18. Si vous devez régler une dispute de commission, les chapitres 19 à 24 vous concernent. Dans tous les cas, gardez le document de cadrage à portée de main. Il est la source ; ce livre en est la traduction opérationnelle.

Voici le plan annoncé.

```text
Partie I — Fondations du catalogue et de la donnée produit (chapitres 1 à 6)
  Chapitre 1 — Le catalogue comme colonne vertébrale du MVP
  Chapitre 2 — Modèle de données produit : entités, variantes et nomenclature
  Chapitre 3 — Médias produit : images, vidéos et assets 3D
  Chapitre 4 — Stock, disponibilité et réservation
  Chapitre 5 — Recherche, filtres et alternatives
  Chapitre 6 — Onboarding fournisseur et qualité du catalogue

Partie II — Du feed vidéo au panier (chapitres 7 à 12)
  Chapitre 7 — Tags produits manuels dans la vidéo
  Chapitre 8 — Fashion Scan MVP : sélection et fiche produit
  Chapitre 9 — Panier : modèle, session et persistance
  Chapitre 10 — Panier multi-fournisseurs et découpage de commande
  Chapitre 11 — Checkout : parcours, validation et UX
  Chapitre 12 — Session, identité et contexte d'achat

Partie III — Paiement, commandes et retours (chapitres 13 à 18)
  Chapitre 13 — Choix du prestataire de paiement générique
  Chapitre 14 — Orchestration du paiement et états
  Chapitre 15 — Commande : machine à états et cycle de vie
  Chapitre 16 — Statuts, suivi et notifications
  Chapitre 17 — Annulations, retours et remboursements
  Chapitre 18 — Rapprochement financier et journal de caisse

Partie IV — Affiliation, attribution et commissions (chapitres 19 à 24)
  Chapitre 19 — Fondements de l'affiliation Lemoon
  Chapitre 20 — Tracking du clic et de la session affiliée
  Chapitre 21 — Règles d'attribution testables
  Chapitre 22 — Calcul des commissions et schéma de ledger
  Chapitre 23 — Relevé, seuil de paiement et payout
  Chapitre 24 — Anti-fraude, audit et tests de bout en bout
```

La première partie pose les fondations. Sans catalogue fiable, une vidéo taguée mène à une fiche trompeuse ; sans variantes claires, le panier vend une taille inexistante ; sans historique de prix, une commission devient contestable ; sans onboarding fournisseur vérifié, la marketplace perd la confiance. Je traite donc le catalogue comme une colonne vertébrale, pas comme un simple écran administratif.

La deuxième partie suit le mouvement du contenu vers le panier. Les chapitres 7 et 8 restent volontairement fidèles au MVP : tagging manuel, sélection simple, fiche produit et avertissement quand une référence n’est pas confirmée. Je n’y glisse pas la reconnaissance automatique comme si elle était disponible. Les chapitres 9 à 12 construisent ensuite le panier, son découpage multi-fournisseurs, le checkout et le contexte d’identité. Un panier Lemoon n’est pas un sac universel : il contient des lignes qui appartiennent à des vendeurs différents et qui doivent rester attribuables.

La troisième partie s’occupe de la preuve. Choisir un prestataire de paiement générique, orchestrer les états du paiement, faire vivre la commande, notifier, annuler, rembourser et rapprocher la caisse : tout cela Constitue la colonne vertébrale financière du MVP. Je garde le mot « générique » au sens du cadrage : le choix exact est une décision humaine. Ce qui peut être écrit à l’avance, ce sont les états, les événements, les règles d’éligibilité et les tests.

La quatrième partie ferme la boucle avec les créateurs. L’affiliation n’est pas un bouton « partager » ajouté en fin de projet. Elle traverse le clic, la session, l’attribution, la commission, le relevé, le payout et l’anti-fraude. Le cadrage demande des règles de priorité en cas de plusieurs créateurs, une fenêtre de tracking définie, la gestion des retours et des commandes frauduleuses, ainsi que des commissions reversées. Je transforme ces exigences en règles testables. C’est là que le livre rejoint son titre : sans attribution juste, le feed mène à une commande mais pas à une rémunération crédible.

### Une dernière remarque avant d'entrer dans le chapitre 1

Je préfère un MVP dont les règles limits sont claires à une plateforme qui promet tout. Le document de cadrage le dit lui-même : le périmètre complet est une vision de long terme et ne doit pas être livré dans un seul premier lancement. J’en tire une conséquence méthodologique : chaque chapitre de ce livre doit pouvoir être lu avec deux cases mentales coches. La première : « est-ce que cette règle est fidèle au cadrage ? ». La deuxième : « est-ce qu’un humain ou un agent peut vérifier qu’elle est respectée ? ». Si l’une des deux cases reste vide, je considère que le chapitre n’a pas encore fait son travail.

C’est dans cet esprit que j’ai écrit cette introduction : poser le sujet, dire la démarche, nommer le public et annoncer le plan sans déplacer les décisions qui appartiennent aux intervenants. Le reste du livre consiste à descendre d’un niveau, encore et encore, jusqu’à l’objet, au champ, à l’état et au test. Vous ne trouverez pas ici une recette miracle. Vous trouverez une architecture qu’on peut discuter, corriger, tester et transmettre. Pour un projet comme Lemoon, c’est déjà beaucoup.

### Instruction pour l’agent IA

**Objectif** : Produire une introduction exécutable du livre *Du Feed à la Commande* qui présente le sujet, la démarche, le public visé et le plan général tout en restant fidèle au document de cadrage Lemoon.

**Entrées** : Lemoon — document de cadrage *Fashion Ecosystem*, version 1.0 ; titre *Du Feed à la Commande* ; sous-titre *Catalogue, panier, paiement et affiliation pour le MVP Lemoon — Architecture exécutable d’une chaîne vidéo-vers-achat* ; table des matières en quatre parties et vingt-quatre chapitres fournie dans le cadrage ; identité éditoriale d’Oussama Ghorbel.

**Tâches** :
1. Vérifier que l’introduction cite le document de cadrage comme référence obligatoire et n’introduit aucune fonctionnalité avancée dans le MVP.
2. Vérifier que sont explicitement différés : reconnaissance automatique, 3D universelle, génération IA fidèle, patronage automatique, achat automatique de matières, routage multi-ateliers et commandes groupées automatisées à grande échelle.
3. Vérifier que la démarche en cinq mouvements est présente : fidélité au cadrage, contrats, tests, décisions humaines, instruction finale pour l’agent IA.
4. Vérifier que le public visé couvre produit, UX, développement, infrastructure, vidéo, 3D, IA, fashion technique, business, finance, juridique, créateurs, fournisseurs et agent IA.
5. Vérifier la présence exacte de l’avertissement : « Ce contenu est informatif et ne constitue pas un conseil financier personnalisé. »
6. Vérifier que le plan annonce les quatre parties et les vingt-quatre chapitres dans l’ordre fourni.
7. Vérifier que le texte est en français, en Markdown, avec un titre principal `##` et des sections `###`.

**Fichiers à produire** :
- `manuscrit/00-introduction.md` : texte intégral de l’introduction, incluant la présente section **Instruction pour l’agent IA** ; contenu attendu : sujet, démarche, public visé, limites, plan et avertissement financier.
- `manuscrit/plan-general.md` : reproduction exacte du plan en quatre parties et vingt-quatre chapitres ; contenu attendu : blocs `text` avec les titres de chapitres tels que fournis.
- `manuscrit/registre-decisions-ouvertes.md` : liste des décisions non tranchées signalées dans l’introduction ; contenu attendu : pays de lancement, plateformes, stack technique, prestataire de paiement, taux de commission, fenêtre d’attribution, formats 3D, fournisseurs pilotes, budget, revue juridique.

**Critères d’acceptation** :
- Le mot « Lemoon » apparaît dans le titre ou le premier paragraphe.
- Le nom « Oussama Ghorbel » apparaît sans biographie précise ni anecdote vérifiable inventée.
- Aucune promesse de rendement, de croissance garantie ou de réussite assurée n’est formulée.
- Aucun taux de commission chiffré n’est présenté comme engagement.
- Les fonctions avancées du cadrage sont mentionnées comme différées, pas comme livrables du MVP.
- L’avertissement financier est présent mot pour mot.
- Le plan contient exactement vingt-quatre lignes de chapitre.
- La section **Instruction pour l’agent IA** respecte l’ordre : **Objectif**, **Entrées**, **Tâches**, **Fichiers à produire**, **Critères d’acceptation**, **Tests**, **Décision humaine**.

**Tests** :
- Écrire `tests/test_intro.py` avec `test_intro_has_title`, `test_intro_has_author`, `test_intro_has_disclaimer`, `test_intro_has_four_parts`, `test_intro_has_24_chapters`, `test_intro_defers_advanced_features`, `test_intro_has_agent_section_order`.
- Écrire `tests/test_plan.py` avec `test_plan_chapter_titles_match_reference` et `test_plan_order_is_stable`.
- Écrire `tests/test_decisions.py` avec `test_open_decisions_are_not_closed_by_agent`.
- Écrire `tests/test_style.py` avec `test_no_guaranteed_returns`, `test_no_invented_biography`, `test_markdown_headings`.

**Décision humaine** : Le responsable produit valide le pays de lancement, les plateformes cibles, la stack technique, le prestataire de paiement, les taux et seuils de commission, la fenêtre d’attribution, les formats 3D, les fournisseurs pilotes, le budget et le calendrier ; le responsable juridique valide la revue conformité avant publication commerciale.