#!/usr/bin/env python3
"""Append, inspect, apply and remove temporary Haxe method variants."""

import argparse
from dataclasses import dataclass
from pathlib import Path
import re
import sys

ROOT = Path(__file__).resolve().parent.parent
SOURCE = ROOT / "deadcells" / "src"
IDENT = re.compile(r"[A-Za-z_][A-Za-z_0-9]*")
VARIANT = re.compile(r"(?P<base>\w+)__v(?P<number>[0-9]+)")
VARIANT_MARKER = re.compile(r"__v[0-9]")
MODIFIERS = {"public", "private", "static", "override", "dynamic", "inline",
             "final", "extern", "macro", "abstract", "overload"}
LEXEME = re.compile(r'''\s+|//[^\r\n]*|/\*|~/|["']|[A-Za-z_][A-Za-z_0-9]*|->|.''', re.DOTALL)
PAIRS = {"(": ")", "[": "]", "{": "}"}
CLOSERS = set(PAIRS.values())


@dataclass
class Token:
    value: str
    start: int
    end: int


def literal_end(text, start, quote):
    i = start + len(quote)
    closing = "/" if quote == "~/" else quote
    in_set = False
    while i < len(text):
        ch = text[i]
        if ch == "\\":
            i += 2
            continue
        if quote == "'" and text.startswith("${", i):
            depth = 1
            for token in tokens(text, i + 2):
                if token.value == "{":
                    depth += 1
                elif token.value == "}":
                    depth -= 1
                    if depth == 0:
                        i = token.end
                        break
            else:
                raise ValueError("unterminated string interpolation")
            continue
        if quote == "~/":
            if ch == "[":
                in_set = True
            elif ch == "]":
                in_set = False
        if ch == closing and not in_set:
            i += 1
            if quote == "~/":
                while i < len(text) and text[i].isalpha():
                    i += 1
            return i
        i += 1
    raise ValueError("unterminated string or regular expression")


def tokens(text, i=0):
    while i < len(text):
        match = LEXEME.match(text, i)
        value = match[0]
        end = match.end()
        if value == "/*":
            close = text.find("*/", end)
            if close == -1:
                raise ValueError("unterminated block comment")
            end = close + 2
        elif not value.isspace() and not value.startswith("//"):
            if value in ('"', "'", "~/"):
                end = literal_end(text, i, value)
                value = text[i:end]
            yield Token(value, i, end)
        i = end


@dataclass
class Method:
    name: str
    static: bool
    signature: tuple
    declaration: int
    header: int
    name_token: Token
    body_start: int
    end: int
    braced: bool


@dataclass
class Class:
    name: str
    kind: str
    close: int
    methods: list


