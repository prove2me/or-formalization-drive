"""Review sheets, and the reading of the reviewer's verdicts.

  review.py sheet <S> <run dir>      writes <run dir>/review/*.md : one entry per candidate, with its
                                     numbers, the text that would enter the Core, and what Lean said
  review.py read  <S> <run dir>      reads <run dir>/review.txt -> <S>/layer/review.json ; fails while a
                                     candidate has no verdict

A line of review.txt:   <id> <keep|drop|rename:NewName> <one sentence>
Every candidate is read by the reviewer; nothing enters the Core without a verdict line.
"""
import pickle, sys, re, json
from collections import Counter
from pathlib import Path
mode, S, RUN = sys.argv[1], Path(sys.argv[2]), Path(sys.argv[3])
plan = pickle.load(open(RUN / 'plan.pkl', 'rb')); sel = pickle.load(open(S / 'layer' / 'sel.pkl', 'rb'))
ids = [h for h in sel['picked'] if h in plan] + ['T%03d' % i for i in range(len(sel['thm']))]
if mode == 'read':
    rev, miss = {}, []
    for l in (RUN / 'review.txt').read_text().splitlines():
        m = re.match(r'(\S+)\s+(keep|drop|rename:(\S+))\s*(.*)', l)
        if m: rev[m.group(1)] = dict(verdict='drop' if m.group(2) == 'drop' else 'keep', note=m.group(4).strip(), **({'name': m.group(3)} if m.group(3) else {}))
    miss = [i for i in ids if i not in rev]
    if miss: sys.exit(f'{len(miss)} candidates without a verdict, first: {miss[:5]}')
    old = json.load(open(S / 'layer' / 'review.json')) if (S / 'layer' / 'review.json').exists() else {}
    for i, v in rev.items(): v.update({k: x for k, x in old.get(i, {}).items() if k in ('rep', 'text') and k not in v})
    json.dump(rev, open(S / 'layer' / 'review.json', 'w'), indent=1, ensure_ascii=False)
    print('verdicts', len(rev), dict(Counter(v['verdict'] for v in rev.values())), 'renamed', sum(1 for v in rev.values() if 'name' in v)); sys.exit()
V = pickle.load(open(RUN / 'verdict.pkl', 'rb')); K = pickle.load(open(S / 'layer' / 'concepts.pkl', 'rb'))['concepts']
C = pickle.load(open(S / 'layer' / 'clus.pkl', 'rb')); R = pickle.load(open(S / 'rank.pkl', 'rb')); D = pickle.load(open(S / 'layer' / 'dwork.pkl', 'rb'))
(RUN / 'review').mkdir(exist_ok=True)
def body(text):
    i = text.find('namespace ORCore'); t = text[i:] if i >= 0 else text
    t = re.sub(r'namespace ORCore|noncomputable section|end ORCore|\nend\n|/--.*?-/', '', t, flags=re.S)
    return ' '.join(t.split())[:700]
out = []
for n, h in enumerate([h for h in sel['picked'] if h in plan]):
    p, c, v = plan[h], K[h], V['ver'][h]
    route = '; '.join(f'{l} #{r}' for l, r in sel['route'][h][:3]); top = ', '.join(f'{t} {k}' for t, k in c['topics'].most_common(4))
    how = 'lifted' if p['unified'] else 'adopted'
    e = [f"### {n + 1}. `{h}` {p['name']}  ({how}, layer {p['level']}, {p['kind']})",
         f"- picked by: {route} | topics: {top}",
         f"- candidate: {len(c['works'])} works, {len(c['files'])} files, {len(c['shapes'])} shapes | accepted by Lean: {len(v['works'])} works, {v['files']} files, {v['shapes']} shapes, {len(v['ks'])} of {len(p['bridges'])} bridges, tactics {dict(v['alts'])}" if p['unified'] else
         f"- {len(c['works'])} works | lives in `{p['mod']}` as `{p['full']}`",
         f"- names: {', '.join(f'{a} {b}' for a, b in p['names'])}" + (f" | built on: {', '.join(plan[r]['name'] for r in p['refs'])}" if p['refs'] else ''),
         f"- text: `{body(p['text'])}`"]
    acc = {pickle.loads(pickle.dumps(k)) for k in v['ks']}
    rest = [s for s in c['shapes'] if s != h and not any(k in acc for k in C[s]['ks'])][:2]
    for s in rest: e.append(f"- not accepted ({len(C[s]['files'])} files): `{C[s]['s'][:260]}`")
    out.append('\n'.join(e))
for i in range(0, len(out), 50): (RUN / 'review' / f'defs_{i // 50 + 1:02d}.md').write_text('\n\n'.join(out[i:i + 50]) + '\n')
tl = []
for i, m in enumerate(sel['thm']):
    f = Path('envs/0df444a/Theorems') / (m.split('.', 1)[1] + '.lean'); t = f.read_text(errors='replace')
    j = t.find('\ntheorem'); j = j if j >= 0 else t.find('\nlemma'); st = ' '.join(t[j:].split())[:600]
    route = '; '.join(f'{l} #{r}' for l, r in sel['thm_route'][m][:3])
    tl.append(f"### T{i:03d} {R['out'][m]['name']}\n- picked by: {route} | {len(R['users'][m])} works | PageRank {D['tpr'].get(m, 0) * 1e4:.2f}\n- text: `{st}`")
(RUN / 'review' / 'thms.md').write_text('\n\n'.join(tl) + '\n')
print('entries', len(out), '+', len(tl), 'theorems ->', RUN / 'review')
