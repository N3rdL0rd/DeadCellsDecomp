import json,re,sys,pathlib,collections
sys.path.insert(0,'tools')
import variants as V
sc=json.load(open('/tmp/fc-base20.json'))
SRC=pathlib.Path('deadcells/src/game')
def loc(name):
    static='$' in name
    owner,_,meth=name.replace('$','').rpartition('.')
    pkg,_,cls=owner.rpartition('.')
    return pkg,cls,('new' if meth=='__constructor__' else meth)
# index files
files={}
for f in SRC.rglob('*.hx'):
    t=f.read_text(errors='ignore')
    m=re.search(r'^package\s+([\w.]*)\s*;',t,re.M); pkg=m.group(1) if m else ''
    files[f]=(pkg,t)
bycls={}
for f,(pkg,t) in files.items():
    for c in re.finditer(r'^(?:@[^\n]*\n)*\s*(?:private\s+|final\s+|extern\s+)*class\s+(\w+)',t,re.M):
        bycls.setdefault((pkg,c.group(1)),f)
NORM=[(re.compile(r'\bvar\d+\b'),'V'),(re.compile(r'\b\d+(?:\.\d+)?\b'),'N'),(re.compile(r'"[^"]*"'),'S'),(re.compile(r'\b[a-z]\w*\d+\b'),'v')]
def norm(l):
    l=l.strip()
    for r,s in NORM: l=r.sub(s,l)
    return l
cnt_p=collections.Counter(); cnt_m=collections.Counter(); ex={}
cache={}
for n,r in sc.items():
    pkg,cls,meth=loc(n)
    f=bycls.get((pkg,cls))
    if not f: continue
    if f not in cache: cache[f]=V.Source(files[f][1])
    s=cache[f]; t=files[f][1]
    body=None
    for c in s.classes:
        if c.name!=cls: continue
        for m in c.methods:
            if m.name==meth: body=t[m.body_start:m.end]; break
    if not body: continue
    seen=set()
    for l in body.split('\n'):
        k=norm(l)
        if len(k)<25 or k in seen: continue
        seen.add(k)
        if r['status'] in ('matched','equivalent'): cnt_m[k]+=1
        else:
            cnt_p[k]+=1; ex.setdefault(k,(n,l.strip()[:200]))
rows=[(cnt_p[k],cnt_m.get(k,0),k,ex[k][0]) for k in cnt_p]
rows.sort(reverse=True)
json.dump(rows[:3000],open('/tmp/line_census20.json','w'))
for p,m,k,e in rows[:0]:
    print(f'{p:5d} part / {m:5d} match  {k[:170]}')
