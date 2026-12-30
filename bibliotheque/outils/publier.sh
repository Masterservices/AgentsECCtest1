#!/bin/bash
# usage: publier.sh SLUG CLE NOTE "THEME" "RELECTURE"
set -e
P=/tmp/claude-0/-home-user/7b9407f0-d9f7-5a22-ac79-5e12ecb74dd8/scratchpad
R=/home/user/agentsecctest1/bibliotheque; W=$P/usine-pilote/work; O=$P/usine-pilote/outils
s=$1; k=$2; n=$3; th=$4; rel=$5
python3 - "$s" "$k" "$n" "$th" "$rel" <<'PY'
import json,sys,datetime
s,k,n,th,rel=sys.argv[1:]
P="/tmp/claude-0/-home-user/7b9407f0-d9f7-5a22-ac79-5e12ecb74dd8/scratchpad"; R="/home/user/agentsecctest1/bibliotheque"
e=json.load(open(P+"/editions.json")); ed=e[k]; last=ed["livres"][-1]
if not any(l[0]==s for l in ed["livres"]): ed["livres"].append([s,th,last[2],last[3],last[4]])
json.dump(e,open(P+"/editions.json","w"),ensure_ascii=False,indent=1)
f=f"{R}/{s}/controle.json"; c=json.load(open(f))
c.update(note=int(n),note_src="relu",edition=ed["nom"],relecture=rel,date=datetime.datetime.now().strftime("%Y-%m-%dT%H:%M"))
json.dump(c,open(f,"w"),ensure_ascii=False,indent=1)
print(len(ed["livres"]),"livres dans",ed["nom"])
PY
cp $P/editions.json $R/outils/editions.json
mkdir -p $R/$s/chapitres_v2; cp $W/$s/chapitres_v2/*.md $R/$s/chapitres_v2/
cp $W/$s/plan.json $R/$s/
pdf=$(python3 -c "import json;print(json.load(open('$R/$s/controle.json'))['pdf'])")
cd $W/$s && python3 $O/mise_en_page.py plan.json chapitres_v2 "$R/$s/$pdf" --corps 11.3 | tail -1
python3 $P/gen_edition.py $k https://claude.ai/artifact/FueMjt28gS5n3abhCAwWVd | tail -1
echo "PDF=$R/$s/$pdf"
