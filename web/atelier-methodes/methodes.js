"use strict";
/* Les méthodes du dépôt, en données. Ajouter une méthode = ajouter un objet à METHODES.
   etape.prompt(v, s) : v = champs remplis, s(cle) = résultat d'une étape précédente ("" s'il manque).
   etape.pieces(s)    : pour une étape répétée (un chapitre à la fois), liste [{cle, nom}]. */
const METHODES = (() => {
  const K = typeof CONTROLES !== "undefined" ? CONTROLES : require("./controles.js");
  const VERITE = "Tu n'as pas accès au web : appuie-toi sur tes connaissances et signale toute incertitude.";
  const lirePlan = s => K.lireJSON(s("plan"));
  const chapitres = p => (p?.parties || []).flatMap(x => x.chapitres || []);
  const piecesLivre = s => {
    const p = lirePlan(s), ch = chapitres(p);
    return ch.length ? [{ cle: "00", nom: "Introduction" }, ...ch.map((x, i) => ({ cle: String(i + 1).padStart(2, "0"), nom: `Chapitre ${i + 1} : ${x.titre}` })), { cle: "99", nom: "Conclusion" }] : [];
  };
  const sommaire = p => (p?.parties || []).map(x => `Partie : ${x.titre}\n${(x.chapitres || []).map(c => `  Chapitre ${c.numero} : ${c.titre}`).join("\n")}`).join("\n");
  const puces = l => (l || []).map(x => `  - ${x}`).join("\n") || "  (aucun)";
  const relecture = points => ({ cle: "relecture", nom: "Relire et noter", type: "relecture", points,
    aide: "La machine vérifie la forme. Cette étape vérifie le fond : lisez le début, le milieu et la fin." });

  const etapePlan = {
    cle: "plan", nom: "Concevoir le plan", format: "json", controle: t => K.plan(t),
    aide: "Le plan commande tout le reste : corrigez-le avant de rédiger.",
    prompt: v => `Tu es l'auteur pour le compte de l'écrivain ${v.auteur}.

Objectif final : un livre complet et original, en français, d'environ ${v.chapitres * v.mots} mots, sur : ${v.sujet}
Lecteur visé : ${v.lecteur}. Reste centré sur ce sujet.

1. Recense au moins 15 livres de référence sur le sujet (auteur, année, idée centrale, ce que notre livre en retiendra). ${VERITE}
2. Conçois le plan détaillé d'un livre ORIGINAL qui synthétise et dépasse ces sources (aucune reproduction de texte protégé, citations très courtes et attribuées seulement ; pas de conseil médical, juridique ou fiscal personnalisé). Titre accrocheur, sous-titre, 4 à 6 parties, ${v.chapitres} chapitres numérotés à la suite. Pour chaque chapitre : titre, objectif, 5 à 7 sections avec titre, exercices pratiques prévus.
3. Chaque chapitre doit viser ${v.mots} mots.

Réponds UNIQUEMENT avec un JSON valide, sans balises Markdown, de la forme :
{"titre":"...","sous_titre":"...","bibliographie":[{"auteur":"...","titre":"...","annee":"...","idee":"...","apport":"..."}],"parties":[{"titre":"...","chapitres":[{"numero":1,"titre":"...","objectif":"...","sections":["...","..."],"exercices":["..."]}]}]}`,
  };
  const etapeRedaction = {
    cle: "chapitre", nom: "Rédiger chapitre par chapitre", pieces: piecesLivre, suite: true, controle: (t, v) => K.chapitre(t, { mots: +v.mots }),
    attente: "Le plan doit d'abord contenir des chapitres.",
    aide: "Si le texte est trop court, utilisez « Continuer » : la suite s'ajoute à la fin.",
    prompt: (v, s, piece) => {
      const p = lirePlan(s), c = chapitres(p)[+piece - 1];
      const tache = piece === "00" ? "Rédige l'introduction complète du livre. Présente le sujet, la démarche, le public visé et annonce le plan."
        : piece === "99" ? "Rédige la conclusion complète du livre. Fais la synthèse des idées forces et propose un plan d'action au lecteur."
        : `Rédige le chapitre ${+piece} : « ${c?.titre} ».\n\nObjectif : ${c?.objectif}\n\nSections à développer :\n${puces(c?.sections)}\n\nExercices à proposer en fin de chapitre :\n${puces(c?.exercices)}`;
      return `Tu es ${v.auteur}, auteur du livre « ${p?.titre} » (sous-titre : ${p?.sous_titre}).

Plan global du livre :
${sommaire(p)}

Règles de rédaction :
- Contenu 100 % original. Aucune reproduction de textes protégés.
- Citations courtes uniquement, toujours attribuées.
- Tu n'inventes jamais de biographie, de client accompagné ni d'anecdote personnelle.
- Aucune promesse irréaliste. Santé, droit, argent : informer, dire les limites, renvoyer vers un professionnel.
- Style clair, pédagogique et engageant, pour ce lecteur : ${v.lecteur}.
- Markdown : ## pour le titre principal, ### pour chaque section.
- Longueur cible : environ ${v.mots} mots.

${tache}

CONSIGNE ABSOLUE : ta réponse contient EXCLUSIVEMENT le texte du livre. Jamais de message au commanditaire, de question ni de proposition de continuer.`;
    },
  };
  const etapeRectif = {
    cle: "rectifie", nom: "Rectifier", pieces: s => piecesLivre(s).filter(p => s("chapitre:" + p.cle)), suite: true,
    controle: (t, v, s, piece) => K.rectification(t, { origine: s("chapitre:" + piece) }),
    attente: "Rédigez au moins un chapitre.",
    aide: "Une seconde passe, avec un rôle d'éditeur, retire ce que l'auteur ne voit pas.",
    prompt: (v, s, piece) => `Tu es un éditeur professionnel. Tu reçois le texte Markdown d'un chapitre de livre. Applique STRICTEMENT les corrections suivantes, sans rien changer d'autre :

1. SUPPRIME toute phrase où l'auteur s'adresse à un commanditaire (propositions de continuer, questions, listes de prochaines étapes) et les passages en double.
2. Si le chapitre commence par un long avertissement financier générique, supprime-le. À la place, insère une mention brève là où le texte parle concrètement d'investissement.
3. CITATIONS : pour toute attribution douteuse, écris « souvent attribuée à X » ou retire l'attribution.
4. EXPÉRIENCES INVÉRIFIABLES : reformule de façon neutre toute expérience personnelle factuelle (clients accompagnés, entreprises dirigées, revenus). Garde la première personne pour les opinions et les conseils.
5. Garde tout le reste MOT POUR MOT (structure, titres, listes).

Rends UNIQUEMENT le chapitre complet corrigé en Markdown, sans commentaire.

CHAPITRE :
${s("chapitre:" + piece)}`,
  };
  const relectureLivre = relecture(["Trois chapitres lus en entier : début, milieu, fin", "Le contenu suit le plan et ne se répète pas d'un chapitre à l'autre",
    "Chiffres, dates et citations vérifiés ou signalés comme incertains", "Aucune promesse de résultat ni conseil personnalisé (santé, droit, argent)", "Le français est naturel et le ton constant"]);
  const champsLivre = [
    { cle: "lecteur", nom: "Lecteur visé", defaut: "un débutant motivé, sans connaissances préalables" },
    { cle: "auteur", nom: "Auteur", defaut: "Oussama Ghorbel" },
    { cle: "chapitres", nom: "Chapitres", type: "nombre", min: 20, max: 40, defaut: 24 },
    { cle: "mots", nom: "Mots par chapitre", type: "nombre", min: 1000, max: 5000, defaut: 3500 },
  ];

  const liste = [
    { cle: "livre", nom: "Livre pratique", resultat: "Un livre d'environ 300 pages, du sujet au texte prêt à mettre en page",
      pourquoi: "Séparer le plan, la rédaction et la rectification évite les répétitions, les chapitres trop courts et les expériences inventées.",
      source: ["bibliotheque/outils/usine.sh", "bibliotheque/outils/redaction.py", "bibliotheque/outils/nettoyage.py"],
      serie: { texte: "Ajoutez le sujet dans bibliotheque/outils/sujets.json, puis lancez l'usine. Elle écrit, rectifie et met en page le PDF.", commande: 'python3 bibliotheque/outils/orchestrateur.py --cible "mon-sujet"' },
      champs: [{ cle: "sujet", nom: "Sujet du livre", type: "long", defaut: "apprendre à négocier son salaire et ses conditions de travail, étape par étape" }, ...champsLivre],
      etapes: [etapePlan, etapeRedaction, etapeRectif, relectureLivre] },

    { cle: "innovation", nom: "Livre à angle neuf", resultat: "Une thèse originale tirée d'un croisement de concepts, puis le livre",
      pourquoi: "Le sujet vient d'une idée fabriquée puis notée. L'angle diffère donc de celui des livres déjà vendus.",
      source: ["web/apps/innovation-engine.html", "bibliotheque/outils/sujets.json", "bibliotheque/outils/preface_innovation.py"],
      serie: { texte: "Ajoutez l'idée retenue dans sujets.json avec \"collection\": \"innovation\" et sa généalogie. L'avant-propos s'écrit alors tout seul.", commande: 'python3 bibliotheque/outils/orchestrateur.py --cible restants --prefixe ie-' },
      champs: [{ cle: "domaine", nom: "Domaine de la vie", defaut: "gestion du temps" },
        { cle: "concepts", nom: "Concepts à croiser, séparés par des virgules", type: "long", defaut: "marée, jardin en jachère, abonnement, thermostat, boucle de rétroaction" }, ...champsLivre],
      etapes: [
        { cle: "idees", nom: "Fabriquer des idées", format: "json", controle: t => K.idees(t), aide: "Ajoutez des concepts éloignés du domaine : l'écart produit la nouveauté.",
          prompt: v => `Tu es un moteur d'idées de livres pratiques. Domaine : ${v.domaine}. Concepts disponibles : ${v.concepts}.

Propose 6 idées de livre. Chacune croise le domaine avec un ou deux concepts, selon une de ces 12 stratégies (varie-les) : combinaison directe ; combinaison intersectorielle ; décomposition en fonctions ; recombinaison de fonctions ; principe naturel appliqué ailleurs ; inversion d'une hypothèse admise ; paramètre poussé à l'extrême ; changement d'architecture ; association aléatoire contrôlée ; transfert par analogie ; innovation guidée par la science ; résolution sous contrainte.

Pour chaque idée : ce que disent déjà les livres du marché, ce que ton angle apporte, la limite de l'analogie, et trois notes sur 10 (nouveauté, clarté, potentiel). ${VERITE}

Réponds UNIQUEMENT avec un JSON valide :
{"idees":[{"titre":"...","concepts":["..."],"strategie":"...","these":"Et si ... ? en 2 phrases","axes":["4 à 6 axes"],"marche":"...","innovation":"...","limite":"...","notes":{"nouveaute":8,"clarte":7,"potentiel":8}}]}` },
        { cle: "choix", nom: "Choisir l'angle", type: "choix", aide: "La note aide à trier. Retenez l'idée que vous sauriez expliquer en une phrase.",
          options: s => (K.lireJSON(s("idees"))?.idees || []).map(i => ({ nom: i.titre, detail: i.these, note: i.notes ? `Nouveauté ${i.notes.nouveaute}, clarté ${i.notes.clarte}, potentiel ${i.notes.potentiel}` : "" })) },
        { ...etapePlan, attente: "Choisissez d'abord une idée.", pret: s => !!ideeChoisie(s),
          prompt: (v, s) => { const i = ideeChoisie(s); return etapePlan.prompt({ ...v, sujet: `${i?.titre}. ${i?.these} Axes : ${(i?.axes || []).join(" ; ")}. Ce que l'angle apporte : ${i?.innovation} Limite de l'analogie à dire au lecteur : ${i?.limite}` }); } },
        etapeRedaction, etapeRectif, relectureLivre] },

    { cle: "chansons", nom: "Chansons pour Suno", resultat: "Des chansons originales avec paroles balisées, tempo et style",
      pourquoi: "Le thème, la langue et la plage de tempo sont imposés à chaque chanson : les séries restent variées et cohérentes avec le genre.",
      source: ["chansons/generer.py", "chansons/genres.json", "chansons/livre_chansons.py"],
      serie: { texte: "Le script écrit 40 chansons par genre, en lots de 10, et saute les lots déjà faits.", commande: "python3 chansons/generer.py pop-fr" },
      champs: [{ cle: "genre", nom: "Genre", defaut: "Pop française" }, { cle: "style", nom: "Style de base, en anglais", defaut: "french pop, catchy hooks, modern production" },
        { cle: "themes", nom: "Thèmes, un par chanson, séparés par des virgules", type: "long", defaut: "retour au pays, nouveau départ" },
        { cle: "langue", nom: "Langue", type: "choix", options: ["français", "anglais", "arabe dialectal simple, alphabet arabe"], defaut: "français" },
        { cle: "min", nom: "Tempo minimum (BPM)", type: "nombre", min: 40, max: 220, defaut: 100 }, { cle: "max", nom: "Tempo maximum (BPM)", type: "nombre", min: 40, max: 220, defaut: 124 }],
      etapes: [
        { cle: "chansons", nom: "Écrire les chansons", format: "json", vue: "chansons",
          controle: (t, v) => K.chansons(t, { min: +v.min, max: +v.max, nombre: themes(v).length }),
          prompt: v => `Tu es auteur-compositeur professionnel et tu écris pour le générateur musical Suno.
Écris ${themes(v).length} chanson(s) ORIGINALE(S) du genre « ${v.genre} » (style de base : ${v.style}).

Respecte le thème et la langue imposés :
${themes(v).map((t, i) => `${i + 1}. thème : ${t} ; langue : ${v.langue}`).join("\n")}

CONTRAINTES
- Paroles 100 % originales : aucune reprise ni citation d'une chanson existante, aucun nom d'artiste ou de marque réel.
- Tempo entre ${v.min} et ${v.max} BPM ; varie-le d'une chanson à l'autre.
- Structure balisée en anglais entre crochets, chaque balise sur sa ligne : [Intro], [Verse 1], [Pre-Chorus], [Chorus], [Verse 2], [Chorus], [Bridge], [Chorus], [Outro] (adapte au genre).
- 180 à 260 mots de paroles ; refrain court, mémorable et répété ; rimes et rythme chantables ; langue naturelle.
- « style » : prompt Suno en anglais de 120 à 200 caractères (genre, instruments, voix, ambiance, BPM), sans nom d'artiste.

Réponds UNIQUEMENT avec un JSON valide :
{"chansons":[{"titre":"...","titre_fr":"traduction si le titre n'est pas en français, sinon vide","langue":"fr|en|ar","theme":"...","bpm":110,"tonalite":"La mineur","ambiance":"2 à 4 mots","style":"...","resume_fr":"une phrase","paroles":"[Intro]\\n...\\n[Verse 1]\\n..."}]}` },
        relecture(["Lu à voix haute : le rythme tient", "Le refrain se retient après une lecture", "Pas de cliché dès la première ligne", "Rien ne rappelle une chanson existante"])] },

    { cle: "derja", nom: "Paroles en derja tunisienne", resultat: "La même chanson en arabe tunisien, en romanisation à chanter et en phonétique",
      pourquoi: "Trois versions alignées ligne pour ligne, et une liste de mots interdits, empêchent le glissement vers le marocain, l'algérien ou l'arabe littéraire.",
      source: ["chansons/tunisien.py", "chansons/revue_claude.py"],
      serie: { texte: "Le script réécrit toutes les chansons arabes, puis prépare les lots de relecture.", commande: "python3 chansons/tunisien.py && python3 chansons/revue_claude.py export" },
      champs: [{ cle: "titre", nom: "Titre", defaut: "Retour à La Marsa" }, { cle: "style", nom: "Style d'origine, en anglais", defaut: "mediterranean pop, oud, darbuka, warm male vocal, 100 BPM" },
        { cle: "origine", nom: "Paroles d'origine, avec leurs balises", type: "long", defaut: "[Verse 1]\nJe reviens à la maison, la mer m'attend\nMa mère a laissé la porte ouverte\n[Chorus]\nJe t'aime beaucoup, je ne t'oublie pas\nMaintenant je reste ici, près de toi" }],
      etapes: [
        { cle: "derja", nom: "Réécrire en trois versions", format: "json", vue: "derja", controle: (t, v) => K.derja(t, { origine: v.origine }),
          prompt: v => `Tu es parolier tunisien natif de Tunis. Réécris la chanson ci-dessous en DERJA TUNISIENNE authentique (parler de Tunis), écrite en alphabet arabe, comme la chanterait un artiste tunisien d'aujourd'hui.

RÈGLES
- Garde le sens, les images et les balises Suno EXACTEMENT : mêmes balises, même nombre de lignes, une ligne pour une ligne.
- Vrai lexique et vraie grammaire tunisiens : إنتي (masculin et féminin), نحبّك، برشا، شنوة، توّة، باهي، موش، فمّا، يزّي، علاش، وقتاش، ياسر، زادة، هوني، نمشي ; négation ما…ش (ما نعرفش).
- INTERDITS (marocain, algérien ou arabe littéraire figé) : بزاف، دابا، بغيت، نبغي، ديال، ديالي، واش، كيراك، مزيان، شحال، هادي، هاديك، بصح، دروك، ماشي.
- Rimes et rythme chantables.
- « paroles_chant » : romanisation latine CHANTABLE, ligne pour ligne, balises identiques, sans chiffres : ch, kh, gh, voyelles longues doublées, ex. « nhebbek barcha ».
- « paroles_api » : transcription en alphabet phonétique international, ligne pour ligne, balises identiques, avec ħ ʕ χ ɣ ʃ ʔ et la gémination notée ː.
- « style » : prompt Suno en anglais de 120 à 200 caractères, avec « Tunisian Arabic vocals ».

Réponds UNIQUEMENT avec un JSON valide :
{"chansons":[{"titre":"en derja","titre_fr":"...","style":"...","paroles":"...","paroles_chant":"...","paroles_api":"..."}]}

Titre : ${v.titre}
Style : ${v.style}
${v.origine}` },
        relecture(["Un Tunisien l'a lue à voix haute", "Aucune tournure littéraire ou d'un autre dialecte", "La romanisation se chante sans hésiter", "Le sens et les images sont gardés"])] },

    { cle: "lecon", nom: "Leçon de langue", resultat: "Une leçon complète : dialogue, grammaire, exercices corrigés, scène et voix off",
      pourquoi: "Une histoire suivie, un niveau strict et un format fixe donnent une leçon utilisable à la fois en livre et en 3D.",
      source: ["cours/generer.py", "cours/livre.py"],
      serie: { texte: "NUMS choisit les leçons. livre.py refait ensuite le PDF et l'export WebGL.", commande: "NUMS=7 python3 cours/generer.py lecons fr-pour-russes && python3 cours/livre.py fr-pour-russes" },
      champs: [{ cle: "cible", nom: "Langue apprise", defaut: "français" }, { cle: "natif", nom: "Langue de l'élève", defaut: "russe" },
        { cle: "niveau", nom: "Niveau", type: "choix", options: ["A1", "A2", "B1"], defaut: "A1" },
        { cle: "situation", nom: "Situation et lieu", type: "long", defaut: "Au marché : une étudiante achète des fruits et demande les prix" },
        { cle: "grammaire", nom: "Points de grammaire", defaut: "articles partitifs, « je voudrais »" },
        { cle: "acquis", nom: "Grammaire déjà vue", defaut: "être, avoir, articles définis et indéfinis" },
        { cle: "personnages", nom: "Personnages récurrents", type: "long", defaut: "anna : étudiante russe, 21 ans, curieuse\nmarc : son voisin français, 24 ans, cuisinier" }],
      etapes: [
        { cle: "a", nom: "Écrire le contenu", format: "json", vue: "lecon", aide: "La leçon s'écrit en deux parties : entière, la réponse est souvent coupée.",
          controle: (t, v) => garder(K.lecon(t, { cible: v.cible }), /réplique|vocabulaire|Dialogue|Accents|JSON/),
          prompt: v => `${cadreLecon(v)}

Réponds avec la PARTIE A seulement, en JSON valide, sans texte autour :
{"titre":{"cible":"...","natif":"..."},"objectifs":["3 à 5"],"scene":{"lieu":"...","moment":"...","decor_3d":"description visuelle en français","objets":["..."],"personnages":["ids"],"figurants":[{"id":"...","nom":"...","apparence":"...","voix":"..."}]},"dialogue":[{"perso":"id","texte":"en ${v.cible}","traduction":"en ${v.natif}","geste":"animation en français"}],"vocabulaire":[{"mot":"...","prononciation":"...","nature":"...","traduction":"...","exemple":"...","exemple_traduction":"..."}],"grammaire":[{"titre":"...","explication":"120 à 250 mots en ${v.natif}","tableau":[["en-tête","..."],["...","..."]],"exemples":[{"cible":"...","natif":"..."}]}],"prononciation":{"point":"...","explication":"...","exemples":["..."]},"culture":{"titre":"...","texte":"80 à 150 mots en ${v.natif}"},"resume":[{"cible":"...","natif":"..."}]}
Quantités : dialogue 10 à 16 répliques ; vocabulaire 15 à 20 mots ; grammaire 1 ou 2 points ; résumé 4 à 6 phrases.` },
        { cle: "b", nom: "Ajouter exercices et voix off", format: "json", pret: s => !!K.lireJSON(s("a")), attente: "Écrivez d'abord le contenu.",
          controle: (t, v, s) => { const a = K.lireJSON(s("a")), b = K.lireJSON(t); return b ? K.lecon(JSON.stringify({ ...a, ...b }), { cible: v.cible }) : K.lecon(""); },
          prompt: (v, s) => `${cadreLecon(v)}
- Exercices : exactement 6, de types différents parmi qcm, trous, association, ordre, traduction, ecoute, oral ; 4 à 6 items chacun, une réponse pour chaque item.
- Voix off : 20 à 35 segments. Le narrateur parle en ${v.natif}, les personnages en ${v.cible}. Dans l'ordre : accueil et objectifs, dialogue complet (une réplique par segment), vocabulaire à répéter, grammaire, consignes des exercices, conclusion.

La PARTIE A de cette leçon est déjà rédigée :
${s("a")}

Réponds avec la PARTIE B seulement, en JSON valide, cohérente avec la partie A :
{"exercices":[{"type":"qcm","consigne":"en ${v.natif}","items":[{"question":"...","choix":["..."],"reponse":"..."}]}],"voix_off":[{"id":"v01","voix":"narrateur ou id du personnage","langue":"...","texte":"...","ecran":"ce que montre la scène, en français","interaction":"aucune | repeter | choisir | ecrire | parler"}]}` },
        relecture(["Un natif a validé le dialogue", "Rien n'est utilisé avant d'avoir été expliqué", "Chaque exercice a une seule bonne réponse", "La prononciation notée est exacte"])] },

    { cle: "competences", nom: "Dictionnaire de compétences", resultat: "Les compétences d'un secteur en 4 langues, avec les motifs qui les repèrent dans une offre",
      pourquoi: "Des motifs courts et sans accents, contrôlés un à un, évitent les fausses détections dans un générateur de CV.",
      source: ["competences/prompt.txt", "competences/generer.py", "competences/valider.py"],
      serie: { texte: "Ajoutez le secteur dans secteurs.json. valider.py corrige, fusionne et écrit le rapport.", commande: "python3 competences/generer.py web && python3 competences/valider.py" },
      champs: [{ cle: "secteur", nom: "Secteur", defaut: "Énergies renouvelables (solaire, éolien, stockage)" }, { cle: "nombre", nom: "Compétences visées", type: "nombre", min: 5, max: 120, defaut: 15 }],
      etapes: [
        { cle: "competences", nom: "Recenser les compétences", format: "json", vue: "competences", controle: (t, v) => K.competences(t, { nombre: +v.nombre }),
          aide: "Au-delà d'une trentaine de compétences, la réponse risque d'être coupée.",
          prompt: v => `Tu es lexicographe RH et expert en recrutement international. Tu construis un dictionnaire de compétences pour un générateur de CV qui lit des offres d'emploi en français, anglais, arabe et russe.

SECTEUR : ${v.secteur}

Liste les ${v.nombre} compétences que les recruteurs de ce secteur demandent le plus : outils, méthodes, normes et certifications, savoir-faire métier, compétences transverses propres au secteur. Aucune compétence inventée, aucun logiciel qui n'existe pas.

POUR CHAQUE COMPÉTENCE :
- id : court, en minuscules avec des tirets
- label : { fr, en, ar, ru }, le nom tel qu'un recruteur natif l'écrirait. Les marques restent en lettres latines.
- patterns : 3 à 10 façons dont elle apparaît dans une offre, en minuscules et SANS ACCENTS (synonymes, abréviations, formes arabes, radicaux russes). Motif de 3 caractères ou moins seulement s'il est sans ambiguïté. Pas de mot trop général seul (« gestion », « client », « qualite »).
- category : outil | methode | norme | metier | transverse | langue
- topics : 1 à 3 thèmes en un mot
- level : courant | frequent | specialise
- related : 3 à 6 id de compétences voisines, tous présents dans ta liste
- jobs : 2 à 5 intitulés de poste en français

Réponds UNIQUEMENT avec un JSON valide :
{"sector":"${v.secteur}","skills":[{"id":"google-tag-manager","label":{"fr":"...","en":"...","ar":"...","ru":"..."},"patterns":["google tag manager","tag manager","gtm"],"category":"outil","topics":["marketing"],"level":"frequent","related":["google-analytics"],"jobs":["Traffic manager"]}]}` },
        relecture(["Chaque outil et chaque norme existe vraiment", "Les libellés arabes et russes sont ceux des vraies offres", "Aucun motif ne se déclenche par erreur"])] },

    { cle: "demande", nom: "Demande relue et notée", resultat: "Un guide, un article ou une fiche, avec une relecture critique avant livraison",
      pourquoi: "Un premier passage écrit, un second critique et corrige. Le résultat arrive avec une note et la liste des corrections.",
      source: [".github/workflows/demandes.yml", "bibliotheque/outils/publier_demande.py"],
      serie: { texte: "Le formulaire du site crée un ticket [Dialagram], traité automatiquement.", commande: "gh workflow run demandes.yml -f numero=12" },
      champs: [{ cle: "demande", nom: "Ce que vous voulez obtenir", type: "long", defaut: "Un guide simple pour préparer un entretien d'embauche en une soirée" },
        { cle: "lecteur", nom: "Pour qui", defaut: "un jeune diplômé" }, { cle: "mots", nom: "Mots au plus", type: "nombre", min: 100, max: 3000, defaut: 900 }],
      etapes: [
        { cle: "brut", nom: "Écrire le premier jet", controle: (t, v) => K.texte(t, { max: +v.mots }), suite: true,
          prompt: v => `Rédige en français : ${v.demande}
Lecteur : ${v.lecteur}. Au plus ${v.mots} mots. Markdown (## et ###), vouvoiement, exemples concrets.
${VERITE} Santé, droit, argent : aucune promesse, limites dites, renvoi vers un professionnel.
Ta réponse contient uniquement le texte demandé.` },
        { cle: "critique", nom: "Critiquer", controle: t => K.texte(t), pret: s => !!s("brut"), attente: "Écrivez d'abord le premier jet.",
          prompt: (v, s) => `Tu es un éditeur exigeant. Le texte ci-dessous répond à cette demande : ${v.demande} (lecteur : ${v.lecteur}).
Donne une note sur 20, puis au plus 6 constats précis : passage cité, problème (exactitude, promesse excessive, flou, français), correction à faire. Commence par le plus grave.

TEXTE :
${s("brut")}` },
        { cle: "final", nom: "Corriger", suite: true, controle: (t, v) => K.texte(t, { max: +v.mots }), pret: s => !!s("critique"), attente: "Faites d'abord la critique.",
          prompt: (v, s) => `Réécris le texte en appliquant toutes les corrections justifiées de l'éditeur. Garde ce qui est bon. Au plus ${v.mots} mots, Markdown. Rends uniquement le texte final.

CORRECTIONS :
${s("critique")}

TEXTE :
${s("brut")}` },
        relecture(["La réponse correspond à la demande", "Les faits importants sont vérifiés", "Le lecteur sait quoi faire ensuite"])] },
  ];

  function ideeChoisie(s) { return (K.lireJSON(s("idees"))?.idees || []).find(i => i.titre === s("choix")); }
  function themes(v) { return String(v.themes || "").split(",").map(x => x.trim()).filter(Boolean); }
  function garder(l, re) { return l.filter(x => re.test(x.texte)); }
  function cadreLecon(v) {
    const accents = v.cible === "russe" ? "\n- Marque l'accent tonique par l'accent aigu combinant U+0301 après la voyelle accentuée de chaque mot russe de plus d'une syllabe (ex. молоко́)." : "";
    return `Tu es auteur de manuels de ${v.cible} pour des élèves dont la langue est le ${v.natif}, et scénariste e-learning.
Rédige une leçon de niveau ${v.niveau} du CECR.

- Situation : ${v.situation}
- Grammaire de la leçon : ${v.grammaire}
- Grammaire déjà vue, à réemployer sans la réexpliquer : ${v.acquis}
- Personnages récurrents :
${v.personnages}

RÈGLES
- Explications, consignes, traductions et culture en ${v.natif} ; dialogue, vocabulaire et exemples en ${v.cible}.${accents}
- Niveau ${v.niveau} strict : aucune structure qui n'est ni vue ni introduite ici.
- Le dialogue est naturel et met en scène la grammaire et le vocabulaire.
- La leçon deviendra une scène 3D : décris le décor, les objets et un geste par réplique.`;
  }
  return liste;
})();
if (typeof module !== "undefined") module.exports = METHODES;
