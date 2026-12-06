"""Demand and PageRank per declaration.

File-level demand credits every declaration of a file with every work that imports the file.
Here the graph is refined: a theorem points to the declarations whose names its statement writes
(among the definition files it imports), a declaration points to the declarations its own text writes.
  works(d) = works with a goal/milestone theorem that reaches d in this graph
  pr(d)    = personalised PageRank on this graph; restart mass split evenly over works, then over
             the goal/milestone theorems of a work; damping 0.85
"""
import re, sys, pickle, json
from collections import defaultdict
from pathlib import Path
S = Path(sys.argv[1]); ROOT = Path(json.load(open(S / 'config.json'))['root']); R = pickle.load(open(S / 'rank.pkl', 'rb')); ch, work_seeds = R['ch'], R['work_seeds']
decls = pickle.load(open(S / 'layer' / 'raw.pkl', 'rb'))['decls']
IDENT = re.compile(r"[^\W\d][\w'!?₀-₉]*(?:\.[^\W\d][\w'!?₀-₉]*)*")
def words(t): return {y for x in IDENT.findall(t) for y in x.split('.')}
names = defaultdict(set)
for (m, n) in decls: names[m].add(n.split('.')[-1])
def file_words(mod):
    kind, stem = mod.split('.', 1)
    p = ROOT / kind / (stem + '.lean')
    if not p.exists(): return set()
    t = p.read_text(errors='replace'); i = t.find('\nimport'); t = t[i:] if i >= 0 else t
    t = re.sub(r'/-.*?-/', '', t, flags=re.S); t = re.sub(r'--[^\n]*', '', t)
    return words(t)
below = {}
def defs_below(m):
    if m not in below:
        seen, st = set(), [m]
        while st:
            for c in ch.get(st.pop(), ()):
                if c.startswith('Definitions.') and c not in seen: seen.add(c); st.append(c)
        below[m] = seen
    return below[m]
edges = {}
def succ(v):
    if v not in edges:
        if isinstance(v, str):                      # a theorem file
            w = file_words(v)
            edges[v] = [c for c in ch.get(v, ()) if c.startswith('Theorems.')] + [(f, n) for f in defs_below(v) for n in names.get(f, set()) & w]
        else:                                       # a declaration
            f0, n0 = v
            w = words(decls[v]['raw']) if v in decls else set()
            edges[v] = [(f, n) for f in [f0] + sorted(defs_below(f0)) for n in names.get(f, set()) & w if (f, n) != (f0, n0.split('.')[-1])]
    return edges[v]
key = {(m, n.split('.')[-1]): (m, n) for (m, n) in decls}       # last name component -> declaration key
def norm(v): return v if isinstance(v, str) else key.get(v, v)
dw = defaultdict(set)
restart = defaultdict(float)
for w, seeds in work_seeds.items():
    seen, st = set(seeds), list(seeds)
    while st:
        for c in map(norm, succ(st.pop())):
            if c not in seen: seen.add(c); st.append(c)
    for v in seen:
        if not isinstance(v, str): dw[v].add(w)
    for s in seeds: restart[s] += 1.0 / len(work_seeds) / len(seeds)
pr = dict(restart)
for it in range(50):
    nxt = defaultdict(float)
    for v, x in pr.items():
        cs = succ(v) if v in edges else ()
        for c in cs: nxt[norm(c)] += 0.85 * x / len(cs)
    tot = sum(nxt.values())
    for k, r in restart.items(): nxt[k] += (1 - tot) * r
    pr = nxt
pickle.dump(dict(dw=dict(dw), pr={k: v for k, v in pr.items() if not isinstance(k, str)}, tpr={k: v for k, v in pr.items() if isinstance(k, str)}),
            open(S / 'layer' / 'dwork.pkl', 'wb'))
print('declarations', len(decls), 'reached from a goal or milestone', len(dw), 'by >=3 works', sum(1 for v in dw.values() if len(v) >= 3), 'by >=8 works', sum(1 for v in dw.values() if len(v) >= 8))
