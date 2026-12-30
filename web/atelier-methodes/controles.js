"use strict";
/* Contrôles qualité des méthodes. Mêmes règles que les scripts Python du dépôt (source indiquée à chaque fonction).
   Chaque contrôle renvoie [{ok, texte}]. Utilisable dans le navigateur (CONTROLES) et dans Node (require). */
const CONTROLES = (() => {
  const mots = t => (String(t || "").match(/\S+/g) || []).length;
  const c = (ok, texte) => ({ ok: !!ok, texte });
  const liste = v => (Array.isArray(v) ? v : []);
  const pl = (n, mot) => `${n} ${mot}${n > 1 ? "s" : ""}`;

  /* Lit le JSON d'une réponse, même entouré de texte ou de balises Markdown. */
  function lireJSON(t) {
    t = String(t || "");
    const a = t.indexOf("{"), b = t.lastIndexOf("}");
    if (a < 0 || b < a) return null;
    try { return JSON.parse(t.slice(a, b + 1)); } catch (e) { return null; }
  }
  const illisible = () => [c(false, "La réponse n'est pas un JSON complet : elle est coupée ou mal formée")];

  // bibliotheque/outils/usine.sh (plan)
  function plan(t) {
    const p = lireJSON(t);
    if (!p) return illisible();
    const parties = liste(p.parties), ch = parties.flatMap(x => liste(x.chapitres)), biblio = liste(p.bibliographie);
    const creux = ch.filter(x => !x.titre || !x.objectif || liste(x.sections).length < 5);
    return [
      c(p.titre && p.sous_titre, "Titre et sous-titre présents"),
      c(ch.length >= 20, `${pl(ch.length, "chapitre")} (20 au moins)`),
      c(parties.length >= 4 && parties.length <= 6, `${pl(parties.length, "partie")} (4 à 6)`),
      c(biblio.length >= 15, `${pl(biblio.length, "livre")} de référence (15 au moins)`),
      c(ch.length && !creux.length, creux.length ? `Chapitres sans objectif ou sous 5 sections : ${creux.map(x => x.numero ?? "?").join(", ")}`
        : "Chaque chapitre a un objectif et 5 sections"),
    ];
  }

  // bibliotheque/outils/redaction.py (FORBIDDEN_PATTERNS) et usine.sh (fuites)
  const FUITES = /dites[\s-]moi|(souhaitez|voulez)[\s-]vous\s+que\s+je|si\s+vous\s+souhaitez\s+que\s+j|ce\s+que\s+je\s+peux\s+faire|je\s+m['’]y\s+mets|passer\s+(directement\s+)?au\s+chapitre|ma\s+réponse\s+précédente|intégralement\s+(terminé|rédigé)|je\s+rédige\s+immédiatement/i;
  const VECU = /(clients?|entrepreneurs?|personnes?)\s+que\s+j['’](ai\s+)?accompagn|un(e)?\s+client(e)?\s+m['’]a\s+dit|quand\s+je\s+dirigeais/i;
  function chapitre(t, { mots: vise = 3500 } = {}) {
    const n = mots(t), fuite = FUITES.exec(t), vecu = VECU.exec(t);
    const paras = String(t).split(/\n\s*\n/).map(x => x.trim()).filter(x => x.length > 120);
    const doubles = paras.length - new Set(paras).size;
    return [
      c(n >= vise - 300, `${n.toLocaleString("fr-FR")} mots (${(vise - 300).toLocaleString("fr-FR")} au moins)`),
      c(/^##?\s/m.test(t) && /^###\s/m.test(t), "Titre du chapitre et sous-titres de section"),
      c(!fuite, fuite ? `Message adressé au commanditaire : « ${fuite[0]} »` : "Aucun message adressé au commanditaire"),
      c(!vecu, vecu ? `Expérience personnelle invérifiable : « ${vecu[0]} »` : "Aucune expérience personnelle inventée repérée"),
      c(!doubles, doubles ? `${pl(doubles, "paragraphe")} en double` : "Aucun paragraphe en double"),
    ];
  }
  // bibliotheque/outils/nettoyage.py (WORD_RATIO_MIN = 0,70)
  function rectification(t, { origine = "" } = {}) {
    const ratio = mots(t) / Math.max(mots(origine), 1);
    return [c(ratio >= .7, `${Math.round(ratio * 100)} % de la longueur du brouillon conservés (70 % au moins)`), ...chapitre(t, { mots: 0 }).slice(1)];
  }

  // chansons/generer.py (valide) et consignes de style
  function chansons(t, { min = 0, max = 999, nombre = 0 } = {}) {
    const d = lireJSON(t);
    if (!d) return illisible();
    const L = liste(d.chansons), noms = (f) => L.filter(f).map(x => x.titre || "sans titre").join(", ");
    const sans = x => mots(String(x.paroles || "").replace(/\[[^\]]*\]/g, " "));
    const courtes = noms(x => sans(x) < 90), bal = noms(x => !/\[Chorus\]/i.test(x.paroles || "")),
      bpm = noms(x => !(x.bpm >= min && x.bpm <= max)), sty = noms(x => { const n = String(x.style || "").length; return n < 60 || n > 200; }),
      ar = noms(x => x.langue === "ar" && !/[؀-ۿ]/.test(x.paroles || ""));
    const titres = L.map(x => String(x.titre || "").toLowerCase());
    return [
      c(L.length && L.length >= nombre, `${pl(L.length, "chanson")}${nombre ? ` sur ${nombre} demandée${nombre > 1 ? "s" : ""}` : ""}`),
      c(L.length && !courtes, courtes ? `Paroles sous 90 mots : ${courtes}` : "Chaque chanson dépasse 90 mots"),
      c(L.length && !bal, bal ? `Refrain non balisé : ${bal}` : "Structure balisée pour Suno"),
      c(L.length && !bpm, bpm ? `Tempo hors de ${min}-${max} BPM : ${bpm}` : `Tempo entre ${min} et ${max} BPM`),
      c(L.length && !sty, sty ? `Style Suno hors de 60 à 200 caractères : ${sty}` : "Style Suno de bonne longueur"),
      c(new Set(titres).size === titres.length, "Titres tous différents"),
      ...(ar ? [c(false, `Pas d'alphabet arabe : ${ar}`)] : []),
    ];
  }

  // chansons/tunisien.py (controle)
  const INTERDITS = ["بزاف", "دابا", "بغيت", "نبغي", "ديال", "ديالي", "واش", "كيراك", "مزيان", "شحال", "هادي", "هاديك", "بصح", "دروك", "ماشي"];
  const TUNISIENS = ["برشا", "نحب", "شنوة", "توة", "توّة", "باهي", "موش", "فمّا", "فما", "يزّي", "يزي", "علاش", "وقتاش", "كيفاش", "إنتي", "انتي",
    "نعرفش", "ماعادش", "زادة", "زادا", "هوني", "ياسر", "شبيك", "ملّا", "يعيشك", "نمشي", "باش", "أما", "اما", "كي", "زعمة", "ياخي", "برّا", "ديما",
    "توا", "حاجة", "فيسع", "قدّاش", "نحبّك", "نحبك", "عليّ", "معاك", "بحذايا"];
  const lignes = t => String(t || "").split("\n").map(x => x.trim()).filter(Boolean);
  const TAG = /^\[[^\]]+\]$/;
  function derja(t, { origine = "" } = {}) {
    const d = lireJSON(t);
    if (!d) return illisible();
    const x = d.chansons ? liste(d.chansons)[0] || {} : d;
    const p = lignes(x.paroles), ch = lignes(x.paroles_chant), api = lignes(x.paroles_api);
    if (!p.length || !ch.length || !api.length) return [c(false, "Il manque une des trois versions (arabe, romanisation, API)")];
    const M = new Set(p.join(" ").match(/[؀-ۿ]+/g) || []);
    const non = INTERDITS.filter(m => M.has(m)), marq = TUNISIENS.filter(m => M.has(m)).length;
    const neg = Math.min((p.join(" ").match(/ما\s*[\u0600-\u06ff]+ش(?![\u0600-\u06ff])|[\u0600-\u06ff]+ش\s/g) || []).length, 2);
    const tags = L => L.filter(l => TAG.test(l)).join("|"), ecart = Math.abs(p.length - lignes(origine).length);
    return [
      c(p.length === ch.length && ch.length === api.length, `Lignes alignées : ${p.length} / ${ch.length} / ${api.length}`),
      c(tags(p) === tags(ch), "Mêmes balises en arabe et en romanisation"),
      c(!non.length, non.length ? `Mots marocains ou algériens : ${non.join("، ")}` : "Aucun mot marocain ou algérien repéré"),
      c(marq + neg >= 3, `${pl(marq + neg, "marqueur")} du parler tunisien (3 au moins)`),
      c((api.join(" ").match(/[ʃʒħʕχɣθðəɛɪʊːˈʔ]/g) || []).length >= 10, "Transcription API assez précise"),
      c(!ch.some(l => !TAG.test(l) && /[0-9]/.test(l)), "Romanisation sans chiffres"),
      ...(origine ? [c(ecart <= 4, `Structure d'origine gardée (écart de ${pl(ecart, "ligne")})`)] : []),
    ];
  }

  // cours/generer.py (controle_lecon)
  const partCyr = t => { const l = String(t).match(/\p{L}/gu) || []; return l.filter(x => /[Ѐ-ӿ]/.test(x)).length / Math.max(l.length, 1); };
  function lecon(t, { cible = "" } = {}) {
    const d = lireJSON(t);
    if (!d) return illisible();
    const manque = ["titre", "objectifs", "scene", "dialogue", "vocabulaire", "grammaire", "prononciation", "culture", "exercices", "voix_off", "resume"]
      .filter(k => !d[k] || (Array.isArray(d[k]) && !d[k].length));
    const D = liste(d.dialogue), V = liste(d.vocabulaire), X = liste(d.exercices), O = liste(d.voix_off);
    const sansRep = X.some(e => !liste(e.items).length || e.items.some(i => !String(i.reponse ?? "").trim()));
    const dit = D.map(r => r.texte || "").join(" ");
    const r = [
      c(!manque.length, manque.length ? `Rubriques manquantes : ${manque.join(", ")}` : "Les 11 rubriques sont présentes"),
      c(D.length >= 10 && D.length <= 18, `${pl(D.length, "réplique")} (10 à 18)`),
      c(V.length >= 14 && V.length <= 22, `${pl(V.length, "mot")} de vocabulaire (14 à 22)`),
      c(X.length === 6 && !sansRep, `${pl(X.length, "exercice")} (6), ${sansRep ? "des réponses manquent" : "toutes les réponses données"}`),
      c(O.length >= 18 && O.length <= 40, `${pl(O.length, "segment")} de voix off (18 à 40)`),
      c(O.some(v => v.voix === "narrateur") && O.some(v => v.voix !== "narrateur"), "Voix off : narrateur et personnages"),
    ];
    if (cible === "russe") {
      r.push(c(partCyr(dit) >= .8, "Dialogue en russe"));
      r.push(c((dit.match(/\u0301/g) || []).length >= D.length && D.length, "Accents toniques marqués dans le dialogue"));
    } else if (cible) r.push(c(D.length && partCyr(dit) <= .05, `Dialogue en ${cible}`));
    return r;
  }

  // competences/prompt.txt et valider.py
  const GENERIQUES = new Set(["gestion", "client", "clients", "qualite", "projet", "equipe", "travail", "communication", "organisation", "analyse",
    "vente", "ventes", "suivi", "conception", "production", "formation", "strategie", "marketing", "commercial", "technique", "support",
    "management", "quality", "project", "team", "work", "sales", "analysis", "development", "design"]);
  const CAT = new Set(["outil", "methode", "norme", "metier", "transverse", "langue"]);
  function competences(t, { nombre = 0 } = {}) {
    const d = lireJSON(t);
    if (!d) return illisible();
    const S = liste(d.skills), ids = new Set(S.map(s => s.id));
    const noms = f => { const l = S.filter(f).map(s => s.id || "sans id"); return l.length ? l.slice(0, 6).join(", ") + (l.length > 6 ? `, et ${l.length - 6} de plus` : "") : ""; };
    const accent = p => p !== p.toLowerCase() || /[à-öø-ÿ]/.test(p);
    const lab = noms(s => ["fr", "en", "ar", "ru"].some(l => !s.label?.[l])), nb = noms(s => liste(s.patterns).length < 3 || s.patterns.length > 10),
      acc = noms(s => liste(s.patterns).some(p => accent(String(p)))), gen = noms(s => liste(s.patterns).some(p => GENERIQUES.has(p))),
      rel = noms(s => liste(s.related).some(r => !ids.has(r))), cat = noms(s => !CAT.has(s.category));
    return [
      c(S.length && S.length >= nombre, `${pl(S.length, "compétence")}${nombre ? ` (${nombre} au moins)` : ""}`),
      c(S.length && ids.size === S.length, "Aucun identifiant en double"),
      c(!lab, lab ? `Libellé manquant dans une langue : ${lab}` : "Libellés complets en 4 langues"),
      c(!nb, nb ? `Il faut 3 à 10 motifs : ${nb}` : "3 à 10 motifs par compétence"),
      c(!acc, acc ? `Motifs avec majuscule ou accent : ${acc}` : "Motifs en minuscules sans accents"),
      c(!gen, gen ? `Motif trop général : ${gen}` : "Aucun motif trop général"),
      c(!rel, rel ? `Compétence voisine inconnue : ${rel}` : "Compétences voisines toutes connues"),
      c(!cat, cat ? `Catégorie invalide : ${cat}` : "Catégories valides"),
    ];
  }

  // outils-video/supercut.py (phrases.txt : une phrase par ligne)
  const ECRITURE = { russe: /[Ѐ-ӿ]/, arabe: /[؀-ۿ]/ };
  function phrases(t, { langue = "", nombre = 0 } = {}) {
    const L = lignes(t), re = ECRITURE[langue] || /[A-Za-zÀ-ÿ]/, longues = L.filter(l => mots(l) > 6), hors = L.filter(l => !re.test(l));
    const puce = L.filter(l => /^([-*•]|\d+[.)])\s/.test(l)), simple = L.map(l => l.toLowerCase().normalize("NFD").replace(/[^\p{L}\s]/gu, ""));
    return [
      c(L.length && L.length >= nombre, `${pl(L.length, "phrase")}${nombre ? ` (${nombre} au moins)` : ""}`),
      c(L.length && !longues.length, longues.length ? `Trop longues pour être retrouvées dans des sous-titres : ${longues.slice(0, 3).join(" / ")}` : "6 mots au plus par phrase"),
      c(!hors.length, hors.length ? `Pas dans l'écriture attendue : ${hors.slice(0, 3).join(" / ")}` : "Écriture de la langue choisie"),
      c(!puce.length, "Une phrase par ligne, sans puce ni numéro"),
      c(new Set(simple).size === simple.length, "Aucune phrase en double"),
    ];
  }

  // web/atelier.json (projet « Faire une video pro »)
  function storyboard(t, { duree = 10 } = {}) {
    const S = liste(lireJSON(t)?.scenes);
    if (!S.length) return illisible();
    const suite = S.every((x, i) => Math.abs(+x.start - (i ? +S[i - 1].end : 0)) < .01 && +x.end > +x.start) && Math.abs(+S.at(-1).end - duree) < .01;
    const charge = S.filter(x => liste(x.texte).length > 2 || liste(x.texte).some(l => mots(l) > 5));
    return [
      c(suite, suite ? `Les scènes couvrent 0 à ${duree} s sans trou` : `Trou ou chevauchement entre les scènes (0 à ${duree} s attendu)`),
      c(S.length >= 3 && S.length <= 8, `${pl(S.length, "scène")} (3 à 8)`),
      c(!charge.length, charge.length ? `Trop de texte à lire : scène ${charge.map(x => S.indexOf(x) + 1).join(", ")}` : "2 lignes de 5 mots au plus par scène"),
      c(S.every(x => x.visuel), "Chaque scène décrit ses formes et leur mouvement"),
    ];
  }
  function lireHTML(t) {
    const m = /<!doctype html[\s\S]*<\/html>/i.exec(String(t || ""));
    return m ? m[0] : "";
  }
  function animation(t) {
    const h = lireHTML(t);
    if (!h) return [c(false, "Le fichier HTML n'est pas complet : il est coupé, utilisez « Continuer »")];
    return [
      c(/<canvas/i.test(h) && /renderAt\s*=|function\s+renderAt/.test(h), "Un canvas et une fonction renderAt(t)"),
      c(!/(src|href)\s*=\s*["']?(https?:)?\/\/|\bfetch\s*\(|\bimport\s*\(/i.test(h), "Aucune ressource externe"),
      c(!/Math\.random|requestAnimationFrame|setInterval|Date\.now|performance\.now/.test(h), "Chaque image dépend seulement de t (ni hasard, ni boucle, ni horloge)"),
    ];
  }

  // bibliotheque/outils/complete_fiches.py (valide)
  const MARQUES = /\b(Nike|Adidas|Apple|Gucci|Prada|Chanel|Disney|Pixar|Marvel|Ghibli|Zara|Uniqlo|Rolex|Midjourney)\b/i;
  function fiches(t, { nombre = 0, humain = false } = {}) {
    const F = liste(lireJSON(t)?.fiches);
    if (!F.length) return illisible();
    const noms = f => F.filter(f).map(x => x.code || x.titre || "?").join(", ");
    const long = noms(x => { const n = mots(x.prompt); return n < 40 || n > 90; }), marque = noms(x => MARQUES.test(JSON.stringify(x))),
      adulte = noms(x => !/^adult\b/i.test(String(x.prompt || "").trim())), mineur = noms(x => !/child/i.test(x.negatif || "") || !/minor/i.test(x.negatif || "")),
      logo = noms(x => !/logo/i.test(x.negatif || "") || !/watermark/i.test(x.negatif || "")), vide = noms(x => !x.titre || !x.description);
    return [
      c(F.length >= nombre, `${pl(F.length, "fiche")}${nombre ? ` sur ${nombre}` : ""}`),
      c(!vide, vide ? `Titre ou description manquants : ${vide}` : "Titre et description présents"),
      c(!long, long ? `Prompt hors de 40 à 90 mots : ${long}` : "Prompts de 40 à 90 mots"),
      ...(humain ? [c(!adulte, adulte ? `Le prompt doit commencer par « adult » : ${adulte}` : "Personnages adultes, dit dès le premier mot")] : []),
      c(!mineur, mineur ? `Prompt négatif sans « child » et « minor » : ${mineur}` : "Mineurs exclus par le prompt négatif"),
      c(!logo, logo ? `Prompt négatif sans « logo » et « watermark » : ${logo}` : "Logos et filigranes exclus"),
      c(!marque, marque ? `Marque ou studio cité : ${marque}` : "Aucune marque connue repérée"),
    ];
  }

  // lexique/ru/generer.py et lexique/fr/generer.py (controler), sans l'analyse grammaticale de pymorphy3
  const nu = t => String(t || "").replace(/\u0301/g, "").replace(/ё/g, "е").trim().toLowerCase();
  function lexique(t, { russe = true, demandes = [] } = {}) {
    const E = liste(lireJSON(t)?.entrees);
    if (!E.length) return illisible();
    const noms = f => E.filter(f).map(x => x.mot || x.lemme || "?").join(", "), langue = russe ? "ru" : "fr";
    const manque = demandes.filter(m => !E.some(e => nu(e.lemme) === nu(m) || nu(e.mot) === nu(m)));
    const sens = noms(e => !liste(e.sens).length || e.sens.some(s => !liste(s.equivalents).length || !liste(s.exemples).length || s.exemples.some(x => !x.ru || !x.fr)));
    const accent = noms(e => (nu(e.mot).match(/[аеиоуыэюя]/g) || []).length > 1 && !/\u0301|ё/.test(e.mot || ""));
    const api = noms(e => !/^\[.+\]$/.test(String(e.api || "").trim())), piege = noms(e => !liste(e.pieges).length), cjk = noms(e => /[\u3040-\u9fff\uac00-\ud7af]/.test(JSON.stringify(e)));
    return [
      c(!manque.length, manque.length ? `Mots oubliés : ${manque.join(", ")}` : `${pl(E.length, "mot")}, aucun oubli`),
      c(!sens, sens ? `Sens sans équivalent ou sans exemple traduit : ${sens}` : "Chaque sens a ses équivalents et ses exemples traduits"),
      ...(langue === "ru" ? [c(!accent, accent ? `Accent tonique manquant : ${accent}` : "Accents toniques marqués")] : []),
      c(!api, api ? `Transcription API absente ou sans crochets : ${api}` : "Transcription API entre crochets"),
      c(!piege, piege ? `Aucun piège signalé : ${piege}` : "Au moins un piège par mot"),
      c(!cjk, cjk ? `Caractères chinois, japonais ou coréens : ${cjk}` : "Aucun caractère étranger aux deux langues"),
    ];
  }

  // bibliotheque/outils/jury/jury.py et academique.py
  function notation(t, { criteres = [], verdicts = [] } = {}) {
    const d = lireJSON(t);
    if (!d) return illisible();
    const faux = criteres.filter(([k]) => d[k] === null || d[k] === "" || !(+d[k] >= 0 && +d[k] <= 20)), R = liste(d.revisions);
    return [
      c(!faux.length, faux.length ? `Note absente ou hors de 0 à 20 : ${faux.map(x => x[1]).join(", ")}` : "Tous les critères notés sur 20"),
      c(verdicts.includes(d.verdict), verdicts.includes(d.verdict) ? `Verdict : ${d.verdict}` : `Verdict attendu : ${verdicts.join(", ")}`),
      c(d.forces && d.faiblesses, "Forces et faiblesses données"),
      c(R.length >= 1 && R.length <= 3, `${pl(R.length, "révision")} (1 à 3)`),
    ];
  }
  const score = (d, criteres) => criteres.reduce((n, [k, , poids]) => n + (+d[k] || 0) * poids, 0);

  // bibliotheque/outils/jury/revision.py (planifier, appliquer, BUDGET)
  function decisions(t, { nombre = 0 } = {}) {
    const D = liste(lireJSON(t)?.decisions);
    if (!D.length) return illisible();
    const oubli = Array.from({ length: nombre }, (_, i) => "R" + (i + 1)).filter(r => !D.some(d => d.id === r));
    const creux = D.filter(d => d.decision === "appliquer" ? !d.consigne : d.decision === "doublon" ? !d.doublon_de : d.decision !== "reporter" || !d.raison).map(d => d.id);
    return [
      c(!oubli.length, oubli.length ? `Remarques sans décision : ${oubli.join(", ")}` : "Chaque remarque a sa décision"),
      c(!creux.length, creux.length ? `Décision sans consigne ni raison : ${creux.join(", ")}` : "Chaque décision est justifiée"),
      c(D.some(d => d.decision === "appliquer"), `${pl(D.filter(d => d.decision === "appliquer").length, "remarque")} à appliquer`),
    ];
  }
  /* Applique les retouches dont l'ancre est exacte et unique. */
  function appliquer(texte, retouches) {
    const ok = [], refus = []; let t = String(texte || "");
    for (const p of liste(retouches)) {
      const a = String(p.ancre || ""), n = String(p.texte ?? "");
      if (!a || t.split(a).length !== 2) { refus.push(p); continue; }
      t = t.replace(a, () => p.type === "inserer_apres" ? a + "\n\n" + n.trim() : n); ok.push(p);
    }
    return { texte: t, ok, refus };
  }
  const BUDGET = .15;
  function retouches(t, { origine = "" } = {}) {
    const d = lireJSON(t);
    if (!d || !Array.isArray(d.retouches)) return illisible();
    const r = appliquer(origine, d.retouches), n = d.retouches.length;
    const vol = r.ok.reduce((s, p) => s + (p.type === "inserer_apres" ? p.texte.length : Math.max(p.texte.length, p.ancre.length)), 0) / Math.max(origine.length, 1);
    return [
      c(n && !r.refus.length, r.refus.length ? `Passage introuvable ou présent plusieurs fois : ${r.refus.map(p => p.id || "?").join(", ")} (retouche ignorée)` : `${pl(n, "retouche")}, toutes placées`),
      c(vol <= BUDGET, `${Math.round(vol * 100)} % du texte touché (15 % au plus)`),
      c(d.retouches.every(p => ["remplacer", "inserer_apres"].includes(p.type) && p.justification), "Chaque retouche a un type et une justification"),
    ];
  }

  function idees(t) {
    const L = liste(lireJSON(t)?.idees);
    if (!L.length) return illisible();
    return [
      c(L.length >= 5, `${pl(L.length, "idée")} (5 au moins)`),
      c(L.every(i => i.titre && i.these && i.marche && i.innovation), "Chaque idée a sa thèse, son marché et sa nouveauté"),
      c(new Set(L.map(i => i.strategie)).size >= 3, "Au moins 3 stratégies différentes"),
    ];
  }
  function texte(t, { max = 0 } = {}) {
    const n = mots(t), f = FUITES.exec(t);
    return [c(n > 0 && (!max || n <= max * 1.15), `${n.toLocaleString("fr-FR")} mots${max ? ` (${max.toLocaleString("fr-FR")} visés au plus)` : ""}`),
      c(!f, f ? `Message adressé au commanditaire : « ${f[0]} »` : "Aucun message adressé au commanditaire")];
  }
  return { lireJSON, lireHTML, mots, score, appliquer, plan, chapitre, rectification, chansons, derja, lecon, competences, idees, texte,
    phrases, storyboard, animation, fiches, lexique, notation, decisions, retouches };
})();
if (typeof module !== "undefined") module.exports = CONTROLES;
