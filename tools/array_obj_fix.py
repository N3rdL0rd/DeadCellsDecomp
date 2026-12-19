#!/usr/bin/env python3
"""Retype `var f: Array<Dynamic>` class-field declarations to `Array<Elem>` where the
original bytecode says the field is `hl.types.ArrayObj` (Haxe compiles Array<Dynamic>
to hl.types.ArrayDyn -> different opcodes for .length/push/get).

Truth source: ORIGINAL hlboot.dat class (Obj) field types via crashlink.
Only fields whose original type is ArrayObj AND which our build declares Array<Dynamic>
are rewritten. Element types come from FIELD_ELEM (verified by usage); fallback DynElem.

usage: array_obj_fix.py [--root deadcells/src] [--original hlboot.dat] [--dry]
"""
import argparse, pathlib, re, sys

sys.path.insert(0, str(pathlib.Path(__file__).parent))
from crashlink.core import Bytecode, Type
from crashlink.disasm import type_name

# (orig class name) -> {field: element type}
FIELD_ELEM = {
    'tool.Controller':            {'needRelease': 'Bool'},
    'ui.hud.map.painter.MapPainter': {'currentAltColorGrid': 'Array<{ var alpha: Float; var color: Int; }>'},
    '$Lang':                      {'CUSTOM_FONTS': 'String'},
    'libs.$GitVersion':           {'BUILD_FLAGS': 'String'},
    '_Data.$Level_specificLoots_kind_Impl_': {'NAMES': 'String'},
    'tool.vote.$BecomeBoss':      {'ALL_COMMANDS': 'String'},
    'tool.$Save':                 {'oldVersionTable': 'Array<Int>'},
    'tool.mod.script.LevelInfo':  {'loreDescriptions': 'DynElem'},
    'h3d.mat.Texture':            {'waitLoads': '() -> Void'},
    'hxd.CustomCursor':           {'frames': 'hxd.BitmapData', 'alloc': 'sdl.Cursor.Cursor'},
    'hxd.Pad':                    {'buttons': 'Bool', 'prevButtons': 'Bool'},
    'h3d.anim.Animation':         {'events': 'Array<String>'},
    'hxd.fmt.pak.File':           {'content': 'Int'},
    'format.mp3.$MPEG':           {'V1_Bitrates': 'Array<Pkg_format_mp3_Bitrate>',
                                   'V2_Bitrates': 'Array<Pkg_format_mp3_Bitrate>',
                                   'SamplingRates': 'Array<Pkg_format_mp3_SamplingRate>'},
    'h3d.impl.$GlDriver':         {'TFILTERS': 'Array<Array<Int>>'},
    'hxsl.$GlslOut':              {'KWD_LIST': 'String'},
    'hxsl.$Tools':                {'SWIZ': 'String'},
    'hxsl.$Printer':              {'SWIZ': 'String'},
    'h3d.shader.SkinBase':        {'bonesMatrixes__': 'h3d.Matrix'},
    'hxd.impl.ArrayIterator_hxd_fs_FileEntry': {'a': 'hxd.fs.FileEntry'},
}

PKG = re.compile(r'^package\s+([\w.]+)\s*;', re.M)
CLASSDECL = re.compile(r'^\s*(?:public\s+|private\s+|static\s+|final\s+|abstract\s+|interface\s+|enum\s+|class\s+|typedef\s+)*'
                       r'(?:class|abstract|enum|interface)\s+(\w+)', re.M)
VARARR = re.compile(r'\bvar\s+(\w+)\s*:\s*Array<Dynamic>')


def orig_class_fields(code):
    """orig class name -> {field: 'hl.types.ArrayObj'|'hl.types.ArrayDyn'|...}"""
    out = {}
    for t in code.types:
        if t.kind.value != Type.Kind.OBJ.value:
            continue
        d = t.definition
        nm = str(d.name.resolve(code))
        fl = {}
        for f in d.fields:
            try:
                tn = type_name(code, f.type.resolve(code))
            except Exception:
                tn = '?'
            if 'Array' in tn:
                fl[f.name.resolve(code)] = tn
        if fl:
            out[nm] = fl
    return out


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument('--root', default='deadcells/src')
    ap.add_argument('--original', default=str(pathlib.Path(__file__).resolve().parent.parent / 'hlboot.dat'))
    ap.add_argument('--dry', action='store_true')
    a = ap.parse_args()
    root = pathlib.Path(a.root)
    code = Bytecode.from_path(a.original)
    ofields = orig_class_fields(code)

    # sanity: every FIELD_ELEM class exists and its field is ArrayObj in orig
    for cn, fl in FIELD_ELEM.items():
        for f, elem in fl.items():
            got = ofields.get(cn, {}).get(f)
            assert got == 'hl.types.ArrayObj', f'{cn}.{f}: orig={got}'

    # file -> list of (class decl name) ; a file may hold several classes
    tot = files = 0
    for path in sorted(root.rglob('*.hx')):
        text = path.read_bytes().decode('utf-8', 'surrogateescape')
        pm = PKG.search(text)
        pkg = pm.group(1) if pm else ''
        decls = CLASSDECL.findall(text)
        # candidate orig names per decl: pkg.Name and pkg.$Name
        wanted = {}  # field -> elem
        for d in decls:
            for cn in (f'{pkg}.{d}' if pkg else d, f'{pkg}.${d}' if pkg else f'${d}'):
                if cn in FIELD_ELEM:
                    wanted.update(FIELD_ELEM[cn])
        if not wanted:
            continue
        n = 0
        def rep(m):
            nonlocal n
            if m.group(1) in wanted:
                n += 1
                return m.group(0)[:-len('Array<Dynamic>')] + 'Array<' + wanted[m.group(1)] + '>'
            return m.group(0)
        nt = VARARR.sub(rep, text)
        if n:
            tot += n
            files += 1
            if not a.dry:
                path.write_bytes(nt.encode('utf-8', 'surrogateescape'))
            print(f'{path}: {n} ({sorted(set(m.group(1) for m in VARARR.finditer(text)) & set(wanted))})')
    print('rewrote', tot, 'field decls in', files, 'files')


if __name__ == '__main__':
    main()
