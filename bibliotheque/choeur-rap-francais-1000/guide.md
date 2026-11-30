## 1. Utiliser une fiche du recueil dans Suno

Chaque fiche du recueil est pensée pour être collée直接ement dans Suno sans réécriture. Elle contient cinq éléments : un titre de travail, un **prompt de style**, un tempo ressenti, un bloc de **paroles balisées**, et une courte **note de prononciation** pour les mots qui posent problème. Le geste de base est simple : ouvrez Suno, choisissez le mode **Custom** (et non « Describe », qui laisse le modèle inventer vos paroles), collez le prompt de style dans le champ **Style of Music**, collez le bloc de paroles dans le champ **Lyrics**, donnez un nom au morceau, puis lancez la génération.

Le champ **Style of Music** décrit le son, pas l’histoire. C’est là qu’on indique le genre, le tempo, la batterie, les basses, le traitement de la voix, l’énergie et la langue. Le champ **Lyrics**, lui, ne contient que les paroles et les balises de structure. N’y mettez pas « fais-moi une voix grave » : passez cette consigne dans le style. En revanche, c’est dans les paroles que vous glisserez les corrections de prononciation, parce qu’elles agissent directement sur ce qui est chanté.

Les balises vont seules sur leur ligne, entre crochets. Suno reconnaît très bien les termes anglais ; pour rester lisible en français, on peut les faire suivre d’une précision : `[Verse 1 — parlé]`, `[Chorus]`, `[Bridge]`, `[Ad-lib: ouais, ouais]`, `[Instrumental]`, `[Outro]`. Évitez les balises trop longues et les instructions contradictoires empilées : deux à quatre mots suffisent. Selon la version de l’outil, le compteur de caractères du champ Style tourne autour de quelques centaines de signes et celui des paroles autour de quelques milliers ; regardez toujours le compteur affiché plutôt que de supposer une limite fixe.

Voici six prompts de style prêts à coller, écrits sans nom d’artiste et sans imitation de voix existante.

**Boom bap** — `French rap, boom bap, 92 BPM, kick sec, caisse claire poussiéreuse, sample de piano jazz loopé, scratch très discret, voix masculine posée, flow articulé, parlé-chanté, argot parisien léger, ambiance fin de soirée, mixage sec, pas d’auto-tune.`

**Trap** — `French trap, 142 BPM en ressenti demi-temps 71, 808 glissés, hi-hats roulés, notes négatives, saturation douce, voix tendue, couplets rapides, refrain chanté, reverb courte, slang contemporain sans excès, énergie froide.`

**Drill** — `Drill francophone, 144 BPM, batterie tendue, 808 longs, hats syncopés, basse glissando, voix grave, flow détaché, tons secs, ad-libs espacés, argot de rue mesuré, mixage claustrophobe.`

**Rap conscient** — `Rap conscient français, 90 BPM, boom bap épuré, piano mineur, contrebasse, voix chaleureuse, diction claire, ton réflexif, verlan discret, ambiance documentaire, pas d’auto-tune.`

**Cloud rap** — `Cloud rap français, 74 BPM, pads flous, guitare noyée, 808 douces, reverb longue, voix en apesanteur, refrain semi-chanté, couplets susurrés, mélancolie, argot tendre.`

**Afro-trap** — `Afro-trap francophone, 108 BPM, percussions afro, 808 ronds, guitare sèche en boucle, voix chaude, couplets en français, refrain court et dansant, énergie solaire, verlan léger.`

Un extrait de paroles balisées donne ceci :

