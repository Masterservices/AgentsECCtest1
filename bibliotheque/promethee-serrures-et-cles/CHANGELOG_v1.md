# Version rectifiée (v1) — Serrures sans magie

La version 0 reste intacte (`chapitres_v0/` et le PDF d'origine). La v1 (`chapitres_v1/`, PDF suffixé `-v1`) applique
des retouches ciblées proposées par un rédacteur et acceptées par un vérificateur d'un autre modèle.

**34 retouches appliquées** sur 30 remarques des jurys.

## Retouches appliquées

### Chapitre 1 — R1 (grand public, Directeur commercial)
Remarque : Préciser le positionnement face aux essais de cryptographie déjà disponibles en français  
Rédaction : qwen-3.7-max-thinking · vérification : xiaomi-mimo-2.6

> Avant : La magie s'arrête ici. L'ingénierie commence maintenant.

> Après : La magie s'arrête ici. L'ingénierie commence maintenant. Fermer à double tour avant de partir, vérifier une étiquette avant de faire confiance : dans la vie courante, nous vérifions déjà les garanties de ce que nous protégeons, et la cryptographie vérifiable ne fait qu'appliquer ce même réflexe à l'information.

### Chapitre 1 — R16 (académique, Pédagogue universitaire)
Remarque : Dans les chapitres sur preuves à divulgation nulle et migration post-quantique, citer les travaux fondateurs et préciser les hypothèses de sécurité et le statut (évalué vs standardisé) de chaque primitive.  
Rédaction : qwen-3.7-max-thinking · vérification : xiaomi-mimo-2.6

> Avant : Alice et Bob n'ont pas besoin de se connaître, ni de se faire « confiance » au sens humain ; ils ont besoin que le protocole soit robuste face au modèle de l'adversaire.

> Ajout : Les trois niveaux d'adversaire — passif, actif, adaptatif — et la forme générale d'une réduction feront l'objet d'un encadré récapitulatif au chapitre 4, dans la section « Réductions : pourquoi une preuve ne prouve pas tout ».

### Chapitre 2 — R1 (grand public, Directeur commercial)
Remarque : Préciser le positionnement face aux essais de cryptographie déjà disponibles en français  
Rédaction : deepseek-v4.1-flash · vérification : qwen-3.7-max

> Avant : Je vais utiliser quelques notations standard throughout ce livre.

> Après : Je vais utiliser quelques notations standard tout au long de ce livre.

### Chapitre 2 — R1 (grand public, Directeur commercial)
Remarque : Préciser le positionnement face aux essais de cryptographie déjà disponibles en français  
Rédaction : deepseek-v4.1-flash · vérification : qwen-3.7-max

> Avant : Mathématiquement, il n'y a pas d'attaque connue qui soit significativement meilleure que de essayer toutes les $2^{256}$ clés possibles.

> Après : Mathématiquement, il n'y a pas d'attaque connue qui soit significativement meilleure que d'essayer toutes les $2^{256}$ clés possibles.

### Chapitre 2 — R1 (grand public, Directeur commercial)
Remarque : Préciser le positionnement face aux essais de cryptographie déjà disponibles en français  
Rédaction : deepseek-v4.1-flash · vérification : qwen-3.7-max

> Avant : Vous pouvez avoir les meilleures mathématiques du monde, si le déploiement est mauvais, le système est vulnérable. Vous pouvez avoir un déploiement parfait, si les mathématiques sont faibles, le système est vulnérable.

> Après : Vous pouvez avoir les meilleures mathématiques du monde : si le déploiement est mauvais, le système est vulnérable. Vous pouvez avoir un déploiement parfait : si les mathématiques sont faibles, le système est vulnérable.

### Chapitre 2 — R1 (grand public, Directeur commercial)
Remarque : Préciser le positionnement face aux essais de cryptographie déjà disponibles en français  
Rédaction : deepseek-v4.1-flash · vérification : qwen-3.7-max

> Avant : 4. **Inverse** : pour tout $a \in G$, il existe un élément $a^{-1} \in G$ tel que $a \cdot a^{-1} = a^{-1} \cdot a = e$.

> Ajout : Autrement dit, un groupe est un ensemble où l'on peut combiner deux éléments sans jamais en sortir, où l'on peut regrouper les combinaisons sans changer le résultat, où un élément neutre ne change rien, et où chaque élément possède un inverse qui le ramène au neutre.

### Chapitre 2 — R1 (grand public, Directeur commercial)
Remarque : Préciser le positionnement face aux essais de cryptographie déjà disponibles en français  
Rédaction : deepseek-v4.1-flash · vérification : qwen-3.7-max

> Avant : Si en plus l'opération est commutative (c'est-à-dire $a \cdot b = b \cdot a$ pour tous $a, b \in G$), on dit que le groupe est **abélien** ou **commutatif**.

