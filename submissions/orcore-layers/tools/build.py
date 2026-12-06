"""Draft of the Core: for every picked concept either adopt its definition (it lives in one file) or
write one Core definition from the hub's best copy and one bridge per local copy.
A bridge states `local ↔ Core` (or `=`); its proof is a short list of tactics tried in order, Lean keeps the first that works.
usage: build.py <S> <run dir>"""
import pickle, sys, re, os, json, textwrap
from collections import defaultdict, Counter
from pathlib import Path
S = Path(sys.argv[1]); OUT = Path(sys.argv[2])
R = pickle.load(open(S / 'rank.pkl', 'rb')); users, ch = R['users'], R['ch']
decls = pickle.load(open(S / 'layer' / 'raw.pkl', 'rb'))['decls']
out = pickle.load(open(S / 'layer' / 'norm.pkl', 'rb'))
C = pickle.load(open(S / 'layer' / 'clus.pkl', 'rb'))
P_ = pickle.load(open(S / 'layer' / 'concepts.pkl', 'rb')); K, OF = P_['concepts'], P_['of']
cand = pickle.load(open(S / 'layer' / 'sel.pkl', 'rb'))['picked']
PRUNE = pickle.load(open(S / 'layer' / 'prune.pkl', 'rb')) if (S / 'layer' / 'prune.pkl').exists() else {}
CUR = json.load(open(S / 'layer' / 'review.json')) if (S / 'layer' / 'review.json').exists() else {}
TOK = re.compile(r":=|=>|ᵥ\*|\*ᵥ|⬝ᵥ|<\||\|>|∫⁻|[^\W\d][\w'!?₀-₉]*(?:\.[^\W\d][\w'!?₀-₉]*)*(?:\.\d+)*|\d+(?:\.\d+)?|\S")
IDENT = re.compile(r"(?<![\w'.₀-₉])[^\W\d][\w'!?₀-₉]*(?:\.[^\W\d][\w'!?₀-₉]*)*")
OPEN, CLOSE = '([{⟨⦃', ')]}⟩⦄'
CL = {'(': ')', '{': '}', '⦃': '⦄', '[': ']'}
BINDERS = {'∀', '∃', 'fun', 'λ', '∑', '∏', '∫', '∫⁻', '⨆', '⨅', '⋃', '⋂', '∃!'}
KEYW = {'fun', 'λ', 'if', 'then', 'else', 'let', 'have', 'show', 'from', 'by', 'at', 'with', 'match', 'do', 'in', 'where', 'Type', 'Sort', 'Prop', 'True', 'False', 'this', 'Fin', 'Matrix'}
WL = set('MeasureTheory ProbabilityTheory Filter ENNReal Topology Classical NNReal Finset Matrix BigOperators Set RealInnerProductSpace InnerProductSpace Pointwise Function Polynomial ContDiff Metric MvPolynomial Real unitInterval MatrixOrder SimpleGraph ComplexOrder Nat EReal Order BoundedContinuousFunction Asymptotics Interval intervalIntegral Bornology Convex LinearMap Module Complex List Multiset Fintype Equiv PMF Measure symmDiff Kernel scoped'.split())
def is_ident(x): return bool(re.match(r"[^\W\d]", x)) and x not in KEYW
def split_colon(tx):
    d = 0
    for i, c in enumerate(tx):
        if c in OPEN: d += 1
        elif c in CLOSE: d -= 1
        elif c == ':' and d == 0 and tx[i:i + 2] != ':=': return tx[:i], tx[i + 1:]
    return tx, None
def opens_of(d, classical=True):
    res = []
    for o in d['opens']:
        w = o.split()
        if w[-1] == 'in' or '(' in o or 'hiding' in o or 'renaming' in o: continue
        keep = [x for x in w[1:] if x in WL and (classical or x != 'Classical')]
        if [x for x in keep if x != 'scoped']: res.append('open ' + ' '.join(keep))
    seen = []; [seen.append(x) for x in res if x not in seen]
    return seen
def ctx(d):
    own, own_names = [], set()
    for br, tx in d['rawsig']:
        if br == '[': own.append((br, None, tx)); continue
        ns, ty = split_colon(tx)
        if ty is None: own.append((br, None, tx)); continue
        own.append((br, ns.split(), ty)); own_names |= set(ns.split())
    used = set(TOK.findall(d['rawrest'])) | {t for _, tx in d['rawsig'] for t in TOK.findall(tx)}
    used |= {t.split('.')[0] for t in used}
    varg = []
    for br, tx in d['rawvarg']:
        if br == '[': varg.append((br, None, tx)); continue
        ns, ty = split_colon(tx)
        if ty is not None: varg.append((br, ns.split(), ty))
    inc, changed = set(), True
    while changed:
        changed = False
        for i, g in enumerate(varg):
            for n in g[1] or ():
                if n in used and n not in own_names and (i, n) not in inc:
                    inc.add((i, n)); changed = True
                    t = set(TOK.findall(g[2])); used |= t | {x.split('.')[0] for x in t}
    incn = {n for _, n in inc}; allv = {n for g in varg for n in g[1] or ()}
    res = []
    for i, g in enumerate(varg):
        if g[1] is None:
            deps = {x.split('.')[0] for x in TOK.findall(g[2])} & allv
            if deps and deps <= incn and (g[0], None, g[2]) not in res: res.append((g[0], None, g[2]))
        else:
            ns = [n for n in g[1] if (i, n) in inc]
            if ns: res.append((g[0], ns, g[2]))
    return res + own
