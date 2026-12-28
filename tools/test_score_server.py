#!/usr/bin/env python3
"""Score server and project comparison tests over tiny bytecode images."""

import tempfile
import unittest
from pathlib import Path

from crashlink import core as hl
from diff_opcodes import compare_project
from score_server import Scorer

NAME = "$Fixture.identity"


def write_identity(path, type_index, *, copies=1, with_nop=False):
    code = hl.Bytecode.create_empty()
    code.strings.value.extend(["$Fixture", "identity", "alias"])
    signature = hl.Type()
    signature.kind.value = hl.Type.Kind.FUN.value
    signature.definition = hl.Fun()
    signature.definition.args = [hl.tIndex(type_index)]
    signature.definition.ret = hl.tIndex(type_index)
    code.types.append(signature)

    owner = hl.Type()
    owner.kind.value = hl.Type.Kind.OBJ.value
    owner.definition = hl.Obj()
    owner.definition.name = hl.strRef(0)
    owner.definition.super = hl.tIndex(-1)
    field = hl.Field()
    field.name = hl.strRef(2)
    field.type = hl.tIndex(len(code.types) - 1)
    owner.definition.fields.append(field)
    binding = hl.Binding()
    binding.field.value = 0
    binding.findex = hl.fIndex(0)
    owner.definition.bindings.append(binding)

    for i in range(copies):
        proto = hl.Proto()
        proto.name = hl.strRef(1)
        proto.findex = hl.fIndex(i)
        proto.pindex.value = -1
        owner.definition.protos.append(proto)

        func = hl.Function()
        func.type = hl.tIndex(len(code.types) - 1)
        func.findex = hl.fIndex(i)
        func.regs = [hl.tIndex(type_index)]
        func.ops = [hl.Opcode("Nop", {})] if with_nop else []
        func.ops.append(hl.Opcode("Ret", {"ret": hl.Reg(0)}))
        code.functions.append(func)

    code.types.append(owner)
    path.write_bytes(code.serialise())
    return path


class ScoreServerTest(unittest.TestCase):
    def setUp(self):
        self.directory = tempfile.TemporaryDirectory()
        self.addCleanup(self.directory.cleanup)
        self.root = Path(self.directory.name)
        self.ints = write_identity(self.root / "int.hl", 1)
        self.scorer = Scorer(self.ints)

    def project_result(self, path, **options):
        return compare_project(
            self.scorer.original, self.scorer.recompiled(path)[0], jobs=1, **options
        )[NAME]

    def score_one(self, path, **options):
        request = {"hl": str(path), "names": [NAME], "diff": True, **options}
        if "pairs" in options:
            del request["names"]
        return self.scorer.handle(request)["results"][0]

    def test_identical_ops_with_different_signatures_remain_unproven(self):
        bools = write_identity(self.root / "bool.hl", 3)
        project = self.project_result(bools)
        self.assertEqual((project["status"], project["equivalence"]), ("partial", "different"))
        self.assertEqual(project["score"], 1.0)
        single = self.score_one(bools)
        self.assertEqual(single["verdict"], "DIFFERENT")
        self.assertEqual(single["score"], 1.0)
        self.assertEqual(single["diff"], "")

    def test_proof_controls_matches_even_at_full_opcode_similarity(self):
        self.assertEqual(self.project_result(self.ints)["status"], "matched")
        self.assertEqual(self.score_one(self.ints)["verdict"], "EQUIVALENT")
        padded = write_identity(self.root / "padded.hl", 1, with_nop=True)
        self.assertEqual(self.project_result(padded)["status"], "equivalent")
        single = self.score_one(padded)
        self.assertEqual(single["verdict"], "EQUIVALENT")
        self.assertLess(single["score"], 1.0)
        self.assertIn("+Nop", single["diff"])
        diagnostic = self.project_result(self.ints, use_equivalence=False)
        self.assertEqual((diagnostic["status"], diagnostic["equivalence"]), ("partial", "skipped"))
        self.assertEqual(self.score_one(self.ints, use_equivalence=False)["verdict"], "DIFFERENT")

    def test_missing_and_ambiguous_names_do_not_pair(self):
        ambiguous = write_identity(self.root / "ambiguous.hl", 1, copies=2)
        self.assertEqual(self.project_result(ambiguous)["status"], "missing")
        self.assertEqual(self.score_one(ambiguous)["missing_in"], "recompiled")
        for name in ("identity", "$fixture.identity", "$Fixture.ident", "$Fixture.alias"):
            with self.subTest(name=name):
                single = self.score_one(self.ints, pairs=[[NAME, name]])
                self.assertEqual(single["verdict"], "MISSING")
                self.assertEqual(single["missing_in"], "recompiled")
        self.assertEqual(self.score_one(self.ints, names=["unknown"])["missing_in"], "original")

    def test_missing_image_does_not_break_following_request(self):
        result = self.scorer.handle({"hl": str(self.root / "absent.hl"), "names": [NAME]})
        self.assertIn("error", result)
        self.assertEqual(self.score_one(self.ints)["verdict"], "EQUIVALENT")


if __name__ == "__main__":
    unittest.main(verbosity=2)