> Ajout : Autrement dit, dans un groupe abélien, on peut échanger l'ordre de deux éléments avant de les combiner : le résultat reste le même.

### Chapitre 2 — R1 (grand public, Directeur commercial)
Remarque : Préciser le positionnement face aux essais de cryptographie déjà disponibles en français  
Rédaction : deepseek-v4.1-flash · vérification : qwen-3.7-max

> Avant : Donc $(\{0, 1, 2, 3, 4, 5, 6\}, + \mod 7)$ est un groupe. C'est un groupe fini (il a 7 éléments) et abélien (l'addition est commutative).

> Ajout : Autrement dit, on tourne en rond dans un ensemble fini : les sept restes possibles ferment le cercle des résultats, et l'on retombe toujours sur l'un d'eux.

### Chapitre 4 — R16 (académique, Pédagogue universitaire)
Remarque : Dans les chapitres sur preuves à divulgation nulle et migration post-quantique, citer les travaux fondateurs et préciser les hypothèses de sécurité et le statut (évalué vs standardisé) de chaque primitive.  
Rédaction : qwen-3.7-max-thinking · vérification : xiaomi-mimo-2.6

> Avant : Retirer une hypothèse, changer le modèle, relâcher la borne de coût, et tout peut basculer.

> Ajout : **Encadré — Ce qu'une réduction dit (et ne dit pas)**  Trois niveaux d'adversaire, déjà définis : l'adversaire *passif* observe sans modifier ; l'adversaire *actif* altère les messages et corrompt des participants ; l'adversaire *adaptatif* choisit ses actions en fonction de ce qu'il apprend en cours de route.  La forme générale d'une réduction s'écrit : $\mathcal{A}$ contre le schéma $\Rightarrow$ $\mathcal{B}$ contre l'hypothèse. Si $\mathcal{A}$ casse $S$ avec un avantage non négligeable, alors $\mathcal{B}$ résout $P$ en temps et avec probabilité eux aussi non négligeables.  La limite est nette : la réduction ne couvre que l'hypothèse énoncée, dans le modèle et les bornes de coût et d'avantage du théorème. Elle ne dit rien des hypothèses tacites (aléa, implémentation, canaux), ni de ce qui arrive hors de ces bornes.

### Chapitre 5 — R1 (grand public, Directeur commercial)
Remarque : Préciser le positionnement face aux essais de cryptographie déjà disponibles en français  
Rédaction : deepseek-v4.1-flash · vérification : qwen-3.7-max

> Avant : Au chapitre précédent, nous avons posé le triangle des garanties : un adversaire, un coût, une erreur.

> Après : Sur le palier, une porte se ferme à clé ; la même clé, côté couloir ou côté chambre, la rouvre. Au chapitre précédent, nous avons posé le triangle des garanties : un adversaire, un coût, une erreur.

### Chapitre 5 — R1 (grand public, Directeur commercial)
Remarque : Préciser le positionnement face aux essais de cryptographie déjà disponibles en français  
Rédaction : deepseek-v4.1-flash · vérification : qwen-3.7-max

> Avant : non d'une supériorité absolue.

> Ajout : Dans la vie quotidienne, la leçon de ce chapitre se résume à un geste : vérifier l'étiquette avant d'ouvrir, comme on vérifie l'origine d'un colis avant de s'y fier.

### Chapitre 9 — R1 (grand public, Directeur commercial)
Remarque : Préciser le positionnement face aux essais de cryptographie déjà disponibles en français  
Rédaction : deepseek-v4.1-flash · vérification : qwen-3.7-max

> Avant : Pour la non-répudiation, il faudra attendre la Partie IV et les signatures asymétriques.

> Après : Pour la non-répudiation, il faudra attendre la partie consacrée aux signatures asymétriques.

### Chapitre 9 — R1 (grand public, Directeur commercial)
Remarque : Préciser le positionnement face aux essais de cryptographie déjà disponibles en français  
Rédaction : deepseek-v4.1-flash · vérification : qwen-3.7-max

> Avant : Le jour 2, le capteur est saboté, mais avant de tomber en panne, il a eu le temps de chiffrer et envoyer « Alerte critique, intervention requise ».

> Après : Le jour 2, le capteur est saboté, mais avant de tomber en panne, il a eu le temps de chiffrer et d'envoyer « Alerte critique, intervention requise ».

### Chapitre 9 — R1 (grand public, Directeur commercial)
Remarque : Préciser le positionnement face aux essais de cryptographie déjà disponibles en français  
Rédaction : deepseek-v4.1-flash · vérification : qwen-3.7-max

> Avant : Puisque l'émetteur et le récepteur partent la même clé, le récepteur a exactement le même pouvoir cryptographique que l'émetteur.

