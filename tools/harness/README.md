# dcharness

`dcharness` batches proposed Haxe function bodies into a single build and checks
them against the original bytecode. It writes accepted changes to the working tree.

## Run

Install Rust 1.89+ and follow [Getting Started](../../docs/gettingstarted.md) to set up
Haxe 4.0.5, `HAXELIB_PATH`, and the original `hlboot.dat`.

**Commit your changes first. Do not edit the working tree during a run.**
Run from `tools/harness`. Set `WORK_DIR` to a directory outside the repository
for build files, logs, and results.

```bash
cargo build --release
export OPENAI_BASE_URL=https://your-endpoint/v1 OPENAI_API_KEY=...
target/release/dcharness --repo ../.. --work "$WORK_DIR" --limit 200
```

Start with `--limit`. Review `git diff` in the repository and `ledger.jsonl` and
`transcripts/` in the work directory.

Log lines go to stderr and `run.log` in the work directory: one per submission (`  name #2: 91.4%`),
finished function and build, and a `[tokens]` total every `--report-secs` (60). When stderr is a
terminal, a live status block stays below them: progress and ETA, outcomes, matched game code, model
requests, build queues and token use. Piping (`| tee`) turns the block off; use `run.log` instead.
Token totals cover the current run only; `ledger.jsonl` records them per finished function.
Transcripts are written when a function finishes.

| Flag | Default | Notes |
|---|---|---|
| `--slots` | 16 | Concurrent stripped compiles, ~1 GB each. The full tree (~4.4 GB) is one more. |
| `--agents` | 320 | Maximum number of functions in progress at once. |
| `--model-concurrency` | 192 | Raise to whatever your server sustains. |
| `--effort` | max | Sent as `reasoning_effort`. |
| `--max-batch` / `--linger-secs` | 64 / 3 | A longer linger gives bigger batches and more latency. |
| `--turns` / `--submits` / `--stall` | 30 / 10 / 4 | Per-function budgets; the last two count rounds. |
| `--reads` | 200 | Source reads and searches per function. Turns that only read cost no `--turns`. |
| `--variants` | 4 | Bodies a model may send in one round. |
| `--retry` | off | Retry ledger entries that did not match. |
| `--compare A B` | | Score image B against image A and exit. |

## Match criteria and limitations

- The harness queues functions under `deadcells/src/game`, not the libraries.
  Regression scoring covers all functions.
- A stripped build screens candidate bodies. Only a full build can accept a change.
  Shared edits, `inline` methods, and methods with inferred return types require
  separate full builds. These edits must add a match without losing existing matches.
- Only `EQUIVALENT` counts as matched. Identical opcode text (`EXACT`) does not
  account for closure bodies or register types.
- If the provider runs out of quota or becomes unreachable, requests wait up to
  24 hours. A request that fails while others succeed is dropped after 10 failures.
- `hlbc-equiv` prints an enum constructor using the first enum with that index, and type order differs
  between builds, so a diff can show constructor names that differ for no reason. Stripped builds do
  this more often. Verdicts are not affected.
- A body that matches only in the full build can be rejected at the screening stage.
- `tools/diff_opcodes.py` counts identical opcode text as matched, so its totals can exceed the harness's.
- Methods that cannot be mapped to a bytecode name are skipped.
