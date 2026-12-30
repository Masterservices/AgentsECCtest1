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
  return { lireJSON, mots, plan, chapitre, rectification, chansons, derja, lecon, competences, idees, texte };
})();
if (typeof module !== "undefined") module.exports = CONTROLES;
