"""Write the submission: Core definitions that compiled, bridges that Lean accepted, hand-written lemmas."""
import pickle, sys, os, re, json, textwrap, shutil
from collections import Counter, defaultdict
from pathlib import Path
RUN = Path(sys.argv[1]); SUB = Path(sys.argv[2]); PROJ = Path(sys.argv[3])
sys.path.insert(0, str(RUN.parent)); import hand
plan = pickle.load(open(RUN / 'plan.pkl', 'rb')); V = pickle.load(open(RUN / 'verdict.pkl', 'rb'))
S = RUN.parent.parent
sel = pickle.load(open(S / 'layer' / 'sel.pkl', 'rb')); K = pickle.load(open(S / 'layer' / 'concepts.pkl', 'rb'))['concepts']
R = pickle.load(open(S / 'rank.pkl', 'rb')); D = pickle.load(open(S / 'layer' / 'dwork.pkl', 'rb'))
REV = json.load(open(S / 'layer' / 'review.json'))
E = SUB / 'envs' / '0df444a'
for k in ('Definitions', 'Theorems', 'Solutions'):
    shutil.rmtree(E / k, ignore_errors=True); os.makedirs(E / k)
def wrap(t): return '\n'.join('--   ' + l for l in textwrap.wrap(t, 98, break_long_words=False, break_on_hyphens=False))
def built(mod): return (PROJ / '.lake/build/lib/lean' / (mod.replace('.', '/') + '.olean')).exists()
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
    common = dict(id=h, kind=p['kind'], level=p['level'], works=len(v['works']), pagerank=round(K[h]['pr'] * 1e4, 3), topics=topics(h), picked_by=picked_by(sel['route'][h]),
                  local_names=[n for n, _ in p['names']], built_on=[plan[r]['name'] for r in p['refs']], review=REV[h].get('note', ''))
    if not p['unified']:
        if len(v['works']) < 3: continue
        items.append(dict(common, name=p['full'], origin='adopted', module=p['mod'], item=R['out'][p['mod']]['id'])); continue
    mod = f"Def_ORCore_L{p['level']}_{p['name']}"
    if not built('Definitions.' + mod) or v['files'] < 2 or len(v['works']) < 3: continue
    (E / 'Definitions' / f'{mod}.lean').write_text(p['text'])
    bl = []
    for i, b in enumerate(p['bridges']):
        if (h, i) not in V['ok']: continue
        loc = re.sub(r"[^\w]", '_', b['full'])
        name = f"ORCore.Bridge.{p['name']}.{loc}"; j = 2
        while name in used: name = f"ORCore.Bridge.{p['name']}.{loc}_{j}"; j += 1
        used.add(name); slug = name.replace('.', '_')
        imp = f"import Mathlib\nimport {b['mod']}\nimport Definitions.{mod}\n\n" + ''.join(o + '\n' for o in b['opens']) + ('\n' if b['opens'] else '')
        what = 'predicate' if b['isprop'] else 'function'
        head = (f"-- Graph-refinement submission | Theorems.Thm_{slug}\n-- name    : {name}\n-- status  : Proved\n-- title:\n--   Bridge: `{b['full']}` is `ORCore.{p['name']}`\n-- statement:\n"
                + wrap(f"The local definition `{b['full']}` of `{b['mod']}` and the Core definition `ORCore.{p['name']}` are the same {what}.") + '\n\n')
        sig = f"{b['binders']} :\n    {b['stmt']}"
        (E / 'Theorems' / f'Thm_{slug}.lean').write_text(head + imp + f"theorem {name} {sig} := by sorry\n")
        (E / 'Solutions' / f'Sol_{slug}.lean').write_text(f"-- Prove2me | solution 1 for {name}\n\n" + imp + f"theorem solution {sig} :=\n  {proof_of(b, V['ok'][(h, i)])}\n")
        bl.append(dict(name=name, local=b['full'], module=b['mod'], tactic=V['ok'][(h, i)])); nb += 1
    items.append(dict(common, name='ORCore.' + p['name'], origin='lifted', module='Definitions.' + mod, shape=p['shape'], taken_from=p['rep'][0],
                      copies=len(v['ks']), files=v['files'], shapes=v['shapes'], bridged=len(bl), bridges=bl))
thms = []
for i, m in enumerate(sel['thm']):
    r = REV['T%03d' % i]
    if r['verdict'] != 'keep': continue
    thms.append(dict(name=R['out'][m]['name'], module=m, item=R['out'][m]['id'], works=len(R['users'][m]), pagerank=round(D['tpr'].get(m, 0) * 1e4, 3),
                     picked_by=picked_by(sel['thm_route'][m]), review=r.get('note', '')))
for d in hand.DEFS:
    mod = f"Def_ORCore_L{d['level']}_{d['name']}"
    head = f"-- Graph-refinement submission | Definitions.{mod}\n-- name    : ORCore_L{d['level']}_{d['name']}\n-- status  : Definition\n-- title:\n--   {d['title']}\n-- statement:\n{wrap(d['stmt'])}\n\n"
    (E / 'Definitions' / f'{mod}.lean').write_text(head + 'import Mathlib\n' + ''.join(f'import {i}\n' for i in d['imports']) + '\n' + d['body'])
    items.append(dict(name='ORCore.' + d['name'], module='Definitions.' + mod, level=d['level'], origin='hand', title=d['title']))
lem = []
for t in hand.T:
    slug = t['name'].replace('.', '_')
    imp = 'import Mathlib\n' + ''.join(f'import {i}\n' for i in t['imports']) + '\n'
    head = f"-- Graph-refinement submission | Theorems.Thm_{slug}\n-- name    : {t['name']}\n-- status  : Proved\n-- title:\n--   {t['title']}\n-- statement:\n{wrap(t['stmt'])}\n\n"
    (E / 'Theorems' / f'Thm_{slug}.lean').write_text(head + imp + f"theorem {t['name']}\n{t['sig']} := by sorry\n")
    (E / 'Solutions' / f'Sol_{slug}.lean').write_text(f"-- Prove2me | solution 1 for {t['name']}\n\n" + imp + f"theorem solution\n{t['sig']} :=\n{t['proof']}\n")
    lem.append(dict(name=t['name'], kind=t['kind'], title=t['title'], module='Theorems.Thm_' + slug))
json.dump(dict(env='0df444a', definitions=items, theorems=thms, lemmas=lem), open(SUB / 'layers.json', 'w'), indent=1, ensure_ascii=False)
print('definitions', len(items), dict(Counter(x['origin'] for x in items)), 'by level', sorted(Counter(x['level'] for x in items).items()), '| theorems', len(thms), '| bridges', nb, '| lemmas', len(lem))
