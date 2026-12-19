#!/usr/bin/env python3
"""Fold decompiler-expanded tool.Cooldown blocks back into inline helper calls.

The original code called inline helpers on tool.Cooldown (setF / unset).  The
decompiler printed their bodies at every call site, and recompiling those
bodies yields different jump polarity (`Bool true; JFalse` instead of
`Bool false; JTrue`).  Re-introducing the helper reproduces the original
codegen.

Helpers are appended to the end of tool.Cooldown so no existing proto/field
index moves.

usage: cooldown_inline.py [--root deadcells/src/game] [--files a.hx b.hx] [--dry]
"""
import argparse, pathlib, re, sys

sys.path.insert(0, str(pathlib.Path(__file__).parent))
import variants as V

HELPER_TEXT = '''
    public inline function _setF(k: Int, frames: Float, onlyIfLonger: Bool): Void {
        frames = Math.ffloor(frames * 1000.0) / 1000.0;
        var inst: tool.Cooldown.CdInst = this.fastCheck.get(k);
        if (inst != null && frames < inst.frames && onlyIfLonger) {
            return;
        }
        if (frames <= 0.0 && inst != null) {
            if (inst != null) {
                this.cdList.remove(inst);
                inst.frames = 0.0;
                this.fastCheck.remove(inst.k);
            }
        } else {
            if (inst != null) {
                inst.frames = frames;
            } else {
                var ci: tool.Cooldown.CdInst = new tool.Cooldown.CdInst(k, frames);
                this.fastCheck.set(k, ci);
                this.cdList.push(ci);
            }
        }
    }

    public inline function _hasSetF(k: Int, frames: Float, onlyIfLonger: Bool): Bool {
        if (this.fastCheck.exists(k)) {
            return true;
        }
        this._setF(k, frames, onlyIfLonger);
        return false;
    }

    public inline function _setS(k: Int, t: Float, onlyIfLonger: Bool): Void {
        this._setF(k, t * this.baseFps, onlyIfLonger);
    }

    public inline function _hasSetS(k: Int, t: Float, onlyIfLonger: Bool): Bool {
        return this._hasSetF(k, t * this.baseFps, onlyIfLonger);
    }

    public inline function _unsetK(k: Int): Void {
        var inst: tool.Cooldown.CdInst = this.fastCheck.get(k);
        if (inst != null) {
            this.cdList.remove(inst);
            inst.frames = 0.0;
            this.fastCheck.remove(inst.k);
        }
    }
'''

HELPER_NAMES = ('_setF', '_hasSetF', '_setS', '_hasSetS', '_unsetK')


def _helper_blocks() -> dict[str, str]:
    blocks = re.split(r'\n(?=    public inline function )', HELPER_TEXT.strip('\n'))
    return {re.search(r'inline function (\w+)\(', b).group(1): b.rstrip('\n') + '\n' for b in blocks}



ANCHOR = '''    public static inline function inlineL243(v0: Float, v1: Float, v2: tool.Cooldown, v3: Int): Float {
        return v0 + v1 * v2._getRatio(v3);
    }
'''

DECL = r'(?:var )?'
TYP = r'(?:\s*:\s*[\w.<>, ?()\->{}:; ]+?)?'
# decompiler temp copies of the receiver's fields; dead once the block is folded
NOISE = r'(?:[ \t]*' + DECL + r'\w+' + TYP + r' = (?:cast )?(?P=cd)\.(?:fastCheck|cdList);\n)*'

