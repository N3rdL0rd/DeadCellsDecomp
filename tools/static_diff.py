#!/usr/bin/env python3
"""
Compare the static data of a rebuilt image with the original.

The function scorers compare function bodies. Values built at startup are not in
any function they score: static variables, class metadata such as cooldown name
tables, and the sources of shaders. This tool evaluates the startup function of
both images symbolically and reports every static field whose value differs, in
any initialisation order.

Usage:
    uv run tools/static_diff.py
    uv run tools/static_diff.py --original hlboot-windows.dat \\
        --recompiled deadcells/bin/windows/hlboot.dat

Exits with status 1 if a static field or a shader of the game differs.
"""
import argparse
import re
import sys
from collections import defaultdict
from pathlib import Path
from urllib.parse import unquote

from crashlink.core import Bytecode
from crashlink.disasm import type_name

sys.path.insert(0, str(Path(__file__).parent))
from diff_opcodes import ORIGINAL_HL, RECOMPILED_HL, game_top_level_names, top_level_name

SHADER_PREFIX = "oy4:namey"


class ClassRef(str):
    """The object holding the statics of one class."""


class Node:
    """A value built at startup, with everything later done to it."""

    def __init__(self, head):
        self.head = head
        self.changes = []

    def render(self, active):
        if id(self) in active:
            return "<cycle>"
        active.add(id(self))
        head = "".join(render(part, active) for part in self.head)
        if self.changes:
            head += "{" + ";".join("".join(render(p, active) for p in change) for change in self.changes) + "}"
        active.discard(id(self))
        return head


def render(value, active=None):
    if isinstance(value, Node):
        return value.render(set() if active is None else active)
    return str(value)


class Serialized:
    """A reader for Haxe's serialization format, as far as shader data uses it."""

    def __init__(self, text):
        self.text, self.pos = text, 0
        self.strings, self.objects = [], []

    def take(self):
        self.pos += 1
        return self.text[self.pos - 1]

    def number(self):
        match = re.compile(r"-?[0-9.+eE-]+").match(self.text, self.pos) if self.pos < len(self.text) else None
        self.pos = match.end()
        return match.group(0)

    def digits(self):
        match = re.compile(r"-?[0-9]+").match(self.text, self.pos)
        self.pos = match.end()
        return int(match.group(0))

    def until(self, end):
        items = []
        while self.text[self.pos] != end:
            items.append(self.value())
        self.pos += 1
        return items

    def value(self):
        code = self.take()
        if code == "n":
            return None
        if code in "tfzkmp":
            return {"t": True, "f": False, "z": 0}.get(code, code)
        if code == "i":
            return self.digits()
        if code == "d":
            return float(self.number())
        if code == "y":
            length = self.digits()
            self.pos += 1
            self.strings.append(unquote(self.text[self.pos : self.pos + length]))
            self.pos += length
            return self.strings[-1]
        if code == "R":
            return self.strings[self.digits()]
        if code == "r":
            return self.objects[self.digits()]
        if code == "u":
            return ("nulls", self.digits())
        if code in "alo":
            holder = {} if code == "o" else []
            self.objects.append(holder)
            items = self.until("g" if code == "o" else "h")
            if code == "o":
                holder.update(zip(items[::2], items[1::2]))
            else:
                holder.extend(items)
            return holder
        if code in "jw":
            name = self.value()
            if code == "j":
                self.pos += 1
                tag = self.digits()
            else:
                tag = self.value()
            self.pos += 1
            value = [name, tag, *[self.value() for _ in range(self.digits())]]
            self.objects.append(value)
            return value
        raise ValueError(f"unsupported serialized value {code!r} at {self.pos - 1}")


def shader_source(text):
    """A serialized shader without source positions or compiler-assigned variable ids."""
    ids, active = {}, set()

    def canonical(value, key=None):
        if key == "id" and isinstance(value, int):
            return str(ids.setdefault(value, len(ids)))
        if isinstance(value, int) and not isinstance(value, bool):
            value = float(value)  # builds differ in writing 2 or 2.0
        if not isinstance(value, (list, dict)):
            return repr(value)
        if isinstance(value, dict) and value.keys() >= {"file", "min", "max"}:
            return "_"
        # The declared parameters of a built-in function are not part of a
        # shader's version, and differ between compiler versions.
        if isinstance(value, list) and value[:2] == ["hxsl.Type", 14]:
            return "TFun"
        # Shared objects are written out at each use: which ones the compiler
        # shares differs between builds. Only true cycles are cut.
        if id(value) in active:
            return "<cycle>"
        active.add(id(value))
        if isinstance(value, list):
            out = "[" + ",".join(canonical(item) for item in value) + "]"
        else:
            out = "{" + ",".join(f"{k}:{canonical(value[k], k)}" for k in sorted(value)) + "}"
        active.discard(id(value))
        return out

    return canonical(Serialized(text).value())


