import re, sys, pickle, hashlib
from collections import defaultdict, Counter
from pathlib import Path
S = Path(sys.argv[1]); R = pickle.load(open(S / 'rank.pkl', 'rb')); users, ch = R['users'], R['ch']
decls = pickle.load(open(S / 'layer' / 'raw.pkl', 'rb'))['decls']
OPEN, CLOSE = '([{⟨⦃', ')]}⟩⦄'
BINDERS = {'∀', '∃', 'fun', 'λ', '∑', '∏', 'tsum_', '∫', '∫⁻', '⨆', '⨅', '⋃', '⋂', '∃!'}
KEYW = {'fun', 'λ', 'if', 'then', 'else', 'let', 'have', 'show', 'from', 'by', 'at', 'with', 'match', 'do', 'in', 'where', 'Type', 'Sort', 'Prop',
        'tsum_', 'True', 'False', 'this', 'Fin', 'Matrix'}
def is_ident(x): return bool(re.match(r"[^\W\d]", x)) and x not in KEYW
def split_top(toks, sep):
    d = 0
    for i, x in enumerate(toks):
        if x in OPEN: d += 1
        elif x in CLOSE: d -= 1
        elif x == sep and d == 0: return toks[:i], toks[i + 1:]
    return toks, None
def atom(toks, i):
    """end index (exclusive) of the atom starting at i"""
    if i >= len(toks): return i
    if toks[i] in OPEN:
        d = 0
        for j in range(i, len(toks)):
            if toks[j] in OPEN: d += 1
            elif toks[j] in CLOSE:
                d -= 1
                if d == 0: return j + 1
        return len(toks)
    if toks[i] == 'Fin': return atom(toks, i + 1)
    return i + 1
def rewrite(toks):
    """Matrix A B R -> A → B → R ;  Fin n -> one type atom"""
    out, i = [], 0
    while i < len(toks):
        x = toks[i]
        if x == 'Matrix':
            a = atom(toks, i + 1); b = atom(toks, a); c = atom(toks, b)
            if c > b > a > i + 1:
                out += ['('] + rewrite(toks[i + 1:a]) + ['→'] + rewrite(toks[a:b]) + ['→'] + rewrite(toks[b:c]) + [')']; i = c; continue
        if x == 'Fin' and i + 1 < len(toks):
            a = atom(toks, i + 1); out.append('Fin·' + ''.join(toks[i + 1:a])); i = a; continue
        out.append(x); i += 1
    return out
def bound(toks):
    """names bound inside a term"""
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
LAYER = [('measure', {'Measure', '∫', '∫⁻', 'Kernel', 'MeasurableSpace', 'ProbabilityMeasure', '∂', 'IsProbabilityMeasure', 'Measurable', 'AEMeasurable', 'Integrable', 'MeasurableSet', 'volume'}),
         ('countable', {'tsum_', 'HasSum', 'Summable', 'PMF'}),
         ('finite', {'∑', 'Fintype', 'Finset', 'Finite', 'univ', 'card'})]
SPACE = [('abstract', {'NormedAddCommGroup', 'InnerProductSpace', 'NormedSpace', 'Module', 'AddCommGroup', 'TopologicalSpace', 'MetricSpace', 'PseudoMetricSpace', 'SeminormedAddCommGroup', 'AddCommMonoid'}),
         ('coordinates', {'EuclideanSpace'})]
byfile = defaultdict(dict)
for (m, n), d in decls.items(): byfile[m][n.split('.')[-1]] = d
defch = {m: [c for c in ch.get(m, ()) if c.startswith('Definitions.')] for m in byfile}
scope_cache = {}
def scope(m):
    if m not in scope_cache:
        seen, st, sc = {m}, [m], {}
        while st:
            x = st.pop()
            for k, v in byfile.get(x, {}).items(): sc.setdefault(k, v)
            for c in defch.get(x, ()):
                if c not in seen: seen.add(c); st.append(c)
        scope_cache[m] = sc
    return scope_cache[m]