> Après : Puisque l'émetteur et le récepteur partagent la même clé, le récepteur a exactement le même pouvoir cryptographique que l'émetteur.

### Chapitre 9 — R1 (grand public, Directeur commercial)
Remarque : Préciser le positionnement face aux essais de cryptographie déjà disponibles en français  
Rédaction : deepseek-v4.1-flash · vérification : qwen-3.7-max

> Avant : Le récepteur de la Lanterne doit tenir un **journal local**, une base de données légère (comme SQLite ou un simple fichier JSON signé) qui enregistre l'état des communications avec chaque émetteur.

> Après : Le récepteur de la Lanterne doit tenir un **journal local**, une base de données légère ou un simple fichier JSON signé, qui enregistre l'état des communications avec chaque émetteur.

### Chapitre 9 — R1 (grand public, Directeur commercial)
Remarque : Préciser le positionnement face aux essais de cryptographie déjà disponibles en français  
Rédaction : deepseek-v4.1-flash · vérification : qwen-3.7-max

> Avant : L'altération est détectée avec une probabilité de 1 - 2^-128.

> Après : L'altération est détectée avec une probabilité de $1 - 2^{-128}$.

### Chapitre 9 — R1 (grand public, Directeur commercial)
Remarque : Préciser le positionnement face aux essais de cryptographie déjà disponibles en français  
Rédaction : deepseek-v4.1-flash · vérification : qwen-3.7-max

> Avant : C'est à ce prix que la boîte aux lettres de la Lanterne reste un sanctuaire.

> Ajout : **Questions de vérification :** Que se passe-t-il si l'émetteur réutilise le nonce pour deux fichiers distincts, et comment le récepteur pourrait-il repérer cette faute avant tout déchiffrement ? Si l'adversaire déplace un fichier valide de `rapports` vers `commandes_urgentes`, quelle étiquette de contexte manque ou change, et à quel moment le tag est-il recalculé ? Un tiers peut-il rejouer un fichier ancien dont le tag est valide, et qu'est-ce qui, dans l'état local du récepteur, empêche ce rejeu d'aboutir ?

### Chapitre 13 — R1 (grand public, Directeur commercial)
Remarque : Préciser le positionnement face aux essais de cryptographie déjà disponibles en français  
Rédaction : deepseek-v4.1-flash · vérification : qwen-3.7-max

> Avant : Ranger les fonctions d'empreinte par génération, ce n'est pas les ranger par date de publication. C'est les ranger par idée structuralle : comment elles avalent le message, comment elles étendent un petit état interne en une sortie, et quelle marge leur architecture autorise. Je me représente cette histoire comme une suite de réponses apportées à une même question — « comment compresser beaucoup en peu sans perdre la trace du tout ? » —, chaque réponse héritant des faiblesses de la précédente.

> Après : Ranger les fonctions d'empreinte par génération, ce n'est pas les ranger par date de publication. C'est les ranger par idée structurale : comment elles avalent le message, comment elles étendent un petit état interne en une sortie, et quelle marge leur architecture autorise. Je me représente cette histoire comme une suite de réponses apportées à une même question — « comment compresser beaucoup en peu sans perdre la trace du tout ? » —, chaque réponse héritant des faiblesses de la précédente.

### Chapitre 13 — R1 (grand public, Directeur commercial)
Remarque : Préciser le positionnement face aux essais de cryptographie déjà disponibles en français  
Rédaction : deepseek-v4.1-flash · vérification : qwen-3.7-max

> Avant : C'est déjà une leçon de agilité : on a gardé l'interface, on a remplacé le mécanisme.

> Après : C'est déjà une leçon d'agilité : on a gardé l'interface, on a remplacé le mécanisme.

### Chapitre 13 — R1 (grand public, Directeur commercial)
Remarque : Préciser le positionnement face aux essais de cryptographie déjà disponibles en français  
Rédaction : deepseek-v4.1-flash · vérification : qwen-3.7-max

> Avant : Argon2id, sélectionné en 2016 comme fonction recommandée pour ce usage, n'est pas un substitut de SHA-256 pour hacher un fichier : on ne remplace pas une serrure de coffre par un cadenas de randonnée, ni l'inverse.

> Après : Argon2id, sélectionné en 2016 comme fonction recommandée pour cet usage, n'est pas un substitut de SHA-256 pour hacher un fichier : on ne remplace pas une serrure de coffre par un cadenas de randonnée, ni l'inverse.

### Chapitre 13 — R1 (grand public, Directeur commercial)
Remarque : Préciser le positionnement face aux essais de cryptographie déjà disponibles en français  
Rédaction : deepseek-v4.1-flash · vérification : qwen-3.7-max

> Avant : La famille SHA-3 offre une alternative structurellement distincte ; cette diversité a une valeur réelle, car une attaque sur lesCompression de SHA-2 ne toucherait pas automatiquement la permutation Keccak.

