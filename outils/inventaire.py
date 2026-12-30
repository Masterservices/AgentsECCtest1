#!/usr/bin/env python3
"""Inventorie le dépôt (projets, livres par famille, outils, points à reprendre) pour l'application « Atelier des méthodes ».

Usage : inventaire.py            → écrit web/atelier-methodes/inventaire.json
        inventaire.py --verifier → n'écrit rien ; code 1 si le fichier n'est plus à jour
Tous les chiffres sont relus dans les fichiers du dépôt. Dépendance : git.
"""
import ast
import json
import re
import subprocess
import sys
from pathlib import Path

R = Path(__file__).resolve().parent.parent
SORTIE = R / "web" / "atelier-methodes" / "inventaire.json"

FAMILLES = {
    "Argent et patrimoine": ["Mentalité et richesse", "Investissement immobilier", "Épargne", "Finance personnelle", "Investir en bourse",
                             "Comprendre crypto", "Gérer son épargne", "Budget personnel", "Urbanisation africaine", "Atteindre FIRE",
                             "Transferts diaspora", "Métaux précieux", "Planifier retraite", "Psychologie financière", "Investir franchise", "Livre phare · Richesse"],
    "Entreprise et marketing": ["Entrepreneuriat", "Marketing", "Marketing digital", "Vente", "Négociation", "Droit des affaires",
                                "Entreprendre Afrique", "Business plan", "Écriture persuasive", "Créer e-commerce", "Éthique affaires",
                                "Exporter Maghreb", "Customer success", "Crowdfunding pratique", "Financement projets", "Lean startup",
                                "Startup fundraising", "Supply chain", "E-commerce africain", "Marketing adapté", "Maîtriser vente",
                                "Tech hubs Afrique", "Agriculture moderne", "Levier diaspora", "Automatisation No-Code"],
    "Travail et management": ["Leadership", "Carrière", "Organisation", "Productivité", "Gestion du temps", "Optimiser processus",
                              "Devenir freelance", "Management distant", "Leadership interculturel", "Gestion de projet",
                              "Transition carrière", "Recrutement stratégique", "Networking stratégique", "Outils collaboratifs",
                              "Travail d'équipe", "Discipline et productivité", "Identité numérique", "Ergonomie télétravail"],
    "Apprendre et penser": ["Mémoire", "Apprentissage", "Créativité", "Prise de décision", "Techniques mémorisation", "Design thinking",
                            "Apprentissage langues", "Pensée critique", "Lecture efficace", "Apprendre à apprendre", "Étudier étranger",
                            "Stimuler créativité", "Synthèse information", "Résolution problèmes", "Langues & musique",
                            "Changement & complexité", "Éducation", "Écrire et publier",
                            "Livre phare · Méthode d'innovation", "Livre de référence · Décision",
                            "Décider sans ajouter : le gouvernail des interférences", "La mémoire comme boussole intérieure"],
    "Relations et parole": ["Relations", "Amitié", "Vie de couple", "Communication", "Prise de parole", "Réseau amical",
                            "Communication non violente", "Construire tribu", "Convaincre sereinement", "Écoute active",
                            "Psychologie sociale", "Storytelling pro", "Gérer toxicité", "Gérer conflits", "Communication couple",
                            "Relations : le temps du silence", "Amitié et lien : la clé de voûte du phare"],
    "Famille": ["Parentalité", "Parentalité positive"],
    "Équilibre et santé": ["Santé mentale", "Confiance en soi", "Vieillissement", "Nutrition", "Résilience", "Deuil", "Gestion du stress",
                           "Habitudes", "Intelligence émotionnelle", "Nutrition quotidienne", "Gérer stress", "Déconnexion écrans",
                           "Optimiser sommeil", "Méditation laïque", "Routines matin soir", "Posture mobilité", "Calisthenics pratique",
                           "Philosophie stoïcienne", "Cohérence cardiaque", "Minimalisme essentiel",
                           "Résilience au quotidien, image de la trempe de l'acier", "Confiance de soi lors des transitions de vie"],
    "Numérique et IA": ["Comprendre algorithmes", "Culture données", "IA au quotidien", "IA et science", "Prompt engineering",
                        "Vie privée ligne", "Cybersécurité perso", "Modèles génératifs"],
    "Monde et société": ["Engagement citoyen", "Histoire économique", "Histoire inventions", "Tourisme durable", "Comprendre géopolitique",
                         "Grandes idées économiques", "Philanthropie efficace", "Énergie renouvelable", "Écologie pratique"],
}
# Éditions : tous leurs livres vont dans une seule famille, sauf Étincelle, dont les livres ont un thème propre
FAMILLE_EDITION = {
    **dict.fromkeys(["Anima", "Travelling", "Panthéon", "Atelier", "Horizons", "Cadence", "Écrin"], "Image et vidéo IA"),
    **dict.fromkeys(["Prométhée", "Charnière"], "Sciences et techniques"), "Rosette": "Théorie du calcul",
    **dict.fromkeys(["Passerelle", "Мост"], "Langues"), **dict.fromkeys(["Chœur", "Babel"], "Chansons"),
    **dict.fromkeys(["Sésame", "Vitrine", "Lemoon app"], "Entreprise et marketing"),
}
FAMILLE_THEME = {"Recherche — théorie du calcul": "Théorie du calcul", "Cours de langue · Russtudy": "Langues", "Musique · Suno": "Chansons"}
THEME_FORCE = {"token-pixel": "Modèles génératifs"}  # livre sans thème dans le classement