SET = re.compile(
    r'(?P<i>[ \t]*)' + DECL + r'(?P<fv>\w+)' + TYP + r' = Math\.ffloor\((?P<e>.+?) \* 1000\.0\)(?: / 1000\.0;\n| ?;\n[ \t]*(?P=fv) /= 1000\.0;\n)'
    r'(?:[ \t]*' + DECL + r'\w+' + TYP + r' = [\w.]+\.(?:fastCheck|cdList);\n)*'
    r'[ \t]*' + DECL + r'(?P<gv>\w+)' + TYP + r' = (?P<cd>[\w.]+)\.fastCheck\.get\((?P<k>[-\w.]+)\);\n'
    + NOISE +
    r'[ \t]*if \((?P=gv) == null \|\| !\((?P=fv) < (?P=gv)\.frames\) \|\| !false\) \{\n'
    r'[ \t]*if \((?P=fv) <= 0\.0 && (?P=gv) != null\) \{\n'
    r'[ \t]*if \((?P=gv) != null\) \{\n'
    + NOISE +
    r'[ \t]*(?P=cd)\.cdList\.remove\((?P=gv)\);\n'
    r'[ \t]*(?P=gv)\.frames = 0\.0;\n'
    r'[ \t]*(?P=cd)\.fastCheck\.remove\((?P=gv)\.k\);\n'
    r'[ \t]*\}\n'
    r'[ \t]*\} else \{\n'
    r'[ \t]*if \((?P=gv) != null\) \{\n'
    r'[ \t]*(?P=gv)\.frames = (?P=fv);\n'
    r'[ \t]*\} else \{\n'
    r'[ \t]*' + DECL + r'(?P<ci>\w+)' + TYP + r' = new tool\.Cooldown\.CdInst\((?P=k), (?P=fv)\);\n'
    + NOISE +
    r'[ \t]*(?P=cd)\.fastCheck\.set\((?P=k), (?P=ci)\);\n'
    r'[ \t]*(?P=cd)\.cdList\.push\((?P=ci)\);\n'
    r'[ \t]*\}\n[ \t]*\}\n[ \t]*\}\n', re.M)

# libs.Cooldown flavour: _getCdObject + the (always null) completion callback
_CB_TAIL = (
    r'(?:[ \t]*var (?P<zz>zzCb\d+)' + TYP + r' = null;\n)?'
    r'[ \t]*if \((?:null|(?P=zz)) != null\) \{\n'
    r'[ \t]*if \((?P=fv) <= 0\.0\) \{\n'
    r'[ \t]*\((?:null|(?P=zz)) : \(\) -> Dynamic\)\(\);\n'
    r'[ \t]*\} else \{\n'
    r'[ \t]*(?:var )?(?P<tmp>\w+)' + TYP + r' = (?P=cd)\._getCdObject\((?P=k)\);\n'
    r'[ \t]*if \((?P=tmp) == null\) \{\n'
    r'[ \t]*throw [^\n]*;\n'
    r'[ \t]*\}\n'
    r'[ \t]*(?P=tmp)\.cb = null;\n'
    r'[ \t]*\}\n[ \t]*\}\n')
SETB = re.compile(
    r'(?P<i>[ \t]*)' + DECL + r'(?P<fv>\w+)' + TYP + r' = Math\.ffloor\((?P<e>.+?) \* 1000\.0\) / 1000\.0;\n'
    r'[ \t]*' + DECL + r'(?P<gv>\w+)' + TYP + r' = (?P<cd>[\w.]+)\._getCdObject\((?P<k>[-\w.]+)\);\n'
    r'[ \t]*if \((?P=gv) == null \|\| !\((?P=fv) < (?P=gv)\.frames\) \|\| !false\) \{\n'
    r'[ \t]*if \((?P=fv) <= 0\.0\) \{\n'
    r'[ \t]*if \((?P=gv) != null\) \{\n'
    r'[ \t]*(?P=cd)\.cdList\.remove\((?P=gv)\);\n'
    r'[ \t]*(?P=gv)\.frames = 0\.0;\n'
    r'[ \t]*(?P=gv)\.cb = null;\n'
    r'[ \t]*(?P=cd)\.fastCheck\.remove\((?P=gv)\.k\);\n'
    r'[ \t]*\}\n'
    r'[ \t]*\} else \{\n'
    r'[ \t]*(?P=cd)\.fastCheck\.set\((?P=k), true\);\n'
    r'[ \t]*if \((?P=gv) != null\) \{\n'
    r'[ \t]*(?P=gv)\.frames = (?P=fv);\n'
    r'[ \t]*\} else \{\n'
    r'[ \t]*(?P=cd)\.cdList\.push\(new (?:tool\.Cooldown\.|libs\.Cooldown\.)?CdInst\((?P=k), (?P=fv)\)\);\n'
    r'[ \t]*\}\n[ \t]*\}\n'
    + _CB_TAIL +
    r'[ \t]*\}\n', re.M)

