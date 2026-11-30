## Introduction — La peau du pivot

### Le moment où le mécanisme devient visible

Il y a un instant, dans la lecture d'une machine, où l'on cesse de voir des pièces pour voir un mouvement. Un coude de robot se replie, une tête de caméra bascule, un volet articulé se referme, et ce que l'œil retient n'est pas l'axe, ni la vis de réglage, ni le roulement : c'est la continuité — ou la rupture — de la surface qui les enveloppe. Tant que cette surface reste propre, le mouvement paraît naturel. Dès qu'elle se plisse mal, se tend jusqu'à blanchir, laisse un jour par lequel on aperçoit un câble, l'illusion se fissure et la machine cesse d'être crédible exactement là où elle devait l'être le plus.

Cette surface, je l'appelle une peau. Non pas une décoration rapportée en fin de projet, mais une pièce à part entière du dispositif : souple, épaisse, coupée selon un patron, posée avec un sens, et appelée à vivre avec la même amplitude que la liaison qu'elle recouvre. La peau est le lieu où la mécanique rigide rencontre la matière molle. Elle n'ajoute pas de degré de liberté, mais elle a une longueur, un rayon, une densité et une tolérance. Elle travaille même quand elle semble immobile.

Le titre de ce livre dit l'essentiel : *La peau du pivot*. Le pivot, c'est la liaison la plus sobre qu'on puisse imaginer — un axe, une rotation, un seul degré de liberté. La peau, c'est tout ce qu'il faut inventer pour que ce geste simple reste lisible, protégé, habillé, et parfois délibérément dissimulé. Le sous-titre précise le programme : patronage et rembourrage des liaisons à axe unique, éventails, écailles et soufflets pour robots et machines fictifs. Nous allons donc couper des patrons, donner du volume, et vérifier que le tout survit au mouvement.

### Ce que ce livre appelle une peau

Je nomme « peau » tout assemblage de surfaces souples rapporté autour d'une liaison pour en assurer la continuité visuelle, la protection, le rembourrage ou la dissimulation partielle. Cette définition est volontairement large, parce que les objets qu'elle recouvre sont nombreux : une bande de mousse collée sur un coude, un soufflet en annes, un éventail de cuir cousu en secteurs, une rangée d'écailles qui se recouvrent, une poche de textile enduit tendue entre deux colliers.

Deux verbes reviennent sans cesse dans ces pages et il faut les séparer dès maintenant. Le **patronage**, c'est l'opération qui transforme une surface voulue — cylindre, portion de tore, secteur d'éventail — en une pièce plane que l'on peut tracer, découper et assembler. Le **rembourrage**, c'est l'opération qui donne à cette pièce une épaisseur, une densité et un comportement au pli : on cloisonne, on transfère du volume, on choisit où la matière doit rester ferme et où elle doit céder. Un bon patron mal rembourré donne une peau qui tombe à plat ; un rembourrage généreux sur un mauvais patron donne une peau qui se coince. Les deux gestes se corrigent mutuellement, et c'est précisément leur dialogue qui fait l'objet de ce livre.

La peau n'est pas non plus un smoothie destiné à masquer une maladresse de conception. Elle peut l'être, bien sûr — les machines fictiques se permettent toutes les licences poétiques — mais elle gagne beaucoup à être pensée en même temps que l'axe, l'amplitude et les volumes voisins. Une peau dessinée après coup ressemble souvent à un pansement ; une peau pensée avec la liaison ressemble à une anatomie.

### Le problème posé par un seul axe

Un pivot, en première approche, ne présente aucune difficulté : deux solides, un axe commun, une rotation. Un point situé à la distance *r* de cet axe décrit un arc de longueur *rθ* quand la pièce tourne d'un angle *θ*. Cette formule, presque enfantine, contient pourtant toute la question. Si *r* est grand, l'arc est long ; si la peau est collée sur une zone éloignée de l'axe, elle doit accepter un déplacement important. Si elle est collée près de l'axe, elle travaille peu, mais elle risque de se retrouver prise entre deux pièces qui se rapprochent.

