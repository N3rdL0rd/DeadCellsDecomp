#!/usr/bin/env python3
"""
Build a SMALL HashLink bytecode containing one class's current source (from
deadcells/src/...) compiled against stubs for its dependencies, so a single
function can be scored (tools/diff_opcodes.py, /tmp/score_one.py) in seconds
instead of waiting for a full build (~100s).

Usage:
    uv run tools/stub_build.py CLASS_OR_FILE... [--out DIR] [--hl OUT.hl]
    uv run tools/stub_build.py tool.CPoint
    uv run tools/stub_build.py en.Caltrop --out /tmp/stub-caltrop
    uv run tools/stub_build.py deadcells/src/game/Fx.hx

CLASS_OR_FILE may be a fully-qualified class name (`en.Caltrop`), a bare
class/file stem (`Fx`, `Caltrop`), or a path to a .hx file. Multiple targets
may be given; they share one stub project.

How it works:
  1. Resolve each target to its source file under deadcells/src/game.
  2. Discover referenced types heuristically (see below).
  3. For each referenced type that is not already available (target files,
     Haxe stdlib, -lib haxelibs), emit a stub preferring crashlink's stub
     generation from the original hlboot.dat (`stub_file`, falling back to
     `_stub_class` for types file-stubbing misses, e.g. interfaces) so field
     and method signatures match the original bytecode. Only if crashlink
     cannot stub a type (or renders it with the wrong kind, e.g. an enum as
     an empty class) do we fall back to extracting the type's declared
     signature (enum/typedef/interface) from the repo source, or finally a
     hand-rolled minimal stub; every fallback is reported on stderr.
  4. Copy the target file(s) into a temp project (`--out`, default a fresh
     mkdtemp dir), write _StubMain + build.hxml mirroring
     the full build (the libraries of deadcells/_base_no_main.hxml, hlsdl and
     hlopenal, the helpers in deadcells/src/support, `-dce full` with
     GameSetup keeping the stubbed and target classes). The shim
     holds a static var of each target type: Haxe only types classes
     reachable from -main, so without a reference the target would not be
     compiled at all. Compile through tools/haxe_guard.sh.
  5. If compilation fails with "Class not found" errors (dependencies the
     heuristic missed, e.g. types only referenced from stub signatures),
     stub those types too and retry (up to --max-iterations rounds).
  6. Verify (unless --no-verify) that the output .hl loads in crashlink and
     contains the target class's functions (SearchIndex lookup).

Prints the resulting .hl path, its size, and the compile time.

Environment: haxe must be on PATH with HAXE_STD_PATH/HAXELIB_PATH set for
the 4.0.5 toolchain, exactly as for a full build (see tools/haxe_guard.sh
usage in docs/notes.md). If HAXELIB_PATH is unset but the repo-local
.haxe405-libs/haxelib exists, it is used.

Limitations:
  * Dependency discovery is a regex heuristic: import lines, dotted paths
    ending in a Capitalized segment, and bare Capitalized identifiers
    resolved via imports / same package / unique short name in the repo
    index. It misses types reached only through macros, `using` extensions
    (not needed for compilation of the target itself, but their methods may
    be *called* in the target — those surface as compile errors we cannot
    always auto-fix), and lowercase/abstract usages. The compile-retry loop
    (step 5) covers most misses that present as "Class not found".
  * crashlink stubs omit some members (closure-context enums, some
    private/generic-erased members). If the target uses
    such a member, compilation fails with a field/method error; for
    hand-rolled minimal stubs we auto-add a `Dynamic` field, for
    crashlink stubs we just report the first errors.
  * Types available from the Haxe stdlib, the libraries or src/support are
    never stubbed, unless the repo index has a real source file for them
    (the spine Heaps binding), matching the full build's classpath order.
  * Dead code elimination sees only the stub project, so it can drop library
    members that the full build keeps. A virtual call into such a class can
    then score differently here than in a full build.
  * Stub method bodies throw at runtime: the output .hl is for scoring
    (opcode/signature comparison), not for running the game.
  * Classes over the large-class guard (150+ methods, e.g. Entity, Hero,
    pr.Level, pr.Game) get minimal stubs patched with Dynamic members on
    demand. That loses interface conformance (`Entity should be
    hxbit.Serializable`) and some signature fidelity, and hub classes like
    pr.Game pull in a very large transitive stub graph: en.Caltrop (via
    pr.Game.ME) and Fx do not currently stub-build successfully. Small
    classes with shallow graphs (tool.CPoint) build in one round; a
    mid-size en class (en.TwitchPet) gets within one interface-conformance
    error of building.
  * Loading hlboot.dat + building crashlink's method registry dominates
    the runtime for tiny targets (several seconds); the compile itself is
    what shrinks from ~100s to ~1-3s.
"""

from __future__ import annotations

import argparse
import os
import re
import shutil
import subprocess
import sys
import tempfile
import time
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
GAME_SRC = ROOT / "deadcells" / "src" / "game"
SRC_ROOTS = [GAME_SRC]
SUPPORT_SRC = ROOT / "deadcells" / "src" / "support"
BASE_HXML = ROOT / "deadcells" / "_base_no_main.hxml"
DEFAULT_ORIGINAL = ROOT / "hlboot.dat"
HAXE_GUARD = ROOT / "tools" / "haxe_guard.sh"

# Packages provided by the Haxe stdlib / the libraries, and the modules of
# deadcells/src/support. Types under these are never stubbed unless the repo
# index has a real source file for them.
EXTERN_PREFIXES = (
    "haxe.", "hl.", "sys.", "h2d.", "h3d.", "hxd.", "hxsl.", "hxbit.", "format.", "sdl.", "openal.",
    "cdb.", "hscript.", "steam.", "castle.", "spine.",
    "GameSetup", "RecoveredField", "RecoveryCases", "TypedEffect",
)
STDLIB_TOP = {
    "Std", "String", "Int", "Float", "Bool", "Void", "Dynamic", "Any", "Array",
    "Map", "EReg", "Reflect", "Type", "Lambda", "Math", "Date", "DateTools",
    "StringBuf", "StringTools", "IntIterator", "Xml", "Sys", "System",
    "NativeString", "Iterator", "Iterable", "KeyValue", "List", "Single",
    "Class", "Enum", "EnumValue", "Static",
}

