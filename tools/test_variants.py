#!/usr/bin/env python3
"""Tests for temporary Haxe variants and the score server alias protocol."""

from contextlib import redirect_stderr, redirect_stdout
import io
import json
import os
from pathlib import Path
import socket
import tempfile
import unittest
from unittest.mock import patch

import variants


class VariantSourceTest(unittest.TestCase):
    def setUp(self):
        temp = tempfile.TemporaryDirectory()
        self.addCleanup(temp.cleanup)
        self.root = Path(temp.name)
        self.source = self.root / "src"
        self.source.mkdir()
        self.hx = self.source / "Widget.hx"
        self.body = self.root / "body.txt"
        self.stdout = io.StringIO()
        self.stderr = io.StringIO()

    def cli(self, *args):
        self.stdout.seek(0)
        self.stdout.truncate()
        self.stderr.seek(0)
        self.stderr.truncate()
        with patch.object(variants, "SOURCE", self.source), redirect_stdout(self.stdout), redirect_stderr(self.stderr):
            return variants.main(list(map(str, args)))

    def add(self, name, body):
        self.body.write_text(body)
        self.assertEqual(self.cli("add", name, "--file", self.hx, "--body-file", self.body),
                         0, self.stderr.getvalue())

    def test_add_and_apply_preserve_existing_members_and_multiline_signature(self):
        original = '''package tool;
class Widget extends Parent {
    @:keep
    public override /* override { ignored } */ function render<T>(
        ?label:String = "{\\\"}", /* } */
        item:T
    ): { result: T } // keep delimiter on next line
    {
        trace('code ${format('nested }')}');
        return {result: item};
    }
    public dynamic function paint():Void {}
}
class Secondary { function render() {} }
'''
        self.hx.write_text(original)
        first = '{ return { result: item }; }'
        second = '{\n        var result = item; // }\n        return {result: result};\n    }'
        self.add("tool.Widget.render", first)
        self.add("tool.Widget.render", second)
        self.add("tool.Widget.paint", '{}')
        augmented = self.hx.read_text()
        closing = original.index("}\nclass Secondary")
        self.assertTrue(augmented.startswith(original[:closing]))
        self.assertTrue(augmented.endswith(original[closing:]))
        self.assertIn("public /* override { ignored } */ function render__v2<T>(", augmented)
        self.assertIn("public dynamic function paint__v1():Void", augmented)
        self.assertEqual(self.cli("list"), 0)
        self.assertIn("Widget.render__v1", self.stdout.getvalue())
        self.assertIn("Widget.render__v2", self.stdout.getvalue())
        self.assertEqual(self.cli("apply", "tool.Widget.render", "v2"), 0, self.stderr.getvalue())
        self.assertEqual(self.cli("check"), 1)
        self.assertNotIn("Widget.render__v", self.stdout.getvalue())
        self.assertIn("Widget.paint__v1", self.stdout.getvalue())
        self.assertEqual(self.cli("clean"), 0, self.stderr.getvalue())
        self.assertEqual(self.cli("check"), 0)
        self.assertEqual(self.hx.read_text(), original.replace(
            "{\n        trace('code ${format('nested }')}');\n        return {result: item};\n    }", second))

    def test_static_and_constructor_variants_clean_byte_for_byte(self):
        original = (b'package tool;\r\n'
                    b'class Widget { public function new() {} public static function size(x:Int):Int { return x; } }')
        self.hx.write_bytes(original)
        self.add("tool.$Widget.size", 'return x * 2;')
        self.add("tool.$Widget.__constructor__", '{ trace(~/[}/]/g); }')
        self.assertEqual(self.cli("check"), 1)
        self.assertIn("Widget.size__v1", self.stdout.getvalue())
        self.assertIn("Widget.new__v1", self.stdout.getvalue())
        self.assertIn(b'public static function size__v1(x:Int)', self.hx.read_bytes())
        self.assertEqual(self.cli("clean", "--file", self.hx), 0, self.stderr.getvalue())
        self.assertEqual(self.hx.read_bytes(), original)

    def test_apply_rejects_changed_signature_without_modifying_file(self):
        original = '''class Widget {
    static function run(a:Int):Int { return a; }
    @:keep static function run__v1(a:Float):Int { return 1; }
}
'''
        self.hx.write_text(original)
        self.assertEqual(self.cli("apply", "$Widget.run", "v1"), 2)
        self.assertIn("signature", self.stderr.getvalue())
        self.assertEqual(self.hx.read_text(), original)
        self.assertEqual(self.cli("clean"), 0)
        self.assertEqual(self.hx.read_text(), original.replace(
            "    @:keep static function run__v1(a:Float):Int { return 1; }\n", ""))

    def test_check_ignores_non_methods_and_cleans_secondary_types(self):
        original = '''class Widget {
    // function documented__v1() { }
    static var msg = "function example__v2() { }";
    function regular() {
        function local__v3() {}
        return local__v3;
    }
}
interface Other {
    function keep():Void;
}
'''
        self.hx.write_text(original)
        self.assertEqual(self.cli("check"), 0)
        self.hx.write_text(original.replace("    function keep():Void;",
                           "    function keep():Void;\n    function keep__v4():Void;"))
        self.assertEqual(self.cli("check"), 1)
        self.assertIn("Other.keep__v4", self.stdout.getvalue())
        self.assertEqual(self.cli("clean"), 0, self.stderr.getvalue())
        self.assertEqual(self.hx.read_text(), original)

    def test_rejects_body_that_breaks_out_of_method(self):
        self.hx.write_text("class Widget { function run() {} }")
        self.body.write_text("} function injected() {")
        self.assertEqual(self.cli("add", "Widget.run", "--body-file", self.body), 2)
        self.assertEqual(self.hx.read_text(), "class Widget { function run() {} }")


