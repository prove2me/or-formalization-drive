import pickle, sys, os, re
from collections import defaultdict
from pathlib import Path
RUN = Path(sys.argv[1]); PROJ = Path(sys.argv[2])
plan = pickle.load(open(RUN / 'plan.pkl', 'rb'))
os.makedirs(PROJ / 'Bridges', exist_ok=True)
for f in (PROJ / 'Bridges').glob('*.lean'): f.unlink()
targets = set(); per = defaultdict(list)
for h, p in plan.items():
    for i, b in enumerate(p['bridges']):
        per[b['mod']].append((h, i, b, p['mod'])); targets |= {b['mod'], p['mod']}
idx = {}
for n, (m, bs) in enumerate(sorted(per.items())):
    imps = sorted({c for _, _, _, c in bs} - {m})
    lines = ['import Mathlib', f'import {m}'] + [f'import {c}' for c in imps] + ['']
    for h, i, b, c in bs:
        lines.append('section'); [lines.append(o) for o in b['opens']]
        start = '\n'.join(lines).count('\n') + 2
        lines.append(f"theorem b_{h}_{i} {b['binders']} : {b['stmt']} := {b['proof']}")
        idx[(n, start, '\n'.join(lines).count('\n') + 1)] = (h, i)
        lines.append('end'); lines.append('')
    (PROJ / 'Bridges' / f'B{n}.lean').write_text('\n'.join(lines))
pickle.dump(idx, open(RUN / 'idx.pkl', 'wb'))
open(RUN / 'targets.txt', 'w').write('\n'.join(sorted(targets)))
print('batch files', len(per), 'lake targets', len(targets))
