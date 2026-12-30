"""Appel d'un modèle Dialagram : appel(modele, message) -> texte. Réessaie trois fois."""
import json, time, urllib.request, os
def appel(modele, message, essais=3, timeout=900):
    for k in range(essais):
        try:
            req = urllib.request.Request('https://dialagram.me/router/v1/chat/completions',
                data=json.dumps({'model': modele, 'stream': True, 'messages': [{'role': 'user', 'content': message}]}).encode(),
                headers={'Content-Type': 'application/json'})
            out = []
            for l in urllib.request.urlopen(req, timeout=timeout):
                l = l.decode().strip()
                if l.startswith('data: {'):
                    for c in json.loads(l[6:]).get('choices', []): out.append(c['delta'].get('content') or '')
            t = ''.join(out).strip()
            if t: return t
        except Exception as e:
            err = e
        time.sleep(20 * (k + 1))
    raise RuntimeError(f'{modele} : pas de réponse')
