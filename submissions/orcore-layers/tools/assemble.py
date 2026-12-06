"""Write the submission: the list of adopted definitions and theorems, and the bridges Lean accepted."""
import pickle, sys, os, re, json, textwrap, shutil
from collections import Counter, defaultdict
from pathlib import Path
RUN = Path(sys.argv[1]); SUB = Path(sys.argv[2]); PROJ = Path(sys.argv[3])
plan = pickle.load(open(RUN / 'plan.pkl', 'rb')); V = pickle.load(open(RUN / 'verdict.pkl', 'rb'))
S = RUN.parent.parent
sel = pickle.load(open(S / 'layer' / 'sel.pkl', 'rb')); K = pickle.load(open(S / 'layer' / 'concepts.pkl', 'rb'))['concepts']
R = pickle.load(open(S / 'rank.pkl', 'rb')); D = pickle.load(open(S / 'layer' / 'dwork.pkl', 'rb'))
REV = json.load(open(S / 'layer' / 'review.json'))
E = SUB / 'envs' / '0df444a'
for k in ('Theorems', 'Solutions'):
    shutil.rmtree(E / k, ignore_errors=True); os.makedirs(E / k)
def wrap(t): return '\n'.join('--   ' + l for l in textwrap.wrap(t, 98, break_long_words=False, break_on_hyphens=False))
def proof_of(b, j):
    """the tactic Lean accepted, without the marker that told us which one it was"""
    a = b['alts'][j]
    if j == 0: return a.replace('exact ', '')
    return 'by\n    ' + re.sub(r'; trace "[^"]*"\)$', '', a)[1:]
def picked_by(route): return [f'{l} #{r}' for l, r in route[:3]]
def topics(h): return [t for t, _ in K[h]['topics'].most_common(4)]
items, nb, used = [], 0, set()
for h in [h for h in sel['picked'] if h in plan]:
    p, v = plan[h], V['ver'][h]
    if len(v['works']) < 3: continue
    bl = []
    for i, b in enumerate(p['bridges']):
        if (h, i) not in V['ok']: continue
        loc = re.sub(r"[^\w]", '_', b['full'])
        name = f"ORCore.Bridge.{p['name']}.{loc}"; j = 2
        while name in used: name = f"ORCore.Bridge.{p['name']}.{loc}_{j}"; j += 1
        used.add(name); slug = name.replace('.', '_')
        imp = 'import Mathlib\n' + ''.join(f'import {m}\n' for m in dict.fromkeys([b['mod'], p['mod']])) + '\n' + ''.join(o + '\n' for o in b['opens']) + ('\n' if b['opens'] else '')
        what = 'predicate' if b['isprop'] else 'function'
        head = (f"-- Graph-refinement submission | Theorems.Thm_{slug}\n-- name    : {name}\n-- status  : Proved\n-- title:\n--   Bridge: `{b['full']}` is `{p['full']}`\n-- statement:\n"
                + wrap(f"The definition `{b['full']}` of `{b['mod']}` and the Core definition `{p['full']}` of `{p['mod']}` are the same {what}.") + '\n\n')
        sig = f"{b['binders']} :\n    {b['stmt']}"
        (E / 'Theorems' / f'Thm_{slug}.lean').write_text(head + imp + f"theorem {name} {sig} := by sorry\n")
        (E / 'Solutions' / f'Sol_{slug}.lean').write_text(f"-- Prove2me | solution 1 for {name}\n\n" + imp + f"theorem solution {sig} :=\n  {proof_of(b, V['ok'][(h, i)])}\n")
        bl.append(dict(name=name, local=b['full'], module=b['mod'], tactic=V['ok'][(h, i)])); nb += 1
    items.append(dict(id=h, name=p['full'], core_name=p['name'], module=p['mod'], item=R['out'][p['mod']]['id'], kind=p['kind'], level=p['level'],
                      works=len(v['works']), files=v['files'], shapes=v['shapes'], pagerank=round(K[h]['pr'] * 1e4, 3), topics=topics(h),
                      picked_by=picked_by(sel['route'][h]), local_names=[n for n, _ in p['names']], built_on=[plan[r]['name'] for r in p['refs']],
                      bridged=len(bl), bridges=bl, review=REV[h].get('note', '')))
thms = []
for i, m in enumerate(sel['thm']):
    r = REV['T%03d' % i]
    if r['verdict'] != 'keep': continue
    thms.append(dict(name=R['out'][m]['name'], module=m, item=R['out'][m]['id'], works=len(R['users'][m]), pagerank=round(D['tpr'].get(m, 0) * 1e4, 3),
                     picked_by=picked_by(sel['thm_route'][m]), review=r.get('note', '')))
lem = []
json.dump(dict(env='0df444a', definitions=items, theorems=thms, lemmas=lem), open(SUB / 'layers.json', 'w'), indent=1, ensure_ascii=False)
print('definitions', len(items), 'by level', sorted(Counter(x['level'] for x in items).items()), '| theorems', len(thms), '| bridges', nb, '| lemmas', len(lem))