SCORE_SOCKET = Path(os.environ.get("SCORE_SOCKET", "/tmp/deadcells-score.sock"))
SCORE_HL = Path(os.environ.get("VARIANT_TEST_HL", variants.ROOT / "deadcells/bin/hlboot.dat"))


@unittest.skipUnless(SCORE_SOCKET.is_socket() and SCORE_HL.is_file(),
                     "needs a running score server and a recompiled hlboot.dat")
class ScoreAliasTest(unittest.TestCase):
    def test_identity_alias_preserves_scores_and_diffs(self):
        names = ["tool.CPoint.getSerializeSchema", "$Assets.getItem", "tool.$CPoint.__constructor__"]
        request = {"hl": str(SCORE_HL.resolve()), "diff": True}
        with socket.socket(socket.AF_UNIX, socket.SOCK_STREAM) as conn:
            conn.settimeout(40)
            conn.connect(str(SCORE_SOCKET))
            with conn.makefile("rwb") as stream:
                def query(**extra):
                    stream.write((json.dumps({**request, **extra}) + "\n").encode())
                    stream.flush()
                    response = json.loads(stream.readline())
                    self.assertNotIn("error", response)
                    return response["results"]

                direct = query(names=names)
                for result in direct:
                    self.assertIn(result["verdict"], ("EXACT", "EQUIVALENT", "DIFFERENT"))
                self.assertEqual(query(pairs=[[name, name] for name in names]), direct)
                missing = query(pairs=[[names[0], "tool.CPoint.notARealMethod"]])[0]
                self.assertEqual(missing["missing_in"], "recompiled")
                self.assertEqual(missing["name"], names[0])
                self.assertEqual(missing["recomp_name"], "tool.CPoint.notARealMethod")
                no_variants = query(names=["$Assets.getItem"], variants=True)[0]
                self.assertEqual(no_variants["missing_in"], "variants")


if __name__ == "__main__":
    unittest.main(verbosity=2)