PACKAGE_RE = re.compile(r"(?m)^\s*package\s+([\w.]+)\s*;")
TYPE_DECL_RE = re.compile(
    r"(?m)^(?:@[:\w]+(?:\([^)]*\))?\s*)*(?:public\s+|private\s+|final\s+)*"
    r"(class|enum|abstract|typedef|interface)\s+(\w+)"
)
IMPORT_RE = re.compile(r"(?m)^\s*import\s+([\w.]+)\s*;")
QUALIFIED_RE = re.compile(r"\b([a-z_][\w]*(?:\.[A-Za-z_][\w]*)*\.[A-Z]\w*)\b")
SHORT_RE = re.compile(r"\b([A-Z]\w*)\b")
CLASS_NOT_FOUND_RE = re.compile(r"(?:Class|Type) not found\s*:?\s*([\w.]+)")
FIELD_NOT_FOUND_RE = re.compile(r"Field (\w+) not found on ([\w.$]+)")
HAS_NO_FIELD_RE = re.compile(r"([\w.$]+(?:\x3c[\w.$, ]+\x3e)?) has no field (\w+)")
TYPE_PARAMS_RE = re.compile(r"Invalid number of type parameters for ([\w.]+)")
ERROR_LOC_RE = re.compile(r"^([\w./-]+):(\d+): characters")
MODULE_TYPE_RE = re.compile(r"Module ([\w.]+) does not define type (\w+)")


def eprint(*args) -> None:
    print(*args, file=sys.stderr)


# --------------------------------------------------------------------------
# Repo index: every type declared under deadcells/src/game
# --------------------------------------------------------------------------

class RepoIndex:
    """type FQN -> source file (relative to its classpath root), plus lookups."""

    def __init__(self) -> None:
        self.type_file: dict[str, str] = {}   # FQN -> rel path e.g. "en/Caltrop.hx"
        self.type_kind: dict[str, str] = {}   # FQN -> class/enum/...
        self.module_file: dict[str, str] = {} # module FQN (pkg.Stem) -> rel path
        self.short_names: dict[str, set[str]] = {}
        self.file_types: dict[str, list[str]] = {}
        self._text_cache: dict[str, str] = {}
        self._build()

    def _build(self) -> None:
        for root in SRC_ROOTS:
            if not root.is_dir():
                continue
            for path in sorted(root.rglob("*.hx")):
                rel = path.relative_to(root).as_posix()
                stem = path.stem
                try:
                    text = path.read_text(encoding="utf-8", errors="ignore")
                except OSError:
                    continue
                self._text_cache[rel] = text
                pkg = ""
                m = PACKAGE_RE.search(text)
                if m:
                    pkg = m.group(1)
                module = f"{pkg}.{stem}" if pkg else stem
                self.module_file[module] = rel
                declared = []
                for kind, name in TYPE_DECL_RE.findall(text):
                    if name == stem:
                        fqn = module
                    else:
                        fqn = f"{module}.{name}"
                        # Secondary types are also reachable in bytecode
                        # under a `pkg._Module.Name` alias; index both.
                        if pkg:
                            self.type_file[f"{pkg}._{stem}.{name}"] = rel
                    if fqn not in self.type_file:
                        self.type_file[fqn] = rel
                        self.type_kind[fqn] = kind
                    self.short_names.setdefault(name, set()).add(fqn)
                    declared.append(fqn)
                self.file_types.setdefault(rel, declared)

    def text_of_rel(self, rel: str) -> str:
        if rel not in self._text_cache:
            for root in SRC_ROOTS:
                p = root / rel
                if p.is_file():
                    self._text_cache[rel] = p.read_text(encoding="utf-8", errors="ignore")
                    break
        return self._text_cache.get(rel, "")

    def abspath_of_rel(self, rel: str) -> Path | None:
        for root in SRC_ROOTS:
            p = root / rel
            if p.is_file():
                return p
        return None

    def resolve_prefix(self, dotted: str) -> str | None:
        """Longest prefix of `dotted` that is a known type or module, as a type FQN."""
        parts = dotted.split(".")
        for n in range(len(parts), 0, -1):
            cand = ".".join(parts[:n])
            if cand in self.type_file:
                return cand
            if cand in self.module_file:
                return cand
        return None


# --------------------------------------------------------------------------
# Target resolution
# --------------------------------------------------------------------------

def resolve_target(arg: str, index: RepoIndex) -> list[Path]:
    """Resolve one CLI argument to source file path(s)."""
    p = Path(arg)
    if p.suffix == ".hx" and p.is_file():
        return [p.resolve()]
    if p.suffix == ".hx":  # path-like but missing: try relative to repo roots
        for root in SRC_ROOTS:
            cand = root / p
            if cand.is_file():
                return [cand]
        raise SystemExit(f"stub_build: no such file: {arg}")

    if "." in arg:
        fqn = index.resolve_prefix(arg)
        if fqn and fqn in index.type_file:
            src = index.abspath_of_rel(index.type_file[fqn])
            if src is not None:
                return [src]
        rel = arg.replace(".", "/") + ".hx"
        for root in SRC_ROOTS:
            cand = root / rel
            if cand.is_file():
                return [cand]
        raise SystemExit(f"stub_build: cannot resolve class {arg!r} to a source file")

    # Bare stem/short name: prefer a file literally named 
    for root in SRC_ROOTS:
        hits = sorted(root.rglob(f"{arg}.hx"))
        if hits:
            break
    else:
        hits = []
        for fqn in sorted(index.short_names.get(arg, ())):
            src = index.abspath_of_rel(index.type_file[fqn])
            if src is not None:
                hits.append(src)
    if not hits:
        raise SystemExit(f"stub_build: cannot resolve {arg!r} to a source file")
    def _rank(p: Path):
        try:
            p.resolve().relative_to(GAME_SRC.resolve())
            return (0, len(str(p)))
        except ValueError:
            return (1, len(str(p)))
    hits.sort(key=_rank)
    if len(hits) > 1:
        eprint(f"stub_build: warning: bare name {arg!r} matches multiple files, using {hits[0]} (others: {[str(h) for h in hits[1:]]})")
    return [hits[0]]