```text
[Intro — instrumental]

[Verse 1 — parlé]
J’te di tout cru, pas d’filtre, pas d’pose,
Le bitume me parle, je lui réponds en prose.
J’ai d’la rue dans l’dos, d’la lumière en travers,
Téma comment j’tiens, même quand l’chronomètre me serre.

[Chorus]
Téma, téma, la ville me tient,
Elle me dit « reste », je lui dis « reviens ».
Meuf, keuf, même bruit, même chemin,
On court après l’heure, on l’attrape en fin.

[Ad-lib: ouais, ouais]

[Bridge — spoken]
En vrai, j’ai juste envie qu’on m’écoute jusqu’au bout…

[Chorus]
Téma, téma, la ville me tient,
Elle me dit « reste », je lui dis « reviens ».

[Outro — fade]
```

Deux réflexes font gagner beaucoup de temps. D’abord, gardez le même prompt de style pour toute une série de morceaux : c’est ce qui donne une cohérence d’album. Ensuite, quand un passage sonne faux, ne réécrivez pas toute la fiche : régénérez en changeant un seul paramètre à la fois. Utilisez aussi la fonction **Extend** pour prolonger un couplet qui fonctionne plutôt que de relancer la chanson entière. Notez enfin, sur la fiche, la version du modèle et l’heure de génération : les résultats varient d’une version à l’autre, et un bon couplet perdu est difficile à retrouver.

## 2. Pourquoi l’API aide à obtenir une belle prononciation

Le générateur ne lit pas vos paroles comme un humain : il les convertit en sons à partir de la graphie. Or le français écrit est trompeur. Une même lettre donne plusieurs sons (`x` dans *deux*, *six*, *dix*), et plusieurs lettres donnent un seul son (`eau`, `ain`, `gn`, `ph`). Ajoutez à cela l’argot et le verlan, dont l’orthographe fluctue, et vous obtenez des contresens amusants : un `meuf` chanté comme « mef », un `téma` coupé en « té-ma-a », un `caillera` transformé en « ka-y-lè-ra ».

L’**alphabet phonétique international (API)** résout ce problème parce qu’un symbole API correspond à un son unique, toujours le même. Indiquer `/mœf/` ne laisse aucune hésitation : c’est le « eu » de *peur*, suivi d’un `f`. L’astuce consiste à traduire cette cible en une **graphie de repli** que le générateur lira correctement, puis à la coller dans les paroles ou à la mentionner dans le champ Style.

Deux méthodes coexistent et se combinent. La première consiste à ajouter une ligne de consigne en fin de prompt de style : `prononciation ciblée : meuf = mœf, keuf = kœf, téma = té-ma, caillera = ka-y-ra, chelou = ch’lou`. La seconde, plus fiable, remplace directement le mot dans les paroles par sa graphie de repli. On écrit `mœf` ou `meuhf` au lieu de `meuf` si le `eu` est mal chanté ; on écrit `té-ma` avec un trait d’union pour imposer deux temps ; on écrit `ka-y-ra` pour éviter le `ll` qui fait entendre un `l` parasite. Le trait d’union est l’outil le plus simple : il force la coupe syllabique exacte au même endroit que votre flow.

| Mot écrit | Ce qu’on entend parfois | Cible API | Graphie de repli à coller |
|---|---|---|---|
| meuf | « mef » | /mœf/ | `mœf`, `meuhf` |
| keuf | « kef » | /kœf/ | `kœf`, `keuhf` |
| ouf | « ouf » trop long | /uf/ | `ouff` |
| téma | « té-ma-a » | /te.ma/ | `té-ma` |
| chelou | « che-lou » en trois temps | /ʃə.lu/ | `ch’lou`, `ché-lou` |
| caillera | « ka-y-lè-ra » | /ka.jʁa/ | `ka-y-ra` |
| fils | « fil » | /fis/ | `fiss` |
| août | « a-ou » | /u/ | `ou` |
| temps | « tenne » | /tɑ̃/ | `tan` |
| aujourd’hui | « a-jour-d-hui » | /o.ʒuʁ.dɥi/ | `o-jour-dui` |

