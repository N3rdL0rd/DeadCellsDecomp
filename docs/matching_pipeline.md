# Matching & diffing pipeline

This describes how bytecode matching is measured and reported in this project, adapted to HashLink bytecode through [crashlink](https://github.com/N3rdL0rd/crashlink).

## Build and comparison loop

1. Install the Haxe 4.0.5 toolchain and patched libraries described in [Getting Started](gettingstarted.md).
2. Build the matching target from `deadcells/`:

   ```bash
   haxe build.match.hxml
   ```

   When several worktrees or agents compile concurrently, wrap the command with
   `tools/haxe_guard.sh haxe build.match.hxml`. It serialises builds through a
   shared set of `flock` slots under `/tmp/deadcells-haxe-slots` (`HAXE_GUARD_SLOTS`,
   default 8) so parallel compiles cannot exhaust RAM.

   This produces `deadcells/bin/client.hl`. `build.match.hxml` includes `_MatchInclude.hx`, sets `-dce no`, and includes both `src/game` and `src/vendor` so every decompiled module is present in the output.

3. Load the original `hlboot.dat` and the recompiled `deadcells/bin/client.hl` with `crashlink.core.Bytecode.from_path()`.
4. Index both images with `crashlink.core.SearchIndex.build()`. Functions pair by their full `"Class.method"` name rather than function index.
5. Disassemble both sides with resolved operands. String, integer, float, function, and type operands resolve to their semantic values, so a diff is not affected by constant-pool ordering.
6. Score opcode sequences with `difflib.SequenceMatcher`, and compare differing functions with crashlink's behavioural signatures (`crashlink.equivalence`).

`crashlink` equivalence signatures collapse register numbering, instruction ordering, pure computations, constant materialisation, dead code, jump layout, and branch polarity. A matching signature proves the two functions behave identically even when their opcodes differ. The signature check remains strict about calls, stores, allocations, and checks that can throw; use `--relaxed` only when ignoring those throwing checks is acceptable.

## Tools

### `tools/diff_opcodes.py`

Compares all functions or only game functions and prints a summary.

```bash
uv run tools/diff_opcodes.py --game-only
uv run tools/diff_opcodes.py --function Boot.main
uv run tools/diff_opcodes.py --function Boot.main --explain
uv run tools/diff_opcodes.py --game-only --json report.json
```

Options:

- `--game-only` excludes vendored libraries and the Haxe/HashLink/SDL standard libraries.
- `--no-equivalence` skips behavioural signature checks.
- `--relaxed` uses relaxed signatures.
- `--jobs N` controls worker processes for signature checks. The default is 4
  (override with `DIFF_OPCODES_JOBS`); full-project comparisons are serialised
  across processes with a lock so concurrent reports cannot exhaust memory.

The summary classifies functions as byte-identical, proven equivalent, partial, or missing, and reports the average equivalence-adjusted score. A function is matched when it is byte-identical or proven equivalent. Partial functions include those with differing signatures and those for which crashlink cannot produce a signature.

### `tools/diff_report.py`

Builds a standalone HTML report containing unified opcode diffs for every function that is not byte-identical. The report includes partial functions, functions proven equivalent despite differing opcodes, and functions missing from the recompiled build.

```bash
uv run tools/diff_report.py --game-only --output function-diffs.html
```

The report is filterable by function name and status. Each entry shows the raw opcode match score, original and recompiled instruction counts, and a unified diff using resolved operands. Clicking a row expands its diff.

### `tools/build_site.py`

Generates the progress page at `docs/progress/index.html` and records a snapshot in `docs/progress/history.json`.

```bash
uv run tools/build_site.py
```

The page combines the per-function matching results with the `// This file has been completely decompiled.` marker scan. Its overview shows:
- the matched-function percentage and counts for byte-identical, proven-equivalent, partial, and missing functions;
- a segmented match bar;
- the average opcode score and marked-complete file count;
- a history chart drawn from `history.json`;
- a searchable, sortable, filterable per-class table.

Snapshots record the commit, dirty state, timestamp, match counts, average score, and marked-file counts. Rerunning on the same commit updates that commit's snapshot.

### `tools/gen_match_include.py`

Writes `deadcells/src/game/_MatchInclude.hx` and `deadcells/build.match.hxml`. Run it after adding or removing top-level game packages or classes.

## Reachability and module layout

Haxe type-checks and emits code only for classes reachable from `-main` unless explicitly included. The matching build uses a minimal `_MatchInclude` main and a scoped `--macro include()` call over `src/game` and `src/vendor` so all decompiled classes are present in `client.hl` while vendor library classpaths cannot collide with game packages.

The decompiled game source currently uses files under `deadcells/src/vendor` for `h2d`, `h3d`, `hxd`, `hxsl`, `format`, `sdl`, and `hxbit`. `castle`, `hscript`, and `hlsteam` are linked from patched upstream clones created by `tools/setup_haxe405_libs.sh`. See [WIP Notes](notes.md) for details on library mapping.

## Known limitations

- Opcode scoring compares raw register numbers from the compiler. Functions that differ only by register allocation can score below 100% in the raw opcode diff even when crashlink proves them equivalent.
- Functions missing from the recompiled build receive a 0% score and are listed separately in reports.
- Equivalence signatures are checked relative to callees being matched or equivalent by name; a signature match does not independently prove that every callee in a deep call graph is equivalent.
- The original `hlboot.dat` is not distributed with the repository. Comparisons require a local copy or a CI-provided download URL.

## Continuous integration

`.github/workflows/build.yml` builds `deadcells/bin/client.hl` with Haxe 4.0.5 and uploads it as the `client-hl` artifact. When the repository secret `HLBOOT_DAT_URL` is configured, the workflow downloads the original bytecode, generates `function-diffs.html` with `tools/diff_report.py --game-only`, and uploads it as the `function-diffs` artifact. Without the secret, the build succeeds and the diff report step is skipped.
