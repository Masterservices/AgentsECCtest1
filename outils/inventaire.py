#!/usr/bin/env python3
"""Inventorie le dépôt (projets, livres par famille, outils, points à reprendre) pour l'application « Atelier des méthodes ».

Usage : inventaire.py            → écrit web/atelier-methodes/inventaire.json
        inventaire.py --verifier → n'écrit rien ; code 1 si le fichier n'est plus à jour
Tous les chiffres sont relus dans les fichiers du dépôt. Sans dépendance externe.
"""
import ast
import json
import sys
from pathlib import Path

R = Path(__file__).resolve().parent.parent
SORTIE = R / "web" / "atelier-methodes" / "inventaire.json"

FAMILLES = {
    "Argent et patrimoine": ["Mentalité et richesse", "Investissement immobilier", "Épargne", "Finance personnelle", "Investir en bourse",
                             "Comprendre crypto", "Gérer son épargne", "Budget personnel", "Urbanisation africaine", "Atteindre FIRE",
                             "Transferts diaspora", "Métaux précieux", "Planifier retraite", "Psychologie financière", "Investir franchise"],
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
                            "Changement & complexité", "Éducation", "Écrire et publier"],
    "Relations et parole": ["Relations", "Amitié", "Vie de couple", "Communication", "Prise de parole", "Réseau amical",
                            "Communication non violente", "Construire tribu", "Convaincre sereinement", "Écoute active",
                            "Psychologie sociale", "Storytelling pro", "Gérer toxicité", "Gérer conflits", "Communication couple"],
    "Famille": ["Parentalité", "Parentalité positive"],
    "Équilibre et santé": ["Santé mentale", "Confiance en soi", "Vieillissement", "Nutrition", "Résilience", "Deuil", "Gestion du stress",
                           "Habitudes", "Intelligence émotionnelle", "Nutrition quotidienne", "Gérer stress", "Déconnexion écrans",
                           "Optimiser sommeil", "Méditation laïque", "Routines matin soir", "Posture mobilité", "Calisthenics pratique",
                           "Philosophie stoïcienne", "Cohérence cardiaque", "Minimalisme essentiel"],
    "Numérique et IA": ["Comprendre algorithmes", "Culture données", "IA au quotidien", "IA et science", "Prompt engineering",
                        "Vie privée ligne", "Cybersécurité perso", "Modèles génératifs"],
    "Monde et société": ["Engagement citoyen", "Histoire économique", "Histoire inventions", "Tourisme durable", "Comprendre géopolitique",
                         "Grandes idées économiques", "Philanthropie efficace", "Énergie renouvelable", "Écologie pratique"],
}
# Livres sans thème, ou absents du catalogue du site
THEME_FORCE = {"token-pixel": "Modèles génératifs", "richesse-definitive": "Mentalité et richesse",
               "innovation-engine-manuel": "Créativité"}