def canon(s):
    p = None
    while p != s:
        p = s
        s = re.sub(r'\( ([^\s()]+) \)', r'\1', s)                               # ( tok )
        s = re.sub(r'\( \( ([^()]*) \) \)', r'( \1 )', s)
        s = re.sub(r'\( ((?:x\d+ )+): T\d+ \)', lambda m: m.group(1).strip(), s)   # ( x : T )
        s = re.sub(r'((?:∀|∃|∑|tsum_|fun|∫|⨆|⨅) (?:x\d+ )+): T\d+ (,|=>)', r'\1\2', s)
        s = re.sub(r'(∀ (?:x\d+ )+), ∀ ((?:x\d+ )+),', r'\1\2,', s)
        s = re.sub(r'(∃ (?:x\d+ )+), ∃ ((?:x\d+ )+),', r'\1\2,', s)
        if s.startswith('( ') and s.endswith(' )'):
            d = 0; ok = True
            for i, c in enumerate(s.split(' ')):
                if c == '(': d += 1
                elif c == ')':
                    d -= 1
                    if d == 0 and i != len(s.split(' ')) - 1: ok = False; break
            if ok: s = s[2:-2]
    return s
memo = {}
def norm(d, stack=()):
    key = (d['mod'], d['name'])
    if key in memo: return memo[key]
    if key in stack: return None
    sc = scope(d['mod'])
    ret, body = rewrite(d['ret']), rewrite(d['body'])
    binders, tvars, inst = [], set(), []
    core = ret + body
    own = [x for _, g in d['groups'] for x in g]
    used_text = set(d['ret']) | set(d['body']) | set(own) | {x.split('.')[0] for x in d['body']}
    seen_b = set()
    cand = [(br, g, True) for br, g in d['varg']] + [(br, g, False) for br, g in d['groups']]
    for br, g, isvar in cand:
        g = rewrite(g)
        if isvar:
            ns0, _ = split_top(g, ':')
            if br != '[' and not (set(ns0) & used_text): continue
            if br != '[' and tuple(g) in seen_b: continue
            seen_b.add(tuple(g))
        if br == '[': inst.append(g); continue
        ns, ty = split_top(g, ':')
        if ty is None: continue
        if ty and ty[0] in ('Type', 'Sort'): tvars |= set(ns); continue
        for n in ns:
            if is_ident(n) or n == '_':
                binders[:] = [b for b in binders if b[0] != n]; binders.append((n, ty))
    if d['kind'] in ('structure', 'class'):
        dep = 0
        for i, x in enumerate(body):
            if x in OPEN: dep += 1
            elif x in CLOSE: dep -= 1
            elif x == ':' and dep == 0 and i and is_ident(body[i - 1]) and '.' not in body[i - 1]: binders.append((body[i - 1], ['FIELD']))
    names = {}; cnt = {'x': 0, 'T': 0}
    loc = {n for n, _ in binders}
    alltoks = core + [x for _, ty in binders for x in ty]
    loc |= bound(alltoks)
    def nm(x, kind):
        if x not in names: cnt[kind] += 1; names[x] = f'{kind}{cnt[kind]}'
        return names[x]
    def alias(tgt):
        """a type synonym such as `abbrev E (n : ℕ) := EuclideanSpace ℝ (Fin n)`: explicit binder names, or None"""
        if tgt['kind'] not in ('abbrev', 'def') or not (0 < len(tgt['body']) <= 12): return None
        if tgt['ret'] not in ([], ['Type'], ['Type', '*'], ['Type', '_']) or 'fun' in tgt['body']: return None
        if not ({'EuclideanSpace', 'Matrix', 'Fin', '→', '×', 'Set', 'Finset'} & set(tgt['body'])): return None
        ex = []
        bt = set(tgt['body'])
        for br, g in list(tgt['varg']) + list(tgt['groups']):
            ns_, ty = split_top(g, ':')
            if ty is None or br != '(': continue
            for q in ns_:
                if q in bt and q not in ex: ex.append(q)
        return ex if len(ex) <= 2 else None
    def conv(toks, depth=0):
        out, i = [], 0
        while i < len(toks):
            x = toks[i]; i += 1
            if x.startswith('Fin·'):
                out.append(nm(x, 'T')); continue
            if not is_ident(x): out.append(x); continue
            head = x.split('.')[0]
            if x in tvars: out.append(nm(x, 'T'))
            elif head in tvars: out.append(nm(head, 'T') + x[len(head):])
            elif x in loc: out.append(nm(x, 'x'))
            elif head in loc and '.' in x: out.append(nm(head, 'x') + x[len(head):])
            else:
                last = x.split('.')[-1]
                tgt = sc.get(last)
                if tgt is not None and '.' in x and not tgt['full'].endswith(x): tgt = None
                if tgt is not None and (tgt['mod'], tgt['name']) != key:
                    ex = alias(tgt) if depth < 3 else None
                    if ex is not None:
                        sub = {}
                        for q in ex:
                            a = atom(toks, i); sub[q] = toks[i:a]; i = a
                        if all(sub.values()) or not ex:
                            body_ = []
                            for y in tgt['body']: body_ += sub.get(y, [y])
                            out += ['('] + conv(rewrite(body_), depth + 1) + [')']; continue
                    r = norm(tgt, stack + (key,))
                    out.append('§' + (r['h'] if r else 'rec'))
                elif tgt is not None: out.append('§self')
                else: out.append(last)
        return out
    cb = conv(core)
    used = [(n, ty) for n, ty in binders if n in names]
    bl = sorted((names[n], conv(ty)) for n, ty in used)
    # a second pass so that names first met in binder types are stable
    seq = [f'{n}:' + canon(' '.join(ty)) for n, ty in bl] + ['⊢'] + [canon(' '.join(cb))]
    s = ' '.join(seq)
    flat = set(alltoks) | {x for g in inst for x in g}
    for n, ty in binders:
        if n in names: flat |= set(ty)
    lay = next((l for l, ks in LAYER if flat & ks or (l == 'finite' and any(x.startswith('Fin·') for x in flat))), 'none')
    sp = next((l for l, ks in SPACE if flat & ks), 'coordinates' if any(x.startswith('Fin·') for x in flat) and 'ℝ' in flat else 'none')
    r = dict(names=dict(names), h=hashlib.md5(s.encode()).hexdigest()[:10], s=s, n=len(cb), layer=lay, space=sp, isprop=(d['ret'][:1] == ['Prop']), nbind=len(bl))
    memo[key] = r
    return r