class Source:
    def __init__(self, text):
        self.text = text
        self.ts = list(tokens(text))
        self.pairs = {}
        stack = []
        for i, token in enumerate(self.ts):
            if token.value in PAIRS:
                stack.append(i)
            elif token.value in CLOSERS:
                if not stack or PAIRS[self.ts[stack[-1]].value] != token.value:
                    raise ValueError("unbalanced Haxe delimiters")
                self.pairs[stack.pop()] = i
        if stack:
            raise ValueError("unbalanced Haxe delimiters")
        self.package = ""
        self.classes = list(self.read_classes())

    def value(self, i):
        return self.ts[i].value if 0 <= i < len(self.ts) else ""

    def skip(self, i):
        return self.pairs.get(i, i) + 1

    def angles(self, i):
        depth = 1
        i += 1
        while self.value(i):
            v = self.value(i)
            if v == "<":
                depth += 1
            elif v == ">":
                depth -= 1
                if depth == 0:
                    return i + 1
            i = self.skip(i)
        raise ValueError("unterminated type parameters")

    def type_end(self, i):
        while self.value(i) == "?":
            i += 1
        if self.value(i) in ("(", "{"):
            i = self.skip(i)
        else:
            if not IDENT.fullmatch(self.value(i)):
                raise ValueError("expected a return type")
            i += 1
            while self.value(i) == "." and IDENT.fullmatch(self.value(i + 1)):
                i += 2
            if self.value(i) == "<":
                i = self.angles(i)
        if self.value(i) in ("->", "&"):
            return self.type_end(i + 1)
        return i

    def method(self, i, header, declaration, limit):
        name = self.ts[i + 1]
        j = i + 2
        if self.value(j) == "<":
            j = self.angles(j)
        if self.value(j) != "(":
            raise ValueError(f"expected parameters for {name.value}")
        j = self.skip(j)
        if self.value(j) == ":":
            j = self.type_end(j + 1)
        start = j
        braced = self.value(j) == "{"
        if braced:
            j = self.skip(j)
        else:
            # Expression bodies and declarations end at a top-level semicolon.
            # Stop at the next member too, rather than swallowing it if no ';' follows.
            while j < limit:
                v = self.value(j)
                if v == ";":
                    j += 1
                    break
                if j > start and (v in MODIFIERS or v in {"var", "function", "@", "#"}):
                    break
                j = self.skip(j)
        modifiers = [t.value for t in self.ts[header:i]]
        signature = (tuple(sorted(m for m in modifiers if m != "override")),
                     tuple(t.value for t in self.ts[i + 2:start]))
        return Method(name.value, "static" in modifiers, signature,
                      self.ts[declaration].start, self.ts[header].start, name,
                      self.ts[start].start, self.ts[j - 1].end, braced), j

    def members(self, start, limit):
        i = start
        while i < limit:
            declaration = i
            while self.value(i) == "@":
                i += 1
                if self.value(i) == ":":
                    i += 1
                i += 1  # metadata name
                while self.value(i) == ".":
                    i += 2
                if self.value(i) == "(":
                    i = self.skip(i)
            header = i
            while self.value(i) in MODIFIERS:
                i += 1
            v = self.value(i)
            if v == "function" and IDENT.fullmatch(self.value(i + 1)):
                method, i = self.method(i, header, declaration, limit)
                yield method
            elif v == "var" or self.value(i - 1) == "final":
                # Skip field initializers, which can themselves contain functions.
                while i < limit and self.value(i) != ";":
                    i = self.skip(i)
                i += 1
            else:
                i = self.skip(i)

    def read_classes(self):
        i = 0
        while i < len(self.ts):
            kind = self.value(i)
            if kind == "package":
                i += 1
                while self.value(i) not in (";", ""):
                    self.package += self.value(i)
                    i += 1
            elif kind in {"class", "interface", "abstract"} and IDENT.fullmatch(self.value(i + 1)):
                # 'abstract class' and 'enum abstract' use the corresponding name token.
                if kind == "abstract" and self.value(i + 1) == "class":
                    i += 1
                    kind = "class"
                name = self.value(i + 1)
                i += 2
                while self.value(i) not in ("{", ""):
                    i = self.angles(i) if self.value(i) == "<" else self.skip(i)
                if self.value(i) == "{":
                    close = self.pairs[i]
                    yield Class(name, kind, self.ts[close].start, list(self.members(i + 1, close)))
                    i = close
            i = self.skip(i)

    def target(self, class_name, method_name, static):
        matches = [(cls, method) for cls in self.classes if cls.name == class_name
                   for method in cls.methods if method.name == method_name
                   and (not static or method.static)]
        if len(matches) != 1:
            raise ValueError(f"expected one declaration of {class_name}.{method_name}, found {len(matches)}")
        cls, method = matches[0]
        if cls.kind != "class" or not method.braced:
            raise ValueError("variants require a class method with a braced body")
        return cls, method

    def remove(self, method):
        start, end = method.declaration, method.end
        line_start = self.text.rfind("\n", 0, start) + 1
        line_end = self.text.find("\n", end)
        if line_end != -1 and not self.text[end:line_end].strip():
            end = line_end + 1
            if not self.text[line_start:start].strip():
                start = line_start
        return start, end, ""

    def rewrite(self, edits):
        parts = []
        cursor = 0
        for start, end, replacement in sorted(edits):
            parts.extend((self.text[cursor:start], replacement))
            cursor = end
        parts.append(self.text[cursor:])
        return "".join(parts)


def family(cls, method):
    for other in cls.methods:
        match = VARIANT.fullmatch(other.name)
        if match and match["base"] == method.name:
            yield int(match["number"]), other


