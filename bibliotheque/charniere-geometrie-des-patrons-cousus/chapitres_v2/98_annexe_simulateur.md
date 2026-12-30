# Annexe : simulateur 3D des patrons cousus

Cette annexe donne le code complet d'un simulateur qui reproduit, en trois dimensions, l'expérience centrale de ce livre : deux pièces « demi-cercle + rectangle », cousues sur l'arc, pliées sur leur axe de symétrie, fermées, rembourrées, puis montées sur une liaison pivot. Le code a été exécuté et vérifié avant impression ; les résultats donnés plus bas sont ceux qu'il produit.

## Mode d'emploi

1. Créez un dossier vide sur votre ordinateur.
2. Recopiez les deux premiers fichiers ci-dessous dans ce dossier, sous les noms exacts sim-core.js et simulateur.html.
3. Ouvrez simulateur.html dans un navigateur récent. La page charge la bibliothèque Three.js depuis Internet : la connexion doit être active.
4. Faites défiler les sept étapes avec les boutons. Les quatre expériences (pilote, variante A, variante B, témoin) se chargent d'un clic ; chaque réglage du patron reconstruit les pièces.

Le troisième fichier, test-noyau.js, est facultatif : avec Node.js installé, la commande node test-noyau.js, lancée dans le même dossier, recalcule les mesures du tableau ci-dessous sans ouvrir de navigateur.

Dans les listings, une ligne qui commence par le signe ↳ est la suite de la ligne précédente, coupée pour tenir dans la page : recollez-la au bout de la ligne précédente, sans retour à la ligne et sans le signe ↳.

## Ce que le simulateur calcule

Le tissu est représenté par des particules reliées par des contraintes de distance (méthode dite de dynamique basée sur les positions). Les contraintes du maillage gardent la longueur du tissu ; des contraintes plus faibles, entre points éloignés de deux pas, donnent sa raideur en flexion. Une couture est une contrainte de longueur nulle entre deux points. Le rembourrage est une pression perpendiculaire au tissu. La tige et sa mousse sont deux cylindres à bouts arrondis ; chaque point du tissu reste du côté de la tige que lui donne sa position dans le tube, ce qui empêche le tissu de la traverser.

Deux mesures sont colorées sur le tissu. La tension compare la longueur actuelle de chaque maille à sa longueur au repos : au-delà de 4 %, le tissu passe au jaune puis au rouge ; c'est la zone où il risque de se déchirer ou de déformer la couture. L'excès de tissu compare la distance entre deux points éloignés de deux mailles à leur distance à plat : en dessous de 85 %, le tissu a dû se plier ; il passe au violet.

Limites : le tissu ne se heurte pas à lui-même, l'épaisseur du tissu et la marge de couture ne sont pas représentées, et les raideurs sont des valeurs de démonstration, non mesurées sur une toile réelle. Le simulateur sert à comparer des patrons entre eux, pas à remplacer un essai sur toile.

## Résultats obtenus avec ce code

Conditions : demi-cercles de diamètre 80 ou 100 mm, rectangles de 120 mm, tige et mousse de 20 mm de diamètre au total, poche placée à l'extérieur du pli. « Tissu tendu » est la part des points dont la tension dépasse 4 % ; « plis » est la part des points en excès.

| Expérience | Repos : tension max | 90° : tension max | 90° : tissu tendu | 90° : plis |
|---|---|---|---|---|
| Pilote 80/80, convexe + convexe | 17 % | 34 % | 21 % | 15 % |
| Variante A 80/100, convexe + convexe | 55 % | 45 % | 26 % | 15 % |
| Variante B, convexe + concave | 8 % | 31 % | 43 % | 6 % |
| Témoin, deux rectangles | 1 % | 29 % | 30 % | 7 % |

Lecture. L'assemblage pilote ne donne pas un doigt de gant fermé : il donne un manchon ouvert aux deux bouts, avec une poche d'un seul côté, face au sommet des demi-cercles. Cette poche ajoute environ 80 mm de tissu sur un seul côté, si bien qu'au repos le manchon se coude fortement. Monté sur un pivot avec la poche à l'extérieur du pli, c'est l'assemblage qui garde le moins de tissu tendu à 90° (21 % contre 30 % pour le tube droit), au prix de plis côté intérieur. La variante B (convexe contre concave) se referme en tube droit dont la couture est courbe : elle est la plus nette au repos mais la plus tendue en flexion (43 % du tissu au-delà de 4 %). La variante A, avec deux arcs de longueurs différentes (environ 126 et 157 mm), oblige la couture à résorber 31 mm d'écart : la tension est déjà forte au repos, ce qui correspond, sur un vrai tissu, à des fronces à répartir le long de l'arc.

Vérification d'aisance : un tube taillé dans une largeur de 80 mm a un tour de 80 mm, donc un diamètre d'environ 25,5 mm (80 divisé par 3,14). Une tige de 30 mm couverte de 8 mm de mousse a un diamètre de 46 mm : il faut un tour d'au moins 46 × 3,14, soit environ 145 mm. Le simulateur affiche cette aisance et prévient quand le patron est trop étroit.

## Fichier 1 : sim-core.js (le noyau physique)

