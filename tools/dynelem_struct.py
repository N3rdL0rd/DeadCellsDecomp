#!/usr/bin/env python3
"""Replace `Array<DynElem>` struct fields with `Array<{...}>` anonymous-struct element types
whenever the element layout can be recovered from the original bytecode's virtual types.

The original cdb rows are anonymous structures; HL erases `Array<T>` to `hl.types.ArrayObj`
and keeps field reads as `ToVirtual`+`Field`.  Our `DynElem` abstract makes reads compile to
`_DynElem_Impl_.get(...)` calls the original never has.  A plain `{ var f: T; ... }` element
type yields ArrayObj AND direct `Field` accesses -- the original shape.

Recovery: for every `Array<DynElem>` field (at any nesting depth) we collect the set of
top-level field names read on its elements (for-loop vars, `arr[i].name`, casts) and match
it against the virtual structure layouts in hlboot.dat.  Ambiguous or unmatched fields keep
`DynElem`.

usage: dynelem_struct.py [--root deadcells/src/game] [--original hlboot.dat] [--dry]
"""
import argparse, pathlib, re, sys, json
from collections import defaultdict

sys.path.insert(0, str(pathlib.Path(__file__).resolve().parent))
from crashlink.core import Bytecode, Type  # noqa: E402

# ------------------------------------------------------------------ haxe side

def match_brace(t, i):
    d = 0
    instr = None
    esc = False
    k = i
    while k < len(t):
        c = t[k]
        if instr:
            if esc:
                esc = False
            elif c == '\\':
                esc = True
            elif c == instr:
                instr = None
        else:
            if c in '"\'':
                instr = c
            elif c == '{':
                d += 1
            elif c == '}':
                d -= 1
                if d == 0:
                    return k
        k += 1
    return -1

def split_top(body):
    parts = []
    d = 0
    instr = None
    esc = False
    last = 0
    for i, c in enumerate(body):
        if instr:
            if esc:
                esc = False
            elif c == '\\':
                esc = True
            elif c == instr:
                instr = None
        else:
            if c in '"\'':
                instr = c
            elif c in '{[(':
                d += 1
            elif c in '}])':
                d -= 1
            elif c == ';' and d == 0:
                parts.append(body[last:i])
                last = i + 1
    if body[last:].strip():
        parts.append(body[last:])
    return parts

VAR_RE = re.compile(r'^(?:(@:optional)\s+)?var\s+(\w+)(?:\([^)]*\))?\s*:\s*(.*)$', re.S)

def struct_fields(body):
    """Return [(name, type_text, optional_bool)] preserving @:optional."""
    out = []
    for p in split_top(body):
        m = VAR_RE.match(p.strip())
        if m:
            out.append((m.group(2), m.group(3).strip(), bool(m.group(1))))
    return out

def literal_names(lit):
    """lit includes braces."""
    return tuple(n for n, _, _ in struct_fields(lit[1:-1]))

TYPE_PREV = set(':(=<,')
TYPE_WORDS = {'in', 'as', 'is', 'return', 'case', 'new', 'typedef',
              'extends', 'implements', '->', 'catch', 'throw', 'else?'}

def type_position(t, i):
    """Is the '{' at i in type position (not a block/function body)?"""
    k = i - 1
    while k >= 0 and t[k] in ' \t\n':
        k -= 1
    if k < 0:
        return False
    c = t[k]
    if c in TYPE_PREV:
        return True
    if c == '>':
        # could be '->' or 'Array<...' handled by '<' anyway; '-> {' return type
        k2 = k - 1
        while k2 >= 0 and t[k2] in ' \t\n':
            k2 -= 1
        if k2 >= 0 and t[k2] == '-':
            return True
        return False
    # word before: scan back over identifier chars
    k2 = k
    while k2 >= 0 and (t[k2].isalnum() or t[k2] == '_'):
        k2 -= 1
    word = t[k2 + 1:k + 1]
    if word in TYPE_WORDS:
        return True
    # '->' arrow
    if t[k] == '>' and k >= 1 and t[k - 1] == '-':
        return True
    return False

