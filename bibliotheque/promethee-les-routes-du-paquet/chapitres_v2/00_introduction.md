## Introduction — Le paquet n'a pas de carte

### Une seconde ordinaire

Vous tapez un nom, vous appuyez sur Entrée, et quelques centaines de millisecondes plus tard une page s'affiche. Entre ces deux instants, il s'est passé plus d'événements qu'il n'y a de lignes sur votre écran.

Une trame a quitté votre machine. Sur du Wi-Fi, elle a d'abord attendu son tour dans un canal radio partagé avec le voisinage, puis elle a été acquittée par un point d'accès. Un commutateur a lu une adresse matérielle et choisi un port. Le routeur de votre box a consulté une table, réécrit une adresse source, décrémenté un compteur, et poussé le paquet vers l'extérieur. Auparavant, ou en parallèle, un résolveur a transformé un nom en adresse, peut-être en interrogeant trois serveurs différents, peut-être en répondant depuis une mémoire vieille de quelques secondes. Une connexion s'est établie, des clés ont été échangées, une requête a été formulée. De l'autre côté, une dizaine de routeurs ont pris chacun une décision en quelques microsecondes, un point d'échange a fait passer la trame d'un réseau à un autre, un câble posé au fond de l'océan a transporté de la lumière, un cache a peut-être répondu à la place du serveur, et une machine a réservé quelques millisecondes de son attention à votre demande.

Voici le fait qui a motivé ce livre : **aucun de ces acteurs ne connaissait l'itinéraire**. Ni votre poste, ni votre box, ni les routeurs de l'opérateur, ni le serveur. Chacun a résolu un problème minuscule et local : « pour cette destination, à qui je passe la suite ? » Le chemin complet n'a jamais existé sous forme de plan. Il n'a existé que comme la somme de décisions indépendantes, prises à des instants différents, sur des informations partielles et parfois contradictoires. Et le chemin du retour n'était probablement pas celui de l'aller.

Ce livre raconte cette seconde. Non pas comme une merveille, mais comme une mécanique que l'on peut démonter, mesurer et comprendre.

### Pourquoi ce titre

Un paquet IP transporte des adresses, un protocole, un compteur de durée de vie, quelques drapeaux. Il ne transporte pas de carte. Il ne contient pas la liste des routeurs qu'il traversera, ni le pays où il va, ni le câble qu'il empruntera. Il contient une destination, et c'est tout ce qu'il faut pour que le monde se mette à décider, à chaque étape, de la suite.

C'est une différence profonde avec ce que suggèrent nos métaphores habituelles. Nous parlons d'« autoroutes de l'information », de « tuyaux », de « tunnels ». Ces images supposent un tracé préalable, une infrastructure dessinée, un trajet que l'on suit. La réalité est plus étrange : le tracé se reconstitue en permanence, à partir de tables que des milliers d'organisations remplissent chacune de leur côté, selon leurs intérêts, leurs accords, leurs pannes et leurs mesures. La route n'est pas un objet, c'est un résultat.

L'analogie la plus juste serait celle d'une lettre passée de main en main par des gens qui connaissent seulement la direction générale : « pour cette ville, voyez la personne d'à côté ». Mais il faut immédiatement marquer la limite de l'image. Une lettre postale est rarement jetée sans prévenir. Un paquet, si. Il peut être dupliqué, réordonné, retardé, tronqué, ou disparaître dans une file d'attente saturée. Et les « facteurs », eux, discutent entre eux en continu pour mettre à jour ce qu'ils croient savoir du monde.

Le paquet n'a pas de carte, mais il a une adresse. Tout ce livre découle de cette tension : comment une connaissance locale, distribuée, faillible et négociée suffit-elle à faire arriver une requête à destination, la plupart du temps, en un clin d'œil ? Et que se passe-t-il quand elle ne suffit plus ?

### Ce que ce livre n'est pas

Ce n'est pas un manuel de certification, ni un catalogue de commandes, ni un guide de configuration pour un équipementier particulier. Vous n'y trouverez pas la procédure complète pour monter une pile protocolaire en production, ni le réglage optimal d'un routeur de cœur de réseau. D'autres ouvrages font cela très bien, et je préfère vous renvoyer à la documentation de vos outils plutôt que d'en recopier les pages.

Ce n'est pas non plus un traité exhaustif. J'ai choisi de laisser de côté des dizaines de détails importants : les options rares, les variantes de protocoles, les mécanismes de sécurité avancés. Je les nomme quand ils comptent, pour que vous sachiez qu'ils existent et où chercher. Un livre qui veut tout couvrir finit par ne rien expliquer.

