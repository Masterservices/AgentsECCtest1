**Guide d'emploi — Recueil de chansons originales en derja tunisienne pour Suno**

Ce recueil rassemble des textes écrits pour être chantés dans la langue qu'on parle vraiment en Tunisie : la derja, avec ses voyelles glissées, ses consonnes de gorge, ses mots français entrés dans l'usage quotidien et ses italianismes entendus depuis des générations. Il ne s'agit pas de mettre en musique de l'arabe littéraire, mais de faire sonner un couplet comme il sortirait d'une conversation, d'un flow de quartier ou d'un refrain de fête. Suno est un générateur : il ne « comprend » pas la derja comme un locuteur, il lit des signes et devine une prononciation. Tout l'enjeu est donc de lui donner des signes qui l'mènent au bon son. Ce guide explique comment remplir une fiche, comment corriger la prononciation avec l'Alphabet Phonétique International, quels sons guetter, comment construire les morceaux et quelles règles respecter.

## 1. Comment utiliser une fiche dans Suno

Ouvre Suno et choisis le **mode Custom** (personnalisé). En mode « description simple », tu écris une idée et l'outil invente les paroles : cela ne convient pas ici, puisque le recueil contient des textes déjà écrits et que tu veux garder la main sur chaque mot. Le mode Custom te donne trois éléments à remplir : le titre, le champ **Style of Music** et le champ **Lyrics**.

Le champ **Style of Music** n'est pas un résumé du thème. C'est une consigne sonore : genre, tempo, instruments, texture de voix, ambiance, et rappel de prononciation. Place-y toujours la mention de la langue et des conventions de lecture, par exemple : *« derja tunisienne, prononciation 7 = ħ, 3 = ʕ, 5 = x, r roulé, g dur pour ق, pas de lecture fusha, pas d'auto-tune »*. Voici cinq exemples de prompts adaptés aux styles du recueil, à copier puis à ajuster :

- Boom bap : `boom bap tunisien, 90 BPM, kick sec, caisse claire sèche, sample de piano soul légèrement déaccordé, scratchs discrets, voix posée, débit calme, mixage sec, derja tunisienne, 7=ħ 3=ʕ 5=x, r roulé.`
- Trap : `trap tunisienne, 142 BPM ressenti 71, 808 profond, hi-hats en triplets, synthé mineur, refrain chanté, ad-libs en arrière, voix tendue, mix large, derja tunisienne, prononciation tunisienne.`
- Drill mélodique : `drill mélodique, 145 BPM, 808 glissant, nappe de cordes mineure, refrain chanté sur trois notes, flow lent et appuyé, ambiance nocturne, voix basse, derja tunisienne.`
- Rap conscient : `rap conscient, 88 BPM, oud et piano, nappe discrète, voix claire, articulation nette, montée progressive, couplets denses, derja tunisienne, prononciure naturelle.`
- Mezoued-trap : `mezoued-trap, 110 BPM, mezoued et darbouka, 808, claps, appel-réponse sur le refrain, énergie de fête, voix chaude, derja tunisienne, 7=ħ 3=ʕ.`

Dans le champ **Lyrics**, colle les paroles avec des balises sur leur propre ligne. Les balises anglaises sont les plus sûres : `[Intro]`, `[Verse 1]`, `[Pre-Chorus]`, `[Chorus]`, `[Verse 2]`, `[Bridge]`, `[Chorus]`, `[Outro]`. Tu peux ajouter des indications courtes entre parenthèses, comme `(chuchoté)`, `(voix tendue)`, `(ad-libs)`, ou des effets comme `[claps]`, `[scratch]`, `[beat drop]`. Ne mets pas d'instruction de style dans les paroles : elle appartient au champ Style of Music. Si une consigne de prononciation est vraiment nécessaire, mets-la entre crochets sur sa propre ligne, tout en haut : `[prononciation derja : 7=ħ, 3=ʕ, 5=x, w=ou, r roulé]`. Vérifie à l'écoute qu'elle n'est pas chantée ; si elle l'est, déplace-la uniquement dans le champ Style.

Teste systématiquement les **deux écritures** d'un même couplet. Prends la ligne suivante :

