import pickle, sys, os, re
from collections import defaultdict
from pathlib import Path
RUN = Path(sys.argv[1]); PROJ = Path(sys.argv[2]); portfolio = len(sys.argv) > 3
plan = pickle.load(open(RUN / 'plan.pkl', 'rb'))
dd = RUN / 'defs'; os.makedirs(dd, exist_ok=True); os.makedirs(PROJ / 'Bridges', exist_ok=True)
for f in (PROJ / 'Bridges').glob('*.lean'): f.unlink()
for f in dd.glob('*.lean'): f.unlink()
targets = set(); per = defaultdict(list)
for h, p in plan.items():
    if not p['unified']: continue
    mod = f"Def_ORCore_L{p['level']}_{p['name']}"
    (dd / f'{mod}.lean').write_text(p['text'])
    link = PROJ / 'Definitions' / f'{mod}.lean'
    if link.is_symlink() or link.exists(): link.unlink()
    os.symlink((dd / f'{mod}.lean').resolve(), link)
    targets.add('Definitions.' + mod)
    for i, b in enumerate(p['bridges']):
        per[b['mod']].append((h, i, b, 'Definitions.' + mod)); targets.add(b['mod'])
idx = {}
for n, (m, bs) in enumerate(sorted(per.items())):
    imps = sorted({c for _, _, _, c in bs})
    lines = ['import Mathlib', f'import {m}'] + [f'import {c}' for c in imps] + ['']
    for h, i, b, c in bs:
        pr = b.get('proof') or ('Iff.rfl' if b['isprop'] else 'rfl')
        lines.append('section'); [lines.append(o) for o in b['opens']]
        start = '\n'.join(lines).count('\n') + 2
        lines.append(f"theorem b_{h}_{i} {b['binders']} : {b['stmt']} := {pr}")
        idx[(n, start, '\n'.join(lines).count('\n') + 1)] = (h, i)
        lines.append('end'); lines.append('')
    (PROJ / 'Bridges' / f'B{n}.lean').write_text('\n'.join(lines))
pickle.dump(idx, open(RUN / 'idx.pkl', 'wb'))
open(RUN / 'targets.txt', 'w').write('\n'.join(sorted(targets)))
print('core files', len(plan), 'batch files', len(per), 'lake targets', len(targets))
