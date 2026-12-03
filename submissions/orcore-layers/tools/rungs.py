"""Second key: the shape with the carrier erased. Shapes that differ only in the carrier are rungs of one concept."""
import pickle, sys, re
from collections import defaultdict, Counter
from pathlib import Path
S=Path(sys.argv[1]); C=pickle.load(open(S/'layer'/'clus.pkl','rb'))
def k2(s):
    s=s.replace('EuclideanSpace ℝ ( T1 × T2 )','T1 → T2 → ℝ')
    s=re.sub(r'EuclideanSpace ℝ (T\d+)',r'( \1 → ℝ )',s)
    s=s.replace('tsum_','∑').replace('∫⁻','∫').replace('ENNReal','ℝ').replace('NNReal','ℝ')
    s=re.sub(r'\( ([^\s()]+) \)',r'\1',s)
    s=re.sub(r'(x\d+):\( ([^()]*) \)( |$)',r'\1:\2\3',s)
    s=re.sub(r'Set \( \( ([^()]*) \) \)',r'Set ( \1 )',s)
    return s
G=defaultdict(list)
for h,c in C.items():
    if c['kind'] not in ('def','abbrev') or c['trivial'] or c['n']<4: continue
    G[k2(c['s'])].append(h)
rows=[]
for k,hs in G.items():
    if len(hs)<2: continue
    w=set().union(*[C[h]['works'] for h in hs]); 
    if len(w)<5: continue
    rows.append((len(w),k,hs))
rows.sort(reverse=True)
print('concepts with more than one rung (same shape after erasing the carrier):',len(rows))
for w,k,hs in rows[:25]:
    print(f'{w:3d} works  {k[:120]}')
    for h in sorted(hs,key=lambda h:-len(C[h]['works'])):
        c=C[h]; print(f"       {len(c['works']):3d}w {len(c['files']):3d}f  {c['names'].most_common(1)[0][0]:16s} {c['s'][:110]}")
pickle.dump(rows,open(S/'layer'/'rungs.pkl','wb'))