# --------------------------------------------------------------------------
# Referenced-type heuristic
# --------------------------------------------------------------------------

def _clean_source(text: str) -> str:
    text = re.sub(r'"(?:\\.|[^"\\])*"', '""', text)
    text = re.sub(r"/\*.*?\*/", "", text, flags=re.S)
    text = re.sub(r"//[^\n]*", "", text)
    return text

def _is_extern(fqn: str, index: RepoIndex) -> bool:
    if fqn in index.type_file or fqn in index.module_file:
        return False
    if any(fqn.startswith(p) for p in EXTERN_PREFIXES):
        return True
    return "." not in fqn and fqn in STDLIB_TOP

def referenced_types(text: str, own_fqns: set[str], index: RepoIndex) -> set[str]:
    clean = _clean_source(text)
    pkg_m = PACKAGE_RE.search(clean)
    pkg = pkg_m.group(1) if pkg_m else ""
    imports = [i.rstrip(".") for i in IMPORT_RE.findall(clean)]
    import_short: dict[str, str] = {}
    for imp in imports:
        import_short.setdefault(imp.rsplit(".", 1)[-1], imp)
    found: set[str] = set()
    def consider(fqn: str | None) -> None:
        if not fqn or fqn in own_fqns or fqn in found:
            return
        if _is_extern(fqn, index):
            return
        if fqn in index.type_file or fqn in index.module_file:
            found.add(fqn)
    for imp in imports:
        consider(index.resolve_prefix(imp))
    for dotted in QUALIFIED_RE.findall(clean):
        consider(index.resolve_prefix(dotted))
    for short in SHORT_RE.findall(clean):
        if short in import_short:
            consider(index.resolve_prefix(import_short[short]))
            continue
        if pkg and index.resolve_prefix(f"{pkg}.{short}"):
            consider(index.resolve_prefix(f"{pkg}.{short}"))
            continue
        if pkg:
            cands = [f for f in index.short_names.get(short, ()) if f.startswith(pkg + ".")]
            if len(cands) == 1:
                consider(cands[0])
                continue
        cands = index.short_names.get(short, set())
        if len(cands) == 1:
            consider(next(iter(cands)))
    return found

def rel_for_file(path: Path) -> str:
    rp = path.resolve()
    for root in SRC_ROOTS:
        try:
            return rp.relative_to(root.resolve()).as_posix()
        except ValueError:
            continue
    text = rp.read_text(encoding="utf-8", errors="ignore")
    m = PACKAGE_RE.search(text)
    pkg = m.group(1) if m else ""
    parts = pkg.split(".") if pkg else []
    return "/".join(parts + [rp.name])

def rel_for_fqn(fqn: str, index: RepoIndex) -> str:
    if fqn in index.type_file:
        return index.type_file[fqn]
    if fqn in index.module_file:
        return index.module_file[fqn]
    resolved = index.resolve_prefix(fqn)
    if resolved in index.type_file:
        return index.type_file[resolved]
    if resolved in index.module_file:
        return index.module_file[resolved]
    parts = fqn.split(".")
    return "/".join(parts[:-1] + [parts[-1] + ".hx"])

def fix_package(text: str, dest_rel: str) -> str:
    pkg = dest_rel.rsplit("/", 1)[0].replace("/", ".") if "/" in dest_rel else ""
    if re.search(r"(?m)^package [\w.]+;", text):
        if pkg:
            return re.sub(r"(?m)^package [\w.]+;", f"package {pkg};", text, count=1)
        return re.sub(r"(?m)^package [\w.]+;\s*\n", "", text, count=1)
    if pkg:
        return f"package {pkg};\n\n{text}"
    return text

def minimal_stub(fqn: str, dest_rel: str, kind: str) -> str:
    short = fqn.rsplit(".", 1)[-1]
    pkg = dest_rel.rsplit("/", 1)[0].replace("/", ".") if "/" in dest_rel else ""
    head = f"package {pkg};\n\n" if pkg else ""
    if kind == "interface":
        body = f"interface {short} {{}}"
    elif kind == "enum":
        body = f"enum {short} {{\n    __Stub;\n}}"
    elif kind == "typedef":
        body = f"typedef {short} = Dynamic;"
    elif kind == "abstract":
        body = f"abstract {short}(Dynamic) from Dynamic to Dynamic {{}}"
    else:
        # Haxe 4.0.5 has no rest-arg syntax; 8 optional Dynamic params accept
        # any super()/new() call a subclass stub or target may make.
        params = ", ".join(f"a{i}: Dynamic = null" for i in range(8))
        body = f"class {short} {{\n    public function new({params}) {{}}\n}}"
    return head + body + "\n"

LT = chr(60)
GT = chr(62)

def strip_type_params(text: str, shorts: set[str]) -> str:
    """Remove type arguments after references to non-generic types
    (crashlink sometimes annotates generic args on a non-generic stub)."""
    for short in shorts:
        pat = re.compile(rf"\b{re.escape(short)}{LT}")
        res = []
        pos = 0
        while True:
            m = pat.search(text, pos)
            if m is None:
                res.append(text[pos:])
                break
            res.append(text[pos:m.end() - 1])
            depth = 1
            j = m.end()
            while j != len(text) and depth != 0:
                if text[j] == LT:
                    depth += 1
                elif text[j] == GT:
                    depth -= 1
                j += 1
            if depth != 0:
                res.append(text[m.end() - 1:])
                break
            pos = j
        text = "".join(res)
    return text