UNSET = re.compile(
    r'(?P<i>[ \t]*)' + DECL + r'(?P<gv>\w+)' + TYP + r' = (?P<cd>[\w.]+)\.fastCheck\.get\((?P<k>[-\w.]+)\);\n'
    r'[ \t]*if \((?P=gv) != null\) \{\n'
    r'[ \t]*(?P=cd)\.cdList\.remove\((?P=gv)\);\n'
    r'[ \t]*(?P=gv)\.frames = 0\.0;\n'
    r'[ \t]*(?P=cd)\.fastCheck\.remove\((?P=gv)\.k\);\n'
    r'[ \t]*\}\n', re.M)


_FUNC = re.compile(r'function\s*\w*\s*\([^)]*\)\s*(?::\s*[\w.<>, ?()\->]+)?\s*\{')


def _strip_lambdas(text: str) -> str:
    """Drop nested function bodies: they have their own scope for these temps."""
    out, pos = [], 0
    for m in _FUNC.finditer(text):
        if m.start() < pos:
            continue
        depth, i = 1, m.end()
        while depth and i < len(text):
            depth += (text[i] == '{') - (text[i] == '}')
            i += 1
        out.append(text[pos:m.start()])
        pos = i
    out.append(text[pos:])
    return ''.join(out)


def _used_later(rest: str, names: list[str]) -> bool:
    rest = _strip_lambdas(rest)
    for n in names:
        for m in re.finditer(r'\b' + re.escape(n) + r'\b', rest):
            # an assignment `n = ...` before any read is a fresh definition: allow
            line_start = rest.rfind('\n', 0, m.start()) + 1
            seg = rest[m.start():rest.find('\n', m.start())]
            if re.match(re.escape(n) + r' = ', seg) and rest[line_start:m.start()].strip() == '':
                continue
            if re.match(r'var ' + re.escape(n) + r'\b', seg):
                continue
            return True
    return False


def fold_method(body: str, stats: dict) -> str:
    for pat, kind in ((SET, 'set'), (SETB, 'setb'), (UNSET, 'unset')):
        ms = list(pat.finditer(body))
        # process last -> first so `rest` already has later sites folded
        for m in reversed(ms):
            text = m.group(0)
            names = {m.group('gv')}
            for g in ('fv', 'ci', 'tmp', 'zz'):
                if g in m.re.groupindex and m.group(g):
                    names.add(m.group(g))
            names |= set(re.findall(r'^[ \t]*(?:var )?(\w+)(?:\s*:[^=\n]+)? = (?:cast )?[\w.]+\.(?:fastCheck|cdList);$', text, re.M))
            rest = body[m.end():]
            if _used_later(rest, sorted(names)):
                stats['skipped'] += 1
                continue
            if kind == 'set':
                rep = f"{m['i']}{m['cd']}._setF({m['k']}, {m['e']}, false);\n"
            elif kind == 'setb':
                rep = f"{m['i']}{m['cd']}._setCd({m['k']}, {m['e']}, null);\n"
            else:
                rep = f"{m['i']}{m['cd']}._unsetK({m['k']});\n"
            body = body[:m.start()] + rep + body[m.end():]
            stats[kind] += 1
    return body