Ce n'est pas, enfin, une promesse. Je ne vous garantis pas de devenir expert en vingt-quatre chapitres, ni de diagnostiquer n'importe quelle panne à la fin de la lecture. Aucune méthode ne produit ce résultat, et se prétendre capable de le faire serait malhonnête. Ce que je propose est plus modeste et, je crois, plus durable : une manière de voir, un vocabulaire précis, et l'habitude de demander des preuves avant de conclure.

J'ajoute un dernier point, parce qu'il tient à la thèse du livre : je refuse le récit d'un Internet immatériel. Le « nuage » a des adresses, des bâtiments, des factures d'électricité, des fibres coupées par des ancres et des travaux publics. Cette matérialité n'est pas un décor folklorique que l'on ajoute à la fin pour faire joli. Elle explique une grande partie des latences, des coûts et des pannes que vous subissez.

### La démarche : suivre une requête, plutôt qu'empiler des couches

La plupart des introductions aux réseaux commencent par un modèle en couches, puis descendent ou remontent la pile. C'est logique, et c'est utile : le découpage en couches reste le meilleur outil que nous ayons pour séparer les responsabilités. Mais il a un effet secondaire gênant. Il donne l'impression que le réseau est un gâteau que l'on traverse verticalement, alors que le problème réel est horizontal : il faut aller d'un endroit à un autre, à travers des territoires qui ne s'appartiennent pas.

J'ai donc choisi un fil narratif unique : **une requête, de votre poste à un serveur**. Nous la suivons dans l'ordre où elle vit. Les couches apparaissent quand elles deviennent nécessaires, pas avant. Le modèle est un outil de rangement, pas une religion.

À chaque étape, je pose trois questions, toujours les mêmes.

*Où sommes-nous ?* Quel équipement, quel réseau, quelle portion du trajet. La plupart des erreurs de diagnostic viennent d'une confusion de lieu : on croit observer le serveur alors qu'on observe son propre cache.

*Qui décide ici, et sur quelle information ?* Une table de commutation, une table de routage, une politique commerciale, un algorithme de contrôle de congestion, une configuration humaine. Nommer le décideur, c'est déjà savoir qui interroger.

*Que peut-on observer, et avec quel biais ?* Chaque chapitre relie l'explication à quelque chose de mesurable : une commande, une trace, un compteur. Et je distingue systématiquement trois choses que l'on confond sans cesse : ce que la norme autorise, ce que les implémentations font réellement, et ce que votre mesure montre. Le premier principe d'architecture de l'Internet le rappelait déjà : « l'objectif est la connectivité, l'outil est le protocole Internet, et l'intelligence est de bout en bout plutôt que cachée dans le réseau » (RFC 1958, 1996). Cette intelligence en bordure a une conséquence pratique : le cœur du réseau ne vous explique pas ce qu'il fait. Il faut le lui demander, et il répond mal.

Quelques conventions, pour éviter les malentendus. Les durées sont en millisecondes ou en microsecondes, les débits en bits par seconde, les tailles en octets. Les adresses, noms de domaine et numéros de systèmes autonomes utilisés dans les exemples proviennent des plages réservées à la documentation : ils ne désignent personne. Enfin, tous les chiffres donnés sont des ordres de grandeur, datés et situés, jamais des constantes. Le réseau est un objet mouvant ; la seule valeur qui compte est celle que vous mesurez chez vous, aujourd'hui.

### Cinq convictions qui traversent le livre

**La décision est locale.** C'est la thèse centrale. Personne ne possède la carte, et ce n'est pas un défaut de conception : c'est ce qui permet à des dizaines de milliers d'organisations de coopérer sans autorité centrale. Comprendre cela change votre façon de chercher une panne.

**Le temps a des causes physiques.** Une latence n'est pas un nombre magique. Elle se décompose en propagation, sérialisation, attente et traitement. La lumière dans une fibre va environ deux cent mille kilomètres par seconde, soit cinq microsecondes par kilomètre : mille kilomètres coûtent cinq millisecondes à l'aller, et rien ne négocie avec cette limite. À l'inverse, mettre quinze cents octets sur un lien à dix mégabits par seconde prend environ 1,2 milliseconde : ce temps-là, on peut le réduire en changeant de lien. Savoir distinguer ces deux mondes, c'est savoir si votre problème se règle avec de l'argent, du code, ou pas du tout.

**L'attente et la perte sont des signaux, pas seulement des fautes.** Un réseau qui ne perdrait jamais rien serait un réseau qui ne vous dit pas quand ralentir. Le contrôle de congestion est une conversation polie et implicite entre des machines qui ne se connaissent pas. Quand les files d'attente deviennent trop grandes, cette conversation se dérègle : c'est le phénomène de *bufferbloat*, popularisé par Jim Gettys au début des années 2010, où l'on ajoute de la mémoire et où l'on dégrade l'expérience.