# Tous les outils, par groupe. Les fichiers du dernier groupe sont gardés pour mémoire.
OUTILS = {
    "Usine à livres": [
        "bibliotheque/outils/orchestrateur.py", "bibliotheque/outils/usine.sh", "bibliotheque/outils/redaction.py",
        "bibliotheque/outils/nettoyage.py", "bibliotheque/outils/mise_en_page.py", "bibliotheque/outils/mathrender.py",
        "bibliotheque/outils/mathjax_srv.js", "bibliotheque/outils/preface_innovation.py",
        "bibliotheque/outils/instructions_agent.py", "bibliotheque/outils/fuites_cjk.py",
        "bibliotheque/outils/reparer_accents.py", "bibliotheque/outils/scan_latex.py", "bibliotheque/outils/md2docx.py",
        "bibliotheque/outils/etat.py", "bibliotheque/art-de-decider/plan.py", "bibliotheque/art-de-decider/figures.py",
        "bibliotheque/art-de-decider/fabriquer.sh",
    ],
    "Jury, révision et classement": [
        "bibliotheque/outils/jury/dossiers.py", "bibliotheque/outils/jury/jury.py", "bibliotheque/outils/jury/jury_tous.py",
        "bibliotheque/outils/jury/academique.py", "bibliotheque/outils/jury/revision.py",
        "bibliotheque/outils/jury/lean_verif.py", "bibliotheque/outils/jury/fiches.py",
        "bibliotheque/outils/jury/fiches_acad.py", "bibliotheque/outils/jury/rapport.py",
        "bibliotheque/outils/jury/rapport_acad.py", "bibliotheque/outils/jury/appel.py",
        "bibliotheque/outils/selection/notes.py", "bibliotheque/classement_richesse/classement.py",
    ],
    "Image et vidéo": [
        "outils-video/supercut.py", "outils-video/rendre.js", "bibliotheque/outils/complete_fiches.py",
    ],
    "Chansons": [
        "bibliotheque/outils/chansonnier.py", "bibliotheque/outils/rap_commercial_livre.py", "chansons/generer.py",
        "chansons/tunisien.py", "chansons/revue_claude.py", "chansons/livre_chansons.py",
    ],
    "Cours et lexiques": [
        "cours/generer.py", "cours/livre.py", "lexique/ru/generer.py", "lexique/ru/livre.py", "lexique/fr/frequence.py",
        "lexique/fr/generer.py", "lexique/fr/livre.py", "lexique/gamma/gamma.py", "lexique/gamma/livre_gamma.py",
        "lexique/gamma/journal.py",
    ],
    "Dictionnaire de compétences": [
        "competences/generer.py", "competences/valider.py", "competences/pdf_competences.py",
    ],
    "Recherche sur le calcul et simulateurs": [
        "NCE/07_CODE/benchmarks/nce_bench.py", "NCE/07_CODE/benchmarks/e01.py", "NCE/07_CODE/benchmarks/e01b.py",
        "NCE/07_CODE/crypto/spn.py", "NCE/07_CODE/crypto/e02c.py", "NCE/07_CODE/ternaire/ternaire.py",
        "NCE/07_CODE/ternaire/synthese.py", "NCE/07_CODE/ternaire/sat_ternaire.py", "NCE/07_CODE/ternaire/e02a.py",
        "NCE/07_CODE/ternaire/e02b.py", "NCE/09_PUBLICATIONS/fondations.sh", "NCE/09_PUBLICATIONS/phase2.sh",
        "NCE/09_PUBLICATIONS/phase3.sh", "NCE/09_PUBLICATIONS/phase4.sh",
        "bibliotheque/outils/simulateurs/patrons-cousus/simulateur.html",
        "bibliotheque/outils/simulateurs/patrons-cousus/sim-core.js",
    ],
    "Pages et publication": [
        "bibliotheque/outils/gen_edition.py", "bibliotheque/outils/ajout_biblio.py", "bibliotheque/outils/gen.py",
        "bibliotheque/outils/selection/maj_historique.py", "bibliotheque/outils/publier.sh",
        "bibliotheque/outils/publier_demande.py",
    ],
    "Site et applications": [
        "web/index.html", "web/bibliotheque.html", "web/tableau.html", "web/apps/innovation-engine.html",
        "web/apps/melolang.html", "web/atelier-methodes/index.html", "netlify/functions/requete.js",
        "netlify/functions/demandes.js", "api/requete.js",
    ],
    "Socle et automatisation": [
        "bibliotheque/outils/ask.py", "outils/inventaire.py", ".github/workflows/usine.yml",
        ".github/workflows/demandes.yml", ".github/workflows/pages.yml", "deploy/pc/docker-compose.yml",
    ],
    "Premières versions": [
        "livre-millionnaire/outils/redaction.py", "livre-millionnaire/outils/nettoyage.py",
        "livre-millionnaire/outils/mise_en_page.py", "bibliotheque/outils/selection/gen.py",
    ],
}
HISTORIQUE = "Premières versions"
# Rôle des fichiers qui n'ont pas de docstring Python, ou dont la docstring est trop technique
ROLES = {
    "bibliotheque/outils/ask.py": "Envoie une consigne à un modèle Dialagram, enregistre la réponse et note les tokens dans usage.log.",
    "bibliotheque/outils/usine.sh": "Produit chaque livre : plan, rédaction, rectification, PDF, contrôle, puis envoi dans le dépôt.",
    "web/index.html": "Accueil du site : usine en direct, applications, formulaire et suivi des demandes.",
    "web/bibliotheque.html": "Catalogue public des livres, avec aperçu et téléchargement.",
    "web/tableau.html": "Tableau de bord : tokens et avancement par projet.",
    "web/apps/innovation-engine.html": "Combine des concepts selon 12 stratégies pour trouver des idées, sans appel à une IA.",
    "web/apps/melolang.html": "Invente une langue, son dictionnaire et des paroles prêtes pour Suno.",
    "web/atelier-methodes/index.html": "Cette application : méthodes guidées, thèmes et outils du dépôt.",
    "netlify/functions/requete.js": "Enregistre une demande du site comme ticket GitHub (hébergement Netlify).",
    "netlify/functions/demandes.js": "Liste les demandes et leurs réponses pour le site.",
    "api/requete.js": "Même rôle que requete.js, pour l'hébergement Vercel.",
    ".github/workflows/usine.yml": "Lance l'usine à livres sur les serveurs GitHub, avec relance automatique.",
    ".github/workflows/demandes.yml": "Traite chaque nouvelle demande : consigne, réponse, relecture, note.",
    ".github/workflows/pages.yml": "Publie le site sur GitHub Pages.",
    "deploy/pc/docker-compose.yml": "Fait tourner l'usine en continu sur un PC, avec Docker.",
    "bibliotheque/outils/mathjax_srv.js": "Convertit les formules LaTeX en images nettes pour les PDF.",
    "bibliotheque/outils/scan_latex.py": "Repère les formules LaTeX mal écrites dans les chapitres.",
    "bibliotheque/outils/publier.sh": "Envoie un livre terminé dans le dépôt et l'ajoute à la page de son édition.",
    "bibliotheque/outils/selection/gen.py": "Version plus ancienne de bibliotheque/outils/gen.py, sans les notes du jury académique.",
    "bibliotheque/outils/jury/rapport.py": "Page « Verdict du jury » : les livres retenus et les raisons.",
    "bibliotheque/art-de-decider/fabriquer.sh": "Fabrique « L'Art de Décider » de bout en bout, figures comprises.",
    "bibliotheque/outils/simulateurs/patrons-cousus/simulateur.html": "Simulateur 3D de patrons cousus, sur mannequin, pour l'édition Charnière.",
    "bibliotheque/outils/simulateurs/patrons-cousus/sim-core.js": "Noyau de calcul du simulateur de patrons, testé à part.",
    "NCE/09_PUBLICATIONS/fondations.sh": "Rédige les tomes 1 à 4 des Traductions du calcul.",
    "NCE/09_PUBLICATIONS/phase2.sh": "Rédige les tomes 5 à 9b des Traductions du calcul.",
    "NCE/09_PUBLICATIONS/phase3.sh": "Rédige le tome 10, le formulaire et les tomes sur l'information et la cryptographie.",
    "NCE/09_PUBLICATIONS/phase4.sh": "Rédige le tome sur le calcul ternaire.",
    "NCE/07_CODE/benchmarks/nce_bench.py": "Banc d'essai commun : fabrique des formules et mesure le coût pour les résoudre.",
    "NCE/07_CODE/benchmarks/e01.py": "Expérience 1 : la largeur d'une formule survit-elle à la traduction, et prédit-elle le coût de résolution ?",
    "NCE/07_CODE/benchmarks/e01b.py": "Expérience 1, seconde série de mesures.",
    "outils-video/rendre.js": "Transforme une animation canvas en vidéo MP4, image par image.",
}


