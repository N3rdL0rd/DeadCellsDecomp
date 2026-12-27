# dcharness

A batched agent harness for matching decompilation. Agents submit function bodies as text; they
never touch files, so they cannot interfere with each other. Many bodies share one compile.

```
agents (tokio tasks) --bodies--> queue --> fast slot: splice N bodies into a stripped copy
                                            haxe -> image, score only those N
                                            no match: reply with the diff
                                            candidate: confirm queue --> full tree build, commit, reply
exclusive bodies / shared edits ----------> serial lane: build the full tree, score everything,
                                            accept only new matches with zero regressions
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

Log lines go to stderr and `run.log` in the work directory: one per submission (`  name #2: 91.4%`),
finished function and build, and a `[tokens]` total every `--report-secs` (60). When stderr is a
terminal, a live status block stays below them: progress and ETA, outcomes, matched game code, model
requests, build queues and token use. Piping (`| tee`) turns the block off; use `run.log` instead.
Token totals cover the current run only; `ledger.jsonl` records them per finished function.
Transcripts are written when a function finishes.

| Flag | Default | Notes |
|---|---|---|
| `--slots` | 16 | Concurrent stripped compiles, ~1 GB each. The full tree (~4.4 GB) is one more. |
| `--agents` | 320 | Functions in flight. Batch size comes from agents waiting. |
| `--model-concurrency` | 192 | Raise to whatever your server sustains. |
| `--effort` | max | Sent as `reasoning_effort`. |
| `--max-batch` / `--linger-secs` | 64 / 3 | A longer linger gives bigger batches and more latency. |
| `--turns` / `--submits` / `--stall` | 30 / 10 / 4 | Per-function budgets; the last two count rounds. |
| `--reads` | 200 | Source reads and searches per function. Turns that only read cost no `--turns`. |
| `--variants` | 4 | Bodies a model may send in one round. |
| `--retry` | off | Retry ledger entries that did not match. |
| `--compare A B` | | Score image B against image A and exit. |

## Design

- **Game code only.** Only functions under `deadcells/src/game` are queued; `src/vendor` is not.
  Regression scoring still covers every function.
- **Bodies only.** The source index finds each method's braces; signatures are out of reach.
- **Stripped builds.** Fast slots replace every body with `throw null` except the batch's own and
  those other bytecode depends on (`inline`, inferred return type, constructors, macros). Types,
  signatures and inlining are therefore the real ones.
- **Full confirmation.** A stripped build never commits. What it proves, or what has identical
  opcodes, is rebuilt in the full tree and judged again.
- **Variants.** The bodies of one round go to different batches, so they build in parallel.
- **Eviction.** Haxe reports type errors from many functions in one pass, so all offenders leave at
  once and the rest rebuild. Syntax errors stop at the first but fail in seconds. Errors that cannot
  be attributed are bisected.
- **Serial lane.** `inline` methods, methods with inferred return types, and any edit outside the body.
  Accepted only if something newly matches (a submitted body must itself) and nothing regresses.
- **No stale images.** The output is deleted before each build. A killed compiler is an
  infrastructure error, never a candidate's fault.
- **The harness decides.** Only the matcher's verdict commits.
- **Outages pause the run.** On an exhausted quota or an unreachable server, requests wait (up to 24 h) and conversations are kept. A request that keeps failing while others succeed is dropped after 10 failures.
- **Proof required.** Only `EQUIVALENT` counts as matched. Identical opcode text (`EXACT`) does not:
  it shows neither closure bodies nor register types. Such functions are queued last.
- **Matcher.** `src/matcher.rs`, over `hlbc-equiv` from the `ng` branch. `Cargo.lock` pins the commit.

## Measured (2 cores, 7 GB sandbox; original = an unmodified build of this repo)

- Cold build ~80 s. Failed type check ~28 s.
- On a 24-core, 125 GB host under load: full build 86 s and 4.2 GB; stripped build with 64 bodies
  11 s and 0.8 GB, with 3000 bodies 18 s and 1.2 GB.
- Stripped against full over 3000 random game functions: 2296 against 2298 proven, none proven only
  by the stripped build. Both misses were closure bodies compiling differently.
- `haxe --wait`: 78.7 s after a one-body edit (first server build 83.8 s); output correct.
  106.7 s after three edits, output not checked. Server memory 5.7-6.2 GB, so the box was likely
  swapping. No warm mode is implemented.
- `devin/swe-2-flash` on 12 real functions stubbed to empty bodies: 10 matched in the first run.
  After capping reads, a rerun of the other two matched 1 (`useMobSkillInfos`); `Stalactite.postUpdate`
  reached 22.6%. These are easier than your real unmatched set.

## Known gaps

- `EQUIVALENT` counts as matched, as in the repo's tooling, so source and opcodes may differ.
- `hlbc-equiv` prints an enum constructor using the first enum with that index, and type order differs
  between builds, so a diff can show constructor names that differ for no reason. Stripped builds do
  this more often. Verdicts are not affected.
- A body matched only in the full tree, with opcodes differing in the stripped one, is reported to
  the agent as unmatched.
- `tools/diff_opcodes.py` counts identical opcode text as matched, so its totals can exceed the harness's.
- About 1% of indexed methods do not resolve to a bytecode name and are never queued.
- Shared edits run one at a time, each a full build and a score of everything, and confirmations wait
  their turn behind them. They are the part that does not scale with more agents.
