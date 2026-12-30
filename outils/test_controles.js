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
  for (const k of ["plan", "chansons", "derja", "lecon", "competences", "idees"]) assert.ok(defauts(K[k]('{"a": [1, 2')).length, k);
});
test("compétences : motif général et voisin inconnu signalés", () => {
  const s = { id: "a", label: { fr: "a", en: "a", ar: "a", ru: "a" }, patterns: ["gestion", "bb b", "cc c"], category: "outil", related: ["zz"] };
  assert.equal(defauts(K.competences(JSON.stringify({ skills: [s] }))).length, 2);
});
test("chaque méthode est complète et ses sources existent", () => {
  for (const m of M) {
    m.source.forEach(f => assert.ok(fs.existsSync(path.join(R, f)), f));
    const v = Object.fromEntries(m.champs.map(c => [c.cle, c.defaut])), plan = lire("bibliotheque/stoicisme-moderne/plan.json");
    const idees = '{"idees":[{"titre":"T","these":"x","axes":["y"],"innovation":"i","limite":"l"}]}';
    const s = k => ({ plan, idees, choix: "T", a: "{}" }[k] ?? "texte");
    for (const e of m.etapes.filter(x => x.prompt)) for (const p of e.pieces ? e.pieces(s) : [{}])
      assert.doesNotMatch(e.prompt(v, s, p.cle), /undefined|NaN|\[object/, `${m.cle}/${e.cle}/${p.cle}`);
  }
});
