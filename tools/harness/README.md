# dcharness

A batched agent harness for matching decompilation. Agents submit function bodies as text; they
never touch files, so they cannot interfere with each other. Many bodies share one compile.

```
agents (tokio tasks) --body--> queue --> builder slot: splice N bodies into a private copy
                                          haxe (cold) -> image
                                          scoring task: score only those N, commit matches, reply
exclusive bodies / shared edits --------> serial lane: build alone, score everything,
                                          accept only with zero regressions
```

## Run

Needs Rust 1.89+, Haxe 4.0.5 with the project's libs (`HAXELIB_PATH`), and the original `hlboot.dat`.
Commit first: matched bodies are written straight into the working tree. Do not edit it during a run.

```bash
cargo build --release
export OPENAI_BASE_URL=https://your-endpoint/v1 OPENAI_API_KEY=...
taskset -c 0-19 systemd-run --user --scope -p MemoryMax=96G \
  target/release/dcharness --repo ../.. --work ~/dch-work --limit 200
```

Start with `--limit`, then read `git diff`, `ledger.jsonl` and `transcripts/` in the work directory.

Progress goes to stderr: one line per submission (`  name #2: 91.4%`), one per finished function, one per
build, and a `[tokens]` total every `--report-secs` (60). Token totals cover the current run only;
`ledger.jsonl` records them per finished function. Transcripts are written when a function finishes.

| Flag | Default | Notes |
|---|---|---|
| `--slots` | 16 | Concurrent compiles, ~4.4 GB each. 1 gives a single build tree. |
| `--agents` | 160 | Functions in flight. Batch size comes from agents waiting. |
| `--model-concurrency` | 48 | Raise to whatever your server sustains. |
| `--max-batch` / `--linger-secs` | 64 / 3 | A longer linger gives bigger batches and more latency. |
| `--turns` / `--submits` / `--stall` | 30 / 10 / 4 | Per-function budgets. |
| `--retry` | off | Retry ledger entries that did not match. |
| `--compare A B` | | Score image B against image A and exit. |

## Design

- **Game code only.** Only functions under `deadcells/src/game` are queued; `src/vendor` is not.
  Regression scoring still covers every function.
- **Bodies only.** The source index finds each method's braces; signatures are out of reach.
- **Eviction.** Haxe reports type errors from many functions in one pass, so all offenders leave at
  once and the rest rebuild. Syntax errors stop at the first but fail in seconds. Errors that cannot
  be attributed are bisected.
- **Serial lane.** `inline` methods, methods with inferred return types, and any edit outside the body.
- **No stale images.** The output is deleted before each build. A killed compiler is an
  infrastructure error, never a candidate's fault.
- **The harness decides.** Only the matcher's verdict commits. Reads without a submission are capped.
- **Proof required.** Only `EQUIVALENT` counts as matched. Identical opcode text (`EXACT`) does not:
  it shows neither closure bodies nor register types. Such functions are queued last.
- **Matcher.** `src/matcher.rs`, over `hlbc-equiv` from the `ng` branch. `Cargo.lock` pins the commit.

## Measured (2 cores, 7 GB sandbox; original = an unmodified build of this repo)

- Cold build ~80 s. Failed type check ~28 s.
- `haxe --wait`: 78.7 s after a one-body edit (first server build 83.8 s); output correct.
  106.7 s after three edits, output not checked. Server memory 5.7-6.2 GB, so the box was likely
  swapping. No warm mode is implemented.
- `devin/swe-2-flash` on 12 real functions stubbed to empty bodies: 10 matched in the first run.
  After capping reads, a rerun of the other two matched 1 (`useMobSkillInfos`); `Stalactite.postUpdate`
  reached 22.6%. These are easier than your real unmatched set.

## Known gaps

- `EQUIVALENT` counts as matched, as in the repo's tooling, so source and opcodes may differ.
- `tools/diff_opcodes.py` counts identical opcode text as matched, so its totals can exceed the harness's.
- About 1% of indexed methods do not resolve to a bytecode name and are never queued.
- No 16-slot or 160-agent load test has been run.
- A shared edit holds back all batches while it builds and scores.
