# Bytecode matching for contributors

[Build the game](gettingstarted.md#build-and-score) and compare it with the original bytecode for the same platform. Use [crashlink](https://github.com/N3rdL0rd/crashlink) for per-function diffs and `hlbc-score` for the published reports. The two scorers agree on identical opcodes but can reach different equivalence verdicts.

## Reading a diff

Functions pair by their full `Class.method` name, not their index. Diffs show the values of constants and the names of functions and types, so changes in constant-pool order do not affect the comparison.

A function counts as matched if its opcodes are identical or the scorer proves it equivalent. A partial result means the signatures differ or the scorer cannot produce one. A missing function scores 0%.

Register allocation, instruction order, constant materialisation, dead code, and jump layout can lower the raw opcode score without changing the crashlink signature. The strict check preserves calls, stores, allocations, and checks that can throw. Calls are compared by name, so a match does not establish that every callee also matches. See [common bytecode differences](systemic_issues.md) for source-level fixes.

## Tools

### `tools/check.py`

Run this after any change that should not alter behaviour, such as a rename or a refactor. It builds the game and lists the functions that stopped being equivalent or byte-identical since the saved baseline, and the [static data](#toolsstatic_diffpy) that differs from the original.

```bash
uv run tools/check.py --save      # record the current tree as the baseline
uv run tools/check.py             # build and compare with it
uv run tools/check.py --windows   # also check the Windows flavour
```

Linux is scored against `hlboot.dat`. Without `hlboot-windows.dat`, the Windows image is compared with the baseline's image, so any change in its opcodes is reported. It needs [`hlbc-score`](gettingstarted.md#reports).

### `tools/static_diff.py`

Function scores compare function bodies only. Static variables, class metadata such as the cooldown name tables, and shader sources are built at startup, outside any scored function. A change to them can break the game while every function still matches: a shader whose source differs, for example, is rejected by the game's shader cache. This tool compares them with the original.

```bash
uv run tools/static_diff.py
```

`check.py` and CI run it. It uses crashlink and does not need `hlbc-score`.

### `tools/diff_opcodes.py`

Compares all functions or only game functions and prints a summary.

```bash
uv run tools/diff_opcodes.py --game-only
uv run tools/diff_opcodes.py --function '$Boot.main'
uv run tools/diff_opcodes.py --function '$Boot.main' --explain
uv run tools/diff_opcodes.py --game-only --json report.json
```

Options:

- `--game-only` excludes the libraries and the Haxe/HashLink/SDL standard libraries.
- `--no-equivalence` skips behavioural signature checks.
- `--relaxed` ignores checks that can throw. Do not use it to establish a strict match.
- `--jobs N` controls worker processes for signature checks. The default is 4
  (override with `DIFF_OPCODES_JOBS`); only one full-project
  comparison runs at a time.

### Repeated scoring with `tools/score_server.py`

For repeated comparisons, start the score server in a separate terminal:

```bash
uv run tools/score_server.py
```

The server loads `hlboot.dat` once and picks up rebuilt images on the next request. Use `--original PATH` to select a different original. To change the Unix socket, set `SCORE_SOCKET` in both terminals or pass `--socket PATH` to both commands.

From the repository root in another terminal, request a score or a diff:

```bash
uv run tools/score_fast.py --hl deadcells/bin/hlboot.dat '$Assets.getItem'
uv run tools/score_fast.py --hl deadcells/bin/hlboot.dat --diff Power.onEnd
```

`--hl` selects the recompiled image. Output has the form `name: pct VERDICT (orig vs recomp ops)`. Absent functions report `MISSING IN ORIGINAL` or `MISSING IN RECOMPILED`.

`tools/stub_build.py en.Caltrop` compiles one class against stubs of its dependencies, which is faster than a full build. The resulting `.hl` omits classes outside its target set. Their functions appear as missing. Use a full build to check missing functions, field and method order, changes to shared signatures, and overall progress.

The server caches up to four recompiled images. Use `--max-gb` to limit its address space (default 40 GB, `0` disables the limit). If a request exceeds the limit, the server returns an error.

For scripts, `--stdio` reads one JSON request per line and writes one JSON response per line. Logs go to stderr. Example request:

```json
{"hl":"deadcells/bin/hlboot.dat","names":["Power.onEnd"],"diff":true}
```

The response contains a `results` array with `name`, `score`, `verdict`, `orig_ops`, and `recomp_ops` per function, plus `diff` when requested or `missing_in` for absent functions. A failed request returns a top-level `error` without stopping the server.

### `tools/diff_report.py`

Builds a standalone HTML report containing unified opcode diffs for every function that is not byte-identical. The report includes partial functions, functions proven equivalent despite differing opcodes, and functions missing from the recompiled build.

```bash
uv run tools/diff_report.py --game-only --output function-diffs.html
```

The report is filterable by function name and status. Each entry shows the raw opcode match score, original and recompiled instruction counts, and a unified diff using resolved operands. Clicking a row expands its diff.

### `tools/inline_report.py`

Lists the inline calls of the original that the rebuild still writes out by hand. Code expanded from an `inline` function or a macro keeps that file and line in the debug info, so for each game function the copies attributed to each source file in `hlboot.dat` are compared with those in the rebuilt image. Build first. The compiler keeps the callee's position for macro-generated expressions and default-argument values; the rest of an inlined body takes the caller's.

```bash
uv run tools/inline_report.py --summary              # counts per inline source file
uv run tools/inline_report.py --at Cooldown.hx:225   # the functions behind one file or line
uv run tools/inline_report.py --function en.Hero.    # everything missing from some functions
```

Line numbers are those of the original. The last line counts the game functions that lack an inline source file the original has.

### `tools/build_site.py`

Install [the CI scorer](gettingstarted.md#reports) for both HTML reports. To generate the [Linux](https://n3rdl0rd.github.io/DeadCellsDecomp/) or [Windows](https://n3rdl0rd.github.io/DeadCellsDecomp/windows/) progress page, run the command for the corresponding build:

```bash
uv run tools/build_site.py
uv run tools/build_site.py --variant windows --original hlboot-windows.dat --recompiled deadcells/bin/windows/hlboot.dat
```

Each page shows match counts, including byte-matching functions, a searchable per-class table of opcode scores, and a separate count of files with the [completion marker](notes.md#completion-marker). The history chart plots the average opcode score from `history.json` beside each page. Rerunning on the same commit updates its snapshot.

## Variant batching

To compare several alternative bodies in one build, append numbered siblings to the target class. Body files can contain the statements or a complete `{ ... }` block. Run the scoring server from this checkout, then:

```bash
uv run tools/variants.py add tool.CPoint.clone --file deadcells/src/game/tool/CPoint.hx --body-file first.txt
uv run tools/variants.py add tool.CPoint.clone --file deadcells/src/game/tool/CPoint.hx --body-file second.txt
(cd deadcells && haxe build.opengl.hxml)
uv run tools/score_fast.py --hl deadcells/bin/hlboot.dat --variants tool.CPoint.clone
uv run tools/variants.py apply tool.CPoint.clone v2
uv run tools/variants.py clean
uv run tools/variants.py check
```

`--variants` reports each sibling against the original method and prints `BEST:` for each requested name. Matches rank ahead of partial results, then by opcode score. Pass multiple names for a batch across methods, or `--pair ORIGINAL RECOMPILED` for an explicit comparison. Use the bytecode name for static methods (for example, `'$Assets.getItem'`) and constructors (for example, `'tool.$CPoint.__constructor__'`). `variants.py list` shows temporary methods; `apply` replaces only the original body and removes that method's siblings.

Use the variant build only to score the siblings: appending methods can shift subclass method slots. The helper works on braced class methods, not interfaces or abstract members; constructor variants are ordinary instance methods and cannot use constructor-only operations such as `super(...)`. The siblings are kept with the rest of the game code. Run `clean` and `check` before committing or reporting results, and use a regular build to confirm the chosen body in its original position.

## Which classes are included?

Haxe normally emits only classes reachable from `-main`. Both OpenGL builds use `Boot` as the entry point and include every module under `src/game`. Dead code elimination is on (`-dce full`), as in the original build, with `GameSetup` keeping all game classes. The [Windows build](platform_differences.md#building-for-windows-opengl) also includes `src/windows` and defines `deadcells_windows`.

## Continuous integration

CI needs the game's resources to build. Without the `GAME_RES_URL` secret it skips the builds and reports. The secret is the URL of an archive holding `data.cdb` and an empty file for every other resource, written by `python3 tools/setup_res.py --skeleton res.zip`.

The [build workflow](../.github/workflows/build.yml) uploads `hlboot.dat` (Linux) and `hlboot-windows` (Windows OpenGL). Both artifacts contain the same bytecode used for scoring. The repository does not distribute the original bytecode.

Two optional secrets supply the originals:

- `HLBOOT_DAT_URL` - URL of the Linux `hlboot.dat`. CI uses it when the file is absent from the checkout. The Linux image enables `function-diffs.html` and GitHub Pages publication.
- `HLBOOT_WINDOWS_DAT_URL` - URL of the bytecode extracted from `deadcells_gl.exe`. CI uses it to generate the Windows progress page at `/windows/`.