# (groupe, chemin, état) ; état : actif | historique
OUTILS = [
    ("Usine à livres", "bibliotheque/outils/orchestrateur.py", "actif"), ("Usine à livres", "bibliotheque/outils/usine.sh", "actif"),
    ("Usine à livres", "bibliotheque/outils/redaction.py", "actif"), ("Usine à livres", "bibliotheque/outils/nettoyage.py", "actif"),
    ("Usine à livres", "bibliotheque/outils/mise_en_page.py", "actif"), ("Usine à livres", "bibliotheque/outils/mathrender.py", "actif"),
    ("Usine à livres", "bibliotheque/outils/preface_innovation.py", "actif"), ("Usine à livres", "bibliotheque/outils/etat.py", "actif"),
    ("Usine à livres", "livre-millionnaire/outils/redaction.py", "historique"),
    ("Usine à livres", "livre-millionnaire/outils/nettoyage.py", "historique"),
    ("Usine à livres", "livre-millionnaire/outils/mise_en_page.py", "historique"),
    ("Chansons", "chansons/generer.py", "actif"), ("Chansons", "chansons/tunisien.py", "actif"),
    ("Chansons", "chansons/revue_claude.py", "actif"), ("Chansons", "chansons/livre_chansons.py", "actif"),
    ("Cours de langue", "cours/generer.py", "actif"), ("Cours de langue", "cours/livre.py", "actif"),
    ("Dictionnaire de compétences", "competences/generer.py", "actif"), ("Dictionnaire de compétences", "competences/valider.py", "actif"),
    ("Dictionnaire de compétences", "competences/pdf_competences.py", "actif"),
    ("Socle commun", "bibliotheque/outils/ask.py", "actif"), ("Socle commun", "bibliotheque/outils/publier_demande.py", "actif"),
    ("Socle commun", "outils/inventaire.py", "actif"),
    ("Site et applications", "web/index.html", "actif"), ("Site et applications", "web/bibliotheque.html", "actif"),
    ("Site et applications", "web/tableau.html", "actif"), ("Site et applications", "web/apps/innovation-engine.html", "actif"),
    ("Site et applications", "web/apps/melolang.html", "actif"), ("Site et applications", "web/atelier-methodes/index.html", "actif"),
    ("Site et applications", "netlify/functions/requete.js", "actif"), ("Site et applications", "netlify/functions/demandes.js", "actif"),
    ("Site et applications", "api/requete.js", "actif"),
    ("Automatisation", ".github/workflows/usine.yml", "actif"), ("Automatisation", ".github/workflows/demandes.yml", "actif"),
    ("Automatisation", ".github/workflows/pages.yml", "actif"), ("Automatisation", "deploy/pc/docker-compose.yml", "actif"),
]
# Rôle des fichiers qui n'ont pas de docstring Python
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
}


def lire(chemin):
    return json.loads((R / chemin).read_text(encoding="utf-8"))


def famille(theme):
    trouvees = [f for f, themes in FAMILLES.items() if theme in themes]
    if len(trouvees) != 1:
        raise SystemExit(f"Thème à classer dans FAMILLES (une seule fois) : {theme!r}")
    return trouvees[0]


def livres():
    sortie = []
    catalogue = lire("web/catalogue.json")["catalogue"]
    connus = {b["slug"] for b in catalogue}
    for b in catalogue:
        theme = b.get("theme") or THEME_FORCE[b["slug"]]
        sortie.append({"titre": b["titre"], "theme": theme, "famille": famille(theme), "pages": b["pages"], "pdf": b["pdf"],
                       "innovation": b.get("collection") == "innovation"})
    for f in sorted((R / "bibliotheque").glob("*/controle.json")):  # livres finis que le catalogue du site ne connaît pas
        slug = f.parent.name
        pdfs = sorted(f.parent.glob("*.pdf"))
        if slug in connus or not pdfs:
            continue
        c, theme = json.loads(f.read_text(encoding="utf-8")), THEME_FORCE[slug]
        sortie.append({"titre": c["titre"], "theme": theme, "famille": famille(theme), "pages": c["pages"],
                       "pdf": pdfs[0].relative_to(R).as_posix(), "innovation": False, "hors_catalogue": True})
    absents = [b["pdf"] for b in sortie if not (R / b["pdf"]).exists()]
    if absents:
        raise SystemExit(f"PDF annoncés mais absents : {absents}")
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


def outils():
    declares = {c for _, c, _ in OUTILS}
    presents = {p.relative_to(R).as_posix() for d in ("bibliotheque/outils", "livre-millionnaire/outils", "chansons", "cours",
                                                      "competences", "outils") for p in (R / d).glob("*.py")}
    oublies = sorted(p for p in presents - declares if "test" not in p)
    if oublies:
        raise SystemExit(f"Scripts à déclarer dans OUTILS : {oublies}")
    return [{"groupe": g, "chemin": c, "role": role(c), "etat": e} for g, c, e in OUTILS]


def cours():
    sortie = []
    for f in sorted((R / "cours" / "programme").glob("*.json")):
        prevues = len(json.loads(f.read_text(encoding="utf-8"))["lecons"])
        faites = {int(p.stem) for p in (R / "cours" / "lecons" / f.stem).glob("[0-9][0-9].json")}
        sortie.append({"cle": f.stem, "prevues": prevues, "faites": len(faites),
                       "manquantes": [n for n in range(1, prevues + 1) if n not in faites],
                       "export": len(lire(f"cours/{f.stem}-webgl.json")["lecons"])})
    return sortie


