# Corrigés détaillés des exercices

Chaque corrigé a été rédigé puis relu par un second correcteur ; les calculs numériques ont été recalculés. Pour les exercices expérimentaux, le corrigé décrit la démarche et les résultats attendus, sans inventer de mesures.

## Chapitre 1 — Une serrure n'est pas un secret, c'est une relation

### Exercice 1 — Les scénarios de Verrières

## Objectif pédagogique
Identifier, pour chaque scénario, les propriétés cryptographiques primordiales parmi les quatre définies au chapitre 1 : **confidentialité**, **intégrité**, **authenticité**, **fraîcheur**. La méthode consiste à se placer du point de vue de l'adversaire et à se demander : *quelle action hostile le système doit-il rendre stérile ?*

---

### Scénario A — Capteur de pollution

**Menace principale :** faire croire à une fausse alerte sanitaire.

**Analyse étape par étape :**
1. La mesure de pollution est une donnée d'intérêt public → la **confidentialité** n'est *pas* prioritaire (chiffrer n'apporte rien).
2. Si l'adversaire modifie la valeur en transit (par exemple $\text{PM}_{2.5} = 12 \to 250$), il déclenche une fausse alerte → **intégrité** indispensable.
3. Si l'adversaire injecte un paquet fabriqué depuis un ordinateur portable, le serveur doit pouvoir le rejeter → **authenticité** indispensable (la donnée doit provenir du capteur officiel de la mairie).
4. Si l'adversaire rejoue un ancien paquet légitime capturé lors d'un incendie passé, il paralyse la ville aujourd'hui → **fraîcheur** indispensable (horodatage signé ou compteur incrémental).

**Réponse modèle :**
> Propriétés primordiales : **intégrité + authenticité + fraîcheur**. La confidentialité est secondaire. Un schéma adapté est un code d'authentification de message (MAC) ou une signature, couplé à un *nonce* ou un compteur.

**Erreur fréquente :** répondre « confidentialité » par réflexe. Une donnée publique n'a pas besoin d'être chiffrée ; la vraie menace est la falsification.

---

### Scénario B — Vote électronique municipal

**Menace principale :** connaître le choix individuel d'un citoyen ou altérer le scrutin.

**Analyse étape par étape :**
1. Le secret du vote est le pilier démocratique → **confidentialité** absolue du bulletin (y compris vis-à-vis de l'administrateur serveur).
2. Le bulletin ne doit pas être modifié en transit → **intégrité**.
3. Seuls les électeurs légitimes doivent pouvoir voter, et une seule fois → **authenticité** de l'électeur.
4. Paradoxe central : l'authentification de l'électeur et l'anonymat du bulletin doivent être **cryptographiquement découplés** (sinon on reconstruit le lien identité↔vote, ce qui brise la confidentialité).
5. La fraîcheur est utile (empêcher le rejeu d'un ancien bulletin) mais moins critique que les trois autres.

**Réponse modèle :**
> Propriétés primordiales : **confidentialité + intégrité + authenticité**, avec une contrainte architecturale forte : le lien identité↔bulletin doit être rompu. C'est un cas d'usage typique des preuves à divulgation nulle ou du chiffrement homomorphe partiel (explorés plus loin dans le livre).

**Erreur fréquente :** oublier le découplage. Un système qui authentifie puis chiffre séquentiellement garde une trace du lien et trahit le secret du vote.

---

### Scénario C — Télépéage autoroutier

**Menace principale :** enregistrer le signal radio du badge pour passer gratuitement plus tard.

**Analyse étape par étape :**
1. L'identité du badge et le débit du bon compte sont nécessaires → **authenticité** + **intégrité**.
2. La confidentialité est secondaire (le montant et l'heure de passage ne sont pas des secrets d'État).
3. L'attaque décrite est explicitement une **attaque par rejeu** : le signal est valide, signé, intact, mais *ancien*. Seule la **fraîcheur** la bloque.
4. Solution technique : la barrière émet un *nonce* (défi aléatoire) à chaque passage ; le badge doit signer ce *nonce*. Un signal enregistré ne correspondra plus au défi du lendemain.

**Réponse modèle :**
> Propriété primordiale : **fraîcheur** (verrou temporel). L'authenticité et l'intégrité sont nécessaires mais insuffisantes sans un mécanisme anti-rejeu (*nonce* ou horodatage serré).

**Erreur fréquente :** se concentrer sur le chiffrement du signal radio. Ce n'est pas la confidentialité qui manque, c'est l'ancrage temporel du message.

---

### Synthèse sous forme de tableau

| Scénario | Confidentialité | Intégrité | Authenticité | Fraîcheur |
|----------|:-:|:-:|:-:|:-:|
| A — Capteur | secondaire | **primordiale** | **primordiale** | **primordiale** |
| B — Vote | **primordiale** | **primordiale** | **primordiale** | utile |
| C — Télépéage | secondaire | nécessaire | nécessaire | **primordiale** |

**Critère d'une bonne réponse :** chaque propriété est justifiée par une action hostile précise de l'adversaire, pas par un réflexe « il faut tout chiffrer ».

### Exercice 3 — La carte des régimes

## Objectif pédagogique
Savoir classer une technique cryptographique dans l'un des trois régimes de maturité définis au chapitre 1 — **Établi**, **En développement**, **Spéculatif** — et justifier ce classement par des critères objectifs (années d'analyse, coût de calcul, taille des clés, standardisation, déploiement).

> ⚠️ **Règle importante** : cet exercice est ouvert et demande une recherche documentaire. Le corrigé ci-dessous propose une *réponse modèle* cohérente avec l'état de l'art au moment de la rédaction. Les standards (ANSSI, NIST) évoluent : un étudiant doit vérifier les publications récentes avant de soumettre.

---

### Tableau comparatif (réponse modèle)

| Technique | Régime actuel | Cas d'usage principal | Raison du classement |
|---|---|---|---|
| **Signatures sur courbes elliptiques** (ECDSA, EdDSA / Ed25519) | **Établi** | TLS (le cadenas du web), SSH, certificats numériques, cryptomonnaies, authentification de mises à jour | Des décennies d'analyse publique ; clés minuscules (256 bits pour 128 bits de sécurité) ; implémentations rapides et standardisées (Ed25519 élimine les pièges de *nonce*) ; audité par le NIST, l'ANSSI et l'IETF. |
| **Chiffrement entièrement homomorphe** (FHE) | **Spéculatif** (transition très précoce) | Calcul délégué sur données sensibles : cloud computing, recherche médicale collaborative, analyse financière sans exposition des données brutes | *Overhead* de calcul massif (parfois $10^{3}$ à $10^{5} \times$ plus lent que le clair) ; taille des chiffrés explosive ; mathématiques brillantes (réseaux euclidiens, *bootstrapping*) mais implémentations matérielles et logicielles non matures pour un déploiement transparent à grande échelle. |

---

### Justifications détaillées

#### Signatures sur courbes elliptiques → régime **Établi**

- **Historique** : ECDSA standardisé dès la fin des années 1990 ; Ed25519 publié en 2011 et largement adopté.
- **Résistance éprouvée** : le problème du logarithme discret sur courbe elliptique (ECDLP) est étudié depuis plus de 40 ans sans rupture algorithmique majeure (hors quantique).
- **Efficacité** : une signature Ed25519 tient en 64 octets, la clé publique en 32 octets — idéal pour les protocoles à forte volumétrie.
- **Standardisation** : recommandé par l'ANSSI (référentiel RGS) et le NIST (FIPS 186-5).

*Note de prudence :* face à l'ordinateur quantique, ECDSA et EdDSA **tomberont** (algorithme de Shor). Ils restent établis *aujourd'hui*, mais doivent être combinés en mode hybride avec du post-quantique pour les systèmes à longue durée de vie.

#### Chiffrement entièrement homomorphe → régime **Spéculatif**

- **Fondation théorique** : premier schéma pratique de Gentry en 2009 — très récent à l'échelle de la cryptographie.
- **Idée** : calculer directement sur des données chiffrées, sans jamais les déchiffrer (propriété $\text{Dec}(f(\text{Enc}(m))) = f(m)$).
- **Freins pratiques** : le *bootstrapping* (réduction du bruit accumulé dans les chiffrés) reste extrêmement coûteux ; les bibliothèques disponibles demandent une expertise pointue.
- **Standardisation en cours** : des groupes de normalisation existent, mais aucun standard de la trempe d'AES ou d'Ed25519 n'est encore acté.
- **Usage actuel** : projets pilotes, recherche, fonctionnalités annexes — jamais en cœur de système critique.

---

### Critères d'une bonne réponse

1. **Le classement est cohérent avec la définition du chapitre** :
   - Établi = décennies d'analyse + standardisation + déploiement massif.
   - En développement = fondations solides, standardisation récente, déploiement en cours.
   - Spéculatif = mathématiques fascinantes mais paramètres, preuves ou implémentations encore fragiles.
2. **Chaque régime est justifié par au moins un critère objectif** (années, taille, coût, standard).
3. **Le cas d'usage est réaliste** et correspond au régime (on ne déploie pas du spéculatif en cœur de système bancaire critique).
4. **Aucune référence inventée** : citer uniquement des standards ou schémas vérifiables (NIST FIPS, ANSSI RGS, RFC IETF, schémas publiés).

### Erreurs fréquentes

- **Classer FHE comme « établi »** au motif qu'il est médiatisé : la maturité médiatique ≠ la maturité cryptographique.
- **Oublier la menace quantique** pour les courbes elliptiques : un étudiant avancé peut ajouter une mention « établi *classique*, à migrer en hybride post-quantique ».
- **Confondre FHE et chiffrement homomorphe partiel** : certaines briques (Paillier, addition sur ElGamal) sont plus matures que le FHE complet et pourraient relever du régime « en développement » selon les cas d'usage.

---

### Variante attendue (recherche documentaire)

Si un étudiant consulte les publications récentes du NIST ou de l'ANSSI, il peut légitimement placer certains schémas FHE optimisés en **« en développement »** (transition précoce), à condition de le justifier par une référence précise (standard en cours de finalisation, bibliothèque audité, etc.). L'important est la **cohérence entre le classement et la justification**, pas le classement lui-même.

## Chapitre 2 — Bits, groupes et fonctions : le minimum mathématique

### Exercice 1 — Groupe multiplicatif modulo 7 et ordres d'éléments

**Objectif.** Vérifier les quatre propriétés d'un groupe pour $(G, \times \bmod 7)$ avec $G = \{1, 2, 3, 4, 5, 6\}$, puis calculer l'ordre de $2$ et de $6$.

---

### 1. Vérification des quatre propriétés de groupe

**1.1 Fermeture.** On doit montrer que pour tous $a, b \in G$, le produit $a \times b \bmod 7$ appartient encore à $G$. L'ensemble $G$ contient exactement les entiers de $1$ à $6$, c'est-à-dire tous les entiers non nuls modulo $7$. Or $7$ est un nombre premier. Une propriété fondamentale des nombres premiers est que si $7 \nmid a$ et $7 \nmid b$, alors $7 \nmid (a \times b)$ (c'est le lemme d'Euclide). Autrement dit, le produit de deux entiers non divisibles par $7$ n'est jamais divisible par $7$. Le reste de la division de $a \times b$ par $7$ est donc un entier compris entre $1$ et $6$, donc un élément de $G$. La fermeture est satisfaite.

**1.2 Associativité.** Pour tous $a, b, c \in G$, on a $(a \times b) \times c = a \times (b \times c)$ dans $\mathbb{Z}$, et cette égalité est préservée par passage au reste modulo $7$. Donc $(a \cdot b) \cdot c = a \cdot (b \cdot c)$ dans $(G, \times \bmod 7)$. L'associativité est satisfaite.

**1.3 Élément neutre.** On cherche $e \in G$ tel que $e \cdot a = a \cdot e = a$ pour tout $a \in G$. L'entier $1$ convient : pour tout $a$, $1 \times a \bmod 7 = a$ et $a \times 1 \bmod 7 = a$. L'élément neutre est donc $e = 1 \in G$.

**1.4 Inverse.** Pour chaque $a \in G$, on cherche $a^{-1} \in G$ tel que $a \times a^{-1} \equiv 1 \pmod{7}$. On peut les déterminer par recherche directe :

- $1 \times 1 = 1 \equiv 1 \pmod{7}$, donc $1^{-1} = 1$.
- $2 \times 4 = 8 \equiv 1 \pmod{7}$, donc $2^{-1} = 4$.
- $3 \times 5 = 15 \equiv 1 \pmod{7}$, donc $3^{-1} = 5$.
- $4 \times 2 = 8 \equiv 1 \pmod{7}$, donc $4^{-1} = 2$.
- $5 \times 3 = 15 \equiv 1 \pmod{7}$, donc $5^{-1} = 3$.
- $6 \times 6 = 36 \equiv 1 \pmod{7}$, donc $6^{-1} = 6$.

Chaque élément de $G$ possède bien un inverse dans $G$.

**Conclusion.** Les quatre propriétés (fermeture, associativité, élément neutre, inverse) sont vérifiées : $(G, \times \bmod 7)$ est un groupe. Il est fini d'ordre $|G| = 6$ et abélien (la multiplication est commutative). On le note $\mathbb{Z}_7^*$.

---

### 2. Ordre de l'élément $2$

L'ordre d'un élément $a$ dans un groupe multiplicatif est le plus petit entier positif $k$ tel que $a^k = e$, où $e = 1$ ici. On calcule les puissances successives de $2$ modulo $7$ :

- $2^1 = 2$
- $2^2 = 4$
- $2^3 = 2 \times 4 = 8 \equiv 1 \pmod{7}$

Le plus petit entier $k$ tel que $2^k \equiv 1 \pmod{7}$ est $k = 3$.

$$\boxed{\text{ord}(2) = 3}$$

**Vérification avec le théorème de Lagrange.** L'ordre d'un élément divise l'ordre du groupe. Ici $3$ divise bien $6 = |G|$, ce qui est cohérent.

---

### 3. Ordre de l'élément $6$

On calcule les puissances successives de $6$ modulo $7$. Remarquons d'abord que $6 \equiv -1 \pmod{7}$, ce qui simplifie les calculs :

- $6^1 = 6 \equiv -1 \pmod{7}$
- $6^2 = 36 \equiv 1 \pmod{7}$ (ou directement $(-1)^2 = 1$)

Le plus petit entier $k$ tel que $6^k \equiv 1 \pmod{7}$ est $k = 2$.

$$\boxed{\text{ord}(6) = 2}$$

**Vérification avec le théorème de Lagrange.** $2$ divise bien $6$, cohérent.

---

### 4. Résumé et remarques pédagogiques

| Élément $a$ | $a^1$ | $a^2$ | $a^3$ | $a^4$ | $a^5$ | $a^6$ | Ordre |
|-------------|-------|-------|-------|-------|-------|-------|-------|
| $2$         | $2$   | $4$   | $1$   | —     | —     | —     | $3$   |
| $6$         | $6$   | $1$   | —     | —     | —     | —     | $2$   |

**À retenir.**
- Dans un groupe fini, l'ordre de tout élément divise l'ordre du groupe (Lagrange). Les ordres possibles dans $\mathbb{Z}_7^*$ sont donc les diviseurs de $6$ : $1, 2, 3, 6$.
- L'élément $3$, étudié dans le cours, a pour ordre $6$ et est un **générateur** du groupe : ses puissances engendrent tout $G$.
- Les éléments $2$ et $6$ ne sont **pas** des générateurs : leurs puissances ne parcourent qu'un sous-groupe strict de $G$.

### Exercice 2 — Principe des tiroirs et non-injectivité

**Objectif.** Montrer que si $|X| = n$, $|Y| = m$ et $n > m$, alors aucune fonction $f : X \to Y$ n'est injective.

---

### 1. Rappel des définitions

- **Fonction** $f : X \to Y$ : à chaque élément $x \in X$, $f$ associe exactement un élément $f(x) \in Y$.
- **Injective** : $f$ est injective si pour tous $x_1, x_2 \in X$, $x_1 \neq x_2 \implies f(x_1) \neq f(x_2)$. De façon équivalente (par contraposée), $f(x_1) = f(x_2) \implies x_1 = x_2$.
- **Principe des tiroirs de Dirichlet.** Si l'on répartit $n$ objets dans $m$ tiroirs avec $n > m$, alors au moins un tiroir contient au moins deux objets.

---

### 2. Démonstration par l'absurde

Supposons, pour obtenir une contradiction, qu'il existe une fonction $f : X \to Y$ qui soit **injective**, avec $|X| = n$, $|Y| = m$ et $n > m$.

**Étape 1 : image d'une fonction injective.** Si $f$ est injective, alors des éléments distincts de $X$ ont des images distinctes dans $Y$. Puisque $X$ contient $n$ éléments deux à deux distincts, leurs $n$ images $f(x)$ pour $x \in X$ sont elles aussi deux à deux distinctes.

**Étape 2 : cardinal de l'image.** L'ensemble image $f(X) = \{ f(x) \mid x \in X \}$ contient donc exactement $n$ éléments distincts : $|f(X)| = n$.

**Étape 3 : contrainte d'inclusion.** Par définition de $f$, toutes les images appartiennent à $Y$, donc $f(X) \subseteq Y$. Pour des ensembles finis, une inclusion implique une inégalité sur les cardinaux : $|f(X)| \leq |Y|$, soit $n \leq m$.

**Étape 4 : contradiction.** On a obtenu $n \leq m$, ce qui contredit l'hypothèse $n > m$. La supposition initiale est donc fausse.

**Conclusion.** Toute fonction $f : X \to Y$ avec $|X| > |Y|$ n'est **pas** injective. Elle admet au moins une **collision**, c'est-à-dire qu'il existe $x_1 \neq x_2$ dans $X$ tels que $f(x_1) = f(x_2)$.

$$\boxed{n > m \implies \text{aucune fonction } f : X \to Y \text{ n'est injective.}}$$

---

### 3. Reformulation par le principe des tiroirs (preuve directe)

On peut aussi raisonner directement, sans passer par l'absurde, en appliquant le principe des tiroirs tel qu'énoncé dans le chapitre :

- **Tiroirs** : les $m$ éléments de $Y$.
- **Pigeons** : les $n$ éléments de $X$.
- **Règle de répartition** : chaque pigeon $x$ va dans le tiroir $f(x)$.

Puisqu'il y a $n$ pigeons et seulement $m$ tiroirs avec $n > m$, le principe des tiroirs garantit qu'au moins un tiroir contient au moins deux pigeons. Autrement dit, il existe $y \in Y$ et $x_1 \neq x_2$ dans $X$ tels que $f(x_1) = f(x_2) = y$. Une telle paire $(x_1, x_2)$ est une collision, donc $f$ n'est pas injective. $\blacksquare$

---

### 4. Remarques pédagogiques

- **Ordre de grandeur.** L'énoncé ne demande aucune hypothèse supplémentaire sur $f$ : le résultat est purement combinatoire et vaut pour *toute* fonction, aussi maligne soit-elle. C'est exactement le phénomène invoqué dans le chapitre pour les fonctions de hachage : puisque l'ensemble des messages possibles (infini, ou du moins de taille $> 2^{256}$) est plus grand que l'ensemble des empreintes ($2^{256}$), toute fonction de hachage admet *nécessairement* des collisions.
- **Ce que la preuve ne dit pas.** Elle prouve l'*existence* d'au moins une collision, mais ne dit pas combien il y en a, ni à quel point il est facile d'en trouver. En cryptographie, toute la difficulté est de construire des fonctions pour lesquelles *trouver* une collision est pratiquement impossible, même si l'on sait qu'il en existe.
- **Borne précise (pigeons et tiroirs, version quantitative).** Si $n$ pigeons sont répartis dans $m$ tiroirs, au moins un tiroir contient au moins $\lceil n/m \rceil$ pigeons. Ici, au moins un élément de $Y$ est l'image d'au moins $\lceil n/m \rceil \geq 2$ éléments de $X$.

---

### 5. Exemple numérique pour fixer les idées

Prenons $X = \{1, 2, 3\}$ ($n = 3$) et $Y = \{a, b\}$ ($m = 2$). On a $n > m$. Essayons de définir une fonction injective $f : X \to Y$. Il faut envoyer $1, 2, 3$ sur des valeurs *deux à deux distinctes* dans $Y$ — mais $Y$ ne contient que deux éléments. Dès la troisième affectation, on est forcé de réutiliser une valeur déjà prise, ce qui crée une collision. Par exemple, $f(1) = a$, $f(2) = b$, $f(3) = a$ donne la collision $f(1) = f(3) = a$ avec $1 \neq 3$.

### Exercice 3 — Numéros d'étudiant : modélisation par une fonction

**Objectif.** Traduire la phrase « Chaque étudiant se voit attribuer un numéro d'étudiant unique » en une fonction $f : X \to Y$, identifier $X$ et $Y$, puis analyser injectivité, surjectivité et bijectivité.

---

### 1. Identification des ensembles $X$ et $Y$ et définition de $f$

La phrase décrit une règle qui, à **chaque étudiant**, associe **un numéro**. On identifie donc :

- **Ensemble de départ** $X$ : l'ensemble des étudiants concernés (par exemple, les étudiants inscrits dans une université donnée, une promotion donnée, etc.).
- **Ensemble d'arrivée** $Y$ : l'ensemble des numéros d'étudiant *possibles* (l'espace de numérotation défini par l'établissement, par exemple tous les entiers de $0000000$ à $9999999$ si le format est à 7 chiffres).

On définit alors :

$$f : X \to Y, \qquad x \mapsto f(x) = \text{le numéro d'étudiant attribué à } x.$$

**Pourquoi c'est bien une fonction.** Le texte dit « chaque étudiant se voit attribuer *un* numéro » (et non plusieurs). Chaque élément de $X$ a donc *exactement une* image dans $Y$ : c'est la définition d'une fonction.

---

### 2. Injectivité

Le mot-clé de l'énoncé est **« unique »**. Il signifie que deux étudiants différents ne peuvent pas recevoir le même numéro. Traduit formellement :

$$\forall\, x_1, x_2 \in X, \quad x_1 \neq x_2 \implies f(x_1) \neq f(x_2).$$

C'est exactement la définition d'une fonction **injective**.

$$\boxed{f \text{ est injective.}}$$

**Remarque.** Dans la pratique, cette injectivité est une *exigence fonctionnelle* du système d'information de l'université : si deux étudiants partageaient le même numéro, le système ne pourrait pas les distinguer, ce qui provoquerait des erreurs (notes, emplois du temps, diplômes…).

---

### 3. Surjectivité

Une fonction $f : X \to Y$ est **surjective** si tout élément de $Y$ est l'image d'au moins un élément de $X$, c'est-à-dire :

$$\forall\, y \in Y, \quad \exists\, x \in X \text{ tel que } f(x) = y.$$

Autrement dit : *tous* les numéros d'étudiant possibles sont-ils effectivement attribués à quelqu'un ? En pratique, **non** : l'espace de numérotation $Y$ est volontairement choisi plus grand que le nombre réel d'étudiants, pour anticiper les inscriptions futures, éviter les collisions et permettre des formats structurés. Il existe donc typiquement de nombreux $y \in Y$ qui ne sont attribués à personne.

$$\boxed{f \text{ n'est pas surjective (en pratique).}}$$

**Cas particulier théorique.** Si l'on redéfinit $Y$ comme étant *exactement* l'ensemble des numéros effectivement attribués (c'est-à-dire $Y = f(X)$), alors $f$ devient surjective *par construction*. Mais cette redéfinition change le problème : dans la phrase originale, $Y$ désigne l'espace de numéros possibles, pas seulement ceux utilisés.

---

### 4. Bijectivité

Une fonction est bijective si et seulement si elle est à la fois injective et surjective. Ici $f$ est injective mais pas surjective, donc :

$$\boxed{f \text{ n'est pas bijective.}}$$

Elle n'admet donc pas de fonction réciproque définie sur tout $Y$. Elle admet en revanche une réciproque partielle $f^{-1} : f(X) \to X$, qui permet de retrouver l'étudiant à partir de son numéro, mais uniquement pour les numéros effectivement attribués.

---

### 5. Exemple de réponse modèle

> « Je modélise la situation par la fonction $f : X \to Y$ où $X$ est l'ensemble des étudiants inscrits et $Y$ est l'ensemble des numéros d'étudiant possibles (l'espace de numérotation de l'établissement). La fonction $f$ associe à chaque étudiant $x$ le numéro $f(x)$ qui lui a été attribué. C'est bien une fonction car chaque étudiant reçoit exactement un numéro.
>
> L'adjectif « unique » indique que deux étudiants différents ne peuvent pas porter le même numéro : $f$ est donc injective.
>
> En revanche, tous les numéros de l'espace $Y$ ne sont généralement pas attribués (l'espace est dimensionné pour être plus grand que le nombre d'étudiants, pour des raisons pratiques et de robustesse). Donc $f$ n'est pas surjective, et par conséquent pas bijective. On peut seulement définir une bijection entre $X$ et le sous-ensemble $f(X) \subsetneq Y$ des numéros effectivement utilisés. »

---

### 6. Critères d'une bonne réponse

Une copie satisfaisante doit contenir, au minimum :

1. **Identification claire de $X$ et $Y$** : $X$ = étudiants, $Y$ = numéros possibles, avec une justification du choix (et non l'inverse : un numéro n'« a » pas un étudiant).
2. **Justification que c'est une fonction** : un seul numéro par étudiant (pas « zéro ou plusieurs »).
3. **Injectivité correctement argumentée** en s'appuyant sur le mot « unique » et la définition $x_1 \neq x_2 \implies f(x_1) \neq f(x_2)$.
4. **Surjectivity correctement analysée** : non surjective en pratique, avec une explication (l'espace des numéros dépasse le nombre d'étudiants). Mentionner le cas limite où $Y = f(X)$ est un plus.
5. **Conclusion sur la bijectivité** cohérente avec les deux points précédents.
6. **Commentaire** reliant la modélisation au monde réel : l'injectivité est une *garantie fonctionnelle* exigée par le système, et non une propriété mathématique automatique — si le système est mal conçu, l'injectivité peut être violée, ce qui rappelle la distinction du chapitre entre théorie et déploiement.

## Chapitre 4 — Le triangle des garanties : adversaire, coût, erreur

### Exercice 1 — Écrire une borne d'avantage et en expliquer le sens

### Objectif pédagogique
Lire une borne d'avantage comme une *fonction* de $q$, $t$ et $\lambda$, et en déduire des plafonds opérationnels.

On rappelle la borne donnée :
$$\mathsf{Adv}^{\mathsf{IND\text{-}CPA}}_{S}(\mathcal{A}) \leq \frac{q^2}{2^{129}} + \frac{t}{2^{256}}.$$

---

#### (a) Identification des deux termes

**Premier terme $q^2 / 2^{129}$ — terme de collision (paradoxe des anniversaires).**

- Le numérateur $q^2$ provient du nombre de *paires* possibles parmi $q$ ciphertexts. Le nombre de paires est $\binom{q}{2} = q(q-1)/2 \approx q^2/2$ pour $q$ grand.
- Le dénominateur $2^{129}$ s'écrit $2 \cdot 2^{128}$. On reconnaît la structure classique d'une borne anniversaire sur un espace de taille $2^{128}$ : la probabilité qu'au moins deux ciphertexts parmi $q$ entrent en collision (ou produisent un événement indésirable, comme deux blocs identiques en mode CTR) est majorée par $q^2 / (2 \cdot 2^{128}) = q^2 / 2^{129}$.
- Le $128$ au dénominateur trahit donc une taille de *bloc* de 128 bits (typique d'AES). Le facteur 2 supplémentaire vient de la forme exacte de la borne d'union sur les paires.
- La dépendance *quadratique* en $q$ est caractéristique : doubler le nombre de requêtes *quadruple* le risque. C'est la signature d'un phénomène d'anniversaire, et un signal qu'il existe une limite dure au-delà de laquelle la garantie se dégrade très vite.

**Second terme $t / 2^{256}$ — terme de recherche exhaustive (force brute).**

- $t$ est le temps de calcul de l'adversaire, exprimé en opérations élémentaires.
- $2^{256}$ représente la taille de l'espace des clés sous-jacentes : la borne modélise la probabilité qu'un adversaire trouve la clé par recherche exhaustive en testant $t$ candidats parmi $2^{256}$ possibles. Ce terme suggère une clé de 256 bits.
- La forme $t / 2^{256}$ est linéaire en $t$ : chaque opération supplémentaire ajoute un petit incrément constant de risque.

---

#### (b) Calcul numérique pour $q = 2^{40}$, $t = 2^{80}$

On substitue :

$$\frac{q^2}{2^{129}} = \frac{(2^{40})^2}{2^{129}} = \frac{2^{80}}{2^{129}} = 2^{-49},$$

$$\frac{t}{2^{256}} = \frac{2^{80}}{2^{256}} = 2^{-176}.$$

La borne vaut donc :

$$\varepsilon = 2^{-49} + 2^{-176}.$$

Le second terme est totalement négligeable devant le premier ($2^{-176} / 2^{-49} = 2^{-127}$), donc :

$$\boxed{\varepsilon \approx 2^{-49} \approx 1{,}78 \times 10^{-15}}.$$

**Négligeabilité au sens usuel :** le chapitre rappelle que $2^{-128}$ est négligeable pour tout usage prévisible et que $10^{-6}$ ne l'est pas. Ici, $2^{-49} \approx 1{,}78 \times 10^{-15}$ est *très* inférieur à $10^{-6}$, donc la borne est négligeable pour une *instance unique* du jeu.

Attention cependant : le chapitre insiste sur le fait qu'un avantage négligeable ne signifie pas *nul* sur de grands volumes. Si le jeu est rejoué $N$ fois, la probabilité qu'au moins une instance soit compromise croît comme $1 - (1 - 2^{-49})^N \approx N \cdot 2^{-49}$. Pour $N = 2^{30}$ (un milliard d'instances), on obtient environ $2^{-19} \approx 2 \times 10^{-6}$, qui commence à devenir sensible. Conclusion : négligeable en première lecture, mais à surveiller si le schéma est invoqué un très grand nombre de fois.

---

#### (c) Réécriture formelle de la garantie

> Contre tout adversaire $\mathcal{A}$ fonctionnant en temps au plus $t$ et effectuant au plus $q$ requêtes, l'avantage dans le jeu IND-CPA contre $S$ est au plus
> $$\varepsilon(t, q) = \frac{q^2}{2^{129}} + \frac{t}{2^{256}}.$$

**Cas $q = 2^{65}$ :**

$$\frac{q^2}{2^{129}} = \frac{2^{130}}{2^{129}} = 2^1 = 2.$$

La borne devient $\varepsilon \geq 2 + 2^{-176} > 1$. Or un avantage est une probabilité (ou un écart à $1/2$), il est donc *au plus* 1. La borne est **triviale et vide de sens** : elle ne garantit plus rien du tout. L'adversaire pourrait en théorie gagner avec certitude.

C'est le signal classique du mur des anniversaires : dès que $q \gtrsim 2^{n/2}$ où $n$ est la taille du bloc (ici $n = 128$, donc $2^{64}$), la garantie s'effondre.

**Recommandation opérationnelle.** Pour conserver une marge de sécurité, on impose par exemple $\varepsilon \leq 2^{-32}$ sur le terme de collision (valeur conventionnelle pour garder une réserve confortable) :

$$\frac{q^2}{2^{129}} \leq 2^{-32} \iff q^2 \leq 2^{97} \iff q \leq 2^{48{,}5}.$$

On retient donc en pratique :

$$\boxed{q_{\max} \approx 2^{48} \text{ ciphertexts par clé}}.$$

Conséquence : **la clé doit être renouvelée (rotation de clé) bien avant d'atteindre $2^{64}$ messages**, typiquement après $2^{48}$ chiffrements au plus. C'est la raison pour laquelle des standards comme TLS ou IPsec imposent des limites explicites de volume chiffré par clé, et déclenchent une *rekey* dès qu'elles sont approchées.

---

#### (d) Cohérence avec une clé de 128 bits

Si la clé sous-jacente est de 128 bits, la sécurité maximale qu'elle peut offrir est de 128 bits : une recherche exhaustive coûte $2^{128}$ opérations. Le second terme devrait donc être de la forme $t / 2^{128}$ (ou $t / 2^{129}$ selon les constantes), **et non** $t / 2^{256}$.

La borne annoncée est donc **trop optimiste** par rapport à la réalité de la clé : elle suppose implicitement un espace de clés de 256 bits. Deux diagnostics possibles :

1. L'auteur de la borne a confondu la taille de *bloc* (128 bits) et la taille de *clé* (qui devrait être 256 bits pour que la borne soit cohérente).
2. Ou bien la borne est correcte pour une construction à double clé (par exemple un schéma à 256 bits de clé), mais alors l'hypothèse « clé de 128 bits » de l'énoncé contredit la borne.

**Cas $q = 2^{60}$ sur la durée de vie d'une clé de 128 bits :**

Avec la borne *telle qu'énoncée*, le terme de collision donne :

$$\frac{q^2}{2^{129}} = \frac{2^{120}}{2^{129}} = 2^{-9} \approx 1{,}95 \times 10^{-3}.$$

Cet avantage n'est **pas négligeable** : un adversaire qui rejoue le jeu quelques centaines de fois a une probabilité non triviale de succès. La borne est donc *incompatible* avec un déploiement à $q = 2^{60}$.

**Recommandations concrètes :**

- Soit **plafonner $q$** à $2^{48}$ (voire $2^{40}$ pour plus de marge) et faire tourner la clé dès que ce seuil est approché.
- Soit, si l'application impose vraiment $q = 2^{60}$, **changer de primitive** : un chiffrement à bloc de 256 bits repousserait le mur des anniversaires à $q \approx 2^{128}$.
- Soit utiliser un **mode de chiffrement à nonce** avec des propriétés *beyond-birthday* (par exemple des constructions à double bloc) si la taille du bloc ne peut être augmentée.

La leçon générale : la taille de clé et la taille de bloc sont *deux* paramètres distincts, et la garantie dépend des deux. Une clé de 128 bits avec un bloc de 128 bits impose un plafond anniversaire à environ $2^{64}$ messages, quelle que soit la qualité de la primitive.

### Exercice 2 — Repérer l'hypothèse cachée

### Objectif pédagogique
Apprendre à identifier les drapeaux rouges dans un argumentaire de sécurité : « omniscient », « toutes les communications », « ne peut pas ». Derrière chacun se cache une hypothèse qu'il faut expliciter.

On rappelle l'affirmation à analyser :

> « Notre protocole d'échange de clés repose sur la difficulté du logarithme discret sur une courbe elliptique de 256 bits. Même un adversaire omniscient, disposant de toutes les communications passées et futures, ne peut pas retrouver la clé de session partagée. »

---

#### (a) Que signifie « omniscient » ?

Le mot est **ambigu** et c'est précisément le problème. Deux lectures sont possibles :

- **Lecture 1 — omniscience calculatoire (puissance de calcul infinie).** L'adversaire dispose d'une capacité de calcul illimitée : il peut énumérer tous les scalaires possibles, exécuter l'algorithme de Shor, etc. C'est l'adversaire du régime *informationnel*.
- **Lecture 2 — omniscience observationnelle.** L'adversaire est calculatoirement borné (polynomial, ou disons raisonnablement outillé) mais il *observe toutes les communications*, passées et futures, entre les parties. C'est un adversaire passif disposant d'un enregistrement complet.

L'argumentaire joue sur l'ambiguïté : le lecteur non averti entend « impossible en toute circonstance » (lecture 1), alors que la seule lecture techniquement défendable est la lecture 2, sous des hypothèses très précises. Cette ambiguïté est un **drapeau rouge** au sens du chapitre.

---

#### (b) Cas de l'omniscience calculatoire : l'affirmation est fausse

Le logarithme discret sur courbe elliptique (ECDLP) est un problème **calculatoire**, pas informationnel. Rappelons la distinction du chapitre :

- **Sécurité informationnelle** : même avec une puissance de calcul infinie, l'adversaire ne peut rien apprendre (exemple canonique : le masque jetable).
- **Sécurité calculatoire** : un adversaire *borné* ne peut pas résoudre le problème en temps raisonnable, mais un adversaire *illimité* le peut.

Un adversaire informationnellement illimité peut :

- Énumérer tous les $\approx 2^{256}$ scalaires possibles et tester lequel correspond à la clé publique observée (coût : $O(2^{256})$, faisable pour un adversaire illimité).
- Utiliser un algorithme de type *baby-step giant-step* en $O(2^{128})$ opérations et $O(2^{128})$ mémoire.
- Exécuter l'algorithme de Shor sur un ordinateur quantique (coût polynomial).

Dans tous ces cas, l'ECDLP est cassé et la clé de session est retrouvée. **L'affirmation est donc fausse dès qu'on la lit au sens fort.** Un protocole fondé sur le logarithme discret n'offre *aucune* garantie face à un adversaire informationnellement illimité.

Le chapitre l'énonce clairement : invoquer « un adversaire omniscient » pour un schéma calculatoire, c'est changer de monde sans le dire. L'omniscience calculatoire n'est pas une hypothèse conservatrice : c'est une hypothèse qui fait sortir du régime dans lequel la preuve a été établie.

---

#### (c) Cas de l'omniscience observationnelle : quelle propriété est invoquée ?

Si l'adversaire est calculatoirement borné mais dispose de *toutes les communications passées et futures*, la propriété visée est la **confidentialité persistante**, appelée en anglais *forward secrecy* (FS), ou plus précisément *perfect forward secrecy* (PFS) lorsque les clés éphémères sont effacées après usage.

**Définition.** Un protocole offre la *forward secrecy* si la compromission *ultérieure* des clés long terme (clés d'authentification, clés statiques) ne permet pas de retrouver les clés de session des échanges *passés*.

Cette propriété est effectivement obtenue par un échange de type **ECDHE** (Diffie-Hellman *éphémère* sur courbe elliptique) : à chaque session, les deux parties tirent des scalaires éphémères, échangent les points publics correspondants, calculent le secret partagé, puis *effacent* les scalaires éphémères. Un adversaire qui compromettrait plus tard la clé long terme ne pourrait pas retrouver les scalaires éphémères disparus, et ne pourrait donc pas recalculer les clés de session passées.

**Points d'attention :**

- La *forward secrecy* suppose que les scalaires éphémères sont **effectivement effacés** de la mémoire après usage. Un bug, un swap sur disque, une image mémoire conservée peuvent anéantir la garantie.
- La *forward secrecy* ne couvre pas le cas où l'adversaire compromet une partie *pendant* la session et obtient l'éphémère en cours. Pour cela, il faut la **post-compromise security** (PCS), qui exige des *rafraîchissements de clés réguliers* (par exemple via des échanges DH continus, comme dans le protocole Signal). Sans rafraîchissement, un protocole ECDHE standard n'offre pas la PCS.
- Enfin, l'argumentaire dit « passées *et futures* » : les communications *futures* sont couvertes par l'authentification (si elle est bien faite), mais cela suppose que la clé long terme n'a pas été compromise — hypothèse que l'argumentaire se garde d'énoncer.

**Conclusion :** l'affirmation n'est défendable que sous l'hypothèse explicite d'un protocole ECDHE avec effacement correct des éphémères, et uniquement contre une compromission *ultérieure* des clés long terme. Ce n'est pas ce que dit la phrase.

---

#### (d) Trois (au moins) hypothèses cachées

Voici, parmi d'autres, les hypothèses tacites que la phrase passe sous silence. L'étudiant doit en citer au moins trois, correctement justifiées.

1. **Qualité de l'aléa.** Les scalaires éphémères doivent être tirés *uniformément* à l'aide d'un générateur cryptographiquement sûr. Un aléa faible (ex. : générateur mal ensemencé, entropie système surestimée après démarrage à froid) rend les scalaires prévisibles et anéantit la garantie. Le chapitre l'énonce : « si votre aléa est faible, vos preuves sont des châteaux sur du sable. »

2. **Non-exposition des clés privées long terme.** La *forward secrecy* protège les sessions passées en cas de compromission *ultérieure* des clés long terme, mais l'argumentaire ne dit rien du cas où la clé long terme est compromise *avant* ou *pendant* la session. Sans cette hypothèse, un adversaire actif peut se faire passer pour l'une des parties (attaque de l'homme du milieu) et obtenir la clé de session en direct.

3. **Absence de canaux auxiliaires.** La preuve porte sur l'objet mathématique. En pratique, l'implémentation de la multiplication scalaire sur la courbe peut fuir le scalaire par consommation électrique, rayonnement électromagnétique, temps d'exécution, caches partagés, etc. Aucune de ces fuites n'est couverte par l'affirmation.

4. **Correcte validation des points de la courbe.** Si l'implémentation accepte sans vérification des points qui n'appartiennent pas à la courbe (ou qui appartiennent à un sous-groupe de petit ordre), un adversaire actif peut mener des attaques par *small subgroup* ou par *courbe invalide* et récupérer des bits du secret. La validation des points (appartenance à la courbe, appartenance au bon sous-groupe) est une hypothèse tacite mais essentielle.

5. **Authenticité des paramètres publics.** La courbe, le point de base $G$ et l'ordre du groupe doivent être authentiques. Si un adversaire peut substituer une *courbe torde* (une courbe d'apparence proche mais dont le logarithme discret est facile), la garantie s'effondre. C'est une hypothèse sur l'infrastructure de confiance (chapitre 19).

6. **Authentification de l'échange.** Un ECDHE *nu* (sans signature, sans MAC, sans certificat) est vulnérable à l'attaque de l'homme du milieu. La phrase parle d'une « clé de session partagée » sans préciser *avec qui*, ce qui suppose tacitement qu'un mécanisme d'authentification (certificats, clés statiques signées, pré-partagé) est en place.

---

### Synthèse

L'affirmation n'est techniquement défendable que sous une lecture *restreinte* : adversaire calculatoirement borné, protocole ECDHE authentifié, aléa de qualité, clés long terme non compromises avant la session, éphémères effacés, implémentation exempte de fuites et de bugs de validation. Dès qu'on lit « omniscient » au sens fort, l'affirmation est fausse car l'ECDLP est un problème calculatoire. Le réflexe à acquérir : chaque superlatif (« omniscient », « toutes les communications », « ne peut pas ») doit déclencher une recherche d'hypothèses manquantes.

### Exercice 3 — Distinguer preuve de sécurité et assurance de déploiement

### Objectif pédagogique
Formuler, en trois lignes exactement, la différence entre une garantie *mathématique* (preuve sur un schéma idéalisé) et une assurance *opérationnelle* (système réel en production). La contrainte de longueur force à choisir les mots avec précision : trois lignes, c'est peu, et chaque mot doit porter un concept du chapitre.

### Critères d'une bonne réponse

Une réponse correcte doit :

- **Ligne 1** : rappeler que la première affirmation est un **théorème conditionnel** (sous hypothèse $H$, dans modèle $M$, avec avantage $\varepsilon$, contre adversaire borné en $t$ et $q$). Elle porte sur un objet mathématique idéalisé.
- **Ligne 2** : énoncer que la seconde affirmation exige en outre des **hypothèses d'ingénierie** qui ne figurent pas dans le théorème : qualité de l'aléa, absence de canaux auxiliaires, correction de l'implémentation, gestion des clés.
- **Ligne 3** : mentionner la **composition** avec d'autres briques et la **surveillance opérationnelle**, qui échappent totalement au cadre de la preuve.

Au moins **trois** des six éléments imposés doivent apparaître explicitement : hypothèses d'implémentation, qualité de l'aléa, canaux auxiliaires, gestion des clés, composition avec d'autres briques, surveillance opérationnelle.

### Exemple de réponse modèle (trois lignes)

> La première affirmation est un théorème conditionnel : sous l'hypothèse $H$ et dans le modèle $M$, aucun adversaire borné en temps $t$ et en requêtes $q$ n'obtient un avantage supérieur à $\varepsilon$ contre le schéma $S$ idéalisé. La seconde exige en outre que l'implémentation soit correcte, que l'aléa soit de qualité cryptographique, que les canaux auxiliaires soient maîtrisés et que les clés soient gérées selon une politique explicite. Elle suppose enfin que la composition avec les autres briques du système préserve la garantie et qu'une surveillance opérationnelle détecte toute dérive.

### Commentaire pédagogique

- **Ligne 1** — On ancre la preuve dans le vocabulaire du chapitre : *théorème conditionnel*, *hypothèse*, *modèle*, *avantage*, *adversaire borné*. C'est le triangle (adversaire, coût, erreur) appliqué à un objet abstrait.
- **Ligne 2** — On bascule dans le monde réel en citant explicitement **hypothèses d'implémentation**, **qualité de l'aléa**, **canaux auxiliaires** et **gestion des clés**. Ce sont quatre des six éléments exigés.
- **Ligne 3** — On termine sur la **composition** et la **surveillance opérationnelle**, deux dimensions que le chapitre souligne comme essentielles et que les preuves mathématiques ne couvrent jamais.

### Erreurs fréquentes à éviter

- **Écrire deux ou quatre lignes.** La contrainte fait partie de l'exercice : si vous ne parvenez pas à tenir en trois lignes, c'est que vous n'avez pas encore identifié les concepts essentiels.
- **Opposer « théorie » et « pratique » sans nommer les concepts.** Une phrase du type « la preuve est théorique, le déploiement est pratique » est vide. Il faut nommer *ce qui manque* dans la preuve : aléa, canaux auxiliaires, implémentation, clés, composition, surveillance.
- **Répéter la même idée sur les trois lignes.** Par exemple, consacrer deux lignes aux canaux auxiliaires fait perdre de la place pour les autres éléments attendus.
- **Oublier la surveillance opérationnelle.** C'est un élément souvent négligé par les étudiants, mais le chapitre insiste : une preuve est une condition nécessaire, jamais suffisante ; la surveillance en production fait partie de l'assurance de déploiement.
- **Confondre le schéma $S$ et le système $D$.** Le schéma est un objet mathématique (algorithme, primitive) ; le système est un artefact réel (code, matériel, opérateurs, procédures). La réponse doit maintenir cette distinction.

### Leçon à retenir

Une preuve de sécurité est un **contrat mathématique** avec des clauses précises (adversaire, coût, erreur, hypothèses, modèle). Un déploiement sûr est un **équilibre d'ingénierie** qui étend ce contrat à des dimensions que les mathématiques ne couvrent pas. Savoir formuler la différence en trois lignes, c'est avoir compris le chapitre 4.

## Chapitre 5 — Chiffrement symétrique : $c = E_k(m)$ et $m = D_k(c)$

### Exercice 1 — Répétition dans un mode déterministe

## Exercice 1 — Répétition dans un mode déterministe

### 1. Chiffrement ECB du message

Le message est composé de trois blocs de 128 bits : $m = m_1 \parallel m_1 \parallel m_2$. Les deux premiers blocs sont identiques (tous deux notés $m_1$), le troisième est noté $m_2$.

En mode ECB, chaque bloc est chiffré indépendamment selon la formule $c_i = E_k(m_i)$. On applique donc :

$$c_1 = E_k(m_1)$$
$$c_2 = E_k(m_1)$$
$$c_3 = E_k(m_2)$$

Le chiffré complet est :

$$\boxed{c = E_k(m_1) \parallel E_k(m_1) \parallel E_k(m_2)}$$

Puisque $E_k$ est une fonction déterministe (pour une clé $k$ fixée, la même entrée produit toujours la même sortie), on a $c_1 = c_2$.

### 2. Ce que l'adversaire déduit

Un adversaire qui observe $c = c_1 \parallel c_2 \parallel c_3$ sans connaître $k$ constate que **$c_1 = c_2$**. Il en déduit :

- Les deux premiers blocs du message clair sont identiques entre eux.
- Leur position dans le message est connue (blocs 1 et 2).
- Le troisième bloc $c_3$ peut être égal ou différent de $c_1$, selon que $m_2 = m_1$ ou $m_2 \neq m_1$. L'énoncé ne précise pas la valeur de $m_2$, donc l'adversaire ne peut rien conclure de plus sur ce point.

**Ce que l'adversaire apprend** : une information structurelle sur le clair — la répétition des deux premiers blocs — fuite par le chiffré. C'est précisément le défaut du mode ECB : un mode déterministe fuit l'égalité par construction.

### 3. Chiffrement CBC avec IV aléatoire

En mode CBC, le chiffrement enchaîne les blocs selon la formule $c_i = E_k(m_i \oplus c_{i-1})$ avec $c_0 = \mathrm{IV}$. Appliquons au message $m = m_1 \parallel m_1 \parallel m_2$ :

**Bloc 1 :**
$$c_1 = E_k(m_1 \oplus \mathrm{IV})$$

**Bloc 2 :**
$$c_2 = E_k(m_1 \oplus c_1)$$

**Bloc 3 :**
$$c_3 = E_k(m_2 \oplus c_2)$$

Comparons maintenant $c_1$ et $c_2$. Ils seraient égaux si et seulement si leurs entrées dans $E_k$ étaient égales (car $E_k$ est une permutation, donc injective) :

$$c_1 = c_2 \iff m_1 \oplus \mathrm{IV} = m_1 \oplus c_1$$

En appliquant un ou-exclusif avec $m_1$ des deux côtés :

$$c_1 = c_2 \iff \mathrm{IV} = c_1$$

Or, $\mathrm{IV}$ est tiré aléatoirement sur 128 bits, et $c_1 = E_k(m_1 \oplus \mathrm{IV})$ est la sortie de la permutation $E_k$. La probabilité que $\mathrm{IV} = c_1$ est :

$$\Pr[\mathrm{IV} = c_1] = 2^{-128} \approx 3 \times 10^{-39}$$

Cette probabilité est **négligeable** : l'adversaire qui observe $c_1 \neq c_2$ ne peut donc **pas** en déduire que les deux premiers blocs clairs sont identiques. L'égalité est masquée.

### 4. Pourquoi la révélation n'est pas absolue

L'égalité $c_1 = c_2$ reste **logiquement possible** si $\mathrm{IV} = c_1$, même si cet événement est extraordinairement improbable. Autrement dit :

- Le mode CBC ne **garantit pas** que $c_1 \neq c_2$ dans tous les cas.
- Il rend cette égalité si improbable qu'un adversaire rationnel ne peut pas s'en servir pour déduire l'égalité des clairs.

C'est la distinction entre **impossibilité logique** (l'égalité pourrait se produire) et **impossibilité pratique** (elle ne se produira jamais en pratique sur 128 bits). La sécurité sémantique exige que l'adversaire ne puisse pas distinguer le chiffré d'un tirage aléatoire avec un avantage non négligeable ; ici, son avantage est borné par $2^{-128}$, ce qui est négligeable.

### 5. Synthèse

| Mode | Égalité visible ? | Raison |
|------|-------------------|--------|
| ECB | Oui, toujours | $c_i = E_k(m_i)$, déterministe |
| CBC avec IV aléatoire | Non (sauf coïncidence de probabilité $2^{-128}$) | L'entrée de $E_k$ inclut $c_{i-1}$, qui dépend de l'IV |

**Leçon** : le mode fait partie de l'algorithme. Dire « nous utilisons AES » ne dit presque rien si l'on ne précise pas le mode. ECB fuit la structure du message ; CBC, correctement utilisé, la masque.

### Exercice 2 — Nonce réutilisé en CTR et conséquence sur GCM

**Rappel de l'énoncé.** En mode CTR, on calcule $z_i = E_k(n \parallel i)$ puis $c_i = m_i \oplus z_i$. Deux messages $m$ et $m'$ sont chiffrés sous la même clé $k$ avec le **même nonce** $n$. On demande d'établir $c \oplus c' = m \oplus m'$, d'en déduire les conséquences si $m$ est connu, puis d'analyser le cas d'AES-GCM.

---

### 1. Établissement de l'égalité $c \oplus c' = m \oplus m'$

Soient deux messages $m = (m_i)_{i}$ et $m' = (m'_i)_{i}$, chiffrés avec la même clé $k$ et le même nonce $n$. Pour chaque indice $i$ :

$$c_i = m_i \oplus z_i, \qquad c'_i = m'_i \oplus z'_i,$$

où $z_i = E_k(n \parallel i)$ et $z'_i = E_k(n \parallel i)$. Puisque $k$ et $n$ sont identiques, on a **$z_i = z'_i$ pour tout $i$**. En combinant par ou-exclusif :

$$c_i \oplus c'_i = (m_i \oplus z_i) \oplus (m'_i \oplus z_i).$$

Le ou-exclusif est associatif, commutatif, et $z_i \oplus z_i = 0$. Donc :

$$c_i \oplus c'_i = m_i \oplus m'_i \oplus (z_i \oplus z_i) = m_i \oplus m'_i.$$

En concaténant sur tous les blocs :

$$\boxed{c \oplus c' = m \oplus m'.}$$

La clé $k$ a **disparu** de l'équation : l'adversaire n'a pas besoin de la connaître.

### 2. Conséquence si l'adversaire connaît $m$

Supposons que l'adversaire connaisse $m$ (par exemple un en-tête de protocole standardisé, une formule de politesse, un format fixe). Il peut alors retrouver le flux de clé :

$$z = c \oplus m.$$

Une fois $z$ connu, **tout autre message** chiffré avec le même couple $(k, n)$ devient lisible :

$$m' = c' \oplus z.$$

Cette compromission est :

- **rétroactive** : les messages passés chiffrés sous $(k, n)$ sont révélés ;
- **prospective** : tout message futur utilisant le même nonce sous la même clé le sera aussi ;
- **totale** sur la longueur du plus court des messages (au-delà, seul le préfixe du flux est connu).

C'est exactement l'« attaque des deux fois » du masque jetable de Vernam, appliquée au flux pseudo-aléatoire.

### 3. Passage à AES-GCM : pourquoi c'est encore plus grave

AES-GCM combine :

- un chiffrement de type CTR (confidentialité) ;
- une authentification par GHASH, qui calcule une étiquette $t$ en évaluant un polynôme dans $\mathbb{F}_{2^{128}}$ dont la clé $H = E_k(0^{128})$ est masquée par $E_k(n \parallel 0)$.

L'étiquette s'écrit schématiquement :

$$t = \mathrm{GHASH}_H(a, c) \oplus E_k(n \parallel 0).$$

**Réutiliser le nonce $n$ sous la même clé $k$ produit deux effets cumulés.**

**(a) Perte de confidentialité**, exactement comme en CTR pur : $c \oplus c' = m \oplus m'$.

**(b) Perte d'authenticité.** Avec deux chiffrés $(c, t)$ et $(c', t')$ sous le même nonce, l'adversaire obtient deux équations linéaires en $H$ dans $\mathbb{F}_{2^{128}}$. En les combinant, il peut résoudre $H$, puis forger une étiquette valide pour **n'importe quel chiffré de son choix** sous ce nonce. Concrètement :

- il peut modifier un message existant et recalculer l'étiquette correspondante ;
- il peut inventer un message entièrement nouveau et lui attacher une étiquette acceptée par le déchiffrement ;
- le destinataire ne verra aucune anomalie : $\operatorname{Dec}$ renverra $m$ au lieu de $\bot$.

La garantie du schéma AEAD, qui était « confidentialité + authenticité + intégrité », s'effondre donc en **« ni confidentialité ni authenticité »**. Ce n'est pas une dégradation marginale : c'est la destruction simultanée des deux propriétés, par une seule négligence (un nonce répété).

### Résultat final

- En CTR avec nonce réutilisé : $c \oplus c' = m \oplus m'$ ; si $m$ est connu, $z = c \oplus m$ révèle tous les messages chiffrés sous $(k, n)$.
- En AES-GCM avec nonce réutilisé : la même équation détruit la confidentialité, et la répétition permet en outre de retrouver la clé d'authentification $H$ et de forger des étiquettes valides.
- **Règle absolue** : en CTR comme en GCM, le couple $(k, n)$ ne doit jamais être répété. En GCM, on recommande un nonce de 96 bits géré par compteur (pas par tirage aléatoire) pour éliminer tout risque de collision.

> **À retenir.** En CTR, un nonce répété coûte la confidentialité. En GCM, le même nonce répété coûte la confidentialité **et** l'authenticité. La fraîcheur n'est pas un ornement, c'est la moitié de la clé du point de vue de la sécurité.

### Exercice 3 — Choisir un mode pour un fichier de registre d'événements

**Rappel de l'énoncé.** On doit chiffrer un fichier de registre d'événements avec : un en-tête (version, identifiant, horodatage grossier), un corps d'enregistrements de longueur variable, une lecture séquentielle et parfois un accès direct, et une menace de modification par un tiers ayant accès au stockage. On demande de proposer un mode, une configuration et une justification en trois lignes.

---

### 1. Analyse des exigences

Traduisons chaque contrainte en propriété cryptographique :

| Exigence | Propriété requise |
|---|---|
| Confidentialité des événements | Chiffrement |
| Détection de modification d'un enregistrement | **Authenticité (intégrité)** |
| En-tête non chiffré mais protégé | **Données associées (AAD)** |
| Enregistrements de longueur variable, sans gaspillage | Pas de remplissage obligatoire |
| Accès direct à un enregistrement | Déchiffrement indépendant par enregistrement |
| Menace : modification par un tiers | AEAD indispensable |

Un chiffrement seul (ECB, CBC, CTR brut) est exclu : il est **malléable** et ne détecte pas la modification. CBC avec padding ajoute un risque d'oracle et empêche l'accès direct propre. Il faut un **mode AEAD**.

### 2. Choix du mode et de la configuration

**Mode recommandé : AES-256-GCM** (ou ChaCha20-Poly1305 si AES n'est pas accéléré matériellement sur la plateforme cible).

Configuration précise :

- **Clé** : 256 bits, générée et tournée selon les règles du chapitre suivant.
- **Nonce** : 96 bits, **unique par enregistrement**, construit comme `préfixe_émetteur (32 bits) || compteur_local (64 bits)`. Le préfixe distingue les émetteurs si plusieurs écrivent dans le même registre ; le compteur local est persistant et incrémenté à chaque enregistrement.
- **Étiquette** : 128 bits (valeur par défaut, ne pas la tronquer).
- **AAD** : l'en-tête complet du fichier (version, identifiant, horodatage) est passé en données associées de chaque enregistrement. Ainsi, déplacer un enregistrement d'un fichier à un autre fait échouer la vérification.
- **Protection contre la relecture** : un **compteur de séquence** logique, conservé côté lecteur, est vérifié à chaque lecture. L'AEAD seul ne bloque pas la relecture.

### 3. Justification en trois lignes

1. **GCM fournit confidentialité et détection de modification en une seule passe**, sans remplissage, ce qui convient aux enregistrements de longueur variable et permet un accès direct par position.
2. **Le nonce unique par enregistrement** (compteur persistant, pas de tirage aléatoire) autorise le déchiffrement indépendant sans jamais réutiliser de flux, et **l'en-tête en AAD** empêche qu'un enregistrement soit réétiqueté ou déplacé vers un autre fichier.
3. **L'étiquette de 128 bits** borne la probabilité de forgery à $2^{-128}$ par tentative, tandis que la **relecture** est traitée par un compteur de séquence applicatif — et non par l'étiquette, qui ne peut pas s'en charger seule.

### 4. Points de vigilance complémentaires

- **Rotation de clé** : une clé AES-GCM ne doit pas chiffrer plus de $2^{32}$ messages environ (limite de sécurité du mode) ; prévoir une rotation avant ce seuil.
- **Stockage du nonce** : le nonce n'est pas secret, il peut être écrit en clair en tête de chaque enregistrement ; en revanche, il ne doit **jamais** revenir en arrière après redémarrage ou restauration de sauvegarde (utiliser un compteur persistant ou un préfixe horodaté monotone).
- **Comparaison à temps constant** : la vérification de l'étiquette au déchiffrement doit se faire en temps constant, sans court-circuit au premier octet différent.
- **Choix AES vs ChaCha20-Poly1305** : il dépend uniquement de l'accélération matérielle disponible (AES-NI sur x86, extensions ARMv8 Crypto), pas d'une supériorité cryptographique absolue de l'un sur l'autre.

### Résultat final (réponse modèle attendue)

> « AES-256-GCM, nonce unique de 96 bits par enregistrement (préfixe d'émetteur + compteur persistant), étiquette de 128 bits, en-tête du fichier placé en AAD, et compteur de séquence applicatif pour bloquer la relecture.
>
> (1) GCM offre confidentialité + intégrité en une passe, sans remplissage, compatible avec l'accès direct. (2) Le nonce unique par enregistrement évite la réutilisation de flux, et l'AAD ancre chaque enregistrement à son fichier. (3) L'étiquette de 128 bits rend la forgery négligeable ; la relecture, hors du ressort de l'AEAD, est traitée par un compteur conservé côté lecteur. »

### Critères d'une bonne réponse (exercice ouvert)

- **Nommer précisément le mode** (pas seulement « AES ») et la longueur d'étiquette.
- **Mentionner les AAD** pour couvrir l'en-tête — point souvent oublié.
- **Distinguer nonce et relecture** : l'AEAD ne traite pas la relecture, il faut un mécanisme supplémentaire.
- **Justifier l'unicité du nonce** (compteur plutôt qu'aléa) par la contrainte d'accès direct et par le risque de collision.
- **Ne pas inventer** de primitive exotique ni proposer ECB/CBC seul : la menace de modification impose l'AEAD.

## Chapitre 8 — Dériver et séparer : faire plusieurs clés d'un peu d'aléa

### Exercice 1 — Dériver trois clés distinctes d'une même graine à l'aide d'étiquettes différentes

**Objectif** : Comprendre le mécanisme de dérivation hiérarchique et l'importance cruciale de la séparation des contextes via les étiquettes.

**Étape 1 : Phase d'extraction**
La graine secrète $S$ de 256 bits est d'abord passée dans la phase d'extraction de HKDF, éventuellement avec un sel, pour obtenir une pseudo-clé extraite ($PRK$) de qualité uniforme :
$$PRK = \text{HKDF-Extract}(\text{sel}, S)$$
Cette $PRK$ concentre l'entropie de la graine $S$.

**Étape 2 : Phase d'expansion**
On utilise ensuite la phase d'expansion pour générer les trois clés de 32 octets (256 bits) nécessaires. C'est ici que les étiquettes (informations de contexte) jouent leur rôle de séparateur :
- Pour le chiffrement au repos :
$$k_{\text{chiffrement}} = \text{HKDF-Expand}(PRK, \text{«serveur-X-v1-aes256-rest»}, 32)$$
- Pour la signature des journaux :
$$k_{\text{signature}} = \text{HKDF-Expand}(PRK, \text{«serveur-X-v1-hmac-sha256-audit»}, 32)$$
- Pour l'authentification TLS :
$$k_{\text{authentification}} = \text{HKDF-Expand}(PRK, \text{«serveur-X-v1-tls-cluster-node»}, 32)$$

**Étape 3 : Effet avalanche et séparation**
Grâce aux propriétés cryptographiques de HKDF, chaque combinaison $(PRK, \text{étiquette})$ produit une sortie radicalement différente. C'est l'effet avalanche : modifier un seul caractère de l'étiquette bouleverse totalement la clé de sortie. Les trois clés sont donc cryptographiquement indépendantes.

**Étape 4 : Conséquences d'une étiquette unique**
Si l'on utilisait la même étiquette (par exemple $\text{«serveur-X»}$) pour les trois appels, la fonction déterministe produirait exactement la même suite de 32 octets :
$$k_{\text{chiffrement}} = k_{\text{signature}} = k_{\text{authentification}}$$
**Pourquoi est-ce catastrophique ?**
1. **Confusion de protocole** : Une clé conçue pour un usage (ex. HMAC) se retrouverait utilisée dans un autre contexte (ex. AES). Cela peut ouvrir des failles mathématiques ou protocolaires.
2. **Propagation de la compromission** : Si une vulnérabilité dans l'implémentation TLS permet à un attaquant de récupérer $k_{\text{authentification}}$, il possède automatiquement $k_{\text{chiffrement}}$. Il peut alors déchiffrer l'intégralité de la base de données au repos. La séparation des contextes confine les dégâts.

### Exercice 2 — Expliquer pourquoi un sel n'est pas nécessairement un secret

**Objectif** : Distinguer le rôle d'unicité du sel de la notion de confidentialité, et comprendre les limites opérationnelles du chiffrement du sel.

**Étape 1 : Le véritable rôle du sel**
Le sel n'est pas un secret. Son rôle est d'être un **paramètre d'unicité**.
1. **Empêcher les empreintes identiques** : Si deux utilisateurs choisissent le même mot de passe, des sels différents garantissent que leurs empreintes stockées en base seront différentes. L'attaquant ne peut pas repérer les mots de passe faibles par simple comparaison.
2. **Invalider les tables précalculées** : Sans sel, un attaquant peut utiliser des tables arc-en-ciel (dictionnaires de hachages précalculés) pour retrouver un mot de passe en une fraction de seconde. Avec un sel unique et aléatoire par utilisateur, l'attaquant doit recalculer l'intégralité de son dictionnaire pour *chaque* sel spécifique.

**Étape 2 : Analyse de la proposition du développeur junior**
Le développeur propose de chiffrer le sel avec une clé maîtresse.
- S'il rend le sel secret, il ne s'agit plus d'un sel classique mais d'un **poivre** (*pepper*). Le poivre a une utilité, mais il ne remplace pas le sel : il faut *toujours* un sel unique par utilisateur en plus du poivre.
- **Complexité opérationnelle** : Chiffrer le sel oblige à gérer une clé maîtresse de chiffrement des sels. Si cette clé est perdue (ex. suite à une corruption de base de données ou un incident de sauvegarde), *tous* les mots de passe de la base deviennent impossibles à vérifier, ce qui équivaut à une perte totale des comptes utilisateurs.
- **Bénéfice disproportionné** : Si la fonction de hachage sous-jacente est robuste et lente (comme Argon2) et que les utilisateurs ont des mots de passe corrects, le surcoût de gestion d'une clé de chiffrement pour les sels n'apporte pas de bénéfice de sécurité proportionnel au risque opérationnel.

**Conclusion pour le développeur** :
Le sel doit être généré aléatoirement (ex. 128 bits), stocké en clair aux côtés de l'empreinte, et son unicité fait tout le travail de protection contre les attaques précalculées. La vraie protection contre le vol de la base réside dans l'utilisation d'une fonction de dérivation lente (coût calculatoire et mémoire).

### Exercice 3 — Comparer le coût d'un étirement volontaire et le coût d'une recherche hors ligne

**Objectif** : Quantifier l'impact de l'étirement de clé (fonctions lentes) sur le temps de cassage d'un dictionnaire de mots de passe, et comprendre son rôle dans la stratégie de défense.

**Données du problème** :
- Taille du dictionnaire de l'attaquant : $N = 1 \text{ milliard} = 10^9$ mots de passe.
- Vitesse de hachage rapide (SHA-256 sur GPU) : $V_{\text{rapide}} = 10 \text{ millions/s} = 10^7 \text{ tentatives/s}$.
- Vitesse avec étirement (Argon2 sur GPU) : $V_{\text{lent}} = 500 \text{ tentatives/s}$.

**Étape 1 : Calcul du temps pour le Scénario 1 (sans étirement)**
Le temps $T_1$ nécessaire pour tester l'intégralité du dictionnaire avec un hachage rapide est :
$$T_1 = \frac{N}{V_{\text{rapide}}} = \frac{10^9}{10^7} = 100 \text{ secondes}$$
*Conversion* : $100 \text{ secondes} = 1 \text{ minute et } 40 \text{ secondes}$.
*Analyse* : L'attaque est triviale, quasi instantanée à l'échelle humaine. L'attaquant peut compromettre une part significative des comptes avant même que l'administration ne détecte la fuite.

**Étape 2 : Calcul du temps pour le Scénario 2 (avec étirement Argon2)**
Le temps $T_2$ nécessaire avec le paramétrage Argon2 (coût mémoire élevé limitant le parallélisme sur GPU) est :
$$T_2 = \frac{N}{V_{\text{lent}}} = \frac{10^9}{500} = 2\,000\,000 \text{ secondes}$$
*Conversion en heures* : $\frac{2\,000\,000}{3600} \approx 555,56 \text{ heures}$.
*Conversion en jours* : $\frac{555,56}{24} \approx 23,15 \text{ jours}$.
*Analyse* : L'attaque nécessite plus de trois semaines de calcul intensif, ininterrompu et coûteux en énergie sur l'ensemble du cluster de l'attaquant.

**Étape 3 : Conclusion sur l'utilité de l'étirement**
L'étirement volontaire (le coût imposé par Argon2) ne rend pas l'attaque mathématiquement impossible, mais il modifie radicalement **l'équation économique et temporelle** de l'adversaire.
1. **Gain de temps pour la défense** : Passer de 2 minutes à 23 jours donne aux administrateurs une fenêtre de tir cruciale pour détecter l'intrusion, révoquer les accès, forcer la réinitialisation des mots de passe et prévenir les utilisateurs.
2. **Coût économique** : Faire tourner un cluster de GPU à pleine charge pendant 23 jours représente un coût financier qui peut dépasser la valeur des données volées, décourageant ainsi l'attaquant rationnel.
3. **Limite** : Comme vu dans le cours, cela ne protège pas contre les mots de passe extrêmement faibles (ex. $\text{«123456»}$) qui seront trouvés dès les premières secondes dans les deux scénarios. L'étirement est une défense en profondeur qui doit être couplée à une politique de mots de passe robustes.

## Chapitre 9 — Atelier symétrique : de la boîte aux lettres au fichier reçu

### Exercice 1 — Le pseudo-code de la confiance

### Corrigé détaillé de l'exercice 1

**Objectif** : écrire une fonction `RecevoirEtTraiter` qui respecte l'ordre strict imposé par l'AEAD — aucune fuite de texte clair ne doit être possible, même en cas d'erreur, de rejeu ou d'altération.

#### Conventions de notation

On note les intervalles d'octets en notation **semi-ouverte** : `buffer[a..b)` désigne les octets d'indice $a$ inclus à $b$ exclus. La longueur totale du tampon est $n$ octets.

#### Rappel du format binaire (chapitre 9)

| Zone | Taille | Position dans le fichier |
|------|--------|--------------------------|
| En-tête magique `LANT` | 4 octets | $[0..4)$ |
| Version du protocole | 1 octet | $[4..5)$ |
| Nonce (96 bits) | 12 octets | $[5..17)$ |
| Texte chiffré | $n - 33$ octets | $[17..n-16)$ |
| Tag Poly1305 | 16 octets | $[n-16..n)$ |

La taille minimale acceptable d'un fichier est donc $17 + 16 = 33$ octets (un texte clair vide).

#### Pseudo-code corrigé

```
fonction RecevoirEtTraiter(nom_du_fichier, dossier) :
    buffer ← lire_fichier_complet(dossier + "/" + nom_du_fichier)
    n ← longueur(buffer)
    si n < 33 alors
        sécuriser_effacer(buffer) ; retourner ERREUR_FORMAT
    magie    ← buffer[0..4)      // 4 octets
    version  ← buffer[4..5)      // 1 octet
    nonce    ← buffer[5..17)     // 12 octets
    si magie ≠ "LANT" ou version ≠ 0x01 alors
        sécuriser_effacer(buffer) ; retourner ERREUR_FORMAT
    texte_chiffré ← buffer[17..n-16)   // tout sauf les 16 derniers octets
    tag_fichier   ← buffer[n-16..n)    // 16 derniers octets
    ad ← construire_ad(dossier, nom_du_fichier)   // issu de l'environnement LOCAL
    (tag_recalculé, texte_clair) ← AEAD_Déchiffrer(clé_256, nonce, ad, texte_chiffré)
        // Implémentation correcte : le texte_clair n'est libéré
        // que si le tag est valide. Sinon, sortie = (⊥, ⊥).
    si NON comparaison_temps_constant(tag_recalculé, tag_fichier) alors
        sécuriser_effacer(buffer, texte_clair)
        journaliser_incident("tag invalide", nom_du_fichier)
        quarantaine_ou_supprimer(fichier)
        retourner ERREUR_AUTHENTICITE
    // — Le tag est valide. On vérifie maintenant la fraîcheur. —
    id_émetteur ← nonce[0..4)           // 32 premiers bits
    compteur    ← nonce[4..12)          // 64 bits suivants
    dernier_compteur ← journal.lire(id_émetteur)
    si compteur ≤ dernier_compteur alors
        sécuriser_effacer(buffer, texte_clair)
        journaliser_incident("rejeu détecté", id_émetteur, compteur)
        retourner ERREUR_REJEU
    // — Toutes les vérifications sont passées. —
    journal.mettre_à_jour(id_émetteur, compteur)
    application.traiter(texte_clair)
    sécuriser_effacer(buffer, texte_clair)
    retourner SUCCÈS
```

#### Justification pédagogique de chaque étape

1. **Lecture complète et vérification de taille minimale** ($n \geq 33$) : évite tout accès hors limites lors du découpage ultérieur. Un fichier plus court est nécessairement corrompu ou malveillant.

2. **Validation de l'en-tête et de la version** *avant* toute opération cryptographique : un fichier qui ne porte pas la signature `LANT` ou dont la version est inconnue n'appartient pas à notre protocole. On rejette immédiatement pour ne pas gaspiller de ressources et pour éviter d'exposer des oracles.

3. **Découpage avec indexation cohérente** : le texte chiffré occupe $[17..n-16)$ et le tag occupe $[n-16..n)$. L'intervalle est semi-ouvert des deux côtés, ce qui garantit que l'avant-dernier octet utile (indice $n-17$) appartient bien au texte chiffré et que les 16 derniers octets sont exclusivement réservés au tag.

4. **Construction locale des Données Associées (AD)** : `construire_ad(dossier, nom_du_fichier)` lit le chemin et le nom depuis le système de fichiers *du récepteur*, jamais depuis le contenu du fichier. C'est ce qui permet de détecter un déplacement malveillant de fichier.

5. **Appel AEAD atomique** : une implémentation correcte de ChaCha20-Poly1305 ne libère le texte clair qu'après validation interne du tag. Si le tag est invalide, la fonction renvoie $(\bot, \bot)$ et aucun octet de clair n'est observable en mémoire applicative.

6. **Comparaison en temps constant** : on utilise une routine qui parcourt les 16 octets et accumule les différences par $\text{XOR}$ et $\text{OR}$ bit à bit, sans branche conditionnelle. Le temps d'exécution est identique que le premier octet soit faux ou que le dernier le soit. Cela élimine tout oracle par chronométrage.

7. **Vérification de fraîcheur *après* authentification** : le chapitre précise explicitement que le compteur est extrait du nonce *une fois le tag validé*. Cela garantit que l'on ne met jamais à jour le journal sur la foi d'un message non authentifié.

8. **Mise à jour du journal *après* tous les contrôles** : on n'inscrit le nouveau compteur qu'une fois certain que le message est authentique, frais et destiné au bon contexte. Inverser cette étape exposerait à un déni de service (un message rejoué ferait avancer le compteur et bloquerait les messages légitimes futurs).

9. **Effacement sécurisé systématique** : `sécuriser_effacer` remplit les tampons de zéros (ou appelle une primitive de zeroization du système d'exploitation) pour qu'aucun résidu de clé ou de texte clair ne persiste en mémoire vive après la fonction.

#### Critères d'une bonne réponse

- Ordre des opérations irréprochable : en-tête → AD locales → AEAD → comparaison constante → fraîcheur → journal → traitement.
- Aucune branche ne libère le texte clair avant validation du tag.
- Indexation cohérente (semi-ouverte partout, ou inclusive partout, mais jamais un mélange).
- Les AD proviennent de l'environnement local du récepteur, jamais du fichier.
- Le journal n'est mis à jour qu'en cas de succès complet.

### Exercice 2 — L'injection de faute

### Corrigé détaillé de l'exercice 2

**Objectif** : tracer, octet par octet, le devenir d'un fichier dont le 5ᵉ octet du texte chiffré a été inversé (bit flip) par un adversaire, depuis la lecture jusqu'à la décision finale du récepteur.

#### 1. Localisation exacte de l'octet altéré dans le fichier

D'après le format du chapitre 9, le texte chiffré commence à l'indice $17$ du fichier (juste après les $4 + 1 + 12 = 17$ octets d'en-tête, version et nonce). Le **5ᵉ octet du texte chiffré** (en comptage humain à partir de 1) correspond donc à l'indice $17 + 4 = 21$ du fichier complet (indexation à partir de 0), ou au 22ᵉ octet en numérotation naturelle.

L'adversaire inverse un bit à cette position. Tous les autres octets — en-tête, nonce, 4 premiers octets du texte chiffré, octets suivants du texte chiffré, et tag final de 16 octets — restent intacts.

#### 2. Déroulement dans le processeur du récepteur

**Étape A — Lecture et parsing.** Le récepteur lit les 17 premiers octets. L'en-tête magique vaut bien `LANT`, la version est supportée, le nonce de 96 bits est extrait. Ces opérations sont purement syntaxiques et réussissent : l'altération ne touche pas cette zone.

**Étape B — Extraction du texte chiffré et du tag.** Le tampon est découpé en $\text{texte\_chiffré} = \text{buffer}[17..n-16)$ et $\text{tag\_fichier} = \text{buffer}[n-16..n)$. Le 5ᵉ octet du texte chiffré (altéré) se trouve bien dans la première zone. Le tag, lui, n'a pas été touché : il contient toujours la signature Poly1305 *d'origine*, calculée par l'émetteur sur le texte chiffré *d'origine*.

**Étape C — Construction des AD.** Le récepteur reconstruit les Données Associées depuis son environnement local (dossier et nom de fichier). Supposons que le fichier n'ait pas été déplacé : les AD sont donc identiques à celles utilisées par l'émetteur.

**Étape D — Appel à ChaCha20-Poly1305 (vérification AEAD).** C'est ici que la faute est détectée. La fonction AEAD procède dans cet ordre :

1. **Dérivation de la sous-clé Poly1305.** À partir de la clé symétrique de 256 bits et du nonce, ChaCha20 génère une sous-clé de 256 bits dédiée à Poly1305. Cette étape dépend uniquement de la clé et du nonce, pas du message : elle produit donc la même sous-clé que chez l'émetteur.

2. **Calcul du tag candidat.** Poly1305 évalue un polynôme modulo $2^{130} - 5$ sur les **données authentifiées**, c'est-à-dire :
   - les Données Associées (AD),
   - le **texte chiffré** (et non le texte clair),
   - les longueurs de ces deux blocs, encodées sur 64 bits en little-endian.

   Le chapitre l'énonce explicitement : *« l'algorithme va recalculer le tag Poly1305 en utilisant la clé, le nonce, les AD et le texte chiffré »*. Le 5ᵉ octet du texte chiffré ayant été altéré, l'entrée du polynôme change, et la propriété d'avalanche de l'arithmétique modulaire garantit que le résultat est **radicalement différent** du tag d'origine.

3. **Comparaison en temps constant.** Le tag candidat (recalculé) est comparé au tag extrait du fichier (d'origine) par une routine à temps constant (XOR et OR cumulés sur les 16 octets). La probabilité que deux tags Poly1305 distincts coïncident est bornée par $2^{-128}$ pour un adversaire qui ne connaît pas la clé. La comparaison échoue donc avec une probabilité de :

$$
P(\text{détection}) = 1 - 2^{-128} \approx 1 - 2{,}9 \times 10^{-39}
$$

Ce nombre est si proche de 1 qu'aucune instance réaliste ne verra la faute passer inaperçue.

#### 3. Sortie de la fonction AEAD et principe du « fail-stop »

L'implémentation correcte de ChaCha20-Poly1305 est **atomique** : elle ne libère le texte clair que si le tag est valide. Puisque la comparaison échoue, la fonction renvoie $(\bot, \bot)$ — ni tag validé, ni texte clair. Le déchiffrement ChaCha20 proprement dit (XOR du flux pseudo-aléatoire avec le texte chiffré) peut avoir été calculé dans un tampon interne du module cryptographique, mais ce tampon **n'est jamais exposé à l'application appelante**.

#### 4. Traitement applicatif de l'échec

Conformément au pseudo-code de l'exercice 1 :

- **Zeroization** : le tampon `buffer` (qui contenait l'intégralité du fichier, y compris le texte chiffré altéré) et tout tampon interne éventuel sont écrasés par des zéros via `sécuriser_effacer`. Le système d'exploitation recycle ensuite les pages mémoire selon son comportement habituel, mais l'application a déjà supprimé les références.
- **Journalisation** : un événement d'incident est écrit dans le journal de sécurité, mentionnant le nom du fichier et la nature de l'échec (tag invalide), sans inclure le moindre octet de texte chiffré ou clair.
- **Quarantaine ou suppression** : le fichier altéré est déplacé dans une zone de quarantaine ou effacé de la boîte aux lettres.
- **Retour à l'appelant** : la fonction renvoie un code d'erreur générique (`ERREUR_AUTHENTICITE`), sans message détaillé qui pourrait servir d'oracle à l'adversaire.

#### 5. Pourquoi aucune notification « fichier partiellement corrompu » n'est émise

C'est une conséquence directe du couplage AEAD et du principe **fail-stop** énoncé dans le chapitre :

- **Pas de déchiffrement partiel observable.** Le texte clair n'existe pas tant que le tag n'est pas valide. Même si ChaCha20, en tant que chiffrement par flux, *pourrait* techniquement produire un clair octet par octet (le 5ᵉ octet altéré produirait un octet de clair faux, les suivants seraient corrects grâce à la nature XOR du flux), l'API AEAD ne permet pas d'y accéder. L'application métier ne voit qu'un booléen : valide ou invalide.

- **Pas d'état intermédiaire signalé.** Signaler « partiellement corrompu » reviendrait à révéler à l'adversaire que *certains* octets du texte chiffré sont corrects — une fuite d'information qui ouvrirait la voie à des attaques par oracle. Le chapitre est catégorique : *« le récepteur ne doit pas tenter de réparer le fichier »* et *« aucun octet de texte clair n'est libéré tant que la signature cryptographique n'a pas été validée »*.

- **Sémantique binaire.** Du point de vue de l'application métier, un fichier est soit **intégralement authentique et exploitable**, soit **inexistant**. Il n'y a pas de troisième état. C'est cette discipline qui empêche toute exploitation d'un oracle de déchiffrement, même involontaire.

#### 6. Résumé chronologique

| Étape | Résultat |
|-------|----------|
| Lecture de l'en-tête (17 octets) | Succès : `LANT`, version 0x01, nonce extrait |
| Découpage texte chiffré / tag | Succès : le 5ᵉ octet altéré est dans le texte chiffré |
| Construction des AD locales | Succès : contexte correct |
| Dérivation sous-clé Poly1305 | Succès : identique à celle de l'émetteur |
| Calcul du tag candidat sur le **texte chiffré** altéré + AD | Échec : tag radicalement différent |
| Comparaison en temps constant | Échec ($p = 1 - 2^{-128}$ de détection) |
| Libération du texte clair | **Non** — la fonction renvoie $\bot$ |
| Zeroization des tampons | Réalisée immédiatement |
| Notification à l'application métier | **Aucune** — code d'erreur générique uniquement |

**Conclusion** : l'adversaire n'obtient aucune information exploitable. Le système rejette le fichier dans son intégralité avant que le processeur n'ait eu à interpréter le sens du message, conformément au principe du *fail-stop* décrit au chapitre 9.

### Exercice 3 — Le rapport d'incident

## Corrigé — Exercice 3 : Le rapport d'incident

### Ce qu'on évalue
Un rapport d'une page pour une direction technique : (i) justification de l'arrêt de sécurité, (ii) réfutation de la « simple resync d'horloges », (iii) procédure de rétablissement exacte. Sans produit commercial ni bibliothèque nommée.

### Exemple de rapport modèle

---

**RAPPORT D'INCIDENT DE SÉCURITÉ — CONFIDENTIEL**

**Émetteur :** Équipe sécurité, serveur récepteur de la Lanterne  
**Destinataire :** Direction technique  
**Objet :** Perte de l'état de fraîcheur (journal des compteurs) — arrêt de la réception, rotation de clé requise  
**Classification :** Incident majeur — disponibilité et authenticité menacées, confidentialité intacte

**1. Synthèse**
Un script de maintenance automatisé, mal configuré, a écrasé le journal local des compteurs du serveur récepteur. La clé symétrique de 256 bits **n'a pas été compromise** : la confidentialité des fichiers déjà déposés reste entière. En revanche, l'état de fraîcheur par émetteur (identifiant 32 bits ‖ compteur monotone 64 bits) est **totalement perdu**. Le système ne peut plus distinguer un message frais d'un message légitime mais obsolète rejoué par l'adversaire. La réception est suspendue jusqu'à rétablissement.

**2. Pourquoi le système ne peut plus accepter de fichiers en toute sécurité**

Le modèle de menace suppose un adversaire ayant accès **lecture/écriture** sur la boîte aux lettres : il peut copier, conserver et re-déposer d'anciens fichiers.

Après la perte du journal :
- Un fichier ancien a toujours un en-tête `LANT` valide, un nonce valide, un tag AEAD valide (la clé et le contexte n'ont pas changé).
- Le récepteur ne dispose plus de la référence « dernier compteur accepté pour cet identifiant d'émetteur ». Toute règle du type « compteur strictement supérieur au dernier » est **inapplicable** : il n'y a plus de borne.
- Deux attitudes sont possibles, et **les deux sont inacceptables** :
  - *Tout rejeter* : déni de service permanent (les nouveaux fichiers sont aussi légitimes).
  - *Tout accepter* : l'attaque par rejeu du chapitre redevient possible — un adversaire peut réintroduire un ancien relevé « Système nominal » à la place d'une alerte critique, ou faire rejouer un vieux rapport d'analyste.

Sans état, la cryptographie symétrique **ne fournit aucune fraîcheur** : un texte chiffré valide le restera pour l'éternité tant que la clé est secrète. L'intégrité au sens octet-à-octet est prouvée, mais l'**unicité temporelle** ne l'est plus.

**3. Pourquoi une resynchronisation des horloges ne suffirait pas**

Il est tentant d'ajouter un horodatage dans le texte clair ou les AD, puis de rejeter tout message dont la date s'écarte de quelques minutes de l'horloge serveur. Ce serait une mauvaise pratique, précisément documentée dans notre atelier :

- Les horloges **dérivent** (CMOS défaillant, capteurs embarqués sans horloge matérielle fiable).
- Les désynchronisations **NTP** sur infrastructure cloud créent des fenêtres d'acceptation erratiques.
- Une règle de tolérance temporelle transforme une panne de batterie ou de service de temps en **déni de service massif** (tout est rejeté en dehors de la fenêtre).
- Un horodatage **n'est pas un compteur monotone** : il est régressible, sautable, et un adversaire qui ne peut pas reculer l'horloge du récepteur peut tout autant rejouer un fichier dans la fenêtre de tolérance (rejeu « à froid » dans les minutes suivant l'émission légitime).
- Surtout : l'horloge ne dit rien de « quelle valeur de compteur ai-je déjà acceptée ». Elle remplace un état cryptographique précis par une heuristique fragile. La seule source de vérité fiable en relation symétrique point à point est le **compteur monotone persisté localement**.

Conclusion : on ne « rebâtit » pas la fraîcheur sur une horloge ; on repart sur un état neuf et une clé neuve.

**4. Procédure de rétablissement (ordre strict)**

1. **Immédiatement** : passer le récepteur en mode rejet (aucune réception), retirer la boîte aux lettres de la rotation automatique des fichiers, conserver l'état actuel pour analyse.
2. **Inventaire** : confirmer par les journaux d'audit que la clé n'a jamais quitté les tampons protégés du récepteur et de l'émetteur ; confirmer l'étendue exacte de la perte (quels identifiants d'émetteur, quelles plages de compteurs).
3. **Rotation de clé (obligatoire)** : on ne peut pas restaurer un système *stateless* en devinant l'historique.
   a. **Génération d'entropie** : prélever de l'entropie du générateur aléatoire matériel du serveur (bruit matériel, événements d'entrée/sortie) — pas d'un mot de passe, pas d'un générateur déterministe. Ensuite, étendre via un **GDF/CSPRNG** certifié pour obtenir exactement 256 bits : $K_{\text{neuve}} \leftarrow \{0,1\}^{256}$.
   b. **Indépendance** : la nouvelle clé doit être tirée **indépendamment** de l'ancienne (nouvelle graine, jamais « ancienne clé + 1 »).
   c. **Distribution hors bande** : établir $K_{\text{neuve}}$ par un canal hors bande authentifié (échange de clés asymétrique initial, dérivation partagée, ou transfert manuel sur support contrôlé) **entre chaque émetteur et le récepteur** — jamais dans la boîte aux lettres, qui est sous contrôle de l'adversaire.
   d. **Réinitialisation de l'état** : pour chaque émetteur, $\text{dernier compteur} \leftarrow 0$ ; restructurer le nonce comme d'habitude : 32 bits d'identifiant d'émetteur (peuvent être conservés) ‖ 64 bits de compteur repartant à zéro (monotone strict).
   d. **Journalisation** : créer un journal neuf, **atomique** (écriture temporaire + vérification d'intégrité + renommage atomique), avec sauvegardes et test de restauration — l'incident racine est une écriture non protégée de l'état.
   e. **Purger** : supprimer les anciens fichiers de la boîte aux lettres chiffrés sous l'ancienne clé ou les marquer définitivement illisibles ; révoquer $K_{\text{ancienne}}$ de toute configuration.
4. **Validation** : test de bout en bout — un nouveau fichier accepté ; une copie d'ancien fichier rejetée (rejeu) ; un fichier avec un ancien nonce sous la **nouvelle** clé rejeté (tag invalide, car $K_{\text{neuve}} \ne K_{\text{ancienne}}$).
5. **Reprise progressive** puis clôture avec analyse de cause racine et durcissement du script de maintenance.

**5. Garanties restantes pendant l'arrêt**
Confidentialité : intacte (clé non compromise, chiffrés opaques). Intégrité : intacte (tags toujours vérifiables). Authenticité de clé : intacte. **Fraîcheur : perdue**, d'où l'arrêt. Non-répudiation et confidentialité persistante : hors de portée de la cryptographie symétrique, comme toujours dans cet atelier.

**Décision demandée :** autorisation de rotation de clé et de mise en service du journal atomique.

---

### Critères d'une bonne réponse
- **Clairvoyance sur ce qui est perdu** : distinguer explicitement confidentialité (OK) / intégrité + authenticité (OK) / fraîcheur (perdue) ; comprendre que le rejeu reste détectable au niveau octets mais plus au niveau temporel.
- **Refus argumenté de l'horloge** : au moins deux arguments techniques (dérive/désync NTP, déni de service, fenêtre de rejeu, absence de borne « dernier compteur »).
- **Procédure ordonnée** : entropie → 256 bits via CSPRNG → distribution hors bande → réinitialisation du compteur à 0 → journal atomique → purge des anciens fichiers → tests (acceptation d'un neuf, rejet d'un rejeu).
- **Pas de faux espoir** : pas de « restaurer le journal depuis une sauvegarde » si celle-ci n'est pas garantie, pas de « continuer avec la même clé en attendant », pas d'horodatage présenté comme suffisant.
- **Format** : une page, ton technique, pas de produit commercial ni de bibliothèque nommée, aucun inventeur ni référence externe.

### Erreurs fréquentes
- Dire que la clé étant intacte, tout va bien → oublie la fraîcheur.
- Proposer une simple resynchronisation NTP → contredit le chapitre.
- Réutiliser la même clé avec un compteur repartant à zéro **sans changer de clé** : l'ancien nonce (ancien id + ancien compteur) pourrait alors correspondre à un fichier conservé par l'adversaire et être rejoué avec un tag encore valide sous la même clé ; ou, pire, créer un risque de collision de nonce si l'identifiant d'émetteur change. La rotation de clé est la procédure exacte prévue par le chapitre.
- Tirer la nouvelle clé d'une source déterministe dérivée de l'ancienne.
- Distribuer la nouvelle clé *via la boîte aux lettres* (channel contrôlé par l'adversaire).

### Résultat final
Le rapport doit établir : sans journal, plus de distinction frais/obsolète → réception suspendue ; les horloges ne remplacent pas un compteur monotone persisté ; le rétablissement exige une **nouvelle clé de 256 bits tirée d'une entropie matérielle via un CSPRNG, distribuée hors bande**, un compteur remis à zéro, un journal neuf atomique, la purge des anciens chiffrés, puis des tests de rejeu.

## Chapitre 12 — Hacher dans les protocoles : engagement, sel, mémoire

### Exercice 1 — Construire un engagement en deux phases avec une valeur fictive

### Objectif de l'exercice
Comprendre le déroulement chronologique d'un protocole d'engagement et le rôle crucial de l'aléa (nonce) pour garantir la propriété de dissimulation.

### Corrigé détaillé

**1. Description des deux phases**

*   **Phase 1 (L'engagement) :** 
    Alice (l'engageur) tire un aléa $r$ de 128 bits (ici `4c8a…`). Elle calcule l'empreinte $h = H(\text{ctx} \parallel r \parallel m)$, soit $h = H(\text{"engagement-v1"} \parallel \text{4c8a…} \parallel \text{"livraison=oui"})$. 
    *Ce qui circule :* Alice envoie à Bob uniquement l'empreinte $h$, la chaîne de domaine $\text{ctx}$ et l'identifiant de la fonction de hachage $H$. Les valeurs $m$ et $r$ restent secrètes.

*   **Phase 2 (La révélation) :** 
    Une fois qu'Alice a bien reçu l'engagement de Bob (pour éviter qu'il n'adapte son choix en fonction de celui d'Alice), elle ouvre son enveloppe.
    *Ce qui circule :* Alice envoie le couple $(m, r)$, c'est-à-dire la valeur `"livraison=oui"` et l'aléa `4c8a…`. 
    *Vérification :* Bob recalcule $H(\text{"engagement-v1"} \parallel \text{4c8a…} \parallel \text{"livraison=oui"})$ et compare le résultat avec le $h$ reçu en Phase 1. S'il y a égalité, l'engagement est valide.

**2. Analyse de l'attaque (avec et sans aléa)**

L'adversaire intercepte $h$ lors de la Phase 1 et sait que $m \in \{\text{"livraison=oui"}, \text{"livraison=non"}\}$.

*   **Sans aléa ($h = H(\text{ctx} \parallel m)$) :**
    L'adversaire calcule lui-même les deux empreintes possibles : $h_1 = H(\text{"engagement-v1"} \parallel \text{"livraison=oui"})$ et $h_2 = H(\text{"engagement-v1"} \parallel \text{"livraison=non"})$. En comparant $h_1$ et $h_2$ avec le $h$ intercepté, il découvre instantanément la valeur de $m$. La propriété de **dissimulation** est totalement rompue. De plus, si la fonction $H$ est faible, il pourrait chercher une collision pour changer d'avis lors de la révélation.

*   **Avec un aléa de 128 bits ($h = H(\text{ctx} \parallel r \parallel m)$) :**
    Pour tester le candidat $m = \text{"livraison=oui"}$, l'adversaire doit deviner la valeur de $r$. L'espace de recherche pour $r$ est de $2^{128}$ possibilités. Il devrait répéter cet effort pour le second candidat. L'effort de calcul global reste de l'ordre de $2^{128}$ essais, ce qui est hors de portée avec les moyens de calcul actuels. L'aléa noie l'espace des valeurs possibles de $m$ dans un espace immense, garantissant la dissimulation. La garantie qu'Alice ne pourra pas présenter un autre $m'$ lors de la Phase 2 (la **liaison**) repose, elle, sur la résistance de $H$ aux collisions.

### Exercice 2 — Vérifier une branche d'arbre d'empreintes sur un exemple à quatre feuilles

### Objectif de l'exercice
Maîtriser le mécanisme de preuve d'appartenance (preuve de Merkle) et comprendre comment la structure de l'arbre dicte le chemin de vérification.

### Corrigé détaillé

**1. Preuve d'appartenance de $L_1$**

Le vérificateur possède la feuille $L_1$ et la racine authentifiée $R$. Pour le convaincre, on doit lui fournir les « frères » manquants le long du chemin qui relie $L_1$ à la racine.

*   **La preuve (chemin de hachage) :** Elle est constituée de la liste des nœuds frères : $[L_2, B]$.
*   **Calculs du vérificateur :** 
    1. Il reconstitue le nœud parent $A$ en calculant $A' = H(L_1 \parallel L_2)$.
    2. Il reconstitue la racine en calculant $R' = H(A' \parallel B)$.
*   **Vérification :** Il compare $R'$ à la racine publique $R$. Si $R' = R$, la preuve est valide. Le vérificateur n'a eu besoin de calculer que **2 empreintes** et de recevoir 2 valeurs, au lieu de télécharger les 4 feuilles.

**2. Preuve d'appartenance de $L_3$**

*   **La preuve :** Elle est constituée des nœuds frères de $L_3$ : $[L_4, A]$.
*   **Calculs du vérificateur :**
    1. Il calcule le nœud parent $B' = H(L_3 \parallel L_4)$.
    2. Il calcule la racine $R' = H(A \parallel B')$.
*   **Vérification :** Comparaison de $R'$ avec $R$.

**3. Pourquoi les deux chemins ne se ressemblent pas**

Les chemins diffèrent pour deux raisons fondamentales liées à la topologie de l'arbre :
1.  **Le frère de premier niveau change :** $L_1$ est appariée avec $L_2$, tandis que $L_3$ est appariée avec $L_4$. 
2.  **Le sous-arbre opposé change :** Pour remonter à la racine depuis le sous-arbre gauche (celui de $L_1$), le vérificateur a besoin du résumé du sous-arbre droit, qui est $B$. Inversement, depuis le sous-arbre droit (celui de $L_3$), il a besoin du résumé du sous-arbre gauche, qui est $A$.

*Note pédagogique :* Le vérificateur doit impérativement connaître la position (l'index ou la parité) de la feuille dans l'arbre. En effet, la fonction de hachage n'est pas commutative : $H(\text{gauche} \parallel \text{droite}) \neq H(\text{droite} \parallel \text{gauche})$. Sans cette information de position, le vérificateur ne saurait pas dans quel ordre concaténer $L_1$ et $L_2$, ou $A'$ et $B$.

**Généralisation :** Pour un arbre contenant $n$ feuilles, la hauteur de l'arbre est de $\log_2(n)$. Une preuve d'appartenance nécessitera donc toujours $\log_2(n)$ empreintes intermédiaires, ce qui rend la vérification extrêmement efficace même pour des millions d'objets.

### Exercice 3 — Expliquer pourquoi changer le sel réduit l'intérêt d'une table de correspondance

### Objectif de l'exercice
Comprendre le rôle exact du sel dans la protection des mots de passe, ce qu'il empêche (la mutualisation des attaques) et ce qu'il n'empêche pas (les attaques ciblées).

### Corrigé détaillé

**1. Ce que la table apporte contre la première ligne ($sel = \text{7b1e…}$)**

La table arc-en-ciel a été précalculée par l'attaquant spécifiquement pour la fonction $p \mapsto H(\text{7b1e…} \parallel p)$. Lorsqu'il vole la base de données et observe l'empreinte de la première ligne, il lui suffit de faire une recherche (lookup) dans sa table préexistante. S'il trouve l'empreinte, il lit le mot de passe `lavande` en face, sans avoir à effectuer le moindre calcul de hachage. Contre cette ligne, l'attaque est **immédiate et mutualisée**.

**2. Ce que la table apporte contre la seconde ligne ($sel = \text{2a90…}$)**

La table est **strictement inutilisable**. L'empreinte stockée pour la seconde ligne a été calculée avec un sel différent. L'attaquant ne trouvera pas cette empreinte dans sa table. Pour casser cette seconde ligne, il doit soit générer une toute nouvelle table arc-en-ciel spécifiquement pour le sel `2a90…` (ce qui coûte très cher en temps et en espace), soit revenir à une attaque par force brute (dictionnaire) mot par mot. Le sel a donc rempli son rôle : il a fait passer le coût de l'attaque d'un calcul global à un calcul par victime.

**3. Pourquoi les empreintes diffèrent alors que les secrets sont identiques**

Le sel fait partie intégrante de l'entrée de la fonction de hachage. L'empreinte n'est pas le hachage du seul mot de passe, mais le hachage de la concaténation du sel et du mot de passe : $H(s \parallel p)$. Puisque les fonctions de hachage cryptographiques se comportent comme des fonctions aléatoires (effet d'avalanche), deux entrées distinctes produisent des sorties totalement indépendantes. Ainsi, $H(\text{7b1e…} \parallel \text{lavande}) \neq H(\text{2a90…} \parallel \text{lavande})$. 
*Conséquence importante :* Cela masque le réemploi de mot de passe. Un administrateur ou un attaquant consultant la table ne peut pas deviner qu'Alice et Bob ont choisi le même secret.

**4. Ce que le sel ne fait PAS contre une attaque ciblée**

Le sel n'est pas un secret : il est stocké en clair dans la base de données à côté de l'empreinte. 
Si un attaquant cible spécifiquement le compte de la seconde ligne et soupçonne que le mot de passe est `lavande`, il lui suffit de :
1. Lire le sel public (`2a90…`).
2. Calculer $H(\text{2a90…} \parallel \text{lavande})$.
3. Comparer le résultat avec l'empreinte volée.

Cela ne prend qu'une fraction de milliseconde. **Le sel ne ralentit pas la devinette unitaire.** 

*Conclusion pédagogique :* Pour se protéger contre cette attaque ciblée hors ligne, le sel ne suffit pas. Il faut impérativement utiliser une fonction de dérivation de clé (KDF) conçue pour être lente et gourmande en mémoire (comme Argon2, scrypt ou PBKDF2 avec un grand nombre d'itérations). C'est la lenteur du KDF qui rendra le test unitaire coûteux pour l'attaquant, et non la présence du sel.

## Chapitre 13 — Résistance et migration des fonctions d'empreinte

### Exercice 1 — Exercice 1 — Planifier une transition en quatre étapes

# Exercice 1 — Planifier une transition en quatre étapes

## 0. Rappel des données du chapitre (à respecter à la lettre)

- Registre **append-only**, conservation dix ans, douze ans de SHA-1, environ $2 \times 10^6$ ajouts par jour, environ deux millions d'entrées déjà présentes à traiter côté politique.
- Quatre contraintes non négociables : on ne réécrit pas un journal scellé ; on ne modifie pas silencieusement une valeur citée dans un contrat ; on ne met pas à jour instantanément tous les vérificateurs ; on n'interrompt pas le flux quotidien.
- Pendant la fenêtre, chaque entrée porte deux empreintes calculées **sur les mêmes octets canoniques** : `empreinte_legacy` [sha1, déprécié] et `empreinte_id` [sha256, primaire], avec identifiant d'algorithme et version.
- Longueurs : SHA-1 $= 20$ octets $= 40$ caractères hexadécimaux ; SHA-256 $= 32$ octets $= 64$ caractères hexadécimaux.

**Note sur l'exemple de valeur.** Le chapitre illustre son format avec l'empreinte SHA-1 `a94a8fe5ccb19ba61c4c0873d391e987982fbbd3` : 40 caractères, conforme. En revanche, la ligne `empreinte_id` affichée dans l'illustration est **abrégée** ; toute valeur SHA-256 réellement stockée compte **64 caractères hexadécimaux**. Je note donc ce champ par `<64 caractères hexadécimaux>` plutôt que de reprendre une chaîne tronquée : présenter 42 caractères comme empreinte SHA-256 complète contredirait la règle 1 du chapitre (« 32 octets ne distinguent pas SHA-256 de SHA3-256 ni de BLAKE3 »).

Aucune mesure n'est inventée ici : les valeurs chiffrées citées plus bas sont soit des données du chapitre, soit des **cibles à mesurer** pendant l'inventaire.

---

## Étape 1 — Inventaire des usages

- **Objectif.** Savoir, avant toute écriture, *quel rôle* joue l'empreinte SHA-1 : simple contrôle d'affichage, recherche par identifiant, déclencheur de paiement, pièce joignante de signature — et distinguer les usages « étiquette » des usages « garantie ».
- **Condition d'entrée.** Décision de migrer prise ; journal lisible et non modifié ; accès aux journaux d'application et aux contrats ; périmètre des vérificateurs connu (internes, partenaires, application mobile ancienne).
- **Condition de sortie.** Un registre d'usages daté : pour chaque usage, l'algorithme attendu, le format, la version du logiciel, le statut (identifiant historique ou décision active), et une **mesure** de la part d'entrées référencées de l'extérieur par leur chaîne SHA-1.
- **Indicateur observable.** Taux de couverture de l'inventaire (usages recensés / usages repérés dans le code et les contrats) ; part d'entrées critiques dont la chaîne SHA-1 apparaît hors du registre — **valeur mesurée, jamais supposée**, c'est elle qui décide si l'ancien champ survit comme identifiant de jointure ; nombre de vérificateurs connus par version.

## Étape 2 — Écriture double

- **Objectif.** Faire porter chaque entrée nouvelle par deux empreintes, sans réécrire le journal, sans supprimer l'ancien champ, et sans qu'un champ puisse être retiré sans que la signature le trahisse.
- **Condition d'entrée.** Inventaire terminé ; format versionné disponible, avec identifiant d'algorithme (`sha1`, `sha256`) et numéro de version ; règle de séparation de domaine fixée (préfixe constant, par ex. `registre|sha256|184203|...`) ; calcul des deux empreintes sur les mêmes octets canoniques.
- **Condition de sortie.** Chaque nouvelle entrée contient `empreinte_legacy` (40 caractères hexadécimaux, `[sha1, déprécié]`) et `empreinte_id` (64 caractères hexadécimaux, `[sha256, primaire]`), les deux couvertes par la signature **avec leurs identifiants**, de sorte qu'on ne puisse ni retirer le champ primaire ni présenter l'enregistrement comme une entrée de version 1.
- **Indicateur observable.** $100\,\%$ des entrées nouvelles portant les deux champs et les deux identifiants ; $0$ entrée sans identifiant d'algorithme ; nombre d'erreurs « identifiant inconnu » (doit rester à zéro, sinon repli silencieux) ; suivi du surcoût de stockage — le chapitre l'évalue à environ 230 gigaoctets sur dix ans avant métadonnées et compression, coût prévisible, donc budgété.

## Étape 3 — Bascule des vérificateurs et traduction des références

- **Objectif.** Faire de SHA-256 la seule référence des décisions *avant* toute réduction d'émission ; appliquer l'asymétrie du chapitre : le producteur émet selon une politique, le vérificateur accepte un **ensemble** d'algorithmes avec règle de préférence et règle de rejet.
- **Condition d'entrée.** Écriture double stable (indicateur de l'étape 2 atteint) ; vérificateurs mis à jour **avant** que les producteurs n'arrêtent l'ancien algorithme ; table de correspondance signée `sha1 → sha256`, horodatée et vérifiable, disponible pour les entrées citées dans des contrats.
- **Condition de sortie.** Les vérificateurs : acceptent les deux algorithmes ; privilégient `sha256` dès qu'il est présent ; émettent un avertissement mesurable quand ils ne voient que `sha1` ; **rejettent fermement tout identifiant inconnu**, avec erreur claire, code d'erreur stable et piste d'audit — jamais de repli vers l'algorithme le plus faible.
- **Indicateur observable.** Courbe des avertissements « sha1 seul » comptés **par pair, par version d'application et par jour** (c'est cette courbe, non les réunions, qui décide de la fermeture) ; part des vérificateurs observés capables de lire `sha256` — cible $99{,}5\,\%$ ; nombre d'entrées critiques encore vérifiées uniquement en `sha1` ; nombre d'entrées référencées à l'extérieur ayant trouvé leur correspondance signée.

## Étape 4 — Gel et archive

- **Objectif.** Cesser d'émettre l'ancienne empreinte **sans la supprimer**, et rendre la décision auditable et revérifiable en 2050.
- **Condition d'entrée.** Critères de sortie atteints : plus aucune entrée critique vérifiée uniquement en `sha1` depuis quatre-vingt-dix jours, **et** $99{,}5\,\%$ des vérificateurs observés capables de lire `sha256`.
- **Condition de sortie.** Arrêt d'émission de `empreinte_legacy` (les champs des entrées existantes restent intacts) ; production d'un paquet d'archive contenant les octets originaux, les deux empreintes, les identifiants d'algorithme, la version du format et le logiciel de vérification figé.
- **Indicateur observable.** $0$ émission SHA-1 sur trente jours glissants ; taux de réussite de revérification de l'archive avec l'outil figé ; temps de restauration ; compteur d'échecs de jointure sur les références contractuelles (doit rester à zéro).

---

## Arbitrage : conserver l'ancien identifiant vs. sécurité des décisions nouvelles

La fausse dichotomie se dissout si l'on **sépare les deux fonctions du même champ**, conformément à la règle 9 du chapitre (« une empreinte ancienne peut rester une étiquette — un identifiant historique, une clé de jointure — tout en cessant d'être une garantie ») :

- toute **décision** (intégrité, acceptation, paiement) se fonde uniquement sur `empreinte_id` + `sha256` ;
- toute **résolution d'un identifiant externe** passe par la table signée `sha1 → sha256`, qui pointe vers le même enregistrement — « une couture, pas une réécriture » ;
- les deux empreintes **et leurs identifiants** sont couvertes par la même signature : c'est la règle 2, qui empêche l'attaque de déclassement (retirer `sha256`, présenter `sha1` comme valable) ;
- chaque valeur est documentée : date de création, politique en vigueur, champ d'usage (règle 9).

En cas d'arbitrage urgent, on sacrifie le confort de l'ancien identifiant, jamais la validité de la décision : mieux vaut refuser une entrée que l'accepter sur une empreinte dépréciée.

---

## Que faire si un partenaire refuse indéfiniment de mettre à jour son vérificateur

Jamais par un repli silencieux (règle 5 : « échouez fermé, mais explicitement »). Séquence attendue :

1. **Compter et alerter.** Son refus devient un compteur nommé (partenaire, version, jour) intégré à la courbe d'avertissements. Tant que le compteur monte, la fenêtre reste ouverte — mais le compteur est un *retard*, pas une excuse.
2. **Lui éviter la migration.** On lui fournit la table de correspondance signée `sha1 → sha256` et le paquet de vérification : son logiciel ancien continue de fonctionner, il lit l'identifiant historique, il obtient le même enregistrement. C'est un pont, pas un déclassement.
3. **Écrire l'échéance.** Fenêtre de transition datée, code d'erreur stable prévisible, message de rejet explicite à venir, piste d'audit. « La tolérance est une phase de transition, pas un état permanent. »
4. **Couper la dépendance, pas les données.** Passée l'échéance, ses requêtes concernant les décisions sensibles reçoivent une réponse fermée et tracée (identifiant inconnu / exigence `sha256`), par exemple en isolant ce partenaire dans une zone où aucune décision ne repose plus sur SHA-1. On ne réécrit ni ses références, ni le journal, et on ne reporte pas la fermeture de la fenêtre pour lui.
5. **Escalade documentée.** À défaut : maintien limité d'un canal dédié avec revue périodique, ou suspension de la jointure automatique pour ce partenaire, arbitrage tracé. À aucun moment le vérificateur ne bascule silencieusement sur `sha1` faute de `sha256`, et aucune décision ne s'appuie sur l'ancien champ.

---

## Résultat final

Plan de migration en **exactement quatre étapes** :

| # | Étape | Condition de sortie clé | Indicateur pivot |
|---|---|---|---|
| 1 | Inventaire | registre d'usages daté, statut étiquette / décision | part **mesurée** des références externes + taux de couverture |
| 2 | Écriture double | deux empreintes signées par entrée, mêmes octets canoniques | $100\,\%$ de doubles champs, zéro identifiant manquant |
| 3 | Bascule des vérificateurs | `sha256` prioritaire, rejet ferme des identifiants inconnus | courbe « sha1 seul » à zéro, $99{,}5\,\%$ de vérificateurs capables |
| 4 | Gel et archive | émission SHA-1 arrêtée, paquet d'archive complet | 0 émission sur 30 jours, revérification de l'archive réussie |

Arbitrage : l'ancien champ survit comme **identifiant de jointure signé**, jamais comme garantie de décision. Partenaire récalcitrant : ni repli silencieux, ni report indéfini — table signée, compteur nommé, échéance contractuelle, puis réponse fermée et tracée.

### Critères d'une bonne réponse

- exactement **quatre** étapes, calées sur les repères du chapitre (inventaire, écriture double, bascule, gel-archive) ;
- les **quatre rubriques** (objectif, condition d'entrée, condition de sortie, indicateur observable) présentes et distinctes pour chaque étape, l'indicateur étant quantifié ou comptable dans les journaux ;
- distinction explicite entre identifiant historique et garantie de décision, sans réécriture du journal ni substitution de chaîne contractuelle ;
- ordre correct : vérificateurs mis à jour **avant** les producteurs, critères de sortie chiffrés ($90$ jours, $99{,}5\,\%$) ;
- traitement du partenaire récalcitrant : refus explicite et tracé, table de correspondance, échéance, aucun repli silencieux ;
- aucune mesure ni valeur inventée : les chiffres sont ceux du chapitre ou des grandeurs déclarées comme à mesurer.

### Exercice 2 — Évaluer une sortie de 160 bits

## Corrigé de l'exercice 2

On considère une application produisant des empreintes de $n = 160$ bits avec une marge visée de 80 bits. On évalue les coûts génériques, puis on corrige l'analyse en tenant compte de trois facteurs réalistes.

---

### 1. Coûts génériques pour une fonction idéale de 160 bits

D'après les formules du chapitre :

- **Préimage** d'une empreinte donnée : environ $2^n = 2^{160}$ évaluations.
- **Seconde préimage** pour un message donné : environ $2^n = 2^{160}$ évaluations.
- **Collision** entre deux messages quelconques (paradoxe des anniversaires) : environ $2^{n/2} = 2^{80}$ évaluations.

---

### 2. La marge visée de 80 bits est-elle atteinte ?

La marge visée est de 80 bits. Or le coût générique d'une collision est exactement $2^{80}$. La marge nominale est donc **tout juste atteinte, sans aucune réserve** : elle est consommée dès l'origine, avant même toute considération de contexte, de multi-cibles ou d'adversaire quantique. Comme le souligne le repère de l'exercice, $2^{80}$ est exactement la racine carrée de $2^{160}$ : il n'y a pas de marge au-delà du seuil générique.

Pour la préimage et la seconde préimage, la marge est en revanche de 160 bits en classique, très supérieure à l'objectif.

**Conclusion partielle :** la marge de 80 bits est atteinte *nominalement* pour la collision, mais cette marge est exactement le plancher générique, sans aucun tampon.

---

### 3. Marge réelle une fois pris en compte les trois facteurs

#### a) Un million d'empreintes déjà stockées

Soit $T = 10^6 \approx 2^{20}$ empreintes publiques. Deux effets sont à considérer :

- **Probabilité d'une collision accidentelle parmi les $T$ valeurs :** elle est de l'ordre de $T^2 / 2^{n+1} = 2^{40} / 2^{161} \approx 2^{-121}$, ce qui est négligeable. Le risque de collision fortuite dans le registre existant est donc quasi nul.

- **Recherche de préimage parmi $T$ cibles :** le coût est d'environ $2^n / T = 2^{160} / 2^{20} = 2^{140}$. La marge effective en préimage passe de 160 bits à 140 bits, ce qui reste très confortable.

- **Collision ciblée :** la présence de $T$ cibles ne réduit pas significativement le coût d'une collision volontaire, qui reste dominé par $2^{80}$. L'effet principal du grand nombre de cibles est sur la préimage, pas sur la collision.

#### b) Sortie obtenue par troncature d'une fonction plus large

C'est le point critique. Le chapitre avertit explicitement : *couper une sortie, ce n'est pas changer de fonction, c'est emprunter une partie de sa marge.* Prendre les 20 premiers octets (160 bits) d'une fonction de 256 bits ou plus revient à construire une fonction dont :

- la collision générique tombe à $2^{80}$, pile au seuil visé ;
- **il n'y a pas de séparation de domaine** : le vecteur d'initialisation n'est pas distinct, contrairement à SHA-512/256. La fonction tronquée partage son domaine avec la fonction mère, ce qui peut exposer à des attaques par extension ou par confusion de contexte ;
- rien n'absorbe l'usure du temps ni l'évolution des attaques. La marge est exactement au seuil, sans tampon.

La troncature ne réduit pas le coût générique au-delà de $2^{80}$, mais elle supprime toute réserve et introduit un risque de confusion de domaine.

#### c) Adversaire quantique idéalisé

D'après le tableau du chapitre, pour $n = 160$ bits :

- **Préimage quantique** (algorithme de Grover) : coût de l'ordre de $2^{n/2} = 2^{80}$.
- **Collision quantique** (algorithme de Brassard, Høyer et Tapp) : coût de l'ordre de $2^{n/3} \approx 2^{53}$.

Face à un adversaire quantique idéalisé, la marge en collision tombe à environ **53 bits**, très en dessous de l'objectif de 80 bits. La marge en préimage tombe à 80 bits, exactement au seuil visé.

Le chapitre rappelle que ces chiffres sont des ordres de grandeur issus de modèles idéalisés et supposent une machine quantique tolérante aux fautes, avec des ressources physiques considérables. Ils ne constituent pas une échéance, mais une contrainte de conception pour les archives de longue durée.

---

### 4. Synthèse et recommandation pour un registre consulté pendant quinze ans

| Propriété | Classique (idéal) | Avec $T = 10^6$ | Troncature | Quantique idéalisé |
|---|---|---|---|---|
| Préimage | $2^{160}$ | $2^{140}$ (multi-cibles) | $2^{160}$ (inchangé) | $\approx 2^{80}$ |
| Seconde préimage | $2^{160}$ | $2^{160}$ | $2^{160}$ | $\approx 2^{80}$ |
| Collision | $2^{80}$ | $2^{80}$ | $2^{80}$, sans séparation de domaine | $\approx 2^{53}$ |

**Constat :** la marge de 80 bits en collision est exactement le plancher générique classique, sans aucun tampon. La troncature supprime la séparation de domaine. L'adversaire quantique idéalisé réduit la collision à $2^{53}$, bien en dessous de tout seuil acceptable pour un engagement de quinze ans.

**Recommandation.** Pour un registre consulté pendant quinze ans, le chapitre préconise 256 bits de sortie comme plancher pour tout ce qui sert à décider, et 384 ou 512 bits pour les engagements de très longue durée. Quinze ans correspondent à une durée significative, où l'érosion quantique potentielle doit être absorbée.

- **Minimum :** $n = 256$ bits (par exemple SHA-256 ou SHA3-256), garantissant 128 bits de collision classique et environ 85 bits de collision quantique idéalisée.
- **Recommandé pour quinze ans :** $n = 384$ bits (par exemple SHA-384 ou SHA3-384), garantissant 192 bits de collision classique et environ 128 bits de collision quantique idéalisée, avec une marge confortable pour absorber l'évolution des attaques et le coût multi-cibles.
- **À éviter absolument :** la troncature à 160 bits d'une fonction plus large, qui cumule marge nulle, absence de séparation de domaine et vulnérabilité quantique.

Le coût de stockage supplémentaire est modeste : passer de 20 octets à 48 octets par empreinte, pour vingt millions d'entrées quotidiennes, représente environ 560 mégaoctets bruts par jour, soit environ 3 téraoctets sur quinze ans avant compression — un coût prévisible et budgétable, infiniment préférable à un coût de corruption imprévu.

### Exercice 3 — Rédiger une note de cadrage

## Corrigé de l'exercice 3

L'exercice demande une note d'une demi-page structurée en trois paragraphes, face à un billet anonyme affirmant qu'une collision pratique a été trouvée sur SHA-256 « avec $2^{90}$ opérations ». Voici un exemple de réponse modèle.

---

### Exemple de note de cadrage

**Destinataires :** équipe technique et responsable de la sécurité du registre.
**Objet :** cadrage suite à un billet anonyme annonçant une collision sur SHA-256.
**Date :** [date du jour].

---

#### Fait établi

À ce jour, aucune collision pratique sur la fonction SHA-256 complète n'a été publiée dans une conférence à comité de lecture, ni accompagnée de code reproductible, de vecteurs publics ou d'une réplication indépendante. Les affaiblissements documentés concernent d'autres fonctions : collisions MD5 produites par l'équipe de Xiaoyun Wang (2004–2005), collisions à préfixe choisi sur MD5 démontrées par Marc Stevens et ses collaborateurs, collision SHA-1 publique de 2017 par Stevens, Bursztein, Karpman, Albertini et Markov. Pour SHA-256, les attaques connues portent sur des variantes réduites à un nombre limité de tours, et non sur la fonction complète. Les recommandations actuelles des organismes de normalisation maintiennent SHA-256 comme fonction recommandée pour l'usage courant. Aucun élément vérifiable ne confirme l'annonce reçue.

#### Évaluation

Le billet anonyme avance un chiffre de $2^{90}$ opérations sans préciser s'il s'agit d'opérations classiques ou de portes quantiques, de temps ou de mémoire, sur la fonction complète ou sur un composant réduit. Il ne fournit ni article, ni code, ni nom d'auteur, ni soumission à une conférence, ni vecteurs reproductibles. Plusieurs questions restent ouvertes : la propriété atteinte est-elle bien une collision, ou un distinguisher, ou une attaque sur une variante réduite ? Le modèle de coût est-il classique ou quantique ? L'attaque change-t-elle quelque chose à notre usage précis, où les empreintes sont liées à un contexte, à un identifiant d'algorithme et à un sel ? Si l'annonce se confirmait, l'impact hypothétique serait une réduction de la marge de collision de SHA-256, actuellement de $2^{128}$ en classique, à un niveau qui rendrait la fonction inadaptée aux engagements de longue durée, mais ne remettrait pas immédiatement en cause les contrôles éphémères ni les constructions à clé comme HMAC-SHA-256, dont la sécurité ne repose pas uniquement sur l'anti-collision.

#### Rumeur

Nous ne savons pas si cette annonce est fondée, exagérée ou fausse. Nous ne savons pas si l'auteur dispose d'une attaque reproductible, d'une attaque théorique non encore publiée, ou d'un résultat sur une variante réduite présentée à tort comme portant sur la fonction complète. Nous ne savons pas si une réplication indépendante est en cours. En l'absence de code, de vecteurs, d'auteurs identifiés et de soumission à une conférence, cette annonce reste classée comme rumeur, quelle que soit la sophistication apparente du chiffre de $2^{90}$. La condition qui déclencherait une migration effective est la suivante : publication d'un article avec des vecteurs reproductibles, réplication indépendante confirmée, et mise à jour des recommandations par au moins un organisme de normalisation reconnu. D'ici là, nous ne modifions pas nos algorithmes, nous ne lançons pas de migration d'urgence, et nous gelons les décisions qui reposeraient sur l'hypothèse que SHA-256 est déjà cassé.

**Communication externe.** Si des partenaires ou des utilisateurs nous interrogent, notre réponse est que nous surveillons l'information, que nous attendons une publication vérifiable avant d'agir, et que notre système est conçu pour changer d'empreinte proprement le moment venu — nous ne promettons pas que notre système est inattaquable, nous affirmons qu'il est capable de migrer sans fracas si une primitive venait à être affaiblie de manière confirmée.

---

### Critères d'une bonne réponse

Une bonne réponse à cet exercice respecte les critères suivants :

1. **Le paragraphe « Fait établi » ne contient que des informations vérifiables** : attaques documentées avec auteurs, dates et publications ; recommandations actuelles des organismes de normalisation ; absence de confirmation de l'annonce. Aucune spéculation, aucun conditionnel.

2. **Le paragraphe « Évaluation » pose les six questions du chapitre** : propriété atteinte, fonction exacte visée, complexité et modèle, existence d'un article et d'une réplication, impact sur l'usage précis, mise à jour des recommandations. Il distingue l'impact sur les usages qui dépendent de l'anti-collision (signatures, identifiants uniques) de ceux qui n'en dépendent pas directement (HMAC, contrôles éphémères avec contexte).

3. **Le paragraphe « Rumeur » nomme explicitement ce qui manque** : auteur, code, vecteurs, réplication, modèle de coût. Il formule une condition de déclenchement précise et vérifiable, et non un seuil flou comme « si la menace se confirme ».

4. **La phrase finale sur la communication externe évite deux écueils** : promettre l'inviolabilité (« notre système est inattaquable ») et céder à la panique (« nous devons tout migrer immédiatement »). Elle affirme l'agilité du système comme propriété démontrable, non comme promesse absolue.

5. **Le ton est mesuré.** Une annonce non vérifiée n'est ni démentie sans vérification ni traitée comme un fait. La note classe l'information, puis décide. Elle emploie le mot « marge » plutôt que le mot « impossible ».

## Chapitre 14 — Atelier d'intégrité : du fichier au registre

### Exercice 1 — Écrire la procédure de vérification en cinq étapes

**Exemple de réponse modèle :**

1. **Isolement et gel (Quarantaine)** : Dès réception de l'alerte, l'administrateur doit isoler le fichier suspect. Il ne faut ni l'ouvrir, ni le modifier, ni relancer le script de vérification. Le fichier doit être déplacé (ou copié bit-à-bit) vers une zone de quarantaine sécurisée et en lecture seule, afin de préserver l'état de la scène pour une analyse forensique ultérieure.
2. **Vérification de l'intégrité du registre** : Avant d'analyser le fichier, il faut s'assurer que le registre lui-même n'a pas été compromis. L'administrateur doit vérifier la chaîne de hachage du registre ($R_n$) et comparer la dernière empreinte avec l'ancrage externe (serveur distant ou horodatage public). Si la chaîne est brisée, l'attaque est systémique ; si elle est intacte, le registre est fiable et la divergence est confirmée.
3. **Élimination des causes légitimes et matérielles** : L'administrateur doit croiser les logs d'accès au fichier avec les plannings de production pour vérifier si une mise à jour légitime (ex: correctif automatisé, logiciel de CAO) a eu lieu sans mise à jour du registre. Il doit également consulter les journaux SMART et les logs du système de fichiers (ex: ZFS scrub) pour écarter une défaillance matérielle (*bit-rot*).
4. **Investigation forensique et qualification** : Si les causes légitimes et matérielles sont écartées, l'hypothèse de la compromission est retenue. L'administrateur analyse l'image forensique du fichier en quarantaine (recherche de code malveillant, comparaison binaire avec la version saine) et inspecte les logs d'authentification et du réseau pour identifier le vecteur d'intrusion.
5. **Restauration, communication et post-mortem** : Une fois l'incident qualifié, le fichier corrompu est détruit de manière sécurisée et remplacé par la dernière version saine dont l'empreinte correspond au registre. L'administrateur communique l'incident aux métiers (ex: responsable de production) et rédige un rapport post-mortem pour ajuster les procédures et les droits d'accès.

**Critères d'une bonne réponse :**
- Le respect strict de la contrainte des cinq étapes chronologiques.
- La mention explicite de la **quarantaine** et de la préservation des preuves (ne pas altérer le fichier).
- La vérification de la **chaîne de hachage** du registre pour valider la source de vérité.
- La distinction claire entre l'analyse technique (logs, forensique) et la communication avec les métiers (rapport, restauration).

### Exercice 2 — Simuler une divergence et proposer une investigation méthodique

**Exemple de réponse modèle :**

**Hypothèse 1 : Modification par un logiciel légitime**
*Description :* Un logiciel utilisé par l'employé (lecteur PDF, antivirus, outil de signature électronique ou logiciel de gestion documentaire) a modifié les métadonnées internes du fichier PDF (ex: mise à jour du champ de date de dernière ouverture, ajout d'un flux de métadonnées XMP) sans que le contenu visuel du contrat ne change. L'empreinte SHA-256 change car le fichier binaire a été altéré.
*Artefacts à inspecter :*
- **Commande/Outil :** Utiliser un outil de comparaison binaire (comme `hexdump` ou `cmp`) entre la version en quarantaine et la version saine issue de la sauvegarde.
- **Log :** Analyser les logs d'exécution des processus sur le poste de travail de l'employé (EDR ou logs système) pour voir quel logiciel a accédé au fichier en écriture.

**Hypothèse 2 : Attaque ciblée (Menace interne ou accès distant)**
*Description :* Un attaquant a réussi à modifier le fichier sur le serveur de fichiers pour altérer les termes du contrat (ex: changer un prix ou une quantité de titane), mais n'a pas pu modifier le registre WORM grâce à la séparation des domaines de confiance.
*Artefacts à inspecter :*
- **Log :** Examiner les logs d'authentification (SSH, SMB, SSO) et les logs d'accès au partage réseau `/contrats/` pour identifier une connexion inhabituelle ou un compte compromis ayant des droits d'écriture.
- **Artefact :** Vérifier les journaux de l'antivirus/EDR sur le serveur de fichiers pour détecter une activité suspecte ou un outil d'administration à distance utilisé par l'attaquant.

**Hypothèse 3 : Processus d'archivage ou de synchronisation défectueux**
*Description :* Le fichier présent sur le disque n'est pas celui qui a été haché à l'origine. Par exemple, un script de synchronisation a écrasé le fichier signé par une version de travail antérieure ou un brouillon présent sur le poste d'un autre employé, ou le script de génération du manifeste a haché un fichier temporaire au lieu du fichier final lors de l'enregistrement initial.
*Artefacts à inspecter :*
- **Log :** Consulter les logs du système de fichiers (ex: `auditd` sur Linux) pour voir l'historique des opérations d'écriture (`write`, `rename`, `unlink`) sur ce fichier précis depuis 6 mois.
- **Artefact :** Vérifier les métadonnées du système de fichiers (`stat` sous Linux) pour comparer la date de dernière modification (`mtime`) avec la date de création de l'empreinte dans le registre. Si le `mtime` est postérieur à l'horodatage du registre sans qu'aucune validation officielle n'ait été faite, la synchronisation est en cause.

**Critères d'une bonne réponse :**
- La proposition de trois hypothèses bien distinctes et plausibles dans un environnement d'entreprise.
- L'identification d'artefacts techniques précis (logs système, comparaison binaire, métadonnées de fichier) pour chaque hypothèse.
- La compréhension que l'intégrité du registre WORM ($R_n$ valide) prouve que le registre n'a pas été falsifié, et que l'anomalie réside donc obligatoirement dans l'état actuel du fichier sur le disque ou dans l'historique de ses modifications.

### Exercice 3 — Chiffrer en ordre de grandeur le coût de vérification pour mille documents

**1. Volume total de données à traiter**
Le lot comprend $1\,000$ documents d'une taille moyenne de $15 \text{ Mo}$.
$$V = 1\,000 \times 15 \text{ Mo} = 15\,000 \text{ Mo}$$
Soit un volume total de **$15 \text{ Go}$** (ou $15\,000 \text{ Mo}$).

**2. Détermination du goulot d'étranglement**
Comparons les vitesses de traitement des différents composants :
- **Vitesse de calcul CPU (SHA-256)** : $2 \text{ Go/s} = 2\,000 \text{ Mo/s}$.
- **Vitesse de lecture I/O réseau** : $110 \text{ Mo/s}$ (contrainte par le réseau 1 Gbit/s).
Puisque la vitesse de lecture du réseau ($110 \text{ Mo/s}$) est très largement inférieure à la vitesse de calcul du processeur ($2\,000 \text{ Mo/s}$), le processeur passera l'essentiel de son temps à attendre les données.
**Le goulot d'étranglement est donc l'I/O réseau** (et par extension, l'I/O disque du NAS qui doit fournir ce flux).

**3. Temps théorique minimum de vérification**
Le temps est dicté par le goulot d'étranglement (le réseau).
$$t = \frac{\text{Volume total}}{\text{Vitesse du réseau}} = \frac{15\,000 \text{ Mo}}{110 \text{ Mo/s}} \approx 136,36 \text{ secondes}$$
Le temps théorique minimum est d'environ **$136$ secondes**, soit **2 minutes et 16 secondes**.

**4. Passage à un réseau 10 Gbit/s**
- **Nouveau temps théorique** : Un réseau 10 Gbit/s offre une bande passante théorique d'environ $1\,250 \text{ Mo/s}$ (et environ $1\,100 \text{ Mo/s}$ en pratique). Si le stockage du NAS est capable de suivre (ex: baie de SSD), le temps deviendrait :
$$t_{10G} = \frac{15\,000 \text{ Mo}}{1\,100 \text{ Mo/s}} \approx 13,6 \text{ secondes}$$
- **Nouveau goulot d'étranglement** : Si le NAS est équipé de disques durs mécaniques (HDD), sa vitesse de lecture séquentielle plafonne autour de $150$ à $200 \text{ Mo/s}$ (comme indiqué dans le chapitre). Dans ce cas, le réseau 10 Gbit/s n'est plus le goulot, c'est **l'I/O disque du NAS** qui le devient. Le temps réel serait alors limité par les disques :
$$t_{HDD} = \frac{15\,000 \text{ Mo}}{150 \text{ Mo/s}} = 100 \text{ secondes}$$
*Note pédagogique :* Si le NAS est entièrement flash (SSD) et sature le lien 10 Gbit/s ($1\,100 \text{ Mo/s}$), le CPU ($2\,000 \text{ Mo/s}$) reste encore assez rapide pour ne pas être le goulot principal, mais la latence réseau et les opérations de lecture de milliers de petits fichiers (IOPS) pourraient devenir la nouvelle limite physique avant le débit séquentiel pur.

## Chapitre 16 — Exposants discrets : $y = g^x$ dans un groupe fini

### Exercice 1 — Puissances de 3 modulo 11

**Objectif.** Construire la suite des puissances de $g=3$ dans $\mathbb{Z}_{11}^*$, déterminer son ordre, décider si $3$ est générateur, puis identifier le sous-groupe engendré.

**Étape 1 — Calcul séquentiel des puissances.** On part de $3^0 = 1$ et on multiplie par $3$ à chaque étape en réduisant modulo $11$ :

$$3^0 \equiv 1 \pmod{11}$$
$$3^1 \equiv 3 \pmod{11}$$
$$3^2 = 9 \equiv 9 \pmod{11}$$
$$3^3 = 27 = 2 \times 11 + 5 \equiv 5 \pmod{11}$$
$$3^4 = 3 \times 5 = 15 = 1 \times 11 + 4 \equiv 4 \pmod{11}$$
$$3^5 = 3 \times 4 = 12 = 1 \times 11 + 1 \equiv 1 \pmod{11}.$$

On retombe sur $1$ pour la première fois à l'exposant $5$. La suite complète est donc :

$$1,\; 3,\; 9,\; 5,\; 4,\; 1.$$

**Étape 2 — Ordre de $3$.** Par définition, $\operatorname{ord}(3)$ est le plus petit entier strictement positif $d$ tel que $3^d \equiv 1 \pmod{11}$. Ici $d = 5$.

**Étape 3 — Vérification de la divisibilité (théorème de Lagrange).** L'ordre du groupe $\mathbb{Z}_{11}^*$ vaut $p-1 = 10$. Le théorème de Lagrange impose que l'ordre de tout élément divise l'ordre du groupe. Or :

$$10 = 2 \times 5,$$

donc $5$ divise bien $10$. La condition est satisfaite, comme attendu.

**Étape 4 — $3$ est-il générateur ?** Un générateur de $\mathbb{Z}_{11}^*$ doit avoir pour ordre $p-1 = 10$, c'est-à-dire visiter les $10$ éléments non nuls. Ici, le cycle ne contient que $5$ éléments distincts :

$$\langle 3 \rangle = \{1, 3, 4, 5, 9\}.$$

Conclusion : **$3$ n'est pas un générateur** de $\mathbb{Z}_{11}^*$. Il engendre un sous-groupe strict d'ordre $5$.

**Étape 5 — Identification du sous-groupe.** Le chapitre rappelle qu'un élément d'ordre $(p-1)/2 = 5$ engendre exactement le sous-groupe des **résidus quadratiques** modulo $11$, c'est-à-dire les carrés. Vérifions :

$$1^2 \equiv 1,\quad 2^2 \equiv 4,\quad 3^2 \equiv 9,\quad 4^2 = 16 \equiv 5,\quad 5^2 = 25 \equiv 3 \pmod{11}.$$

L'ensemble des carrés modulo $11$ est exactement $\{1, 3, 4, 5, 9\}$, qui coïncide avec $\langle 3 \rangle$. Les cinq autres éléments $\{2, 6, 7, 8, 10\}$ sont des non-résidus quadratiques et ne seront jamais atteints par une puissance de $3$.

**Étape 6 — Vérification par la formule des ordres.** Le chapitre donne la règle $\operatorname{ord}(g^k) = d / \gcd(d, k)$. On sait (table du chapitre) que $2$ est générateur de $\mathbb{Z}_{11}^*$, donc $\operatorname{ord}(2) = 10$. On y lit également $2^8 \equiv 7 \pmod{11}$... en fait la table montre $2^7 \equiv 7$ ; relisons la table : $2^8 \equiv 3 \pmod{11}$. Ainsi $3 = 2^8$. La formule donne alors :

$$\operatorname{ord}(3) = \operatorname{ord}(2^8) = \frac{10}{\gcd(10, 8)} = \frac{10}{2} = 5.$$

On retrouve bien $5$.

**Résultat final.** La suite des puissances de $3$ modulo $11$ est $(1, 3, 9, 5, 4)$, de longueur $5$. L'ordre de $3$ vaut $5$, qui divise $10$. $3$ n'est pas générateur de $\mathbb{Z}_{11}^*$ ; il engendre le sous-groupe cyclique des résidus quadratiques $\{1, 3, 4, 5, 9\}$. La formule $\operatorname{ord}(2^8) = 10 / \gcd(10, 8) = 5$ confirme le résultat.

### Exercice 2 — Accord de clé avec de petits nombres

**Objectif.** Mettre en œuvre le protocole de Diffie–Hellman sur $p = 23$, $g = 5$, avec $a = 6$ et $b = 15$, puis se placer du côté d'un observateur passif.

**Étape 1 — Vérifier que $g = 5$ est générateur de $\mathbb{Z}_{23}^*$.** On construit la table des puissances de $5$ modulo $23$ en multipliant par $5$ à chaque pas et en réduisant :

| $n$ | $5^n \bmod 23$ | | $n$ | $5^n \bmod 23$ |
|---|---|---|---|---|
| 0 | 1 | | 11 | 22 |
| 1 | 5 | | 12 | 18 |
| 2 | 2 | | 13 | 21 |
| 3 | 10 | | 14 | 13 |
| 4 | 4 | | 15 | 19 |
| 5 | 20 | | 16 | 3 |
| 6 | 8 | | 17 | 15 |
| 7 | 17 | | 18 | 6 |
| 8 | 16 | | 19 | 7 |
| 9 | 11 | | 20 | 12 |
| 10 | 9 | | 21 | 14 |

À l'exposant $22 = p-1$, on retombe sur $1$, et les $22$ éléments non nuls $\{1, 2, \ldots, 22\}$ apparaissent chacun exactement une fois dans le cycle. Donc $\operatorname{ord}(5) = 22$ : **$5$ est un générateur de $\mathbb{Z}_{23}^*$.**

Remarque intermédiaire utile : $5^{11} \equiv 22 \equiv -1 \pmod{23}$, conformément au petit théorème de Fermat (puisque $(p-1)/2 = 11$), ce qui confirme que $5$ est un non-résidu quadratique — condition nécessaire pour être générateur.

**Étape 2 — Calcul de $A$ et $B$.**

$$A \equiv g^a = 5^6 \pmod{23}.$$

On lit dans la table : $5^6 \equiv 8$. Donc $A = 8$.

$$B \equiv g^b = 5^{15} \pmod{23}.$$

On lit dans la table : $5^{15} \equiv 19$. Donc $B = 19$.

**Étape 3 — Calcul du secret partagé côté Alice.** Alice reçoit $B = 19$ et calcule $s_A = B^a = 19^6 \bmod 23$. On procède par exponentiation rapide :

$$19^2 = 361 = 15 \times 23 + 16 \equiv 16 \pmod{23}.$$
$$19^4 = (19^2)^2 \equiv 16^2 = 256 = 11 \times 23 + 3 \equiv 3 \pmod{23}.$$
$$19^6 = 19^4 \times 19^2 \equiv 3 \times 16 = 48 = 2 \times 23 + 2 \equiv 2 \pmod{23}.$$

Donc $s_A = 2$.

**Étape 4 — Calcul du secret partagé côté Bob.** Bob reçoit $A = 8$ et calcule $s_B = A^b = 8^{15} \bmod 23$. Décomposons $15 = 8 + 4 + 2 + 1$ :

$$8^2 = 64 = 2 \times 23 + 18 \equiv 18 \pmod{23}.$$
$$8^4 \equiv 18^2 = 324 = 14 \times 23 + 2 \equiv 2 \pmod{23}.$$
$$8^8 \equiv 2^2 = 4 \pmod{23}.$$

Puis :
$$8^{15} = 8^8 \times 8^4 \times 8^2 \times 8^1 \equiv 4 \times 2 \times 18 \times 8.$$

On regroupe : $4 \times 2 = 8$, puis $8 \times 18 = 144 = 6 \times 23 + 6 \equiv 6$, enfin $6 \times 8 = 48 \equiv 2 \pmod{23}$.

Donc $s_B = 2$. On a bien $s_A = s_B = 2$ : **le secret partagé vaut $2$.**

**Étape 5 — Vérification par réduction de l'exposant.** L'ordre de $g = 5$ vaut $22$. Les exposants se réduisent donc modulo $22$. Calculons :

$$ab = 6 \times 15 = 90.$$
$$90 = 4 \times 22 + 2 \quad\Longrightarrow\quad 90 \equiv 2 \pmod{22}.$$

Ainsi :
$$s = g^{ab} \equiv 5^{90} \equiv 5^2 \pmod{23}.$$

Or $5^2 = 25 = 23 + 2 \equiv 2 \pmod{23}$. On retombe bien sur $2$, ce qui confirme l'égalité $B^a = A^b = g^{ab}$.

**Étape 6 — Point de vue de l'observateur passif.** Un observateur qui connaît $p$, $g$ et intercepte $A = 8$ peut simplement parcourir la table des puissances de $5$ : il lit la ligne $n = 6$, où figure $8$, et en déduit immédiatement $a = 6$. De même, à partir de $B = 19$, il lit $b = 15$ à la ligne $n = 15$. Une fois $a$ (ou $b$) retrouvé, il calcule $s = B^a = 19^6 \equiv 2$ et casse le secret.

Cet exercice illustre la **mécanique** du protocole, pas sa sécurité : avec $p = 23$, la table ne contient que $22$ lignes, et le DLP se résout par simple lecture. La sécurité réelle exige $p$ de plusieurs milliers de bits et un sous-groupe d'ordre $q$ premier d'au moins $256$ bits, comme détaillé dans le chapitre.

**Résultat final.** $5$ est générateur de $\mathbb{Z}_{23}^*$ ; $A = 8$, $B = 19$ ; le secret partagé est $s = 2$ ; contrôle via $ab \bmod 22 = 2$ et $5^2 \equiv 2$. Un observateur retrouve $a = 6$ (ou $b = 15$) par lecture directe de la table.

### Exercice 3 — Ordres de grandeur

**Objectif.** Donner une intuition chiffrée du coût des attaques contre le DLP, et comprendre pourquoi la taille de $p$ et la taille de $q$ jouent des rôles distincts.

On suppose un adversaire capable de $R = 10^{12}$ opérations par seconde (soit un téra-opération par seconde).

**Étape 1 — Recherche exhaustive sur $2^{40}$.** Le nombre de valeurs à tester est :

$$2^{40} = 1\,099\,511\,627\,776 \approx 1{,}1 \times 10^{12}.$$

Temps nécessaire :

$$t = \frac{2^{40}}{R} \approx \frac{1{,}1 \times 10^{12}}{10^{12}} \approx 1{,}1\text{ s}.$$

**Conclusion :** un espace de $40$ bits est cassé en environ une seconde avec une machine raisonnablement puissante. C'est pourquoi un exposant de seulement $40$ bits est totalement insuffisant.

**Étape 2 — Recherche exhaustive sur $2^{64}$.** On a :

$$2^{64} = 18\,446\,744\,073\,709\,551\,616 \approx 1{,}84 \times 10^{19}.$$

Temps nécessaire :

$$t = \frac{2^{64}}{10^{12}} \approx 1{,}84 \times 10^{7}\text{ s}.$$

En convertissant (une année $\approx 3{,}156 \times 10^7$ s) :

$$t \approx \frac{1{,}84 \times 10^7}{3{,}156 \times 10^7} \approx 0{,}58\text{ année},$$

soit environ **sept mois** (l'ordre de grandeur de plusieurs mois est retenu dans le corrigé indicatif). En pratique, une recherche exhaustive trouve la solution en moyenne à $q/2 = 2^{63}$ essais, ce qui divise le temps par deux (environ trois à quatre mois), mais l'ordre de grandeur reste celui d'une campagne réaliste pour un adversaire motivé.

**Conclusion :** un espace de $64$ bits n'est plus considéré comme sûr face à un adversaire doté de ressources importantes.

**Étape 3 — Attaque générique sur un sous-groupe d'ordre $q \approx 2^{256}$.** Les attaques génériques (baby-step giant-step, rho de Pollard) atteignent le DLP en $\sqrt{q}$ opérations, ce qui est optimal d'après la borne de Shoup. Ici :

$$\sqrt{q} \approx \sqrt{2^{256}} = 2^{128} \approx 3{,}4 \times 10^{38}.$$

Temps nécessaire :

$$t = \frac{2^{128}}{10^{12}} \approx 3{,}4 \times 10^{26}\text{ s}.$$

En années :

$$t \approx \frac{3{,}4 \times 10^{26}}{3{,}156 \times 10^7} \approx 1{,}1 \times 10^{19}\text{ années}.$$

**Conclusion :** l'ordre de grandeur est $\sim 10^{19}$ années, à comparer à l'âge de l'Univers ($\sim 1{,}4 \times 10^{10}$ années). L'attaque est physiquement irréalisable. C'est précisément le niveau visé par les paramètres modernes (par exemple les courbes elliptiques à $256$ bits, où il n'existe pas d'attaque meilleure que les méthodes génériques).

**Étape 4 — Piège : augmenter $q$ sans augmenter $p$.** Dans $\mathbb{Z}_p^*$, l'attaque la moins chère n'est pas toujours l'attaque générique en $\sqrt{q}$. Dès que $p$ est de taille modérée, le **crible de corps de nombres (NFS)** s'applique, dont la complexité dépend de $p$ et non de $q$ :

$$L_p(1/3) = \exp\!\big(c\,(\ln p)^{1/3}(\ln\ln p)^{2/3}\big).$$

Conséquence : si l'on prend par exemple $p$ de $2048$ bits et $q$ de $512$ bits, l'attaque générique coûterait $\sqrt{q} \approx 2^{256}$ opérations — inaccessible — mais le NFS, qui ne regarde que $p$, coûte environ $2^{112}$ opérations, ce qui fixe la vraie sécurité. **Augmenter $q$ sans augmenter $p$ ne fait donc pas monter la sécurité réelle** : c'est $p$ qui devient le goulot d'étranglement.

C'est précisément la leçon du chapitre :

- pour viser environ $112$ bits de sécurité en corps finis, il faut $p \approx 2048$ bits (et $q \approx 256$ bits suffisent, puisque $\sqrt{q} \approx 2^{128}$ dépasse déjà les $112$ bits) ;
- pour viser environ $128$ bits de sécurité, il faut monter à $p \approx 3072$ bits ;
- à sécurité égale, les courbes elliptiques (chapitre 17) permettent des clés bien plus courtes parce qu'aucun analogue du NFS n'y est connu.

**Mises en garde.** Ces chiffres sont idéalisés : ils supposent un coût unitaire constant par opération, ignorent la mémoire (baby-step giant-step demande $O(\sqrt{q})$ éléments stockés), le parallélisme, les coûts de communication et les progrès algorithmiques futurs. Une évaluation rigoureuse de sécurité doit considérer l'attaque la moins chère, pas la plus mise en avant, et réévaluer périodiquement les tailles, comme le recommandent le NIST SP 800-57 et l'ANSSI.

**Résultat final.** À $10^{12}$ opérations par seconde : $2^{40}$ est cassé en $\sim 1$ s ; $2^{64}$ en quelques mois ; une attaque générique contre $q \approx 2^{256}$ coûterait $\sim 10^{19}$ années — hors d'atteinte. Mais dans $\mathbb{Z}_p^*$, augmenter $q$ sans augmenter $p$ n'apporte rien, car le NFS dépend de $p$ : c'est cette limitation structurelle qui motive le passage aux courbes elliptiques.

## Chapitre 18 — Signature : $s = Sign_{sk}(H(m))$ et $V_{pk}(m, s)$

### Exercice 1 — Message modifié

## Rappel de la situation

On dispose de :
- un message $m$ ;
- son empreinte $h = H(m)$ ;
- une signature valide $s = Sign_{sk}(h)$, produite avec la clé secrète $sk$ correspondant à la clé publique $pk$.

Un tiers construit $m'$ en modifiant **un seul bit** de $m$, puis soumet $(m', s)$ au vérificateur. On demande ce que fait $V_{pk}(m', s)$, pourquoi le verdict est presque certainement « refuser », et dans quel cas exceptionnel il pourrait être « accepter » sans nouvel usage de $sk$.

---

### 1. Ce que fait concrètement $V_{pk}(m', s)$

Rappelons la définition fonctionnelle du chapitre : la vérification est publique, déterministe et peu coûteuse ; elle évalue une relation mathématique entre trois objets (clé publique, message, signature) et un quatrième implicite : l'algorithme. Comme le chapitre le précise, on peut réécrire la vérification sous la forme équivalente

$$
h' = H(m'), \qquad \text{puis } R(pk, h', s).
$$

Le message n'intervient que par son digest. Concrètement, le vérificateur :

1. recalcule $h' = H(m')$ à partir des octets $m'$ reçus (et non à partir de $m$) ;
2. teste la relation $R(pk, h', s)$ propre au schéma (par exemple, pour ECDSA, les étapes $w = s^{-1} \bmod n$, $u_1 = h'w \bmod n$, $u_2 = rw \bmod n$, $X = u_1G + u_2Q$, puis $x(X) \bmod n = r$ ; pour Ed25519, $[S]B = R + [k]A$ avec $k = H(R \,\|\, A \,\|\, m')$) ;
3. rend « accepter » si la relation est satisfaite, « refuser » sinon.

Point important : le vérificateur **ne sait pas** que $m'$ diffère d'un $m$ originel. Il ne compare à rien d'autre qu'à la relation $R(pk, h', s)$.

---

### 2. Pourquoi le verdict est presque certainement négatif

La signature $s$ a été produite sur $h = H(m)$, donc elle satisfait

$$
R(pk, h, s) = \text{vrai}.
$$

Le vérificateur, lui, teste $R(pk, h', s)$ avec $h' = H(m')$. Or :

- $m' \neq m$ (un bit a été modifié) ;
- si $H$ résiste à la **préimage seconde** (et mieux encore, si elle est une fonction de hachage cryptographique au sens du chapitre 13), alors $h' \neq h$ avec une probabilité **écrasante** : pour un hachage de taille $n$ bits, la probabilité qu'un changement d'un bit laisse l'empreinte inchangée est de l'ordre de $2^{-n}$ dans le modèle idéal ;
- la signature étant liée à $h$, elle ne satisfait pas $R(pk, h', s)$ dès que $h' \neq h$ (dans un schéma EUF-CMA, produire $s$ valable sur un digest non signé coûterait une forge).

D'où, avec une probabilité négligeable :

$$
h' = H(m') \neq H(m) = h \quad \Longrightarrow \quad R(pk, h', s) = \text{faux} \quad \Longrightarrow \quad V_{pk}(m', s) = \text{« refuser »}.
$$

**Intuition pédagogique** : la signature n'a pas été « apposée sur le fichier », elle a été calculée sur une empreinte. Changer un bit du fichier change l'empreinte (quasi-)sûrement ; l'ancienne signature ne « colle » plus à la nouvelle empreinte. C'est exactement la propriété d'**intégrité** que le chapitre 4 rattachait au triangle des garanties.

---

### 3. Les cas exceptionnels d'un verdict positif

Le corrigé attend la liste des trois mécanismes qui pourraient rendre $V_{pk}(m', s) = $ « accepter » **sans** que $sk$ ait été de nouveau exercé :

1. **Collision de hachage** : $H(m') = H(m)$ alors que $m' \neq m$. Le digest étant identique, la signature reste valable : $R(pk, H(m'), s) = R(pk, H(m), s) = $ vrai. C'est le transfert de signature évoqué dans le chapitre : « une collision $H(m) = H(m')$ suffit à transférer une signature de $m$ vers $m'$ ». Ce n'est pas théorique : la collision choisie publiée en 2017 sur SHA-1 l'a rendu concret. Remarque : on résiste ici à la préimage seconde, pas seulement à la préimage — c'est pourquoi un hachage faible rend la signature faible avec lui.

2. **Faiblesse de l'implémentation** : par exemple un vérificateur qui ne recalcule pas $H(m')$ sur les octets exacts reçus, qui accepte une signature sur un digest différent de celui calculé, qui omet une comparaison, ou qui « devine » l'algorithme. Le verdict reste « accepter » mais la question posée à la vérification était mal posée — c'est la discipline de métadonnées du chapitre.

3. **Schéma malléable ou signature transformée** : un schéma qui accepte, pour un message donné, plusieurs signatures distinctes. L'exemple canonique du chapitre : ECDSA accepte aussi $(r, n-s)$ dès lors qu'elle accepte $(r, s)$. Ici toutefois nuance : la malléabilité ECDSA transforme $s$, elle ne modifie pas $m$ ; c'est pertinent si l'attaquant présente un $(m, s')$ valable avec $s' \neq s$, pas directement pour $(m', s)$ avec $m' \neq m$. L'essentiel est de comprendre qu'un verdict positif peut ne pas signifier « un seul objet signé » : c'est ce que menace la variante **SUF-CMA**, d'où l'exigence de forme canonique.

Enfin, le cas **hors attaque** : si l'attaquant possède $sk$, il signe simplement $H(m')$ et obtient $s' = Sign_{sk}(H(m'))$ valable. Mais ce n'est plus une attaque contre la signature : c'est un usage légitime du secret, hors périmètre de l'exercice (et rappelons que la question posée est « sans que la clé privée ait été utilisée à nouveau »).

---

### Réponse finale (en clair)

**$V_{pk}(m', s)$ recalcule $h' = H(m')$ puis teste $R(pk, h', s)$.** Comme $m' \neq m$ et que $H$ résiste à la préimage seconde, $h' \neq h$ avec une probabilité négligeable ; la signature, liée à $h$, ne satisfait pas la relation sur $h'$ : **le verdict est « refuser » avec une probabilité écrasante**.

**Un verdict positif sans nouvel usage de $sk$ suppose l'un de ces cas exceptionnels :** (i) $H(m') = H(m)$, c'est-à-dire une collision ; (ii) une faiblesse ou un défaut d'implémentation du vérificateur ; (iii) un schéma malléable ou une signature transformée que le vérificateur accepte malgré tout. (Et si l'attaquant avait $sk$, signer $H(m')$ serait un usage légitime du secret, non une attaque.)

**Erreurs fréquentes à éviter :** dire que le vérificateur « compare $m'$ à $m$ » (il ne le fait pas, il compare une empreinte recalculée à une relation) ; confondre résistance à la préimage et résistance à la préimage seconde (c'est la seconde qui est invoquée) ; affirmer que tout changement de bit est détecté à coup sûr sans introduire la probabilité $\approx 2^{-n}$ ; oublier le cas de la malléabilité ou de la collision comme source théorique de positif.

### Exercice 2 — Étiquette de protocole

## Rappel de la situation

Le message est la seule chaîne `42`. Il a été signé dans un **atelier A** (contexte : devis, par exemple). Un **protocole B** interprète `42` comme un **montant** et accepte la même signature. On demande :

1. de proposer une étiquette $L$ et la construction $d = H\big(L \,\|\, \mathrm{enc\_len}(m) \,\|\, m\big)$ ;
2. d'expliquer le gain concret ;
3. de dire pourquoi l'encodage avec longueur est indispensable.

---

### 1. Construction proposée

Le chapitre donne le cadre général :

$$
d = H\big(L \,\|\, \mathrm{enc\_len}(m) \,\|\, m\big), \qquad s = Sign_{sk}(d),
$$

où $L$ porte, **de façon non ambiguë**, le nom du protocole, sa version, le rôle du signataire, le destinataire et la finalité.

**Étiquette pour l'atelier A** (exemple conforme au format suggéré par le chapitre) :

$$
L_A = \texttt{atelier-A;v1;role=devis;dest=compta;}
$$

Alors, dans l'atelier A, la signature portée est

$$
s = Sign_{sk}\big(H(L_A \,\|\, \mathrm{enc\_len}(\texttt{42}) \,\|\, \texttt{42})\big).
$$

**Étiquette pour le protocole B** (montant) :

$$
L_B = \texttt{protocole-B;v1;role=montant;dest=paiement;}
$$

Le vérificateur de B recalculerait

$$
d_B = H\big(L_B \,\|\, \mathrm{enc\_len}(\texttt{42}) \,\|\, \texttt{42}\big)
$$

testerait $R(pk, d_B, s)$, et…

---

### 2. Gain concret : la séparation de domaine

Comme $L_A \neq L_B$ et que $H$ est une fonction de hachage cryptographique (résistance à la préimage seconde),

$$
H\big(L_A \,\|\, \mathrm{enc\_len}(m) \,\|\, m\big) \neq H\big(L_B \,\|\, \mathrm{enc\_len}(m) \,\|\, m\big)
$$

avec une probabilité **négligeable** (de l'ordre de $2^{-n}$ pour un hachage de $n$ bits). La signature $s$, produite sur le digest de $L_A$, **ne vérifie pas** dans le protocole B : $V_{pk}^{(B)}(m, s)$ rend « refuser ».

**Gain concret :** une même clé, un même message `42` et un même schéma de signature ne produisent plus un objet **réutilisable hors contexte**. La signature est liée non plus seulement au message, mais au **triplet (contexte, message, clé)**. Le protocole B ne peut plus rejouer le devis A comme s'il s'agissait d'un montant autorisé. C'est exactement ce que le chapitre appelle **séparation de domaine** ou **liaison de contexte**, et la règle retenue est : *le contexte ne se devine pas, il se signe*.

Le gain est d'autant plus net que le message ici est **extrêmement court et ambigu** : `42` est un nombre qui peut tout signifier (montant, numéro de séquence, vote, référence). Sans étiquette, le contexte est entièrement laissé à l'interprétation du vérificateur — précisément ce que le chapitre refuse.

---

### 3. Pourquoi $\mathrm{enc\_len}(m)$ est indispensable

La concaténation $L \,\|\, m$ **n'est pas injective** sans marque de longueur. Exemple du chapitre, adapté ici avec $L$ et $m$ :

$$
(L, m) = (\texttt{ab}, \texttt{c}) \quad \text{et} \quad (L', m') = (\texttt{a}, \texttt{bc})
$$

donnent tous deux la même chaîne concaténée $\texttt{abc}$, donc le **même digest** :

$$
H(\texttt{ab} \,\|\, \texttt{c}) = H(\texttt{a} \,\|\, \texttt{bc}) = H(\texttt{abc}).
$$

On obtient alors une **collision sémantique** : deux paires de paires d'entrées différentes produisent le même $d$, donc la même signature acceptable pour les deux interprétations. L'étiquette $L$ perd son efficacité : un adversaire pourrait présenter une frontière $L/m$ déplacée pour faire passer un message sous une étiquette qu'il n'a pas signée (tant que l'égalité de concaténation tient).

En encodant la longueur de façon non ambiguë, par exemple $\mathrm{enc\_len}(m) = $ séquence d'octets fixe ou variable mais **décodable sans ambiguïté** représentant $|m|$, la reconstruction de $(L, m)$ à partir de $L \,\|\, \mathrm{enc\_len}(m) \,\|\, m$ est **unique** : on lit $L$ jusqu'au marqueur prévu, on lit $|m|$, on lit exactement $|m|$ octets, le reste (le cas échéant) suit selon le format. Deux paires différentes donnent alors nécessairement deux chaînes encodées différentes, donc deux digests différents (à collision de hachage près).

C'est le **même réflexe** que le chapitre 12 appliquait au sel et aux fonctions de dérivation : *séparer les usages avant de mélanger les bits* — ici, séparer les champs avant de concaténer.

---

### Réponse finale (en clair)

**Étiquette proposée :** $L_A = \texttt{atelier-A;v1;role=devis;dest=compta;}$(et $L_B = \texttt{protocole-B;v1;role=montant;dest=paiement;}$ pour B), avec

$$
d = H\big(L \,\|\, \mathrm{enc\_len}(m) \,\|\, m\big), \qquad s = Sign_{sk}(d).
$$

**Gain :** $H(L_A \,\|\, \dots) \neq H(L_B \,\|\, \dots)$ avec probabilité négligeable ; la signature produite pour l'atelier A **ne vérifie pas** dans le protocole B. On obtient la séparation de domaine : même clé, même message, même schéma, mais **un objet non réutilisable ailleurs**.

**Indispensabilité de l'encodage avec longueur :** sans $\mathrm{enc\_len}(m)$, les paires $(\texttt{ab}, \texttt{c})$ et $(\texttt{a}, \texttt{bc})$ produisent la même concaténation $\texttt{abc}$, donc le même digest et la même signature valable pour deux interprétations différentes — une collision sémantique qui vide l'étiquette de son sens. Avec la longueur encodée sans ambiguïté, la décomposition $(L, m)$ est unique et chaque paire d'entrées correspond à une chaîne (donc un digest) distincte.

**Erreurs fréquentes à éviter :** oublier un des composants du chapitre (nom, version, rôle, destinataire, finalité) dans $L$ ; écrire une étiquette qui dépend de données non signées ou modifiables après coup ; confondre l'encodage de longueur avec un simple $\|$ supplémentaire ; croire que le contexte lié protège contre la répétition du même message dans **le même** protocole (le rejeu demande un nonce / numéro de séquence / date — cf. exercice sur le rejeu du chapitre) ; penser que l'étiquette remplace la forme canonique des octets signés.

### Exercice 3 — Phrase prudente

## Objectif de l'exercice

Rédiger, en **une ou deux phrases**, une mention pour un rapport technique qui :

- **décrive la valeur** d'une signature (ce que le calcul établit réellement) ;
- **ne formule aucune promesse juridique** (pas de « valeur légale », de « preuve devant un tribunal », etc.) ;
- **ne garantisse pas l'identité** du détenteur ni la véracité du contenu.

Il s'agit d'un exercice de **rédaction** : on attend un exemple de réponse modèle, puis les critères d'une bonne réponse. Aucun élément de fait n'est à mesurer ou inventer.

---

### Ce que la mention doit refléter (reprise du chapitre)

D'après le chapitre, un verdict positif $V_{pk}(m, s) =$ « accepter » signifie, au plus :

> *sous les hypothèses du schéma, la clé dont la partie publique est $pk$ a été exercée sur une entrée dont l'empreinte est $H(m)$*.

Et la signature **ne garantit pas**, notamment : que le message est vrai ; que telle personne physique a agi librement ; que $pk$ appartient bien à qui le dit (cela relève de la chaîne de confiance, chapitre 19) ; que la clé n'a jamais été volée ou contrainte ; que le contenu était confidentiel ; qu'un même message n'a été signé qu'une fois. Le chapitre privilégie les expressions **valeur probante** et **imputabilité technique**, et parle d'un **faisceau** d'éléments (certificats, horodatage, révocation, procédures de garde, etc.) plutôt que de la valeur $s$ isolée.

---

### Exemple de réponse modèle

> « Sous réserve de l'authenticité de la clé publique, de l'absence de compromission du secret à la date de l'acte et de la robustesse des algorithmes utilisés, la signature constitue un élément technique permettant d'attribuer ces octets à la clé concernée. Elle ne démontre pas, à elle seule, l'identité juridique ou la volonté de son détenteur, ni la valeur du contenu signé. »

**Pourquoi ce modèle convient :**

- la première phrase pose les **conditions** (authenticité de $pk$, garde du secret, solidité des algorithmes) qui sont exactement les hypothèses du chapitre, puis qualifie la signature d'**élément technique** — pas de vérité ni de jugement ;
- elle dit ce que le calcul établit : une attribution **des octets à une clé**, pas à une personne ;
- la seconde phrase **délimite explicitement** la portée : ni identité juridique, ni volonté, ni vérité du contenu — les trois fossés du chapitre (identité, contrôle, interprétation) sont en filigrane ;
- aucun terme de promesse : pas de « garantit », « prouve définitivement », « valeur légale », « irréfutable », « engage juridiquement ».

---

### Critères d'une bonne réponse

1. **Conditions/hypothèses présentes** : la mention doit subordonner la valeur de la signature à au moins deux des trois hypothèses (authenticité de la clé, non-compromission du secret, robustesse des algorithmes), conformément au triangle des garanties.
2. **Objet exact de l'attribution** : on attribue **des octets / une empreinte à une clé**, jamais une action à une **personne physique** ni une intention à un humain.
3. **Absence de promesse juridique** : pas de mention de force probante devant un tribunal, de conformité légale, de valeur équivalente à une signature manuscrite, etc. Le chapitre refuse explicitement toute formulation qui ressemble à une promesse juridique.
4. **Absence de garantie d'identité** : pas de « prouve qui a signé » ; le rattachement $pk \leftrightarrow$ personne relève de l'infrastructure de confiance (chapitre 19), pas de l'équation.
5. **Absence de garantie sur le contenu** : pas de « certifie l'exactitude / la véracité du document » ; la signature porte sur des octets, pas sur la vérité.
6. **Ton modeste et technique** : la phrase dit ce que le calcul établit et où s'arrête sa portée ; elle peut évoquer un **faisceau** de preuves plutôt que la valeur $s$ isolée.
7. **Longueur respectée** : une à deux phrases, utilisables telles quelles dans un rapport.
8. **Cohérence avec les notations du chapitre** : si des symboles apparaissent, ils sont ceux du chapitre ($pk$, $sk$, $H(m)$, $s$, $V_{pk}(m, s)$), et les termes employés (valeur probante, imputabilité technique) restent cohérents avec la position défendue.

**Erreurs fréquentes à éviter :** écrire « la signature **prouve** que M. X a signé » (identité non établie par le seul $pk$) ; écrire « garantit l'intégrité et l'authenticité du document » sans hypothèses ; inclure « valeur légale », « opposable à un tiers », « preuve irréfutable » (promesse juridique) ; oublier de mentionner que la signature ne dit rien sur la véracité du contenu ; rédiger un paragraphe au lieu de deux phrases.

## Chapitre 22 — Protocoles en plusieurs phases : états, transcriptions, attaques

### Exercice 1 — Quatre phases et états attendus

## Corrigé — Exercice 1

### Rappel du cadre

On reprend la découpe nominales du chapitre, avec les notations : état local $\sigma_i$, drapeau à trois valeurs `en attente` / `accepté` / `rejeté`, transition $\sigma_i^{t+1} = F_i(\sigma_i^t, m_t)$, décision $d_i = D_i(\sigma_i^n, T)$. Une phase est « une promesse tenue, pas un chronomètre » : elle se termine par une **condition de sortie**, pas par l'envoi d'un message.

### Tableau des quatre phases

| Phase | Condition d'entrée | Message nominal | État de A à la sortie | État de B à la sortie |
|---|---|---|---|---|
| 1. Annonce | A veut ouvrir le registre avec B | $m_1 = (\text{« ouverture »}, A, B, r_A, \text{capacités})$ | $\sigma_A$ : drapeau `en attente`, phase = 1, nonce $r_A$ conservé (secret), $sid$ encore inconnu. A attend une réponse liée à $r_A$. | B n'a pas encore d'état lié à cette tentative : soit il est encore hors session, soit il initialisait déjà une session vers A (cas traité à l'exercice de confusion de rôles). |
| 2. Accord | B reçoit $m_1$ et accepte les capacités | $m_2 = (r_B, \text{choix}, sid, tag_B)$ avec $sid = H(r_A \parallel r_B \parallel A \parallel B)$ | Reçu $m_2$ : A vérifie la fraîcheur de $r_A$ dans le contexte, calcule le même $sid$, note la phase = 2. Drapeau toujours `en attente` — A **n'accepte pas encore**, il lui manque les preuves. | $\sigma_B$ : phase = 2, $sid$ mémorisé, drapeau `en attente`. B attend les preuves de A ($m_3$). |
| 3. Preuves | A vérifie $m_2$ ; B vérifie $m_3$ | $m_3 = (tag_A)$, éventuellement $m_4 = (tag'_B)$, chacun calculé sur $ctx \parallel \text{« nom du message } \parallel m_i$ | Après vérification de $tag_A$ envoyé et de $tag'_B$ reçu : A est en phase 3, drapeau `en attente`, il connaît $sid$, les algorithmes, et attend $m_5$. | Après vérification de $m_3$ (et envoi éventuel de $m_4$) : B est passé à « accepté en attente de confirmation ». Drapeau **toujours** `en attente` : B n'est pas encore `accepté`. |
| 4. Confirmation | Les preuves sont valides des deux côtés | $m_5 = (ack, H(T_{\le 4}))$ avec $ack = MAC_{K_{final}}(ctx \parallel H(T_{\le 4}) \parallel \text{« accord »})$ | A reçoit $m_5$, vérifie $ack$ et la cohérence de $H(T_{\le 4})$ : **A passe `en attente` → `accepté`**. A dérive la clé et efface le matériel éphémère. | **B passe `en attente` → `accepté`** au moment où il émet $m_5$ (après avoir vérifié les preuves) et efface son matériel éphémère. B partage alors le même $sid$ et la même clé que A. |

### À quel instant chaque participant passe à `accepté`

- **A** passe à `accepté` à la **réception de l'accusé** $m_5 = (ack, H(T_{\le 4}))$ : c'est le seul moment où A dispose d'une preuve que B a la même archive $T$ et le même contexte. Avant cela, A reste `en attente`, même si $tag_A$ et $tag'_B$ sont valides.
- **B** passe à `accepté` lorsqu'il **émet** cet accusé, c'est-à-dire après avoir vérifié les preuves de A, calculé $ack$ sur $H(T_{\le 4})$, et effacé son matériel éphémère. B ne peut pas accepter avant, car il n'a pas encore la confirmation que A partage $T$.

C'est exactement l'indication de l'énoncé : la transition n'a pas lieu au même message chez les deux. A accepte à la réception de $m_5$ ; B accepte à l'émission de $m_5$. La phase 4 existe précisément pour rendre visible cet écart d'un instant d'état, sans qu'aucun message soit invalide.

### Ce que les deux partagent alors

- le même $sid = H(r_A \parallel r_B \parallel A \parallel B)$ ;
- la même clé dérivée $k$ (P4 : $Acc_A(A,B,sid,k)$ et $Acc_B(B,A,sid,k')$ impliquent $k = k'$) ;
- la même empreinte $H(T_{\le 4})$ ;
- le drapeau `accepté`, qui ne revient jamais à `en attente` (invariant de l'état).

### Erreurs fréquentes

1. **Faire accepter A dès $tag'_B$ reçu** : on saute la confirmation, A et B divergent (erreur n° 6 du chapitre). Si $m_5$ est perdu, A reste `en attente` alors que B croit la session ouverte — ou inversement.
2. **Faire passer les deux drapeaux au même message** : c'est confondre une phase avec un coup d'horloge ; une phase est une transition d'état, pas un compteur de messages.
3. **Oublier d'effacer le matériel éphémère après dérivation** : la session reste rétroactivement compromise (erreur n° 9).
4. **Rester dans la phase 2 alors que $m_3$ arrive** : le message ne peut pas être lié à l'état ; il faut soit l'accepter dans la phase 3, soit le rejeter explicitement.

### Exercice 2 — Réflexion et étiquette

## Corrigé — Exercice 2

### 1. Pourquoi A accepte à tort le message réfléchi

**Énoncé de l'attaque.**

$$A \rightarrow B : (r_A,\; MAC_K(r_A))$$

$$M \rightarrow A : (r_A,\; MAC_K(r_A)) \quad \text{« prétendument de B »}$$

**Vérification faite par A (version naïve).** A reçoit $(r_A, MAC_K(r_A))$, calcule $MAC_K(r_A)$ avec la clé $K$ partagée avec B, compare à la valeur reçue : **elles sont identiques**, car l'adversaire n'a rien modifié — ce sont exactement les octets que A vient d'émettre. A conclut donc : « B détient $K$ et a répondu à mon nonce $r_A$ ».

**Pourquoi c'est une erreur.** Le code $MAC_K(r_A)$ est **valide** au sens cryptographique : il n'est pas falsifiable sans $K$, et l'adversaire ne l'a pas touché. Mais il est **mal adressé** :

1. Il ne porte aucune **direction** : rien ne distingue « A a prouvé qu'il connaît $K$ » de « B a répondu ».
2. Il ne porte aucune **identité** : ni $A$, ni $B$, ni le rôle.
3. Il ne porte aucun **$sid$** ni aucune **phase** : le code n'est lié à aucune session.
4. $MAC$ est **symétrique** : la même clé $K$ sert dans les deux sens, donc le même calcul produit le même code. A vient de prouver qu'il connaît $K$ — c'est un tautologie, il le savait déjà.

A s'est donc authentifié auprès de lui-même. Le message est authentique ; son **attachement** est faux (cf. section « Interception et assemblage »). C'est l'erreur n° 3 du chapitre : *authentifier un nonce nu*.

Formellement, A a accepté sur la seule base
$$MAC_K(r_A) \stackrel{?}{=} MAC_K(r_A),$$
ce qui est vrai pour tout expéditeur (ou pour l'adversaire rejouant) qui possède $K$ — et même pour l'auto-réflexion, puisque $K$ est connu de A.

### 2. Réécriture avec étiquette de direction, d'identités et de $sid$

On suit la recette du chapitre : toute valeur authentifiée est calculée sur le **contexte**, jamais sur le seul contenu apparent.

**Contexte de session :**

$$ctx = (A, B, sid, \text{rôle}, \text{phase}, \text{algorithmes}, H(T_{<i})),$$

avec, par exemple,

$$sid = H(r_A \parallel r_B \parallel A \parallel B).$$

**Défi de A vers B** (phase correspondante, direction explicite) :

$$tag_A = MAC_K(\text{« A→B »} \parallel A \parallel B \parallel sid \parallel r_A \parallel \text{« défi »}).$$

**Réponse attendue de B vers A :**

$$tag_B = MAC_K(\text{« B→A »} \parallel B \parallel A \parallel sid \parallel r_A \parallel \text{« réponse »}).$$

On peut encore séparer les clés par phase, comme au chapitre :

$$K_i = Dérive(K, ctx \parallel \text{« phase »} \parallel i),$$
mais l'étiquette de direction suffit déjà à bloquer la réflexion pure.

### 3. Pourquoi le message réfléchi est rejeté

L'adversaire renvoie **exactement** le paquet $(r_A, tag_A)$, c'est-à-dire :

$$(r_A,\; MAC_K(\text{« A→B »} \parallel A \parallel B \parallel sid \parallel r_A \parallel \text{« défi »})).$$

À la réception, A calcule la valeur **attendue** :

$$tag_{attendu} = MAC_K(\text{« B→A »} \parallel B \parallel A \parallel sid \parallel r_A \parallel \text{« réponse »}).$$

Comparaison :

- champ direction : reçu `« A→B »` ≠ attendu `« B→A »` ;
- champ identités : reçu $(A, B)$ dans l'ordre de A → B ≠ attendu $(B, A)$ ;
- champ nature : reçu `« défi »` ≠ attendu `« réponse »`.

Comme $MAC$ est une fonction, deux entrées différentes donnent, avec grande probabilité cryptographique, deux codes différents. Donc

$$tag_A \neq tag_{attendu},$$

et **A rejette avant même d'examiner la valeur de $r_A$**. Le rejet précède toute vérification de fraîcheur : c'est la direction, pas le nonce, qui a fait tomber le message. Même si l'adversaire tentait de reconstruire un code portant `« B→A »`, il faudrait $K$, que l'adversaire ne possède pas (hypothèse du modèle : le MAC est infalsifiable sans clé).

**Cas limite.** Si l'adversaire altérait une seule étiquette sans $K$, le MAC ne correspondrait plus : rejet également. Si A omettait $sid$ mais gardait l'étiquette, la réflexion resterait bloquée, mais l'assemblage entre sessions deviendrait possible : d'où l'importance de couvrir $sid$ et $H(T_{<i})$ en plus de la direction.

**Avec des signatures.** Un document signé portant seulement $r_A$ est « un reçu sans date ni nom » : même défaut, même remède (signer le contexte complet).

### 4. Erreurs fréquentes

1. **Ne changer que la clé** : le chapitre insiste — le remède n'est pas de changer de clé, mais de changer d'étiquette. Deux clés distinctes par direction fonctionneraient aussi, mais l'étiquette est plus explicite et couvre les identités et $sid$.
2. **Écrire « expéditeur = B » dans le message sans le couvrir par le MAC** : étiquette non vérifiée = hypothèse déguisée en preuve.
3. **Oublier $sid$** : la réflexion est bloquée, mais l'interception-assemblage entre deux sessions reste ouverte (voir l'exercice 3).
4. **Vérifier l'étiquette seulement à l'envoi** : c'est A qui doit vérifier `« B→A »` à la **réception** du message censé venir de B.

### Exercice 3 — Trois propriétés vérifiables d'une transcription

## Corrigé — Exercice 3

### Méthode

Une propriété est **vérifiable** si et seulement si on peut :

1. l'écrire comme une **implication** impliquant un événement observable $Acc_i$ ;
2. préciser le **modèle** (participants honnêtes, adversaire réseau, primitives infalsifiables) ;
3. décrire un **contre-exemple** que l'adversaire essaierait activement de construire.

Si l'on ne peut pas décrire la tentative de violation, l'énoncé n'est pas encore une propriété (indication de l'exercice). On en retient trois, tirées de P1, P2 et P3.

---

### Propriété 1 — Correspondance (P1)

**Énoncé.**

$$Acc_A(A, B, sid, k, 4) \Rightarrow \text{B a exécuté les phases 1 à 3 pour le même } sid \text{ avec A, et a émis une confirmation couverte par } ctx.$$

En d'autres termes : A ne peut pas accepter une session que B n'a pas réellement vécue.

**Événement observable.** $Acc_A(A, B, sid, k, 4)$ : A a posé sa décision d'acceptation avec le pair $B$, la session $sid$, la clé $k$, à la phase 4. On peut aussi regarder côté B l'émission de $m_5 = (ack, H(T_{\le 4}))$ avec $ack = MAC_{K_{final}}(ctx \parallel H(T_{\le 4}) \parallel \text{« accord »})$.

**Hypothèses sur l'adversaire.** Contrôle du réseau (lecture, retard, suppression, duplication, relais, fabrication), connaît le protocole, peut rejouer et fabriquer ; ne casse pas les primitives : le MAC est infalsifiable sans clé, $H$ est résistant aux collisions, les nonces sont tirés au hasard, les clés longues restent intactes. A et B sont honnêtes et suivent la spécification.

**Contre-exemple tenté par l'adversaire.** Faire accepter A **sans** que B ait couru les phases 1 à 3 pour ce $sid$ : par exemple, l'adversaire fabrique un $m_2$ plausible, renvoie un $ack$ contrefait, ou assemble des messages d'une autre session pour simuler la confirmation de B. Il cherche une exécution où $Acc_A(A, B, sid, k, 4)$ est vrai alors que B n'a jamais atteint la phase 3 avec ce même $sid$.

**Pourquoi la tentative échoue.** L'acceptation de A exige la vérification de
$$ack = MAC_{K_{final}}(ctx \parallel H(T_{\le 4}) \parallel \text{« accord »}),$$
avec $ctx = (A, B, sid, \text{rôle}, \text{phase}, \text{algorithmes}, H(T_{<i}))$. Sans $K_{final}$ (dérivée de la clé de session, elle-même liée aux deux nonces et aux deux identités), l'adversaire ne peut pas produire un $ack$ valide sur le $ctx$ courant de A. Toute confirmation forgée ou transplante échoue à la comparaison des MAC.

---

### Propriété 2 — Fraîcheur (P2)

**Énoncé.**

$$Acc_A(\ldots, r_A, \ldots) \Rightarrow r_A \text{ a été généré par A pendant cette exécution et n'apparaît dans aucune transcription acceptée antérieurement}.$$

Cette propriété tue les rejeux, y compris les rejeux différés.

**Événement observable.** Acceptation de A sur la base du nonce $r_A$ (par exemple lors de la vérification de $m_2$ ou dans l'événement $Acc_A$ contenant $r_A$).

**Hypothèses sur l'adversaire.** Même modèle que ci-dessus : il peut intercepter une ancienne transcription $T'$ où $r_A$ apparaît, la conserver indéfiniment, puis la rejouer ou n'en rejouer qu'une partie. Les nonces sont vraiment aléatoires : l'adversaire ne peut pas en deviner un nouveau à l'avance.

**Contre-exemple tenté par l'adversaire.** Rejouer une **transcription ancienne** contenant un $r_A$ déjà utilisé (rejeu pur ou différé), ou présenter un ancien $m_2$ pour faire croire à A qu'il s'agit d'une réponse fraîche à sa demande courante. Il cherche une exécution où A accepte alors que $r_A$ provient d'une tentative antérieure.

**Pourquoi la tentative échoue.** Chaque $r_A$ est généré aléatoirement par A pour **cette** exécution, et A conserve en mémoire le nonce attendu (état local $\sigma_A$) jusqu'à vérification. Un $r_A$ antérieur ne correspond plus au nonce que A attend ; de plus, l'état local se souvient des contextes morts : un rejet invalide le $sid$ et journalise l'abandon, donc un message de la tentative avortée ne peut pas être réintroduit comme s'il était frais (« en sécurité, le silence n'efface pas ce qui a été dit »). Le nonce est vérifié **après** l'étiquette et le contexte, jamais en seul.

**Cas limite.** Si A effaçait trop tôt le nonce déjà vérifié sans invalider le $sid$, le rejeu deviendrait possible : d'où la discipline mémoire du chapitre (garder $sid$, rôle, nonce attendu, phase, empreinte du transcript ; effacer seulement le secret éphémère après dérivation).

---

### Propriété 3 — Séparation des sessions (P3)

**Énoncé.**

$$\forall\, sid \neq sid', \quad \text{aucun message produit sous } ctx' \text{ ne peut être validé sous } ctx.$$

C'est la propriété qui interdit l'assemblage entre deux exécutions.

**Événement observable.** La validation (ou le rejet) d'un message $m_i$ reçu par un honnête, en fonction du $ctx$ courant : plus précisément, l'acceptation d'un tag
$$tag_i = MAC_{K_i}(ctx \parallel \text{« nom du message »} \parallel m_i)$$
alors que le message avait été calculé pour un autre $ctx'$.

**Hypothèses sur l'adversaire.** Il dispose de deux sessions distinctes $sid$ et $sid'$ (avec deux paires de nonces, éventuellement avec le même pair ou des pairs différents), peut prélever n'importe quel message de l'une et le présenter dans l'autre, dupliquer, relayer. Il ne casse pas le MAC ni $H$.

**Contre-exemple tenté par l'adversaire.** Prélever un message (par exemple $m_2$ ou un $tag$ de phase 3) de la session $sid$, et le présenter dans la session $sid'$, en espérant que le code soit accepté parce qu'il est « authentique » (produit avec la bonne clé). C'est exactement l'attaque d'**interception et assemblage** : le code est valide, le nonce est plausible, mais la réponse ne correspond pas à l'état de la victime.

**Pourquoi la tentative échoue.** Trois coutures, indépendantes mais complémentaires :

1. **Le $sid$** est dérivé des deux contributions : $sid = H(r_A \parallel r_B \parallel A \parallel B)$. Un message prélevé sous $ctx'$ porte un $sid'$ différent de $sid$ ; la comparaison échoue.
2. **La couture de transcription** : à chaque message, $h_{i-1} = H(m_1 \parallel \cdots \parallel m_{i-1})$ entre dans le contexte ou dans l'entrée du MAC. La chaîne n'est pas un secret, c'est une couture : si l'adversaire prélève un message d'une autre exécution, « la couture ne tombe pas juste », et le message est rejeté **avant même** qu'on examine son nonce.
3. **Les clés par phase** : $K_i = Dérive(K, ctx \parallel \text{« phase »} \parallel i)$. Un code produit pour la phase 3 d'une session ne peut pas être accepté comme preuve en phase 4 (ni dans une autre session, où $ctx$ diffère).

De plus, la phase est un compteur croissant : A refuse toute phase antérieure à la dernière acceptée, ce qui bloque les tentatives de remonter le temps.

---

### Pourquoi ces trois-là, et comment en écrire d'autres

Ces trois propriétés couvrent les trois grandes familles d'attaque du chapitre : **fabriquer une acceptation sans pair** (correspondance), **rejouer dans le temps** (fraîcheur), **assembler entre exécutions** (séparation). On pourrait de même écrire P4 (accord sur la clé : $k = k'$ et $\neg\mathcal{A}(k)$), P5 (unicité : au plus une acceptation par $(\text{rôle}, sid, \text{pair})$), P6 (terminaison).

**Critères d'une bonne réponse :**

- une implication claire avec $Acc_i$ (ou un événement équivalent) dans la conclusion ou l'hypothèse ;
- un modèle d'adversaire et de primitives explicitement rappelé ;
- une tentative de violation **concrète** (« l'adversaire prend un message de la session 1, le relaie dans la session 2 ») ;
- l'identification précise de l'objet du chapitre qui fait échouer la tentative ($ack$ lié au $ctx$, nonce lié à l'exécution, couture $H(T_{<i})$).

**Erreurs fréquentes :**

1. Énoncer une propriété comme un simple fait (« le protocole est sûr ») sans implication ni événement observable : non réfutable, donc mal écrite.
2. Oublier les hypothèses sur l'adversaire : sans dire qu'il ne casse pas les primitives, la propriété est fausse ou vide.
3. Décrire une tentative qui échoue pour une raison **non liée** à la propriété (par exemple dire que la séparation est garantie parce que l'adversaire ne connaît pas $K$ : ce serait plutôt une propriété de secret, pas de séparation des sessions).
4. Confondre la transcription $T$ (archive) et l'état local $\sigma_i$ (hypothèse locale) : deux participants peuvent voir le même $T$ et avoir des états différents ; les propriétés portent sur les décisions $Acc_i$, dérivées de $\sigma_i$ et de $T$.

## Chapitre 23 — Preuves à divulgation nulle : démontrer sans transmettre

### Exercice 1 — La grotte en trois tours et la fuite d'information

### 1. Déroulement de l'analogie en trois tours

On reprend la scène du chapitre : une grotte en boucle avec une fourche (chemin $B$ à gauche, chemin $C$ à droite) et, au fond, une porte qui ne s'ouvre qu'en prononçant un mot que le prouveur connaît. Le vérificateur, resté à l'entrée, ne voit que la fourche et la sortie.

**Protocole d'un tour.** Le prouveur s'engage dans $B$ ou $C$ sans que le vérificateur le voie. Le vérificateur crie ensuite une demande $d \in \{B,C\}$ tirée au hasard. Le prouveur doit ressortir par le chemin demandé : s'il s'est engagé du bon côté, il ressort directement ; sinon, il traverse la porte grâce au mot et ressort par l'autre côté.

### 2. Trois transcripts obtenus avec un prouveur honnête

Par exemple (les demandes sont tirées au hasard par le vérificateur) :

| Tour | Engagement (caché) | Demande du vérificateur $d$ | Sortie observée |
|------|--------------------|-----------------------------|------------------|
| 1    | $B$                | $B$                         | $B$              |
| 2    | $C$                | $B$                         | $B$ (traverse la porte) |
| 3    | $C$                | $C$                         | $C$              |

Ce qui est visible pour le vérificateur, c'est uniquement la suite des demandes et des sorties conformes : $(B\to B,\; B\to B,\; C\to C)$. Le mot n'apparaît jamais.

### 3. Fabrication de trois transcripts sans connaître le mot

Le simulateur procède à l'envers : il tire d'abord trois demandes au hasard, puis écrit derrière chaque demande « le prouveur est sorti par le chemin demandé ». Exemple :

| Tour | Demande simulée | Sortie simulée |
|------|-----------------|----------------|
| 1    | $C$             | $C$            |
| 2    | $B$             | $B$            |
| 3    | $C$             | $C$            |

Transcription obtenue : $(C\to C,\; B\to B,\; C\to C)$. Elle est structurellement identique à la précédente : une suite de paires (demande, sortie conforme), où chaque sortie est égale à la demande.

### 4. Comparaison des deux distributions

Dans les deux cas, la distribution observée est la même : une suite de $n$ paires $(d_i, d_i)$ où chaque $d_i$ est tiré uniformément dans $\{B,C\}$. Aucune propriété statistique de la transcription ne permet de distinguer la vraie exécution de la simulation. C'est exactement la propriété de **divulgation nulle** énoncée au chapitre : « tout ce que le vérificateur voit, il aurait pu le fabriquer lui-même, sans le témoin, avec un peu de hasard ».

### 5. Probabilité qu'un menteur réussisse trois tours

Un menteur qui ne connaît pas le mot choisit un engagement au hasard à chaque tour. Il réussit un tour si et seulement si la demande du vérificateur coïncide avec son engagement, ce qui arrive avec probabilité $1/2$. Les tours sont indépendants, donc la probabilité de réussir les trois tours est :

$$P_{\text{menteur}}(3) = \left(\frac{1}{2}\right)^3 = 2^{-3} = \frac{1}{8}.$$

Soit environ $12{,}5\,\%$. Ce n'est pas négligeable : un menteur a une chance sur huit de passer, ce qui est insuffisant pour asseoir une conviction.

### 6. Ce que le vérificateur apprend au-delà de la conformité

Outre la conformité des sorties, le vérificateur apprend plusieurs informations **hors modèle** :

- **L'existence du prouveur** : quelqu'un est présent et accepte de jouer.
- **Le délai de réponse** : un prouveur qui traverse la porte peut mettre un temps légèrement différent d'un prouveur qui ressort directement. Une mesure fine du temps pourrait trahir l'usage du mot.
- **L'heure de l'exécution**, la langue du cri, l'essoufflement, etc.
- **La volonté de jouer** et, le cas échéant, l'identité (voix, silhouette).

Ces informations ne font **pas** partie de la « divulgation nulle » au sens formel. Le chapitre le rappelle explicitement : « la définition du simulateur porte sur la transcription du protocole, pas sur votre ordinateur. Elle ne modélise ni l'heure à laquelle vous prouvez, ni votre adresse, ni la durée de la réponse, ni la consommation énergétique ». La divulgation nulle garantit que la *transcription formelle* (demandes + sorties) ne fuit pas le témoin ; elle ne garantit pas que les circonstances matérielles de l'exécution soient neutres.

### 7. Passage de trois à trente tours

**Ce qui change :** la probabilité de succès d'un menteur. À $n$ tours, elle vaut $2^{-n}$. Donc :

$$P_{\text{menteur}}(30) = 2^{-30} \approx \frac{1}{1{,}07\times 10^9},$$

soit environ un sur un milliard. La confiance du vérificateur s'accumule : chaque tour ajoute un bit de solidité. C'est la leçon statistique du chapitre : « la confiance s'accumule en petites unités, et chaque unité coûte un tour de plus ».

**Ce qui ne change pas :**

- La **nature** de la divulgation nulle : même à trente tours, un simulateur peut fabriquer une transcription de trente paires $(d_i, d_i)$ sans connaître le mot. La distribution simulée reste identique à la distribution réelle.
- La **nature des fuites hors modèle** : heure, délai, identité, contexte matériel restent visibles, quelle que soit la longueur.
- Le fait que la certitude **n'est jamais absolue** : $2^{-30}$ est très petit, mais ce n'est pas zéro. La solidité est probabiliste, pas catégorique.
- L'indépendance des tours reste une **hypothèse** : si le prouveur réutilise un engagement (par paresse ou par bug), l'extracteur du chapitre redevient une fuite, et le calcul $2^{-n}$ devient une fiction.

**Résultat final.** Trois tours donnent une probabilité de triche de $1/8$, nettement insuffisante ; trente tours la portent à $\approx 10^{-9}$, ce qui est en pratique convaincant. La divulgation nulle, elle, est une propriété structurelle de la forme du protocole : elle ne dépend pas du nombre de tours, et elle ne couvre que la transcription — pas le contexte physique de l'exécution.

### Exercice 2 — Énoncer les trois propriétés pour une connaissance secrète

On considère une fonction de hachage $H$, une empreinte publique $h$ et la relation $R(h,m)=1$ si et seulement si $H(m)=h$. Le prouveur prétend connaître un témoin $m$ tel que $H(m)=h$. On reformule les trois exigences du chapitre pour cette relation.

### (a) Complétude

**Énoncé.** Si le prouveur connaît effectivement un message $m$ tel que $H(m)=h$, et si le prouveur et le vérificateur suivent honnêtement le protocole, alors le vérificateur accepte la preuve avec probabilité $1$ (complétude parfaite) ou, à défaut, avec une probabilité $1-\varepsilon$ où $\varepsilon$ est négligeable (complétude statistique).

**Commentaire.** C'est la propriété la plus intuitive : un prouveur honnête, qui possède vraiment $m$, ne doit pas être rejeté. Le chapitre insiste : « une preuve qui échoue sur un secret pourtant correct n'est pas une preuve prudente, c'est un caprice ». Pour notre relation, cela signifie que le protocole ne doit pas introduire de contrainte (taille de $m$, encodage, domaine) qui ferait qu'un $m$ légitime devienne impossible à prouver.

### (b) Solidité de connaissance (knowledge soundness)

**Énoncé.** Si un prouveur parvient à convaincre le vérificateur avec une probabilité non négligeable, alors il existe un **extracteur** efficace qui, en observant ce prouveur (éventuellement en le relançant et en le rembobinant sur des états antérieurs, avec des défis différents), parvient à **retrouver le témoin $m$** en temps polynomial.

**Ce que l'extracteur doit produire.** L'extracteur doit **produire $m$ lui-même**, et pas seulement affirmer qu'un $m$ existe. Le chapitre le martèle : la connaissance n'est pas un état mental, c'est une procédure d'extraction. Pour notre relation, l'extracteur doit donc exhiber un message $m$ tel que $H(m)=h$. S'il ne trouve qu'une collision $m'\neq m$ avec $H(m')=h$, l'extracteur a tout de même produit un témoin valide pour la relation $R$ ; mais le prouveur initial, lui, prétendait connaître un $m$ précis — la nuance importe si plusieurs préimages sont possibles.

**Pourquoi ce n'est pas la simple solidité.** La solidité stricte se contenterait de garantir qu'on ne peut pas convaincre le vérificateur si aucun $m$ n'existe. Ici, un $m$ peut très bien exister sans que le prouveur le connaisse (par exemple, $h$ a été publié par un tiers). La solidité de connaissance exige davantage : réussir la preuve implique de *détenir* $m$.

### (c) Divulgation nulle (zero-knowledge)

**Énoncé.** Pour toute stratégie de vérificateur, même malveillante, il existe un **simulateur** efficace qui, **sans connaître $m$**, produit des transcriptions de protocole dont la distribution est indiscernable de celle des transcriptions réelles.

**Ce que le simulateur doit savoir.** Le simulateur connaît l'énoncé public : l'empreinte $h$, la fonction $H$, les paramètres du protocole et, le cas échéant, le code du vérificateur. Il sait aussi qu'*un* $m$ existe (sinon l'énoncé serait faux), mais ce n'est pas une information secrète : elle est contenue dans $h$.

**Ce que le simulateur ne doit pas savoir.** Le simulateur ne doit **pas** connaître $m$ lui-même. S'il pouvait produire des transcripts acceptables sans $m$, alors ce qui traverse le canal pendant la vraie preuve ne contient pas, en distribution, plus d'information que ce que le vérificateur aurait pu fabriquer seul. C'est la phrase-clé du chapitre : « tout ce que le vérificateur peut calculer après la preuve, il aurait pu le calculer avant, avec ce qu'il savait déjà ».

**Niveaux d'indiscernabilité.** Selon la force demandée :

- **Parfaite** : les distributions sont identiques.
- **Statistique** : l'écart est négligeable, même pour un observateur à puissance illimitée.
- **Computationnelle** : l'écart est négligeable pour tout observateur efficace (la plus courante, et souvent suffisante).

### (d) Propriété la plus fragile si $H$ perd sa résistance aux collisions

**Réponse : la solidité de connaissance.**

**Justification.** Si $H$ n'est plus résistante aux collisions, on peut trouver efficacement deux messages distincts $m_1\neq m_2$ avec $H(m_1)=H(m_2)$. Conséquences pour chaque propriété :

- **Complétude** : inchangée. Un prouveur qui connaît $m_1$ peut toujours prouver qu'il connaît une préimage de $h=H(m_1)$. Que d'autres préimages existent ne perturbe pas l'exécution honnête.
- **Divulgation nulle** : largement inchangée. Le simulateur ne connaît pas $m$ et n'a pas besoin d'en trouver un ; il simule la forme de la conversation. La faiblesse de $H$ ne lui donne pas de nouvelle fuite à exploiter.
- **Solidité de connaissance** : profondément affectée. La difficulté du problème sous-jacent (trouver une préimage) s'effondre : un prouveur malhonnête peut, à partir de $h$, rechercher *une* préimage (voire une collision) et s'en servir comme témoin. Pire, dans certains protocoles, la capacité à fabriquer des collisions permet de forger des engagements compatibles avec plusieurs défis, ce qui brise l'extraction : l'extracteur ne peut plus distinguer le témoin « honnêtement connu » d'un témoin « forgé à la volée ». Le chapitre l'écrit : « souvent, la propriété de divulgation nulle est informationnelle ou statistique, tandis que la solidité est computationnelle. C'est la solidité qui vieillit le moins bien. »

**Résultat final.** La complétude garantit qu'un honnête prouveur est accepté ; la solidité de connaissance garantit qu'un extracteur peut **retrouver $m$** à partir d'un prouveur qui convainc ; la divulgation nulle garantit qu'un simulateur, **sans $m$**, produit des transcripts indiscernables. Si $H$ perd sa résistance aux collisions, c'est la solidité de connaissance qui cède la première, tandis que complétude et divulgation nulle résistent structurellement.

### Exercice 3 — Preuve de connaissance ou affirmation vérifiée ?

On analyse les quatre situations en précisant à chaque fois : (i) ce qui est révélé, (ii) ce que le vérificateur aurait pu fabriquer seul, (iii) si une propriété d'extraction est présente, et (iv) si l'objet transmis confère à autrui une capacité nouvelle. On s'appuie sur les distinctions du chapitre entre « affirmation vérifiée », « preuve de connaissance » et « preuve à divulgation nulle ».

### (1) Envoi du mot de passe en clair à un serveur

- **Ce qui est révélé.** Le mot de passe lui-même, en intégralité. Le serveur apprend la valeur exacte du secret.
- **Ce que le vérificateur aurait pu fabriquer seul.** Rien d'utile : sans le mot de passe, il ne pouvait pas le deviner (sauf recherche par dictionnaire si le mot est faible). Il ne pouvait en tout cas pas fabriquer *ce* mot de passe spécifique.
- **Propriété d'extraction.** Trivialement oui : le serveur *reçoit* le témoin, donc l'« extraction » est immédiate — c'est même le problème.
- **Capacité nouvelle transmise.** **Oui, et c'est catastrophique.** Le serveur détient désormais le mot de passe. Il peut s'authentifier à la place de l'utilisateur, le réutiliser sur d'autres services (si l'utilisateur réemploie ses mots de passe), le revendre, le conserver. C'est exactement le défaut de la méthode naïve décrit au début du chapitre : « dire le code, c'est le perdre comme secret ».

### (2) Signature d'un message avec la clé privée, signature montrée

- **Ce qui est révélé.** La signature $\sigma$ sur le message $m$, vérifiable avec la clé publique $y$. La signature prouve que le détenteur de $sk$ a signé $m$.
- **Ce que le vérificateur aurait pu fabriquer seul.** Non : sans $sk$, il ne peut pas produire $\sigma$. En revanche, une fois $\sigma$ reçue, il peut *vérifier* lui-même, et même *revérifier* indéfiniment.
- **Propriété d'extraction.** Pas au sens d'une preuve de connaissance : la signature est un objet autonome, pas le résultat d'un protocole interactif avec extracteur. Le vérificateur n'a pas besoin de « rembobiner » le prouveur ; il lui suffit de l'objet.
- **Capacité nouvelle transmise.** **Oui : la signature est transférable.** Le chapitre le souligne : « une signature prouve une origine et reste transférable : je peux vous montrer la signature, puis la montrer à quelqu'un d'autre. » Quiconque reçoit $(m,\sigma,y)$ peut convaincre un tiers que $m$ a été signé par le détenteur de $sk$, sans que le signataire soit impliqué. C'est une capacité, pas seulement une conviction.

### (3) Preuve de connaissance de $w$ tel que $y=g^w$

- **Ce qui est révélé.** Uniquement la conviction que le prouveur connaît $w$. Ni $w$, ni aucune donnée permettant de le retrouver (si le protocole est bien conçu).
- **Ce que le vérificateur aurait pu fabriquer seul.** La transcription entière. Grâce au simulateur du chapitre (choisir $e$ d'abord, tirer $z$ au hasard, poser $a=g^z/y^e$), le vérificateur peut produire des transcripts $(a,e,z)$ de même distribution que les vrais, sans connaître $w$.
- **Propriété d'extraction.** **Oui : solidité de connaissance.** Deux transcripts acceptables partageant le même engagement $a$ mais avec des défis $e\neq e'$ permettent, par soustraction, de retrouver $w=(z-z')/(e-e')$. C'est la « solidité spéciale » des protocoles $\Sigma$ décrite au chapitre.
- **Capacité nouvelle transmise.** **Non, en principe.** Le transcript n'est pas réutilisable : il est lié à une session (défi, contexte). Un tiers qui reçoit la transcription ne peut pas s'en servir pour se faire passer pour le prouveur dans une autre session, parce qu'un nouveau défi imprévisible rendrait le $z$ ancien inutilisable. C'est l'objet même de la preuve à divulgation nulle : transmettre la conviction, pas la capacité.

**Nuance importante.** Si le hasard du prouveur est mauvais (nonce $r$ réutilisé entre deux sessions), l'extracteur devient une fuite réelle, et $w$ peut être retrouvé. Le chapitre le rappelle : « le même mécanisme qui fait la solidité fait le danger. »

### (4) Présentation d'un certificat public signé par une autorité

- **Ce qui est révélé.** Le certificat complet (identité, clé publique, attributs, signature de l'autorité). Tout est public par nature.
- **Ce que le vérificateur aurait pu fabriquer seul.** Pas la signature de l'autorité (il ne détient pas $sk_{\text{CA}}$), mais il aurait pu *demander* le certificat à l'autorité ou le récupérer dans un annuaire, puisque le certificat est destiné à être public.
- **Propriété d'extraction.** Non : le certificat atteste d'un fait (une identité, une clé), pas d'un témoin secret détenu par le présentateur. Il n'y a rien à extraire.
- **Capacité nouvelle transmise.** **Oui, au sens où le certificat est parfaitement recopiable.** Le vérificateur peut le montrer à un tiers, l'archiver, le publier. Mais ce n'est pas une capacité *secrète* qui fuit : c'est un objet public par conception. La présentation répond à la question « est-ce vrai ? » (affirmation vérifiée), pas à la question « le prouveur détient-il un témoin secret ? ».

### Tableau de synthèse

| Situation | Objet transmis | Révèle un témoin ? | Transférable ? | Extraction ? | Type |
|-----------|----------------|--------------------|----------------|--------------|------|
| (1) Mot de passe envoyé | $m$ en clair | Oui, totalement | Oui (capacité pleine) | Triviale | Fuite pure |
| (2) Signature montrée | $(m,\sigma)$ | Non ($sk$ reste caché) | Oui | Non | Affirmation signée transférable |
| (3) Preuve de $y=g^w$ | Transcript $(a,e,z)$ | Non (si protocole correct) | Non (lié à la session) | Oui (solidité spéciale) | Preuve de connaissance à divulgation nulle |
| (4) Certificat public | Certificat signé | Non (tout est public) | Oui (par nature) | Non | Affirmation vérifiée |

### Critères d'une bonne réponse et distinction finale

Une bonne réponse doit, pour chaque cas :

1. **Identifier la nature de l'objet** (secret, signature, transcript, certificat public).
2. **Distinguer conviction et capacité** : le vérificateur sort-il avec seulement une croyance (« c'est vrai », « il sait ») ou avec un objet qui lui donne un nouveau pouvoir (s'authentifier, signer, rejouer) ?
3. **Statuer sur la transférabilité** : l'objet peut-il être montré à un tiers pour le convaincre à son tour, sans que le prouveur soit présent ?
4. **Identifier la présence d'un extracteur** : existe-t-il une procédure qui, à partir d'un prouveur qui convainc, retrouve un témoin ?
5. **Nommer la catégorie** en utilisant les termes du chapitre :
   - **Affirmation vérifiée** : répond à « est-ce vrai ? » — le certificat (4).
   - **Preuve de connaissance** : répond à « le prouveur détient-il un témoin ? » — la signature (2) en est une forme, mais transférable.
   - **Preuve à divulgation nulle** : répond à « le prouveur détient-il un témoin, *et rien d'autre n'a traversé le rideau* ? » — le cas (3).

**Résultat final.** Envoyer un mot de passe (1) transmet la capacité pleine. Montrer une signature (2) transmet une conviction *transférable*. Exécuter une preuve de connaissance de $w$ (3) transmet la conviction *sans* capacité nouvelle, avec solidité de connaissance et simulation — c'est la preuve à divulgation nulle au sens du chapitre. Présenter un certificat (4) est une affirmation vérifiée, parfaitement recopiable, sans secret en jeu. La ligne de partage essentielle est celle du chapitre : « une preuve à divulgation nulle vise plus finement [que la signature] : elle prouve une relation entre une chose publique et une chose secrète, tout en empêchant la transcription de devenir un objet transférable porteur du secret. »

## Chapitre 24 — Post-quantique : standardisé, évalué, spéculatif

### Exercice 1 — Inventaire d'un atelier fictif

Pour dresser un inventaire utile avant une migration cryptographique, il faut analyser chaque élément selon trois critères : la primitive asymétrique actuelle probable, la durée de vie du secret (ou de la signature) face à la menace « récolter maintenant, déchiffrer demain », et la difficulté technique de remplacement.

Voici l'inventaire détaillé de l'atelier « Lampes & Registres » :

**1. Base de données (relevés de consommation, 12 ans)**
- *Primitive probable* : Chiffrement de la base ou de ses sauvegardes via une clé asymétrique (ex. RSA pour envelopper une clé symétrique).
- *Durée de vie* : Longue (12 ans de rétention).
- *Difficulté* : Moyenne (nécessite de déchiffrer et rechiffrer les archives, ou de mettre en place un système de double enveloppage).
- *Priorité* : **Haute**. C'est la cible idéale pour un adversaire qui enregistre les flux aujourd'hui pour les déchiffrer quand une machine quantique sera disponible.

**2. Signature de firmware**
- *Primitive probable* : RSA-2048 ou ECDSA (courbes elliptiques).
- *Durée de vie* : Longue (le firmware doit rester vérifiable tant que l'appareil est en service, souvent plus de 10 ans).
- *Difficulté* : Élevée (nécessite la mise à jour du chargeur de démarrage / *bootloader* sur le terrain).
- *Priorité* : **Haute**. Si la signature est cassée dans 10 ans, un firmware malveillant pourrait être injecté.

**3. Registre d'intégrité des lots**
- *Primitive probable* : Signature numérique (RSA/ECDSA) avec horodatage.
- *Durée de vie* : Longue (traçabilité légale ou technique sur le long terme).
- *Difficulté* : Moyenne à élevée (attention à la chaîne d'horodatage : les jetons d'horodatage eux-mêmes sont signés et devront être migrés).
- *Priorité* : **Haute**.

**4. Serveur TLS public**
- *Primitive probable* : Échange de clés ECDHE, signature RSA ou ECDSA.
- *Durée de vie* : Courte (éphémère, le secret de session meurt à la fin de la connexion).
- *Difficulté* : Faible (mise à jour de la configuration du serveur et des bibliothèques).
- *Priorité* : **Moyenne**. Le risque « récolter maintenant » existe pour le trafic TLS, mais la migration peut se faire par simple mise à jour des profils (ex. hybridation avec ML-KEM).

**5. VPN pour les techniciens**
- *Primitive probable* : IKEv2 avec échange Diffie-Hellman (groupes classiques ou courbes).
- *Durée de vie* : Courte à moyenne (sessions de travail).
- *Difficulté* : Moyenne (mise à jour des passerelles et des clients).
- *Priorité* : **Moyenne**.

**6. API tierce (jeton signé)**
- *Primitive probable* : Signature de jetons JWT (souvent RS256 ou ES256).
- *Durée de vie* : Courte (les jetons expirent en quelques minutes ou heures).
- *Difficulté* : Faible à Moyenne (dépend de l'agilité de l'API et de la négociation des algorithmes).
- *Priorité* : **Basse/Moyenne**.

**7. Cartes à puce (accès au banc d'essai)**
- *Primitive probable* : Cryptographie asymétrique matérielle (RSA/ECC sur puce).
- *Durée de vie* : Moyenne (durée de vie physique de la carte).
- *Difficulté* : **Très élevée** (nécessite le remplacement physique du matériel, mise à jour des HSM et des lecteurs).
- *Priorité* : **Moyenne** (traitée en dernier à cause du coût matériel, sauf si les secrets d'authentification ont une valeur à long terme).

**Éléments laissés en dehors du premier lot (et pourquoi) :**
- *L'API tierce* : on la laisse de côté si l'API impose un algorithme codé en dur (ex. RS256 non négociable) et qu'on dépend du calendrier du tiers.
- *Les cartes à puce* : le remplacement matériel est coûteux et lent ; on les traite après avoir sécurisé les données à longue durée de vie.
- *Le serveur TLS et le VPN* pour leurs aspects purement éphémères, si aucun certificat n'est épinglé (*certificate pinning*) dans les clients.

**Points d'attention supplémentaires (agilité) :**
Un bon inventaire doit traquer les **identifiants d'algorithme codés en dur** dans le code source et les **certificats épinglés** dans les applications mobiles ou les objets connectés, car ils bloqueront toute négociation d'algorithmes post-quantiques (comme ML-KEM ou ML-DSA) lors de la coexistence.

### Exercice 2 — Classer trois techniques

Le chapitre propose de classer les primitives selon trois axes d'indépendance : la **maturité de la norme**, la **maturité de l'implémentation** et la **maturité de la confiance mathématique**. Voici l'analyse demandée, datée de 2026.

**(a) ML-DSA (Module-Lattice-Based Digital Signature Standard)**
- *Classement* : **Établi**.
- *Norme* : Publiée par le NIST (FIPS 204 en 2024).
- *Implémentation* : Multiples bibliothèques open-source et commerciales, vecteurs de test publics, résistance aux canaux auxiliaires bien documentée.
- *Confiance mathématique* : Cryptanalyse publique intense depuis des années, réductions au pire cas (module-LWE/SIS), bien que la structure modulaire ajoute une hypothèse par rapport aux réseaux purs.
- *Conclusion* : C'est le standard actuel pour la signature générale post-quantique.

**(b) HQC (Hamming Quasi-Cyclic)**
- *Classement* : **En évaluation**.
- *Norme* : Sélectionné par le NIST (2025) pour être un mécanisme d'encapsulation complémentaire, mais la normalisation finale et les profils d'usage sont encore en cours de consolidation.
- *Implémentation* : En cours de durcissement (temps constant, gestion des erreurs). Moins d'antécédents de déploiement que les réseaux.
- *Confiance mathématique* : Repose sur le décodage de codes correcteurs quasi-cycliques. L'hypothèse est plus jeune et moins éprouvée que celle de McEliece (codes de Goppa), bien que la famille des codes soit ancienne.
- *Conclusion* : Excellent candidat pour diversifier les hypothèses par rapport aux réseaux, mais nécessite un suivi attentif de la cryptanalyse.

**(c) Schéma d'échange fondé sur les isogénies (inspiré de SIKE)**
- *Classement* : **Spéculatif**.
- *Norme* : Aucune norme de déploiement (SIKE a été retiré de la standardisation).
- *Implémentation* : Très complexe, sensible aux fautes et aux canaux auxiliaires, peu de bibliothèques de production.
- *Confiance mathématique* : L'attaque de Castryck et Decru (2022) a détruit la confiance dans SIKE en montrant que l'élégance et la petitesse des clés ne garantissent pas la solidité. Bien que des variantes (comme CSIDH) soient étudiées, la famille reste dans l'incertitude.
- *Conclusion* : À éviter pour tout système de production exigeant de la pérennité.

**(d) Quatrième entrée : Distribution Quantique de Clés (QKD)**
- *Classement* : **Spéculatif** (en tant que substitut aux protocoles classiques) ou **Hors catégorie** (car ce n'est pas un algorithme).
- *Pourquoi elle ne répond pas à la même question* : Un KEM classique (comme ML-KEM) est un algorithme mathématique qui s'exécute sur du matériel standard et qui fournit à la fois l'échange de secret et l'authentification (via la chaîne de certificats). La QKD repose sur un canal matériel dédié (fibre optique spécifique, émetteurs/récepteurs photoniques) pour générer des bits aléatoires partagés. Surtout, **la QKD ne fournit pas, par elle-même, l'authentification des parties**. Sans mécanisme d'authentification classique (ou post-quantique) pour empêcher une attaque de l'homme du milieu sur le canal classique de réconciliation, la QKD est inutile. Elle ne se substitue donc pas directement à un protocole d'échange de clés authentifié, mais change la nature de l'infrastructure requise.

*Note : Un classement correct n'est pas un verdict définitif : il doit toujours être daté et réévalué face aux nouvelles publications de cryptanalyse.*

### Exercice 3 — Note de clôture

Cet exercice est un exercice ouvert de rédaction. Voici d'abord les critères d'une bonne réponse, suivis d'un exemple de réponse modèle.

### Critères d'une bonne réponse
1. **Respect des contraintes absolues** : Aucune promesse de sécurité infaillible (« quantum-proof »), aucune garantie de résultat, et la mention explicite du caractère informatif et non financier du document.
2. **Pédagogie des trois tiroirs** : Explication claire de la différence entre *établi* (normes publiées, ex. ML-KEM, ML-DSA), *en évaluation* (ex. HQC, profils hybrides) et *spéculatif* (isogénies cassées, solutions propriétaires non publiées).
3. **Plan d'action concret** : Demande d'un inventaire précis et d'une phase d'agilité cryptographique.
4. **Critère de sortie de l'hybridation** : Définition d'une condition vérifiable pour abandonner la double serrure (ex. maturité des normes et stabilité de la cryptanalyse sur $X$ années), plutôt qu'une date arbitraire.
5. **Ton** : Modeste, factuel, orienté gestion des risques et durées de vie.

---

### Exemple de réponse modèle

**Objet :** Cadrage de notre migration cryptographique post-quantique et gestion des risques à long terme

*Avertissement : Ce document est purement informatif et ne constitue ni un conseil personnalisé, ni une recommandation financière, ni une garantie de sécurité absolue. Il propose une méthode de décision fondée sur l'état de l'art à ce jour.*

Mesdames, Messieurs,

L'avènement progressif du calcul quantique à grande échelle modifiera la nature des problèmes mathématiques sur lesquels reposent nos serrures numériques actuelles (RSA, courbes elliptiques). Notre infrastructure doit évoluer. Cependant, cette migration ne consiste pas à remplacer une magie par une autre, mais à appliquer une discipline rigoureuse d'inventaire et de gestion des risques.

Nous classerons nos composants selon trois degrés d'incertitude :
1. **Établi** : Algorithmes standardisés et évalués publiquement (ex. FIPS 203, 204, 205).
2. **En évaluation** : Mécanismes complémentaires en cours de normalisation ou de durcissement.
3. **Spéculatif** : Concepts élégants mais dont les hypothèses n'ont pas survécu à l'épreuve de la cryptanalyse publique.

Notre stratégie ne vise pas une protection absolue, mais la réduction de notre exposition en fonction des durées de vie de nos secrets. Un secret conservé dix ans est vulnérable dès aujourd'hui à la stratégie « récolter maintenant, déchiffrer demain ».

**Actions immédiates demandées :**
- **Inventaire** : Cartographier l'ensemble de nos primitives asymétriques (TLS, VPN, signatures de firmware, bases de données, HSM).
- **Agilité** : Isoler nos appels cryptographiques et supprimer les identifiants d'algorithmes codés en dur pour permettre la coexistence et la négociation des nouveaux profils.

Concernant l'**hybridation** (l'usage simultané d'un algorithme classique et post-quantique), nous la déploierons pour nos données à longue durée de vie. Toutefois, un hybride sans critère de sortie est une dette technique déguisée. Notre critère de sortie sera le suivant : *retour à un mécanisme unique lorsque la cryptanalyse publique du standard post-quantique sera restée stable pendant cinq années consécutives et que la maturité de l'écosystème (outils, HSM) sera complète.*

La confiance n'est pas une promesse, c'est une pratique d'entretien. Je vous remercie de lancer l'inventaire dès la semaine prochaine.

---
*Fin de l'exemple.*