```javascript
/* Simulateur de patrons cousus — noyau physique.
   Méthode : dynamique basée sur les positions (particules + contraintes de distance).
   Unités : millimètres. Aucune dépendance : fonctionne dans un navigateur et dans Node. */
var SimCore = (function () {
  'use strict';

  // Bord haut d'une pièce : demi-cercle convexe, concave, ou bord droit.
  function ytop(x, r, prof) {
    var s = Math.sqrt(Math.max(0, r * r - x * x));
    return prof === 'concave' ? -s : prof === 'plat' ? 0 : s;
  }

  // Une pièce = rectangle de largeur 2r et de longueur h, prolongé par son bord haut.
  // Maillage en colonnes : la colonne i va du bas (y = -h) au bord haut.
  function piece(r, h, prof, nx, ny) {
    var flat = [], tris = [], i, j;
    for (i = 0; i < nx; i++) {
      var x = -r + 2 * r * i / (nx - 1), yt = ytop(x, r, prof);
      for (j = 0; j < ny; j++) flat.push([x, -h + (yt + h) * j / (ny - 1)]);
    }
    for (i = 0; i < nx - 1; i++) for (j = 0; j < ny - 1; j++) {
      var a = i * ny + j, b = (i + 1) * ny + j;
      tris.push(a, b, b + 1, a, b + 1, a + 1);
    }
    return { r: r, w: 2 * r, h: h, prof: prof, flat: flat, tris: tris };
  }

  function build(p) {
    var sp = p.pas || 5, rmax = Math.max(p.rA, p.rB);
    var nx = Math.max(9, Math.round(2 * rmax / sp) + 1);
    var ny = Math.max(9, Math.round((p.h + rmax) / sp) + 1);
    var A = piece(p.rA, p.h, p.profA, nx, ny), B = piece(p.rB, p.h, p.profB, nx, ny);
    var nA = nx * ny, n = 2 * nA;
    var S = { p: p, A: A, B: B, nx: nx, ny: ny, nA: nA, n: n,
      pos: new Float64Array(3 * n), prev: new Float64Array(3 * n), inv: new Float64Array(n).fill(1),
      ca: [], cb: [], cr: [], ck: [], arc: [], side: [], endA: [], endB: [], pin0: null, phi: 0 };
    function cons(P, o) {
      function id(i, j) { return o + i * ny + j; }
      function add(a, b, kind) {
        var fa = P.flat[a - o], fb = P.flat[b - o];
        S.ca.push(a); S.cb.push(b); S.ck.push(kind);
        S.cr.push(Math.hypot(fa[0] - fb[0], fa[1] - fb[1]));
      }
      for (var i = 0; i < nx; i++) for (var j = 0; j < ny; j++) {
        if (i + 1 < nx) add(id(i, j), id(i + 1, j), 0);
        if (j + 1 < ny) add(id(i, j), id(i, j + 1), 0);
        if (i + 1 < nx && j + 1 < ny) { add(id(i, j), id(i + 1, j + 1), 0); add(id(i + 1, j), id(i, j + 1), 0); }
        if (i + 2 < nx) add(id(i, j), id(i + 2, j), 1);   // flexion
        if (j + 2 < ny) add(id(i, j), id(i, j + 2), 1);
      }
      for (j = 0; j < ny; j++) S.side.push([id(0, j), id(nx - 1, j)]);   // couture finale
    }
    cons(A, 0); cons(B, nA);
    for (var i = 0; i < nx; i++) {
      S.arc.push([i * ny + ny - 1, nA + i * ny + ny - 1]);   // couture des bords hauts
      S.endA.push(i * ny); S.endB.push(nA + i * ny);         // bouts ouverts des tubes
    }
    // angle de chaque point autour de l'axe du tube : il garde son côté de la tige
    S.th = Float64Array.from(A.flat.concat(B.flat).map(function (q, k) {
      var P = k < nA ? A : B; return 2 * Math.PI * (q[0] + P.r) / P.w;
    }));
    S.tri = Int32Array.from(A.tris.concat(B.tris.map(function (q) { return q + nA; })));
    S.ntA = A.tris.length / 3;
    ['ca', 'cb', 'ck'].forEach(function (k) { S[k] = Int32Array.from(S[k]); });
    S.cr = Float64Array.from(S.cr);
    return S;
  }

  // ---- Poses (étapes 1 à 4, sans physique) ----
  function eachP(S, f) {
    for (var k = 0; k < S.n; k++) {
      var b = k >= S.nA, P = b ? S.B : S.A, q = P.flat[b ? k - S.nA : k];
      var v = f(q[0], q[1], b, P);
      S.pos[3 * k] = v[0]; S.pos[3 * k + 1] = v[1]; S.pos[3 * k + 2] = v[2];
    }
  }
  function flatPose(S) { eachP(S, function (x, y, b) { return b ? [x + S.p.rA + S.p.rB + 12, y, 0] : [x, y, 0]; }); }
  function openPose(S, a) {   // a = 0 : superposées ; a = PI : pièce B ouverte autour de l'arc
    eachP(S, function (x, y, b) { return b ? [x, y * Math.cos(a), 1.5 + y * Math.sin(a)] : [x, y, 0]; });
  }
  // Pose de départ de la physique : chaque pièce roulée en tube (axe y),
  // les demi-cercles convexes écartés en collerette pour former la poche.
  function tubePose(S) {
    eachP(S, function (x, y, b, P) {
      var other = b ? S.A : S.B, R = P.w / (2 * Math.PI), th = 2 * Math.PI * (x + P.r) / P.w;
      var rad = R, ax = y;
      if (y > 0 && other.prof !== 'concave') { rad = R + 0.87 * y; ax = -0.5 * y; }
      return [rad * Math.sin(th), (b ? -1 : 1) * ax, rad * Math.cos(th)];
    });
  }
  function startPose(S) { tubePose(S); S.prev.set(S.pos); S.inv.fill(1); S.pin0 = null; S.phi = 0; }

  // ---- Liaison pivot : deux segments (avant-bras / bras), rotation phi autour du pivot (0,0,0) ----
  function rot(v, phi, sens) {
    var c = Math.cos(phi), s = Math.sin(phi), x = v[0], y = v[1], z = v[2];
    if (sens === 'cote') return [x * c - y * s, x * s + y * c, z];
    if (sens === 'interieur') s = -s;
    return [x, y * c - z * s, y * s + z * c];   // 'exterieur' : la poche (côté -z) est à l'extérieur du pli
  }
  function nearestOnSeg(px, py, pz, a, b) {
    var dx = b[0] - a[0], dy = b[1] - a[1], dz = b[2] - a[2];
    var t = ((px - a[0]) * dx + (py - a[1]) * dy + (pz - a[2]) * dz) / (dx * dx + dy * dy + dz * dz);
    var tc = Math.max(0, Math.min(1, t));
    return [a[0] + tc * dx, a[1] + tc * dy, a[2] + tc * dz, t];
  }

  // o : {iters, ks, kb, press, grav, arcK, sideK, liaison, phi, sens, rCorps}
  function step(S, o) {
    var P = S.pos, Q = S.prev, inv = S.inv, n = S.n, k, it, L = S.p.h + 15;
    var segs = [[[0, -L, 0], [0, 0, 0]], [[0, 0, 0], o.liaison ? rot([0, L, 0], S.phi, o.sens) : [0, L, 0]]];
    if (o.liaison) {
      if (!S.pin0) {   // on enfile le manchon : ses deux bouts glissent jusqu'à leur place sur la tige
        var garde = P.slice(); tubePose(S);
        S.pin0 = {}; S.pinDe = {}; S.pinT = 0; S.phi = 0;
        S.endA.concat(S.endB).forEach(function (q) {
          S.pin0[q] = [P[3 * q], P[3 * q + 1], P[3 * q + 2]];
          S.pinDe[q] = [garde[3 * q], garde[3 * q + 1], garde[3 * q + 2]]; inv[q] = 0;
        });
        P.set(garde);
      }
      S.pinT = Math.min(1, S.pinT + 1 / 150);
      if (S.pinT >= 1) S.phi += Math.max(-0.006, Math.min(0.006, o.phi - S.phi));   // rotation progressive
    } else if (S.pin0) { S.pin0 = null; inv.fill(1); S.phi = 0; }
    var F = o.press ? pression(S) : null;
    for (k = 0; k < n; k++) {
      var i3 = 3 * k, x = P[i3], y = P[i3 + 1], z = P[i3 + 2];
      if (inv[k] === 0) {
        var p0 = S.pin0[k], de = S.pinDe[k], e = S.pinT;
        p0 = [de[0] + (p0[0] - de[0]) * e, de[1] + (p0[1] - de[1]) * e, de[2] + (p0[2] - de[2]) * e];
        var v = S.endB.indexOf(k) >= 0 ? rot(p0, S.phi, o.sens) : p0;
        P[i3] = Q[i3] = v[0]; P[i3 + 1] = Q[i3 + 1] = v[1]; P[i3 + 2] = Q[i3 + 2] = v[2];
        continue;
      }
      var vx = (x - Q[i3]) * 0.96, vy = (y - Q[i3 + 1]) * 0.96, vz = (z - Q[i3 + 2]) * 0.96;
      Q[i3] = x; Q[i3 + 1] = y; Q[i3 + 2] = z;
      var ax = 0, ay = 0, az = -(o.grav || 0);   // gravité vers -z (le tapis est le plan z = 0)
      if (F) { ax += o.press * F[i3] / 25; ay += o.press * F[i3 + 1] / 25; az += o.press * F[i3 + 2] / 25; }
      P[i3] = x + vx + ax; P[i3 + 1] = y + vy + ay; P[i3 + 2] = z + vz + az;
    }
    var ca = S.ca, cb = S.cb, cr = S.cr, ck = S.ck, m = ca.length;
    for (it = 0; it < o.iters; it++) {
      for (k = 0; k < m; k++) {
        var a = ca[k], b = cb[k], wa = inv[a], wb = inv[b], w = wa + wb;
        if (w === 0) continue;
        var a3 = 3 * a, b3 = 3 * b, ex = P[b3] - P[a3], ey = P[b3 + 1] - P[a3 + 1], ez = P[b3 + 2] - P[a3 + 2];
        var dd = Math.sqrt(ex * ex + ey * ey + ez * ez);
        if (dd < 1e-9) continue;
        var s = (ck[k] ? o.kb : o.ks) * (dd - cr[k]) / (dd * w);
        P[a3] += ex * s * wa; P[a3 + 1] += ey * s * wa; P[a3 + 2] += ez * s * wa;
        P[b3] -= ex * s * wb; P[b3 + 1] -= ey * s * wb; P[b3 + 2] -= ez * s * wb;
      }
      seam(S, S.arc, o.arcK); seam(S, S.side, o.sideK);
      if (o.liaison && o.rCorps > 0) collide(S, segs, o.rCorps, o.phi === undefined ? 0 : S.phi, o.sens);
    }
    if (!o.liaison) recaler(S);
  }
  // Rembourrage : pression le long de la normale de chaque triangle (force nette nulle sur une surface fermée).
  function pression(S) {
    var P = S.pos, T = S.tri, F = new Float64Array(3 * S.n);
    for (var t = 0; t < T.length / 3; t++) {
      var a = 3 * T[3 * t], b = 3 * T[3 * t + 1], c = 3 * T[3 * t + 2], sg = t < S.ntA ? 1 : -1;
      var ux = P[b] - P[a], uy = P[b + 1] - P[a + 1], uz = P[b + 2] - P[a + 2];
      var vx = P[c] - P[a], vy = P[c + 1] - P[a + 1], vz = P[c + 2] - P[a + 2];
      var nx = sg * (uy * vz - uz * vy) / 6, ny = sg * (uz * vx - ux * vz) / 6, nz = sg * (ux * vy - uy * vx) / 6;
      [a, b, c].forEach(function (q) { F[q] += nx; F[q + 1] += ny; F[q + 2] += nz; });
    }
    return F;
  }
  function centre(S, ids) {
    var c = [0, 0, 0];
    ids.forEach(function (q) { for (var i = 0; i < 3; i++) c[i] += S.pos[3 * q + i] / ids.length; });
    return c;
  }
  // Repère fixe : milieu de la couture de l'arc à l'origine, axe des tubes (bout A -> bout B) selon +y.
  function recaler(S) {
    var cs = centre(S, S.arc.map(function (q) { return q[0]; })), ca = centre(S, S.endA), cb = centre(S, S.endB);
    var d = [cb[0] - ca[0], cb[1] - ca[1], cb[2] - ca[2]], L = Math.hypot(d[0], d[1], d[2]) || 1;
    d = [d[0] / L, d[1] / L, d[2] / L];
    var ax = [d[2], 0, -d[0]], sn = Math.hypot(ax[0], ax[2]), cs2 = d[1];   // axe = d x y
    var ang = Math.atan2(sn, cs2);
    if (sn > 1e-9) { ax = [ax[0] / sn, 0, ax[2] / sn]; }
    var c = Math.cos(ang), s = Math.sin(ang);
    [S.pos, S.prev].forEach(function (A) {
      for (var k = 0; k < S.n; k++) {
        var x = A[3 * k] - cs[0], y = A[3 * k + 1] - cs[1], z = A[3 * k + 2] - cs[2];
        if (sn > 1e-9) {   // rotation de Rodrigues autour de ax
          var dot = ax[0] * x + ax[2] * z, cx = ax[1] * z - ax[2] * y, cy = ax[2] * x - ax[0] * z, cz = ax[0] * y - ax[1] * x;
          var nx = x * c + cx * s + ax[0] * dot * (1 - c), ny = y * c + cy * s, nz = z * c + cz * s + ax[2] * dot * (1 - c);
          x = nx; y = ny; z = nz;
        }
        A[3 * k] = x; A[3 * k + 1] = y; A[3 * k + 2] = z;
      }
    });
  }
  function seam(S, pairs, f) {   // f = serrage de la couture, de 0 (lâche) à 1 (points joints)
    var P = S.pos, inv = S.inv;
    if (!(f > 0)) return;
    for (var q = 0; q < pairs.length; q++) {
      var a = pairs[q][0], b = pairs[q][1], w = inv[a] + inv[b];
      if (w === 0) continue;
      for (var c = 0; c < 3; c++) {
        var d = P[3 * b + c] - P[3 * a + c];
        P[3 * a + c] += f * d * inv[a] / w; P[3 * b + c] -= f * d * inv[b] / w;
      }
    }
  }
  // Tige + mousse = deux capsules de rayon R. Chaque point est repoussé du côté que lui donne
  // son angle dans le tube : le tissu ne peut pas traverser la tige.
  function collide(S, segs, R, phi, sens) {
    var P = S.pos;
    for (var k = 0; k < S.n; k++) {
      if (S.inv[k] === 0) continue;
      var ul = [Math.sin(S.th[k]), 0, Math.cos(S.th[k])];
      for (var g = 0; g < 2; g++) {
        var u = g ? rot(ul, phi, sens) : ul;
        var i3 = 3 * k, c = nearestOnSeg(P[i3], P[i3 + 1], P[i3 + 2], segs[g][0], segs[g][1]);
        if (c[3] <= 0 || c[3] >= 1) continue;   // hors de ce segment
        var dx = P[i3] - c[0], dy = P[i3 + 1] - c[1], dz = P[i3 + 2] - c[2];
        if (Math.hypot(dx, dy, dz) >= R) continue;
        var sd = dx * u[0] + dy * u[1] + dz * u[2];
        if (sd < R) { P[i3] += u[0] * (R - sd); P[i3 + 1] += u[1] * (R - sd); P[i3 + 2] += u[2] * (R - sd); }
      }
      var j3 = 3 * k, r = Math.hypot(P[j3], P[j3 + 1], P[j3 + 2]);   // sphère du pivot
      if (r < R && r > 1e-9) { P[j3] *= R / r; P[j3 + 1] *= R / r; P[j3 + 2] *= R / r; }
    }
  }

  // ---- Mesures : tension (risque de déchirure) et excès de tissu (plis) ----
  function mesures(S) {
    var P = S.pos, n = S.n, t = new Float64Array(n), e = new Float64Array(n).fill(1), k;
    for (k = 0; k < S.ca.length; k++) {
      var a = S.ca[k], b = S.cb[k];
      var d = Math.hypot(P[3 * b] - P[3 * a], P[3 * b + 1] - P[3 * a + 1], P[3 * b + 2] - P[3 * a + 2]) / S.cr[k];
      if (S.ck[k] === 0) { t[a] = Math.max(t[a], d - 1); t[b] = Math.max(t[b], d - 1); }
      else { e[a] = Math.min(e[a], d); e[b] = Math.min(e[b], d); }
    }
    var tmax = 0, nt = 0, ne = 0, gap = 0;
    for (k = 0; k < n; k++) { tmax = Math.max(tmax, t[k]); if (t[k] > 0.04) nt++; if (e[k] < 0.85) ne++; }
    S.arc.concat(S.side).forEach(function (q) {
      var a = 3 * q[0], b = 3 * q[1];
      gap = Math.max(gap, Math.hypot(P[b] - P[a], P[b + 1] - P[a + 1], P[b + 2] - P[a + 2]));
    });
    return { t: t, e: e, tmax: tmax, tendu: nt / n, exces: ne / n, ecart: gap };
  }

  return { build: build, flatPose: flatPose, openPose: openPose, startPose: startPose, step: step,
    mesures: mesures, rot: rot };
})();
if (typeof module !== 'undefined') module.exports = SimCore;
```