Dès que la liaison n'est pas parfaitement concentrique, la même peau voit deux destins opposés : le côté extérieur de la rotation doit s'allonger, le côté intérieur doit se raccourcir. Un rectangle de mousse posé à cheval sur un coude ne peut pas satisfaire les deux à la fois. Il lui arrive alors l'une de trois choses : il se plisse sur la face comprimée, il se met en tension sur la face étirée, ou il glisse sur l'une des deux surfaces pour répartir l'effort ailleurs. Ces trois comportements — **plier**, **étirer**, **glisser** — ne sont pas des défauts à éliminer systématiquement. Ce sont des réponses possibles, et le métier du patronage consiste à décider laquelle aura lieu, où, et dans quelle proportion.

J'ajoute un quatrième verbe, plus discret : **balayer**. Une peau ne subit pas seulement l'allongement ; elle change aussi d'orientation par rapport à l'observateur, elle expose une face puis l'autre, elle passe devant un volume qui devient libre et derrière un volume qui se referme. Ce balayage est souvent la clé d'un rendu convaincant : ce n'est pas parce qu'une peau s'étire peu qu'elle paraît immobile, mais parce qu'on n'a pas dessiné la façon dont elle tourne.

### Pourquoi les recettes toutes faites ne suffisent pas

On entend souvent des conseils brefs et généreux : « mets un soufflet », « laisse du mou », « prends du caoutchouc ». Ces conseils sont justes dans un certain domaine et deviennent faux dès qu'on en sort. Un soufflet calibré pour un petit débattement se déchire à grand angle. Un mou généreux sur un axe creux vient boucher le passage des câbles. Un caoutchouc souple mais non cloisonné s'affaisse sur lui-même au lieu de reprendre sa forme. Une peau copiée sur une machine réelle, sans comprendre pourquoi elle est ainsi faite, fonctionne par chance pendant quelques degrés puis se met à crowder au moment précis où l'on filme le plan qui compte.

Je ne crois pas qu'il existe un patron universel du coude de robot. Je crois qu'il existe une manière fiable de poser le problème, puis de le résoudre localement. C'est ce que ce livre essaie de transmettre : moins une collection de gabarits à recopier qu'une discipline de lecture. Les gabarits sont là, bien sûr — éventails, secteurs, portions de tore, écailles — mais toujours présentés comme des réponses à une question posée, jamais comme des réponses à priori.

Cette prudence vaut aussi pour les apparences. Une peau peut être techniquement correcte et visuellement fausse si elle ignore le langage de la machine qui la porte. Un robot massif ne supportera pas les mêmes plis qu'un instrument de précision ; une créature fictive ne se comportera pas comme une machine de chantier. Le patronage est donc autant une affaire de géométrie que de vraisemblance, et la vraisemblance s'obtient en observant comment la matière réagit, pas en ajoutant des détails décoratifs.

### La démarche en quatre gestes

Le livre est construit autour d'une suite de gestes que je répète, avec des variantes, d'un chapitre à l'autre : **lire**, **dessiner**, **rembourrer**, **vérifier**.

**Lire**, c'est refuser de couper tant qu'on n'a pas répondu à quelques questions simples. Où passe exactement l'axe ? Quelle est l'amplitude maximale, mesurée en degrés et non estimée à l'œil ? Quels volumes voisins entrent en conflit avec la peau ? Y a-t-il un passage de câbles, une vis, un doigt, une autre peau ? Quelle est la ligne neutre, c'est-à-dire la portion de la surface qui ne s'allonge ni ne se raccourcit ? On ne dessine pas une peau avant d'avoir écrit ces réponses, même sommairement.

**Dessiner**, c'est choisir la famille de patron. On développe un cylindre en rectangle, une portion de tore en secteur annulaire, un dôme en éventail de fuseaux. On décide où placer les fentes, les chevauchements, les coutures. On trace le sens de la matière, car une mousse, un textile enduit ou un élastomère ne se comportent pas de la même manière dans le sens de la trame et en travers. Le dessin n'est pas un portrait de la peau finie : c'est l'instruction de sa fabrication.

