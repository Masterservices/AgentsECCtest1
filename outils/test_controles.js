// Vérifie les contrôles de l'application sur les vraies productions du dépôt. Usage : node --test outils/test_controles.js
const test = require("node:test"), assert = require("node:assert"), fs = require("node:fs"), path = require("node:path");
const R = path.join(__dirname, ".."), W = path.join(R, "web/atelier-methodes");
const K = require(path.join(W, "controles.js")), M = require(path.join(W, "methodes.js"));
const lire = f => fs.readFileSync(path.join(R, f), "utf8"), json = f => JSON.parse(lire(f));
const defauts = l => l.filter(x => !x.ok).map(x => x.texte);

test("les plans et chapitres publiés passent le contrôle", () => {
  const d = "bibliotheque/stoicisme-moderne/";
  assert.deepEqual(defauts(K.plan(lire(d + "plan.json"))), []);
  assert.deepEqual(defauts(K.chapitre(lire(d + "chapitres_v2/ch05.md"), { mots: 3000 })), []);
});
test("un chapitre fautif est refusé pour chaque raison", () => {
  const p = "Un paragraphe répété assez long pour compter, avec suffisamment de mots pour dépasser le seuil de cent vingt caractères du contrôle.";
  assert.equal(defauts(K.chapitre(`${p}\n\n${p}\n\nSouhaitez-vous que je continue ? Un client m'a dit oui.`)).length, 5);
});
test("la derja donne le même verdict que tunisien.py", () => {
  let n = 0;
  for (const f of fs.readdirSync(path.join(R, "chansons/tunisien")).filter(x => x.endsWith(".json"))) {
    const src = json("chansons/lots/" + f).chansons;
    for (const [i, c] of Object.entries(json("chansons/tunisien/" + f).chansons)) {
      if (!Array.isArray(c.controle) || c.relu_claude) continue;
      assert.equal(defauts(K.derja(JSON.stringify(c), { origine: src[i].paroles })).length === 0, c.controle.length === 0, `${f} #${i}`); n++;
    }
  }
  assert.ok(n > 0);
});
test("les chansons du livre passent, un tempo faux est signalé", () => {
  const L = json("chansons/chansons.json").chansons.slice(0, 5);
  assert.deepEqual(defauts(K.chansons(JSON.stringify({ chansons: L }), { min: 40, max: 220 })), []);
  assert.match(defauts(K.chansons(JSON.stringify({ chansons: L }), { min: 1, max: 2 })).join(), /Tempo/);
});
test("les leçons sans défaut noté passent le contrôle", () => {
  for (const [cle, cible] of [["fr-pour-russes", "français"], ["ru-pour-francais", "russe"]])
    for (const f of fs.readdirSync(path.join(R, "cours/lecons", cle)).filter(x => /^\d\d\.json$/.test(x))) {
      const t = lire(`cours/lecons/${cle}/${f}`);
      if (!JSON.parse(t).controle.length) assert.deepEqual(defauts(K.lecon(t, { cible })), [], `${cle}/${f}`);
    }
});
test("une réponse coupée est refusée partout", () => {
  for (const k of ["plan", "chansons", "derja", "lecon", "competences", "idees", "storyboard", "animation", "fiches", "lexique", "notation", "decisions", "retouches"]) assert.ok(defauts(K[k]('{"a": [1, 2')).length, k);
});
test("compétences : motif général et voisin inconnu signalés", () => {
  const s = { id: "a", label: { fr: "a", en: "a", ar: "a", ru: "a" }, patterns: ["gestion", "bb b", "cc c"], category: "outil", related: ["zz"] };
  assert.equal(defauts(K.competences(JSON.stringify({ skills: [s] }))).length, 2);
});
test("storyboard et animation RusStudy passent ; un trou, une boucle ou un fichier coupé sont signalés", () => {
  const sb = lire("outils-video/russtudy/storyboard.json"), an = lire("outils-video/russtudy/animation.html");
  assert.deepEqual(defauts(K.storyboard(sb, { duree: 10 })), []);
  assert.deepEqual(defauts(K.animation("```html\n" + an + "```")), []);
  assert.equal(defauts(K.storyboard(sb, { duree: 12 })).length, 1);
  assert.equal(defauts(K.animation(an.replace("window.renderAt(0);", "requestAnimationFrame(renderAt);"))).length, 1);
  assert.equal(defauts(K.animation(an.slice(0, 5000))).length, 1);
});
test("les entrées du lexique passent, un mot oublié et un accent manquant sont signalés", () => {
  for (const l of ["ru", "fr"]) {
    const E = json(`lexique/${l}/entrees/0011.json`).filter(e => !e.controle.length);
    assert.ok(E.length > 5);
    assert.deepEqual(defauts(K.lexique(JSON.stringify({ entrees: E }), { russe: l === "ru", demandes: E.map(e => e.lemme) })), [], l);
  }
  const e = { lemme: "говорить", mot: "говорить", api: "[x]", sens: [{ equivalents: ["parler"], exemples: [{ ru: "а", fr: "b" }] }], pieges: ["p"] };
  assert.equal(defauts(K.lexique(JSON.stringify({ entrees: [e] }), { russe: true, demandes: ["говорить", "дорога"] })).length, 2);
});
test("les retouches d'un vrai livre se placent comme avec revision.py", () => {
  const d = "bibliotheque/choeur-entrainement-sportif/", v0 = lire(d + "chapitres_v0/ch01.md");
  const pts = json(d + "revision_v1/patches_ch01.json").retouches, ver = json(d + "revision_v1/verif_ch01.json");
  const gardees = pts.map((p, i) => ({ ...p, texte: ver[i].texte_corrige || p.texte })).filter((_, i) => ver[i].accepte);
  assert.equal(K.appliquer(v0, gardees).texte.trim(), lire(d + "chapitres_v1/ch01.md").trim());
  assert.deepEqual(defauts(K.retouches(JSON.stringify({ retouches: gardees }), { origine: v0 })), []);
  assert.equal(K.appliquer("a a", [{ ancre: "a", texte: "b" }]).refus.length, 1);
  assert.equal(K.appliquer("x", [{ ancre: "x", texte: "$&$1" }]).texte, "$&$1");
});
test("le jury : les vraies notes passent et donnent le même score que jury.py et academique.py", () => {
  const { JURYS } = M;
  for (const [nom, dossier] of [["grand public", "notes"], ["académique", "notes_acad"]])
    for (const [cle] of JURYS[nom].jures) {
      const role = cle === "enseignant" ? "pedagogue_univ" : cle, n = json(`bibliotheque/outils/jury/${dossier}/${role}__zero-dechet.json`);
      assert.deepEqual(defauts(K.notation(JSON.stringify(n), JURYS[nom])), [], role);
      assert.ok(Math.abs(K.score(n, JURYS[nom].criteres) - n.score) < .011, role);
      assert.equal(defauts(K.notation(JSON.stringify({ ...n, verdict: "?", [JURYS[nom].criteres[0][0]]: 25 }), JURYS[nom])).length, 2);
    }
});
test("fiches et phrases : les règles de sécurité et de forme sont appliquées", () => {
  const bon = { code: "V-001", titre: "T", description: "d", prompt: "adult " + "word ".repeat(45), negatif: "child, minor, logo, watermark" };
  assert.deepEqual(defauts(K.fiches(JSON.stringify({ fiches: [bon] }), { nombre: 1, humain: true })), []);
  assert.equal(defauts(K.fiches(JSON.stringify({ fiches: [{ ...bon, prompt: "young woman in Gucci", negatif: "blur" }] }), { nombre: 1, humain: true })).length, 5);
  assert.deepEqual(defauts(K.phrases("куда ты идёшь\nгде остановка", { langue: "russe", nombre: 2 })), []);
  assert.equal(defauts(K.phrases("1. bonjour\nкуда ты идёшь", { langue: "russe", nombre: 2 })).length, 2);
});
test("chaque méthode est complète et ses sources existent", () => {
  for (const m of M) {
    m.source.forEach(f => assert.ok(fs.existsSync(path.join(R, f)), f));
    const v = Object.fromEntries(m.champs.map(c => [c.cle, c.defaut || "Un texte."])), plan = lire("bibliotheque/stoicisme-moderne/plan.json");
    const idees = '{"idees":[{"titre":"T","these":"x","axes":["y"],"innovation":"i","limite":"l"}]}';
    const avis = '{"verdict":"reviser","forces":"f","faiblesses":"g","revisions":["r"]}';
    const s = k => ({ plan, idees, choix: "T", a: "{}", decisions: '{"decisions":[{"id":"R1","decision":"appliquer","consigne":"c"}]}',
      retouches: '{"retouches":[{"id":"R1","type":"remplacer","ancre":"Un texte.","texte":"Mieux."}]}' }[k] ?? (k.startsWith("notation:") ? avis : "texte"));
    assert.ok(m.groupe && typeof (m.serie.commande.call ? m.serie.commande(v) : m.serie.commande) === "string");
    for (const e of m.etapes) {
      if (e.pret) assert.ok(e.pret(s, v), `${m.cle}/${e.cle}`);
      for (const p of e.pieces ? e.pieces(s, v) : [{}]) if (e.prompt || e.texte)
        assert.doesNotMatch((e.prompt || e.texte)(v, s, p.cle), /undefined|NaN|\[object/, `${m.cle}/${e.cle}/${p.cle}`);
    }
    if (m.cle === "jury") assert.equal(m.fichier(v, s).t, "Mieux.");
  }
});
