"""Write the submission: Core definitions that compiled, bridges that Lean accepted, hand-written lemmas."""
import pickle, sys, os, re, json, textwrap, shutil
from collections import Counter, defaultdict
from pathlib import Path
RUN = Path(sys.argv[1]); SUB = Path(sys.argv[2]); PROJ = Path(sys.argv[3])
sys.path.insert(0, str(RUN.parent)); import hand
plan = pickle.load(open(RUN / 'plan.pkl', 'rb')); V = pickle.load(open(RUN / 'verdict.pkl', 'rb'))
E = SUB / 'envs' / '0df444a'
for k in ('Definitions', 'Theorems', 'Solutions'):
    shutil.rmtree(E / k, ignore_errors=True); os.makedirs(E / k)
def wrap(t): return '\n'.join('--   ' + l for l in textwrap.wrap(t, 98, break_long_words=False, break_on_hyphens=False))
def built(mod): return (PROJ / '.lake/build/lib/lean' / (mod.replace('.', '/') + '.olean')).exists()
items, nb, used = [], 0, set()
for h, p in sorted(plan.items(), key=lambda x: (x[1]['level'], -x[1]['works'])):
    mod = f"Def_ORCore_L{p['level']}_{p['name']}"
    if not built('Definitions.' + mod): continue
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
        pr = b.get('proof') or ('Iff.rfl' if b['isprop'] else 'rfl')
        (E / 'Theorems' / f'Thm_{slug}.lean').write_text(head + imp + f"theorem {name} {sig} := by sorry\n")
        (E / 'Solutions' / f'Sol_{slug}.lean').write_text(f"-- Prove2me | solution 1 for {name}\n\n" + imp + f"theorem solution {sig} :=\n  {pr}\n")
        bl.append(dict(name=name, local=b['full'], module=b['mod'])); nb += 1
    items.append(dict(name='ORCore.' + p['name'], module='Definitions.' + mod, level=p['level'], carrier=p['layer'], origin='shape', shape=p['shape'],
                      taken_from=p['rep'][0], local_names=[n for n, _ in p['names']], copies=p['members'], files=p['files'], works=p['works'],
                      bridged=len(bl), bridges=bl))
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
json.dump(dict(env='0df444a', definitions=items, lemmas=lem), open(SUB / 'layers.json', 'w'), indent=1, ensure_ascii=False)
print('definitions', len(items), 'bridges', nb, 'lemmas', len(lem))
