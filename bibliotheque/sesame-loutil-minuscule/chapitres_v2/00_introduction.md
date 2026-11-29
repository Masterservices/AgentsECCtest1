## Introduction

### La contrariété n'a pas de nom, et c'est pour ça qu'elle revient

Il existe une catégorie de problèmes qui n'entre dans aucune réunion, n'apparaît dans aucun tableau de bord et ne mérite jamais un ticket. Elle se manifeste par un soupir, un clic de plus, un onglet rouvert, un fichier appelé « copie (2) ». Elle dure parfois moins d'une minute. Elle revient pourtant trois, dix, cinquante fois par semaine. Personne ne dit : « j'ai perdu quatre minutes aujourd'hui à cause de ça. » Les gens disent : « encore. »

C'est ce « encore » que j'ai choisi de prendre au sérieux. Je l'appelle la petite contrariété : une tâche suffisamment courte pour qu'on la repousse, suffisamment régulière pour qu'on la subisse. Elle n'a pas l'élégance d'un vrai problème d'entreprise. Elle n'a pas non plus l'excuse du hasard : elle est là, fidèle, à la même place, avec la même maladresse. On la contourne, on l'absout, on s'en accommode. Et surtout, on ne la facture pas.

Le silence autour de ces tâches est révélateur. On hésite à s'en plaindre, tant elles paraissent dérisoires face aux « vrais » sujets. On se dit que ce serait perdre du temps que d'optimiser du temps perdu. On imagine qu'un produit qui mérite d'exister doit répondre à un grand besoin, occuper un grand marché, embarquer une grande équipe. Alors la contrariété reste un impôt privé, payé en attention, et jamais inscrit nulle part.

Pourtant, c'est précisément là que se loge une opportunité tranquille. Non pas parce que la tâche est importante — elle ne l'est pas —, mais parce qu'elle est répétée, locale et déjà payée par quelqu'un en temps réel. Quelqu'un la vit. Quelqu'un sait exactement ce qui l'énerve. Quelqu'un pourrait décrire la scène en deux phrases sans préparation. Cette précision-là ne s'achète pas dans une étude de marché. Elle est déjà dans la tête de la personne qui dit « encore ».

Ce livre part de là : non pas d'une idée brillante à défendre, mais d'un agacement minuscule à écouter jusqu'au bout.

### Le sujet de ce livre

Le sous-titre dit l'objet avec précision : *Transformer une micro-tâche agaçante en outil payant à une seule fonction : modèle économique, scénario d'usage et premiers clients*. Il y a trois mots à retenir dans cette phrase — *scénario*, *prix*, *premiers*.

*Scénario*, parce que l'outil ne commence pas par une interface. Il commence par une phrase que je peux écrire avant toute ligne de code : « Quand cela arrive, je veux obtenir cela. » Si cette phrase reste floue, aucun écran ne la clarifiera. Si elle est nette, un écran suffit parfois.

*Prix*, parce que le mot « payant » n'est pas un ornement placé en fin de récit. Il oblige à demander très tôt : qui paie, pourquoi maintenant, et que se passe-t-il si la personne ne paie pas ? Un outil gratuit dans l'intention peut devenir payant par surprise ; un outil payant dès le départ est obligé d'être honnête sur sa valeur. Ce n'est pas la même discipline.

*Premiers*, parce que le livre s'arrête volontairement avant l'envergure. Il ne raconte pas comment devenir une plateforme. Il raconte comment obtenir trois personnes qui utilisent l'outil, puis une quatrième qui en parle à une cinquième. C'est une échelle modeste, et c'est une échelle suffisante pour apprendre l'essentiel.

Je précise aussi ce que « une seule fonction » veut dire, car l'expression prête à confusion. Il ne s'agit pas d'un outil pauvre, bricolé, ou volontairement incomplet. Il s'agit d'un outil auquel on demande une seule chose. En coulisses, il peut y avoir dix étapes, trois écrans, des réglages discrets ; ce qui compte, c'est la question que l'utilisateur lui pose : « fais-moi ça. » Un outil à une fonction peut être très soigné. Il ne peut pas devenir vaguement utile pour douze choses sans perdre sa ligne claire.

