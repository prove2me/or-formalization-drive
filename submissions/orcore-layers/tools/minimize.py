"""Which instance binders of a Core definition can go? Lean decides: one file, one variant per binder."""
import pickle, sys, re, subprocess, os
from pathlib import Path
RUN = Path(sys.argv[1]); PROJ = Path(sys.argv[2]); S = RUN.parent
plan = {h: p for h, p in pickle.load(open(RUN / 'plan.pkl', 'rb')).items() if p['unified']}
CL = {'(': ')', '{': '}', '⦃': '⦄', '[': ']'}
def render(groups): return ' '.join(f"{br}{' '.join(ns)} :{ty}{CL[br]}" if ns else f"{br}{ty}{CL[br]}" for br, ns, ty in groups)
env = dict(os.environ); env['PATH'] = os.path.expanduser('~/.elan/bin') + ':' + env['PATH']
lp = subprocess.run(['lake', 'env', 'printenv', 'LEAN_PATH'], cwd=PROJ, env=env, capture_output=True, text=True).stdout.strip(); env['LEAN_PATH'] = lp
def run(variants, tag):
    """variants: list of (key, parts, dropset) -> set of keys that compile"""
    imps = sorted({i for _, p, _ in variants for i in p['imports']})
    lines = ['import Mathlib'] + [f'import {i}' for i in imps] + ['']; at = []
    for n, (key, p, drop) in enumerate(variants):
        g = [x for i, x in enumerate(p['groups']) if i not in drop]
        lines += ['section'] + [o for o in p['opens'].split('\n') if o] + [f'namespace MT{n}', 'noncomputable section']
        start = '\n'.join(lines).count('\n') + 2
        lines += [f"{p['kind']} test {render(g)}{p['rest']}"]
        stop = '\n'.join(lines).count('\n') + 1
        lines += ['end', f'end MT{n}', 'end', '']
        at.append((start, stop, key))
    f = PROJ / 'Bridges' / f'_min_{tag}.lean'; f.write_text('\n'.join(lines))
    log = subprocess.run(['lean', str(f.relative_to(PROJ))], cwd=PROJ, env=env, capture_output=True, text=True).stdout
    errl = [int(m.group(1)) for m in re.finditer(r'\.lean:(\d+):\d+: error', log)]
    f.unlink()
    return {key for a, b, key in at if not any(a <= l <= b for l in errl)}
inst = {h: [i for i, (br, ns, ty) in enumerate(p['parts']['groups']) if br == '['] for h, p in plan.items()}
ok1 = run([((h, i), plan[h]['parts'], {i}) for h in plan for i in inst[h]], 'r1')
cand = {h: {i for i in inst[h] if (h, i) in ok1} for h in plan}
ok2 = run([(h, plan[h]['parts'], cand[h]) for h in plan if cand[h]], 'r2')
prune = {}
for h in plan:
    if not cand[h]: continue
    prune[h] = sorted(cand[h]) if h in ok2 else [min(cand[h])]
pickle.dump(prune, open(S / 'prune.pkl', 'wb'))
print('definitions with a removable instance binder', len(prune), 'binders removed', sum(len(v) for v in prune.values()), 'all-at-once failed for', [plan[h]['name'] for h in plan if cand[h] and h not in ok2])