def brace_pairs(t):
    """Return dict {open_idx: close_idx} for all braces in one pass."""
    pairs = {}
    stack = []
    instr = None
    esc = False
    for k, c in enumerate(t):
        if instr:
            if esc:
                esc = False
            elif c == '\\':
                esc = True
            elif c == instr:
                instr = None
        else:
            if c in '"\'':
                instr = c
            elif c == '{':
                stack.append(k)
            elif c == '}':
                if stack:
                    pairs[stack.pop()] = k
    return pairs

def find_struct_literals(t):
    """All `{ var ... }` TYPE literals containing Array<DynElem>."""
    res = []
    pairs = brace_pairs(t)
    for i, j in pairs.items():
        if t.find('Array<DynElem>', i, j) < 0:
            continue
        if not type_position(t, i):
            continue
        body = t[i + 1:j]
        if not re.match(r'\s*(?:@:optional\s+)?var\s+\w+', body):
            continue
        flds = struct_fields(body)
        if not flds:
            continue
        # every top-level member must be a var decl (rejects code blocks)
        parts = [p for p in split_top(body) if p.strip()]
        ok = True
        for p in parts:
            if not VAR_RE.match(p.strip()):
                ok = False
                break
        if not ok:
            continue
        res.append((i, j + 1, body, flds))
    return res

def strip_parens(s):
    s = s.strip()
    while s.startswith('('):
        d = 0
        ok = True
        for k, c in enumerate(s):
            if c == '(':
                d += 1
            elif c == ')':
                d -= 1
                if d == 0 and k != len(s) - 1:
                    ok = False
                    break
        if ok and d == 0:
            s = s[1:-1].strip()
        else:
            break
    return s

def split_path_safe(expr):
    parts = []
    d = 0
    instr = None
    last = 0
    for i, c in enumerate(expr):
        if instr:
            if c == instr:
                instr = None
        else:
            if c in '"\'':
                instr = c
            elif c in '[(':
                d += 1
            elif c in '])':
                d -= 1
            elif c == '.' and d == 0:
                parts.append(expr[last:i])
                last = i + 1
    parts.append(expr[last:])
    return [p for p in parts if p]

# Type descriptors:
#  ('lit', names, text)      struct literal value/type
#  ('arrlit', names, text)   Array<literal>
#  ('arrfield', key)         Array<DynElem> field; key=(root_names, path_tuple)
#  ('elem', key)             element struct of the array at key
#  ('fpath', key)            unresolved field path (root_names, path_tuple) -- array-ness TBD
#  ('simple',)               anything else

def make_key(root, fname):
    return (root, (fname,))

def field_type_of(cur, fname):
    """Type of field fname on struct value cur."""
    if cur[0] == 'lit':
        fields = LIT_FIELDS.get(cur[2])
        if fields is None:
            return None
        fd = fields.get(fname)
        if fd is None:
            return None
        return classify_field_type(fd[0] if isinstance(fd,tuple) else fd, cur, fname)
    if cur[0] == 'elem':
        root, path = cur[1]
        return ('fpath', (root, path + (fname,)))
    if cur[0] == 'fpath':
        root, path = cur[1]
        return ('fpath', (root, path + (fname,)))
    return None

def classify_field_type(ttext, cur, fname):
    ttext = ttext.strip()
    if ttext == 'Array<DynElem>':
        if cur[0] == 'lit':
            return ('arrfield', (cur[1], (fname,)))
        root, path = cur[1]
        return ('arrfield', (root, path + (fname,)))
    if ttext.startswith('{'):
        names = literal_names(ttext)
        if names:
            return ('lit', names, ttext)
        return ('simple',)
    if ttext.startswith('Null<') and ttext.endswith('>'):
        inner = ttext[5:-1].strip()
        if inner.startswith('{'):
            names = literal_names(inner)
            return ('lit', names, inner)
        return ('simple',)
    if ttext.startswith('Array<') and ttext.endswith('>'):
        inner = ttext[6:-1].strip()
        if inner.startswith('{'):
            names = literal_names(inner)
            return ('arrlit', names, inner)
        return ('simple',)
    return ('simple',)

def walk(cur, parts):
    for p in parts:
        mm = re.match(r'^(\w+)(?:\[(.*)\])?$', p)
        if not mm:
            return None
        fname, sub = mm.group(1), mm.group(2)
        ft = field_type_of(cur, fname)
        if ft is None:
            return None
        if sub is not None:
            # name[idx]: ft must be an array-ish
            if ft[0] == 'arrfield':
                cur = ('elem', ft[1])
                continue
            if ft[0] == 'arrlit':
                cur = ('lit', ft[1], ft[2])
                continue
            if ft[0] == 'fpath':
                cur = ('elem', ft[1])
                continue
            return None
        cur = ft
    return cur