# ---------------------------------------------------------------- hasSet stage
_BIND = r'(?:[ \t]*(?:var )?\w+(?:: [^=\n]+)? = [^\n]+;\n){0,2}'
_HAS = (r'[ \t]*if \((?P<cd>[\w.]+)\.fastCheck\.exists\((?P<k>-?\w+)\)\) \{\n'
        r'[ \t]*(?P<v>\w+) = true;\n[ \t]*\} else \{\n'
        r'[ \t]*(?P=cd)\._setF\((?P=k), (?P<fa>[^\n]+), false\);\n'
        r'[ \t]*(?P=v) = false;\n[ \t]*\}\n')
# if (COND) { binds; has/set; W = !V; } else { W = false; }  if (W ...) {
HASSET_AND = re.compile(
    r'^(?P<i>[ \t]*)if \((?P<cond>[^\n]+)\) \{\n(?P<pre>' + _BIND + r')' + _HAS +
    r'[ \t]*(?P<w>\w+) = !(?P=v);\n'
    r'[ \t]*\} else \{\n[ \t]*(?P=w) = false;\n[ \t]*\}\n'
    r'(?P<i2>[ \t]*)if \((?P=w)(?P<tail>(?: && [^\n]+?)?)\) \{\n', re.M)
# binds; has/set; if (!V) {   /   if (V) {
HASSET_IF = re.compile(
    r'^(?P<i>[ \t]*)(?P<pre>' + _BIND + r')' + _HAS +
    r'[ \t]*if \((?P<neg>!?)(?P=v)\) \{\n', re.M)


def _bound(pre: str, cd: str, fa: str):
    """Resolve receiver / frames expressions from up to two inline-binding lines."""
    rx, e = cd, fa
    names = []
    for line in [l for l in pre.split('\n') if l.strip()]:
        m = re.match(r'[ \t]*(?:var )?(\w+)(?:: [^=\n]+)? = ([^\n]+);$', line)
        if not m:
            return None
        names.append(m.group(1))
        if m.group(1) == cd:
            rx = m.group(2)
        elif m.group(1) == fa:
            e = m.group(2)
        else:
            return None
    return rx, e, names


def fold_hasset(body: str, stats: dict) -> str:
    for pat, kind in ((HASSET_AND, 'hasset_and'), (HASSET_IF, 'hasset_if')):
        for m in reversed(list(pat.finditer(body))):
            r = _bound(m.group('pre'), m.group('cd'), m.group('fa'))
            if r is None:
                stats['skipped'] += 1
                continue
            rx, e, names = r
            names = set(names) | {m.group('v')}
            if kind == 'hasset_and':
                names.add(m.group('w'))
            rest = body[m.end():]
            if _used_later(rest, sorted(names)):
                stats['skipped'] += 1
                continue
            call = f"{rx}._hasSetF({m['k']}, {e}, false)"
            if kind == 'hasset_and':
                cond = m['cond']
                if '||' in cond:
                    cond = f'({cond})'
                rep = f"{m['i']}if ({cond} && !{call}{m['tail']}) {{\n"
            else:
                rep = f"{m['i']}if ({m['neg']}{call}) {{\n"
            body = body[:m.start()] + rep + body[m.end():]
            stats[kind] += 1
    return body



# ------------------------------------------------------ seconds-based wrappers
def _split_seconds(arg: str):
    """`E * X.baseFps` -> (E, X) when E has only * and / at its top level."""
    m = re.match(r'^(?P<e>.+) \* (?P<x>[A-Za-z_][\w.]*)\.baseFps$', arg)
    if not m:
        return None
    e, depth, i = m.group('e'), 0, 0
    top = []
    for ch in e:
        if ch in '([{':
            depth += 1
        elif ch in ')]}':
            depth -= 1
        elif depth == 0:
            top.append(ch)
    t = ''.join(top)
    if re.search(r'[+?:&|<>=!]|(?<![\w.)\]])-|\w - ', t):
        return None
    return m.group('e'), m.group('x')


_SF_CALL = re.compile(r'^(?P<i>[ \t]*)(?P<r>[\w.]+)\._setF\((?P<k>-?\w+), (?P<a>[^\n]+), false\);\n', re.M)
_HS_CALL = re.compile(r'(?P<r>[\w.]+)\._hasSetF\((?P<k>-?\w+), (?P<a>[^\n]*?), false\)(?=[ )&|;])')