**Rembourrer**, c'est attribuer de l'épaisseur à ce dessin. On épaissit ici, on amincit là, on cloisonne pour transformer une compression en gonflement contrôlé, on ménage des fuseaux pour guider le pli. Un rembourrage réussi ne supprime pas le mouvement, il l'oriente. C'est souvent à ce stade qu'une peau cesse d'être un ruban et devient un organe.

**Vérifier**, enfin, c'est confronter la peau au mouvement réel, à petite échelle, avec des repères tracés au feutre et un protocole simple. On observe, on note, on corrige. Je ne promets pas que la première version sera la bonne ; je considère même que ce serait suspect. La vérification n'est pas une formalité finale, c'est une source d'information au même titre que le calcul initial.

### Le fil conducteur : la fiche de peau

Pour que ces quatre gestes ne restent pas des slogans, je propose un objet concret que j'appelle la **fiche de peau**. C'est un cadre de travail, pas un formulaire administratif. On y consigne l'identifiant de la liaison, le type d'axe, le débattement angulaire, les rayons concernés, la longueur neutre retenue, le budget d'allongement accepté, le mode de compensation choisi — pli, étirement ou glissement —, la matière et son épaisseur, le sens de pose, les repères, les tolérances et le protocole d'essai.

La fiche a deux vertus. Elle empêche d'oublier un paramètre au moment où l'on s'enthousiasme pour un patron séduisant, et elle rend les essais comparables : quand une version échoue, on sait exactement quelle ligne modifier. Le chapitre 5 lui est consacré, mais elle accompagne en fait tout l'ouvrage. Chaque chapitre suivant vient remplir une ou plusieurs lignes de cette fiche, comme on complète une carte au fur et à mesure d'un voyage. À la fin, vous n'aurez pas seulement appris à faire un soufflet : vous aurez une manière de documenter n'importe quelle peau, y compris celle que vous inventerez après avoir refermé le livre.

Le format est volontairement simple : une fiche écrite à la main, sur papier, suffit. Je me méfie des outils qui donnent l'illusion de la précision sans rien dire du comportement de la matière. Un angle noté au degré près ne vaut rien si l'on n'a pas noté où se trouve la ligne neutre ; un rayon parfaitement calculé ne compense pas un sens de pliage ignoré.

### À qui s'adresse ce livre

J'ai écrit ce livre pour les personnes qui construisent ou imaginent des machines articulées et qui en sont venues à se demander ce qui se passe sous la carrosserie. Cela inclut les créateurs de robots fictifs, les concepteurs d'accessoires et de prothèses d'aspect, les plasticiens du spectacle et du cosplay, les illustrateurs et concept artists qui veulent dessiner des articulations crédibles plutôt que des tubes lisses, les maquettistes, les enseignants de design, mais aussi les bricoleurs curieux qui travaillent la mousse, le cuir, le néoprène ou le textile enduit et qui en ont assez de voir leurs cobantes se déchirer au bout de trois manipulations.

Aucune formation d'ingénieur n'est nécessaire. Un peu de trigonométrie suffit, et elle est réintroduite au fil des chapitres quand elle sert vraiment ; les arcs et les secteurs sont expliqués par le dessin avant d'être écrits en formules. Le matériel de base est modeste : papier, crayon, compas, règle, ciseaux, un peu de mousse et de quoi la fixer. Les machines décrites sont fictives, ce qui n'interdit pas l'observation de machines réelles — au contraire, regarder comment une gaine de câble ou un soufflet de protection se comporte est l'un des meilleurs exercices qui soient.

Ce livre ne s'adresse pas à celui qui cherche une liaison certifiée pour un dispositif industriel critique. Il ne remplace pas un calcul de résistance, une norme de sécurité ou un essai de fatigue en laboratoire. Il s'adresse à celui qui veut comprendre, fabriquer, raconter et montrer. Le mot « fictifs » dans le sous-titre n'est pas une restriction timide : c'est une invitation à revendiquer la liberté du récit tout en garder honnêteté de la matière.

