"""Concept candidates: shapes that may be one definition written in different ways.

Two shapes are put in one candidate when they take the same arguments (same multiset of argument
types and same kind of result) and carry the same name stem (`IsStationary`, `isStationary'`,
`Stationary` -> `stationary`). This is only a proposal: Lean decides later, copy by copy, whether
the copy is equivalent to the hub (the member shape with the largest demand).
Each candidate gets its demand (works), PageRank and topics (tags of the works that use it).
"""
import pickle, re, sys, json
from collections import Counter, defaultdict
from pathlib import Path
S = Path(sys.argv[1]); CFG = json.load(open(S / 'config.json'))
MINT = int(sys.argv[2]) if len(sys.argv) > 2 else 0      # works a tag needs to become a topic; 0: 0.4% of the works, at least 8
R = pickle.load(open(S / 'rank.pkl', 'rb')); out, work_seeds = R['out'], R['work_seeds']
C = pickle.load(open(S / 'layer' / 'clus.pkl', 'rb')); D = pickle.load(open(S / 'layer' / 'dwork.pkl', 'rb')); dw, pr = D['dw'], D['pr']
def is_type_alias(c):
    b = c['s'].split('⊢', 1)[1].split()
    return (not c['s'].split('⊢')[0].strip() and (b[:1] in (['Type'], ['EuclideanSpace'], ['Set'], ['Finset']) or '→' in b and len(b) <= 8 and 'fun' not in b and '=>' not in b)) or b[:1] == ['Type']
def eligible(c):
    if c['trivial']: return False
    if c['kind'] in ('structure', 'class'): return True
    return c['kind'] in ('def', 'abbrev') and c['n'] >= 4 and not is_type_alias(c)
def sig(c):
    pre, body = c['s'].split('⊢', 1)
    bs = re.split(r'(?:^| )x\d+:', pre.strip())[1:]
    er = sorted(re.sub(r'x\d+', 'x', re.sub(r'T\d+', 'T', b.strip())) for b in bs)
    return (tuple(er), 'Prop' if c['isprop'] else 'data:' + (body.split() or [''])[0])
def stem(n):
    n = re.sub(r"[\d'_]+$", '', n); n = re.sub(r'^(is|Is)(?=[A-Z])', '', n); return n.lower()
E = [h for h, c in C.items() if eligible(c)]
par = {h: h for h in E}
def find(x):
    while par[x] != x: par[x] = par[par[x]]; x = par[x]
    return x
G = defaultdict(list)
for h in E:
    if C[h]['kind'] in ('def', 'abbrev'): G[sig(C[h])].append(h)
for s, hs in G.items():
    st = defaultdict(list)
    for h in hs:
        for n in C[h]['names']:
            if len(stem(n)) >= 4: st[stem(n)].append(h)
    for xs in st.values():
        for x in xs[1:]: par[find(x)] = find(xs[0])
comp = defaultdict(list)
for h in E: comp[find(h)].append(h)
# topics: a work carries a tag when at least a quarter of its goal/milestone theorems do
T = json.load(open(CFG['tags'])) if CFG['tags'] else {}; T = T.get('tags', T); SKIP = tuple(CFG['skip_tag_prefix'])
wt = defaultdict(set)
for w, ss in work_seeds.items():
    c = Counter(t for s in ss for t in T.get(out[s]['id'], T.get(s, [])) if not t.startswith(SKIP))
    for t, n in c.items():
        if 4 * n >= len(ss): wt[t].add(w)
topics = {t: v for t, v in wt.items() if len(v) >= (MINT or max(8, round(0.004 * len(work_seeds))))}
wtop = defaultdict(set)
for t, v in topics.items():
    for w in v: wtop[w].add(t)
def sworks(h):
    w = set()
    for k in C[h]['ks']: w |= dw.get(k, set())
    return w
K = {}
for hs in comp.values():
    sw = {h: sworks(h) for h in hs}
    hub = max(hs, key=lambda h: (len(sw[h]), len(C[h]['files']), C[h]['level'], h))
    works = set().union(*sw.values()); ks = [k for h in hs for k in C[h]['ks']]
    if not works: continue
    K[hub] = dict(hub=hub, shapes=sorted(hs, key=lambda h: -len(sw[h])), ks=ks, files={m for m, _ in ks}, works=works, hubworks=sw[hub],
                  pr=sum(pr.get(k, 0.0) for k in ks), level=C[hub]['level'], kind=C[hub]['kind'], isprop=C[hub]['isprop'],
                  names=Counter(n for h in hs for n in C[h]['names'].elements()),
                  topics=Counter(t for w in works for t in wtop.get(w, ())))
pickle.dump(dict(concepts=K, topics={t: len(v) for t, v in topics.items()}, topic_works=topics, of={h: hub for hub, c in K.items() for h in c['shapes']}), open(S / 'layer' / 'concepts.pkl', 'wb'))
multi = [c for c in K.values() if len(c['shapes']) > 1]
print('concept candidates', len(K), '| with several shapes', len(multi), '| topics', len(topics))
for t in (3, 5, 8): print(' candidates with >=', t, 'works:', sum(1 for c in K.values() if len(c['works']) >= t), 'by level', sorted(Counter(min(c['level'], 4) for c in K.values() if len(c['works']) >= t).items()))