**La route est un accord.** Entre réseaux, le choix du chemin n'est pas seulement technique : il est commercial, politique, géographique. David Clark résumait ainsi, en 1992, l'esprit de la communauté qui fabrique ces protocoles : « nous rejetons les rois, les présidents et le vote ; nous croyons au consensus approximatif et au code qui tourne ». Ce n'est pas une description du routage, mais c'est une description fidèle du monde où le routage se décide.

**La trace est un témoignage.** Un `traceroute` n'est pas une photographie du chemin. C'est une reconstruction, obtenue en provoquant des messages d'erreur que certains routeurs envoient de mauvaise grâce, d'autres filtrent, d'autres délèguent. Les chemins aller et retour diffèrent, certains tronçons sont invisibles, une même adresse peut répondre depuis plusieurs continents. Il faut apprendre à lire ces documents comme un historien lit une source : avec intérêt, et avec méthode.

### À qui je m'adresse

J'ai écrit ce livre pour cinq profils de lecteurs que l'on rencontre souvent, et qui se reconnaîtront.

Le **développeur** qui voit des délais d'expiration, des relances et des erreurs de connexion dans ses journaux, et qui soupçonne que le problème n'est pas dans son code sans savoir où il est. Vous y trouverez de quoi lire correctement une latence, comprendre ce qu'un équilibreur de charge fait vraiment, et arrêter d'ajouter des temporisations au hasard.

L'**administrateur ou l'ingénieur d'exploitation débutant** qui doit répondre à la question la plus difficile du métier : « c'est le réseau ? ». Vous y trouverez une démarche de localisation, pas une liste de culpables.

L'**étudiant** qui connaît le nom des couches et le numéro des ports, mais à qui l'on n'a jamais raconté l'histoire complète. Les noms sans le récit s'oublient en trois semaines ; le récit, lui, sert de rangement durable.

L'**enseignant ou le formateur** qui cherche un fil conducteur pour un semestre. Le livre est construit pour être suivi dans l'ordre, et chaque partie peut aussi servir de module autonome.

Enfin, le **lecteur curieux** : journaliste, analyste, géographe des infrastructures, ou simplement quelqu'un qui en a assez d'entendre parler de souveraineté numérique, de câbles coupés et de nuages sans jamais voir la mécanique. Aucune compétence technique n'est requise pour ce lecteur-là, sinon l'acceptation de quelques calculs simples et de schémas.

Les prérequis sont volontairement bas : savoir utiliser un ordinateur, accepter de lire une adresse et une durée, ne pas fuir une division. Chaque sigle est développé à sa première apparition. Aucune programmation n'est nécessaire.

En revanche, ce livre n'est pas écrit pour l'expert qui cherche un réglage fin de politique de routage ou une référence protocolaire exhaustive. Il y trouvera peut-être un cadre pour expliquer son métier à d'autres, ce qui n'est pas rien, mais ce n'est pas son objet.

### Comment lire ce livre

La lecture linéaire suit le voyage d'une requête : c'est le chemin que je recommande pour une première traversée. Les cinq parties sont cependant conçues pour être abordées séparément. Les parties I et II forment le socle : sans elles, le reste flotte. La partie III s'adresse à qui veut comprendre les performances. La partie IV à qui veut comprendre pourquoi le chemin passe par là plutôt qu'ailleurs. La partie V à qui veut voir le monde physique et apprendre à lire les preuves.

Je vous encourage à lire avec un terminal ouvert. Quelques outils suffisent : `ping`, `traceroute` ou `mtr`, `dig`, un navigateur avec son panneau réseau, un analyseur de captures. Trois règles de prudence, toutefois. Mesurez d'abord ce qui vous appartient : votre machine, votre réseau local, un service que vous exploitez. N'interrogez pas en masse des infrastructures qui ne sont pas les vôtres ; la curiosité n'est pas une autorisation. Et gardez à l'esprit qu'une mesure isolée ne prouve presque rien : ce qui informe, c'est la répétition, la comparaison et le contraste.

Un dernier conseil de méthode. Quand un chapitre vous donne une explication, demandez-vous immédiatement : *qu'est-ce que je devrais observer si c'était vrai, et qu'est-ce que je devrais observer si c'était faux ?* Cette question, plus que n'importe quel schéma, est ce que j'espère vous laisser.

### Le plan

