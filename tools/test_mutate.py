#!/usr/bin/env python3
"""Regression tests for the mutation operators in tools/mutate.py: every variant must still be
well-formed Haxe, whatever the operator rewrote."""
import sys
import unittest
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parent))
import mutate as M  # noqa: E402


class PolarityTest(unittest.TestCase):
    def test_return_after_a_block_does_not_swallow_the_block(self):
        # the left operand once ran back across the closing brace to the unrelated `if`
        body = "{ if (a != null) { b = 1; } return v >= 0.01; }"
        for out in M.op_polarity(body):
            self.assertIn("if (a != null) { b = 1; }", out)
            self.assertIn("return !(v < 0.01);", out)
            self.assertTrue(M._balanced(out))

    def test_a_lambda_body_is_inverted_not_the_lambda(self):
        body = "{ f(() -> a.b > 0 && g() > 1.5); }"
        outs = M.op_polarity(body)
        self.assertTrue(outs)
        for out in outs:
            self.assertIn("() -> ", out)
            self.assertNotIn("!(() ->", out)
            self.assertTrue(M._balanced(out))

    def test_generic_type_arguments_are_not_comparisons(self):
        body = "{ var m: Map<String, Array<Int>> = null; return m == null; }"
        self.assertEqual(M.op_polarity(body), [])


class CleanupTest(unittest.TestCase):
    def test_apply_removes_losing_variants_from_the_worktree_not_the_main_repo(self):
        import tempfile
        with tempfile.TemporaryDirectory() as tmp:
            wt = Path(tmp)
            src = wt / "deadcells" / "src" / "game"
            src.mkdir(parents=True)
            f = src / "A.hx"
            f.write_text("package;\n\nclass A {\n    public function f(): Void { }\n"
                         "    public function f__v1(): Void { }\n}\n")
            M.cmd_apply(wt, {})
            self.assertNotIn("__v", f.read_text())
            self.assertIn("public function f(): Void", f.read_text())


class InlineTest(unittest.TestCase):
    BODY = """{
      var var12: Float = this.x + 1.0;
      var var13: Int = Std.int(var12);
      this.foo(var13);
      var var14: Bool = this.a;
      if (var14) { this.bar(); }
      var var15: Int = 3;
      var15 = 4;
      var var16: Int = 5;
      this.baz(var16, var16);
      var var17: Array<Int> = [1, 2];
      this.qux(var17);
    }"""

    def test_chains_inline_but_reassigned_and_reused_temporaries_stay(self):
        out = M.op_inline(self.BODY)[0]
        self.assertIn("this.foo((Std.int((this.x + 1.0))));", out)
        self.assertIn("if (this.a) { this.bar(); }", out)
        self.assertIn("this.qux(([1, 2]));", out)  # a generic-typed declaration is still recognised
        self.assertIn("var var15: Int = 3;", out)  # assigned later
        self.assertIn("var var16: Int = 5;", out)  # used twice
        self.assertTrue(M._balanced(out))

    def test_non_temporaries_are_left_alone(self):
        self.assertEqual(M.op_inline("{ var named: Int = 1; this.f(named); }"), [])


if __name__ == "__main__":
    unittest.main()
