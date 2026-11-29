# Méthode de travail : usine à livres

Méthode validée avec Oussama Ghorbel le 28 novembre 2026. Toute session qui produit des livres la lit d'abord.

## 1. Rôles

- **Claude orchestre et vérifie.** Il prépare les sujets, lance l'usine, contrôle chaque étape, note chaque livre et publie.
- **Dialagram rédige.** Plans, chapitres, corrections et spécifications de figures passent par Dialagram.
- **Claude comme rédacteur principal : seulement avec l'accord d'Oussama**, demandé avant, pour qu'il révise son quota de tokens.
- Si Dialagram ne répond pas (erreur de paiement, clé absente, panne) : **arrêter et signaler précisément**, sans contourner.

## 2. Modèles par sous-tâche

| Sous-tâche | Modèle actuel | À tester |
|---|---|---|
| Plan du livre | qwen-3.8-max-thinking | Qwen 4 Max Thinking (abonnement mensuel requis) |
| Rédaction des chapitres | qwen-3.8-max-thinking | qwen-3.8-max, Qwen 4 Max |
| Rectification | qwen-3.8-max-thinking | |
| Contrôles rapides, JSON, spécifications de figures | qwen-3.8-max-thinking | deepseek-v4.1-flash |
| Vérification des figures rendues | Claude | qwen-3.5-omni-plus (lit les images) |

- Le choix du meilleur modèle se fait par un test : le même chapitre écrit par plusieurs modèles, chacun noté sur 20 par Claude.
- Liste des modèles : `GET https://dialagram.me/router/v1/models`.
- **Dialagram ne génère plus d'images ni de vidéos** (qwen-image et wan-2.0 arrêtés, sans remplaçant).

## 3. Figures dans les livres

Les livres qui en ont besoin reçoivent des figures : schémas, graphiques, tableaux, patrons, formules.

1. Dialagram écrit une **spécification** de chaque figure dans le chapitre.
2. Un script Python **dessine** la figure (matplotlib ou équivalent). La géométrie est calculée par programme, jamais par le modèle.
3. Claude **vérifie** que la figure correspond au texte.
4. La figure entre dans le chapitre sous la forme `![légende](chemin.png)`. Les formules s'écrivent en LaTeX (`$...$`) et sont rendues par `outils/mathrender.py`.

Illustrations (personas, accessoires, scènes) : **décision du 28 novembre : pas d'illustration pour l'instant.** La description détaillée et le prompt de chaque fiche portent le concept. Une rénovation avec illustrations viendra plus tard, avec un autre modèle (ChatGPT ou Claude), sur décision d'Oussama. Aucun générateur d'images (Magnific ou autre) n'est utilisé d'ici là.

## 4. Production

- **Pilote d'abord.** Une série commence par 1 livre pilote, validé par Oussama avant les lots.
- **Paliers** (totaux par série) : 1, 10, 50, 100. Chaque palier est contrôlé, sauvegardé et validé avant le suivant.
- **Livre maître** : « Le Livre d'or » suivi du nom de l'édition. Il rassemble les meilleurs résultats après test et validation.
- **Note sur 20** : chaque livre est relu et noté par Claude avant d'entrer dans la bibliothèque. Le coût est secondaire.
- Un tirage ou un sujet est d'abord comparé à la bibliothèque, pour éviter les doublons.

## 5. Bibliothèque et éditions

