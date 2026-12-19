#!/usr/bin/env python3
"""Fix Haxe type errors of the form `A should be B` by wrapping the offending expression in `cast`.

Loops typecheck -> parse errors -> wrap -> typecheck until the project compiles or no progress is made.
Used after a type-fidelity rewrite whose strict types make call sites that relied on Dynamic need a cast.

usage: cast_fix.py TREE [--max-iter 10] [--only-game]
  TREE is a worktree root containing deadcells/; edits deadcells/src in place.
"""
import argparse, collections, os, pathlib, re, subprocess, sys

HAXE = '/home/nerd/code/dcDecomp/toolchain/haxe-4.0.5'
GUARD = '/home/nerd/code/DeadCellsDecomp/tools/haxe_guard.sh'
ERR = re.compile(r'^(?P<f>\S+\.hx):(?P<l>\d+): characters (?P<a>\d+)-(?P<b>\d+) : (?P<m>.*)$')
SECONDARY = re.compile(r'^\s*(have|want):|^For function argument|^\.\.\.|^\s+\S')


def typecheck(tree: pathlib.Path) -> str:
    env = {**os.environ, 'HAXE_STD_PATH': f'{HAXE}/std', 'HAXELIB_PATH': '/home/nerd/code/DeadCellsDecomp/.haxe405-libs/haxelib',
           'PATH': f'{HAXE}:' + os.environ['PATH']}
    r = subprocess.run([GUARD, 'haxe', 'build.opengl.hxml', '--no-output'], cwd=tree / 'deadcells', env=env, capture_output=True, text=True)
    return r.stdout + r.stderr


def parse(log: str):
    sites = collections.OrderedDict()
    for l in log.split('\n'):
        m = ERR.match(l)
        if not m:
            continue
        msg = m['m']
        if SECONDARY.match(msg):
            continue
        key = (m['f'], int(m['l']), int(m['a']), int(m['b']))
        sites.setdefault(key, msg)
    return sites


def fix(tree: pathlib.Path, sites) -> int:
    byfile = collections.defaultdict(lambda: collections.defaultdict(list))
    for (f, ln, a, b), msg in sites.items():
        if not ('should be' in msg or 'has no field' in msg or msg.startswith('{') or msg.startswith('error:')):
            continue
        byfile[f][ln].append((a - 1, b - 1, msg))
    done = 0
    for f, lines in byfile.items():
        p = tree / 'deadcells' / f
        if not p.exists():
            continue
        text = p.read_bytes().decode('utf-8', errors='surrogateescape').split('\n')
        for ln, spans in lines.items():
            raw = text[ln - 1].encode('utf-8', errors='surrogateescape')
            spans = sorted(set((a, b) for a, b, _ in spans), key=lambda s: (-s[0], s[1]))
            # drop spans nested inside an already chosen larger span
            chosen = []
            for a, b in sorted(set(spans), key=lambda s: (s[0], -(s[1] - s[0]))):
                if chosen and a >= chosen[-1][0] and b <= chosen[-1][1]:
                    continue
                if chosen and a < chosen[-1][1]:
                    continue
                chosen.append((a, b))
            for a, b in sorted(chosen, reverse=True):
                seg = raw[a:b]
                head = None
                if seg.startswith(b'return '):
                    cut = len(b'return ')
                    head = cut
                elif seg.startswith(b'var '):
                    depth = 0
                    cut = -1
                    for k in range(len(seg) - 2):
                        ch = seg[k:k + 1]
                        if ch in b'({[':
                            depth += 1
                        elif ch in b')}]':
                            depth -= 1
                        elif depth == 0 and seg[k:k + 3] == b' = ':
                            cut = k + 3
                            break
                    if cut < 0:
                        continue
                    head = cut
                else:
                    # `lhs = rhs` assignment: wrap the right-hand side
                    depth = 0
                    cut = -1
                    for k in range(len(seg) - 2):
                        ch = seg[k:k + 1]
                        if ch in b'({[':
                            depth += 1
                        elif ch in b')}]':
                            depth -= 1
                        elif depth == 0 and seg[k:k + 3] == b' = ':
                            cut = k + 3
                            break
                    if cut > 0 and not seg.startswith((b'if ', b'for ', b'while ', b'switch ', b'throw ')):
                        head = cut
                if head is not None:
                    a += head
                    seg = raw[a:b]
                    if seg.endswith(b';'):
                        b -= 1
                        seg = raw[a:b]
                if seg.startswith(b'(cast ') or seg.startswith(b'cast '):
                    continue
                m_cf = re.match(rb'^cast \((\w+(?:\.\w+)*) : ([\w.]+)\)(\.\w+.*)$', seg)
                if m_cf:
                    raw = raw[:a] + b'((cast ' + m_cf.group(1) + b' : ' + m_cf.group(2) + b')' + m_cf.group(3) + b')' + raw[b:]
                    done += 1
                    continue
                m_ct = re.match(rb'^\(([\w.\[\]()]+?) : ([\w.<>]+)\)$', seg)
                if m_ct:
                    raw = raw[:a] + b'(cast ' + m_ct.group(1) + b' : ' + m_ct.group(2) + b')' + raw[b:]
                    done += 1
                    continue
                raw = raw[:a] + b'(cast ' + seg + b')' + raw[b:]
                done += 1
            text[ln - 1] = raw.decode('utf-8', errors='surrogateescape')
        p.write_bytes('\n'.join(text).encode('utf-8', errors='surrogateescape'))
    return done


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument('tree')
    ap.add_argument('--max-iter', type=int, default=10)
    a = ap.parse_args()
    tree = pathlib.Path(a.tree)
    last = None
    for i in range(a.max_iter):
        log = typecheck(tree)
        sites = parse(log)
        print(f'iter {i}: {len(sites)} error sites', flush=True)
        if not sites:
            print('clean' if 'Error' not in log else log[-500:])
            return 0
        if last is not None and len(sites) >= last:
            print('no progress; remaining samples:')
            for k, m in list(sites.items())[:8]:
                print('  ', k, m[:100])
            return 1
        last = len(sites)
        n = fix(tree, sites)
        print(f'  wrapped {n} expressions', flush=True)
        if n == 0:
            print('nothing to wrap; samples:')
            for k, m in list(sites.items())[:8]:
                print('  ', k, m[:100])
            return 1
    return 1


if __name__ == '__main__':
    sys.exit(main())