def decls_in(text: str) -> dict:
    """Top-level type declarations: short name -> (kind, extends, brace, close)."""
    out = {}
    for m in re.finditer(r"(?m)^[ \t]*(class|enum|abstract|typedef|interface)\s+(\w+)(?:\s+extends\s+([\w.]+))?", text):
        kind, name, ext = m.groups()
        if name in out:
            continue
        brace = text.find("{", m.end())
        close = _match_brace(text, brace) if brace != -1 else -1
        out[name] = (kind, ext, brace, close, m.start())
    return out

def fqn_variants(fqn: str) -> set[str]:
    """Spelling variants of a type FQN (module-underscore conventions)."""
    parts = fqn.split(".")
    out = {fqn}
    for i, p in enumerate(parts):
        if p.startswith("_") and len(p) > 1:
            out.add(".".join(parts[:i] + [p[1:]] + parts[i + 1:]))
    if len(parts) >= 3:
        out.add(".".join(parts[:-2] + ["_" + parts[-2], parts[-1]]))
    return out
def _skip_string(text: str, i: int) -> int:
    """Index just past the string starting at text[i] == '"'."""
    i += 1
    while i != len(text) and text[i] != '"':
        if text[i] == "\\":
            i += 1
        i += 1
    return min(i + 1, len(text))

def _match_brace(text: str, open_idx: int) -> int:
    depth = 0
    i = open_idx
    while i != len(text):
        if text.startswith("//", i):
            j = text.find("\n", i)
            i = len(text) if j == -1 else j + 1
            continue
        if text.startswith("/*", i):
            j = text.find("*/", i + 2)
            i = len(text) if j == -1 else j + 2
            continue
        if text[i] == '"':
            i = _skip_string(text, i)
            continue
        if text[i] == "{":
            depth += 1
        elif text[i] == "}":
            depth -= 1
            if depth == 0:
                return i
        i += 1
    return -1

def _scan_to_semicolon(text: str, start: int) -> int:
    depth = 0
    i = start
    while i != len(text):
        if text.startswith("//", i):
            j = text.find("\n", i)
            i = len(text) if j == -1 else j + 1
            continue
        if text.startswith("/*", i):
            j = text.find("*/", i + 2)
            i = len(text) if j == -1 else j + 2
            continue
        if text[i] == '"':
            i = _skip_string(text, i)
            continue
        if text[i] in "{[(":
            depth += 1
        elif text[i] in "}])":
            depth -= 1
        elif text[i] == ";" and depth == 0:
            return i
        i += 1
    return -1

# --------------------------------------------------------------------------
# Stub generation (crashlink first, minimal fallback)
# --------------------------------------------------------------------------