Le titre lui-même joue sur un double sens. Le prix de la petite contrariété, c'est d'abord ce qu'elle prélève déjà sans qu'on le voie : des minutes, de l'attention, une légère irritation qui s'installe. C'est ensuite ce qu'on ose demander en échange d'un outil qui la supprime. Ce livre parle de ces deux prix et de la distance parfois surprenante entre eux.

### Ce que la démarche refuse

Je ne propose pas une méthode pour « trouver la bonne idée ». Les idées sont abondantes, les scénarios rares. Je ne propose pas non plus une méthode pour convaincre tout le monde : la contrariété visée est souvent celle d'un petit nombre de personnes, et c'est très bien ainsi. Un outil peut vivre auprès de quatre-vingts personnes sans jamais chercher à en toucher quatre-vingts millions.

La démarche refuse deux excès symétriques. Le premier est l'enthousiasme sans preuve : « je sais que c'est utile, je construis, ils comprendront plus tard. » Le second est le scepticisme sans essai : « personne ne paierait pour une chose aussi petite, autant ne pas commencer. » Entre les deux, il y a une voie plus lente en apparence et plus rapide en réalité : écrire, compter, montrer, demander.

Le déplacement que je propose est simple : traiter l'outil comme une réponse à une phrase, et non comme une collection de fonctionnalités. La phrase vient d'abord. Le prix vient ensuite. L'interface arrive après. Le code encore après. Et le client, si tout se passe bien, arrive avant la version finale — pas après.

J'ajoute une précision nécessaire : je ne promets ni revenu, ni rapidité, ni certitude. Aucun chapitre ne garantit un premier euro, et encore moins un deuxième. Ce que je peux offrir, c'est une suite de décisions plus petites, donc plus faciles à réviser, et une manière de réduire le nombre de choses sur lesquelles on se trompe en silence. C'est déjà considérable, mais ce n'est pas une garantie.

### Pourquoi commencer petit, et pourquoi ce n'est pas une facilité

Commençons par le bon sens, puis dérangeons-le. Un outil à une fonction coûte moins cher à maintenir : moins de surface, moins de bugs, moins de documentation, moins de support, moins de raisons de dire non. C'est vrai. Mais « petit » ne veut pas dire « superficiel ». Un outil étroit doit être fiable sur toute sa largeur. S'il promet une seule chose et qu'il la rate une fois sur dix, la promesse entière s'effondre. La fiabilité fait partie du prix, même quand elle ne figure sur aucune facture.

Commencer petit est donc un choix de conception, pas un aveu de paresse. C'est accepter de répondre à une question précise plutôt qu'à douze questions approximatives. C'est renoncer à l'élégance d'un système général au profit de la justesse d'un geste unique. C'est aussi accepter que l'outil reste parfois minuscule toute sa vie — et que ce soit une vie honorable.

Il faut le dire clairement : un outil à une fonction ne devient pas une suite par magie. Il peut vivre modestement, vivre longtemps, ou s'éteindre proprement. Les trois issues sont Recevables. Le but de ce livre n'est pas de transformateur chaque utilitaire en entreprise. Le but est de permettre à une petite réponse utile d'exister sans se noyer dans les grandes ambitions qu'on lui prête.

### À qui s'adresse ce livre

À celles et ceux qui, dans leur journée, répètent une manipulation et se surprennent à penser : « je pourrais sûrement faire quelque chose pour ça. » Le plus souvent, cette pensée est suivie d'un autre mouvement : on la range, parce qu'il y a plus urgent. Ce livre s'adresse d'abord à cette pensée rangée.