def render(groups): return ' '.join(f"{br}{' '.join(ns)} :{ty}{CL[br]}" if ns else f"{br}{ty}{CL[br]}" for br, ns, ty in groups)
def explicit(groups): return [n for br, ns, ty in groups if br == '(' and ns for n in ns]
byfile = defaultdict(dict)
for (m, n), d in decls.items(): byfile[m][n.split('.')[-1]] = d
defch = {m: [c for c in ch.get(m, ()) if c.startswith('Definitions.')] for m in byfile}
def scope(m, cache={}):
    if m not in cache:
        seen, st, sc = {m}, [m], {}
        while st:
            x = st.pop()
            for k, v in byfile.get(x, {}).items(): sc.setdefault(k, v)
            for c in defch.get(x, ()):
                if c not in seen: seen.add(c); st.append(c)
        cache[m] = sc
    return cache[m]
def bound(toks):
    names = set(); i = 0
    while i < len(toks):
        x = toks[i]
        if x in BINDERS:
            j, d, intype = i + 1, 0, False
            while j < len(toks):
                y = toks[j]
                if y in OPEN: d += 1
                elif y in CLOSE:
                    d -= 1
                    if d < 0: break
                    if d == 0: intype = False
                elif y in (',', '=>', '↦') and d == 0: break
                elif y in (':', '∈', '<', '≤', '≠', '>', '≥', '⊆'): intype = True
                elif not intype and is_ident(y) and '.' not in y: names.add(y)
                j += 1
        elif x == '{' and i + 2 < len(toks) and is_ident(toks[i + 1]) and toks[i + 2] in ('|', ':', '∈'): names.add(toks[i + 1])
        i += 1
    return names
# ---- names of the Core definitions
def works_of(m): return len(users.get(m, ()))
def general(k): return not any(x.startswith('Fin·') for x in out[k]['names'])
SIMP = 'funext_iff, Matrix.vecMul, Matrix.mulVec, dotProduct, stdSimplex, ge_iff_le, gt_iff_lt, mul_comm, and_assoc'
core = {}
taken = set()
for h in cand:
    c = C[h]; kc = K[h]
    if CUR.get(h, {}).get('verdict') == 'drop': continue
    def rkey(k):
        d = decls[k]; g = ctx(d); bt = ' '.join(ty for _, _, ty in g)
        STR = {'InnerProductSpace': 3, 'NormedAddCommGroup': 2, 'NormedSpace': 2, 'CompleteSpace': 2, 'StandardBorelSpace': 2, 'MeasurableSpace': 1, 'TopologicalSpace': 1, 'Nonempty': 1, 'LinearOrder': 1}
        strength = sum(STR.get(t, 0) for br, ns, ty in g if br == '[' for t in TOK.findall(ty))
        return (not general(k), strength, sum(1 for br, ns, _ in g if br == '['), any('Classical' in o for o in d['opens']), 'Type*' not in bt and 'Type' in bt, -works_of(k[0]), len(d['raw']))
    reps = sorted(c['ks'], key=rkey)
    name = CUR.get(h, {}).get('name')
    if not name:
        for n, _ in kc['names'].most_common():
            if n not in taken and re.match(r"[A-Za-z][\w']*$", n) and len(n) > 2: name = n; break
        if not name: name = kc['names'].most_common(1)[0][0] + '_' + h[:4]
    taken.add(name)
    core[h] = dict(h=h, name=name, reps=reps, unified=len(kc['files']) >= 2)
def level(h, st=()):
    v = core[h]
    if 'level' not in v:
        below = {OF.get(r) for r in C[h]['refs']} & set(core) - {h} - set(st)
        v['level'] = 1 + max(level(x, st + (h,)) for x in below) if below else 0
    return v['level']
for h in core: level(h)
def binder_order(k):
    """canonical names of the explicit binders, in the order they are written"""
    return [out[k]['names'].get(q) for q in explicit(ctx(decls[k]))]