def lire(chemin):
    return json.loads((R / chemin).read_text(encoding="utf-8"))


def famille(livre):
    if livre["edition"] in FAMILLE_EDITION:
        return FAMILLE_EDITION[livre["edition"]]
    if livre["theme"] in FAMILLE_THEME:
        return FAMILLE_THEME[livre["theme"]]
    trouvees = [f for f, themes in FAMILLES.items() if livre["theme"] in themes]
    if len(trouvees) != 1:
        raise SystemExit(f"Thème à classer dans FAMILLES (une seule fois) : {livre['theme']!r} ({livre['slug']})")
    return trouvees[0]


def suivis():
    """Fichiers suivis par git : la liste reste juste même dans une copie partielle du dépôt."""
    return subprocess.run(["git", "-C", str(R), "ls-files", "-z"], capture_output=True, text=True, check=True).stdout.split("\0")


# Livres rangés hors de bibliotheque/ : début du slug → dossier où chercher le PDF
def dossier_pdf(slug):
    if slug.startswith("rtc-"):
        cle = slug[4:].split("-")[0]
        noms = {"bits": "Ternaire", "cryptographie": "Crypto", "formulaire": "Formulaire", "information": "Information"}
        return f"NCE/09_PUBLICATIONS/{noms.get(cle, 'T' + cle[1:])}/Les-"
    for debut, chemin in (("russe-10000-mots-t", "lexique/ru/Passerelle-Le-russe-en-10000-mots-Tome-"),
                          ("francais-10000-mots-t", "lexique/fr/Most-Frantsuzskiy-v-10000-slovakh-Tom-")):
        if slug.startswith(debut):
            return f"{chemin}{slug[len(debut):]}-"
    return {"chansons-suno": "chansons/", "cours-fr-pour-russes": "cours/Le-francais", "cours-ru-pour-francais": "cours/Le-russe",
            "architecture-de-la-richesse": "livre-millionnaire/"}.get(slug, f"bibliotheque/{slug}/")