Le protocole de correction tient en cinq gestes. **Un**, repérez la syllabe fautive à l’écoute, pas à la lecture. **Deux**, isolez le son : est-ce la voyelle qui est fausse, la consonne, ou le nombre de temps ? **Trois**, cherchez le symbole API correspondant dans la section suivante. **Quatre**, choisissez la graphie de repli la plus courte possible. **Cinq**, relancez une génération avec un couplet court contenant uniquement le mot corrigé, puis réintégrez la version retenue dans la fiche complète.

Trois pièges reviennent souvent. Le `e` muet (/ə/) disparaît à l’oral devant une voyelle : écrivez `j’te di`, `j’l’ai`, `t’as` plutôt que `je te dis`, `je l’ai`, `tu as`. Vous gagnez une syllabe et vous évitez un « je-te-di » trop littéraire. Les liaisons, elles, doivent au contraire être entendues : `les amis` se prononce /le.z‿a.mi/, `et alors` /e.t‿a.lɔʁ/. Si le modèle fait un trou entre les mots, soudez-les par un trait d’union (`les-z-amis`) le temps d’un essai. Enfin, n’écrivez jamais l’API brute dans le corps du couplet — `/ʁə.bø/` au milieu d’une rime casse le flow. Servez-vous-en pour choisir une graphie lisible, pas comme texte chanté.

Corrigez deux à quatre mots par chanson, pas davantage. Une fiche truffée de `mœf`, `té-ma`, `ka-y-ra` devient illisible pour le modèle et le résultat perd en naturel. Mieux vaut une prononciation imparfaite sur un mot secondaire qu’un couplet entier qui sonne comme un exercice de phonétique.

## 3. Les sons propres au français parlé d’aujourd’hui

Cette section est votre boîte à outils. Pour chaque entrée : le **symbole API**, un **exemple** tiré du registre contemporain, et un **équivalent approché** en français courant pour vous représenter le son sans lire le symbole.