class Stubber:
    def __init__(self, index: RepoIndex, original: Path):
        self.index = index
        self.original = original
        self.code = None
        self._load_tried = False
        self._obj_map: dict | None = None
        self._cache: dict[tuple, str | None] = {}

    def _ensure_code(self):
        if self._load_tried:
            return self.code
        self._load_tried = True
        if not self.original.is_file():
            eprint(f"stub_build: warning: original bytecode {self.original} not found; crashlink stubs unavailable")
            return None
        try:
            from crashlink.core import Bytecode
            t0 = time.monotonic()
            self.code = Bytecode.from_path(str(self.original))
            eprint(f"stub_build: loaded {self.original.name} in {time.monotonic() - t0:.1f}s")
        except Exception as e:
            eprint(f"stub_build: warning: cannot load {self.original}: {e}; crashlink stubs unavailable")
            self.code = None
        return self.code

    def _objects(self) -> dict:
        if self._obj_map is not None:
            return self._obj_map
        self._obj_map = {}
        code = self._ensure_code()
        if code is None:
            return self._obj_map
        from crashlink.core import Obj, destaticify
        for t in code.types:
            try:
                d = t.definition
            except Exception:
                continue
            if not isinstance(d, Obj):
                continue
            try:
                name = destaticify(d.name.resolve(code))
            except Exception:
                continue
            self._obj_map.setdefault(name, d)
            self._obj_map.setdefault(re.sub(r"\._", ".", name), d)
        return self._obj_map

    def crashlink_stub(self, fqn: str, dest_rel: str, single_only: bool = False) -> tuple[str, str] | None:
        code = self._ensure_code()
        if code is None:
            return None
        key = (fqn, dest_rel, single_only)
        if key not in self._cache:
            self._cache[key] = self._crashlink_stub(code, fqn, dest_rel, single_only)
        text, how = self._cache[key]
        return (text, how) if text is not None else None

    def _crashlink_stub(self, code, fqn: str, dest_rel: str, single_only: bool = False) -> str | None:
        from crashlink.pseudo.api import _stub_class, stub_file
        short = fqn.rsplit(".", 1)[-1]
        want_kind = self.index.type_kind.get(fqn)
        pat = rf"(?m)^\s*(class|enum|abstract|typedef|interface)\s+{re.escape(short)}\b"
        def present(t: str | None) -> bool:
            if t is None:
                return False
            m = re.search(pat, t)
            if m is None:
                return False
            # crashlink sometimes renders enums/typedefs as empty classes;
            # a kind mismatch would fail when the target uses constructors.
            return want_kind is None or m.group(1) == want_kind
        # Per-class stub first: fast once crashlink's registries are warm,
        # and covers interfaces. Whole-file stubbing remains as fallback.
        from crashlink.pseudo.hierarchy import _obj_functions, _obj_pair
        objs = self._objects()
        obj = objs.get(fqn) or objs.get(re.sub(r"\._", ".", fqn))
        if obj is not None:
            dyn, stat = _obj_pair(obj)
            count = 0
            for half in (dyn, stat):
                if half is not None:
                    try:
                        count += len(_obj_functions(code, half))
                    except Exception:
                        pass
            if count > 150:
                eprint(f"stub_build: warning: {fqn} has {count} methods; crashlink stub would be very slow, using fallback")
                return None, "crashlink"
            try:
                text = _stub_class(code, obj)
            except Exception as e:
                eprint(f"stub_build: warning: _stub_class failed for {fqn}: {e}")
                text = None
            if present(text):
                return fix_package(text, dest_rel), "crashlink"
        if single_only:
            return None, "crashlink"
        for needle in (dest_rel, Path(dest_rel).name):
            try:
                text = stub_file(code, needle)
            except Exception as e:
                eprint(f"stub_build: warning: stub_file({needle!r}) failed for {fqn}: {e}")
                text = None
            if present(text):
                if text is not None and "stub failed:" in text:
                    eprint(f"stub_build: warning: crashlink stub for {dest_rel} contains failures; using it anyway")
                return fix_package(text, dest_rel), "crashlink-file"  # type: ignore[arg-type]
        return None, "crashlink"

    def make(self, fqn: str, dest_rel: str, single_only: bool = False) -> tuple[str, str]:
        res = self.crashlink_stub(fqn, dest_rel, single_only)
        if res is not None:
            return res
        kind = self.index.type_kind.get(fqn, "class")
        text = self.source_decl_stub(fqn, dest_rel)
        if text is not None:
            eprint(f"stub_build: warning: no crashlink stub for {fqn} ({dest_rel}); using source-declared {kind} signature")
            return text, "source-decl"
        eprint(f"stub_build: warning: no crashlink stub for {fqn} ({dest_rel}); using minimal {kind} stub")
        return minimal_stub(fqn, dest_rel, kind), "minimal"

    def source_decl_stub(self, fqn: str, dest_rel: str) -> str | None:
        """Extract an enum/typedef/interface declaration verbatim from the
        repo source (signatures only, no bodies to pull in other deps)."""
        kind = self.index.type_kind.get(fqn)
        if kind not in ("enum", "typedef", "interface"):
            return None
        rel = self.index.type_file.get(fqn)
        src = self.index.abspath_of_rel(rel) if rel else None
        if src is None:
            return None
        text = src.read_text(encoding="utf-8", errors="ignore")
        short = fqn.rsplit(".", 1)[-1]
        m = re.search(rf"(?m)^[ \t]*(?:public\s+|private\s+)?{kind}\s+{re.escape(short)}\b", text)
        if m is None:
            return None
        if kind == "typedef":
            end = _scan_to_semicolon(text, m.start())
            if end == -1:
                return None
            decl = text[m.start():end + 1]
        else:
            brace = text.find("{", m.end())
            if brace == -1:
                return None
            close = _match_brace(text, brace)
            if close == -1:
                return None
            decl = text[m.start():close + 1]
        pkg = dest_rel.rsplit("/", 1)[0].replace("/", ".") if "/" in dest_rel else ""
        head = f"package {pkg};\n\n" if pkg else ""
        seen_imp: set[str] = set()
        imp_lines = []
        for imp in IMPORT_RE.findall(text):
            imp = imp.rstrip(".")
            if imp not in seen_imp:
                seen_imp.add(imp)
                imp_lines.append(f"import {imp};")
        if imp_lines:
            head += "\n".join(imp_lines) + "\n\n"
        return head + decl.strip() + "\n"

# --------------------------------------------------------------------------
# Project assembly, compile loop, verification
# --------------------------------------------------------------------------

