#!/usr/bin/env node
/* Transforme une animation canvas en MP4, image par image.
   Usage : node rendre.js animation.html sortie.mp4 [--duree 10] [--ips 30] [--police "Space Grotesk"]
   La page doit contenir un <canvas> et une fonction window.renderAt(t) qui dessine l'instant t (en secondes).
   Demande playwright (avec Chromium) et ffmpeg. */
const { spawn } = require("node:child_process"), path = require("node:path"), { chromium } = require("playwright");
const [entree, sortie, ...reste] = process.argv.slice(2);
const option = (nom, defaut) => { const i = reste.indexOf("--" + nom); return i < 0 ? defaut : reste[i + 1]; };
const duree = +option("duree", 10), ips = +option("ips", 30), police = option("police", "");
if (!entree || !sortie || !(duree > 0) || !(ips > 0)) { console.error("Usage : node rendre.js animation.html sortie.mp4 [--duree 10] [--ips 30] [--police NOM]"); process.exit(2); }

(async () => {
  const nav = await chromium.launch(), page = await nav.newPage(), erreurs = [];
  page.on("pageerror", e => erreurs.push(e.message));
  await page.goto("file://" + path.resolve(entree));
  if (police) {
    const ok = await page.evaluate(async nom => {
      const l = Object.assign(document.createElement("link"), { rel: "stylesheet", href: `https://fonts.googleapis.com/css2?family=${encodeURIComponent(nom)}:wght@400;700` });
      const charge = new Promise(r => { l.onload = () => r(true); l.onerror = () => r(false); });
      document.head.append(l);
      return await charge && (await document.fonts.load(`40px "${nom}"`)).length > 0;
    }, police);
    if (!ok) throw new Error(`Police « ${police} » introuvable : la vidéo sortirait avec une autre police`);
  }
  if (!await page.evaluate(() => typeof renderAt === "function" && !!document.querySelector("canvas"))) throw new Error("La page doit définir renderAt(t) et contenir un canvas");
  const ff = spawn("ffmpeg", ["-y", "-loglevel", "error", "-f", "image2pipe", "-c:v", "mjpeg", "-framerate", String(ips), "-i", "-",
    "-c:v", "libx264", "-pix_fmt", "yuv420p", "-crf", "18", "-movflags", "+faststart", sortie], { stdio: ["pipe", "inherit", "inherit"] });
  const fin = new Promise((ok, non) => { ff.on("error", non); ff.on("close", c => c ? non(new Error("ffmpeg a échoué, code " + c)) : ok()); });
  fin.catch(() => {}); ff.stdin.on("error", () => {});
  const total = Math.round(duree * ips);
  for (let i = 0; i < total; i++) {
    const image = await page.evaluate(t => { renderAt(t); return document.querySelector("canvas").toDataURL("image/jpeg", .96); }, i / ips);
    if (erreurs.length) throw new Error(`Erreur dans l'animation à ${(i / ips).toFixed(2)} s : ${erreurs[0]}`);
    if (!ff.stdin.write(Buffer.from(image.split(",")[1], "base64"))) await Promise.race([new Promise(r => ff.stdin.once("drain", r)), fin]);
  }
  ff.stdin.end(); await fin; await nav.close();
  console.log(`${sortie} : ${total} images, ${duree} s à ${ips} images/s`);
})().catch(e => { console.error(e.message); process.exit(1); });
