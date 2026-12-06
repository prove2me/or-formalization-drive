"""Read the Lean logs: which bridges hold, by which tactic, and what each concept is once only
the copies Lean accepted are counted."""
import pickle, sys, re
from collections import Counter, defaultdict
from pathlib import Path
RUN = Path(sys.argv[1]); plan = pickle.load(open(RUN / 'plan.pkl', 'rb')); idx = pickle.load(open(RUN / 'idx.pkl', 'rb'))
dw = pickle.load(open(RUN.parent / 'dwork.pkl', 'rb'))['dw']; norm = pickle.load(open(RUN.parent / 'norm.pkl', 'rb'))
byfile = defaultdict(list)
for (n, a, b), hi in idx.items(): byfile[n].append((a, b, hi))
ok, bad, why = {}, {}, Counter()
for n, ls in byfile.items():
    ls.sort(); log = (RUN / 'out' / f'B{n}.log').read_text() if (RUN / 'out' / f'B{n}.log').exists() else 'MISSING'
    errs = [(int(m.group(1)), m.group(2)) for m in re.finditer(r'B%d\.lean:(\d+):\d+: error(?:\([^)]*\))?: ([^\n]*(?:\n  [^\n]*)?)' % n, log)]
    fatal = 'MISSING' in log or (not errs and (RUN / 'out' / f'B{n}.rc').read_text().strip() != '0')
    alt = {(m.group(1), int(m.group(2))): int(m.group(3)) for m in re.finditer(r'^TAG_([0-9a-f]+)_(\d+)_p(\d)$', log, re.M)}
    first = ls[0][0]
    for a, b, hi in ls:
        e = [msg for l, msg in errs if a <= l <= b] or ([log[:200]] if fatal else []) or [msg for l, msg in errs if l < first - 3]
        if e: bad[hi] = e[0]; why[re.sub(r"'[^']*'|`[^`]*`", '_', e[0])[:90].replace('\n', ' ')] += 1
        else: ok[hi] = alt.get(hi, 0)
ver = {}
for h, p in plan.items():
    ks = [tuple(p['rep'])] + [tuple(b['key']) for i, b in enumerate(p['bridges']) if (h, i) in ok]
    works = set().union(*[dw.get(k, set()) for k in ks]) if ks else set()
    ver[h] = dict(ks=ks, files=len({m for m, _ in ks}), works=works, shapes=len({norm[k]['h'] for k in ks}),
                  alts=Counter(ok[(h, i)] for i, b in enumerate(p['bridges']) if (h, i) in ok))
pickle.dump(dict(ok=ok, bad=bad, ver=ver), open(RUN / 'verdict.pkl', 'wb'))
print('bridges ok', len(ok), 'failed', len(bad), '| by tactic', sorted(Counter(ok.values()).items()))
for k, v in why.most_common(10): print('  ', v, k)
cop = [h for h in plan if plan[h]['files'] >= 2]
print('concepts with copies', len(cop), '| at least one copy bridged', sum(1 for h in cop if ver[h]['files'] >= 2), '| a copy of another shape bridged', sum(1 for h in cop if ver[h]['shapes'] >= 2))
