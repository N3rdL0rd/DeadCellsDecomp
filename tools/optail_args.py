#!/usr/bin/env python3
"""Optional-argument tail fixes verified against hlboot.dat original opcodes.

Haxe 4.0.5 lowers omitted defaulted args to a bare `Null` op; an explicit literal
for a defaulted non-nullable param emits `Bool/Int/Float` + `Ref`.  Several
original call sites omit (or skip via arg-rebinding) defaulted params where the
decompiled source writes the literal.  This codemod rewrites exactly those sites.

Mechanics (verified with tools/toylab.py):
- `f(cond, true, (null : Null<(hxd.snd.Channel) -> Void>))` binds the typed null
  to `update`, SKIPPING `fadeOutTime` -> Null,Null tail (was `0.0, null` -> Ref,Null).
- `new tool.Chain(lib, name, (null : Null<h3d.mat.Texture>))` binds the typed null
  to `nrmTex`, SKIPPING `lighted: Bool` -> Null tail.
- `super(skill, (null : String), null, null)` binds to `customId`, SKIPPING
  `delay: Float` -> all-Null tail.
- Dropping `, false, 90, null, null` from playDookuAnim calls -> Null x4 tail.

Every rewrite is scoped to a specific function verified against the original
bytecode (see SPEC).  Idempotent: rewritten forms do not match the patterns.

usage: python3 tools/optail_args.py --root deadcells/src/game [--dry]
"""
import argparse, pathlib, re, sys

sys.path.insert(0, str(pathlib.Path(__file__).resolve().parent))
from variants import Source

NULLUPDATE = '(null : Null<(hxd.snd.Channel) -> Void>)'
NULLTEX = '(null : Null<h3d.mat.Texture>)'
NULLSTR = '(null : String)'

# function name -> list of (method-name-substring, old, new) applied inside that method only.
# For files with a single relevant call we still scope by enclosing function for safety.
SPEC = {
    # ---- holdWhile: orig tail (loop=Ref, fadeOut=Null, update=Null); ours wrote `, true, F, null)`
    'en/Homunculus.hx': [('postUpdate', ', true, 0.0, null)', ', true, ' + NULLUPDATE + ')')],
    'en/gr/HolyFire.hx': [('new', ', true, 0.0, null)', ', true, ' + NULLUPDATE + ')')],
    'en/inter/CureMachine.hx': [('initGfx', ', true, 0.0, null)', ', true, ' + NULLUPDATE + ')')],
    'en/inter/PurpleElevatorButton.hx': [('onActivate', ', true, 0.0, null)', ', true, ' + NULLUPDATE + ')')],
    'en/inter/elevator/MultiFloorElevator.hx': [
        ('onActivate', ', true, 0.0, null)', ', true, ' + NULLUPDATE + ')'),
        ('onDistantTrigger', ', true, 0.0, null)', ', true, ' + NULLUPDATE + ')'),
    ],
    'en/inter/elevator/PurpleElevator.hx': [('onActivate', ', true, 0.0, null)', ', true, ' + NULLUPDATE + ')')],
    'en/inter/elevator/SimpleElevator.hx': [
        ('onActivate', ', true, 0.0, null)', ', true, ' + NULLUPDATE + ')'),
        ('onDistantTrigger', ', true, 0.0, null)', ', true, ' + NULLUPDATE + ')'),
    ],
    'en/mob/U28_Steal.hx': [('getGoldPile', ', true, 0.0, null)', ', true, ' + NULLUPDATE + ')')],
    'en/mob/WeakHomunculusHead.hx': [('postUpdate', ', true, 0.0, null)', ', true, ' + NULLUPDATE + ')')],
    'pow/PolloPower.hx': [('new', ', true, 0.0, null)', ', true, ' + NULLUPDATE + ')')],
    'pow/Wings.hx': [('new', ', true, 0.0, null)', ', true, ' + NULLUPDATE + ')')],
    # ---- playDookuAnim: orig tail Null x4; ours wrote `, false, 90, null, null)`
    'en/DookuGroundPillar.hx': [('initPillar', ', false, 90, null, null)', ')')],
    'en/FirePillar.hx': [('playPillarFx', ', false, 90, null, null)', ')')],
    'en/mob/boss/DookuBeast.hx': [('createFireBall', ', false, 90, null, null)', ')')],
    # ---- Chain ctor: orig tail all-Null; ours wrote explicit `false` (Ref) + `null`
    'en/inter/PurpleBridge.hx': [('init', 'new tool.Chain(null, "chainSegment", false, null)', 'new tool.Chain(null, "chainSegment", ' + NULLTEX + ')')],
    'en/mob/AnchorGuy.hx': [('init', 'new tool.Chain(null, null, false, null)', 'new tool.Chain(null, null, ' + NULLTEX + ')')],
    'en/mob/AmazonSurvival.hx': [('new', 'super(Assets.gameElements, null, false, null)', 'super(Assets.gameElements, null, ' + NULLTEX + ')')],
    'tool/weap/WiggleWhip.hx': [('new', 'new tool.Chain(null, "wiggleWhipChain", false, null)', 'new tool.Chain(null, "wiggleWhipChain", ' + NULLTEX + ')')],
    'tool/weap/WreckingBall.hx': [('new', 'new tool.Chain(null, "servanteChain", false, null)', 'new tool.Chain(null, "servanteChain", ' + NULLTEX + ')')],
    # ---- SkillEvent ctor: orig tail all-Null; ours wrote `0.0` (Ref) + nulls
    'tool/skill/SkillAnim.hx': [('new', 'super(skill, 0.0, null, null, null)', 'super(skill, ' + NULLSTR + ', null, null)')],
}


def method_ranges(src, cls):
    """yield (method_name, start, end) for each method of class cls."""
    for m in cls.methods:
        yield m.name, m.body_start, m.end


def apply_spec(path, dry):
    text = path.read_text()
    rel = str(path)
    # find spec key suffix match
    spec = None
    for key, ops in SPEC.items():
        if rel.replace('\\', '/').endswith(key):
            spec = ops
            break
    if spec is None:
        return 0
    src = Source(text)
    edits = []  # (start, end, newtext)
    for cls in src.classes:
        for mname, bstart, bend in method_ranges(src, cls):
            for want_name, old, new in spec:
                if want_name not in mname:
                    continue
                seg = text[bstart:bend]
                if old not in seg:
                    continue
                # replace only the FIRST occurrence inside this method (verified 1:1 sites)
                idx = seg.index(old)
                edits.append((bstart + idx, bstart + idx + len(old), new))
    if not edits:
        return 0
    # apply from end to start
    for s, e, n in sorted(edits, reverse=True):
        text = text[:s] + n + text[e:]
    n_changed = len(edits)
    if not dry:
        path.write_text(text)
    return n_changed


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument('--root', default='deadcells/src/game')
    ap.add_argument('--dry', action='store_true')
    a = ap.parse_args()
    root = pathlib.Path(a.root)
    total = 0
    files = 0
    for key in SPEC:
        path = root / key
        if not path.exists():
            print('MISSING', key)
            continue
        n = apply_spec(path, a.dry)
        if n:
            files += 1
            total += n
            print(f'{key}: {n}')
    print(f'{files} files, {total} rewrites')


if __name__ == '__main__':
    main()
