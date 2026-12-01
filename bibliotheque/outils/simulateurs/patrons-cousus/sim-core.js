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
