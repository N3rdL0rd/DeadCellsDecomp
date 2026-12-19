#!/usr/bin/env python3
"""Compile a tiny Haxe file with the project's Haxe 4.0.5 and print the HashLink opcodes.

Use it to learn which *source form* produces a given opcode pattern in ~3 seconds instead of
a 100 s full build.  The file needs a `static function main()` in a class named after the file.

    uv run python tools/toylab.py /tmp/lab/T.hx T.f T.g           # print ops of T.f and T.g
    uv run python tools/toylab.py /tmp/lab/T.hx --all             # print every function in the file's classes

Static methods are looked up as `$T.f`, instance methods as `T.f`; both spellings are tried.
"""
import argparse, os, pathlib, subprocess, sys

HAXE = '/home/nerd/code/dcDecomp/toolchain/haxe-4.0.5'
ROOT = pathlib.Path(__file__).resolve().parent.parent
sys.path.insert(0, str(ROOT / 'tools'))


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument('file')
    ap.add_argument('names', nargs='*')
    ap.add_argument('--all', action='store_true')
    a = ap.parse_args()
    f = pathlib.Path(a.file).resolve()
    cls = f.stem
    out = f.with_suffix('.hl')
    env = {**os.environ, 'HAXE_STD_PATH': f'{HAXE}/std', 'PATH': f'{HAXE}:' + os.environ['PATH']}
    r = subprocess.run(['haxe', '-hl', str(out), '-main', cls, '-cp', str(f.parent), '-dce', 'no'], env=env, capture_output=True, text=True)
    if r.returncode:
        sys.exit(r.stdout + r.stderr)
    from crashlink.core import Bytecode, SearchIndex
    from diff_opcodes import func_asm_lines
    code = Bytecode.from_path(str(out))
    idx = SearchIndex.build(code)
    names = a.names
    if a.all:
        names = sorted(n for n in idx._full if n.lstrip('$').split('.')[0] == cls or n.startswith(cls + '.'))
    for n in names:
        for cand in (n, '$' + n):
            fs = idx._full.get(cand)
            if fs:
                print(f'===== {cand}')
                print('\n'.join('  ' + l for l in func_asm_lines(code, fs[0])))
                break
        else:
            print(f'===== {n}: not found', file=sys.stderr)


if __name__ == '__main__':
    main()