def add_variant(source, cls, original, body):
    number = max((n for n, _ in family(cls, original)), default=0) + 1
    name = f"{original.name}__v{number}"
    line_start = source.text.rfind("\n", 0, cls.close) + 1
    multiline = not source.text[line_start:cls.close].strip()
    start = line_start if multiline else cls.close
    indent = source.text[source.text.rfind("\n", 0, original.header) + 1:original.header]
    indent = (indent if not indent.strip() else "    ") if multiline else ""
    newline = "\r\n" if "\r\n" in source.text else "\n"
    body = body.strip("\r\n")
    body_source = Source("{" + body + "\n}")
    if body_source.pairs[0] != len(body_source.ts) - 1:
        raise ValueError("body closes outside the variant method")
    body = body.strip() if body_source.value(1) == "{" and (
        body_source.pairs[1] == len(body_source.ts) - 2) else (
        "{" + newline + body + newline + indent + "}")
    # Override only belongs on the original method. Do not duplicate metadata
    # such as @:overload or @:native onto a temporary sibling.
    modifiers = source.text[original.header:original.name_token.start]
    for token in tokens(modifiers):
        if token.value == "override":
            end = token.end
            while end < len(modifiers) and modifiers[end] in " \t":
                end += 1
            modifiers = modifiers[:token.start] + modifiers[end:]
            break
    header = modifiers + name + source.text[original.name_token.end:original.body_start]
    return source.rewrite([(start, start, indent + header + body + newline)]), name


def apply_variant(source, cls, original, version):
    variants = list(family(cls, original))
    matches = [method for _, method in variants if method.name == original.name + "__" + version]
    if len(matches) != 1:
        raise ValueError(f"expected one {original.name}__{version} declaration")
    chosen = matches[0]
    if not chosen.braced or chosen.signature != original.signature:
        raise ValueError(f"signature of {chosen.name} differs from {original.name}")
    edits = [source.remove(method) for _, method in variants]
    edits.append((original.body_start, original.end, source.text[chosen.body_start:chosen.end]))
    return source.rewrite(edits)


def source_files(path=None):
    if path is not None:
        return [path]
    return sorted(SOURCE.rglob("*.hx"))


def load(path):
    with path.open(encoding="utf-8", newline="") as stream:
        return stream.read()


def save(path, text):
    with path.open("w", encoding="utf-8", newline="") as stream:
        stream.write(text)


def locate(qualified, path):
    owner, sep, method_name = qualified.rpartition(".")
    if not sep or not owner or not IDENT.fullmatch(method_name):
        raise ValueError("expected Class.method")
    static = "$" in owner
    owner = owner.replace("$", "")
    package, _, class_name = owner.rpartition(".")
    if method_name == "__constructor__":
        method_name, static = "new", False
    matches = []
    class_pattern = re.compile(r"\bclass\s+" + re.escape(class_name) + r"\b")
    for file in source_files(path):
        text = load(file)
        if path is None and not class_pattern.search(text):
            continue
        source = Source(text)
        if not any(cls.name == class_name for cls in source.classes):
            continue
        if path is None and package and package not in {source.package, ".".join(
                part for part in (source.package, file.stem) if part)}:
            continue
        matches.append((file, source))
    if len(matches) != 1:
        raise ValueError(f"expected one source file for {owner}, found {len(matches)}; use --file")
    file, source = matches[0]
    return file, source, *source.target(class_name, method_name, static)


def main(argv=None):
    parser = argparse.ArgumentParser(description=__doc__)
    sub = parser.add_subparsers(dest="command", required=True)
    add = sub.add_parser("add", help="append a numbered alternative body")
    add.add_argument("name")
    add.add_argument("--body-file", required=True, type=Path)
    apply = sub.add_parser("apply", help="replace the original body and remove its variants")
    apply.add_argument("name")
    apply.add_argument("version")
    scan = {command: sub.add_parser(command) for command in ("list", "clean", "check")}
    for command in (add, apply, *scan.values()):
        command.add_argument("--file", type=Path, help="restrict to one Haxe source file")
    args = parser.parse_args(argv)
    try:
        if args.command in ("add", "apply"):
            path, source, cls, original = locate(args.name, args.file)
            if args.command == "add":
                text, name = add_variant(source, cls, original, load(args.body_file))
                save(path, text)
                print(f"{path}: {cls.name}.{name}")
            else:
                save(path, apply_variant(source, cls, original, args.version))
            return 0
        found = False
        for path in source_files(args.file):
            text = load(path)
            if not VARIANT_MARKER.search(text):
                continue
            source = Source(text)
            variants = [(cls, method) for cls in source.classes for method in cls.methods
                        if VARIANT.fullmatch(method.name)]
            if variants:
                found = True
                if args.command == "clean":
                    save(path, source.rewrite(source.remove(method) for _, method in variants))
                else:
                    for cls, method in variants:
                        print(f"{path}: {cls.name}.{method.name}")
        return int(args.command == "check" and found)
    except (OSError, ValueError) as exc:
        print(f"error: {exc}", file=sys.stderr)
        return 2


if __name__ == "__main__":
    sys.exit(main())