def shaders(code):
    out = {}
    for text in code.strings.value:
        if text.startswith(SHADER_PREFIX):
            length, _, rest = text[len(SHADER_PREFIX):].partition(":")
            out[rest[: int(length)]] = shader_source(text)
    return out


def function_names(code):
    names = {f.findex.value: code.full_func_name(f) for f in code.functions}
    for native in code.natives:
        names[native.findex.value] = f"{native.lib.resolve(code)}.{native.name.resolve(code)}"
    return names


def field_name(code, type_index, field):
    definition = code.types[type_index].definition
    resolve = getattr(definition, "resolve_fields", None)
    fields = resolve(code) if resolve else getattr(definition, "fields", None)
    if fields is None or field >= len(fields):
        return f"#{field}"
    return fields[field].name.resolve(code)


class Constant:
    """A startup closure that does nothing but return a number."""

    def __init__(self, value):
        self.value = value


def constant_returns(code):
    """{function index: value} for the functions that only load and return an int."""
    out = {}
    for function in code.functions:
        ops = function.ops
        if len(ops) < 2 or ops[-1].op != "Ret" or any(op.op != "Int" for op in ops[:-1]):
            continue
        returned = ops[-1].df["ret"].value
        loads = {op.df["dst"].value: code.ints[op.df["ptr"].value].value for op in ops[:-1]}
        if returned in loads:
            out[function.findex.value] = loads[returned]
    return out


def static_values(code):
    """{'$Class.field': rendered value} for everything the startup function stores on a class."""
    entry = next(f for f in code.functions if f.findex.value == code.entrypoint.value)
    names = function_names(code)
    constants = {}
    for constant in code.constants:
        fields = constant.fields
        if fields:
            text = code.strings.value[fields[0].value]
            constants[constant._global.value] = repr(shader_source(text) if text.startswith(SHADER_PREFIX) else text)
    globals_seen = {}
    stores = defaultdict(list)
    loose = []
    regs = {}

    def reg(index):
        return regs.get(index, "?")

    def type_of(index):
        return entry.regs[index].value

    def change(target, *parts):
        if isinstance(target, Node):
            target.changes.append(parts)
        else:
            loose.append("".join(render(p) for p in (target, *parts)))

    returns = constant_returns(code)
    for op in entry.ops:
        kind, a = op.op, {key: value.value for key, value in op.df.items()}
        dst = a.get("dst")
        if kind == "Int":
            regs[dst] = code.ints[a["ptr"]].value
        elif kind == "Float":
            regs[dst] = code.floats[a["ptr"]].value
        elif kind == "String":
            text = code.strings.value[a["ptr"]]
            regs[dst] = repr(shader_source(text) if text.startswith(SHADER_PREFIX) else text)
        elif kind == "Bool":
            regs[dst] = bool(a["value"])
        elif kind == "Null":
            regs[dst] = "null"
        elif kind == "Type":
            regs[dst] = "type " + type_name(code, code.types[a["ty"]])
        elif kind == "GetGlobal":
            index = a["global"]
            if index in constants:
                regs[dst] = constants[index]
            elif index in globals_seen:
                regs[dst] = globals_seen[index]
            else:
                regs[dst] = ClassRef(type_name(code, code.types[code.global_types[index].value]))
        elif kind == "SetGlobal":
            index, value = a["global"], reg(a["src"])
            name = type_name(code, code.types[code.global_types[index].value])
            globals_seen[index] = ClassRef(name) if name.startswith("$") else value
        elif kind in ("Mov", "ToDyn", "SafeCast", "UnsafeCast", "ToVirtual", "ToInt", "ToSFloat", "ToUFloat", "Ref", "Unref"):
            regs[dst] = reg(a["src"])
        elif kind in ("Incr", "Decr"):
            value = reg(dst)
            step = 1 if kind == "Incr" else -1
            regs[dst] = value + step if isinstance(value, int) else Node([value, f"{step:+d}"])
        elif kind in ("Add", "Sub", "Mul", "Shl", "Or", "And", "Xor", "SShr", "UShr", "SDiv"):
            x, y = reg(a["a"]), reg(a["b"])
            if isinstance(x, int) and isinstance(y, int):
                regs[dst] = {
                    "Add": lambda: x + y, "Sub": lambda: x - y, "Mul": lambda: x * y,
                    "Shl": lambda: x << (y & 31), "Or": lambda: x | y, "And": lambda: x & y,
                    "Xor": lambda: x ^ y, "SShr": lambda: x >> (y & 31),
                    "UShr": lambda: (x & 0xFFFFFFFF) >> (y & 31), "SDiv": lambda: int(x / y) if y else 0,
                }[kind]()
            else:
                regs[dst] = Node([kind, "(", x, ",", y, ")"])
        elif kind == "New":
            regs[dst] = Node(["new " + type_name(code, code.types[type_of(dst)])])
        elif kind == "Field":
            target = reg(a["obj"])
            name = field_name(code, type_of(a["obj"]), a["field"])
            regs[dst] = Node([target, "." + name])
        elif kind == "SetField":
            target, value = reg(a["obj"]), reg(a["src"])
            name = field_name(code, type_of(a["obj"]), a["field"])
            if isinstance(target, ClassRef):
                stores[f"{target}.{name}"].append(value)
            else:
                change(target, f".{name}=", value)
        elif kind == "DynSet":
            change(reg(a["obj"]), f".{code.strings.value[a['field']]}=", reg(a["src"]))
        elif kind == "SetArray":
            change(reg(a["array"]), "[", reg(a["index"]), "]=", reg(a["src"]))
        elif kind in ("SetMem", "SetI8", "SetI16"):
            change(reg(a["bytes"]), "[", reg(a["index"]), "]=", reg(a["src"]))
        elif kind == "GetArray":
            regs[dst] = Node([reg(a["array"]), "[", reg(a["index"]), "]"])
        elif kind == "StaticClosure":
            value = returns.get(a["fun"])
            regs[dst] = Constant(value) if value is not None else "function " + names[a["fun"]]
        elif kind == "CallClosure" and isinstance(reg(a["fun"]), Constant):
            regs[dst] = reg(a["fun"]).value
        elif kind == "MakeEnum":
            parts = [f"{type_name(code, code.types[type_of(dst)])}#{a['construct']}("]
            for arg in a["args"]:
                parts += [reg(getattr(arg, "value", arg)), ","]
            regs[dst] = Node(parts + [")"])
        elif kind.startswith("Call"):
            if "args" in a:
                args = [reg(getattr(arg, "value", arg)) for arg in a["args"]]
            else:
                args = [reg(a[key]) for key in ("arg0", "arg1", "arg2", "arg3") if key in a]
            callee = reg(a["fun"]) if kind == "CallClosure" else names[a["fun"]]
            parts = [callee, "("]
            for arg in args:
                parts += [arg, ","]
            result = regs[dst] = Node(parts + [")"])
            # A call made for its effect changes the object it is given first.
            if args and isinstance(args[0], Node):
                change(args[0], "call ", callee, "(", *[p for arg in args[1:] for p in (arg, ",")], ")")

    return {key: "|".join(render(v) for v in values) for key, values in stores.items()}