sys.setrecursionlimit(10000)
out = {}
for k, d in decls.items():
    r = norm(d)
    if r: out[k] = dict(r, kind=d['kind'], text=d['text'][:600], full=d['full'])
pickle.dump(out, open(S / 'layer' / 'norm.pkl', 'wb'))
cl = defaultdict(list)
for k, r in out.items(): cl[r['h']].append(k)
def works(ks): 
    w = set()
    for m, _ in ks: w |= users.get(m, set())
    return w
big = [(len(works(ks)), len({m for m, _ in ks}), h) for h, ks in cl.items() if out[ks[0]]['n'] >= 6]
big.sort(reverse=True)
print('decls', len(out), 'shapes', len(cl), 'shapes in >=2 files', sum(1 for h, ks in cl.items() if len({m for m, _ in ks}) >= 2),
      '>=5 works', sum(1 for w, f, h in big if w >= 5), '>=10 works', sum(1 for w, f, h in big if w >= 10))
for w, f, h in big[:70]:
    ks = cl[h]; nmc = Counter(n.split('.')[-1] for _, n in ks).most_common(3); lc = Counter(out[k]['layer'] for k in ks)
    print(f'{w:4d}w {f:4d}f {dict(lc)} {nmc}\n       {out[ks[0]]["s"][:230]}')
