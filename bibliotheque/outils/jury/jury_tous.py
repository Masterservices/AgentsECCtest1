"""Notation de tous les livres par les cinq jurés (même barème que les candidats). Reprend là où il s'est arrêté."""
import json, os, sys, time, concurrent.futures as cf
import jury
T = json.load(open('tous.json'))
cand = {c['slug'] for c in json.load(open('candidats.json'))}
taches = [(r, x['slug']) for x in T if x['slug'] not in cand for r in jury.JURES
          if not os.path.exists(f"notes/{r}__{x['slug']}.json")]
print(len(taches), 'notations à faire', flush=True)
t0 = time.time(); fait = [0]
def un(rs):
    r, s = rs
    jury.noter(r, s); fait[0] += 1
    if fait[0] % 25 == 0: print(f'{fait[0]}/{len(taches)} en {round((time.time()-t0)/60)} min', flush=True)
# deux appels simultanés par modèle : les tâches sont entrelacées par juré
with cf.ThreadPoolExecutor(2 * len(jury.JURES)) as ex: list(ex.map(un, taches))
print('terminé', round((time.time() - t0) / 60), 'min', flush=True)