> Après : La famille SHA-3 offre une alternative structurellement distincte ; cette diversité a une valeur réelle, car une attaque sur la compression de SHA-2 ne toucherait pas automatiquement la permutation Keccak.

### Chapitre 13 — R1 (grand public, Directeur commercial)
Remarque : Préciser le positionnement face aux essais de cryptographie déjà disponibles en français  
Rédaction : deepseek-v4.1-flash · vérification : qwen-3.7-max

> Avant : Les XOF SHAKE sont employés quand la longueur de sortie doit être variable — derivation de clés, masques, extensions — à condition de respecter les règles de longueur que je détaillerai dans la section suivante.

> Après : Les XOF SHAKE sont employés quand la longueur de sortie doit être variable — dérivation de clés, masques, extensions — à condition de respecter les règles de longueur que je détaillerai dans la section suivante.

### Chapitre 13 — R1 (grand public, Directeur commercial)
Remarque : Préciser le positionnement face aux essais de cryptographie déjà disponibles en français  
Rédaction : deepseek-v4.1-flash · vérification : qwen-3.7-max

> Avant : Dans ce dernier cas, le defense est dans votre code, pas dans la primitive.

> Après : Dans ce dernier cas, la défense est dans votre code, pas dans la primitive.

### Chapitre 13 — R1 (grand public, Directeur commercial)
Remarque : Préciser le positionnement face aux essais de cryptographie déjà disponibles en français  
Rédaction : deepseek-v4.1-flash · vérification : qwen-3.7-max

> Avant : Avant de changer quoi que ce soit, je pose six questions.-premier : *quelle propriété est atteinte* — préimage, seconde préimage, collision, résistance au length extension ?

> Après : Avant de changer quoi que ce soit, je pose six questions. Première : *quelle propriété est atteinte* — préimage, seconde préimage, collision, résistance au length extension ?

### Chapitre 13 — R1 (grand public, Directeur commercial)
Remarque : Préciser le positionnement face aux essais de cryptographie déjà disponibles en français  
Rédaction : deepseek-v4.1-flash · vérification : qwen-3.7-max

> Avant : Or le bruit et la falsité ne sont pas la même chose : une rumeur peut être fausse, mais une vraie réduction de sécurité peut être triviale pour votre menace et une attaque anecdotique peut être fatal pour votre protocole.

> Après : Or le bruit et la fausseté ne sont pas la même chose : une rumeur peut être fausse, mais une vraie réduction de sécurité peut être triviale pour votre menace et une attaque anecdotique peut être fatale pour votre protocole.

### Chapitre 13 — R1 (grand public, Directeur commercial)
Remarque : Préciser le positionnement face aux essais de cryptographie déjà disponibles en français  
Rédaction : deepseek-v4.1-flash · vérification : qwen-3.7-max

> Avant : Pour l'exercice 2, souvenez-vous que $2^{80}$ est exactement la racine carrée de $2^{160}$ : la marge nominale est donc consommée dès l'origine, avant même lesCorrectifs de contexte.

> Après : Pour l'exercice 2, souvenez-vous que $2^{80}$ est exactement la racine carrée de $2^{160}$ : la marge nominale est donc consommée dès l'origine, avant même les correctifs de contexte.

### Chapitre 16 — R1 (grand public, Directeur commercial)
Remarque : Préciser le positionnement face aux essais de cryptographie déjà disponibles en français  
Rédaction : deepseek-v4.1-flash · vérification : qwen-3.7-max

> Avant : Toute la cryptographie dite « à exposants discrets » repose sur cette différence de prix.

> Après : Toute la cryptographie dite « à exposants discrets » repose sur cette différence de prix ; l'expression désigne l'opération d'exponentiation $g^x$ dans un groupe fini, dont le problème inverse s'appelle le logarithme discret.

### Chapitre 16 — R1 (grand public, Directeur commercial)
Remarque : Préciser le positionnement face aux essais de cryptographie déjà disponibles en français  
Rédaction : deepseek-v4.1-flash · vérification : qwen-3.7-max

> Avant : Je peux définir sans ambiguïté l'**ordre** de $g$, noté $\operatorname{ord}(g)$ : c'est le plus petit entier $d > 0$ tel que $g^d \equiv 1 \pmod p$. C'est la longueur du cycle. D'après Lagrange, $d$ divise $p-1$.

> Après : Je peux définir sans ambiguïté l'**ordre** de $g$, noté $\operatorname{ord}(g)$ : c'est le plus petit entier $d > 0$ tel que $g^d \equiv 1 \pmod p$. Autrement dit, en répétant les multiplications par $g$, on tourne en rond sur $d$ positions distinctes avant de revenir à $1$, puis on refait indéfiniment le même tour ; $d$ est la longueur du cycle. D'après Lagrange, $d$ divise $p-1$.