def rewrite_refs(text, d, loc, imports, use_core=True, uses=None):
    sc = scope(d['mod']); res, last = [], 0
    for mo in IDENT.finditer(text):
        x = mo.group(0); head = x.split('.')[0]
        if x in KEYW or head in loc: continue
        tgt = sc.get(x.split('.')[-1])
        if tgt is None or (tgt['mod'], tgt['name']) == (d['mod'], d['name']): continue
        if '.' in x and not tgt['full'].endswith(x): continue
        tk = (tgt['mod'], tgt['name']); hh = out[tk]['h']
        # a reference becomes a Core reference when its target is a copy of a Core definition written with the same argument order
        if use_core and hh in core and core[hh]['unified'] and binder_order(tk) == binder_order(core[hh]['rep']):
            new = 'ORCore.' + core[hh]['name']; imports.add('Definitions.Def_ORCore_L%d_%s' % (core[hh]['level'], core[hh]['name']))
        else: new = '_root_.' + tgt['full']; imports.add(tgt['mod'])
        if uses is not None and tgt['kind'] in ('def', 'abbrev') and new not in uses: uses.append(new)
        res.append(text[last:mo.start()] + new); last = mo.end()
    return ''.join(res) + text[last:]
def local_defs(d, depth=2, acc=None):
    """the local definitions a declaration is written with (to be unfolded in a bridge proof)"""
    acc = [] if acc is None else acc
    sc = scope(d['mod'])
    for x in IDENT.findall(d['rawrest'] + ' ' + ' '.join(tx for _, tx in d['rawsig'])):
        tgt = sc.get(x.split('.')[-1])
        if tgt is None or (tgt['mod'], tgt['name']) == (d['mod'], d['name']) or tgt['kind'] not in ('def', 'abbrev'): continue
        if '.' in x and not tgt['full'].endswith(x): continue
        n = '_root_.' + tgt['full']
        if n not in acc and len(acc) < 10:
            acc.append(n)
            if depth: local_defs(tgt, depth - 1, acc)
    return acc
def core_file(v, rep):
    d = decls[rep]; g = ctx(d)
    loc = {n for _, ns, _ in g if ns for n in ns} | bound(TOK.findall(d['rawrest']))
    imports, uses = set(), []
    rest = rewrite_refs(d['rawrest'], d, loc, imports, uses=uses)
    g2 = [(br, ns, rewrite_refs(ty, d, loc, imports, uses=uses)) for br, ns, ty in g]
    kc = K[v['h']]
    names = ', '.join('`%s`' % n for n, _ in kc['names'].most_common(4))
    title = f"{v['name']}: one form for {len(kc['ks'])} local definitions ({len(kc['files'])} files, {len(kc['works'])} works)"
    stmt = f"Layer {v['level']} of the layered Core. Text taken from `{d['full']}` in `{d['mod']}`. Local definitions under names such as {names} are bridged to it one by one."
    head = f"-- Graph-refinement submission | Definitions.Def_ORCore_L{v['level']}_{v['name']}\n-- name    : ORCore_L{v['level']}_{v['name']}\n-- status  : Definition\n-- title:\n--   {title}\n-- statement:\n" + '\n'.join('--   ' + l for l in textwrap.wrap(stmt, 98, break_long_words=False, break_on_hyphens=False)) + '\n\n'
    imp = 'import Mathlib\n' + ''.join(f'import {i}\n' for i in sorted(imports)) + '\n'
    op = ''.join(o + '\n' for o in opens_of(d, classical=False))
    drop = set(PRUNE.get(v['h'], ()))
    g3 = [x for i, x in enumerate(g2) if i not in drop]
    doc = f"/-- One form for {len(kc['ks'])} local definitions ({names}). -/\n"
    sep = ' ' if rest.lstrip().startswith(':') else ''
    body = (op + '\n' if op else '') + f"namespace ORCore\n\nnoncomputable section\n\n{doc}{d['kind']} {v['name']} {render(g3)}{sep}{rest.strip()}\n\nend\n\nend ORCore\n"
    parts = dict(kind=d['kind'], groups=g2, rest=sep + rest.strip(), opens=op, imports=sorted(imports))
    return head + imp + body, g, parts, uses
def btypes(k):
    """canonical name -> type with names erased, read off the shape"""
    pre = out[k]['s'].split('⊢', 1)[0]
    return {m.group(1): re.sub(r'x\d+', 'x', re.sub(r'T\d+', 'T', m.group(2).strip())) for m in re.finditer(r'(x\d+):(.*?)(?= x\d+:|$)', pre.strip())}
