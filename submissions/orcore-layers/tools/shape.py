"""Shape of every definition: its text with local names renamed in order of first use and
type variables abstracted, so that two copies of one definition get the same key whatever they are called."""
import re, sys, pickle, hashlib
from collections import defaultdict, Counter
from pathlib import Path
ROOT = Path('envs/0df444a')
S = Path(sys.argv[1]); R = pickle.load(open(S / 'rank.pkl', 'rb'))
users, ch = R['users'], R['ch']
CMD = re.compile(r'^(?:@\[[^\]]*\]\s*)*(?:(?:noncomputable|private|protected|partial|unsafe|scoped|local)\s+)*'
                 r'(def|abbrev|structure|class|inductive|theorem|lemma|instance|namespace|section|end|variable|open|universe|'
                 r'notation|macro|syntax|attribute|set_option|omit|include|export|example|opaque|axiom|mutual|infix|infixl|infixr|prefix|postfix|#\w+)\b', re.M)
TOK = re.compile(r":=|=>|ᵥ\*|\*ᵥ|⬝ᵥ|<\||\|>|∫⁻|[^\W\d][\w'!?₀-₉]*(?:\.[^\W\d][\w'!?₀-₉]*)*(?:\.\d+)*|\d+(?:\.\d+)?|\S")
BINDERS = {'∀', '∃', 'fun', 'λ', '∑', '∏', 'tsum_', '∫', '∫⁻', '⨆', '⨅', '⋃', '⋂', '∃!'}
OPEN, CLOSE = '([{⟨⦃', ')]}⟩⦄'
def clean(t):
    i = t.find('\nimport'); t = t[i:] if i >= 0 else t
    t = re.sub(r'/-.*?-/', '', t, flags=re.S); t = re.sub(r'--[^\n]*', '', t)
    return t.replace('ℝ≥0∞', 'ENNReal').replace('ℝ≥0', 'NNReal').replace("∑'", 'tsum_ ')
def split_top(toks, sep):
    d = 0
    for i, x in enumerate(toks):
        if x in OPEN: d += 1
        elif x in CLOSE: d -= 1
        elif x == sep and d == 0: return toks[:i], toks[i + 1:]
    return toks, None
def groups(toks):
    """leading bracketed binder groups of a signature"""
    out, i = [], 0
    while i < len(toks) and toks[i] in '([{⦃':
        d, j = 0, i
        while j < len(toks):
            if toks[j] in OPEN: d += 1
            elif toks[j] in CLOSE:
                d -= 1
                if d == 0: break
            j += 1
        out.append((toks[i], toks[i + 1:j])); i = j + 1
    return out, toks[i:]
def raw_groups(text):
    out, i, n = [], 0, len(text)
    while True:
        while i < n and text[i].isspace(): i += 1
        if i >= n or text[i] not in '([{⦃': break
        d, j = 0, i
        while j < n:
            if text[j] in OPEN: d += 1
            elif text[j] in CLOSE:
                d -= 1
                if d == 0: break
            j += 1
        out.append((text[i], text[i + 1:j])); i = j + 1
    return out, text[i:]
def is_ident(x): return bool(re.match(r"[^\W\d]", x)) and x not in KEYW
KEYW = {'fun', 'λ', 'if', 'then', 'else', 'let', 'have', 'show', 'from', 'by', 'at', 'with', 'match', 'do', 'in', 'where', 'Type', 'Sort', 'Prop',
        'tsum_', 'True', 'False', 'this'}
decls = {}      # (module, name) -> dict
byfile = defaultdict(dict)
FILES = sorted((ROOT / 'Definitions').glob('*.lean')) + sorted(Path('submissions/orcore/envs/0df444a/Definitions').glob('*.lean'))
for p in FILES:
    mod = 'Definitions.' + p.stem
    t = clean(p.read_text(errors='replace'))
    starts = [(m.start(), m.group(1)) for m in CMD.finditer(t)] + [(len(t), 'end')]
    varg = []; ns = []; scopes = []; opens = []
    for (a, k), (b, _) in zip(starts, starts[1:]):
        seg = t[a:b]
        if k in ('namespace', 'section'):
            w = seg.split(); nm_ = w[1] if len(w) > 1 and k == 'namespace' else ''
            scopes.append((k, nm_, len(varg), len(opens)))
            if k == 'namespace': ns.append(nm_)
        if k == 'end' and scopes:
            kk, nm_, nv, no = scopes.pop(); del varg[nv:]; del opens[no:]
            if kk == 'namespace' and ns: ns.pop()
        if k == 'open': opens.append(' '.join(seg.split()))
        if k == 'variable':
            rg, _ = raw_groups(seg[seg.find('variable') + 8:]); varg += [(br, TOK.findall(tx), tx) for br, tx in rg]
        if k not in ('def', 'abbrev', 'structure', 'class'): continue
        toks = TOK.findall(seg); i = toks.index(k); name = toks[i + 1]; rest = toks[i + 2:]
        if k in ('structure', 'class'):
            sig, body = split_top(rest, 'where')
            if body is None: sig, body = split_top(rest, ':=')
        else:
            sig, body = split_top(rest, ':=')
        if body is None: body = []
        g, tail = groups(sig)
        mo = re.search(r'\b' + k + r'\s+' + re.escape(name), seg); rg, rrest = raw_groups(seg[mo.end():])
        ret = tail[1:] if tail[:1] == [':'] else tail
        d = dict(mod=mod, name=name, rawsig=rg, rawrest=rrest, opens=list(opens), rawvarg=[(br, tx) for br, _, tx in varg],  full='.'.join([x for x in ns if x] + [name]), nc=('noncomputable' in seg[:seg.find(k)] or 'noncomputable section' in t), raw=seg,  kind=k, groups=g, ret=ret, body=body, varg=[(br, tk) for br, tk, _ in varg], text=' '.join(seg.split()))
        decls[(mod, name)] = d; byfile[mod][name.split('.')[-1]] = d
print('declarations', len(decls), 'files', len(byfile), file=sys.stderr)
pickle.dump(dict(decls=decls), open(S / 'layer' / 'raw.pkl', 'wb'))