def livres(fichiers):
    pdfs = [f for f in fichiers if f.endswith(".pdf")]
    jury = {x["slug"]: x["note_jury"] for x in lire("bibliotheque/outils/jury/fiches_resume.json")}
    acad = {x["slug"]: x["note_academique"] for x in lire("bibliotheque/outils/jury/fiches_acad_resume.json")}
    pages = {b["slug"]: b["pages"] for b in lire("web/catalogue.json")["catalogue"]}
    sortie = []
    for b in lire("bibliotheque/classement_richesse/classement.json"):
        slug, debut = b["slug"], dossier_pdf(b["slug"])
        trouves = [p for p in pdfs if p.startswith(debut)]
        if not trouves:
            raise SystemExit(f"Aucun PDF pour {slug} (cherché : {debut}*)")
        revise = [p for p in trouves if p.endswith("-v1.pdf")]
        controle = R / "bibliotheque" / slug / "controle.json"
        if controle.exists():
            pages[slug] = json.loads(controle.read_text(encoding="utf-8")).get("pages") or pages.get(slug)
        x = {"slug": slug, "titre": b["titre"], "theme": b["theme"] or THEME_FORCE.get(slug, ""),
             "edition": b["edition"].replace("Innovation Engine · ", "")}
        sortie.append({**x, "famille": famille(x), "pdf": (revise or trouves)[0], "revise": bool(revise), "pages": pages.get(slug),
                       "jury": jury.get(slug), "acad": acad.get(slug), "projet": b["projet"], "priorite": b["priorite"]})
    return sortie


