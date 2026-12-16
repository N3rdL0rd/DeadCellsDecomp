#!/usr/bin/env python3
"""Generate a standalone HTML report containing per-function opcode diffs.

Every function whose opcode sequence differs from the original game bytecode is
included: partial matches, functions whose differences are proven behaviourally
equivalent by crashlink signatures, and functions entirely missing from the
recompiled image. Exact byte-identical functions are omitted.

Usage:
    uv run tools/diff_report.py --game-only --output function-diffs.html
    uv run tools/diff_report.py --original hlboot.dat --recompiled deadcells/bin/hlboot.match.dat
"""

import argparse
import datetime
import difflib
import html
import subprocess
from pathlib import Path

from crashlink.core import Bytecode, Function, SearchIndex

from diff_opcodes import (
    ORIGINAL_HL,
    RECOMPILED_HL,
    compare_project,
    func_asm_lines,
    game_top_level_names,
    is_game_function,
    score as opcode_score,
)

ROOT = Path(__file__).resolve().parent.parent


def git_commit() -> tuple[str, bool]:
    try:
        commit = subprocess.check_output(["git", "rev-parse", "--short", "HEAD"], cwd=ROOT).strip().decode()
        dirty = subprocess.check_output(["git", "status", "--porcelain"], cwd=ROOT).strip().decode() != ""
        return commit, dirty
    except (subprocess.CalledProcessError, FileNotFoundError):
        return "unknown", False


def diff_html_lines(a: list[str], b: list[str]) -> str:
    out = []
    diff = difflib.unified_diff(a, b, fromfile="original", tofile="recompiled", lineterm="")
    for line in diff:
        escaped = html.escape(line)
        if line.startswith(("+++", "---", "@@")):
            cls = "hunk" if line.startswith("@@") else "file"
        elif line.startswith("+"):
            cls = "add"
        elif line.startswith("-"):
            cls = "del"
        else:
            cls = "ctx"
        out.append(f'<span class="ln {cls}">{escaped}</span>')
    if not out:
        out.append('<span class="ln ctx">No opcode diff could be produced for this pair.</span>')
    return "".join(out)


def render_entry(name: str, result: dict, a: list[str], b: list[str], raw_score: float) -> str:
    status = result["status"]
    if status == "equivalent":
        badge = "equivalent"
        detail = "0 opcode diffs" if a == b else "behaviour proven equivalent"
    elif status == "missing":
        badge = "missing"
        detail = "absent from recompiled build"
    else:
        badge = "partial"
        eq = result.get("equivalence", "different")
        detail = f"signature {eq}"
        if result.get("signature_reason"):
            detail += f": {result['signature_reason']}"
    if a == b and status != "missing":
        diff_note = "Opcode sequences are identical."
    elif status == "missing":
        diff_note = "No recompiled function exists with this name."
    elif status == "equivalent":
        diff_note = "Opcode sequences differ, but crashlink's behavioural signature proves they behave identically."
    else:
        diff_note = "Unified opcode diff (resolved operands)."
    diff = diff_html_lines(a, b) if a != b else ""
    diff_block = f'<div class="diff-note">{html.escape(diff_note)}</div><pre class="diff">{diff}</pre>' if diff else f'<div class="diff-note">{html.escape(diff_note)}</div>'
    summary_meta = f"{raw_score:.1%} opcode match · {len(a)} original ops → {len(b)} recompiled ops"
    return f"""  <details class="entry" data-name="{html.escape(name.lower(), quote=True)}" data-status="{html.escape(badge)}" data-score="{raw_score:.4f}">
    <summary>
      <span class="fn-name">{html.escape(name)}</span>
      <span class="badge badge-{html.escape(badge)}">{html.escape(badge)}</span>
      <span class="fn-meta">{html.escape(summary_meta)} · {html.escape(detail)}</span>
    </summary>
    {diff_block}
  </details>"""