def resolve_expr(expr, env):
    expr = strip_parens(expr)
    if not expr:
        return None
    parts = split_path_safe(expr)
    if not parts:
        return None
    base = parts[0]
    cm = re.match(r'^\(?cast\s+(.+?)\s*:\s*([^)]+)\)?$', base)
    if cm:
        ctype = cm.group(2).strip()
        lit = ctype if ctype.startswith('{') else ABSTRACT_STRUCT.get(ctype)
        if lit is not None:
            names = literal_names(lit)
            return walk(('lit', names, lit), parts[1:])
        # cast to non-struct: unknown
        return None
    m = re.match(r'^(\w+)\[(.*)\]$', base)
    indexed_base = False
    if m:
        base = m.group(1)
        indexed_base = True
    if base == 'this':
        if len(parts) < 2:
            return None
        cur = env.get(parts[1])
        if cur is None:
            return None
        return walk(cur, parts[2:])
    cur = env.get(base)
    if cur is None:
        return None
    if indexed_base:
        if cur[0] == 'arrfield':
            cur = ('elem', cur[1])
        elif cur[0] == 'arrlit':
            cur = ('lit', cur[1], cur[2])
        elif cur[0] == 'fpath':
            cur = ('elem', cur[1])
        else:
            return None
    return walk(cur, parts[1:])

ABSTRACT_STRUCT = {}  # 'Data.X' -> literal text of underlying struct
LIT_FIELDS = {}       # literal text -> {name: type_text}

def analyze_file(text, access, env, forced, pins):
    lits = find_struct_literals(text)
    lit_texts = set()
    for (s, e, body, flds) in lits:
        lit_texts.add(text[s:e])
    # all type-position struct literals (for Array<{lit}> env typing)
    pairs = brace_pairs(text)
    for i, j in pairs.items():
        if not type_position(text, i):
            continue
        body = text[i + 1:j]
        if not re.match(r'\s*(?:@:optional\s+)?var\s+\w+', body):
            continue
        lit_texts.add(text[i:j + 1])
    # declarations name : {lit}  and  name : Array<{lit}>
    for m in re.finditer(r'(\w+)\s*:\s*(\{)', text):
        name, bracepos = m.group(1), m.start(2)
        j = match_brace(text, bracepos)
        if j < 0:
            continue
        lit = text[bracepos:j + 1]
        if lit in lit_texts:
            env[name] = ('lit', literal_names(lit), lit)
    for m in re.finditer(r'(\w+)\s*:\s*Array<(\{)', text):
        name = m.group(1)
        bracepos = m.start(2)
        j = match_brace(text, bracepos)
        if j < 0:
            continue
        lit = text[bracepos:j + 1]
        if lit in lit_texts:
            env[name] = ('arrlit', literal_names(lit), lit)
    # for loops
    for m in re.finditer(r'for\s*\(\s*(\w+)\s+in\s+([^)]+)\)', text):
        var, expr = m.group(1), m.group(2).strip()
        t = resolve_expr(expr, env)
        if t is None:
            continue
        bi = text.find('{', m.end())
        if bi < 0:
            continue
        bj = match_brace(text, bi)
        if bj < 0:
            continue
        body = text[bi:bj + 1]
        key = None
        if t[0] == 'arrfield':
            key = t[1]
        elif t[0] == 'fpath':
            key = t[1]
        if key is not None:
            names = set(re.findall(r'\b' + re.escape(var) + r'\.(\w+)', body))
            # remove accesses that are method calls on non-struct? keep all
            if names:
                access[key].update(names)
            env[var] = ('elem', key)
        elif t[0] == 'arrlit':
            env[var] = ('lit', t[1], t[2])
        elif t[0] == 'lit':
            env[var] = ('lit', t[1], t[2])
    # direct indexing: <expr>.<field>[i].name  and <expr>[i].name
    for m in re.finditer(r'([A-Za-z_]\w*(?:\.[A-Za-z_]\w*|\[\d+\]|\[\w+\])*)\s*\.\s*([A-Za-z_]\w*)\s*\[[^\]]+\]\s*\.\s*([A-Za-z_]\w*)', text):
        recv, field, name = m.group(1), m.group(2), m.group(3)
        t = resolve_expr(recv + '.' + field, env)
        if t is not None and t[0] in ('arrfield', 'fpath'):
            access[t[1]].add(name)
    # cast element access: (cast EXPR : T).name where EXPR is elem of array
    for m in re.finditer(r'\(cast\s+([A-Za-z_]\w*(?:\.[A-Za-z_]\w*|\[\d+\])*)\s*:\s*Data\.(\w+)\)\s*\.\s*(\w+)', text):
        expr, dname, name = m.group(1), m.group(2), m.group(3)
        t = resolve_expr(expr, env)
        if t is not None and t[0] == 'elem':
            access[t[1]].add(name)
            forced[t[1]].add('Data.' + dname)
    # also (cast EXPR : Data.N) without trailing .name
    for m in re.finditer(r'\(cast\s+([A-Za-z_]\w*(?:\.[A-Za-z_]\w*|\[\d+\])*)\s*:\s*(Data\.\w+)\)', text):
        expr, dname = m.group(1), m.group(2)
        t = resolve_expr(expr, env)
        if t is not None and t[0] == 'elem':
            forced[t[1]].add(dname)
    # typed-array push pins: TYPEDARR.push(elemvar) where elemvar iterates a DynElem array
    for m in re.finditer(r'([A-Za-z_]\w*)\.push\(\s*([A-Za-z_]\w*)\s*\)', text):
        arrv, elemv = m.group(1), m.group(2)
        et = env.get(elemv)
        at = env.get(arrv)
        if et is not None and et[0] == 'elem' and at is not None and at[0] == 'arrlit':
            pins[et[1]] = at[2]
    # assignment pins: TARGET = elemvar where TARGET has a struct literal type
    for m in re.finditer(r'([A-Za-z_][\w.]*)\s*=\s*([A-Za-z_]\w*)\s*;', text):
        tgt, elemv = m.group(1), m.group(2)
        et = env.get(elemv)
        if et is None or et[0] != 'elem':
            continue
        tt = resolve_expr(tgt, env)
        if tt is not None and tt[0] == 'lit':
            pins[et[1]] = tt[2]

