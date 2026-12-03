import pickle, sys, re
from collections import defaultdict, Counter
from pathlib import Path
S=Path(sys.argv[1]); R=pickle.load(open(S/'rank.pkl','rb')); users=R['users']
out=pickle.load(open(S/'layer'/'norm.pkl','rb'))
cl=defaultdict(list)
for k,r in out.items():
    if k[0].startswith('Definitions.Def_ORCore_'): continue
    cl[r['h']].append(k)
def works(ks):
    w=set()
    for m,_ in ks: w|=users.get(m,set())
    return w
C={}
for h,ks in cl.items():
    r=out[ks[0]]; body=r['s'].split('⊢',1)[1]
    trivial = r['kind'] in ('structure','class') and not (set(re.sub(r'x\d+|T\d+','',body).split()) - {':','ℝ','ℕ','NNReal','→','(',')','Type','*','Prop','ℤ'})
    C[h]=dict(h=h, ks=ks, works=works(ks), files={m for m,_ in ks}, s=r['s'], n=r['n'], refs=set(re.findall(r'§([0-9a-f]{10})',r['s'])),
              layers=Counter(out[k]['layer'] for k in ks), names=Counter(n.split('.')[-1] for _,n in ks), trivial=trivial, kind=r['kind'], isprop=r['isprop'])
lev={}
def level(h,st=()):
    if h in lev: return lev[h]
    if h in st or h not in C: return 0
    l = 0 if not C[h]['refs'] else 1+max(level(x,st+(h,)) for x in C[h]['refs'])
    lev[h]=l; return l
sys.setrecursionlimit(100000)
for h in C: C[h]['level']=level(h)
pickle.dump(C,open(S/'layer'/'clus.pkl','wb'))
dup=[c for c in C.values() if len(c['files'])>=2 and not c['trivial'] and c['n']>=4]
print('shapes',len(C),'| shapes defined in >=2 files (non-trivial):',len(dup),'covering',len({k for c in dup for k in c['ks']}),'declarations in',len({m for c in dup for m in c['files']}),'files, works',len(set().union(*[c['works'] for c in dup])))
for t in (3,5,10,20): print(' duplicated shapes with >=',t,'works:',sum(1 for c in dup if len(c['works'])>=t))
print('levels of duplicated shapes:',sorted(Counter(c['level'] for c in dup).items()))
print('layers of duplicated shapes:',Counter(max(c['layers'],key=c['layers'].get) for c in dup))
if len(sys.argv)>2:
  for L in range(0,4):
    print(f'\n===== level {L}')
    for c in sorted([c for c in dup if c['level']==L],key=lambda c:-len(c['works']))[:int(sys.argv[2])]:
        print(f"{len(c['works']):3d}w {len(c['files']):3d}f {dict(c['layers'])} {[n for n,_ in c['names'].most_common(3)]}\n        {c['s'][:200]}")