def to_seconds(body: str, stats: dict) -> str:
    for m in reversed(list(_HS_CALL.finditer(body))):
        sp = _split_seconds(m.group('a'))
        if sp and sp[1] == m.group('r'):
            body = body[:m.start()] + f"{m['r']}._hasSetS({m['k']}, {sp[0]}, false)" + body[m.end():]
            stats['hasset_s'] += 1
    for m in reversed(list(_SF_CALL.finditer(body))):
        sp = _split_seconds(m.group('a'))
        if not sp:
            continue
        e, x = sp
        if m.group('r') == x:
            body = body[:m.start()] + f"{m['i']}{x}._setS({m['k']}, {e}, false);\n" + body[m.end():]
            stats['set_s'] += 1
            continue
        # receiver is a temp bound to X by an earlier `R = X;` line
        r = m.group('r')
        head = body[:m.start()]
        bm = list(re.finditer(r'^[ \t]*(?:var )?' + re.escape(r) + r'(?:: tool\.Cooldown)? = ' + re.escape(x) + r';\n', head, re.M))
        if not bm:
            continue
        b = bm[-1]
        rest = body[m.end():]
        between = body[b.end():m.start()]
        # the receiver must be bound directly before the call, or its evaluation order changes
        if between.strip() or _used_later(rest, [r]):
            continue
        new = f"{m['i']}{x}._setS({m['k']}, {e}, false);\n"
        body = body[:b.start()] + body[b.end():m.start()] + new + body[m.end():]
        stats['set_s'] += 1
    return body


def fold_text(text: str, stats: dict) -> str:
    src = V.Source(text)
    edits = []
    for cls in src.classes:
        for m in cls.methods:
            if m.name in HELPER_NAMES:
                continue  # never fold the helpers' own bodies
            body = text[m.body_start:m.end]
            if 'fastCheck.get(' not in body and '_getCdObject(' not in body:
                continue
            nb = to_seconds(fold_hasset(fold_method(body, stats), stats), stats)
            if nb != body:
                edits.append((m.body_start, m.end, nb))
    for a, b, nb in sorted(edits, reverse=True):
        text = text[:a] + nb + text[b:]
    return text


def ensure_helpers(root: pathlib.Path) -> None:
    p = root / 'tool' / 'Cooldown.hx'
    t = p.read_text()
    assert ANCHOR in t, 'anchor missing in tool/Cooldown.hx'
    missing = [b for name, b in _helper_blocks().items() if f'inline function {name}(' not in t]
    if missing:
        p.write_text(t.replace(ANCHOR, ANCHOR + '\n' + '\n'.join(missing)))


def main() -> None:
    ap = argparse.ArgumentParser()
    ap.add_argument('--root', default='deadcells/src/game')
    ap.add_argument('--files', nargs='*')
    ap.add_argument('--dry', action='store_true')
    a = ap.parse_args()
    root = pathlib.Path(a.root)
    files = [pathlib.Path(f) for f in a.files] if a.files else sorted(root.rglob('*.hx'))
    stats = {'set': 0, 'setb': 0, 'unset': 0, 'hasset_and': 0, 'hasset_if': 0, 'set_s': 0, 'hasset_s': 0, 'skipped': 0}
    changed = []
    for f in files:
        t = f.read_text(errors='ignore')
        if 'fastCheck.get(' not in t and '_getCdObject(' not in t:
            continue
        nt = fold_text(t, stats)
        if nt != t:
            changed.append(f)
            if not a.dry:
                f.write_text(nt)
    if not a.dry and changed:
        ensure_helpers(root)
    print(stats, f'{len(changed)} files changed')
    (pathlib.Path('/tmp/cooldown_changed.txt')).write_text('\n'.join(map(str, changed)))


if __name__ == '__main__':
    main()
