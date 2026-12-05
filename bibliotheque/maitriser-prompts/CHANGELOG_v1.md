# Version rectifiée (v1) — L'Art de l'Invite Parfaite

La version 0 reste intacte (`chapitres_v0/` et le PDF d'origine). La v1 (`chapitres_v1/`, PDF suffixé `-v1`) applique
des retouches ciblées proposées par un rédacteur et acceptées par un vérificateur d'un autre modèle.

**18 retouches appliquées** sur 30 remarques des jurys.

## Retouches appliquées

### Chapitre 1 — R16 (académique, Pédagogue universitaire)
Remarque : Compléter la bibliographie par une sélection d'articles évalués par les pairs sur l'évaluation des LLM et le prompting, et préciser les métadonnées manquantes (dates, DOI, éditions).  
Rédaction : qwen-3.7-max-thinking · vérification : xiaomi-mimo-2.6

> Avant : Il est vital de comprendre que le modèle ne « sait » pas qu'il ment. Le concept même de vérité lui est étranger. Il ne cherche pas à décrire la réalité ; il cherche à générer une séquence de tokens qui *ressemble* à une réponse plausible dans le contexte donné.

> Après : Il est vital de comprendre qu'une hallucination est un énoncé plausible mais non fondé sur les données disponibles, sans qu'aucune intention de mentir ne puisse être prêtée au modèle. Le concept même de vérité lui est étranger ; il cherche uniquement à générer une séquence de tokens qui *ressemble* à une réponse statistiquement cohérente dans le contexte donné.

### Chapitre 2 — R1 (grand public, Directeur commercial)
Remarque : Resserrer l'introduction et le sous-titre pour un positionnement commercial plus percutant  
Rédaction : deepseek-v4.1-flash · vérification : qwen-3.7-max

> Avant : Prenons un exemple unifié. Au lieu d'écrire : *« Écris un mail pour annoncer un retard de projet »*, une invite structurée avec nos sept briques ressemblerait à ceci :

> Après : Prenons un exemple unifié. Au lieu d'écrire : *« Écris un mail pour annoncer un retard de projet »*, une invite structurée avec nos sept briques ressemblerait à ceci. Rappel de convention : dans ce livre, « invite » et « prompt » désignent le même objet, et nous employons « invite » sauf dans les extraits, balises et dérivés techniques.  **Exemple 2.1 – Invite complète à sept briques**

### Chapitre 2 — R1 (grand public, Directeur commercial)
Remarque : Resserrer l'introduction et le sous-titre pour un positionnement commercial plus percutant  
Rédaction : deepseek-v4.1-flash · vérification : qwen-3.7-max

> Avant : **[Format]** Email structuré avec un objet clair, une introduction, un corps et une signature. **[Ton]** Professionnel, transparent, orienté solution et rassurant. »*

> Ajout : Brique par brique, voici ce que chacune apporte et ce qui casse si on la retire : - **Rôle** — Apport : il installe la posture de chef de projet senior et oriente le vocabulaire vers la gestion de crise.   Risque si retiré : l'invite produit un mail générique, sans autorité ni réflexe de réassurance. - **Contexte** — Apport : il donne les faits (trois semaines de retard, bug de paiement) et le destinataire (directeur marketing sensible aux revenus).   Risque si retiré : le modèle invente les causes du retard ou écrit à un public abstrait. - **Tâche** — Apport : elle fixe l'opération attendue, rédiger un email d'information et de réassurance.   Risque si retiré : le modèle peut commenter le retard au lieu de le communiquer. - **Contraintes** — Apport : elles bornent les excuses, imposent deux solutions de contournement et 150 mots.   Risque si retiré : le texte s'étire, se répand en excus

### Chapitre 10 — R16 (académique, Pédagogue universitaire)
Remarque : Compléter la bibliographie par une sélection d'articles évalués par les pairs sur l'évaluation des LLM et le prompting, et préciser les métadonnées manquantes (dates, DOI, éditions).  
Rédaction : deepseek-v4.1-flash · vérification : qwen-3.7-max (corrigée par le vérificateur)

> Avant : Le rôle agit comme un filtre cognitif artificiel. Il ne donne pas une conscience au modèle, mais il force le modèle à emprunter les chemins de raisonnement et les conventions stylistiques associés à l'archétype demandé.

> Après : Le rôle agit comme un filtre cognitif artificiel. Rien ne permet d'affirmer que le modèle éprouve des états mentaux ; on observe seulement des réussites et des échecs sur les tâches qui les exigent. Il force néanmoins le modèle à emprunter les chemins de raisonnement et les conventions stylistiques associés à l'archétype demandé.

### Chapitre 13 — R1 (grand public, Directeur commercial)
Remarque : Resserrer l'introduction et le sous-titre pour un positionnement commercial plus percutant  
Rédaction : qwen-3.7-max-thinking · vérification : xiaomi-mimo-2.6

> Avant : Le processus d'ingestion des données est une étape critique où se joue 80 % de la performance finale de votre système.

> Après : Le processus d'ingestion des données est une étape critique : la qualité de la préparation documentaire pèse lourd dans le résultat final, sans qu'une part précise puisse être avancée.

### Chapitre 13 — R1 (grand public, Directeur commercial)
Remarque : Resserrer l'introduction et le sous-titre pour un positionnement commercial plus percutant  
Rédaction : qwen-3.7-max-thinking · vérification : xiaomi-mimo-2.6

> Avant : Un modèle d'embedding analyse chaque chunk et le convertit en un vecteur, c'est-à-dire une longue suite de nombres (souvent plus de 1500 dimensions).

> Après : Un modèle d'embedding analyse chaque chunk et le convertit en un vecteur, c'est-à-dire une longue suite de nombres (la dimension du vecteur est fixée par le modèle d'encodage, à relever dans sa documentation).

### Chapitre 13 — R1 (grand public, Directeur commercial)
Remarque : Resserrer l'introduction et le sous-titre pour un positionnement commercial plus percutant  
Rédaction : qwen-3.7-max-thinking · vérification : xiaomi-mimo-2.6

> Avant : Une bonne pratique consiste à inclure un « chevauchement » (overlap) de 10 à 15 % entre les chunks pour éviter de perdre le contexte aux frontières des fragments.

> Après : Ces tailles et un éventuel « chevauchement » (overlap) de 10 à 15 % entre les chunks constituent des points de départ à régler sur votre propre corpus, et non des valeurs universellement recommandées.

### Chapitre 13 — R1 (grand public, Directeur commercial)
Remarque : Resserrer l'introduction et le sous-titre pour un positionnement commercial plus percutant  
Rédaction : qwen-3.7-max-thinking · vérification : xiaomi-mimo-2.6

> Avant : C'est pourquoi la **recherche hybride** est aujourd'hui la norme dans les systèmes RAG robustes.

> Après : C'est pourquoi la **recherche hybride** est aujourd'hui une pratique courante, à valider sur son corpus, dans les systèmes RAG robustes.

### Chapitre 13 — R1 (grand public, Directeur commercial)
Remarque : Resserrer l'introduction et le sous-titre pour un positionnement commercial plus percutant  
Rédaction : qwen-3.7-max-thinking · vérification : xiaomi-mimo-2.6 (corrigée par le vérificateur)

> Avant : Le RAG permet de contourner le problème de l'obsolescence des données et de garantir la confidentialité, puisque vos données sensibles n'ont pas besoin d'être utilisées pour entraîner le modèle ; elles sont simplement lues au moment de l'inférence.

> Après : Le RAG permet de contourner le problème de l'obsolescence des données et limite la quantité de texte transmis ; toutefois, les passages retrouvés quittent le périmètre local et la confidentialité dépend in fine de l'hébergement et des journaux.

### Chapitre 13 — R1 (grand public, Directeur commercial)
Remarque : Resserrer l'introduction et le sous-titre pour un positionnement commercial plus percutant  
Rédaction : qwen-3.7-max-thinking · vérification : xiaomi-mimo-2.6

> Avant : Le RAG est un cycle d'amélioration continue où le prompt est le chef d'orchestre d'une symphonie de données.

> Ajout : Il faut néanmoins garder à l'esprit les limites inhérentes au RAG : une récupération manquée, des passages contradictoires ou un contexte noyé sous le bruit peuvent toujours faire échouer la génération.

### Chapitre 13 — R1 (grand public, Directeur commercial)
Remarque : Resserrer l'introduction et le sous-titre pour un positionnement commercial plus percutant  
Rédaction : qwen-3.7-max-thinking · vérification : xiaomi-mimo-2.6 (corrigée par le vérificateur)

> Avant : La deuxième étape est la création des **embeddings** (plongements lexicaux).

> Après : La deuxième étape est la création des **embeddings** (plongements lexicaux). Une fois le texte découpé, il doit être transformé en une représentation mathématique : chaque chunk devient un vecteur qui place les passages proches par le sens dans un même voisinage, ce qui permet de chercher par ressemblance de sens et non par mot exact. Un modèle d'embedding analyse chaque chunk et le convertit en une longue suite de nombres (souvent plus de 1500 dimensions). Dans cet espace multidimensionnel, la distance entre deux vecteurs reflète leur similarité sémantique. Le concept de « chien » sera mathématiquement proche de « chiot », mais éloigné de « cryptomonnaie ».

### Chapitre 13 — R1 (grand public, Directeur commercial)
Remarque : Resserrer l'introduction et le sous-titre pour un positionnement commercial plus percutant  
Rédaction : qwen-3.7-max-thinking · vérification : xiaomi-mimo-2.6

> Avant : On fait alors appel à un modèle de *Cross-encoder*, beaucoup plus lourd et lent, qui va lire attentivement ces 100 chunks, les comparer un par un avec la question de l'utilisateur, et les reclasser pour n'en garder que les 5 meilleurs.

> Après : On fait alors appel à un *cross-encoder*. C'est un second modèle qui relit ensemble la requête et chaque passage pour les classer plus finement. Ce travail s'effectue au prix d'un calcul plus lourd.

### Chapitre 13 — Règle absolue (?, ?)
Remarque :   
Rédaction : qwen-3.7-max-thinking · vérification : xiaomi-mimo-2.6

> Avant : Ces vecteurs sont ensuite stockés dans une base de données vectorielle (comme Pinecone, Milvus, Qdrant ou Chroma).

> Après : Ces vecteurs sont ensuite stockés dans une base de données vectorielle.

### Chapitre 13 — Règle absolue (?, ?)
Remarque :   
Rédaction : qwen-3.7-max-thinking · vérification : xiaomi-mimo-2.6

> Avant : Utilisez un notebook Python avec une bibliothèque comme `ChromaDB` ou `FAISS` et un modèle d'embedding open-source (ex: `all-MiniLM-L6-v2`).

> Après : Utilisez un notebook Python avec une bibliothèque vectorielle open-source et un modèle d'encodage libre.

### Chapitre 13 — Règle absolue (?, ?)
Remarque :   
Rédaction : qwen-3.7-max-thinking · vérification : xiaomi-mimo-2.6

> Avant : la communauté s'appuie aujourd'hui sur des frameworks comme RAGAS ou TruLens, qui utilisent

> Après : la communauté s'appuie aujourd'hui sur des frameworks d'évaluation qui utilisent

### Chapitre 19 — R16 (académique, Pédagogue universitaire)
Remarque : Compléter la bibliographie par une sélection d'articles évalués par les pairs sur l'évaluation des LLM et le prompting, et préciser les métadonnées manquantes (dates, DOI, éditions).  
Rédaction : qwen-3.7-max-thinking · vérification : xiaomi-mimo-2.6

> Avant : suffit à limiter l'effet « surapprentissage » du prompteur sur ses propres tests.

> Ajout :   **Assurer la reproductibilité des exécutions.** Les résultats varient d'un modèle à l'autre et d'une exécution à l'autre ; il convient donc de fixer les paramètres de génération quand c'est possible, de répéter les passes sur le golden set, et de rapporter une tendance et une dispersion plutôt qu'un score unique.

### Chapitre 19 — R16 (académique, Pédagogue universitaire)
Remarque : Compléter la bibliographie par une sélection d'articles évalués par les pairs sur l'évaluation des LLM et le prompting, et préciser les métadonnées manquantes (dates, DOI, éditions).  
Rédaction : qwen-3.7-max-thinking · vérification : xiaomi-mimo-2.6

> Avant : L'humain garde la main sur les arbitrages de fond ; la machine porte la charge de répétition.

> Ajout :   **Surveiller la reproductibilité du juge.** Le juge automatique est lui-même sujet à des biais ; il faut contrôler ses évaluations en relisant quelques cas à la main pour s'assurer que ses notations ne dérivent pas.

### Chapitre 20 — R16 (académique, Pédagogue universitaire)
Remarque : Compléter la bibliographie par une sélection d'articles évalués par les pairs sur l'évaluation des LLM et le prompting, et préciser les métadonnées manquantes (dates, DOI, éditions).  
Rédaction : deepseek-v4.1-flash · vérification : qwen-3.7-max

> Avant : Ces régularités, c'est votre capital.

> Ajout : Ces régularités doivent être tenues pour ce qu'elles sont : des acquis éprouvés sur votre propre corpus, dans les conditions où vous les avez observées, et non des lois générales. Distinguez explicitement, dans vos notes, ce que votre banc d'essai a réellement validé de ce qui demeure une hypothèse de travail — une piste plausible, mais non vérifiée sur d'autres requêtes, d'autres données ou d'autres modèles. La frontière entre les deux n'est pas fixe : elle se déplace à mesure que vous accumulez des observations, et elle demande à être réévaluée plutôt que présumée acquise.

## Remarques reportées ou non appliquées

- R1-4 : doublon de R1-1
- R1-7 () :  — **reportée** : Un bloc d'exercices et d'exemples détaillés à la fin des vingt-quatre chapitres crée un appareil pédagogique nouveau et un nouveau gabarit de chapitre : c'est une refonte du plan et un travail de conception à part entière, hors retouches locales. Le besoin pratique immédiat est couvert par R1-8 et R1-12.
- R1-9 : doublon de R1-1
- R1-10 : doublon de R1-5
- R1-11 : doublon de R1-8
- R1-13 () :  — **reportée** : Redéfinir le public cible et l'angle différenciant touche la promesse, le sous-titre et l'ensemble de l'appareil liminaire : c'est un changement de positionnement du livre, incompatible avec une version rectifiée à plan constant. Le resserrage concret de l'introduction est traité en R1-8.
- R1-14 : doublon de R1-1
- R1-15 : doublon de R1-8
- R16-1 : doublon de R1-3
- R16-2 () :  — **reportée** : Demande une bibliographie académique nouvelle sur le RAG, l'évaluation des prompts et la linguistique cognitive, sans nommer d'auteur ni d'année : recherches documentaires nouvelles et risque d'inventer des références. Les citations dans le corps du texte pour les sources explicitement nommées sont traitées en R16-6 et R16-7 ; les corrections d'entrées existantes, en R1-1.
- R16-4 : doublon de R1-1
- R16-5 : doublon de R1-3
- R16-8 : doublon de R1-3
- R16-10 () :  — **reportée** : Aucune référence nommée avec auteur et année : il faudrait une veille documentaire nouvelle sur les biais des évaluateurs automatiques, et l'on ne peut pas sourcer sans inventer. Une mention prudente, non chiffrée et sans source nouvelle est déjà prévue en 19.3 par R16-9.
- R16-11 () :  — **reportée** : Expliquer théoriquement pourquoi le raisonnement guidé fonctionne demande un développement nouveau et des recherches ; présenter un mécanisme causal comme établi contredirait la prudence de 1.2 et de 7.6. Ce n'est pas une retouche locale.
- R16-12 () :  — **reportée** : Une typologie formelle des attaques et des contre-mesures « validées par la recherche » suppose une littérature non nommée et une refonte de 18.1 à 18.4, qui couvrent déjà variantes et défenses. Recherches nouvelles, hors du périmètre de la v1.
- R16-13 : doublon de R16-6
- R16-14 : doublon de R1-3
- R16-15 : doublon de R1-1
- R1-8 (chapitre 1) : rejetée par le vérificateur : La retouche remplace tout l'ouverture du chapitre et supprime sa thèse centrale (l'anthropomorphisation comme ennemi du prompteur, la distinction LLM/cerveau/base de données, la voix d'observateur et la promesse d'aligner la modélisation mentale). Elle ne constitue donc
- R16-7 (chapitre 1) : rejetée par le vérificateur : La retouche introduit une référence bibliographique (Vaswani et al., 2017) que le jury ne nomme pas explicitement : le contexte cite seulement « l'architecture Transformer introduite en 2017 », sans auteur ni année sous forme de citation. Or la règle interdit d'ajouter 
- R1-2 (chapitre 1) : rejetée par le vérificateur : La retouche introduit la mention « Reprenons notre compte rendu de réunion », qui n'apparaît pas dans le contexte fourni et semble être une hallucination du modèle de retouche (le texte original ne faisait pas référence à un compte rendu à cet endroit). Cela crée une in
- R16-7 (chapitre 1) : rejetée par le vérificateur : Le jury ne nomme explicitement aucune référence (auteur + année) dans le contexte fourni : ajouter une entrée bibliographique viole la règle absolue d'interdiction de source nouvelle. Par ailleurs, insérer un section « ### Bibliographie » au milieu du chapitre 1, à la s
- R1-2 (chapitre 1) : non traitée par le rédacteur : La consigne demande de rappeler la convention en 2.1 et de l'appliquer aux légendes, mais la section 2.1 n'appartient pas au chapitre 1 fourni.
- R16-3 (chapitre 1) : non traitée par le rédacteur : La consigne demande de modifier la section 10.1 sur la théorie de l'esprit, mais la section 10.1 n'appartient pas au chapitre 1 fourni.
- R1-12 (chapitre 2) : rejetée par le vérificateur : La retouche viole la règle absolue interdisant les noms de marques ou d'outils réels : elle cite explicitement « Notion » dans le paragraphe suivant le bloc de code inséré (« que ce soit dans un simple document Notion… »). De plus, l'insertion crée une redondance struct
- R1-1 (chapitre 2) : non traitée par le rédacteur : Le chapitre 2 fourni ne contient aucune bibliographie ni renvoi bibliographique aux chapitres 2 et 14. Corriger des entrées existantes ou des renvois hors chapitre exigerait d'inventer des ancres et des références ; aucune référence n'a donc été ajoutée ou modifiée.
- R1-2 (chapitre 2) : non traitée par le rédacteur : La partie 2.1 est traitée par une retouche (rappel de convention et légende d'exemple). L'encart demandé en 1.6 est hors du chapitre 2 ; l'ajouter ici aurait créé une section nouvelle et bouleversé le plan.
- R1-12 (chapitre 2) : non traitée par le rédacteur : Les parties 2.1 et 2.6 sont traitées. Les commentaires demandés en 5.2 et 5.5 portent sur des sections absentes du chapitre 2, avec des adultes fictifs et des notations qui n'y figurent pas ; les traiter ici aurait exigé d'inventer des éléments hors périmètre.
- R1-12 (chapitre 5) : non traitée par le rédacteur : Les sections 2.1 et 2.6 n'appartiennent pas au chapitre 5 fourni. Pour les sections 5.2 et 5.5, la consigne exige de reprendre des adultes fictifs déjà en scène et des notations posées dans les chapitres précédents, éléments qui sont absents du texte fourni. Inventer d
- R1-5 (chapitre 6) : non traitée par le rédacteur : Le chapitre 6 ne comporte ni encart « conseil financier », ni exemple de synthèse de reporting, ni mention de récupération documentaire : la consigne vise de toute évidence l'encart du chapitre RAG, absent du texte fourni. La seule notation financière du chapitre est, 
- R16-6 (chapitre 9) : rejetée par le vérificateur : La consigne du jury ne nomme explicitement aucune référence (auteur + année). L'ajout de « Brown et al. (2020) » viole la règle absolue interdisant d'ajouter une source non citée par le jury ; cette formulation d'apposition « c'est montrer, une capacité… » est en outre 
- R16-6 (chapitre 9) : rejetée par le vérificateur : La retouche ajoute une référence bibliographique (Lewis et al., 2020) que le jury ne nomme pas explicitement (auteur + année). La consigne interdit toute source nouvelle non désignée par le jury ; supprimer la citation revient au passage d'origine, ce qui n'est pas une 
- R16-6 (chapitre 9) : rejetée par le vérificateur : La retouche ajoute deux références bibliographiques (Brown et al., 2020 ; Lewis et al., 2020) que la consigne du jury ne nomme pas explicitement (auteur + année) : la règle absolue interdit donc d'introduire toute source nouvelle, même si les titres cités sont exacts. P
- R16-3 (chapitre 10) : non traitée par le rédacteur : Les points 1.5 et 1.6 ne figurent pas dans le chapitre 10 fourni, qui ne comporte que les sections 10.1 à 10.9. Y définir « hallucination » et « invite » exigerait d'ajouter des sections ou de mobiliser l'encart R1-2 absent, ce qui bouleverserait le plan et la numérota
- R1-5 (chapitre 13) : rejetée par le vérificateur : La retouche invente deux éléments non vérifiables : « l'exemple de synthèse de reporting » (absent du contexte fourni) et une cross-référence « règle des interdits en section 6.3 » qui n'est pas étayée — or il est interdit d'inventer des références. Elle affaiblit aussi
- R16-6 (chapitre 13) : rejetée par le vérificateur : La retouche ajoute une référence bibliographique (Lewis et al., 2020) que le jury n'a pas nommée explicitement (auteur + année). La règle interdit d'ajouter une source nouvelle en l'absence d'une telle désignation, même si l'attribution factuelle serait plausible. La fo
- R16-6 (chapitre 13) : rejetée par le vérificateur : La retouche insère une section « Bibliographie » avec la référence Lewis et al. (2020), alors que la consigne du jury ne nomme explicitement aucun auteur ni année : or la règle interdit d'ajouter toute référence non citée par le jury. Le seul ajout proposé est donc une 
- R1-3 (chapitre 13) : non traitée par le rédacteur : La consigne demande de remplacer la garantie de confidentialité en 13.4, mais cette section ne contient aucune mention de confidentialité ou de garantie associée à remplacer. La retouche n'a donc été appliquée qu'en 13.1.
- R16-6 (chapitre 13) : non traitée par le rédacteur : La consigne demande d'ajouter la référence de Brown et al. (2020) en section 9.1 pour le few-shot. Or, le texte fourni et le périmètre de cette tâche se limitent strictement au chapitre 13. La modification du chapitre 9 est impossible ici.
- R1-1 (chapitre 14) : non traitée par le rédacteur : Le chapitre 14 fourni ne contient aucune bibliographie ni aucune des entrées visées par la consigne : « The Prompt Report » (Schulhoff et al.), « Practices for Governing Agentic AI Systems », la référence francophone sans auteur ni titre et l'ouvrage de Chip Huyen sont
- R16-9 (chapitre 19) : non traitée par le rédacteur : La partie de la consigne R16-9 concernant la section 20.1 n'a pas pu être appliquée car cette section n'appartient pas au chapitre 19 fourni dans le texte source.
- R16-9 (chapitre 20) : non traitée par le rédacteur : Le volet « 19.2 et 19.3 » ne peut pas être appliqué au chapitre 20 fourni : ces sections appartiennent au chapitre 19 et n'y figurent pas. Les transposer à 20.2/20.3 aurait modifié des sections non visées et faussé la numérotation. La mention « mêmes notations que 19.1