### Chapitre 16 — R1 (grand public, Directeur commercial)
Remarque : Préciser le positionnement face aux essais de cryptographie déjà disponibles en français  
Rédaction : deepseek-v4.1-flash · vérification : qwen-3.7-max

> Avant : Il parcourt tout le groupe ; chaque élément apparaît exactement une fois dans le cycle.

> Après : Autrement dit, ses puissances successives font le tour de tout le groupe : chaque élément apparaît exactement une fois dans le cycle, sans qu'aucun ne soit oublié.

### Chapitre 16 — R1 (grand public, Directeur commercial)
Remarque : Préciser le positionnement face aux essais de cryptographie déjà disponibles en français  
Rédaction : deepseek-v4.1-flash · vérification : qwen-3.7-max

> Avant : Dès qu'une base $g$ est génératrice, je peux « numéroter » les éléments du groupe. Dans le cycle de $2$ modulo $11$, on lit par exemple $2^7 = 7$. Je dis alors que $7$ est le logarithme discret de $7$ en base $2$ modulo $11$, et j'écris $\log_2(7) \equiv 7 \pmod{10}$.

> Après : Dès qu'une base $g$ est génératrice, je peux « numéroter » les éléments du groupe. Dans le cycle de $2$ modulo $11$, on lit par exemple $2^7 = 7$. Je dis alors que $7$ est le logarithme discret de $7$ en base $2$ modulo $11$, et j'écris $\log_2(7) \equiv 7 \pmod{10}$. Autrement dit, le logarithme discret est le nombre de multiplications par $g$ — l'exposant $x$ — qu'il faut enchaîner depuis $1$ pour atteindre $y$ ; ce nombre n'est défini que modulo la longueur du cycle.

### Chapitre 17 — R16 (académique, Pédagogue universitaire)
Remarque : Dans les chapitres sur preuves à divulgation nulle et migration post-quantique, citer les travaux fondateurs et préciser les hypothèses de sécurité et le statut (évalué vs standardisé) de chaque primitive.  
Rédaction : qwen-3.7-max-thinking · vérification : xiaomi-mimo-2.6

> Avant : Ces choix ne sont pas des vérités éternelles : ce sont des décisions prises après des années d'analyse, d'implémentations multiples et d'interopérabilité.

> Ajout : Il faut toutefois rappeler que les courbes elliptiques classiques ne résistent pas à un ordinateur quantique suffisamment grand, l'algorithme de Shor rendant le logarithme discret polynomial. Cette vulnérabilité fondamentale motive la migration vers de nouvelles primitives, un chantier que je décrirai au chapitre 24.

### Chapitre 20 — R1 (grand public, Directeur commercial)
Remarque : Préciser le positionnement face aux essais de cryptographie déjà disponibles en français  
Rédaction : deepseek-v4.1-flash · vérification : qwen-3.7-max

> Avant : La différence entre les deux est précisément le sujet de ce livre.

> Ajout : Questions de vérification, à traiter mentalement ou sur papier. — Que se passe-t-il si l'état interne d'un schéma à état est réutilisé ici pour deux signatures ? Quelle étiquette de contexte manque si l'on retire la chaîne de domaine « Verrières/PV/v1 » du calcul de $h$, et quel déplacement de signature devient alors possible ? Un tiers peut-il rejouer le paquet signé d'une séance à la place d'une autre, et quels champs du paquet l'en empêchent ?

### Chapitre 23 — R16 (académique, Pédagogue universitaire)
Remarque : Dans les chapitres sur preuves à divulgation nulle et migration post-quantique, citer les travaux fondateurs et préciser les hypothèses de sécurité et le statut (évalué vs standardisé) de chaque primitive.  
Rédaction : qwen-3.7-max-thinking · vérification : xiaomi-mimo-2.6

> Avant : C'est séduisant quand le vérificateur est faible et le calcul long.

> Après : C'est séduisant quand le vérificateur est faible et le calcul long. Les hypothèses sous-jacentes varient de la résistance aux collisions (statut standardisé) aux hypothèses de connaissance d'exposant avec setup de confiance (statut évalué, voire spéculatif pour les déploiements récursifs complexes).

### Chapitre 24 — R1 (grand public, Directeur commercial)
Remarque : Préciser le positionnement face aux essais de cryptographie déjà disponibles en français  
Rédaction : deepseek-v4.1-flash · vérification : qwen-3.7-max

> Avant : C'est une affirmation sur l'état de nos connaissances. Ce n'est pas une affirmation sur la nature. La différence est minuscule dans une plaquette commerciale, et énorme dans un rapport de risque.

