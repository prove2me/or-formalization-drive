"""Importance of every node of env 0df444a, measured from the theorems people care about.

seed set of a work = goal + milestone theorems of its missions
demand(v)  = number of works with a seed whose import cone contains v
pr(v)      = personalised PageRank: restart mass split evenly over works, then over the
             work's seeds; the walk follows imports (consumer -> dependency), damping 0.85
"""
import sys, json, re, pickle
from collections import defaultdict, Counter
from pathlib import Path
sys.path.insert(0, 'benchmark')
import or_bench as ob
ENV = '0df444a'
g = ob.Graph(); g.load_base(Path('.'))
nodes = [k for k in g.nodes if k[0] == ENV]
ch = defaultdict(list)
for (p, c) in g.edges:
    if p[0] == ENV: ch[p].append(c)
seeds = json.load(open('seeds.json')); mil = json.load(open('milestones.json'))
mem = {m: [r['theorem'] for r in rows if r.get('theorem')] for m, rows in mil['missions'].items()}
work_seeds = defaultdict(set)
for m in seeds['missions']:
    w = ob.work_of(m)
    for t in list(mem.get(m['id'], ())) + [m.get('goal')]:
        if t in g.by_id and g.by_id[t][0] == ENV: work_seeds[w].add(g.by_id[t])
users = defaultdict(set)
for w, ks in work_seeds.items():
    seen, st = set(ks), list(ks)
    while st:
        for c in ch.get(st.pop(), ()):
            if c not in seen: seen.add(c); st.append(c)
    for v in seen: users[v].add(w)
# owner works of a node: the works whose cones contain it, when only one -> private
W = len(work_seeds)
restart = defaultdict(float)
for w, ks in work_seeds.items():
    for k in ks: restart[k] += 1.0 / W / len(ks)
pr = dict(restart); d = 0.85
for it in range(60):
    nxt = defaultdict(float)
    for v, x in pr.items():
        cs = ch.get(v)
        if cs:
            s = d * x / len(cs)
            for c in cs: nxt[c] += s
    for k, r in restart.items(): nxt[k] += (1 - d) * r if False else 0
    # dangling mass and restart: restart vector
    tot = sum(nxt.values())
    for k, r in restart.items(): nxt[k] += (1 - tot) * r
    pr = nxt
out = {}
for k in nodes:
    n = g.nodes[k]
    out[k[1]] = dict(id=n['id'], name=n['name'], kind=n['kind'], status=n['status'],
                     demand=len(users.get(k, ())), pr=pr.get(k, 0.0), seed=k in restart,
                     nchild=len(ch.get(k, ())))
pickle.dump(dict(out=out, users={k[1]: v for k, v in users.items()}, ch={k[1]: [c[1] for c in v] for k, v in ch.items()},
                 work_seeds={w: [k[1] for k in v] for w, v in work_seeds.items()}), open(sys.argv[1], 'wb'))
print('works', W, 'nodes', len(nodes), 'seeds', len(restart))
for kind in ('definition', 'theorem'):
    ks = [m for m, r in out.items() if r['kind'] == kind]
    print(kind, len(ks), 'demand dist (0,1,2,3-4,5-9,10-19,20+):',
          [sum(1 for m in ks if lo <= out[m]['demand'] <= hi) for lo, hi in ((0,0),(1,1),(2,2),(3,4),(5,9),(10,19),(20,9999))])
    print(' top by demand:')
    for m in sorted(ks, key=lambda m: -out[m]['demand'])[:25]:
        print(f"   {out[m]['demand']:4d}  pr={out[m]['pr']*1e4:6.2f}  {out[m]['name']}")
    print(' top by pr:')
    for m in sorted(ks, key=lambda m: -out[m]['pr'])[:15]:
        print(f"   {out[m]['demand']:4d}  pr={out[m]['pr']*1e4:6.2f}  {out[m]['name']}")