### Ce que je ne promets pas

Je préfère le dire tôt. Ce livre ne promet pas de rendement garanti, ni un succès assuré, ni une solidité industrielle. Il ne promet pas non plus que vos peaux ressembleront à celles d'une machine célèbre après deux pages de lecture. Il promet quelque chose de plus modeste et, je l'espère, de plus utile : une méthode pour réduire les surprises désagréables, les remplacer par des surprises compréhensibles, et transformer chaque échec de prototype en information exploitable.

Le chapitre 22 portera explicitement le nom de « protocoles sans garantie ». Ce n'est pas une coquetterie. Un essai de mouvement bien mené ne certifie rien ; il raconte ce qui s'est passé dans telles conditions, avec telle matière et tel patron. C'est déjà beaucoup. La suite du travail consiste à lire ce récit sans se raconter d'histoire.

### Le vocabulaire minimal avant de commencer

Quelques mots reviendront si souvent qu'il vaut mieux les poser ici, sans prétendre épuiser leur sens. Le **pivot** est la liaison qui autorise une rotation autour d'un axe unique. Le **débattement** est l'amplitude de cette rotation, entre deux positions extrêmes. La **ligne neutre** est la partie de la peau dont la longueur ne change pas pendant le mouvement ; elle sert de référence pour tous les calculs d'allongement. Le **budget d'allongement** est la quantité d'étirement que l'on accepte de demander à la matière, exprimée en pourcentage ou en millimètres sur une longueur donnée.

Une **développée** est la surface plane obtenue en déroulant une surface courbe sans la déformer : un cylindre se développe en rectangle, un cône en secteur circulaire, une portion de tore en secteur annulaire approché. Un **secteur** est une portion délimitée par deux rayons ; assemblés en nombre, les secteurs forment un **éventail**. Une **écaille** est un élément mince, le plus souvent en recouvrement partiel, qui glisse sur son voisin au lieu de se déformer. Un **soufflet** est une peau plissée, dont les plis circonférentiels ou transversaux absorbent le raccourcissement. Le **cloisonnement** est la découpe interne d'un rembourrage en cellules, pour empêcher la mousse de fuir latéralement. Un **fuseau** est une zone fuselée, plus épaisse au centre, qui guide un pli au lieu de le laisser errer. Une **fente** est une coupure ménagée dans le patron ; un **chevauchement** est la bande de matière laissée au-delà de la ligne de coupe pour permettre l'assemblage ou le glissement. Enfin, un **repère** est une marque volontaire, et une **tolérance** est l'écart que l'on juge acceptable sans que la peau cesse de fonctionner.

Ces mots ne sont pas un jargon destiné à impressionner. Ils existent parce qu'une phrase comme « la petite bande du milieu qui ne bouge pas » devient vite imprécise quand on travaille à trois axes et deux épaisseurs. Les nommer, c'est déjà commencer à les maîtriser.

### Annonce du plan : les fondations et le pivot simple

La première partie, **Fondations : lire la liaison avant de couper la peau**, pose les outils de lecture. Le chapitre 1 s'attache à lire une liaison pivot avant de dessiner quoi que ce soit : axes, débattements, volumes, lignes neutres. Le chapitre 2 fait de la peau une surface dynamique et distingue balayage, étirement, compression et glissement. Le chapitre 3 donne le vocabulaire du patronage — cylindres, tores et développées — avec les tracés qui vont avec. Le chapitre 4 compare mousses, élastomères et textiles enduits, et explique pourquoi l'épaisseur compte autant que la souplesse. Le chapitre 5 enfin met en forme la fiche de peau et propose une méthode de vérification. À la sortie de cette partie, vous saurez poser un problème avant de chercher une solution.

