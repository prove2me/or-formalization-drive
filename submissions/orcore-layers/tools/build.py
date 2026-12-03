"""Layered Core from duplicated shapes: one Core definition per shape, one bridge per local copy."""
import pickle, sys, re, os, json, textwrap
from collections import defaultdict, Counter
from pathlib import Path
S = Path(sys.argv[1]); W = int(sys.argv[2]); OUT = Path(sys.argv[3])
R = pickle.load(open(S / 'rank.pkl', 'rb')); users, ch = R['users'], R['ch']
decls = pickle.load(open(S / 'layer' / 'raw.pkl', 'rb'))['decls']
out = pickle.load(open(S / 'layer' / 'norm.pkl', 'rb'))
C = pickle.load(open(S / 'layer' / 'clus.pkl', 'rb'))
cand = pickle.load(open(S / 'layer' / f'cand{W}.pkl', 'rb'))
PRUNE = pickle.load(open(S / 'layer' / 'prune.pkl', 'rb')) if (S / 'layer' / 'prune.pkl').exists() else {}
CUR = json.load(open(S / 'layer' / 'curate.json')) if (S / 'layer' / 'curate.json').exists() else {}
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
core = {}
taken = set()
order = sorted(cand, key=lambda h: (C[h]['level'], -len(C[h]['works'])))
for h in order:
    c = C[h]
    if CUR.get(h, {}).get('drop'): continue
    def rkey(k):
        d = decls[k]; g = ctx(d); bt = ' '.join(ty for _, _, ty in g)
        STR = {'InnerProductSpace': 3, 'NormedAddCommGroup': 2, 'NormedSpace': 2, 'CompleteSpace': 2, 'StandardBorelSpace': 2, 'MeasurableSpace': 1, 'TopologicalSpace': 1, 'Nonempty': 1, 'LinearOrder': 1}
        strength = sum(STR.get(t, 0) for br, ns, ty in g if br == '[' for t in TOK.findall(ty))
        return (not general(k), strength, sum(1 for br, ns, _ in g if br == '['), any('Classical' in o for o in d['opens']), 'Type*' not in bt and 'Type' in bt, -works_of(k[0]), len(d['raw']))
    reps = sorted(c['ks'], key=rkey)
    name = CUR.get(h, {}).get('name')
    if not name:
        for n, _ in c['names'].most_common():
            if n not in taken and re.match(r"[A-Za-z][\w']*$", n) and len(n) > 2: name = n; break
        if not name: name = c['names'].most_common(1)[0][0] + '_' + h[:4]
    taken.add(name)
    core[h] = dict(h=h, name=name, reps=reps, level=c['level'])
core = {h: v for h, v in core.items() if all(r in core or (r in C and len(C[r]['files']) == 1) for r in C[h]['refs'])}
def rewrite_refs(text, d, loc, imports, use_core=True):
    sc = scope(d['mod']); res, last = [], 0
    for mo in IDENT.finditer(text):
        x = mo.group(0); head = x.split('.')[0]
        if x in KEYW or head in loc: continue
        tgt = sc.get(x.split('.')[-1])
        if tgt is None or (tgt['mod'], tgt['name']) == (d['mod'], d['name']): continue
        if '.' in x and not tgt['full'].endswith(x): continue
        hh = out[(tgt['mod'], tgt['name'])]['h']
        if hh in core and use_core: new = 'ORCore.' + core[hh]['name']; imports.add('Definitions.Def_ORCore_L%d_%s' % (core[hh]['level'], core[hh]['name']))
        else: new = '_root_.' + tgt['full']; imports.add(tgt['mod'])
        res.append(text[last:mo.start()] + new); last = mo.end()
    return ''.join(res) + text[last:]