def role(chemin):
    if chemin in ROLES:
        return ROLES[chemin]
    doc = ast.get_docstring(ast.parse((R / chemin).read_text(encoding="utf-8")))
    if not doc:
        raise SystemExit(f"{chemin} : ni docstring ni entrée dans ROLES")
    phrase = " ".join(doc.split("\n\n")[0].split())
    for sep in (" — ", " – "):  # « nom.py — rôle »
        if sep in phrase and phrase.split(sep)[0].endswith(".py"):
            phrase = phrase.split(sep, 1)[1]
    phrase = phrase.split(" Usage")[0].rstrip()
    return phrase[0].upper() + phrase[1:]


def outils(fichiers):
    declares = {c for l in OUTILS.values() for c in l}
    ignores = ("archives/", "web/", "outils/test_", "bibliotheque/outils/simulateurs/")
    oublies = [f for f in fichiers if f.endswith((".py", ".sh", ".js")) and f not in declares
               and not f.startswith(ignores) and "/test_" not in f]
    if oublies:
        raise SystemExit(f"Scripts à déclarer dans OUTILS : {oublies}")
    return [{"groupe": g, "chemin": c, "role": role(c), "etat": "historique" if g == HISTORIQUE else "actif"} for g, l in OUTILS.items() for c in l]