def construire():
    L, C = livres(), cours()
    chansons = lire("chansons/chansons.json")["chansons"]
    derja = [c for f in (R / "chansons" / "tunisien").glob("*.json") for c in json.loads(f.read_text(encoding="utf-8"))["chansons"].values()]
    competences = lire("competences/competences.json")
    noms = {"fr-pour-russes": "Le français pour russophones", "ru-pour-francais": "Le russe pour francophones"}
    projets = [
        {"nom": "Bibliothèque de livres", "nombre": len(L), "unite": "livres", "dossier": "bibliotheque", "methode": "livre",
         "detail": f"{sum(b['pages'] for b in L):,} pages en français, dont {sum(b['innovation'] for b in L)} livres nés du moteur "
                   "d'idées Innovation Engine.".replace(",", " ", 1)},
        {"nom": "Chansons pour Suno", "nombre": len(chansons), "unite": "chansons", "dossier": "chansons", "methode": "chansons",
         "detail": f"{len({c['genre'] for c in chansons})} genres, en français, en anglais et en derja tunisienne."},
        {"nom": "Dictionnaire de compétences", "nombre": competences["count"], "unite": "compétences", "dossier": "competences",
         "methode": "competences", "detail": f"{len(lire('competences/secteurs.json'))} secteurs, en français, anglais, arabe et russe, "
                                             "pour un générateur de CV."},
        {"nom": "Cours de langue Russtudy", "nombre": sum(c["faites"] for c in C), "unite": "leçons", "dossier": "cours", "methode": "lecon",
         "detail": f"Français pour russophones et russe pour francophones, sur {sum(c['prevues'] for c in C)} leçons prévues, "
                   "avec scènes et voix off."},
    ]
    alertes = []
    for c in C:
        if c["manquantes"]:
            alertes.append({"titre": f"{noms[c['cle']]} : leçons {', '.join(map(str, c['manquantes']))} à écrire",
                            "action": f"NUMS={','.join(map(str, c['manquantes']))} python3 cours/generer.py lecons {c['cle']}"})
        if c["export"] < c["faites"]:
            alertes.append({"titre": f"{noms[c['cle']]} : l'export WebGL contient {c['export']} leçons sur {c['faites']} écrites",
                            "action": f"python3 cours/livre.py {c['cle']}"})
    non_relues = sum(not c.get("relu_claude") for c in derja)
    if non_relues:
        alertes.append({"titre": f"Derja tunisienne : {non_relues} textes sur {len(derja)} sans relecture enregistrée",
                        "action": "python3 chansons/revue_claude.py export"})
    for b in L:
        if b.get("hors_catalogue"):
            alertes.append({"titre": f"« {b['titre']} » est terminé mais absent du catalogue du site", "action": "web/catalogue.json"})
    for d in sorted((R / "bibliotheque" / "_brouillons").iterdir()):
        if list((R / "bibliotheque" / d.name).glob("*.pdf")):
            alertes.append({"titre": f"Brouillon inutile : le livre « {d.name} » est déjà publié", "action": f"git rm -r bibliotheque/_brouillons/{d.name}"})
    if 'REPO = "AgentsECCtest"' in (R / "web" / "index.html").read_text(encoding="utf-8"):
        alertes.append({"titre": "Le site et les formulaires visent encore l'ancien dépôt GitHub",
                        "action": "grep -rn 'AgentsECCtest\\b' web api netlify netlify.toml deploy"})
    return {"projets": projets, "familles": list(FAMILLES), "livres": L, "outils": outils(), "alertes": alertes}


if __name__ == "__main__":
    texte = json.dumps(construire(), ensure_ascii=False, indent=1) + "\n"
    if "--verifier" in sys.argv:
        a_jour = SORTIE.exists() and SORTIE.read_text(encoding="utf-8") == texte
        print("inventaire à jour" if a_jour else "inventaire périmé : lancer python3 outils/inventaire.py")
        sys.exit(not a_jour)
    SORTIE.write_text(texte, encoding="utf-8")
    d = json.loads(texte)
    print(f"{len(d['livres'])} livres, {len(d['outils'])} outils, {len(d['alertes'])} points à reprendre")
