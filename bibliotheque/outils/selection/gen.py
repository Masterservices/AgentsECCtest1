import json,sys
P=sys.argv[1]
L=json.load(open(P+'/selection/livres.json'))
D=[]; src={}
for i,x in enumerate(L,1):
    D.append(dict(r=i,t=x['titre'],s=x['sous'],e=x['edition'],n=x['note'],coh=x.get('coh'),fia=x.get('fia'),uti=x.get('uti'),inn=x.get('inn'),ima=x.get('ima'),ree=x.get('ree'),log=x.get('log'),est=x.get('estime',[]),exc=x.get('exc'),p=x['pages'],f=f"pdf/{x['slug']}.pdf",nom=x['nom']))
    src.setdefault(x['src'],[]).append(x['slug'])
json.dump(src,open(P+'/selection/sources.json','w'))
data=json.dumps(D,ensure_ascii=False).replace('<','\\u003c')
html=open(P+'/selection/gabarit.html').read().replace('__DATA__',data)
open(P+'/selection/meilleur-du-catalogue.html','w').write(html)
print({k:len(v) for k,v in src.items()})