def preuves():
    """Bilan des vérifications Lean : {résultat: nombre} sur tous les tomes."""
    total = {}
    for f in (R / "NCE" / "09_PUBLICATIONS").glob("*/verification_lean/*.md"):
        for nom, n in re.findall(r"^\| ([^|]+) \| (\d+) \|$", f.read_text(encoding="utf-8"), re.M):
            total[nom] = total.get(nom, 0) + int(n)
    return total


def cours():
    sortie = []
    for f in sorted((R / "cours" / "programme").glob("*.json")):
        prevues = len(json.loads(f.read_text(encoding="utf-8"))["lecons"])
        faites = {int(p.stem) for p in (R / "cours" / "lecons" / f.stem).glob("[0-9][0-9].json")}
        sortie.append({"cle": f.stem, "prevues": prevues, "faites": len(faites),
                       "manquantes": [n for n in range(1, prevues + 1) if n not in faites],
                       "export": len(lire(f"cours/{f.stem}-webgl.json")["lecons"])})
    return sortie


def mille(n):
    return f"{n:,}".replace(",", " ")


def construire():
    fichiers = suivis()
    L, C, T, P = livres(fichiers), cours(), outils(fichiers), preuves()
    chansons = lire("chansons/chansons.json")["chansons"]
    recueils = [len(json.loads(f.read_text(encoding="utf-8"))) for f in (R / "bibliotheque").glob("choeur-rap-*/chansons/*.json")]
    derja = [c for f in (R / "chansons" / "tunisien").glob("*.json") for c in json.loads(f.read_text(encoding="utf-8"))["chansons"].values()]
    cartes = [lire(f) for f in fichiers if re.fullmatch(r"lexique/(ru|fr)/cartes-tome\d+\.json", f)]
    competences = lire("competences/competences.json")
    noms = {"fr-pour-russes": "Le français pour russophones", "ru-pour-francais": "Le russe pour francophones"}
    revises, juges = sum(b["revise"] for b in L), sum(b["jury"] is not None for b in L)
    projets = [
        {"nom": "Bibliothèque de livres", "nombre": len(L), "unite": "livres", "dossier": "bibliotheque", "methode": "livre",
         "detail": f"{juges} livres notés par deux jurys de cinq modèles, {revises} révisés à partir de leurs remarques."},
        {"nom": "Mots en russe et en français", "nombre": sum(len(c["mots"]) for c in cartes), "unite": "mots expliqués", "dossier": "lexique",
         "methode": "lexique", "detail": f"{len(cartes)} tomes et {mille(sum(len(c['cartes']) for c in cartes))} cartes mémoire."},
        {"nom": "Chansons pour Suno", "nombre": len(chansons) + sum(recueils), "unite": "chansons", "dossier": "chansons", "methode": "chansons",
         "detail": f"{len({c['genre'] for c in chansons})} genres, puis trois recueils de rap en français et en derja tunisienne."},
        {"nom": "Dictionnaire de compétences", "nombre": competences["count"], "unite": "compétences", "dossier": "competences",
         "methode": "competences", "detail": f"{len(lire('competences/secteurs.json'))} secteurs, en français, anglais, arabe et russe, "
                                             "pour un générateur de CV."},
        {"nom": "Cours de langue Russtudy", "nombre": sum(c["faites"] for c in C), "unite": "leçons", "dossier": "cours", "methode": "lecon",
         "detail": f"Français pour russophones et russe pour francophones, sur {sum(c['prevues'] for c in C)} leçons prévues, "
                   "avec scènes et voix off."},
        {"nom": "Image et vidéo IA", "nombre": sum(b["famille"] == "Image et vidéo IA" for b in L), "unite": "livres de fiches",
         "dossier": "outils-video", "methode": "video",
         "detail": "Personnages, tenues, décors, caméra et danse, plus un montage de prononciations et une vidéo animée."},
        {"nom": "Les Traductions du calcul", "nombre": sum(b["famille"] == "Théorie du calcul" for b in L), "unite": "tomes de recherche",
         "dossier": "NCE", "methode": "jury",
         "detail": f"{sum(P.values())} énoncés passés à l'assistant de preuve Lean : {P['prouvé par Lean']} prouvés, {P['non prouvé']} non prouvés."},
    ]
    editions = [{"nom": e["nom"].replace("Innovation Engine · ", ""), "objectif": e["objectif"], "url": e["url"]}
                for e in lire("bibliotheque/outils/editions.json").values()]
    alertes = []
    for c in C:
        if c["manquantes"]:
            alertes.append({"titre": f"{noms[c['cle']]} : leçons {', '.join(map(str, c['manquantes']))} à écrire",
                            "action": f"NUMS={','.join(map(str, c['manquantes']))} python3 cours/generer.py lecons {c['cle']}"})
        if c["export"] < c["faites"]:
            alertes.append({"titre": f"{noms[c['cle']]} : l'export WebGL contient {c['export']} leçons sur {c['faites']} écrites",
                            "action": f"python3 cours/livre.py {c['cle']}"})
    if juges > revises:
        alertes.append({"titre": f"{juges - revises} livres jugés attendent encore leur révision", "action": "bibliotheque/outils/jury/revision.py"})
    morts = [c for l in OUTILS.values() for c in l if c != "outils/inventaire.py"
             and re.search(r"/tmp/claude-0|/home/user/agentsecctest1", (R / c).read_text(encoding="utf-8"))]
    if morts:
        alertes.append({"titre": f"{len(morts)} outils visent des dossiers d'une ancienne machine : chemins à corriger avant de les relancer",
                        "action": "grep -rlE '/tmp/claude-0|/home/user/agentsecctest1' --include=*.py --include=*.sh bibliotheque NCE"})
    vus = {b["slug"] for b in lire("web/catalogue.json")["catalogue"]}
    hors = sum(b["slug"] not in vus for b in L)
    if hors:
        alertes.append({"titre": f"{hors} livres manquent au catalogue du site", "action": "web/catalogue.json"})
    non_relues = sum(not c.get("relu_claude") for c in derja)
    if non_relues:
        alertes.append({"titre": f"Derja tunisienne : {non_relues} textes sur {len(derja)} sans relecture enregistrée",
                        "action": "python3 chansons/revue_claude.py export"})
    faits = {f.split("/")[1] for f in fichiers if f.startswith("bibliotheque/") and f.endswith(".pdf")}
    for d in sorted({f.split("/")[2] for f in fichiers if f.startswith("bibliotheque/_brouillons/")} & faits):
        alertes.append({"titre": f"Brouillon inutile : le livre « {d} » est terminé", "action": f"git rm -r bibliotheque/_brouillons/{d}"})
    if 'REPO = "AgentsECCtest"' in (R / "web" / "index.html").read_text(encoding="utf-8"):
        alertes.append({"titre": "Le site et les formulaires visent encore l'ancien dépôt GitHub",
                        "action": "grep -rn 'AgentsECCtest\\b' web api netlify netlify.toml deploy .github"})
    familles = sorted({b["famille"] for b in L}, key=lambda f: (-sum(b["famille"] == f for b in L), f))
    return {"projets": projets, "familles": familles, "editions": editions, "livres": L, "outils": T, "alertes": alertes}


if __name__ == "__main__":
    texte = json.dumps(construire(), ensure_ascii=False, indent=1) + "\n"
    if "--verifier" in sys.argv:
        a_jour = SORTIE.exists() and SORTIE.read_text(encoding="utf-8") == texte
        print("inventaire à jour" if a_jour else "inventaire périmé : lancer python3 outils/inventaire.py")
        sys.exit(not a_jour)
    SORTIE.write_text(texte, encoding="utf-8")
    d = json.loads(texte)
    print(f"{len(d['livres'])} livres, {len(d['outils'])} outils, {len(d['alertes'])} points à reprendre")