**/y/** — *tu, du, rue, sûr*. « C’est du lourd, tu kiffes. » /sɛ dy luʁ/. Équivalent approché : ni le « ou » ni le « i » ; gardez les lèvres rondes comme pour « ou », mais placez la langue haute comme pour « i ». C’est le son qui fait immédiatement français.

**/ø/** — *peu, deux, bleu, jeu*. « Un peu, deux fois, c'est le jeu. » /ʒø/. Équivalent approché : le « eu » de *peu*, avec les lèvres un peu plus serrées que pour *peur*. C’est la voyelle de *jeu* et de *deux*.

**/œ/** — *peur, cœur, meuf, keuf*. « Ma meuf, mon keuf, même combat. » /mœf/, /kœf/. Équivalent approché : le « eu » de *peur*, bouche plus ouverte que pour /ø/. Si votre `meuf` sonne comme « mef », c’est ce symbole qu’il faut viser.

**/ɑ̃/** — *temps, grand, pan, bang*. « Y’a du temps, y’a du bang. » /tɑ̃/, /bɑ̃/. Équivalent approché : le « an » de *temps*, nasal, sans jamais articuler le `n` à la fin. Le `n` appartient au nez, pas à la langue.

**/ɛ̃/** — *vin, pain, rien, tain*. « Rien à téma, rien à redire. » /ʁjɛ̃/. Équivalent approché : le « in » de *vin*, langue plus en avant que pour /ɑ̃/. Dans *rien*, on entend /ʁjɛ̃/ en une seule syllabe.

**/ɔ̃/** — *bon, mon, compte, rond*. « Compte pas dessus, c’est bon. » /kɔ̃t/, /bɔ̃/. Équivalent approché : le « on » de *bon*, lèvres rondes et son nasal. Attention au piège `compte` : on entend /kɔ̃t/, pas « kompt ».

**/œ̃/ ~ /ɛ̃/** — *un, brun, parfum*. « Un parfum, un matin brun. » /œ̃/. Équivalent approché : le « un » de *brun*. Aujourd’hui, beaucoup de locuteurs le confondent avec /ɛ̃/ ; les deux sont acceptables, mais choisissez-en un seul par chanson pour rester cohérent.

**/ɥ/** — *huit, nuit, lui, suit*. « Huit heures, la nuit le suit. » /ɥit/, /nɥi/. Équivalent approché : un tout petit « u » lancé comme un glissement, exactement au début de *huit*. Il ne forme pas une syllabe : il s’accole à la voyelle suivante.

**/ʁ/** — *rue, rime, rire, caillera*. « Caillera, rue, rime, même combat. » /ka.jʁa/. Équivalent approché : le « r » de gorge, uvulaire, pas le « r » roulé. C’est une signature du français parlé ; un `r` trop antérieur fait tout de suite « étranger ».

**/ʃ/** — *chat, chou, chelou, chose*. « C’est chelou, mais c’est nous. » /ʃə.lu/. Équivalent approché : le « ch » de *chat*. Dans *chelou*, le premier /ə/ est très court, presque avalé.

**/ʒ/** — *jour, journée, page, plaisir*. « Jour après jour, page après page. » /ʒuʁ/. Équivalent approché : le « j » de *jour*, identique au « s » de *plaisir*. Ce n’est pas le « j » anglais.

**/ə/** — *je, le, de, que*, première syllabe de *chelou*. « J’te di, j’te crois, j’te suis. » /ʒt/. Équivalent approché : un « e » minuscule, à peine esquissé. C’est le son que le rap parlé supprime le plus souvent ; l’apostrophe est votre meilleure alliée.

**/e/ et /ɛ/** — *été* contre *père*, *téma*. « Téma, téma, c’est pas l’été. » /te.ma/. Équivalent approché : /e/ est le « é » fermé de *été*, /ɛ/ est le « è » ouvert de *père*. Confondre les deux change la couleur d’une rime.

**/o/ et /ɔ/** — *eau, aussi* contre *port, sol*. « L’eau, le port, le même décor. » /o/, /ɔ/. Équivalent approché : /o/ a les lèvres serrées comme dans *eau*, /ɔ/ est plus ouvert comme dans *port*. Le `o` de *port* n’est pas celui de *pot*.

**/wa/** — *moi, toi, quoi, voie*. « Moi, quoi, j’suis là. » /mwa/, /kwa/. Équivalent approché : un « oua » très rapide, en une syllabe. À l’oral détendu, *moi* devient souvent /mo/ : écrivez `mo` si vous voulez cette couleur.

**/ɥi/** — *huit, suis, aujourd’hui, conduit*. « Aujourd’hui, j’suis là. » /o.ʒuʁ.dɥi/, /sɥi/. Équivalent approché : le « ui » de *huit*, avec le petit /ɥ/ au départ. Le générateur le rate souvent en prononçant « u-i » en deux temps ; le trait d’union dans `o-jour-dui` aide.

**/aj/, /ɛj/, /œj/, /uj/** — *travail, soleil, feuille, rouille*. « Le taf, le soleil, la feuille. » /tʁa.vaj/, /sɔ.lɛj/, /fœj/. Équivalent approché : une voyelle suivie d’un « i » glissé, comme dans *taille*, *eil*, *euil*, *ouille*. Ces groupes comptent pour une seule syllabe.

**/ɲ/** — *agneau, gagner, mignon, mignonne*. « Mignon, mignonne, même signature. » /mi.ɲɔ̃/. Équivalent approché : le « gn » de *agneau*. Ce n’est jamais `n` puis `i` : écrivez `gn` et non `ni` si vous voulez le bon son.

**/z‿/** — liaison après *les, des, mes, vos*. « Les amis, les ampoules. » /le.z‿a.mi/, /le.z‿ɑ̃.pul/. Équivalent approché : le `s` final devient un « z » qui s’accroche à la voyelle suivante. Sans cette liaison, le couplet sonne haché.

**/t‿/ et /n‿/** — liaison après *et, un, en*. « Et alors, un ami, en avance. » /e.t‿a.lɔʁ/, /œ̃.n‿a.mi/. Équivalent approché : un petit `t` ou `n` qui sert de pont entre deux mots. C’est ce qui rend un flow fluide sans effort apparent.

**/ks/, /gz/ et les pièges `th`, `ph`, `x`** — *six, dix, deux, thé, photo*. « Six minutes, dix thés, deux photos. » /sis/, /dis/, /dø/, /te/, /fo.to/. Équivalent approché : le `x` final se lit souvent /s/, `th` se lit /t/, `ph` se lit /f/. Si un mot résiste, réécrivez-le avec la lettre du son plutôt que celle de l’orthographe.