- En arabizi (écriture latine) : `7aja f bali, 3ziz 3la l-qalb, goul li kif...`
- En caractères arabes : `حاجة بالي، عزيز على القلب، قول لي كيف...`

Génère les deux versions. L'écriture arabe a tendance à faire entendre une prononciation plus littéraire : ق devient /q/, ج devient /dʒ/, les voyelles longues s'allongent. L'écriture latine, elle, est lue avec les règles du français ou de l'anglais : `9` peut être lu « neuf », `7` « sept », `w` donne /v/ comme dans « wagon ». Aucune des deux n'est neutre : c'est l'oreille qui décide. Pour un même recueil, tu peux tout à fait garder l'arabizi pour les couplets rapides et l'arabe pour un refrain plus chanté, à condition d'avoir vérifié les deux rendus.

Procède par petites itérations : garde la meilleure prise, note le prompt utilisé, puis ne change qu'un paramètre à la fois (un mot du Style, une balise, une syllabe). L'édition par section et le prolongement proposés dans l'interface permettent de reprendre un passage sans refaire tout le morceau : c'est le réflexe à avoir quand une seule ligne sonne faux.

## 2. Pourquoi l'alphabet phonétique international aide à obtenir une belle prononciation

Dans ce guide, **API** signifie Alphabet Phonétique International, et non une interface de programmation. Son intérêt est simple : il donne un symbole unique pour chaque son, alors que nos écritures sont ambiguës. Quand Suno lit `7aja`, il peut choisir « sept aja » ; quand il lit `9ahwa`, il peut choisir « neuf ava » ; quand il lit `gahwa` avec un `w` français, il obtient /ga.va/ au lieu de /ɡah.wa/. Le problème ne vient pas du rap : il vient du passage entre une langue à consonnes de gorge et un système de lecture conçu pour le français ou l'arabe littéraire.

La méthode consiste à partir du son visé, pas de la lettre. Écris d'abord la syllabe en API, puis cherche une graphie que le générateur lira avec le son voulu. Exemple : tu veux `7aja f bali, goul li 3lach`. La cible est à peu près `/ˈħa.ʒa f ba.li ɡul li ʕˈlaːʃ/`. Si la génération donne « sept aja… trois lach », corrige ainsi :

1. Remplace `7` par une consonne de souffle explicite : `Haja` ou `Hhaja`, avec la consigne `[ħaʒa]` juste au-dessus.
2. Remplace `3` par un `A` bien ouvert précédé d'un arrêt de gorge : `A-lach`, avec `[ʕlaʃ]`.
3. Écris `goul` plutôt que `qoul` si le `q` est lu trop durement, et garde `3lach` sous forme corrigée.
4. Répète la règle dans le champ Style : `7=ħ, 3=ʕ, r roulé`.

Deuxième exemple : `l-5bz` /l.xbz/. Le `5` est lu « cinq » et le `x` n'a pas de lettre française évidente. Écris `l-khbz` ou `l-kha-bz` avec `[l.xabz]`, et précise `kh = r grasseyé sans voix`. Tu obtiens un souffle veineux proche du `ch` de « Bach », pas un `k` suivi d'un `h`.

Troisième exemple : `gahwa` /ˈɡah.wa/. En français, `w` vaut /v/ ; écris `gah-oua` pour obtenir /wa/. Même réflexe pour `oua` dans `wallah` (/walˤlah/) ou pour `banzina` (/banˈzi.na/) si le `z` est lu trop « anglais ».

Quatrième exemple : un `g` devant `e` ou `i` est lu /ʒ/ en français (`géranium`). Si tu veux /ɣ/ dans `bghit` (/bɣit/), écris `bghit` avec `[bɣit]` ; si tu veux /ɡ/ dans `gib` (/ɡib/), écris `kib` plutôt que `gib`.

Quelques réflexes de conversion utiles, à garder dans un coin de la fiche :

| Ce que lit le moteur | Risque entendu | Écriture de secours |
|---|---|---|
| `3` | « trois » | `A` + consigne `[ʕ]` |
| `7` | « sept » | `H`/`Hh` + consigne `[ħ]` |
| `5` | « cinq » | `kh` + consigne `[x]` |
| `9` | « neuf » | `g` si /g/, `q` + `[q]` si /q/ |
| `w` | /v/ | `ou` |
| `g` devant `e`/`i` | /ʒ/ | `k` pour /g/, `gh` + `[ɣ]` pour /ɣ/ |
| `th` | /t/ ou /θ/ | `t` |

