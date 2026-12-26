# Matching & diffing pipeline

This describes how bytecode matching is measured and reported in this project, adapted to HashLink bytecode through [crashlink](https://github.com/N3rdL0rd/crashlink).

## Build and comparison loop

1. Install the Haxe 4.0.5 toolchain and patched libraries described in [Getting Started](gettingstarted.md).
2. Build from `deadcells/`:

   ```bash
   haxe build.opengl.hxml
   ```

   When several worktrees or agents compile concurrently, wrap the command with
   `tools/haxe_guard.sh haxe build.opengl.hxml`. It serialises builds through a
   shared set of `flock` slots under `/tmp/deadcells-haxe-slots` (`HAXE_GUARD_SLOTS`,
   default 12) so parallel compiles cannot exhaust RAM.

   This produces `deadcells/bin/hlboot.dat`. `build.opengl.hxml` uses `-main Boot`, sets `-dce no`, and includes both `src/game` and `src/vendor` so every decompiled module is present in the output. The same file is the runnable client and the image that is scored.

3. Load the original `hlboot.dat` and the recompiled `deadcells/bin/hlboot.dat` with `crashlink.core.Bytecode.from_path()`.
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

### `tools/score_server.py` and `tools/score_fast.py` (fast per-function loop)

Loading `hlboot.dat` and the recompiled image dominates single-function scoring: a fresh `score_one.py` invocation pays both loads (tens of seconds) for every call, however many names it scores. The score server pays those loads once and then answers repeat queries from memory, which is the loop to use while editing one function at a time.

Start the server in its own terminal and leave it running:

```bash
uv run tools/score_server.py
```

It loads `hlboot.dat` at startup (a few seconds), then listens on a Unix socket (`/tmp/deadcells-score.sock` by default; override with `--socket PATH` or `SCORE_SOCKET`, and `--original PATH` for a different original). Score functions from another terminal:

```bash
uv run tools/score_fast.py --hl deadcells/bin/hlboot.dat '$Assets.getItem'
uv run tools/score_fast.py --hl deadcells/bin/hlboot.dat --diff Power.onEnd
```

`--hl` is the recompiled image to score against (a full `hlboot.dat` or a small stub-built `.hl` from `tools/stub_build.py`). Output lines match `score_one.py` exactly: `name: pct VERDICT (orig vs recomp ops)`, with `MISSING IN ORIGINAL` / `MISSING IN RECOMPILED` for absent functions. Verdicts and scores are the same computation as `score_one.py` (signature equivalence first, then exact opcode match).

Costs, on the current images:

- Server startup: one `hlboot.dat` load and index build.
- First request for a given `.hl`: one load and index build for that image. Images are cached by path, mtime and size (up to four at once), so a rebuilt file is picked up on the next request and a stub-built `.hl` loads far faster than the full `hlboot.dat`.
- Memory: about 1.6 GB for the original plus about 1.7 GB per cached full image, so roughly 8.5 GB once four are cached. Loads are queued one at a time so many clients scoring fresh builds at once cannot multiply that, and `--max-gb` (default 40, 0 disables) caps the process's address space so a runaway request fails with an error instead of exhausting the machine. This needs a crashlink that frees an image's signers with the image (`fix(equivalence): free an image's signers with the image`); older versions leak a whole image per scored build.
- Repeat requests against an unchanged `.hl`: effectively instant for small functions (well under a second), versus a full reload per `score_one.py` call. After the one-off startup and first-request loads, iterating on one function is a rebuild (or stub build) plus a sub-second query.

For scripts, `--stdio` mode reads newline-delimited JSON requests on stdin and writes one JSON response per line on stdout; logs go to stderr. A request is `{"hl": PATH, "names": [NAME, ...], "diff": false}` and the response is `{"results": [...]}` with `name`, `score`, `verdict`, `orig_ops` and `recomp_ops` per function (plus `diff` when requested, `missing_in` for missing functions, or a top-level `error` for a request that cannot be served, such as a missing `.hl` file; the server keeps serving after such errors). `tools/test_score_server.py` exercises this mode end to end against `score_one.py`, including missing-function and missing-`.hl` cases:

```bash
uv run python tools/test_score_server.py
```

Fall back to the full build plus `diff_opcodes.py` / `diff_report.py` when the question is whole-program rather than per-function: field and method ordering, `$Data`/`$Const` index shifts, generic signature changes at call sites, functions missing from the full build, and any final progress count. A stub-built `.hl` contains only its target classes, so functions outside the stub report as missing in the recompiled image by construction; that is a property of the stub, not a match result. Use the server to iterate, then confirm on a full `build.opengl.hxml` build.

### CI reports

`diff_report.py` and `build_site.py` take their verdicts from `hlbc-score` (the `hlbc-equiv` crate), through `tools/rust_compare.py`. `diff_opcodes.py` and the score server use crashlink, so their equivalence verdicts can differ from the published ones; byte-identical results agree. See [Getting Started](gettingstarted.md) to install `hlbc-score`.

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

## Variant batching

To compare several alternative bodies in one build, append numbered siblings to the target class. Body files can contain the statements or a complete `{ ... }` block. Run the scoring server from this checkout, then:

```bash
uv run tools/variants.py add tool.CPoint.clone --file deadcells/src/game/tool/CPoint.hx --body-file first.txt
uv run tools/variants.py add tool.CPoint.clone --file deadcells/src/game/tool/CPoint.hx --body-file second.txt
(cd deadcells && ../tools/haxe_guard.sh haxe build.opengl.hxml)
uv run tools/score_fast.py --hl deadcells/bin/hlboot.dat --variants tool.CPoint.clone
uv run tools/variants.py apply tool.CPoint.clone v2
uv run tools/variants.py clean
uv run tools/variants.py check
```

`--variants` reports each sibling against the original method and prints `BEST:` for each requested name. Matches rank ahead of partial results, then by opcode score. Pass multiple names for a batch across methods, or `--pair ORIGINAL RECOMPILED` for an explicit comparison. Use the bytecode name for static methods (for example, `'$Assets.getItem'`) and constructors (for example, `'tool.$CPoint.__constructor__'`). `variants.py list` shows temporary methods; `apply` replaces only the original body and removes that method's siblings.

Use the variant build only to score the siblings: appending methods can shift subclass method slots. The helper works on braced class methods, not interfaces or abstract members; constructor variants are ordinary instance methods and cannot use constructor-only operations such as `super(...)`. Keep `-dce no` or make sure the build retains the temporary methods (for example, with `@:keep` on the siblings). Run `clean` and `check` before committing or reporting results, and use a regular build to confirm the chosen body in its original position.

## Reachability and module layout

Haxe type-checks and emits code only for classes reachable from `-main` unless explicitly included. The build keeps `-main Boot` and adds `-dce no` plus a scoped `--macro include()` call over `src/game` and `src/vendor`, so every decompiled class is present in `hlboot.dat` (as in the original game) while vendor library classpaths cannot collide with game packages. `build.windows.hxml` does the same with `-D deadcells_windows` and `src/windows`.

The decompiled game source currently uses files under `deadcells/src/vendor` for `h2d`, `h3d`, `hxd`, `hxsl`, `format`, `sdl`, and `hxbit`. `castle`, `hscript`, and `hlsteam` are linked from patched upstream clones created by `tools/setup_haxe405_libs.sh`. See [WIP Notes](notes.md) for details on library mapping.

## Known limitations

- Opcode scoring compares raw register numbers from the compiler. Functions that differ only by register allocation can score below 100% in the raw opcode diff even when crashlink proves them equivalent.
- Functions missing from the recompiled build receive a 0% score and are listed separately in reports.
- Equivalence signatures are checked relative to callees being matched or equivalent by name; a signature match does not independently prove that every callee in a deep call graph is equivalent.
- The original `hlboot.dat` is not distributed with the repository. Comparisons require a local copy or a CI-provided download URL.

## Continuous integration

`.github/workflows/build.yml` builds with Haxe 4.0.5 and uploads two artifacts: `hlboot.dat` (`build.opengl.hxml`, Linux) and `hlboot-windows` (`build.windows.hxml`, a `hlboot.dat` built with `-D deadcells_windows`). The same files are what get scored; there is no separate scoring image.

Secrets (both optional; each step is skipped when its secret is unset):

- `HLBOOT_DAT_URL` - URL of the original Linux `hlboot.dat`. Enables `function-diffs.html` (`tools/diff_report.py --game-only`) and the Linux progress site at the Pages root.
- `HLBOOT_WINDOWS_DAT_URL` - URL of the original Windows bytecode (the `HLB` image embedded in the Windows `deadcells_gl.exe`, extracted to a standalone file). Enables the Windows progress site at `/windows/`, which scores `deadcells/bin/windows/hlboot.dat` against it using `tools/build_site.py --variant windows` and uses its own sand/rust colour scheme. The Linux site links to it only when it was generated.
