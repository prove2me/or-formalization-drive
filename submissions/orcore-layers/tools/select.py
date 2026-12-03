import pickle, sys, re
from collections import defaultdict, Counter
from pathlib import Path
S=Path(sys.argv[1]); W=int(sys.argv[2])
C=pickle.load(open(S/'layer'/'clus.pkl','rb')); out=pickle.load(open(S/'layer'/'norm.pkl','rb'))
def is_type_alias(c):
    b=c['s'].split('⊢',1)[1].split()
    return (not c['s'].split('⊢')[0].strip() and (b[:1]==['Type'] or b[:1] in (['EuclideanSpace'],['Set'],['Finset']) or '→' in b and len(b)<=8 and 'fun' not in b and '=>' not in b)) or b[:1]==['Type']
def eligible(c): return c['kind'] in ('def','abbrev') and len(c['files'])>=2 and not c['trivial'] and c['n']>=4 and not is_type_alias(c)
core={}
changed=True
cand={h for h,c in C.items() if eligible(c) and len(c['works'])>=W}
# a candidate stays if each reference is a candidate, or a shape that lives in one file only (an existing shared definition)
while changed:
    changed=False
    for h in list(cand):
        for r in C[h]['refs']:
            if r in cand: continue
            if r in C and len(C[r]['files'])==1: continue
            if r in C and eligible(C[r]): cand.add(r); changed=True; continue   # pull in the duplicated definition it is built on
            cand.discard(h); changed=True; break
lv=Counter(); mem=0
for h in cand:
    lv[C[h]['level']]+=1; mem+=len(C[h]['ks'])
print('threshold',W,'core shapes',len(cand),'by level',sorted(lv.items()),'member declarations',mem,'files',len({m for h in cand for m in C[h]['files']}),'works',len(set().union(*[C[h]['works'] for h in cand])))
dropped=[C[h] for h,c in C.items() if eligible(c) and len(c['works'])>=W and h not in cand]
print('dropped (built on a duplicated structure):',len(dropped),[c['names'].most_common(1)[0][0] for c in sorted(dropped,key=lambda c:-len(c['works']))[:15]])
pickle.dump(cand,open(S/'layer'/f'cand{W}.pkl','wb'))
if len(sys.argv)>3:
    for c in sorted([C[h] for h in cand],key=lambda c:(c['level'],-len(c['works']))):
        print(f"L{c['level']} {len(c['works']):3d}w {len(c['files']):3d}f {max(c['layers'],key=c['layers'].get):9s} {[n for n,_ in c['names'].most_common(3)]}  {c['s'][:150]}")