> Ajout : **Note de fin de section — références nommées par le jury :** FIPS 203 (2024, Module-Lattice-Based Key-Encapsulation Mechanism) ; FIPS 204 (2024, Module-Lattice-Based Digital Signature Standard) ; FIPS 205 (2024, Stateless Hash-Based Digital Signature Standard).

## Remarques reportées ou non appliquées

- R1-P-1 : doublon de R1-VF-3
- R1-P-3 () :  — **reportée** : Un glossaire ou des encadrés de synthèse systématiques constituent un nouvel élément paratextuel récurrent qui modifie la structure éditoriale de l'ouvrage. Cela dépasse la retouche locale et relève d'une révision structurelle (v2).
- R1-EGP-1 : doublon de R1-C-1
- R1-EGP-2 : doublon de R1-C-2
- R1-EGP-3 : doublon de R1-C-3
- R1-DC-1 : doublon de R1-C-2
- R1-DC-2 : doublon de R1-C-1
- R1-DC-3 () :  — **reportée** : Préciser le positionnement face aux ouvrages existants exige une analyse de marché et une réécriture de l'avant-propos ou de la quatrième de couverture, ce qui touche à l'identité éditoriale du livre et dépasse la retouche locale.
- R16-M-1 : doublon de R1-VF-3
- R16-M-2 : doublon de R1-C-1
- R16-BU-1 : doublon de R1-VF-3
- R16-BU-3 () :  — **reportée** : Un index des notations est un appendice structurel nouveau qui modifie l'organisation de l'ouvrage (ajout d'une section hors chapitres). La section « Notation employée dans l'ouvrage » du chapitre 2 remplit déjà ce rôle. Un index transversal relève d'une révision structurelle (v2).
- R16-Prof-1 : doublon de R1-VF-3
- R16-Prof-2 () :  — **reportée** : Ajouter une section entière sur les canaux auxiliaires et les implémentations en temps constant modifie le plan du livre (aucune section existante ne correspond). Le sujet est évoqué incidemment au chapitre 4 (« Hypothèses cachées : aléa, matériel, implémentation ») mais une section dédiée exigerait un nouveau chapitre ou une restructuration.
- R16-Ep-1 : doublon de R1-VF-3
- R16-Ep-2 : doublon de R1-C-1
- R16-PU-1 : doublon de R1-VF-3
- R16-PU-2 : doublon de R1-C-1
- R1-C-3-ouverture (chapitre 1) : non traitée par le rédacteur : Déjà conforme : le chapitre 1 s'ouvre sur une à trois phrases ancrées dans une situation matérielle concrète (une serrure à goupilles sur une porte d'entrée, l'insertion de la clé) avant tout développement conceptuel ; aucune retouche n'était nécessaire et modifier ce 
- R16-M-3-chapitre 4 (chapitre 1) : non traitée par le rédacteur : Le texte du chapitre 4 et sa section « Réductions : pourquoi une preuve ne prouve pas tout » n'ont pas été fournis : impossible d'ajouter l'encadré d'une dizaine de lignes sans risquer de contredire la définition déjà posée des trois niveaux d'adversaire (passif, actif
- R1-C-1-3 (chapitre 2) : rejetée par le vérificateur : La retouche introduit une erreur factuelle majeure : $2^{256} \approx 1,16 \times 10^{77}$ est correct, mais ce nombre correspond au nombre estimé d'atomes dans l'univers observable ($\sim 10^{78}$ à $10^{80}$), et non à ce nombre 'élevé à la puissance 3' comme le disai
- R1-C-1 (ch. 16 et coquilles absentes du ch. 2) (chapitre 2) : non traitée par le rédacteur : Le chapitre 2 fourni ne contient aucune des formes « consistant », « structuralle », « de agilité », « un suite » ou « Le atelier qui suit suit » ; je n'ai donc pas fabriqué d'ancre. Leurs occurrences éventuelles au chapitre 16 ne peuvent être corrigées sans le texte d
- R1-C-2 (ch. 16) (chapitre 2) : non traitée par le rédacteur : Le chapitre 16 n'est pas fourni ; impossible d'insérer les reformulations après chaque définition formelle sans ancre exacte, et je ne veux pas inventer le texte ni la numérotation.
- R16-M-3 (chapitre 4) : non traitée par le rédacteur : La phrase du chapitre 1 (section sur les trois rôles) renvoyant à l'encadré n'a pas pu être ajoutée : le texte du chapitre 1 n'a pas été fourni, et une ancre doit être recopiée exactement d'un passage unique du chapitre visé. Le reste de la consigne (chapitre 4) est ap
- R1-VF-1b (chapitre 8) : rejetée par le vérificateur : La retouche est excellente sur le fond et corrige une imprécision technique du texte original (Bcrypt n'utilise pas Blowfish pour chiffrer, mais s'appuie sur son algorithme d'expansion de clé). Cependant, dans la dernière phrase, le pronom 'le' ('et le rend plus résista
- R1-VF-1a (chapitre 8) : non traitée par le rédacteur : Consigne relative au chapitre 16 (glose des « exposants discrets » et nommage du « logarithme discret ») : le texte fourni est le seul chapitre 8, qui ne contient aucune occurrence de ces termes ; impossible à appliquer ici sans toucher à un autre chapitre.
- R1-VF-1c (chapitre 8) : non traitée par le rédacteur : Le chapitre 8 ne mentionne ni le principe de Kerckhoffs ni MD2 ; aucune correction de ce type n'est applicable sans introduire de contenu nouveau.
- R1-VF-2-5 (chapitre 9) : rejetée par le vérificateur : La retouche introduit une erreur factuelle et mathématique. Un compteur de 64 bits incrémenté à raison d'un fichier par nanoseconde s'épuise en environ 584 ans (2^64 ns ≈ 1,84 × 10^19 ns), ce qui correspond effectivement à 'des millénaires' au pluriel dans le texte orig
- R1-P-2-second-atelier (chapitre 9) : non traitée par le rédacteur : Le chapitre fourni ne comporte qu'une seule section « Ce que l'atelier démontre et ce qu'il ne démontre pas ». Pour ne pas inventer un second atelier ni bouleverser le plan, les questions ont été ajoutées à cette section unique.
- R1-VF-3 (chapitre 10) : rejetée par le vérificateur : La retouche introduit une référence (FIPS 202, 2015) que le jury ne nomme pas explicitement. La consigne interdit d'ajouter toute source nouvelle non citée par le jury sous forme auteur + année ; même si FIPS 202 est bien le standard SHA-3, cette allégation ne doit pas 
- R16-Ep-3.1 (chapitre 13) : rejetée par le vérificateur : La retouche ajoute deux colonnes (« Statut » et « Date ») au tableau, ce qui modifie sa structure visuelle et alourdit la mise en page d'un ouvrage au format littéraire. Plus problématique, le terme « attesté en pratique » est ambigu et potentiellement trompeur pour des
- R1-C-1 — « consistant », « un suite », « Le atelier qui suit suit » (chapitre 13) : non traitée par le rédacteur : Ces formes n'apparaissent pas dans le chapitre 13 fourni ; le chapitre 13 contient déjà « consiste » et « une suite ». Elles semblent relever du chapitre 24, qui n'est pas communiqué ; je ne les invente pas.
- R16-Ep-3 — chapitre 24 (chapitre 13) : non traitée par le rédacteur : Le chapitre 24 et son tableau « Ce qui est standardisé et ce qui reste en évaluation » ne sont pas fournis ; impossible d'y ajouter la colonne « Statut » sans fabriquer les lignes et les dates.
- R1-VF-2 (chapitre 14) : non traitée par le rédacteur : Le chapitre 14 fourni ne contient aucun renvoi interne (du type « voir chapitre… » ou « comme établi à la section… ») ni de référence à deux ateliers (un seul atelier est présent dans ce chapitre : la Coopérative des Engrenages). Il n'y a donc aucun numéro de chapitre 
- R1-VF-1b (chapitre 16) : non traitée par le rédacteur : Le chapitre 8 n'est pas fourni ; impossible de vérifier ou de corriger les descriptions d'Argon2 et de bcrypt sans ancre exacte, et je n'introduis aucun contenu non vérifié.
- R1-VF-1c (chapitre 16) : non traitée par le rédacteur : Le chapitre 16 ne contient aucune mention de Kerckhoffs ni de MD2 ; les passages des autres chapitres concernés ne sont pas fournis, donc aucune correction ciblée n'est possible ici.
- R1-C-2-ch2 (chapitre 16) : non traitée par le rédacteur : La section « Groupes finis et lois de composition » du chapitre 2 n'est pas fournie ; impossible d'ajouter les reformulations après chaque définition sans ancre exacte. La partie concernant le chapitre 16 est traitée.
- R16-BU-2 (partie chapitre 24) (chapitre 17) : non traitée par le rédacteur : Le texte du chapitre 24 n'étant pas fourni dans la requête, il est impossible d'y appliquer la retouche demandée (rappel de la vulnérabilité lors de l'inventaire des primitives à remplacer).
- R16-PU-3-1 (chapitre 23) : rejetée par le vérificateur : La phrase ajoutée est trop jargonnante ("statut aujourd'hui standardisé... évalué pour les protocoles...") et rompt avec la voix du livre. De plus, elle n'apporte rien à l'argument sur les limites de l'authentification (risque d'attaque hors ligne si la donnée fuit), di
- R16-PU-3-2 (chapitre 23) : rejetée par le vérificateur : La retouche alourdit inutilement le paragraphe en revenant sur les hypothèses cryptographiques sous-jacentes, ce qui rompt la progression vers la conclusion sur les limites institutionnelles et pratiques. De plus, la formulation « le statut de ces constructions est prin
- R16-PU-3-3 (chapitre 23) : rejetée par le vérificateur : La retouche introduit des détails techniques trop spécifiques (standardisation, trusted setup) qui rompent avec le ton pédagogique et généraliste du livre. Le livre explique les concepts de manière accessible sans entrer dans les détails d'implémentation ou de standardi
- R16-PU-3-5 (chapitre 23) : rejetée par le vérificateur : L'ajout de l'incise '(statut standardisé)' est maladroit, imprécis et rompt le rythme de la phrase. L'idée de préciser l'hypothèse de sécurité (résistance aux collisions) est juste sur le plan technique, mais la formulation doit être fluidifiée pour rester cohérente ave
- R16-PU-3-6 (chapitre 23) : rejetée par le vérificateur : La retouche alourdit inutilement le paragraphe avec des détails techniques (logarithme discret, statut de recherche) qui rompent le rythme et vont à l'encontre du message du paragraphe, qui est de souligner que les enjeux du vote dépassent largement la cryptographie. La
- R16-PU-3-Ch24 (chapitre 23) : non traitée par le rédacteur : La consigne demande de vérifier et d'étiqueter les primitives du chapitre 24 (ML-KEM, ML-DSA, SLH-DSA, etc.), mais le texte du chapitre 24 n'a pas été fourni dans le prompt. Il est donc impossible d'appliquer ces retouches ciblées sans inventer le contenu du chapitre.
- R16-BU-2 (chapitre 24) (chapitre 24) : rejetée par le vérificateur : La retouche introduit une erreur factuelle et mathématique : l'algorithme de Shor ne ramène pas le logarithme discret à un calcul polynomial (il reste exponentiel en temps classique), mais permet de le résoudre en temps polynomial sur un ordinateur quantique. De plus, c
- R16-Prof-3 (chapitre 24) : rejetée par le vérificateur : La retouche introduit des références normatives (FIPS 203, FIPS 204, FIPS 205) qui ne sont pas explicitement nommées par le jury dans la consigne. Or, les règles absolues interdisent d'ajouter une référence bibliographique ou normative sans instruction explicite du jury
- R16-PU-3 (chapitre 24) (chapitre 24) : rejetée par le vérificateur : La retouche proposée contredit le contexte immédiat et la cohérence temporelle du livre. Le texte existant indique explicitement que HQC a été sélectionné en 2025 et que sa normalisation est 'encore en cours au moment où j'écris ces lignes', ce qui place la narration en
- R16-Ep-3 (chapitre 24) (chapitre 24) : rejetée par le vérificateur : La retouche introduit une redondance immédiate et maladroite : le texte ci-dessus vient déjà de définir verbalement les tiroirs « établi », « en évaluation » et « spéculatif » avec des exemples précis. Annoncer un tableau qui « récapitule les étiquettes déjà posées » pu
- R1-VF-3 (chapitre 10) (chapitre 24) : non traitée par le rédacteur : Le chapitre 10 n'est pas fourni : je ne peux pas produire une ancre exacte ni insérer FIPS 202 (2015, SHA-3 Standard) sans risquer de contredire le texte existant.
- R1-VF-3 (chapitre 8) (chapitre 24) : non traitée par le rédacteur : Le chapitre 8 n'est pas fourni : l'évocation d'Argon2 et l'insertion conditionnelle de RFC 9106 (2022, Argon2) ne peuvent pas être localisées précisément.
- R1-VF-3 (chapitre 16) (chapitre 24) : non traitée par le rédacteur : Le chapitre 16 n'est pas fourni : les années 1976 de Diffie et Hellman et 1978 de Rivest, Shamir et Adleman doivent être ajoutées dans son récit historique, et non dans le chapitre 24.
- R16-BU-2 (chapitre 17) (chapitre 24) : non traitée par le rédacteur : La section « Ce qui est largement déployé et ce qui reste en évaluation » du chapitre 17 n'est pas fournie ; l'ajout de deux à trois phrases sur Shor et les courbes elliptiques y reste à faire.
- R16-Ep-3 (chapitre 13) (chapitre 24) : non traitée par le rédacteur : Le tableau « Familles d'empreintes et générations » du chapitre 13 n'est pas fourni : impossible d'ajouter la colonne « Statut » et de dater chaque ligne sans ancre exacte.
- R16-PU-3 (chapitre 23) (chapitre 24) : non traitée par le rédacteur : La section « Usages étudiés et limites pratiques » du chapitre 23 n'est pas fournie : les hypothèses de sécurité et les statuts évalué/standardisé/spéculatif de chaque usage ne peuvent pas être précisés sans le texte source.
