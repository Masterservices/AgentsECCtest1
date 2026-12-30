// Vérification du noyau dans Node : node test-noyau.js (dans le dossier de sim-core.js)
const C = require('./sim-core.js');
const cas = [['Pilote 80/80 convexe', 40, 40, 'convexe', 'convexe'], ['Variante A 80/100', 40, 50, 'convexe', 'convexe'],
  ['Variante B convexe/concave', 40, 40, 'convexe', 'concave'], ['Témoin rectangles', 40, 40, 'plat', 'plat']];
const base = { iters: 12, ks: 0.9, kb: 0.05, sideK: 1, grav: 0 };
const pct = (x) => (x * 100).toFixed(0) + ' %';
for (const [nom, rA, rB, pA, pB] of cas) {
  const S = C.build({ rA, rB, profA: pA, profB: pB, h: 120 });
  C.startPose(S);
  for (let i = 0; i < 400; i++) C.step(S, { ...base, press: i < 150 ? 0.05 : 0.3, arcK: Math.min(1, 0.03 + i / 150) });
  const repos = C.mesures(S);
  for (let i = 0; i < 400; i++) C.step(S, { ...base, arcK: 1, press: 0.1, liaison: true, phi: 0, sens: 'exterieur', rCorps: 10 });
  const ligne = [nom, 'repos : tension max ' + pct(repos.tmax)];
  for (const deg of [45, 90]) {
    for (let i = 0; i < 500; i++) C.step(S, { ...base, arcK: 1, press: 0.1, liaison: true, phi: deg * Math.PI / 180, sens: 'exterieur', rCorps: 10 });
    const m = C.mesures(S);
    ligne.push(deg + '° : tension max ' + pct(m.tmax) + ', tissu tendu ' + pct(m.tendu) + ', plis ' + pct(m.exces));
  }
  console.log(ligne.join(' | '));
}