# ------------------------------------------------------------------ bytecode side

def load_virtuals(path):
    code = Bytecode.from_path(str(path))
    out = []
    for i, t in enumerate(code.types):
        if t.kind.value != Type.Kind.VIRTUAL.value:
            continue
        fields = []
        for f in t.definition.fields:
            ft = f.type.resolve(code)
            tidx = f.type.value if hasattr(f.type, 'value') else None
            inner = None
            if type(ft.definition).__name__ == 'Null':
                it = getattr(ft.definition, 'type', None)
                inner = it.value if hasattr(it, 'value') else None
            fields.append({
                'name': f.name.resolve(code),
                'kind': type(ft.definition).__name__,
                'tidx': tidx,
                'inner': inner,
            })
        names = tuple(x['name'] for x in fields)
        out.append({'i': i, 'names': names, 'fields': fields})
    return out, code

KIND_MAP = {'I32': 'Int', 'I64': 'hl.I64', 'F64': 'Float', 'F32': 'Float',
            'Bool': 'Bool', 'String': 'String', 'Bytes': 'haxe.io.Bytes',
            'Dyn': 'Dynamic', 'Void': 'Void'}

VINDEX = {}
OBJ_NAME = {}

def render_field(f, slots, depth, seen):
    k = f['kind']
    if k == 'Null':
        inner = slots.get(f.get('inner'))
        return 'Null<%s>' % (inner or 'Dynamic')
    if k in KIND_MAP:
        return KIND_MAP[k]
    if k == 'Virtual':
        vv = VINDEX.get(f['tidx'])
        if vv is None:
            return 'Dynamic'
        return render_virtual(vv, slots, depth + 1, seen)
    if k == 'Obj':
        nm = OBJ_NAME.get(f['tidx'], '')
        if nm == 'hl.types.ArrayObj':
            # array of virtual element: look up slot (parent_names, field)
            return 'Array<DynElem>'  # placeholder; resolved by caller via slots
        if nm == 'hl.types.ArrayDyn':
            return 'Array<Dynamic>'
        if nm in ('String', 'Bool', 'Int', 'Float'):
            return nm
        return 'Dynamic'
    return 'Dynamic'