def first_difference(a, b, width=90):
    at = next((i for i, (x, y) in enumerate(zip(a, b)) if x != y), min(len(a), len(b)))
    start = max(at - width // 2, 0)
    return a[start : start + width], b[start : start + width]


# Values that identify one particular build of the game rather than its behaviour.
BUILD_IDENTITY = re.compile(r"^libs\.\$GitVersion\.|^tool\.\$ServerApi\.SECRET$")


def compare(original_path, recompiled_path, *, windows=False):
    """(static field differences, shader differences), game classes only."""
    original = Bytecode.from_path(str(original_path))
    wanted = game_top_level_names(windows)
    statics = static_values(original)
    sources = shaders(original)
    del original
    recompiled = Bytecode.from_path(str(recompiled_path))
    rebuilt = static_values(recompiled)
    rebuilt_sources = shaders(recompiled)
    del recompiled

    # Fields only the rebuilt image stores are not counted: it keeps statics the
    # original's dead code elimination dropped.
    fields = [
        (key, value, rebuilt.get(key))
        for key, value in sorted(statics.items())
        if top_level_name(key.rsplit(".", 1)[0].lstrip("$")) in wanted
        and rebuilt.get(key) != value
        and not BUILD_IDENTITY.match(key)
    ]
    changed_shaders = sorted(
        name for name in set(sources) | set(rebuilt_sources) if sources.get(name) != rebuilt_sources.get(name)
    )
    return fields, changed_shaders


def main() -> None:
    parser = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    parser.add_argument("--original", default=str(ORIGINAL_HL))
    parser.add_argument("--recompiled", default=str(RECOMPILED_HL))
    parser.add_argument("--windows", action="store_true", help="also count the Windows-only classes as game classes")
    parser.add_argument("--limit", type=int, default=40, help="differences to print (default 40)")
    args = parser.parse_args()

    fields, changed_shaders = compare(args.original, args.recompiled, windows=args.windows)
    for name in changed_shaders:
        print(f"shader differs: {name}")
    for key, before, after in fields[: args.limit]:
        if after is None:
            print(f"static missing: {key}")
        else:
            x, y = first_difference(before, after)
            print(f"static differs: {key}\n    original: {x}\n    rebuilt:  {y}")
    print(f"{len(fields)} static fields and {len(changed_shaders)} shaders differ")
    sys.exit(1 if fields or changed_shaders else 0)


if __name__ == "__main__":
    main()