def bridge(v, k, rep, repg, uses, n):
    d = decls[k]; g = ctx(d)
    loc_ = {n_ for _, ns, _ in g if ns for n_ in ns}
    for _, _, ty in g: loc_ |= bound(TOK.findall(ty))
    gq = [(br, ns, rewrite_refs(ty, d, loc_, set(), use_core=False)) for br, ns, ty in g]
    nr, nd = out[rep]['names'], out[k]['names']; inv = {c_: t for t, c_ in nd.items()}
    same = out[k]['h'] == out[rep]['h']
    if not same:      # another shape: pair the arguments by type, in the order they are written
        tr, td = btypes(rep), btypes(k); pool = defaultdict(list)
        for q in explicit(g):
            if nd.get(q) in td: pool[td[nd[q]]].append(nd[q])
        if sorted(tr[nr[q]] for q in explicit(repg) if nr.get(q) in tr) != sorted(t for t, cs in pool.items() for _ in cs): return None
    args = []
    for q in explicit(repg):
        c_, dim = nr.get(q), False
        if c_ is None:
            fk = [t for t in nr if t.startswith('Fin·') and q in re.findall(r"[\w']+", t[4:])]
            if fk and fk[0] == 'Fin·' + q: c_, dim = nr[fk[0]], True
            elif fk: return None
        if c_ is None: args.append('_'); continue
        if not same:
            if dim or c_.startswith('T') or c_ not in tr: args.append('_'); continue
            c_ = pool[tr[c_]].pop(0)
        t = inv.get(c_)
        if t is None: args.append('_'); continue
        if dim:
            if not t.startswith('Fin·'): return None
            a = t[4:]; args.append(a if re.match(r"[\w']+$", a) else f'({a})' if not a.startswith('(') else a)
        elif t.startswith('Fin·'): args.append(f'(Fin {t[4:]})')
        else: args.append(t)
    lhs = ' '.join(['_root_.' + d['full']] + explicit(g))
    rhs = ' '.join(['ORCore.' + v['name']] + args)
    isprop = out[k]['isprop']; rel = '↔' if isprop else '='
    U = ', '.join(['_root_.' + d['full'], 'ORCore.' + v['name']] + [u for u in local_defs(d) + uses if u != '_root_.' + d['full']])
    tag = f'TAG_{v["h"]}_{n}_'
    if isprop:
        alts = ['exact Iff.rfl', f'(simp only [{U}]; tauto; trace "{tag}p1")',
                f'(constructor <;> intro h <;> simp_all [{U}, {SIMP}] <;> done; trace "{tag}p2")',
                f'(simp [{U}, {SIMP}, and_comm, and_left_comm]; done; trace "{tag}p3")']
    else:
        alts = ['rfl', f'(simp only [{U}]; done; trace "{tag}p1")', f'(funext; simp [{U}, {SIMP}]; done; trace "{tag}p2")',
                f'(simp [{U}, {SIMP}]; done; trace "{tag}p3")', f'(simp only [{U}]; ring_nf; done; trace "{tag}p4")']
    proof = 'by\n  first\n' + ''.join(f'    | {a}\n' for a in alts)
    return dict(binders=render(gq), stmt=f'{lhs} {rel} {rhs}', opens=opens_of(d), isprop=isprop, mod=k[0], full=d['full'], proof=proof.rstrip(), alts=alts, same=same, key=list(k))
plan = {}
os.makedirs(OUT, exist_ok=True)
for h in core:
    ri = CUR.get(h, {}).get('rep', 0)
    core[h]['rep'] = core[h]['reps'][min(ri, len(core[h]['reps']) - 1)]
for h, v in sorted(core.items(), key=lambda t: t[1]['level']):
    kc = K[h]; rep = v['rep']; d = decls[rep]
    base = dict(name=v['name'], level=v['level'], rep=list(rep), unified=v['unified'], kind=d['kind'], members=len(kc['ks']), files=len(kc['files']), works=len(kc['works']),
                shapes=len(kc['shapes']), shape=C[h]['s'], names=kc['names'].most_common(5), refs=sorted({OF.get(r) for r in C[h]['refs']} & set(core) - {h}))
    if not v['unified']:
        plan[h] = dict(base, bridges=[], text=d['raw'].strip(), full=d['full'], mod=d['mod']); continue
    txt, repg, parts, uses = core_file(v, rep)
    bs = []
    if d['kind'] in ('def', 'abbrev'):
        for k in kc['ks']:
            if decls[k]['kind'] not in ('def', 'abbrev'): continue
            b = bridge(v, k, rep, repg, uses, len(bs))
            if b: bs.append(b)
    plan[h] = dict(base, parts=parts, text=txt, bridges=bs)
pickle.dump(plan, open(OUT / 'plan.pkl', 'wb'))
uni = [p for p in plan.values() if p['unified']]
print('picked', len(plan), '| adopted', len(plan) - len(uni), '| lifted', len(uni), '| bridges to try', sum(len(p['bridges']) for p in uni), 'of', sum(p['members'] for p in uni), 'members | levels', sorted(Counter(p['level'] for p in plan.values()).items()))
