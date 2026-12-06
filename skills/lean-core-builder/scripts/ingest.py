"""Read a library dump and the list of theorems people care about.

usage: ingest.py <S> --lib <dump> [--env <dir>] [--seeds seeds.json] [--milestones milestones.json]
                 [--works works.json] [--tags tags.json] [--skip-tag-prefix p2o-]

The dump:  <dump>/MANIFEST.json (optional) and <dump>/envs/<env>/ with index-*.jsonl, graph-*.jsonl and the
folders Definitions, Theorems, Solutions (see references/inputs.md). One run handles one environment:
files of two Mathlib revisions cannot be imported together.

Seeds, either form (both may be given):
  --seeds / --milestones   missions with their goal theorem, and the milestone theorems of every mission;
                           missions that are parts of one book or paper form one work
  --works                  {"<work>": ["<item id or module>", ...]}
Missing options are looked for in <dump> under their default file names.

Writes <S>/rank.pkl  (ch: imports, work_seeds, users: works whose seeds reach a file, out: one row per item)
and    <S>/config.json (where the library is, which tags file, which tags to ignore).
"""
import sys, json, re, pickle, argparse
from collections import defaultdict, Counter
from pathlib import Path
ap = argparse.ArgumentParser(); ap.add_argument('S'); ap.add_argument('--lib', required=True)
for o in ('env', 'seeds', 'milestones', 'works', 'tags'): ap.add_argument('--' + o)
ap.add_argument('--skip-tag-prefix', action='append', default=None)
A = ap.parse_args(); S = Path(A.S); LIB = Path(A.lib).resolve()
def found(opt, name):
    p = Path(opt) if opt else LIB / name
    return p.resolve() if p.is_file() else None
man = json.loads((LIB / 'MANIFEST.json').read_text()) if (LIB / 'MANIFEST.json').is_file() else {}
envs = {e['dir']: e for e in man.get('environments', [])}
env = A.env or next((d for d, e in envs.items() if e.get('is_default')), None) or max((LIB / 'envs').iterdir(), key=lambda p: sum(1 for _ in p.glob('Theorems/*.lean'))).name
ROOT = LIB / 'envs' / env
def shards(kind):
    for f in sorted(ROOT.glob(f'{kind}-*.jsonl')):
        for line in f.open(encoding='utf-8'):
            if line.strip(): yield json.loads(line)
out, by_id, by_name = {}, {}, {}
for r in shards('index'):
    m = r['module']
    out[m] = dict(id=r.get('id'), name=r.get('theorem_name') or m.split('.', 1)[-1], kind='definition' if m.startswith('Definitions.') else 'theorem', status=r.get('status'))
    by_name.setdefault(out[m]['name'], m)
    if r.get('id'): by_id[r['id']] = m
ch = defaultdict(list)
for e in shards('graph'):
    p, c = (by_name.get(x) or (x if x in out else None) for x in (e['parent'], e['child']))
    if p and c and p != c and c not in ch[p]: ch[p].append(c)
def item(x): return by_id.get(x) or (x if x in out else None) or by_name.get(x)
PART = re.compile(r"\s+(?:[IVXLC]+|\d+|Part\s+\S+)\s*$")
work_seeds, lost = defaultdict(set), 0
seeds, mil, works = found(A.seeds, 'seeds.json'), found(A.milestones, 'milestones.json'), found(A.works, 'works.json')
if seeds:
    mem = {m: [r['theorem'] for r in rows if r.get('theorem')] for m, rows in json.load(open(mil))['missions'].items()} if mil else {}
    for m in json.load(open(seeds))['missions']:
        w = m.get('work') or PART.sub('', m['name'].split(':')[0].strip()).strip().lower()
        for t in list(mem.get(m['id'], ())) + [m.get('goal')]:
            if t and item(t): work_seeds[w].add(item(t))
            elif t: lost += 1
if works:
    for w, ts in json.load(open(works)).items():
        for t in ts:
            if item(t): work_seeds[w].add(item(t))
            else: lost += 1
if not work_seeds: sys.exit('no seed theorem found in this environment: give --seeds (and --milestones) or --works, see references/inputs.md')
users = defaultdict(set)
for w, ks in work_seeds.items():
    seen, st = set(ks), list(ks)
    while st:
        for c in ch.get(st.pop(), ()):
            if c not in seen: seen.add(c); st.append(c)
    for v in seen: users[v].add(w)
S.mkdir(parents=True, exist_ok=True); (S / 'layer').mkdir(exist_ok=True)
pickle.dump(dict(out=out, users=dict(users), ch=dict(ch), work_seeds={w: sorted(v) for w, v in work_seeds.items()}), open(S / 'rank.pkl', 'wb'))
tags = found(A.tags, 'tags.json')
json.dump(dict(lib=str(LIB), env=env, root=str(ROOT), tags=str(tags) if tags else None, skip_tag_prefix=A.skip_tag_prefix or ['p2o-'],
               mathlib_rev=envs.get(env, {}).get('mathlib_rev'), toolchain=envs.get(env, {}).get('toolchain')), open(S / 'config.json', 'w'), indent=1)
kinds = Counter(r['kind'] for r in out.values())
print('environment', env, '| items', dict(kinds), '| works', len(work_seeds), '| seeds', len({s for v in work_seeds.values() for s in v}), '| seeds not in this environment', lost,
      '| tags', 'yes' if tags else 'NO (topic lists will be empty)')
print('files reached from a seed:', len(users), '| definition files used by >= 3 works:', sum(1 for m, v in users.items() if m.startswith('Definitions.') and len(v) >= 3))