class Builder:
    def __init__(self, index: RepoIndex, stubber: Stubber, proj: Path):
        self.index = index
        self.stubber = stubber
        self.proj = proj
        self.src = proj / "src"
        self.written: dict[str, str] = {}  # dest_rel -> how (target/crashlink/minimal)
        self.written_types: set[str] = set()  # type FQNs already present in written files
        self.non_generic: set[str] = set()  # short names proven non-generic by haxe errors
        self.stub_count = 0
        # crashlink annotates secondary types by flat package.Type name (and
        # underscore-module variants), but Haxe only resolves the module form
        # package.Module.Type for types declared in another type's file.
        self._ref_rewrites: list[tuple[str, str]] = []
        seen_rw: set[str] = set()
        for fqn, rel in index.type_file.items():
            short = fqn.rsplit(".", 1)[-1]
            stem = Path(rel).stem
            if stem == short:
                continue
            pkg = rel.rsplit("/", 1)[0].replace("/", ".") if "/" in rel else ""
            mod_form = f"{pkg}.{stem}.{short}" if pkg else f"{stem}.{short}"
            if fqn != mod_form:
                continue
            flat = f"{pkg}.{short}" if pkg else short
            under = f"{pkg}._{stem}.{short}" if pkg else f"_{stem}.{short}"
            for src_name in (flat, under):
                # Bare root-package shorts (no dot) would rewrite unrelated
                # identifiers everywhere (e.g. enum constructors); skip them.
                if "." in src_name and src_name != mod_form and src_name not in seen_rw:
                    seen_rw.add(src_name)
                    self._ref_rewrites.append((src_name, mod_form))
        self._ref_rewrites.sort(key=lambda kv: -len(kv[0]))
        self._ref_map = dict(self._ref_rewrites)

    def _canonicalize_refs(self, text: str) -> str:
        for src_name, dst in self._ref_rewrites:
            if src_name in text:
                text = re.sub(rf"\b{re.escape(src_name)}(?![\w.])", dst, text)
        return text

    def _write(self, rel: str, text: str, how: str) -> None:
        dest = self.src / rel
        dest.parent.mkdir(parents=True, exist_ok=True)
        dest.write_text(text, encoding="utf-8")
        self.written[rel] = how

    def _is_written(self, fqn: str) -> bool:
        return bool(fqn_variants(fqn).intersection(self.written_types))

    def _register_written(self, rel: str, text: str, requested: str | None, how: str) -> None:
        keys: set[str] = set()
        if requested:
            keys.add(requested)
        pkg = rel.rsplit("/", 1)[0].replace("/", ".") if "/" in rel else ""
        stem = Path(rel).stem
        for short in decls_in(text):
            if pkg:
                keys.add(f"{pkg}.{short}")
                keys.add(f"{pkg}.{stem}.{short}")
            else:
                keys.add(short)
                keys.add(f"{stem}.{short}")
            for f in self.index.short_names.get(short, ()):
                if self.index.type_file.get(f) == rel:
                    keys.add(f)
        if how in ("target", "crashlink-file"):
            keys.update(self.index.file_types.get(rel, ()))
        expanded: set[str] = set()
        for k in keys:
            expanded.update(fqn_variants(k))
        self.written_types.update(expanded)

    def _drop_written_decls(self, text: str, rel: str) -> str:
        """Remove declarations already written elsewhere from a whole-file stub."""
        pkg = rel.rsplit("/", 1)[0].replace("/", ".") if "/" in rel else ""
        stem = Path(rel).stem
        ranges = []
        for short, decl in decls_in(text).items():
            keys = {f"{pkg}.{short}", f"{pkg}.{stem}.{short}"} if pkg else {short, f"{stem}.{short}"}
            hit = False
            for k in keys:
                if k in self.written_types or fqn_variants(k).intersection(self.written_types):
                    hit = True
                    break
            if not hit:
                continue
            kind, ext, brace, close, start = decl
            if kind == "typedef":
                end = _scan_to_semicolon(text, start)
                if end == -1:
                    continue
                ranges.append((start, end + 1))
            elif close != -1:
                s = start
                while s > 0:
                    prev_end = s - 1
                    prev_start = text.rfind("\n", 0, prev_end) + 1
                    if prev_start == s:
                        break
                    if text[prev_start:prev_end].strip().startswith("@"):
                        s = prev_start
                    else:
                        break
                ranges.append((s, close + 1))
        if not ranges:
            return text
        out = text
        for s, e in sorted(ranges, reverse=True):
            out = out[:s] + out[e:]
        eprint(f"stub_build: dropped {len(ranges)} already-written declaration(s) from stub for {rel}")
        return out

    def add_target(self, path: Path) -> str:
        rel = rel_for_file(path)
        text = path.resolve().read_text(encoding="utf-8", errors="ignore")
        self._write(rel, text, "target")
        self._register_written(rel, text, None, "target")
        return rel

    def add_stub(self, fqn: str) -> bool:
        fqn = self._ref_map.get(fqn, fqn)
        if self._is_written(fqn):
            return False
        rel = rel_for_fqn(fqn, self.index)
        append = rel in self.written and self.written[rel] != "target"
        text, how = self.stubber.make(fqn, rel, single_only=append)
        text = self._canonicalize_refs(text)
        if self.non_generic:
            text = strip_type_params(text, self.non_generic)
        if append:
            body = re.sub(r"(?m)^package [\w.]+;\s*\n", "", text, count=1).strip()
            dest = self.src / rel
            dest.write_text(dest.read_text(encoding="utf-8").rstrip() + "\n\n" + body + "\n", encoding="utf-8")
            self._register_written(rel, body, fqn, how)
        else:
            if how == "crashlink-file":
                text = self._drop_written_decls(text, rel)
            self._write(rel, text, how)
            self._register_written(rel, text, fqn, how)
        self.stub_count += 1
        eprint(f"stub_build: stub [{how}] {fqn} -> src/{rel}")
        return True

    def stub_closure(self, fqns, own_fqns: set[str], max_depth: int = 1) -> bool:
        """Stub each FQN plus types referenced from their stub texts, to a
        limited depth. Depth-limited because stub signatures reference a
        large library graph that compilation may never need to type."""
        level = list(fqns)
        seen: set[str] = set(level)
        added = False
        depth = 0
        while level:
            next_level: list[str] = []
            for fqn in level:
                if fqn in own_fqns or self._is_written(fqn):
                    continue
                rel = rel_for_fqn(fqn, self.index)
                if not self.add_stub(fqn):
                    continue
                added = True
                if depth != max_depth:
                    dest = self.src / rel
                    if dest.is_file():
                        deps = referenced_types(dest.read_text(encoding="utf-8", errors="ignore"), own_fqns, self.index)
                        for dep in deps:
                            if dep not in seen and not self._is_written(dep):
                                seen.add(dep)
                                next_level.append(dep)
            level = next_level
            depth += 1
        return added

    def _written_rel_for(self, fqn: str) -> str | None:
        rel = rel_for_fqn(fqn, self.index)
        if rel in self.written:
            return rel
        short = fqn.rsplit(".", 1)[-1]
        for cand_rel in self.written:
            text = (self.src / cand_rel).read_text(encoding="utf-8", errors="ignore")
            if short in decls_in(text):
                return cand_rel
        return None

    def _insert_member(self, rel: str, short: str, field: str, kind: str, is_static: bool) -> bool:
        dest = self.src / rel
        text = dest.read_text(encoding="utf-8")
        decl = decls_in(text).get(short)
        if decl is None or decl[0] != "class" or decl[3] == -1:
            return False
        close = decl[3]
        if re.search(rf"\b{re.escape(field)}\b", text[decl[2]:close]):
            return False
        kw = "static " if is_static else ""
        if kind == "method":
            params = ", ".join(f"a{i}: Dynamic = null" for i in range(8))
            member = f"    public {kw}function {field}({params}): Dynamic {{\n        throw \"stub: {field}\";\n    }}"
        else:
            member = f"    public {kw}var {field}: Dynamic;"
        new = text[:close].rstrip() + "\n" + member + "\n" + text[close:]
        dest.write_text(new, encoding="utf-8")
        eprint(f"stub_build: patched stub src/{rel}: added {kind} {field} to {short}")
        return True

    def patch_member(self, type_name: str, field: str, kind: str, is_static: bool) -> bool:
        """Add a missing member to a stub: the named type's own stub file if
        it has one, else the first stubbed ancestor (for members inherited
        from huge classes we minimal-stubbed or whose stubs omit them)."""
        type_name = type_name.strip().lstrip("$")
        for pre in ("Class" + LT, "Type" + LT):
            if type_name.startswith(pre):
                type_name = type_name[len(pre):]
        if type_name.endswith(GT):
            type_name = type_name[:-1]
        cur = type_name
        seen: set[str] = set()
        while cur and cur not in seen:
            seen.add(cur)
            rel = self._written_rel_for(cur)
            if rel is None:
                resolved = self.index.resolve_prefix(cur)
                if resolved is None or resolved == cur:
                    return False
                cur = resolved
                continue
            if self.written.get(rel) != "target":
                return self._insert_member(rel, cur.rsplit(".", 1)[-1], field, kind, is_static)
            text = (self.src / rel).read_text(encoding="utf-8", errors="ignore")
            decl = decls_in(text).get(cur.rsplit(".", 1)[-1])
            ext = decl[1] if decl else None
            if not ext:
                return False
            cands = [ext]
            if "." in cur:
                cands.append(cur.rsplit(".", 1)[0] + "." + ext)
            nxt = None
            for cand in cands:
                resolved = self.index.resolve_prefix(cand)
                if resolved is not None:
                    nxt = resolved
                    break
            if nxt is None:
                return False
            cur = nxt
        return False

    def strip_all(self, short: str) -> bool:
        """Retroactively strip type arguments for `short` in all stub files."""
        changed = False
        for rel, how in self.written.items():
            if how == "target":
                continue
            dest = self.src / rel
            text = dest.read_text(encoding="utf-8", errors="ignore")
            new = strip_type_params(text, {short})
            if new != text:
                dest.write_text(new, encoding="utf-8")
                changed = True
        if changed:
            eprint(f"stub_build: stripped type arguments for {short} in stub files")
        return changed

    def compile_once(self, hl_path: Path, timeout: float) -> tuple[int, str, float]:
        env = dict(os.environ)
        local_lib = ROOT / ".haxe405-libs" / "haxelib"
        if "HAXELIB_PATH" not in env and local_lib.is_dir():
            env["HAXELIB_PATH"] = str(local_lib)
        cmd = ["bash", str(HAXE_GUARD), "haxe", "build.hxml"]
        t0 = time.monotonic()
        try:
            r = subprocess.run(cmd, cwd=self.proj, env=env, capture_output=True,
                               text=True, timeout=timeout)
            out = (r.stdout or "") + (r.stderr or "")
            return r.returncode, out, time.monotonic() - t0
        except subprocess.TimeoutExpired as e:
            out = ((e.stdout or b"").decode(errors="ignore") if isinstance(e.stdout, bytes) else (e.stdout or "")) \
                + f"\nstub_build: haxe timed out after {timeout}s\n"
            return 124, out, time.monotonic() - t0