PAGE = """<!doctype html>
<html lang="en">
<head>
<meta charset="utf-8">
<meta name="viewport" content="width=device-width, initial-scale=1">
<title>Dead Cells function diffs</title>
<style>
  :root {
    --bg: #f7f8f6;
    --surface: #ffffff;
    --ink: #1e2421;
    --muted: #5d6761;
    --line: #e2e5df;
    --line-strong: #cfd5cd;
    --teal: #3c8a7d;
    --teal-light: #e5f0ed;
    --amber: #dfb46e;
    --coral: #d47b72;
    --sans: "Avenir Next", "Segoe UI", system-ui, -apple-system, sans-serif;
    --mono: "SFMono-Regular", Consolas, "Liberation Mono", Menlo, monospace;
  }
  * { box-sizing: border-box; }
  html { background: var(--bg); }
  body { margin: 0 auto; max-width: 1280px; padding: 1.5rem 1.25rem 3rem; color: var(--ink); background: var(--bg); font-family: var(--sans); font-size: 14px; line-height: 1.5; }
  h1 { margin: 0; font-size: clamp(1.45rem, 3vw, 1.9rem); font-weight: 650; letter-spacing: -0.01em; }
  h1 small { display: block; margin-top: 0.2rem; color: var(--muted); font-size: 0.8rem; font-weight: 400; letter-spacing: 0; }
  code, .fn-name, .fn-meta, .diff { font-family: var(--mono); }
  a { color: #2d6c63; }
  .page-head { padding-bottom: 0.9rem; border-bottom: 1px solid var(--line); }
  .summary { display: flex; flex-wrap: wrap; gap: 0.5rem 1.3rem; margin: 0.9rem 0 0; padding: 0; color: var(--muted); font-size: 0.82rem; }
  .summary strong { color: var(--ink); font-weight: 600; }
  .dot { display: inline-block; width: 9px; height: 9px; border-radius: 2px; margin-right: 0.3em; vertical-align: -1px; }
  .dot-exact { background: var(--teal); }
  .dot-equiv { background: #9ac6ba; }
  .dot-partial { background: var(--amber); }
  .dot-missing { background: var(--coral); }
  .bar { display: flex; height: 12px; margin-top: 0.9rem; background: #e9ede7; border-radius: 3px; overflow: hidden; }
  .bar span { display: block; height: 100%; min-width: 1px; }
  .tools { display: flex; flex-wrap: wrap; align-items: end; gap: 0.65rem 1rem; margin: 1.1rem 0 0.7rem; }
  label.field { display: flex; flex-direction: column; gap: 0.2rem; color: var(--muted); font-size: 0.75rem; font-weight: 500; }
  input, select, button { min-height: 38px; border: 1px solid var(--line-strong); border-radius: 6px; background: var(--surface); color: var(--ink); font-family: var(--sans); font-size: 0.84rem; padding: 0.4rem 0.55rem; }
  input { width: min(330px, 74vw); }
  button { cursor: pointer; }
  button:hover { border-color: var(--teal); }
  button:focus-visible, input:focus-visible, select:focus-visible, summary:focus-visible { outline: 2px solid var(--teal); outline-offset: 2px; }
  #shown { margin-left: auto; padding-bottom: 0.55rem; color: var(--muted); font-family: var(--mono); font-size: 0.74rem; white-space: nowrap; }
  .list { display: flex; flex-direction: column; gap: 0.4rem; }
  details.entry { background: var(--surface); border: 1px solid var(--line); border-radius: 6px; overflow: hidden; }
  details.entry[open] { border-color: var(--line-strong); }
  summary { display: flex; flex-wrap: wrap; align-items: baseline; gap: 0.35rem 0.65rem; padding: 0.55rem 0.7rem; cursor: pointer; }
  summary:hover { background: #f4f7f3; }
  .fn-name { color: var(--ink); font-size: 0.78rem; overflow-wrap: anywhere; }
  .badge { display: inline-block; padding: 0.05rem 0.38rem; border-radius: 3px; font-size: 0.68rem; font-weight: 600; letter-spacing: 0.02em; }
  .badge-partial { color: #6a4814; background: #f6e8cc; }
  .badge-equivalent { color: #24574f; background: var(--teal-light); }
  .badge-missing { color: #743128; background: #f7e2df; }
  .fn-meta { color: var(--muted); font-size: 0.72rem; }
  .diff-note { padding: 0.45rem 0.75rem; border-top: 1px solid var(--line); color: var(--muted); font-size: 0.78rem; background: #fbfcfa; }
  pre.diff { margin: 0; padding: 0.65rem 0.75rem 0.75rem; overflow-x: auto; border-top: 1px solid var(--line); background: #fcfdfb; color: #2a312c; font-size: 11.5px; line-height: 1.45; tab-size: 4; }
  .ln { display: block; white-space: pre; padding: 0 0.2rem; }
  .ln.add { background: #e8f4ee; color: #185b43; }
  .ln.del { background: #fcebe8; color: #8a2d23; }
  .ln.hunk { color: #47756b; font-weight: 600; }
  .ln.file { color: var(--muted); }
  .ln.ctx { color: #3f4942; }
  .no-results { display: none; padding: 1rem; color: var(--muted); background: var(--surface); border: 1px solid var(--line); border-radius: 6px; font-style: italic; }
  footer { margin-top: 1.8rem; padding-top: 0.8rem; border-top: 1px solid var(--line); color: var(--muted); font-size: 0.76rem; }
  @media (max-width: 700px) {
    body { padding: 1rem 0.8rem 2rem; }
    input, select, button { min-height: 44px; }
    #shown { margin-left: 0; padding-bottom: 0; width: 100%; }
    .fn-meta { width: 100%; }
  }
</style>
</head>
<body>
<header class="page-head">
  <h1>Dead Cells function diffs <small>@@SCOPE@@ · snapshot @@COMMIT@@@@DIRTY@@ · @@TIMESTAMP@@</small></h1>
  <div class="summary">
    <span><span class="dot dot-exact"></span><strong>@@EXACT@@</strong> byte-identical</span>
    <span><span class="dot dot-equiv"></span><strong>@@EQUIV@@</strong> proven equivalent</span>
    <span><span class="dot dot-partial"></span><strong>@@PARTIAL@@</strong> partial</span>
    <span><span class="dot dot-missing"></span><strong>@@MISSING@@</strong> missing</span>
    <span><strong>@@TOTAL@@</strong> total functions; showing <strong>@@SHOWN_TOTAL@@</strong> with opcode differences</span>
  </div>
  <div class="bar" role="img" aria-label="@@EXACT@@ byte-identical, @@EQUIV@@ equivalent, @@PARTIAL@@ partial, @@MISSING@@ missing">
    <span style="width:@@EXACT_PCT@@%" class="dot-exact"></span><span style="width:@@EQUIV_PCT@@%" class="dot-equiv"></span><span style="width:@@PARTIAL_PCT@@%" class="dot-partial"></span><span style="width:@@MISSING_PCT@@%" class="dot-missing"></span>
  </div>
</header>
<div class="tools">
  <label class="field" for="filter">Filter functions
    <input id="filter" type="search" placeholder="e.g. en.Hero or level." autocomplete="off">
  </label>
  <label class="field" for="status">Status
    <select id="status">
      <option value="all">All differing functions</option>
      <option value="partial">Partial</option>
      <option value="equivalent">Proven equivalent</option>
      <option value="missing">Missing</option>
    </select>
  </label>
  <button type="button" id="expand">Expand shown</button>
  <button type="button" id="collapse">Collapse shown</button>
  <span id="shown">@@SHOWN_TOTAL@@ functions shown</span>
</div>
<main class="list" id="list">
@@ENTRIES@@
</main>
<p class="no-results" id="no-results">No functions match this filter.</p>
<footer>
  Generated by <code>tools/diff_report.py</code>. Diff lines are resolved-operand HashLink bytecode: <span class="ln del" style="display:inline;padding:0 2px">-</span> original, <span class="ln add" style="display:inline;padding:0 2px">+</span> recompiled. Equivalent entries differ in opcodes but crashlink proves identical behaviour. Sorted by opcode match score, lowest first.
</footer>
<script>
(function () {
  var entries = Array.prototype.slice.call(document.querySelectorAll('details.entry'));
  var filter = document.getElementById('filter');
  var status = document.getElementById('status');
  var shown = document.getElementById('shown');
  var noResults = document.getElementById('no-results');
  function matches(el) {
    var q = filter.value.trim().toLowerCase();
    if (q && (el.getAttribute('data-name') || '').indexOf(q) === -1) return false;
    var wanted = status.value;
    return wanted === 'all' || el.getAttribute('data-status') === wanted;
  }
  function apply() {
    var n = 0;
    entries.forEach(function (el) {
      var ok = matches(el);
      el.style.display = ok ? '' : 'none';
      if (ok) n++;
    });
    shown.textContent = n + ' functions shown';
    noResults.style.display = n === 0 ? 'block' : 'none';
  }
  filter.addEventListener('input', apply);
  status.addEventListener('change', apply);
  document.getElementById('expand').addEventListener('click', function () {
    entries.forEach(function (el) { if (el.style.display !== 'none') el.open = true; });
  });
  document.getElementById('collapse').addEventListener('click', function () { entries.forEach(function (el) { el.open = false; }); });
  apply();
})();
</script>
</body>
</html>
"""