## Fichier 2 : simulateur.html (la scène 3D et les réglages)

```html
<!doctype html>
<html lang="fr">
<head>
<meta charset="utf-8">
<meta name="viewport" content="width=device-width,initial-scale=1">
<title>Simulateur de patrons cousus</title>
<meta name="claude:viewport-fit-sides" content="cover">
<link rel="preconnect" href="https://fonts.googleapis.com">
<link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
<link rel="stylesheet" href="https://fonts.googleapis.com/css2?family=Hanken+Grotesk:wght@400;500;600;700&display=swap">
<style>
/* VOICE work : un banc d'essai d'atelier, précis et calme
   IDEA le tapis de coupe vert quadrillé sur lequel on découpe et assemble les pièces
   PICTURE la scène 3D : les deux pièces, leurs coutures rouges, puis le manchon sur la liaison
   COLOUR tapis vert #2c5a46, papier blanc, pièce A bleue, pièce B orange, couture rouge
   TYPE Hanken Grotesk partout
   LAYOUT laptop : scène à gauche, panneau de réglages à droite ; téléphone : scène en haut, réglages dessous */
:root{color-scheme:light dark;--bg:light-dark(#ffffff,#14171a);--ink:light-dark(#15191d,#e8ecef);--muted:light-dark(#56606a,#9aa5ae);--line:light-dark(#dde2e6,#2a3036);--panel:light-dark(#f5f7f8,#1b1f23);--mat:#2c5a46;--a:#2f6db5;--b:#e0892b;--seam:#c62828;--hot:#ff3d00;--warm:#ffc400;--plis:#6a4bc4;--accent:light-dark(#2c5a46,#7cc4a4)}
:root[data-theme=light]{color-scheme:light}:root[data-theme=dark]{color-scheme:dark}
*{box-sizing:border-box;min-width:0}
html,body{height:100%}
body{margin:0;background:var(--bg);color:var(--ink);font:15px/1.5 "Hanken Grotesk",system-ui,sans-serif;overflow-x:clip}
.app{display:grid;grid-template-columns:minmax(0,1fr) 380px;height:100%}
.scene{position:relative;background:var(--mat);min-height:300px}
.scene canvas{position:absolute;inset:0;width:100%;height:100%;display:block;touch-action:none}
.cartouche{position:absolute;left:14px;bottom:12px;right:14px;color:#e9f3ee;font-size:13px;display:flex;gap:6px 16px;flex-wrap:wrap;pointer-events:none}
.cartouche b{font-weight:600}
.etape-titre{position:absolute;left:14px;top:12px;right:14px;color:#fff;font-weight:600;font-size:clamp(18px,2.2vw,24px);letter-spacing:-.01em;pointer-events:none}
.panneau{overflow-y:auto;border-left:1px solid var(--line);padding:22px max(18px,env(safe-area-inset-right,0px)) 28px 20px;display:grid;gap:18px;align-content:start}
h1{margin:0;font-size:30px;line-height:1.05;letter-spacing:-.02em;font-weight:700}
.intro{margin:6px 0 0;color:var(--muted)}
h2{margin:0 0 8px;font-size:15px;font-weight:700}
.etapes{display:grid;grid-template-columns:repeat(7,minmax(0,1fr));gap:4px}
.etapes button{height:40px;font-weight:600}
.legende-etape{margin:10px 0 0;min-height:4.5em}
.nav{display:flex;gap:8px;margin-top:8px}
.nav button{flex:1;height:40px}
button{font:inherit;font-size:14px;color:var(--ink);background:var(--panel);border:1px solid var(--line);border-radius:6px;cursor:pointer;padding:0 10px}
button:hover{border-color:var(--accent)}
button:focus-visible,select:focus-visible,input:focus-visible{outline:2px solid var(--accent);outline-offset:2px}
button[aria-pressed=true]{background:var(--accent);color:var(--bg);border-color:var(--accent)}
.presets{display:grid;grid-template-columns:1fr 1fr;gap:6px}
.presets button{min-height:40px;text-align:left;padding:6px 10px;line-height:1.25}
.reglage{display:grid;grid-template-columns:minmax(0,1fr) auto;gap:2px 10px;align-items:center;margin-bottom:8px}
.reglage label{font-size:14px}
.reglage output{font-variant-numeric:tabular-nums;font-weight:600;white-space:nowrap}
.reglage input[type=range]{grid-column:1/-1;width:100%;accent-color:var(--accent);height:28px}
.duo{display:grid;grid-template-columns:1fr 1fr;gap:10px}
select{font:inherit;font-size:16px;color:var(--ink);background:var(--bg);border:1px solid var(--line);border-radius:6px;height:40px;padding:0 8px;width:100%}
.case{display:flex;gap:8px;align-items:center;font-size:14px;margin-top:4px}
.mesures{display:grid;grid-template-columns:repeat(2,minmax(0,1fr));gap:10px 14px}
.mesures div{border-top:1px solid var(--line);padding-top:6px}
.mesures span{display:block;font-size:13px;color:var(--muted)}
.mesures b{font-size:22px;font-variant-numeric:tabular-nums;letter-spacing:-.01em}
.alerte{margin:8px 0 0;font-size:14px;color:light-dark(#a3261b,#ff8a7a)}
.legende{display:grid;gap:6px;font-size:14px}
.legende i{display:inline-block;width:14px;height:14px;border-radius:3px;vertical-align:-2px;margin-right:8px}
.note{font-size:13px;color:var(--muted);margin:0}
@media(max-width:820px){.app{grid-template-columns:1fr;grid-template-rows:56svh auto;height:auto}.panneau{border-left:0;padding-left:max(16px,env(safe-area-inset-left,0px));padding-right:max(16px,env(safe-area-inset-right,0px))}html,body{height:auto}}
</style>

</head>
<body>
<div class="app">
  <div class="scene" id="scene">
    <div class="etape-titre" id="etTitre">1 · Patrons à plat</div>
    <div class="cartouche"><span>Carreau du tapis : <b>10 mm</b></span><span>Glisser : tourner · molette ou pincer : zoom</span></div>
  </div>
  <aside class="panneau">
    <header>
      <h1>Patrons cousus en 3D</h1>
      <p class="intro">Deux pièces « demi-cercle + rectangle » : couture de l'arc, pliage sur l'axe, couture finale, rembourrage, puis montage sur une liaison pivot.</p>
    </header>
    <section>
      <h2>Étapes</h2>
      <div class="etapes" id="etapes"></div>
      <p class="legende-etape" id="etTexte"></p>
      <div class="nav"><button id="prec">Précédente</button><button id="rejouer">Rejouer</button><button id="suiv">Suivante</button></div>
    </section>
    <section>
      <h2>Expériences</h2>
      <div class="presets" id="presets"></div>
    </section>
    <section>
      <h2>Patron</h2>
      <div class="duo">
        <div><div class="reglage"><label for="dA">Diamètre A</label><output id="dAo"></output><input id="dA" type="range" min="40" max="120" step="2" value="80"></div>
          <select id="profA" aria-label="Profil de A"><option value="convexe">A convexe</option><option value="concave">A concave</option><option value="plat">A droit</option></select></div>
        <div><div class="reglage"><label for="dB">Diamètre B</label><output id="dBo"></output><input id="dB" type="range" min="40" max="120" step="2" value="80"></div>
          <select id="profB" aria-label="Profil de B"><option value="convexe">B convexe</option><option value="concave">B concave</option><option value="plat">B droit</option></select></div>
      </div>
      <div class="reglage" style="margin-top:10px"><label for="L">Longueur du rectangle</label><output id="Lo"></output><input id="L" type="range" min="60" max="160" step="5" value="120"></div>
    </section>
    <section>
      <h2>Liaison pivot (étape 7)</h2>
      <div class="reglage"><label for="phi">Angle du pivot</label><output id="phio"></output><input id="phi" type="range" min="0" max="120" step="1" value="0"></div>
      <select id="sens" aria-label="Position de la poche"><option value="exterieur">Poche à l'extérieur du pli</option><option value="interieur">Poche à l'intérieur du pli</option><option value="cote">Poche sur le côté du pli</option></select>
      <div class="duo" style="margin-top:10px">
        <div class="reglage"><label for="tige">Tige</label><output id="tigeo"></output><input id="tige" type="range" min="6" max="40" step="1" value="18"></div>
        <div class="reglage"><label for="mousse">Mousse</label><output id="mousseo"></output><input id="mousse" type="range" min="0" max="10" step="0.5" value="2"></div>
      </div>
      <button id="animer" style="width:100%;height:40px">Plier de 0 à 90°, puis revenir</button>
      <label class="case"><input type="checkbox" id="grav"> Gravité</label>
    </section>
    <section>
      <h2>Mesures</h2>
      <div class="mesures">
        <div><span>Tension maximale</span><b id="mT">–</b></div>
        <div><span>Tissu tendu (&gt; 4 %)</span><b id="mTendu">–</b></div>
        <div><span>Tissu en excès (plis)</span><b id="mExces">–</b></div>
        <div><span>Écart des coutures</span><b id="mEcart">–</b></div>
        <div><span>Aisance tube A</span><b id="mAisA">–</b></div>
        <div><span>Aisance tube B</span><b id="mAisB">–</b></div>
      </div>
      <p class="alerte" id="alerte" hidden></p>
    </section>
    <section class="legende">
      <h2>Couleurs</h2>
      <span><i style="background:var(--a)"></i>Pièce A</span>
      <span><i style="background:var(--b)"></i>Pièce B</span>
      <span><i style="background:var(--seam)"></i>Couture</span>
      <span><i style="background:linear-gradient(90deg,var(--warm),var(--hot))"></i>Tissu tendu, de 4 % à 10 % et plus</span>
      <span><i style="background:var(--plis)"></i>Tissu en excès : il fait des plis</span>
    </section>
    <p class="note">Simulation simplifiée : particules et contraintes de distance, sans collision du tissu avec lui-même. Elle montre des tendances et permet de comparer des patrons ; elle ne remplace pas un essai sur toile.</p>
  </aside>
</div>

<script src="https://cdnjs.cloudflare.com/ajax/libs/three.js/r128/three.min.js"></script>
<script src="https://cdn.jsdelivr.net/npm/three@0.128.0/examples/js/controls/OrbitControls.js"></script>
<script src="sim-core.js"></script>
<script>
{
const ETAPES = [
  ['Patrons à plat', "Pièce A (bleue) et pièce B (orange) : un rectangle large comme le diamètre, prolongé par un demi-cercle. Le tapis est quadrillé tous les 10 mm."],
  ['Superposer', "B se pose sur A, endroit contre endroit, bords alignés."],
  ['Coudre l’arc', "La couture rouge suit l'arc d'un coin à l'autre. Les bords droits restent ouverts."],
  ['Ouvrir et plier', "B s'ouvre autour de l'arc, puis chaque pièce se plie sur son axe de symétrie jusqu'à ce que ses deux bords droits se touchent. Les traits rouges relient des points déjà cousus : à plat, ils ne peuvent pas se rejoindre."],
  ['Couture finale', "Chaque pièce est fermée en tube : bord gauche cousu sur bord droit. La physique prend le relais et rapproche tous les points cousus."],
  ['Forme au repos', "La mousse pousse le tissu vers l'extérieur. La forme obtenue au repos indique la liaison à laquelle le patron convient."],
  ['Sur la liaison', "Le manchon est enfilé sur la tige et sa mousse, ses deux bouts sont tenus, puis le pivot tourne. Jaune puis rouge : tissu tendu. Violet : tissu en excès."]];
const PRESETS = [
  ['Pilote : 80 / 80, convexe', {dA: 80, dB: 80, profA: 'convexe', profB: 'convexe'}],
  ['Variante A : 80 / 100', {dA: 80, dB: 100, profA: 'convexe', profB: 'convexe'}],
  ['Variante B : convexe / concave', {dA: 80, dB: 80, profA: 'convexe', profB: 'concave'}],
  ['Témoin : deux rectangles', {dA: 80, dB: 80, profA: 'plat', profB: 'plat'}]];
const $ = (id) => document.getElementById(id);
const css = (n) => getComputedStyle(document.documentElement).getPropertyValue(n).trim();
const col = (h) => new THREE.Color(h);
const C = { a: col(css('--a')), b: col(css('--b')), seam: col(css('--seam')), hot: col(css('--hot')), warm: col(css('--warm')), plis: col(css('--plis')) };
const PHYS = { iters: 12, ks: 0.9, kb: 0.05, arcK: 1 };
let etape = 0, t = 0, S = null, anim = 0, frame = 0;

// ---- scène ----
const hote = $('scene');
const renderer = new THREE.WebGLRenderer({ antialias: true });
renderer.setPixelRatio(Math.min(2, devicePixelRatio));
hote.prepend(renderer.domElement);
const scene = new THREE.Scene();
scene.background = col(css('--mat'));
const camera = new THREE.PerspectiveCamera(38, 1, 1, 5000);
camera.up.set(0, 0, 1);
const controls = new THREE.OrbitControls(camera, renderer.domElement);
controls.enableDamping = true;
scene.add(new THREE.HemisphereLight(0xffffff, 0x35584a, 0.75));
const soleil = new THREE.DirectionalLight(0xffffff, 0.8); soleil.position.set(-150, 120, 400); scene.add(soleil);
const g1 = new THREE.GridHelper(600, 60, 0x4f8a6d, 0x4f8a6d); g1.rotation.x = Math.PI / 2; g1.position.z = -1; scene.add(g1);
const g2 = new THREE.GridHelper(600, 12, 0x86c2a3, 0x86c2a3); g2.rotation.x = Math.PI / 2; g2.position.z = -0.8; scene.add(g2);
const monde = new THREE.Group(); monde.rotation.z = -Math.PI / 2; scene.add(monde);   // longueur des pièces à l'horizontale
const mat = new THREE.MeshStandardMaterial({ vertexColors: true, side: THREE.DoubleSide, roughness: 0.85, metalness: 0 });
let meshes = [], lignes = {}, corps = null;
const metal = new THREE.MeshStandardMaterial({ color: 0x9aa3ab, metalness: 0.6, roughness: 0.35 });
const mousseMat = new THREE.MeshStandardMaterial({ color: 0xd9d4c7, transparent: true, opacity: 0.35, roughness: 1 });

function params() {
  return { rA: +$('dA').value / 2, rB: +$('dB').value / 2, profA: $('profA').value, profB: $('profB').value, h: +$('L').value };
}
function reconstruire() {
  meshes.forEach((m) => { monde.remove(m); m.geometry.dispose(); });
  Object.values(lignes).forEach((l) => { monde.remove(l); l.geometry.dispose(); });
  S = SimCore.build(params());
  meshes = [S.A, S.B].map((P, b) => {
    const g = new THREE.BufferGeometry();
    g.setAttribute('position', new THREE.BufferAttribute(new Float32Array(S.nA * 3), 3));
    g.setAttribute('color', new THREE.BufferAttribute(new Float32Array(S.nA * 3), 3));
    g.setIndex(P.tris);
    const m = new THREE.Mesh(g, mat); monde.add(m); return m;
  });
  const chaine = (ids) => ids;
  const ny = S.ny, nA = S.nA;
  const def = {
    arcA: S.arc.map((q) => q[0]), arcB: S.arc.map((q) => q[1]),
    sideA0: S.side.slice(0, ny).map((q) => q[0]), sideA1: S.side.slice(0, ny).map((q) => q[1]),
    sideB0: S.side.slice(ny).map((q) => q[0]), sideB1: S.side.slice(ny).map((q) => q[1]),
  };
  lignes = {};
  for (const [k, ids] of Object.entries(def)) {
    const g = new THREE.BufferGeometry(); g.setAttribute('position', new THREE.BufferAttribute(new Float32Array(ids.length * 3), 3));
    const l = new THREE.Line(g, new THREE.LineBasicMaterial({ color: C.seam })); l.userData.ids = chaine(ids); monde.add(l); lignes[k] = l;
  }
  const g = new THREE.BufferGeometry(); g.setAttribute('position', new THREE.BufferAttribute(new Float32Array(S.arc.length * 6), 3));
  const l = new THREE.LineSegments(g, new THREE.LineBasicMaterial({ color: C.seam, transparent: true, opacity: 0.6 }));
  l.userData.paires = S.arc; monde.add(l); lignes.liens = l;
  entrer(etape, true, true);
}
function corpsLiaison() {
  if (corps) { monde.remove(corps.grp); }
  const r = +$('tige').value / 2, R = r + +$('mousse').value, L = S.p.h + 15;
  const grp = new THREE.Group();
  const cyl = (rad, m) => { const c = new THREE.Mesh(new THREE.CylinderGeometry(rad, rad, L, 28, 1, true), m); c.position.y = L / 2; return c; };
  const prox = new THREE.Group(); prox.rotation.z = Math.PI; prox.add(cyl(r, metal), cyl(R, mousseMat));
  const dist = new THREE.Group(); dist.add(cyl(r, metal), cyl(R, mousseMat));
  grp.add(prox, dist, new THREE.Mesh(new THREE.SphereGeometry(r * 1.15, 24, 16), metal));
  monde.add(grp); corps = { grp, dist };
}
function cadrer() {
  if (etape <= 3) {
    const cx = (Math.max(S.p.rA, S.p.rB) - S.p.h) / 2, cy = etape === 0 ? -(S.p.rA + S.p.rB + 12) / 2 : 0;
    controls.target.set(cx, cy, 0);
    camera.position.set(controls.target.x, controls.target.y - 60, 330 + S.p.h);
  } else if (etape === 6) {
    controls.target.set(0, 0, 110);
    camera.position.set(330, -420, 330);
  } else {
    controls.target.set(0, 0, 60);
    camera.position.set(200, -260, 260);
  }
  controls.update();
}
function entrer(e, garderVue, neuf) {
  const prec = etape; etape = e; t = 0;
  [...$('etapes').children].forEach((b, i) => b.setAttribute('aria-pressed', i === e));
  $('etTitre').textContent = (e + 1) + ' · ' + ETAPES[e][0];
  $('etTexte').textContent = ETAPES[e][1];
  if (e >= 4 && (prec < 4 || neuf)) {   // la physique démarre : pose en tubes, puis détente
    SimCore.startPose(S);
    if (e >= 5) for (let i = 0; i < 400; i++) SimCore.step(S, Object.assign(opts(), { liaison: false, press: i < 150 ? 0.05 : 0.3, arcK: Math.min(1, 0.03 + i / 150), sideK: 1 }));
  }
  if (e === 6) corpsLiaison(); else if (corps) { monde.remove(corps.grp); corps = null; }
  monde.position.z = e >= 4 ? 60 : 0;
  if (!garderVue) cadrer();
}
function opts() {
  return Object.assign({}, PHYS, {
    sideK: 1, arcK: etape === 4 ? Math.min(1, 0.03 + t / 2.5) : 1,
    press: etape === 4 ? 0.05 : etape === 5 ? 0.3 : 0.1,
    grav: $('grav').checked ? 0.004 : 0,
    liaison: etape === 6, phi: +$('phi').value * Math.PI / 180, sens: $('sens').value,
    rCorps: +$('tige').value / 2 + +$('mousse').value,
  });
}
const lisse = (x) => x * x * (3 - 2 * x);

function poser(dt) {
  t += dt;
  const e = lisse(Math.min(1, t / 1.6));
  if (etape === 0) SimCore.flatPose(S);
  else if (etape === 1) {
    SimCore.flatPose(S); const a = S.pos.slice(); SimCore.openPose(S, 0);
    for (let i = 0; i < a.length; i++) S.pos[i] = a[i] + (S.pos[i] - a[i]) * e;
  } else if (etape === 2) SimCore.openPose(S, 0);
  else if (etape === 3) {
    const e1 = lisse(Math.min(1, t / 1.4)), e2 = lisse(Math.max(0, Math.min(1, (t - 1.6) / 1.6)));
    SimCore.openPose(S, Math.PI * e1);
    if (e2 > 0) {
      const a = S.pos.slice(); SimCore.startPose(S);
      for (let i = 0; i < a.length; i++) S.pos[i] = a[i] + (S.pos[i] - a[i]) * e2;
    }
  } else {
    if (anim) {   // aller à 90°, tenir une seconde, revenir à 0° : piloté par l'angle réel de la tige
      const deg = S.phi * 180 / Math.PI;
      if (anim === 1 && deg > 89.5) { anim = 2; t = 0; }
      else if (anim === 2 && t > 1) { anim = 3; $('phi').value = 0; maj(); }
      else if (anim === 3 && deg < 0.5) anim = 0;
    }
    const o = opts(); for (let i = 0; i < 3; i++) SimCore.step(S, o);
  }
}
function dessiner() {
  const m = etape >= 4 ? SimCore.mesures(S) : null;
  meshes.forEach((me, b) => {
    const pa = me.geometry.attributes.position, ca = me.geometry.attributes.color, base = b ? C.b : C.a;
    const off = b * S.nA, c = new THREE.Color();
    for (let k = 0; k < S.nA; k++) {
      const q = off + k;
      pa.array[3 * k] = S.pos[3 * q]; pa.array[3 * k + 1] = S.pos[3 * q + 1]; pa.array[3 * k + 2] = S.pos[3 * q + 2];
      c.copy(base);
      if (m && $('carte').checked) {
        const ten = m.t[q], ex = m.e[q];
        if (ten > 0.04) { c.lerp(C.warm, 1); c.lerp(C.hot, Math.min(1, (ten - 0.04) / 0.06)); }
        else if (ex < 0.85) c.lerp(C.plis, Math.min(1, (0.85 - ex) / 0.2 + 0.4));
      }
      ca.array[3 * k] = c.r; ca.array[3 * k + 1] = c.g; ca.array[3 * k + 2] = c.b;
    }
    pa.needsUpdate = true; ca.needsUpdate = true; me.geometry.computeVertexNormals();
  });
  const vis = { arcA: etape >= 2, arcB: etape >= 3, sideA0: etape >= 4, sideA1: etape >= 4, sideB0: etape >= 4, sideB1: etape >= 4 };
  for (const [k, l] of Object.entries(lignes)) {
    if (k === 'liens') continue;
    const ids = l.userData.ids, a = l.geometry.attributes.position;
    ids.forEach((q, i) => { a.array[3 * i] = S.pos[3 * q]; a.array[3 * i + 1] = S.pos[3 * q + 1]; a.array[3 * i + 2] = S.pos[3 * q + 2] + (etape <= 2 ? 2 : 0); });
    a.needsUpdate = true; l.visible = vis[k];
    const f = etape === 2 && k === 'arcA' ? Math.min(1, t / 2) : etape === 4 && k.startsWith('side') ? Math.min(1, t / 1.5) : 1;
    l.geometry.setDrawRange(0, Math.max(2, Math.round(ids.length * f)));
  }
  const li = lignes.liens, la = li.geometry.attributes.position;
  li.userData.paires.forEach((p, i) => p.forEach((q, j) => { for (let c = 0; c < 3; c++) la.array[6 * i + 3 * j + c] = S.pos[3 * q + c]; }));
  la.needsUpdate = true; li.visible = etape === 3;
  if (corps) {
    const p = S.phi, s = $('sens').value;
    corps.dist.rotation.set(s === 'cote' ? 0 : s === 'interieur' ? -p : p, 0, s === 'cote' ? p : 0);
  }
  if (m && frame % 8 === 0) {
    $('mT').textContent = (m.tmax * 100).toFixed(1) + ' %';
    $('mTendu').textContent = Math.round(m.tendu * 100) + ' %';
    $('mExces').textContent = Math.round(m.exces * 100) + ' %';
    $('mEcart').textContent = m.ecart.toFixed(1) + ' mm';
  } else if (!m) ['mT', 'mTendu', 'mExces', 'mEcart'].forEach((id) => { $(id).textContent = '–'; });
}
function maj() {
  $('dAo').textContent = $('dA').value + ' mm'; $('dBo').textContent = $('dB').value + ' mm'; $('Lo').textContent = $('L').value + ' mm';
  $('phio').textContent = $('phi').value + '°'; $('tigeo').textContent = '⌀ ' + $('tige').value + ' mm'; $('mousseo').textContent = $('mousse').value + ' mm';
  const besoin = Math.PI * (+$('tige').value + 2 * +$('mousse').value);
  const ais = (d) => +d - besoin;
  const aA = ais($('dA').value), aB = ais($('dB').value);
  $('mAisA').textContent = (aA > 0 ? '+' : '') + aA.toFixed(0) + ' mm'; $('mAisB').textContent = (aB > 0 ? '+' : '') + aB.toFixed(0) + ' mm';
  const al = $('alerte');
  al.hidden = Math.min(aA, aB) >= 0;
  al.textContent = 'Patron trop étroit : la tige et sa mousse demandent une largeur de π × ' + (+$('tige').value + 2 * +$('mousse').value) + ' ≈ ' + besoin.toFixed(0) + ' mm. Le tissu sera tendu sur toute la longueur.';
}
// ---- interface ----
$('etapes').innerHTML = ETAPES.map((e, i) => `<button title="${e[0]}" aria-label="Étape ${i + 1} : ${e[0]}">${i + 1}</button>`).join('');
[...$('etapes').children].forEach((b, i) => b.addEventListener('click', () => entrer(i)));
$('presets').innerHTML = PRESETS.map((p) => `<button>${p[0]}</button>`).join('');
[...$('presets').children].forEach((b, i) => b.addEventListener('click', () => {
  const v = PRESETS[i][1]; $('dA').value = v.dA; $('dB').value = v.dB; $('profA').value = v.profA; $('profB').value = v.profB;
  maj(); reconstruire();
}));
$('prec').addEventListener('click', () => entrer(Math.max(0, etape - 1)));
$('suiv').addEventListener('click', () => entrer(Math.min(6, etape + 1)));
$('rejouer').addEventListener('click', () => entrer(etape, true, true));
['dA', 'dB', 'profA', 'profB', 'L'].forEach((id) => $(id).addEventListener('change', () => { maj(); reconstruire(); }));
['dA', 'dB', 'L', 'phi', 'tige', 'mousse'].forEach((id) => $(id).addEventListener('input', maj));
['tige', 'mousse'].forEach((id) => $(id).addEventListener('change', () => { if (etape === 6) { corpsLiaison(); S.pin0 = null; } }));
$('sens').addEventListener('change', () => { if (etape === 6) S.pin0 = null; });
$('animer').addEventListener('click', () => { if (etape !== 6) entrer(6); $('phi').value = 90; maj(); anim = 1; });
$('phi').addEventListener('input', () => { anim = 0; });
const carte = document.createElement('label'); carte.className = 'case'; carte.innerHTML = '<input type="checkbox" id="carte" checked> Carte des tensions et des plis';
$('grav').parentNode.after(carte);
function taille() {
  const w = hote.clientWidth, h = hote.clientHeight;
  renderer.setSize(w, h, false); camera.aspect = w / h; camera.updateProjectionMatrix();
}
const ro = new ResizeObserver(taille); ro.observe(hote);
let tPrec = performance.now();
function boucle(now) {
  const dt = Math.min(0.05, (now - tPrec) / 1000); tPrec = now; frame++;
  poser(dt); dessiner(); controls.update(); renderer.render(scene, camera);
  requestAnimationFrame(boucle);
}
maj(); reconstruire(); cadrer(); taille();
requestAnimationFrame(boucle);
}
</script>
</body>
</html>
```

## Fichier 3 : test-noyau.js (vérification sans navigateur, facultatif)

```javascript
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
```