- **Une bibliothèque par édition** (décision du 28 novembre : un artifact contient au plus 256 Mo).
- **Portail des éditions** : https://claude.ai/artifact/FueMjt28gS5n3abhCAwWVd (un lien par édition ; tableau `SERIES` dans la page, à mettre à jour à chaque nouvelle bibliothèque ou nouveau livre).
- Bibliothèques ouvertes : Sésame https://claude.ai/artifact/43BC1doBFzra7VAxZjXYuY · Étincelle https://claude.ai/artifact/D3WUtFuhMFtx42kdrHxKK2 · Anima https://claude.ai/artifact/VdbaomJjCA8KAPAYyywXrB
- Fabrication : `outils/gen_edition.py CLE URL_PORTAIL` à partir de `outils/editions.json` (nom, objectif, livres, url). Gabarit : la page de la bibliothèque historique.
- Bibliothèque historique (pleine, ne plus y ajouter de livres) : https://claude.ai/artifact/QcemggvA5hWLGW8SwJ3yNf
- **Lire sa version actuelle avant de la modifier. Garder tous les livres déjà présents.** Ajouter le PDF et la fiche, avec la note et le nom d'édition.
- Les gros envois se publient en plusieurs fois (64 Mo au plus par envoi).
- Le nom d'édition s'affiche sur la couverture (champ `edition`) à la place de « Bibliothèque O. Ghorbel ».

| Série | Édition |
|---|---|
| 1. Idées d'entreprise en ligne | Sésame |
| 2. Innovation Engine, 100 nouveaux | Innovation Engine · Étincelle |
| 3. Innovation technologique | Prométhée |
| 4. Chansons par public | Chœur |
| 5. Chansons en nouvelle langue | Babel |
| 6. Combinaisons de vêtements | Atelier |
| 7. Scènes et impressions | Horizons |
| 8. Personnages et mouvements | Anima |
| 9. Mouvements de caméra | Travelling |
| 10. Patronage textile et liaisons mobiles | Charnière |
| 11. Personas fantastiques et héros costumés | Panthéon |
| 12. Accessoires de mode pour gadgets | Écrin |
| 13. Mouvements de danse, solo et groupe | Cadence |
| 14. Marketing et astuces | Vitrine |
| 15. Étude technique et commerciale de l'application Lemoon | Lemoon app |
| Dictionnaires | Passerelle (Мост en russe) |
| Théorie du calcul | Rosette |

### Objectif de chaque édition

| Édition | Objectif | Contenu de chaque livre |
|---|---|---|
| Sésame | Donner des idées d'entreprise en ligne prêtes à lancer, et comment en vivre | Une idée par livre : niche, produit, prix, vente, acquisition sans budget, erreurs |
| Innovation Engine · Étincelle | Proposer un angle neuf sur un sujet de vie, fabriqué par le moteur d'idées | Un tirage par livre (thème × principe × image × stratégie) développé en méthode |
| Prométhée | Expliquer une innovation technologique de façon rigoureuse et vérifiable | Une technologie par livre : fonctionnement, état réel, limites, enjeux ; établi et spéculatif séparés |
| Chœur | Offrir des chansons originales adaptées à un public précis | Une catégorie de public par livre : environ 40 chansons (paroles, style, tempo, description pour générateur de musique) |
| Babel | Créer des chansons dans une langue inventée | Règles et lexique de la langue, puis des chansons avec 2 phrases accrocheuses dans cette langue |
| Atelier | Base de tenues réutilisables pour l'IA | Fiches V : pièces, impression, variantes, prompt, prompt négatif |
| Horizons | Base de décors et d'ambiances, réels ou imaginaires, pour l'IA | Fiches S : plans, lumière, météo, éléments animés, impression, prompt |
| Anima | Décrire personnages et mouvements avec précision, un domaine par livre | Fiches P : visage, corps, expressions, mains, jambes, arts martiaux, équations de mouvement |
| Travelling | Apprendre les mouvements de caméra, leur effet et quand les utiliser | Fiches C : mouvement, vitesse, intention, prompt vidéo |
| Charnière | Vêtements et protections qui ne se déchirent pas aux articulations | Patronage, goussets, renforts, rembourrage, calculs et figures exactes ; corps humain et machines |
| Panthéon | Base de personas fantastiques et de héros costumés originaux pour l'IA | 20 fiches H par livre : costume pièce par pièce, attitude, palette, prompt |
| Écrin | Accessoires de mode pour gadgets, à vendre et à mettre en image | Fiche produit (matières, coût, prix, vente) et fiche visuelle E par accessoire |
| Cadence | Décrire des mouvements de danse, en solo et en groupe, pour la vidéo IA | Fiches D : comptes musicaux, axes et niveaux, version de groupe (formation, synchronisation, canon, miroir), prompt |
| Vitrine | Donner des astuces de marketing concrètes, un levier précis par livre | Méthode, scripts et une liste d'astuces classées par objectif ; sans doublon avec Sésame |
| Lemoon app | Étudier techniquement et commercialement l'application Lemoon (vidéos courtes de mode), à partir du document de cadrage | Un cahier d'exécution par livre, qu'un agent IA réalise, dans cet ordre : étude technique et MVP, modules avancés (comparer les méthodes, prototype, banc d'essai, recommandation), étude commerciale en dernier ; décisions humaines signalées |
| Passerelle (Мост) | Apprendre une langue par ses 10 000 mots les plus fréquents | Une page par mot : sens, exemples, tournures, pièges, carte mémoire |
| Rosette | Théorie du calcul : ce qui se conserve quand on traduit un modèle de calcul dans un autre | Un modèle de calcul par tome et ses traductions |

