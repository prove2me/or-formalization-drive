"""Choose the candidates of the Core: definitions (concept candidates) and theorems.

Lists that take turns:
  global    every candidate used by >= 3 works, by PageRank (40% of the picks)
  one list per topic (a tag carried by >= 8 works): candidates used by >= 3 works of the topic and
            by >= 10% of them, by number of works of the topic, then PageRank (60% of the picks,
            shared between topics in proportion to the square root of their number of works)
A candidate taken by one list is skipped by the others. No project supplies more than 8% of the picks.
A theorem is a candidate when it is proved and lies in the cones of >= 3 works.
usage: select.py <S> <definitions to pick> <theorems to pick> [tags.json]
"""
import pickle, sys, re, math, json
from collections import Counter, defaultdict
from pathlib import Path
S = Path(sys.argv[1]); MD, MT = int(sys.argv[2]), int(sys.argv[3])
P = pickle.load(open(S / 'layer' / 'concepts.pkl', 'rb')); K, topics = P['concepts'], P['topics']
D = pickle.load(open(S / 'layer' / 'dwork.pkl', 'rb')); R = pickle.load(open(S / 'rank.pkl', 'rb'))
T = json.load(open(sys.argv[4] if len(sys.argv) > 4 else 'tags.json'))['tags']; out, work_seeds, users = R['out'], R['work_seeds'], R['users']
wt = defaultdict(set)
for w, ss in work_seeds.items():
    c = Counter(t for s in ss for t in T.get(out[s]['id'], []) if not t.startswith('p2o-'))
    for t, n in c.items():
        if 4 * n >= len(ss) and t in topics: wt[t].add(w)
tw = {t: math.sqrt(n) for t, n in topics.items()}; z = sum(tw.values())
def pick(pool, M):
    """pool: id -> dict(works, pr, project)"""
    lists = {'global': (0.4, sorted(pool, key=lambda i: -pool[i]['pr']))}
    for t, n in topics.items():
        need = max(3, math.ceil(0.1 * n))
        xs = [(len(c['works'] & wt[t]), c['pr'], i) for i, c in pool.items()]
        xs = sorted([x for x in xs if x[0] >= need], key=lambda x: (-x[0], -x[1]))
        if xs: lists['topic:' + t] = (0.6 * tw[t] / z, [i for _, _, i in xs])
    cap = max(5, int(0.08 * M)); perproj = Counter()
    picked, route, pos, n = [], defaultdict(list), Counter(), Counter()
    alive = set(lists)
    while len(picked) < M and alive:
        L = min(alive, key=lambda l: ((n[l] + 1) / lists[l][0], l))
        xs = lists[L][1]
        while pos[L] < len(xs) and (xs[pos[L]] in route or perproj[pool[xs[pos[L]]]['project']] >= cap):
            if xs[pos[L]] in route: route[xs[pos[L]]].append((L, pos[L] + 1))
            pos[L] += 1
        if pos[L] >= len(xs): alive.discard(L); continue
        i = xs[pos[L]]; picked.append(i); route[i].append((L, pos[L] + 1)); perproj[pool[i]['project']] += 1; n[L] += 1; pos[L] += 1
    return picked, dict(route), n
def dproject(c): return Counter(re.sub(r'^Definitions\.Def_', '', m).split('_')[0] for m in c['files']).most_common(1)[0][0]
dpool = {h: dict(works=c['works'], pr=c['pr'], project=dproject(c)) for h, c in K.items() if len(c['works']) >= 3}
picked, route, n = pick(dpool, MD)
tpool = {m: dict(works=users[m], pr=D['tpr'].get(m, 0.0), project=m.split('Thm_')[1].split('_')[0])
         for m, r in out.items() if r['kind'] == 'theorem' and r['status'] == 'Proved' and len(users.get(m, ())) >= 3}
tpicked, troute, tn = pick(tpool, MT)
pickle.dump(dict(picked=picked, route=route, thm=tpicked, thm_route=troute), open(S / 'layer' / 'sel.pkl', 'wb'))
print('definitions: picked', len(picked), 'of pool', len(dpool), '| by level', sorted(Counter(min(K[h]['level'], 4) for h in picked).items()),
      '| kinds', dict(Counter(K[h]['kind'] for h in picked)), '| in one file', sum(1 for h in picked if len(K[h]['files']) == 1),
      '| lists used', sum(1 for l in n if n[l]), '| global picks', n['global'])
print('theorems: picked', len(tpicked), 'of pool', len(tpool), '| lists used', sum(1 for l in tn if tn[l]), '| global picks', tn['global'])
