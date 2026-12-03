import pickle, sys, re
from collections import Counter, defaultdict
from pathlib import Path
RUN = Path(sys.argv[1]); plan = pickle.load(open(RUN / 'plan.pkl', 'rb')); idx = pickle.load(open(RUN / 'idx.pkl', 'rb'))
byfile = defaultdict(list)
for (n, a, b), hi in idx.items(): byfile[n].append((a, b, hi))
ok, bad, why = set(), {}, Counter()
for n, ls in byfile.items():
    ls.sort(); log = (RUN / 'out' / f'B{n}.log').read_text() if (RUN / 'out' / f'B{n}.log').exists() else 'MISSING'
    errs = [(int(m.group(1)), m.group(2)) for m in re.finditer(r'B%d\.lean:(\d+):\d+: error(?:\([^)]*\))?: ([^\n]*(?:\n  [^\n]*)?)' % n, log)]
    fatal = 'MISSING' in log or (not errs and (RUN / 'out' / f'B{n}.rc').read_text().strip() != '0')
    first = ls[0][0]
    for a, b, hi in ls:
        e = [msg for l, msg in errs if a <= l <= b] or ([log[:200]] if fatal else []) or [msg for l, msg in errs if l < first - 3]
        if e: bad[hi] = e[0]; why[re.sub(r"'[^']*'|`[^`]*`", '_', e[0])[:90].replace('\n', ' ')] += 1
        else: ok.add(hi)
pickle.dump(dict(ok=ok, bad=bad), open(RUN / 'verdict.pkl', 'wb'))
print('bridges ok', len(ok), 'failed', len(bad))
for k, v in why.most_common(12): print('  ', v, k)
per = Counter(h for h, _ in ok); tot = Counter()
for h, p in plan.items(): tot[h] = len(p['bridges'])
weak = [(plan[h]['name'], per[h], tot[h]) for h in plan if per[h] < tot[h]]
print('shapes fully bridged', sum(1 for h in plan if per[h] == tot[h]), 'of', len(plan)); print('partial:', weak)
