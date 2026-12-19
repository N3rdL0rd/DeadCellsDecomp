#!/usr/bin/env python3
"""Whole-project compare via the running hlbc-score server.

Restricts results to the function universe of a baseline diff_opcodes JSON so
counts are comparable with diff_opcodes --game-only.

usage: fast_compare.py HL [--baseline /tmp/diff-wave18.json] [--out out.json]
"""
import argparse, json, socket, sys

SOCK = '/tmp/deadcells-score.sock'


def request(req: dict, sock: str = SOCK) -> dict:
    s = socket.socket(socket.AF_UNIX)
    s.settimeout(600)
    s.connect(sock)
    s.sendall((json.dumps(req) + '\n').encode())
    buf = b''
    while not buf.endswith(b'\n'):
        chunk = s.recv(1 << 20)
        if not chunk:
            break
        buf += chunk
    return json.loads(buf)


def is_matched(r: dict) -> bool:
    return r.get('status') in ('matched', 'equivalent')


def main() -> None:
    ap = argparse.ArgumentParser()
    ap.add_argument('hl')
    ap.add_argument('--baseline', default='/tmp/diff-wave18.json')
    ap.add_argument('--out')
    ap.add_argument('--socket', default=SOCK)
    a = ap.parse_args()
    base = json.load(open(a.baseline))
    res = request({'op': 'compare', 'hl': a.hl}, a.socket)
    if 'error' in res:
        sys.exit(res['error'])
    got = {n: res['results'][n] for n in base if n in res['results']}
    if a.out:
        json.dump(got, open(a.out, 'w'))
    m = sum(map(is_matched, got.values()))
    print(f'{m}/{len(base)} matched ({100 * m / len(base):.1f}%)  [{len(got)} of {len(base)} names found]')
    gain = [n for n in got if is_matched(got[n]) and not is_matched(base[n])]
    reg = [n for n in got if not is_matched(got[n]) and is_matched(base[n])]
    imp = [n for n in got if not is_matched(got[n]) and not is_matched(base[n]) and got[n]['score'] > base[n]['score'] + 0.005]
    wor = [n for n in got if not is_matched(got[n]) and not is_matched(base[n]) and got[n]['score'] < base[n]['score'] - 0.005]
    print(f'gained {len(gain)}  regressed {len(reg)}  partial improved {len(imp)}  partial worsened {len(wor)}')
    for n in reg[:15]:
        print('  REG', n)


if __name__ == '__main__':
    main()