def print_first_errors(output: str, limit: int = 25) -> None:
    lines = [l for l in output.splitlines() if l.strip()]
    errs = [l for l in lines if re.search(r":\d+: characters|error", l, re.I)]
    shown = (errs or lines)[:limit]
    eprint("stub_build: compile failed; first errors:")
    for l in shown:
        eprint(f"  {l}")
    if len(errs or lines) > limit:
        eprint(f"  ... ({len(errs or lines) - limit} more; full log in build.hxml dir: haxe.log)")

def verify_hl(hl_path: Path, target_fqns: list[str]) -> bool:
    from crashlink.core import Bytecode, SearchIndex
    code = Bytecode.from_path(str(hl_path))
    idx = SearchIndex.build(code)
    ok = True
    for fqn in target_fqns:
        hits = []
        for f in idx.search(fqn):
            name = code.full_func_name(f).lstrip("$")
            if name == fqn or name.startswith(fqn + "."):
                hits.append(name)
        print(f"stub_build: verify {fqn}: {len(hits)} function(s) in {hl_path.name}")
        if hits:
            print(f"stub_build:   e.g. {hits[0]}")
        ok = ok and bool(hits)
    return ok

def main() -> int:
    ap = argparse.ArgumentParser(description="Build a small .hl with one class's real source + dependency stubs.")
    ap.add_argument("targets", nargs="+", help="class names (Fx, en.Caltrop), bare stems, or .hx paths")
    ap.add_argument("--out", help="temp project directory (default: fresh mkdtemp)")
    ap.add_argument("--hl", help="output hl path (default: OUT/stub.hl)")
    ap.add_argument("--original", default=str(DEFAULT_ORIGINAL), help="original hlboot.dat for crashlink stubs")
    ap.add_argument("--timeout", type=float, default=180.0, help="per-compile timeout seconds")
    ap.add_argument("--max-iterations", type=int, default=60, help="compile/stub rounds")
    ap.add_argument("--no-verify", action="store_true", help="skip crashlink load check of output")
    args = ap.parse_args()
    t_start = time.monotonic()
    index = RepoIndex()
    target_files: list[Path] = []
    seen_files: set[Path] = set()
    for t in args.targets:
        for p in resolve_target(t, index):
            rp = p.resolve()
            if rp not in seen_files:
                seen_files.add(rp)
                target_files.append(p)
    proj = Path(args.out).resolve() if args.out else Path(tempfile.mkdtemp(prefix="stub-build-"))
    src_dir = proj / "src"
    if src_dir.exists():
        shutil.rmtree(src_dir)
    src_dir.mkdir(parents=True, exist_ok=True)
    hl_path = Path(args.hl).resolve() if args.hl else (proj / "stub.hl").resolve()
    hl_path.parent.mkdir(parents=True, exist_ok=True)
    builder = Builder(index, Stubber(index, Path(args.original)), proj)
    own_fqns: set[str] = set()
    target_fqns: list[str] = []
    target_rels: list[str] = []
    for p in target_files:
        rel = builder.add_target(p)
        target_rels.append(rel)
        own_fqns.update(index.file_types.get(rel, ()))
        stem = Path(rel).stem
        pkg_m = PACKAGE_RE.search(index.text_of_rel(rel))
        pkg = pkg_m.group(1) if pkg_m else ""
        main_fqn = f"{pkg}.{stem}" if pkg else stem
        if main_fqn in index.type_file:
            target_fqns.append(main_fqn)
        elif index.file_types.get(rel):
            target_fqns.append(index.file_types[rel][0])
        eprint(f"stub_build: target {main_fqn} -> src/{rel}")
    initial_deps: set[str] = set()
    for rel in target_rels:
        initial_deps.update(referenced_types(index.text_of_rel(rel), own_fqns, index))
    builder.stub_closure(sorted(initial_deps), own_fqns)
    # Haxe only types classes reachable from -main, so
    # the shim holds a static var of each target type to force typing.
    keep_vars = "".join(
        f"    static var __keep{i}: {fqn};\n" for i, fqn in enumerate(target_fqns)
    )
    (src_dir / "_StubMain.hx").write_text(
        "class _StubMain {\n" + keep_vars + "    static function main(): Void {}\n}\n",
        encoding="utf-8")
    libs = [line for line in BASE_HXML.read_text(encoding="utf-8").splitlines() if line.startswith("-lib ")]
    (proj / "build.hxml").write_text(
        "-cp src\n"
        f'-cp "{SUPPORT_SRC}"\n'
        + "".join(line + "\n" for line in libs + ["-lib hlsdl", "-lib hlopenal"])
        + "-D hl_check_align\n"
        "-D windowSize=1280x720\n"
        "-dce full\n"
        "--macro GameSetup.resources()\n"
        "--macro GameSetup.run(['src'])\n"
        "-main _StubMain\n"
        f'-hl "{hl_path}"\n',
        encoding="utf-8")
    total_compile = 0.0
    rc = 1
    output = ""
    for iteration in range(args.max_iterations + 1):
        rc, output, elapsed = builder.compile_once(hl_path, args.timeout)
        total_compile += elapsed
        (proj / "haxe.log").write_text(output, encoding="utf-8")
        eprint(f"stub_build: compile round {iteration} rc={rc} in {elapsed:.1f}s (stubs: {builder.stub_count})")
        if rc == 0:
            break
        added = False
        # No extern filter here: if haxe reports a stdlib/-lib type missing
        # (e.g. added after Haxe 4.0.5), stubbing it from hlboot is safe.
        missing = sorted(set(CLASS_NOT_FOUND_RE.findall(output)))
        if missing and builder.stub_closure(missing, own_fqns):
            added = True
        mod_missing = []
        for mod, typ in MODULE_TYPE_RE.findall(output):
            mod_missing.append(f"{mod}.{typ}")
        if mod_missing and builder.stub_closure(mod_missing, own_fqns):
            added = True
        patched = False
        for line in output.splitlines():
            loc = ERROR_LOC_RE.match(line)
            src_line = ""
            if loc:
                rel = loc.group(1)
                if rel.startswith("src/"):
                    rel = rel[4:]
                p = builder.src / rel
                if p.is_file():
                    rows = p.read_text(encoding="utf-8", errors="ignore").splitlines()
                    ln = int(loc.group(2))
                    if ln in range(1, len(rows) + 1):
                        src_line = rows[ln - 1]
            mh = HAS_NO_FIELD_RE.search(line)
            if mh:
                tname, field = mh.group(1), mh.group(2)
            else:
                mf = FIELD_NOT_FOUND_RE.search(line)
                if not mf:
                    continue
                field, tname = mf.group(1), mf.group(2)
            clean = tname.strip().lstrip("$")
            for pre in ("Class" + LT, "Type" + LT):
                if clean.startswith(pre):
                    clean = clean[len(pre):]
            if clean.endswith(GT):
                clean = clean[:-1]
            kind = "method" if re.search(rf"\b{re.escape(field)}\s*\(", src_line) else "var"
            short = clean.rsplit(".", 1)[-1]
            is_static = re.search(rf"\b{re.escape(short)}\s*\.\s*{re.escape(field)}\b", src_line) is not None
            if builder.patch_member(tname, field, kind, is_static):
                patched = True
        for fqn in sorted(set(TYPE_PARAMS_RE.findall(output))):
            short = fqn.rsplit(".", 1)[-1]
            builder.non_generic.add(short)
            if builder.strip_all(short):
                patched = True
        if not added and not patched:
            print_first_errors(output)
            print(f"stub_build: FAILED rc={rc}; project kept at {proj} (haxe.log there)")
            return 1
    if rc != 0:
        print_first_errors(output)
        print(f"stub_build: FAILED rc={rc} after {args.max_iterations} stub rounds; project kept at {proj}")
        return 1
    size = hl_path.stat().st_size if hl_path.is_file() else -1
    wall = time.monotonic() - t_start
    print(f"stub_build: OK {hl_path} ({size} bytes, {builder.stub_count} stub files)")
    print(f"stub_build: compile {total_compile:.1f}s, total {wall:.1f}s (full build ~100s); project {proj}")
    if args.no_verify:
        return 0
    try:
        return 0 if verify_hl(hl_path, target_fqns) else 1
    except Exception as e:
        eprint(f"stub_build: verification failed to load output: {e}")
        return 1

if __name__ == "__main__":
    sys.exit(main())