Les éditions Atelier, Horizons, Anima, Travelling, Panthéon et Écrin forment une base pour la vidéo IA : une scène combine un personnage (P ou H), une tenue (V), un accessoire (E), un décor (S) et un mouvement de caméra (C).

- **Dictionnaires, édition gamma** : les PDF gamma vont dans l'artifact de l'édition gamma (https://claude.ai/artifact/KAJ3EQ5qmxUQmw71i3CDRi), **pas** dans la bibliothèque. Leur structure suit ce que l'application gamma attend ; Oussama prépare les changements et donne le signal.

## 6. Contenu

- Ne jamais inventer de références.
- Personnages et designs originaux : pas de nom, logo ou costume d'une œuvre existante, pas de copie de marque.
- Personnages fictifs et adultes. L'impression d'un personnage est un choix créatif.
- Pas de conseil médical, juridique ou financier personnalisé.
- **Suite d'un pilote** (langue inventée, personnages, codes) : le rédacteur ne voit que le plan. Tout ce qu'il doit reprendre passe par une fiche de référence obligatoire (`outils/references/`, champ `reference_fichier` du sujet), injectée dans le brief et dans chaque chapitre. Leçon du 29 novembre : sans elle, un livre Babel a écrit ses accroches en arabe.
- **Fuites de mots chinois** : Qwen glisse des mots chinois dans le français (environ 60 par livre au palier 2). `outils/fuites_cjk.py` les corrige avant le PDF ; la relecture vérifie qu'il n'en reste aucune et corrige à la main les paragraphes refusés.
- **Fiches** : chaque fiche (C, P, V, S, H, E, D) porte un âge adulte, un prompt prêt à copier et un prompt négatif. Sinon, `outils/complete_fiches.py` les ajoute à partir de la seule description de la fiche.

## 7. Outils et dépôt

- Usine : `bibliotheque/outils/usine.sh` (plan, rédaction, rectification, PDF). Sujets : `bibliotheque/outils/sujets.json`.
- Les scripts visent l'ancien chemin `/home/user/AgentsECCtest`. Dans une session cloud, lancer une **copie** des outils avec le chemin corrigé, et créer `/tmp/usine` (verrou du commit).
- Branche : `claude/millionaire-book-500-pages-kb2v7u`. Un commit par livre ou par lot, poussé aussitôt.
- Backlog : https://claude.ai/artifact/FFLgtSb61NEcSjwoLMcXMR · Plan : https://claude.ai/artifact/KR2eacxhAWbyXxHP5CNrGb

## 8. Communication

- Annoncer chaque livre ou tome terminé, avec sa note et le lien. Oussama relaie à la session de son PC.
- Proposer, puis attendre l'accord avant de lancer une nouvelle série, de changer une forme finale ou de dépenser des crédits hors Dialagram.
- Une tâche à la fois, avec une preuve de fin.