**/ʁə.lu/ et /ʃə.lu/** — *relou, chelou*. « Relou, chelou, même mécanique. » /ʁə.lu/, /ʃə.lu/. Équivalent approché : un /ə/ très court, presque avalé, puis un « ou » franc. Ces deux mots de verlan (de *lourd* et *louche*) se coupent toujours en deux syllabes : écrivez `re-lou` avec un trait d’union si le générateur les écrase.

Un dernier mot sur le dosage. Un couplet de seize mesures avec un `meuf`, un `téma` et un `chelou` suffit à installer le registre. Huit mots d’argot sur seize lignes donnent l’impression d’un catalogue et affaiblissent l’émotion. Préférez un mot précis, bien placé en fin de rime, à une accumulation en début de ligne. L’argot sert le propos ; il ne le remplace pas.

## 4. Conseils de tempo, de structure et de refrain

Le tempo est le premier levier. Comptez **85–98 BPM** pour le boom bap et le rap conscient, **130–150 BPM** pour la trap et la drill, **60–85 BPM** pour le cloud rap, **100–120 BPM** pour l’afro-trap. La nuance importante : la trap et la drill se pensent souvent en **demi-temps**. Un morceau affiché à 142 BPM peut très bien rouler à 71 ressentis, avec la caisse claire sur le troisième temps. Écrivez-le explicitement dans le style : `142 BPM, ressenti demi-temps 71`. Sans cette précision, Suno peut produire un beat deux fois plus rapide que celui que vous entendiez dans votre tête.

La structure standard qui fonctionne le mieux en génération tient en sept blocs : `[Intro]`, `[Verse 1]`, `[Chorus]`, `[Verse 2]`, `[Chorus]`, `[Bridge]`, `[Outro]`. L’intro fait quatre à huit mesures, parfois instrumentale pour installer l’ambiance. Chaque couplet tient entre huit et seize lignes : au-delà, l’attention du modèle et celle de l’auditeur s’essoufflent. Le pont peut être parlé, chuchoté, ou réduit à une seule phrase répétée. Terminez par un `[Outro]` plutôt que par une coupure sèche, surtout en cloud rap où la reverb a besoin de place.

Le refrain est la partie la plus rentable à retravailler. Visez **quatre à huit lignes**, une phrase accrocheuse unique, et une structure qui se retient dès la deuxième écoute. Placez votre signature — `téma`, `c’est du lourd`, `on tient encore` — une seule fois, en fin de refrain, pas à chaque ligne. Répétez le même texte sous chaque `[Chorus]` : si vous variez les paroles d’un refrain à l’autre, le modèle a du mal à reconnaître le motif et la mélodie se désynchronise. La variation passe par l’interprétation, pas par les mots.

Quelques balises d’interprétation bien placées changent tout : `[Spoken]` pour un couplet parlé, `[Whisper]` pour un confidence, `[Half-sung]` pour un refrain à moitié chanté, `[Ad-lib: ouais, ouais]` pour un écho en arrière-plan, `[Beat pause]` pour laisser respirer un silence. Gardez les ad-libs rares : deux ou trois sur toute la chanson. En drill, un ad-lib espacé fait plus d’effet qu’une pluie de « yeah ».

Travaillez aussi la respiration interne. Les meilleurs couplets en français rap jouent sur le *e* muet et les liaisons pour caser plus de sens dans le même temps : `j’te di`, `j’l’ai vu`, `t’as qu’à`, `les-z-années`. Comptez les syllabes à voix haute avant de coller. Une ligne de quatorze syllabes sur un beat de boom bap à 90 BPM déborde ; la même ligne sur un demi-temps de trap à 140 passe très bien. Adaptez le texte au tempo, pas l’inverse.

Enfin,Testez l’ordre des blocs. Si votre chanson traîne, raccourcissez l’intro et avancez le premier `[Chorus]` : un refrain entendu à la trentième seconde accroche davantage qu’un couplet long de deux minutes. Si elle paraît plate, déplacez le `[Bridge]` juste après le deuxième refrain pour créer une rupture avant le dernier couplet.

## 5. Règles : originalité, voix, droits et usage

**Chansons originales.** Toutes les paroles du recueil sont écrites pour ce projet. Ne réutilisez pas un couplet entendu ailleurs, même en le modifiant légèrement, et ne demandez jamais au modèle de « continuer » une chanson existante. Vous pouvez emprunter des **genres** — boom bap, trap, drill, rap conscient, cloud rap, afro-trap — parce que ce sont des formes musicales, pas des personnes. En revanche, n’écrivez pas « dans le style de » suivi d’un nom, et ne recopiez pas une ligne de refrain célèbre pour la « personnaliser ».

**Aucune voix ni nom d’artiste réel dans les prompts.** Le champ Style ne doit contenir ni nom de chanteur, ni nom de groupe, ni référence à une voix reconnaissable, ni indication du type « comme sur tel morceau ». Remplacez toujours par des descriptions sonores : « voix masculine posée », « flow détaché », « reverb courte », « 808 glissés ». La même règle vaut dans les paroles : pas de dédicace à un artiste, pas de « feat » imaginaire avec un nom connu, pas de sample annoncé comme provenant d’un disque réel. Si vous avez besoin d’un personnage, inventez un prénom et un surnom qui n’appartiennent à personne. Cette règle protège votre travail autant que celui des autres : un morceau généré à partir d’une imitation identifiable est difficile à publier sereinement.

**Droits et usage.** Les conditions d’utilisation des audio générés évoluent selon l’offre et la version de Suno ; relisez-les au moment où vous publiez, en particulier si vous envisagez un usage commercial. En pratique, conservez une trace de chaque fiche : titre, date, prompt de style exact, paroles balances, réglages et fichier audio retenu. C’est cette trace qui prouve l’antériorité de votre écriture si un litige survient. Les paroles que vous écrivez sont votre création ; l’enregistrement généré, lui, reste soumis aux conditions de la plateforme. Ne déposez pas un morceau auprès d’un organisme de gestion si vous n’êtes pas certain d’en détenir les droits, et n’affirmez pas être l’interprète humain d’une voix synthétique.

**Transparence.** Quand vous partagez le recueil ou les chansons, indiquez simplement « paroles originales, musique générée avec Suno ». Cette mention évite les malentendus sur l’origine de la voix et sur l’existence d’un interprète réel. Évitez également tout usage qui laisserait croire qu’une personne réelle a dit ou approuvé les paroles : pas de faux témoignage, pas de fausse publicité, pas de mise en scène d’une personnalité.

**Vérification avant publication.** Écoutez le morceau entier une dernière fois, casque sur les oreilles. Repérez les mots corrigés par l’API : la graphie de repli n’a-t-elle pas créé un mot bizarre à l’oreille ? Vérifiez qu’aucun nom de voix ni d’artiste n’a été réintroduit par la génération. Contrôlez le niveau de langue : un argot trop dense peut rendre le sens opaque, et un verlan mal dosé vieillit vite. Enfin, assurez-vous que le refrain est compréhensible dès la première écoute — c’est lui que les gens retiendront, bien avant vos couplets les plus travaillés.