def main() -> None:
    parser = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    parser.add_argument("--original", default=str(ORIGINAL_HL))
    parser.add_argument("--recompiled", default=str(RECOMPILED_HL))
    parser.add_argument("--output", default="function-diffs.html")
    parser.add_argument("--game-only", action="store_true", help="exclude vendored libraries and standard libraries")
    parser.add_argument("--jobs", type=int, default=None)
    parser.add_argument("--relaxed", action="store_true")
    parser.add_argument("--no-equivalence", action="store_true")
    args = parser.parse_args()

    original = Bytecode.from_path(args.original)
    recompiled = Bytecode.from_path(args.recompiled)
    name_filter = None
    if args.game_only:
        game_names = game_top_level_names()
        name_filter = lambda name: is_game_function(name, game_names)

    results = compare_project(
        original,
        recompiled,
        strict=not args.relaxed,
        use_equivalence=not args.no_equivalence,
        jobs=args.jobs,
        name_filter=name_filter,
    )
    total = len(results)
    exact = sum(1 for r in results.values() if r["status"] == "matched")
    equiv = sum(1 for r in results.values() if r["status"] == "equivalent")
    partial = sum(1 for r in results.values() if r["status"] == "partial")
    missing = sum(1 for r in results.values() if r["status"] == "missing")

    orig_idx = SearchIndex.build(original)
    recomp_idx = SearchIndex.build(recompiled)
    entries = []
    for name, result in results.items():
        if result["status"] == "matched":
            continue
        # Compute raw opcode score for sorting/display; equivalence marks score=1.0.
        of = orig_idx._full.get(name)
        rf = recomp_idx._full.get(name)
        a = func_asm_lines(original, of[0]) if of and isinstance(of[0], Function) else []
        b = func_asm_lines(recompiled, rf[0]) if rf and isinstance(rf[0], Function) else []
        raw = 0.0 if not b else (1.0 if a == b else opcode_score(a, b))
        entries.append((raw, name, result, a, b))
    entries.sort(key=lambda item: (item[0], item[1]))
    rendered = "\n".join(
        render_entry(name, result, a, b, raw)
        for raw, name, result, a, b in entries
    )
    commit, dirty = git_commit()
    pct = lambda n: (n / total * 100) if total else 0.0
    page = PAGE
    replacements = {
        "@@SCOPE@@": "game functions only" if args.game_only else "all functions",
        "@@COMMIT@@": html.escape(commit),
        "@@DIRTY@@": " (working tree dirty)" if dirty else "",
        "@@TIMESTAMP@@": datetime.datetime.now(datetime.timezone.utc).strftime("%Y-%m-%d %H:%M UTC"),
        "@@EXACT@@": f"{exact:,}",
        "@@EQUIV@@": f"{equiv:,}",
        "@@PARTIAL@@": f"{partial:,}",
        "@@MISSING@@": f"{missing:,}",
        "@@TOTAL@@": f"{total:,}",
        "@@SHOWN_TOTAL@@": f"{len(entries):,}",
        "@@EXACT_PCT@@": f"{pct(exact):.2f}",
        "@@EQUIV_PCT@@": f"{pct(equiv):.2f}",
        "@@PARTIAL_PCT@@": f"{pct(partial):.2f}",
        "@@MISSING_PCT@@": f"{pct(missing):.2f}",
        "@@ENTRIES@@": rendered,
    }
    for key, value in replacements.items():
        page = page.replace(key, value)
    out = Path(args.output)
    out.parent.mkdir(parents=True, exist_ok=True)
    out.write_text(page)
    print(f"wrote {out} ({out.stat().st_size / (1024 * 1024):.1f} MiB); {len(entries):,} differing functions")
    print(
        f"{exact:,} exact, {equiv:,} equivalent, {partial:,} partial, {missing:,} missing "
        f"of {total:,} functions"
    )


if __name__ == "__main__":
    main()