**Partie I — Le poste et la naissance du paquet.**Nous partons du geste. *Le clic comme événement physique* (chapitre 1) suit le trajet d'une intention jusqu'à la trame : périphérique, mémoire, pile logicielle, signal. *Adresses locales et premier saut* (chapitre 2) explique comment une machine apprend qui elle est, qui sont ses voisines, et à qui confier ce qui sort d'ici. *Commutation de paquets : pourquoi rien n'est réservé* (chapitre 3) expose le pari fondateur : découper, envoyer, partager, sans garantir de place. *Le temps avant le mouvement* (chapitre 4) décompose la latence en ses causes, et montre pourquoi un lien « plus rapide » ne rend pas toujours une page plus vive. *La panne au premier mètre* (chapitre 5) descend au niveau du câble, du duplex, de la taille maximale des trames : les incidents les plus bêtes et les plus fréquents.

**Partie II — Noms, adresses et portes de sortie.** *Le nom n'est pas l'adresse* (chapitre 6) sépare ce que nous lisons de ce que le réseau utilise. *La résolution comme traversée* (chapitre 7) suit une question DNS de bout en bout, avec ses délégations, ses caches et ses durées de validité. *Quand le nom change de route* (chapitre 8) montre comment un même nom peut mener vers des destinations différentes selon le lieu, le moment ou l'état du service. *La porte de sortie* (chapitre 9) franchit la frontière du réseau local : traduction d'adresses, filtrage, IPv6, et ce que ces mécanismes coûtent. *La première milliseconde du serveur* (chapitre 10) entre enfin dans la machine distante : files d'acceptation, établissement de connexion, négociation cryptographique, premiers octets.

**Partie III — Le système nerveux du chemin.** *La congestion n'est pas une panne* (chapitre 11) réhabilite un phénomène que l'on confond toujours avec une défaillance : la saturation est un état de fonctionnement, pas une erreur. *La politesse des débits* (chapitre 12) explique comment des flux qui ne se connaissent pas se partagent un lien, et pourquoi cette politesse est fragile. *Le débit utile et la bande passante réelle* (chapitre 13) distingue ce qu'on achète, ce qu'on transporte et ce qu'on reçoit vraiment. *Mesurer sans piéger* (chapitre 14) est un chapitre de méthode : latence, gigue, pertes, et les façons dont nos outils nous mentent. *La carte des goulots* (chapitre 15) rassemble le tout en une démarche de localisation.

**Partie IV — Frontières, autonomie et proximité.** *Réseaux autonomes : la route comme accord* (chapitre 16) présente les acteurs réels du routage mondial. *Le langage des frontières* (chapitre 17) explique comment ils s'annoncent mutuellement leurs destinations. *La panne entre réseaux* (chapitre 18) raconte les fuites, les détournements, les filtrages et leurs remèdes. *Le cache comme raccourci géographique* (chapitre 19) montre comment on rapproche le contenu plutôt que d'accélérer la lumière. *Répartir la charge sans effacer la route* (chapitre 20) examine ce que la distribution et l'anycast font au chemin, et ce qu'ils rendent invisible.

**Partie V — Le monde physique et la vérité des traces.** *La fibre et le câble sous-marin* (chapitre 21) descend au fond de l'eau : plusieurs centaines de câbles y portent l'essentiel du trafic intercontinental, avec des points de concentration que rien ne remplace vite. *Le dernier kilomètre et l'accès local* (chapitre 22) remonte chez vous, là où se joue une part disproportionnée de l'expérience. *Quand tout vacille* (chapitre 23) parle de redondance, de navires câbliers, de semaines de réparation et de ce que les incidents apprennent. *La requête racontée par ses traces* (chapitre 24) referme le livre en reconstituant, preuves en main, la seconde du début — avec ses zones d'ombre assumées.

### Ce que ce livre propose, sans garantie

À la fin de ce parcours, vous ne verrez pas les câbles. Personne ne les voit. Vous ne connaîtrez pas non plus la carte, puisqu'elle n'existe pas : il n'y a pas de fichier quelque part qui décrirait le trajet de votre requête, et cette absence est la condition même du fonctionnement de l'ensemble.

Ce que vous pourrez avoir, si vous faites le chemin avec un peu d'attention et quelques mesures de votre côté, c'est une discipline : situer l'étape, nommer le décideur, identifier l'information sur laquelle il décide, puis chercher la trace qui confirmerait ou contredirait votre hypothèse. C'est peu spectaculaire. C'est aussi, à ma connaissance, la seule approche qui tienne quand le réseau change sous vos pieds — et il change sous vos pieds.

La prochaine fois que vous appuierez sur Entrée, la seconde sera la même. Mais vous saurez quelles questions lui poser.