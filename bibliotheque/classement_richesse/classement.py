"""Classement des livres de la bibliothèque : lesquels mènent à la richesse et créent des ressources durables.

Usage : python3 classement.py        (reprend là où il s'est arrêté)

Deux modèles Dialagram notent chaque livre, indépendamment, sur trois critères (0 à 10) :
  richesse  : revenus ou patrimoine que le projet tiré du livre peut produire ;
  durable   : le projet crée-t-il une ressource qui reste (actif, revenu récurrent, savoir réutilisable,
              capital naturel ou social) plutôt qu'un gain ponctuel ;
  faisable  : peut-on le lancer avec des moyens modestes, sans autorisation lourde ni gros capital.
Ils proposent aussi un projet concret en une phrase. Les deux notes sont moyennées ; priorité =
0,4 × richesse + 0,4 × durable + 0,2 × faisable.
"""
import json, os, sys, concurrent.futures as cf
P = '/tmp/claude-0/-home-user/7b9407f0-d9f7-5a22-ac79-5e12ecb74dd8/scratchpad'
sys.path.insert(0, f'{P}/jury')
from appel import appel
from lean_verif import jx

MODELES = ['deepseek-v4.1-flash', 'xiaomi-mimo-2.6']
D = f'{P}/classement'; os.makedirs(D, exist_ok=True)
CAT = json.load(open(f'{P}/catalogue.json'))


def noter(modele, lot):
    q = """Tu évalues des livres pratiques comme points de départ de PROJETS RÉELS à mener par un adulte.
Pour chaque livre, note de 0 à 10 :
- "richesse" : revenus ou patrimoine que le projet tiré du livre peut réellement produire (0 = aucun, 10 = très fort) ;
- "durable" : le projet crée une ressource qui RESTE et se renouvelle (actif, revenu récurrent, outil réutilisable,
  sol, énergie, savoir-faire transmissible, réseau) plutôt qu'un gain ponctuel ou un simple bien-être personnel ;
- "faisable" : on peut le lancer avec des moyens modestes, sans gros capital ni autorisation lourde.
Sois sévère et différencie : un livre de développement personnel ou de fiction a une richesse faible.
Propose pour chacun "projet" : UN projet concret en une phrase (sans nom de marque ni de personne réelle),
et "ressource" : la ressource durable créée, en quelques mots (ou "aucune").
Livres :
""" + '\n'.join(f"{b['slug']} | {b['titre']} | {b.get('sous_titre','')[:200]} | thème : {b.get('theme','')}" for b in lot) + \
        '\nRéponds UNIQUEMENT en JSON : {"slug": {"richesse": n, "durable": n, "faisable": n, "projet": "...", "ressource": "..."}, ...}'
    return jx(appel(modele, q))


def main():
    for m in MODELES:
        fj = f'{D}/notes_{m}.json'
        N = json.load(open(fj)) if os.path.exists(fj) else {}
        reste = [b for b in CAT if b['slug'] not in N]
        lots = [reste[k:k + 20] for k in range(0, len(reste), 20)]
        with cf.ThreadPoolExecutor(6) as ex:
            for lot, fut in [(l, ex.submit(noter, m, l)) for l in lots]:
                try:
                    d = fut.result()
                except Exception as err:
                    print(m, 'lot illisible', err, flush=True); continue
                for b in lot:
                    v = d.get(b['slug'])
                    if isinstance(v, dict) and all(isinstance(v.get(k), (int, float)) for k in ('richesse', 'durable', 'faisable')):
                        N[b['slug']] = v
                json.dump(N, open(fj, 'w'), ensure_ascii=False, indent=1)
        print(m, len(N), '/', len(CAT), flush=True)
    A, B = (json.load(open(f'{D}/notes_{m}.json')) for m in MODELES)
    R = []
    for b in CAT:
        ns = [x[b['slug']] for x in (A, B) if b['slug'] in x]
        if not ns:
            continue
        moy = {k: round(sum(n[k] for n in ns) / len(ns), 1) for k in ('richesse', 'durable', 'faisable')}
        prio = round(0.4 * moy['richesse'] + 0.4 * moy['durable'] + 0.2 * moy['faisable'], 2)
        ecart = max(abs(ns[0][k] - ns[-1][k]) for k in moy) if len(ns) == 2 else None
        R.append(dict(slug=b['slug'], titre=b['titre'], edition=b.get('edition') or ('Innovation Engine' if b.get('collection') == 'innovation' else 'Bibliothèque'),
                      page=b['page'], theme=b.get('theme', ''), **moy, priorite=prio, ecart=ecart, nb_avis=len(ns),
                      projet=ns[0].get('projet', ''), projet2=ns[-1].get('projet', '') if len(ns) == 2 else '',
                      ressource=ns[0].get('ressource', '')))
    R.sort(key=lambda r: -r['priorite'])
    json.dump(R, open(f'{D}/classement.json', 'w'), ensure_ascii=False, indent=1)
    print('classés', len(R), flush=True)


if __name__ == '__main__':
    main()