def core_file(v, rep):
    d = decls[rep]; g = ctx(d)
    loc = {n for _, ns, _ in g if ns for n in ns} | bound(TOK.findall(d['rawrest']))
    imports = set()
    rest = rewrite_refs(d['rawrest'], d, loc, imports)
    g2 = [(br, ns, rewrite_refs(ty, d, loc, imports)) for br, ns, ty in g]
    c = C[v['h']]
    lay = max(c['layers'], key=c['layers'].get)
    names = ', '.join('`%s`' % n for n, _ in c['names'].most_common(4))
    title = f"{v['name']}: the shared form of {len(c['ks'])} local definitions ({len(c['files'])} files, {len(c['works'])} works)"
    stmt = f"Layer {v['level']} of the layered Core. This definition has the same body as {len(c['ks'])} definitions of the base snapshot, written in {len(c['files'])} definition files under names such as {names}. Text taken from `{d['full']}` in `{d['mod']}`."
    head = f"-- Graph-refinement submission | Definitions.Def_ORCore_L{v['level']}_{v['name']}\n-- name    : ORCore_L{v['level']}_{v['name']}\n-- status  : Definition\n-- title:\n--   {title}\n-- statement:\n" + '\n'.join('--   ' + l for l in textwrap.wrap(stmt, 98, break_long_words=False, break_on_hyphens=False)) + '\n\n'
    imp = 'import Mathlib\n' + ''.join(f'import {i}\n' for i in sorted(imports)) + '\n'
    op = ''.join(o + '\n' for o in opens_of(d, classical=False))
    drop = set(PRUNE.get(v['h'], ()))
    g3 = [x for i, x in enumerate(g2) if i not in drop]
    doc = f"/-- Shared form of {len(c['ks'])} local definitions ({names}). -/\n"
    sep = ' ' if rest.lstrip().startswith(':') else ''
    body = (op + '\n' if op else '') + f"namespace ORCore\n\nnoncomputable section\n\n{doc}{d['kind']} {v['name']} {render(g3)}{sep}{rest.strip()}\n\nend\n\nend ORCore\n"
    parts = dict(kind=d['kind'], groups=g2, rest=sep + rest.strip(), opens=op, imports=sorted(imports))
    return head + imp + body, g, parts
def bridge(v, k, rep, repg):
    d = decls[k]; g = ctx(d)
    loc_ = {n for _, ns, _ in g if ns for n in ns}
    for _, _, ty in g: loc_ |= bound(TOK.findall(ty))
    gq = [(br, ns, rewrite_refs(ty, d, loc_, set(), use_core=False)) for br, ns, ty in g]
    nr, nd = out[rep]['names'], out[k]['names']; inv = {c_: t for t, c_ in nd.items()}
    args = []
    for q in explicit(repg):
        c_, dim = nr.get(q), False
        if c_ is None:
            fk = [t for t in nr if t.startswith('Fin·') and q in re.findall(r"[\w']+", t[4:])]
            if fk and fk[0] == 'Fin·' + q: c_, dim = nr[fk[0]], True
            elif fk: return None
        if c_ is None: args.append('_'); continue
        t = inv.get(c_)
        if t is None: args.append('_'); continue
        if dim:
            if not t.startswith('Fin·'): return None
            a = t[4:]; args.append(a if re.match(r"[\w']+$", a) else f'({a})' if not a.startswith('(') else a)
        elif t.startswith('Fin·'): args.append(f'(Fin {t[4:]})')
        else: args.append(t)
    lhs = ' '.join(['_root_.' + d['full']] + explicit(g))
    rhs = ' '.join(['ORCore.' + v['name']] + args)
    rel = '↔' if out[k]['isprop'] else '='
    return dict(binders=render(gq), stmt=f'{lhs} {rel} {rhs}', opens=opens_of(d), isprop=out[k]['isprop'], mod=k[0], full=d['full'])
plan = {}
os.makedirs(OUT, exist_ok=True)
for h, v in core.items():
    ri = CUR.get(h, {}).get('rep', 0)
    rep = v['reps'][min(ri, len(v['reps']) - 1)]
    txt, repg, parts = core_file(v, rep)
    bs = []
    for k in C[h]['ks']:
        if decls[k]['kind'] not in ('def', 'abbrev'): continue
        b = bridge(v, k, rep, repg)
        if b: bs.append(b)
    plan[h] = dict(parts=parts, name=v['name'], level=v['level'], text=txt, rep=list(rep), bridges=bs, members=len(C[h]['ks']), files=len(C[h]['files']), works=len(C[h]['works']),
                   layer=max(C[h]['layers'], key=C[h]['layers'].get), shape=C[h]['s'], names=C[h]['names'].most_common(5), refs=sorted(C[h]['refs']))
pickle.dump(plan, open(OUT / 'plan.pkl', 'wb'))
print('core shapes', len(plan), 'bridges', sum(len(p['bridges']) for p in plan.values()), 'of', sum(p['members'] for p in plan.values()), 'members; levels', sorted(Counter(p['level'] for p in plan.values()).items()))