Il s'adresse à la personne salariée qui utilise un outil interne un peu bancal et qui hésite à le bricoler. Au·à la freelance qui vend son temps et se demande, parfois à contrecœur, s'il ne pourrait pas vendre un résultat une fois. Au développeur ou à la développeuse qui cherche un prétexte sain pour coder moins plutôt que plus. À la personne qui tient une petite structure, une association, un atelier, et qui sait exactement quelle manipulation est faite chaque lundi matin. À celle ou celui qui a déjà lancé quelque chose de trop large et souhaite recommencer plus étroit. Enfin, à ceux qui ont déjà un outil payant et veulent ajouter un utilitaire sans transformer leur offre en fourre-tout.

Il ne s'adresse pas d'abord à qui prépare une levée de fonds, vise un marché de masse ou supervise une équipe de vingt personnes. Rien ne l'interdit — la lecture est ouverte —, mais la logique présentée ici est celle d'un objet singulier, pas celle d'une organisation. Il ne s'adresse pas non plus à qui attend une recette. Si vous cherchez une séquence d'étapes garantissant un résultat, vous serez déçu ; je préfère vous le dire avant que vous n'ayez tourné la première page.

Trois prérequis suffisent, et aucun ne est technique. Premièrement, une liste : celle des contrariétés que vous croisez, notées sans jugement. Deuxièmement, une montre : non pas pour chronométrer votre productivité, mais pour donner une fourchette honnête à ce que vous allez construire. Troisièmement, l'acceptation d'un « non » : celui d'un proche, d'un collègue, d'un inconnu, et qui ne sera pas une insulte faite à votre idée, mais une information sur le scénario.

Quand je parle de code dans ce livre, je le traite comme un coût, pas comme une vertu. On peut écrire soi-même, faire écrire, acheter un service existant, détourner un outil déjà là. La question n'est jamais « est-ce que je sais le faire ? », mais « est-ce que le résultat vaut ce que ça coûte ? ». Cette question, justement, ne demande pas d'être développeur pour être posée.

### Comment lire ce livre

Je conseille une première lecture de bout en bout, sans sauter. Le livre avance dans un ordre précis, et chaque partie retire une illusion différente. Puis, une deuxième lecture par pic : revenez au chapitre qui correspond à votre état du moment. Vous n'avez pas de scénario clair ? Retournez au chapitre 2. Vous hésitez sur le prix ? Chapitre 8. Vous avez trois utilisateurs et la tentation d'ajouter une fonction ? Chapitre 22.

Gardez un carnet à côté de vous. Au début, notez trois contrariétés, sans les classer, sans les coriger, sans chercher à les rendre nobles. Laissez une colonne vide à côté de chacune : celle du prix. C'est souvent cette colonne vide qui débloque, parce qu'elle oblige à formuler une phrase que nous évitons d'habitude : « je demanderais cela pour que cette chose disparaisse. » Vous pouvez laisser la colonne vide longtemps. Le fait de la voir suffit.

Chaque chapitre se termine par une petite épreuve de vérité : une phrase à écrire, une fourchette à encadrer, une personne à contacter, une démonstration à raccourcir. Ces épreuves ne sont pas des exercices scolaires. Ce sont des moyens de transformer une lecture en décision. Si vous ne faites que les lire, le livre restera une idée juste ; si vous en faites une, il devient un outil, ce qui est, somme toute, son sujet.

Je conseille aussi de conserver le carnet après la dernière page. Un outil à une fonction vit de la répétition : il vit parce que la même chose revient. Donc il vit de l'observation. On ne cesse pas d'écouter la contrariété au moment où l'on commence à vendre la réponse.

### Le fil conducteur : cinq parties

La première partie, **Repérer la contrariété et écrire le scénario**, travaille sans code. Le **chapitre 1 — La tâche qui revient et qu'on repousse** apprend à distinguer l'agacement passager de la tâche récurrente. Le **chapitre 2 — Écrire le scénario d'usage avant l'interface** transforme la sensation en une séquence courte et vérifiable. Le **chapitre 3 — Le besoin répandu n'est pas mon agacement** évite le piège de prendre sa propre irritation pour un marché. Le **chapitre 4 — La promesse minimale : un verbe, un résultat, un prix** resserre l'offre en trois éléments. Le **chapitre 5 — Le périmètre avant le prototype** trace le contour avant de le remplir. À la fin de cette partie, vous devriez avoir une phrase que quelqu'un d'autre peut relire et contredire — ce qui est déjà un progrès.