Deux précautions. D'abord, ne transcris pas tout le morceau en symboles API : le moteur pourrait les chanter comme des lettres. Vise les deux ou trois syllabes qui posent problème. Ensuite, une ligne API placée dans les paroles peut être chantée au lieu d'être comprise : dans ce cas, supprime-la des Lyrics et laisse-la seulement dans le Style of Music. L'API est un outil de diagnostic, pas un texte à chanter.

## 3. Les sons propres à la derja tunisienne, avec leur symbole API

Le tableau suivant donne, pour chaque son, sa graphie courante, un exemple réel, sa transcription et un équivalent français approximatif. L'équivalent sert de repère, pas de modèle : aucun son du français ne correspond exactement à une consonne pharyngale.

| Son | API | Arabizi | Exemple | Transcription | Équivalent français approché |
|---|---|---|---|---|---|
| ع | /ʕ/ | `3` | `3aziz` (cher), `3malt` (j'ai fait) | /ʕaˈziz/, /ʕˈmalt/ | Un `a` de « papa » poussé du fond de la gorge, avec serrement ; pas de `r`. |
| ح | /ħ/ | `7` | `7aja` (chose), `n7eb` (j'aime) | /ˈħaʒa/, /nˈħeb/ | Un `h` très arrière, comme un souffle sur un miroir, plus grave que le `h` anglais. |
| خ | /x/ | `5`, `kh` | `5dem` (travailler), `l-5bz` (le pain) | /xdem/, /l.xbz/ | Le `r` grasseyé du français, mais **sans voix** ; proche du `ch` allemand de « Bach ». |
| غ | /ɣ/ | `8`, `gh` | `bghit` (je veux), `8ir` (autre) | /bɣit/, /ɣir/ | Le `r` grasseyé du français, **avec la voix**, comme dans « rue », mais plus arrière. |
| ج | /ʒ/ | `j` | `jdid` (nouveau), `jib` (apporte) | /ʒˈdid/, /ʒib/ | Le `j` de « jour » ; surtout pas `dj`. |
| ش | /ʃ/ | `ch` | `chouf` (regarde) | /ʃuf/ | Le `ch` de « chat ». |
| ق | /q/ ou /ɡ/ | `9` ou `g` | `9al` (il a dit), `9ahwa` (café) ; `gal`, `gahwa` | /qal/, /ˈqah.wa/ ; /ɡal/, /ˈɡah.wa/ | À Tunis et dans les villes, on dit /q/ (un `k` prononcé au fond de la gorge) ; dans le parler rural et le Sud, on dit /ɡ/, le `g` de « gare ». Choisis une variante et garde-la dans toute la chanson. |
| ء | /ʔ/ | `2`, `'` | `2ana` (moi), `2ahla` (bienvenue) | /ʔa.na/, /ʔah.la/ | Le coup de glotte : l'arrêt qu'on entend entre les deux voyelles de « l'agent ». |
| ط | /tˤ/ | `6` | `6awil` (long) | /tˤaˈwil/ | Un `t` de « tête » avec la langue plaquée au palais et un `a` sombre. |
| ض / ظ | /dˤ/ | `d` emphatique | `dˤrab` (frapper) | /dˤrab/ | Un `d` de « dame » plus creux, langue au palais, voyelle assombrie. |
| ص | /sˤ/ | `s` emphatique | `sˤabr` (patience), `sˤbe7` (matin) | /sˤabr/, /sˤbeħ/ | Un `s` de « sac » avec la bouche creuse, plus grave. |
| ل dans « Allah » | /lˤ/ | `l` | `wallah` | /walˤˈlah/ | Un `l` sombre, proche du `l` anglais de « ball ». |
| ر | /r/ | `r` | `rabi3` (printemps), `3araf` (il a su) | /raˈbiʕ/, /ʕaˈraf/ | Le `r` roulé espagnol de « perro », pas le `r` grasseyé français. |
| ī / ā coloré | /e/, /eː/ | `e` | `bab` → `beb` (porte), chez certains locuteurs | /beb/ | Un `é` de « été » plus bref, entre `a` et `é`. Écris `bab` si tu entends `a`, `beb` si tu entends `e`. |

Les mots d'emprunt ont leur place dans le recueil, mais ils obéissent à la même règle : écris-les comme on les entend, pas comme on les écrit dans leur langue d'origine.

- Français entendus à Tunis : `l-taxi` /takˈsi/, `l-bus` /bys/, `l-portable` /pɔʁˈtabl/, `l-garçon` /ɡaʁˈsɔ̃/, `l'ambiance`. Garde le `r` français grasseyé dans `portable` et `garçon`, mais pose l'accent tunisien sur la dernière syllabe : on entend `porta-BLE`, pas `POR-table`.
- Italianismes vivants : `l-makina` (de *macchina*, la voiture) /maˈki.na/, `l-banzina` (de *benzina*, l'essence) /banˈzi.na/, `l-espresso` /ɛsˈprɛ.so/. Écris `makina`, pas `macchina`, si tu veux la prononciation tunisienne ; le `ch` italien serait lu /k/ ou /ʃ/ selon le moteur.
- Le code-switching doit rester naturel : un mot français ou italien par ligne suffit. Une phrase entière en français casse le flow et oblige le moteur à changer de lecteur en plein couplet.

**Correspondance des chiffres de l'arabizi.** Ces chiffres ne sont pas des sons : ce sont des raccourcis de clavier, empruntés à la forme des lettres arabes. leur valeur peut varier d'un locuteur à l'autre. Les plus utiles en Tunisie sont `3`, `7`, `5` et `9`.

| Chiffre | Lettre | Son API | Exemple |
|---|---|---|---|
| `2` | ء | /ʔ/ | `2ana` |
| `3` | ع | /ʕ/ | `3aziz`, `3malt` |
| `4` | ش | /ʃ/ | peu utilisé en Tunisie ; on préfère `ch` (`chouf`) |
| `5` | خ | /x/ | `5dem`, `l-5bz` |
| `6` | ط | /tˤ/ | `6awil` |
| `7` | ح | /ħ/ | `7aja`, `n7eb` |
| `8` | غ | /ɣ/ | `8ir`, `bghit` |
| `9` | ق | /q/ ou /g/ | `9al` / `gal` |

Deux avertissements : en tunisien, ق se prononce le plus souvent /g/, donc `g` rend mieux que `9` dans `gal` ou `gahwa` ; et `5` et `7` sont parfois échangés dans les messages écrits. Fais toujours confiance à l'oreille plutôt qu'au chiffre.

## 4. Tempo, structure et refrain : conseils pour ce style

Le tempo donne l'énergie, mais c'est le ressenti qui compte. En trap et en drill, indique un BPM élevé avec un half-time : `142 BPM ressenti 71` évite que le moteur précipite les couplets. Voici des repères :

- **Boom bap** : 85–95 BPM. Kick sec, caisse claire en retrait, boucle de piano, swing léger. Laisse respirer les fins de ligne.
- **Trap** : 130–150 BPM ressentis à 65–75. 808 long, hi-hats en triplets, peu de mots par mesure.
- **Drill mélodique** : 140–150 BPM. 808 glissant, nappe mineure, refrain presque chanté, flow appuyé sur la dernière syllabe.
- **Rap conscient** : 80–100 BPM. Oud, piano, montée progressive ; articulation très claire, les consonnes de gorge doivent rester audibles.
- **Mezoued-trap** : 100–120 BPM. Mezoued, darbouka, 808 et claps ; Refrain en appel-réponse, avec des `wallah`, `ya 3aziz`, `hay` en réponse.

Une structure qui fonctionne bien avec Suno tient en huit blocs : `[Intro]` court, `[Verse 1]` de 12 à 16 lignes, `[Chorus]` tôt, `[Verse 2]`, `[Bridge]` ou `[Pre-Chorus]`, `[Chorus]`, `[Chorus]` final avec ad-libs, `[Outro]`. Place le premier `[Chorus]` dans les vingt à trente premières secondes : le générateur a besoin d'entendre le hook rapidement pour fixer la mélodie. Garde des lignes de huit à douze syllabes ; au-delà, les mots sont avalés. Une idée par ligne, une coupure nette avec `—` si la phrase est longue. Pour les groupes de consonnes difficiles, ajoute une voyelle : `3malt l-5dem` devient plus chantable en `3malt l-khidma`.

Le refrain doit tenir en une ou deux phrases. Choisis un mot-cri en derja — `7aja f bali`, `dounia dwara`, `ya khouya`, `3la l-qalb` — et place-le au début **et** à la fin du hook. Une mélodie de trois à cinq notes suffit ; évite les longs ornements sur /ħ/, /ʕ/ et /x/, qui cassent la voyelle. Un refrain bilingue peut très bien marcher : une phrase française courte (`l'ambiance`) suivie du punchline tunisien (`3la l-qalb`). En trap et en drill, ajoute des ad-libs entre parenthèses : `(hey)`, `(wa)`, `(3ah)`. En mezoued-trap, le refrain gagne à être appelé par une voix et repris par un chœur `[claps]`.

Dans les couplets, privilégie la rime interne et la chute : la dernière ligne de chaque bloc doit contenir le mot qui frappe. Variante les débits une mesure sur deux plutôt que de garder un flow constant. Pour le rap conscient, laisse un `[Bridge]` parlé, presque sans musique, avant le dernier refrain : c'est souvent le moment le plus fort du morceau.

Méthode de travail : génère deux ou trois prises par fiche, écoute-les jusqu'au bout, puis corrige une seule chose à la fois. Une prise presque parfaite avec une syllabe fausse vaut mieux qu'une prise propre mais plate.

## 5. Règles : chansons originales, voix, droits et usage

**Originalité.** Tous les textes, titres et mélodies du recueil sont écrits pour ce projet. Ne colle pas des paroles existantes dans le champ Lyrics, même pour une seule ligne, et ne demande pas une « version de » telle chanson connue. Décris des caractéristiques sonores à la place : tempo, instruments, type de voix, ambiance. Cela protège le travail et évite les confusions avec des œuvres déjà publiées.

**Aucune voix ni nom d'artiste réel.** N'écris jamais `voix de…`, `comme…`, `dans le style de…`, ni un nom d'artiste, vivant ou disparu, dans le Style of Music, dans les Lyrics ou dans le titre. Pas de `feat.` avec un nom réel non plus. Décris la voix de façon abstraite : `voix masculine chaude, légèrement rauque, ton posé, débit rapide, articulation nette, ad-libs en arrière`. C'est suffisant pour obtenir un timbre adapté sans imiter personne. La règle vaut aussi pour les producteurs et les musiciens cités.

**Droits et usage.** Les conditions d'utilisation des générateurs évoluent et diffèrent selon l'offre utilisée. Avant toute diffusion ou exploitation commerciale, vérifie les conditions de service en vigueur au moment de la publication : elles définissent ce que tu peux faire des morceaux générés et les obligations d'attribution. Ne considère pas un morceau généré comme automatiquement libre de droits. Si une plateforme demande une mention de contenu créé avec un outil d'IA, ajoute-la. Pour les samples, n'importe aucun extrait de disque existant sans autorisation : construis les boucles toi-même ou utilise des banques dont la licence est claire, et garde une trace de chaque licence.

**Crédits.** Mentionne `paroles et direction : [ton nom]` pour les textes que tu as écrits, et indique l'outil utilisé si les conditions le demandent. Si plusieurs personnes ont collaboré à une fiche, précise la répartition avant publication pour éviter les malentendus.

**Respect de la langue.** La derja est une langue vivante, pas une caricature. Fais relire les fiches par un locuteur natif avant de les générer, surtout pour les consonnes de gorge et les mots d'emprunt. Corrige une voyelle plutôt que de corriger l'accent : c'est la voyelle qui trahit la prononciation. Enfin, garde une version propre de chaque fiche (texte, prompt de style, balises, réglages retenus) : c'est elle qui servira si le morceau doit être repris, prolongé ou enregistré autrement plus tard.

**Checklist avant génération.** Mode Custom activé · champ Style of Music renseigné avec genre, BPM et consigne de prononciation · aucun nom d'artiste · balises `[Verse]` / `[Chorus]` sur leur propre ligne · première occurrence du hook dans les 30 premières secondes · arabizi et écriture arabe testés · deux ou trois syllabes corrigées avec l'API · droit d'usage vérifié pour la diffusion prévue.