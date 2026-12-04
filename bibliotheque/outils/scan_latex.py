import glob,re,os,json,sys,subprocess
from concurrent.futures import ThreadPoolExecutor
PAT=re.compile(r'\\(?:frac|mathbb|mathrm|mathcal|langle|rangle|hat|sum|int|sqrt|leq?|geq?|cdot|times|alpha|beta|gamma|delta|theta|lambda|sigma|mu|pi|infty|in|to|big|left|right|text|mathbf|log|exp|partial|nabla|approx|neq|pm|vec|bar|tilde|operatorname|varepsilon|epsilon|omega|Omega|Delta|Sigma)\b|\$[^$\n]{1,80}\$')
fs=sorted(set(glob.glob('/home/user/agentsecctest1/bibliotheque/*/*.pdf'))|set(glob.glob('rtc/pdf/*.pdf')))
def f(p):
    t=subprocess.run(['pdftotext','-q',p,'-'],capture_output=True,text=True).stdout
    m=PAT.findall(t); return p,len(m),[l.strip()[:110] for l in t.splitlines() if PAT.search(l)][:3]
R=[r for r in ThreadPoolExecutor(8).map(f,fs) if r[1]]
R.sort(key=lambda r:-r[1])
print(len(fs),'PDF,',len(R),'avec LaTeX brut')
for p,n,ex in R: print(n, p.replace('/home/user/agentsecctest1/bibliotheque/',''), '|', ex[0] if ex else '')
json.dump(R,open('scan_latex.json','w'),ensure_ascii=False)