def render_virtual(v, slots, depth=0, seen=None):
    if seen is None:
        seen = set()
    if depth > 8 or v['i'] in seen:
        return 'Dynamic'
    seen = seen | {v['i']}
    members = []
    for f in v['fields']:
        members.append('var %s: %s;' % (f['name'], render_field(f, slots, depth, seen)))
    return '{ ' + ' '.join(members) + ' }'

def main():
    ap = argparse.ArgumentParser()
    ap.add_argument('--root', default='deadcells/src/game')
    ap.add_argument('--original', default='hlboot.dat')
    ap.add_argument('--dry', action='store_true')
    a = ap.parse_args()

    virtuals, code = load_virtuals(a.original)
    by_names = defaultdict(list)
    for v in virtuals:
        by_names[v['names']].append(v)
    # also index by set for fallback
    by_set = defaultdict(list)
    for v in virtuals:
        by_set[frozenset(v['names'])].append(v)

    global VINDEX, OBJ_NAME
    vidx_by_i = {v['i']: v for v in virtuals}
    for i, t in enumerate(code.types):
        if t.kind.value == Type.Kind.VIRTUAL.value and i in vidx_by_i:
            VINDEX[i] = vidx_by_i[i]
        d = t.definition
        nm = getattr(d, 'name', None)
        if nm is not None:
            try:
                OBJ_NAME[i] = nm.resolve(code)
            except Exception:
                pass

    root = pathlib.Path(a.root)
    files = sorted(root.rglob('*.hx'))
    file_data = {}
    all_literals = {}
    for f in files:
        t = f.read_text(errors='surrogateescape')
        file_data[f] = t
        for (s, e, body, flds) in find_struct_literals(t):
            all_literals[t[s:e]] = flds

    global LIT_FIELDS, ABSTRACT_STRUCT
    for txt, flds in all_literals.items():
        LIT_FIELDS[txt] = {n:(tt,o) for n,tt,o in flds}
    # Data.hx abstracts: name -> underlying struct literal
    datahx = root / 'Data.hx'
    if datahx.exists():
        dt = datahx.read_text(errors='surrogateescape')
        for m in re.finditer(r'abstract\s+(\w+)\s*\((\{)', dt):
            name, bp = m.group(1), m.start(2)
            j = match_brace(dt, bp)
            if j > 0:
                ABSTRACT_STRUCT['Data.' + name] = dt[bp:j + 1]
                LIT_FIELDS[dt[bp:j + 1]] = {n:(tt,o) for n,tt,o in struct_fields(dt[bp + 1:j])}

    access = defaultdict(set)
    forced = defaultdict(set)
    pins = {}
    for f, t in file_data.items():
        env = {}
        analyze_file(t, access, env, forced, pins)

    print('literals:', len(all_literals), 'access keys:', len(access))

    # ---- resolution ----
    # access keys: (root_names, path_tuple).  Resolve each to a virtual element type.
    # A key's parent chain: root_names -> V0; each path step is an ArrayObj field whose
    # element is found via access[(current_parent_names, (step,))] re-keyed below.
    # We store access under full path; during resolution we also build alias
    # (parent_names,(field,)) -> acc for rendering.

    alias = {}   # (parent_names, field) -> set(names)
    elem_of = {} # (parent_names, field) -> virtual dict  (element type of that array field)
    resolving = {}

    def acc_for(root, path):
        return access.get((root, path))

    def match_virtual(acc, parent_v=None, fkeys=None):
        """Find virtual whose field names best match accessed set acc.
        Prefer candidates where every non-accessed field is Null-kind (optional),
        then fewest extra fields. fkeys: forced Data.N names pin the layout."""
        if fkeys:
            # a forced cast names the exact abstract; its struct names must equal v.names
            for dn in fkeys:
                lit = ABSTRACT_STRUCT.get(dn)
                if lit:
                    nn = literal_names(lit)
                    vs = by_names.get(nn) or by_set.get(frozenset(nn))
                    if vs:
                        return vs[0]
        if not acc:
            return None
        accs = frozenset(acc)
        cands = []
        for v in virtuals:
            ns = set(v['names'])
            if not accs <= ns:
                continue
            extra = ns - accs
            req_extra = sum(1 for f in v['fields']
                            if f['name'] in extra and f['kind'] != 'Null')
            cands.append(((req_extra, len(extra)), v))
        if not cands:
            return None
        cands.sort(key=lambda x: x[0])
        best = cands[0][0]
        bests = [v for d, v in cands if d == best]
        if len(bests) > 1:
            return None
        return bests[0]

    def resolve_key(key):
        """key=(root_names,path). Return virtual for the LAST array's element, and fill
        elem_of/alias for every prefix."""
        root, path = key
        if not path:
            return None
        if key in resolving:
            return resolving[key]
        resolving[key] = None  # cycle guard
        # find root virtual
        v0s = by_names.get(root)
        if not v0s:
            # try set match
            v0s = by_set.get(frozenset(root), [])
        if not v0s:
            resolving[key] = None
            return None
        cur = v0s[0]
        cur_names = cur['names']
        result = None
        for i, fname in enumerate(path):
            sub = path[:i + 1]
            acc = acc_for(root, sub)
            # element virtual of field fname in cur
            ev = None
            if key in pins:
                plit = pins[key]
                pnames = literal_names(plit)
                pvs = by_names.get(pnames) or by_set.get(frozenset(pnames))
                if pvs:
                    ev = pvs[0]
            if ev is None:
                ev = match_virtual(acc, cur, forced.get(key))
            if ev is None:
                # try alias from earlier resolutions
                ev = elem_of.get((cur_names, (fname,)))
            if ev is None:
                result = None
                break
            alias[(cur_names, (fname,))] = acc or set()
            elem_of[(cur_names, (fname,))] = ev
            cur = ev
            cur_names = ev['names']
            if i == len(path) - 1:
                result = ev
        resolving[key] = result
        return result

    # resolve all keys (fixpoint via recursion)
    nresolved = 0
    for key in list(access.keys()):
        r = resolve_key(key)
        if r is not None:
            nresolved += 1
    print('resolved keys:', nresolved, '/', len(access))
    for k, v in list(elem_of.items())[:40]:
        print('  elem', k[1], 'of', k[0][:3], '... ->', v['names'][:8])

    # ---- rewrite ----
    # For each unique literal text, produce rewritten text where every
    # `var f: Array<DynElem>` (at any depth inside the literal) is replaced by
    # `var f: Array<{rendered element}>` when resolvable.
    # We rewrite recursively: rewrite_type(ttext, names_context) where names_context is
    # the ordered names of the struct that directly contains the field.

    rewrite_cache = {}

    def render_elem_struct(v, depth=0, seen=None):
        """Render virtual v as { var f: T; ... } resolving array fields via elem_of."""
        if seen is None:
            seen = set()
        if depth > 8 or v['i'] in seen:
            return 'Dynamic'
        seen = seen | {v['i']}
        members = []
        for f in v['fields']:
            t = render_vfield(f, v, depth, seen)
            om = '@:optional ' if f['kind'] == 'Null' else ''
            members.append('%svar %s: %s;' % (om, f['name'], t))
        return '{ ' + ' '.join(members) + ' }'

    def render_vfield(f, parent_v, depth, seen):
        k = f['kind']
        if k == 'Null':
            inner = render_null_inner(f)
            return 'Null<%s>' % inner
        if k in KIND_MAP:
            return KIND_MAP[k]
        if k == 'Virtual':
            vv = VINDEX.get(f['tidx'])
            if vv is None:
                return 'Dynamic'
            return render_elem_struct(vv, depth + 1, seen)
        if k == 'Obj':
            nm = OBJ_NAME.get(f['tidx'], '')
            if nm == 'hl.types.ArrayObj':
                ev = elem_of.get((parent_v['names'], (f['name'],)))
                if ev is not None:
                    return 'Array<%s>' % render_elem_struct(ev, depth + 1, seen)
                return 'Array<DynElem>'
            if nm == 'hl.types.ArrayDyn':
                return 'Array<Dynamic>'
            if nm in ('String', 'Bool', 'Int', 'Float'):
                return nm
            return 'Dynamic'
        return 'Dynamic'

    def render_null_inner(f):
        # Null<T>: f['inner'] is tindex of T
        ti = f.get('inner')
        if ti is None:
            return 'Dynamic'
        t = code.types[ti]
        d = t.definition
        kn = type(d).__name__
        if kn in KIND_MAP:
            return KIND_MAP[kn]
        if kn == 'Virtual':
            vv = VINDEX.get(ti)
            return render_elem_struct(vv) if vv else 'Dynamic'
        if kn == 'Obj':
            nm = OBJ_NAME.get(ti, '')
            return nm if nm in ('String', 'Int', 'Float', 'Bool') else 'Dynamic'
        return 'Dynamic'

    def rewrite_type(ttext, names, depth=0):
        """Rewrite a field type text; names = ordered names of containing struct."""
        ttext = ttext.strip()
        if ttext == 'Array<DynElem>':
            ev = elem_of.get((names, ()))  # placeholder, real key below
            return ttext
        return ttext

    # The literal rewrite works on fields directly:
    def lit_virtual(lit):
        names = literal_names(lit)
        vs = by_names.get(names) or by_set.get(frozenset(names))
        return vs[0] if vs else None

    def rewrite_literal(lit):
        """lit = '{...}' text possibly containing Array<DynElem> at any depth."""
        if lit in rewrite_cache:
            return rewrite_cache[lit]
        body = lit[1:-1]
        v = lit_virtual(lit)
        names = v['names'] if v is not None else literal_names(lit)
        flds = struct_fields(body)
        out = []
        changed = False
        for (fname, ttext, opt) in flds:
            nt = rewrite_field_type(ttext, names, fname)
            if nt != ttext:
                changed = True
            om = '@:optional ' if opt else ''
            out.append('%svar %s: %s;' % (om, fname, nt))
        new = '{ ' + ' '.join(out) + ' }'
        rewrite_cache[lit] = new if changed else lit
        return rewrite_cache[lit]

    def rewrite_field_type(ttext, names, fname):
        ttext = ttext.strip()
        if ttext == 'Array<DynElem>':
            ev = elem_of.get((names, (fname,)))
            if ev is not None:
                return 'Array<%s>' % render_elem_struct(ev)
            return ttext
        if ttext.startswith('{'):
            return rewrite_literal(ttext)
        if ttext.startswith('Null<') and ttext.endswith('>'):
            inner = ttext[5:-1].strip()
            if inner.startswith('{'):
                return 'Null<%s>' % rewrite_literal(inner)
            if inner == 'Array<DynElem>':
                ev = elem_of.get((names, (fname,)))
                if ev is not None:
                    return 'Null<Array<%s>>' % render_elem_struct(ev)
            return ttext
        if ttext.startswith('Array<') and ttext.endswith('>'):
            inner = ttext[6:-1].strip()
            if inner.startswith('{'):
                return 'Array<%s>' % rewrite_literal(inner)
            if inner == 'DynElem':
                ev = elem_of.get((names, (fname,)))
                if ev is not None:
                    return 'Array<%s>' % render_elem_struct(ev)
            return ttext
        return ttext

    # elem_of keys are (parent_names,(field,)) only for depth-1; deeper paths resolved
    # into elem_of under the INTERMEDIATE parent names via alias re-keying. Ensure
    # alias entries also populate elem_of:
    for (pnames, fpath), acc in alias.items():
        if (pnames, fpath) not in elem_of:
            ev = match_virtual(acc)
            if ev is not None:
                elem_of[(pnames, fpath)] = ev

    # apply rewrites per file: replace each literal occurrence text
    total_lit = 0
    changed_lits = 0
    for txt in all_literals:
        nt = rewrite_literal(txt)
        total_lit += 1
        if nt != txt:
            changed_lits += 1
    print('rewritable literals:', changed_lits, '/', total_lit)

    if a.dry:
        return
    nfiles = 0
    for f, t in file_data.items():
        nt = t
        # replace longest literals first to avoid partial overlaps
        for txt in sorted(all_literals, key=len, reverse=True):
            if txt in nt:
                rt = rewrite_cache.get(txt)
                if rt is None:
                    rt = rewrite_literal(txt)
                if rt != txt:
                    nt = nt.replace(txt, rt)
        if nt != t:
            f.write_text(nt, errors='surrogateescape')
            nfiles += 1
    print('files changed:', nfiles)

if __name__ == '__main__':
    main()