La deuxième partie, **Compter avant de coder**, remplace l'impression par des nombres raisonnables. Le **chapitre 6 — Estimer le temps en fourchettes** montre pourquoi une date unique est plus fragile qu'un intervalle. Le **chapitre 7 — Coûts fixes, coûts par utilisateur et vrai seuil** sépare ce qu'on paie une fois de ce qu'on paie à chaque nouvel usage. Le **chapitre 8 — Achat unique, mensuel ou palier** examine trois façons de demander le même prix. Le **chapitre 9 — Le suivi doit entrer dans le prix** rappelle qu'un outil vendu est un outil suivi. Le **chapitre 10 — Le tableau de bord de l'incertitude** donne une place aux hypothèses qui n'ont pas encore été vérifiées. Rien ici n'est une prévision financière : c'est une manière de rendre visible ce qui, sinon, reste dans le flou.

La troisième partie, **Construire minimal et tester vraiment**, passe du papier à l'objet. Le **chapitre 11 — La version minimale ne fait qu'une chose** défend la forme étroite. Le **chapitre 12 — Trois personnes, pas trente** fixe le premier effectif utile. Le **chapitre 13 — Tester le paiement avant d'avoir tout terminé** inverse l'ordre habituel. Le **chapitre 14 — La démonstration courte et fidèle** montre comment présenter sans enjoliver. Le **chapitre 15 — Corriger sans grossir** traite la tentation la plus fréquente après les premiers retours : répondre à tout en ajoutant partout.

La quatrième partie, **Trouver les premiers utilisateurs**, s'intéresse à la diffusion modeste. Le **chapitre 16 — La proximité comme premier canal** part de ceux qui connaissent déjà la contrariété. Le **chapitre 17 — Les annonces ciblées sans promesse** évite le langage publicitaire qui décrédibilise les petits outils. Le **chapitre 18 — Le premier euro et le premier doute** accueille les deux à la fois. Le **chapitre 19 — Transformer un essai en usage régulier** s'attaque au vrai problème, qui n'est pas l'achat mais la reprise. Le **chapitre 20 — La bouche-à-oreille modeste** accepte que la recommandation voyage lentement.

La cinquième partie, **Faire durer sans devenir une suite**, regarde le long terme sans lui sacrifier la clarté. Le **chapitre 21 — Bugs, mises à jour et calendrier** intègre l'entretien dans la vie normale de l'outil. Le **chapitre 22 — Le musée des demandes de fonctionnalités** conservation les idées sans les exécuter. Le **chapitre 23 — De l'outil unique à la suite d'utilitaires** pose la question de l'élargissement sans précipitation. Le **chapitre 24 — Passer au forfait sans perdre la ligne claire** ferme le livre sur une forme de maturité : vendre autrement sans vendre autre chose.

Le mouvement d'ensemble tient en cinq mots : des mots, des nombres, un objet, des clients, une durée. Chaque partie produit ce que la suivante utilise, et chaque partie retire une excuse de plus.

### Ce que je vous demande au départ

Avant de tourner la page, faites une chose minuscule. Repensez à la dernière fois où vous avez dit « encore » — devant un fichier, un formulaire, un message à recopier, une date à retrouver. Ne cherchez pas à la résoudre. Ne cherchez pas à savoir si d'autres la vivent. Notez-la, avec les mots que vous avez eus sur le moment, même s'ils sont peu flatteurs.

Le reste du livre ne sera qu'une manière de prendre cette phrase au sérieux sans lui donner plus d'importance qu'elle n'en a. Pas de grandeur, pas de saut spectaculaire : juste un scénario écrit, un prix assumé, un objet étroit, trois personnes, et la patience de recommencer quand la première réponse est un « non ».

C'est là que commence la première partie : par la tâche qui revient et qu'on repousse.