La deuxième partie, **Le pivot simple : axes nus, axes creux et peaux opposées**, entre dans le vif du sujet. Le chapitre 6 traite du petit débattement : peau tendue, plis maîtrisés, cas où il suffit de bien placer le mou. Le chapitre 7 passe au grand débattement et à la question du glissement. Le chapitre 8 aborde l'axe creux et le passage des câbles, ce voisin encombrant qui change tout. Le chapitre 9 oppose peau extérieure qui s'étire et peau intérieure qui se plisse. Le chapitre 10 introduit le rembourrage en secteurs, le cloisonnement et le transfert de volume. Le chapitre 11 ferme la partie avec les écailles qui glissent l'une sur l'autre.

### Annonce du plan : surfaces composées, patrons avancés et mise en livre

La troisième partie, **Pivots en série et surfaces composées**, change d'échelle. Le chapitre 12 examine deux pivots en série à axes parallèles avec une peau continue ; le chapitre 13 passe aux axes perpendiculaires et à la torsion apparente ; le chapitre 14 s'intéresse au segment intermédiaire, à sa longueur, à son rayon et au budget d'allongement qu'il impose ; le chapitre 15 construit le soufflet torique à plis circonférentiels ; le chapitre 16 empile les soufflets et les peaux à deux étages. C'est là que la peau cesse d'être un manchon pour devenir un système.

La quatrième partie, **Rembourrage sur mesure et patrons avancés**, affine le geste. Le chapitre 17 travaille l'épaisseur variable, la densité, le cloisonnement et les fuseaux. Le chapitre 18 développé l'éventail avancé : secteurs, fentes et chevauchements. Le chapitre 19 revient aux portions de tore et de cylindre avec plus de précision. Le chapitre 20 combine écailles, soufflets et secteurs sur une même liaison. Le chapitre 21 s'occupe de ce qui rend un patron lisible : repères, sens et tolérances. Un patron illisible est un patron faux, même s'il est géométriquement juste.

La cinquième partie, **De la maquette au livre : essais, études de cas et écriture**, ramène le travail à terre. Le chapitre 22 propose des essais de mouvement et des protocoles sans garantie. Le chapitre 23 présente trois études de cas complètes de machines fictives, avec leur fiche de peau, leurs patrons et leurs corrections. Le chapitre 24, enfin, s'intéresse à l'écriture et à l'illustration : comment transformer un chapitre en un texte de 3 500 mots qui donne envie de couper, de coudre et de faire tourner.

### Comment utiliser ce livre

Vous pouvez le lire d'une traite, de la première à la dernière page, et c'est la façon dont je l'ai conçu. Vous pouvez aussi l'ouvrir par le problème qui vous occupe : votre peau se plisse à l'intérieur, allez au chapitre 9 ; votre axe est traversé par un câble, allez au chapitre 8 ; deux articulations se suivent, allez au chapitre 12. Les renvois sont pensés pour cela. Dans tous les cas, gardez un carnet à côté de vous. Les patrons se comprennent mieux quand on les retrace soi-même que quand on les regarde imprimés, et une fiche de peau remplie à la main reste plus memorable qu'une page photographiée.

Je suggère aussi de dessiner avant de lire la solution. Quand un chapitre annonce un éventail, essayez d'en tracer un vous-même, même maladroitement, puis comparez. L'écart entre votre premier geste et le patron proposé est souvent plus instructif que le patron lui-même : il montre quel paramètre vous avez ignoré, et c'est exactement ce paramètre que le chapitre va vous aider à nommer.

### Dernier mot : l'honnêteté du mouvement

Une peau réussie ne se remarque pas. Elle accompagne le coude, le poignet, la charnière, et disparaît derrière l'évidence du geste. C'est un paradoxe agréable : tout le travail de patronage et de rembourrage vise à rendre invisible une pièce qui, sans lui, attirerait immédiatement l'œil par ses plis maladroits. J'ai voulu écrire un livre qui rende cette invisibilité méritée, c'est-à-dire construite, vérifiée et racontée.

Nous commencerons donc par le geste le plus simple et le plus facile à sauter : lire une liaison pivot avant de dessiner une peau. C'est le sujet du premier chapitre, et ce sera la condition de tous les autres.