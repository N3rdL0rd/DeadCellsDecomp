#!/usr/bin/env python3
"""
Static progress site: overall function match (via hlbc-equiv) plus which
.hx files are marked fully decompiled, history over time, and a filterable
class table.

Each run appends a snapshot (commit, timestamp, avg score, matched/total
counts) to docs/progress/history.json and renders docs/progress/index.html.

Needs the `hlbc-score` binary on PATH (see `rust_compare.py`).

Usage:
    python3 tools/build_site.py                     # writes docs/progress/index.html
    python3 tools/build_site.py --out some/dir
"""

import argparse
import datetime
import html
import json
import subprocess
from collections import defaultdict
from pathlib import Path

from rust_compare import ORIGINAL_HL, RECOMPILED_HL, ROOT, compare

SRC = ROOT / "deadcells" / "src" / "game"
DONE_MARKER = "// This file has been completely decompiled."
PROGRESS_DIR = ROOT / "docs" / "progress"

# Two published sites share one generator: the Linux build (root of the Pages
# site) and the Windows flavour (a subdirectory with its own history and
# palette). Each links to the other.
VARIANTS = {
    "linux": {
        "out": PROGRESS_DIR,
        "title": "Dead Cells decompilation progress",
        "lede": "Function-level match between the rebuilt <code>hlboot.dat</code> and the original Linux <code>hlboot.dat</code>.",
        "link": '<a href="windows/">Windows build &rarr;</a>',
        "windows": False,
        "palette": {},
    },
    "windows": {
        "out": PROGRESS_DIR / "windows",
        "title": "Dead Cells decompilation progress &middot; Windows",
        "lede": "Function-level match between the rebuilt Windows <code>hlboot.dat</code> (<code>build.windows.hxml</code>, <code>-D deadcells_windows</code>) and the original Windows bytecode embedded in <code>deadcells.exe</code>.",
        "link": '<a href="../">&larr; Linux build</a>',
        "windows": True,
        # sand/rust palette so the two sites are easy to tell apart
        "palette": {
            "#f7f8f6": "#faf4ec", "#1e2421": "#2b1f18", "#5d6761": "#7b6455",
            "#e2e5df": "#eadccb", "#cfd5cd": "#d9c4aa", "#e9ede7": "#f0e5d6",
            "#3c8a7d": "#b9582b", "#9ac6ba": "#e6b08e", "#2d6c63": "#8e3d17",
        },
    },
}


def class_name_of(func_name: str) -> str:
    """'$Class.method' or 'Class.method' -> 'Class'."""
    name = func_name[1:] if func_name.startswith("$") else func_name
    return name.rsplit(".", 1)[0]


def aggregate_by_class(results: dict) -> dict:
    classes: dict[str, list] = defaultdict(list)
    for func_name, r in results.items():
        classes[class_name_of(func_name)].append(r["score"])
    return {
        cls: {"score": sum(scores) / len(scores), "methods": len(scores)}
        for cls, scores in classes.items()
    }


def render_unmatched(unmatched: list) -> str:
    """The functions that are not yet equivalent, by name; nothing when all are."""
    if not unmatched:
        return ""
    items = "\n".join(
        f"    <li><code>{html.escape(name)}</code> {r['status']}, opcode score {r['score']:.1%}</li>"
        for name, r in unmatched
    )
    return (
        '<section aria-labelledby="unmatched-heading">\n'
        '  <div class="section-head">\n'
        '    <h2 id="unmatched-heading">Not yet equivalent</h2>\n'
        "  </div>\n"
        f"  <ul>\n{items}\n  </ul>\n"
        "</section>\n"
    )


def scan_decompiled_files() -> tuple[int, int]:
    """(files marked fully decompiled, total game .hx files)."""
    files = [f for f in SRC.rglob("*.hx") if f.name != "import.hx"]
    done = 0
    for f in files:
        try:
            first_line = f.read_text(errors="ignore").splitlines()[0]
        except IndexError:
            continue
        if first_line.strip() == DONE_MARKER:
            done += 1
    return done, len(files)


def git_commit() -> tuple[str, bool]:
    """(short commit hash, is_dirty) - or ('unknown', False) outside a repo."""
    try:
        commit = subprocess.check_output(["git", "rev-parse", "--short", "HEAD"], cwd=ROOT).strip().decode()
        dirty = subprocess.check_output(["git", "status", "--porcelain"], cwd=ROOT).strip().decode() != ""
        return commit, dirty
    except (subprocess.CalledProcessError, FileNotFoundError):
        return "unknown", False


def record_history(
    avg_score: float,
    matched_funcs: int,
    total_funcs: int,
    done_files: int,
    total_files: int,
    *,
    exact_funcs: int | None = None,
    equivalent_funcs: int | None = None,
    partial_funcs: int | None = None,
    unsupported_funcs: int | None = None,
    missing_funcs: int | None = None,
    history_file: Path = PROGRESS_DIR / "history.json",
) -> list:
    """Append (or update, if rerun on the same commit) a snapshot to history.json, return the full history."""
    history = []
    if history_file.exists():
        history = json.loads(history_file.read_text())

    commit, dirty = git_commit()
    entry = {
        "commit": commit,
        "dirty": dirty,
        "timestamp": datetime.datetime.now(datetime.timezone.utc).strftime("%Y-%m-%dT%H:%M:%SZ"),
        "avg_score": avg_score,
        "matched_funcs": matched_funcs,
        "total_funcs": total_funcs,
        "exact_funcs": exact_funcs,
        "equivalent_funcs": equivalent_funcs,
        "partial_funcs": partial_funcs,
        "unsupported_funcs": unsupported_funcs,
        "missing_funcs": missing_funcs,
        "done_files": done_files,
        "total_files": total_files,
    }
    if history and history[-1]["commit"] == commit:
        history[-1] = entry  # rerunning on the same commit updates its point instead of duplicating
    else:
        history.append(entry)

    history_file.parent.mkdir(parents=True, exist_ok=True)
    history_file.write_text(json.dumps(history, indent=2))
    return history


def render_history_svg(history: list, width: int = 900, height: int = 220) -> str:
    """Self-contained SVG line chart of average score over time."""
    if len(history) < 2:
        return '<p class="empty-note">Not enough snapshots yet to draw a trend. Rebuild the site after another commit.</p>'

    pad_l, pad_r, pad_t, pad_b = 46, 18, 18, 30
    plot_w, plot_h = width - pad_l - pad_r, height - pad_t - pad_b
    n = len(history)
    points = []
    for i, entry in enumerate(history):
        x = pad_l + (i / (n - 1)) * plot_w
        y = pad_t + (1 - entry["avg_score"]) * plot_h
        points.append((x, y))
    polyline = " ".join(f"{x:.1f},{y:.1f}" for x, y in points)
    grid = []
    for pct in (0, 25, 50, 75, 100):
        y = pad_t + (1 - pct / 100) * plot_h
        grid.append(f'<line x1="{pad_l}" y1="{y:.1f}" x2="{width - pad_r}" y2="{y:.1f}" class="chart-grid"/>')
        grid.append(f'<text x="{pad_l - 10}" y="{y + 4:.1f}" text-anchor="end" class="chart-axis">{pct}%</text>')
    dots = []
    for idx, ((x, y), entry) in enumerate(zip(points, history)):
        is_last = idx == n - 1
        cls = "chart-dot chart-dot-last" if is_last else "chart-dot"
        dots.append(
            f'<circle cx="{x:.1f}" cy="{y:.1f}" r="{5 if is_last else 3.5}" class="{cls}">'
            f"<title>{html.escape(entry.get('commit', 'unknown'))}: {entry['avg_score']:.1%}</title></circle>"
        )
    last_x, last_y = points[-1]
    last_label = f"{history[-1]['avg_score']:.1%}"
    first_ts, last_ts = history[0]["timestamp"][:10], history[-1]["timestamp"][:10]
    last_anchor = "end" if last_x > width - 100 else "start"
    label_x = last_x - 8 if last_anchor == "end" else last_x + 8
    return f"""<div class="chart-wrap">
<svg viewBox="0 0 {width} {height}" role="img" aria-label="Average opcode match score over time, ending at {last_label}">
  {''.join(grid)}
  <polyline points="{polyline}" class="chart-line"/>
  {''.join(dots)}
  <text x="{label_x:.1f}" y="{max(last_y - 10, 14):.1f}" text-anchor="{last_anchor}" class="chart-current">{last_label}</text>
  <text x="{pad_l}" y="{height - 6}" class="chart-axis">{first_ts}</text>
  <text x="{width - pad_r}" y="{height - 6}" text-anchor="end" class="chart-axis">{last_ts}</text>
</svg>
</div>"""


PAGE = """<!doctype html>
<html lang="en">
<head>
<meta charset="utf-8">
<meta name="viewport" content="width=device-width, initial-scale=1">
<title>__TITLE__</title>
<style>
  :root {
    --bg: #f7f8f6;
    --surface: #ffffff;
    --ink: #1e2421;
    --muted: #5d6761;
    --line: #e2e5df;
    --line-strong: #cfd5cd;
    --track: #e9ede7;
    --teal: #3c8a7d;
    --teal-light: #9ac6ba;
    --amber: #dfb46e;
    --coral: #d47b72;
    --sans: "Avenir Next", "Segoe UI", system-ui, -apple-system, sans-serif;
    --mono: "SFMono-Regular", Consolas, "Liberation Mono", Menlo, monospace;
  }
  * { box-sizing: border-box; }
  html { background: var(--bg); }
  body {
    margin: 0 auto;
    max-width: 1040px;
    padding: 2rem 1.35rem 3.5rem;
    color: var(--ink);
    background: var(--bg);
    font-family: var(--sans);
    font-size: 15px;
    line-height: 1.55;
  }
  code, time, .mono { font-family: var(--mono); font-size: 0.88em; }
  a { color: #2d6c63; text-underline-offset: 0.18em; }
  a:focus-visible, button:focus-visible, input:focus-visible, select:focus-visible {
    outline: 2px solid var(--teal);
    outline-offset: 2px;
  }
  .skip-link { position: absolute; left: -999px; top: 0; background: var(--ink); color: #fff; padding: 0.5rem 0.75rem; }
  .skip-link:focus { left: 1rem; z-index: 2; }
  .masthead {
    display: flex;
    justify-content: space-between;
    align-items: flex-end;
    gap: 1rem;
    padding-bottom: 1rem;
    border-bottom: 1px solid var(--line);
  }
  h1, h2 { margin: 0; font-weight: 650; letter-spacing: -0.01em; line-height: 1.15; }
  h1 { font-size: clamp(1.55rem, 3.2vw, 2rem); }
  h2 { font-size: 1.12rem; font-weight: 600; }
  .snapshot { flex: 0 0 auto; text-align: right; color: var(--muted); font-family: var(--mono); font-size: 0.72rem; line-height: 1.55; }
  .snapshot strong { color: var(--ink); font-weight: 600; }
  .lede { max-width: 82ch; margin: 1rem 0 1.25rem; color: var(--muted); font-size: 0.94rem; }
  .overview {
    background: var(--surface);
    border: 1px solid var(--line);
    border-radius: 8px;
    padding: 1.15rem 1.25rem 1rem;
  }
  .overview-top { display: grid; grid-template-columns: minmax(210px, 1fr) minmax(0, 1.75fr); gap: 1.25rem; align-items: start; }
  .match-summary .label { margin: 0 0 0.25rem; color: var(--muted); font-size: 0.82rem; font-weight: 500; }
  .match-number { display: flex; align-items: baseline; flex-wrap: wrap; gap: 0.55rem; font-size: clamp(2.3rem, 4.5vw, 3rem); font-weight: 680; line-height: 1; font-variant-numeric: tabular-nums; letter-spacing: -0.02em; }
  .match-number small { font-size: 0.86rem; font-weight: 400; color: var(--muted); letter-spacing: 0; }
  .overview-side { display: grid; grid-template-columns: repeat(4, minmax(0, 1fr)); gap: 0.75rem; }
  .metric { padding: 0.1rem 0.5rem 0.1rem 0.85rem; border-left: 1px solid var(--line); }
  .metric-value { display: block; font-size: 1.12rem; font-weight: 600; font-variant-numeric: tabular-nums; white-space: nowrap; }
  .metric-label { display: block; margin-top: 0.15rem; color: var(--muted); font-size: 0.77rem; line-height: 1.35; }
  .seg-bar { display: flex; height: 14px; margin-top: 1rem; background: var(--track); border-radius: 3px; overflow: hidden; }
  .seg { display: block; height: 100%; min-width: 1px; }
  .seg-exact { background: var(--teal); }
  .seg-equiv { background: var(--teal-light); }
  .seg-partial { background: var(--amber); }
  .seg-missing { background: var(--coral); }
  .legend { display: flex; flex-wrap: wrap; gap: 0.35rem 1.15rem; list-style: none; margin: 0.7rem 0 0; padding: 0; color: var(--muted); font-size: 0.8rem; }
  .legend li { display: inline-flex; align-items: center; gap: 0.38rem; }
  .legend strong { color: var(--ink); font-weight: 600; font-variant-numeric: tabular-nums; }
  .swatch { width: 9px; height: 9px; display: inline-block; border-radius: 2px; }
  .swatch-exact { background: var(--teal); }
  .swatch-equiv { background: var(--teal-light); }
  .swatch-partial { background: var(--amber); }
  .swatch-missing { background: var(--coral); }
  details.method { margin: 1rem 0 0; color: var(--muted); font-size: 0.86rem; }
  details.method summary { cursor: pointer; color: var(--ink); font-weight: 500; }
  details.method p { max-width: 86ch; margin: 0.5rem 0 0; }
  section { margin-top: 2.1rem; }
  .section-head { display: flex; align-items: baseline; justify-content: space-between; gap: 1rem; margin-bottom: 0.7rem; }
  .chart-wrap { background: var(--surface); border: 1px solid var(--line); border-radius: 8px; padding: 0.7rem 0.8rem 0.35rem; }
  .chart-wrap svg { display: block; width: 100%; height: auto; overflow: visible; }
  .chart-grid { stroke: #e6e9e3; stroke-width: 1; }
  .chart-line { fill: none; stroke: var(--teal); stroke-width: 2.25; stroke-linejoin: round; stroke-linecap: round; }
  .chart-dot { fill: #535e57; stroke: var(--surface); stroke-width: 1.5; }
  .chart-dot-last { fill: var(--teal); }
  .chart-axis { fill: var(--muted); font-family: var(--mono); font-size: 11px; }
  .chart-current { fill: var(--ink); font-family: var(--sans); font-size: 14px; font-weight: 650; }
  .empty-note { color: var(--muted); font-style: italic; }
  .table-tools { display: flex; flex-wrap: wrap; align-items: end; gap: 0.65rem 1rem; margin: 0 0 0.65rem; }
  .field { display: flex; flex-direction: column; gap: 0.22rem; color: var(--muted); font-size: 0.75rem; font-weight: 500; }
  .field input, .field select {
    min-height: 38px;
    border: 1px solid var(--line-strong);
    border-radius: 6px;
    background: var(--surface);
    color: var(--ink);
    font-family: var(--sans);
    font-size: 0.84rem;
    padding: 0.4rem 0.55rem;
  }
  .field input { width: min(260px, 72vw); }
  .table-count { margin-left: auto; padding-bottom: 0.55rem; color: var(--muted); font-family: var(--mono); font-size: 0.74rem; white-space: nowrap; }
  .table-wrap { background: var(--surface); border: 1px solid var(--line); border-radius: 8px; overflow-x: auto; }
  table { border-collapse: collapse; width: 100%; min-width: 520px; font-size: 0.84rem; }
  th, td { text-align: left; padding: 0.55rem 0.7rem; border-bottom: 1px solid var(--line); }
  thead th { position: sticky; top: 0; background: #f5f7f3; color: var(--muted); font-size: 0.75rem; font-weight: 600; }
  th button { appearance: none; border: 0; padding: 0.1rem 0; background: none; color: inherit; font: inherit; cursor: pointer; text-decoration: underline; text-decoration-color: var(--line-strong); text-underline-offset: 0.18em; }
  th button:hover { color: var(--ink); text-decoration-color: var(--teal); }
  th[aria-sort="ascending"] button, th[aria-sort="descending"] button { color: var(--ink); text-decoration-color: var(--teal); }
  th[aria-sort="ascending"] button::after { content: " ↑"; }
  th[aria-sort="descending"] button::after { content: " ↓"; }
  tbody tr:last-child td { border-bottom: 0; }
  tbody tr:hover { background: #f7f9f5; }
  td.cls { font-family: var(--mono); font-size: 0.78rem; overflow-wrap: anywhere; }
  td.methods { font-variant-numeric: tabular-nums; width: 86px; }
  td.score { width: 40%; min-width: 180px; }
  .score-cell { display: flex; align-items: center; gap: 0.6rem; }
  .bar { flex: 1 1 auto; height: 8px; background: var(--track); border-radius: 2px; display: block; overflow: hidden; }
  .bar-fill { display: block; height: 100%; background: #5d9d91; }
  .score-text { flex: 0 0 4.2rem; color: var(--muted); font-family: var(--mono); font-size: 0.75rem; font-variant-numeric: tabular-nums; text-align: right; }
  .hidden { display: none; }
  .no-results td { padding: 1rem; color: var(--muted); font-style: italic; }
  footer { margin-top: 2rem; padding-top: 0.85rem; border-top: 1px solid var(--line); color: var(--muted); font-size: 0.78rem; }
  @media (max-width: 760px) {
    body { padding: 1.2rem 1rem 2.5rem; }
    .masthead { flex-direction: column; align-items: flex-start; gap: 0.45rem; }
    .snapshot { text-align: left; }
    .overview-top { grid-template-columns: 1fr; gap: 1rem; }
    .overview-side { grid-template-columns: 1fr 1fr; gap: 0.75rem 0.5rem; }
    .metric { border-left: 0; padding: 0 0.35rem; }
    .table-count { margin-left: 0; padding-bottom: 0; }
    .field input, .field select { min-height: 44px; }
    .field input { width: min(260px, 78vw); }
  }
  @media (max-width: 420px) {
    .field input, .field select { min-height: 44px; }
  }
</style>
</head>
<body>
<a class="skip-link" href="#classes">Skip to class table</a>
<header class="masthead">
  <h1>__TITLE__</h1>
  <div class="snapshot">
    snapshot <strong>__COMMIT__</strong>__DIRTY__<br><time>__TIMESTAMP__</time><br>__SITE_LINK__
  </div>
</header>
<p class="lede">__LEDE__ Scores cover only game classes under <code>deadcells/src/game</code>; libraries are excluded.</p>

<section class="overview" aria-label="Current match overview">
  <div class="overview-top">
    <div class="match-summary">
      <p class="label">Matched functions</p>
      <div class="match-number">__MATCH_PCT__ <small>__MATCHED__ of __TOTAL__</small></div>
    </div>
    <div class="overview-side">
      <div class="metric"><span class="metric-value">__EXACT__</span><span class="metric-label">functions byte-matching</span></div>
      <div class="metric"><span class="metric-value">__DONE_FILES__/__TOTAL_FILES__</span><span class="metric-label">files marked complete</span></div>
      <div class="metric"><span class="metric-value">__PARTIAL__</span><span class="metric-label">functions partial</span></div>
      <div class="metric"><span class="metric-value">__MISSING__</span><span class="metric-label">functions missing</span></div>
    </div>
  </div>
  <div class="seg-bar" role="img" aria-label="__EXACT__ byte-identical, __EQUIV__ proven equivalent, __PARTIAL__ partial, __MISSING__ missing">
    <span class="seg seg-exact" style="width:__EXACT_PCT__%" title="Byte-identical: __EXACT__"></span><span class="seg seg-equiv" style="width:__EQUIV_PCT__%" title="Proven equivalent: __EQUIV__"></span><span class="seg seg-partial" style="width:__PARTIAL_PCT__%" title="Partial: __PARTIAL__"></span><span class="seg seg-missing" style="width:__MISSING_PCT__%" title="Missing: __MISSING__"></span>
  </div>
  <ul class="legend">
    <li><span class="swatch swatch-exact"></span><strong>__EXACT__</strong> byte-identical</li>
    <li><span class="swatch swatch-equiv"></span><strong>__EQUIV__</strong> proven equivalent</li>
    <li><span class="swatch swatch-partial"></span><strong>__PARTIAL__</strong> partial</li>
    <li><span class="swatch swatch-missing"></span><strong>__MISSING__</strong> missing</li>
  </ul>
  <details class="method">
    <summary>How matching and file completion are measured</summary>
    <p>A matched function is either byte-matching (identical opcodes) or proven equivalent: hlbc-equiv behavioural signatures agree although the opcodes differ. The opcode score in the chart and class table is the average per-function opcode similarity, with proven-equivalent functions counted as full matches. A file is marked complete by the first-line <code>// This file has been completely decompiled.</code> marker. Missing means the function exists in the original but not in the recompiled image.</p>
  </details>
</section>

<section aria-labelledby="history-heading">
  <div class="section-head">
    <h2 id="history-heading">Match score over time</h2>
  </div>
  __HISTORY_CHART__
</section>

__UNMATCHED__
<section id="classes" aria-labelledby="classes-heading">
  <div class="section-head">
    <h2 id="classes-heading">Class match</h2>
  </div>
  <div class="table-tools">
    <label class="field" for="class-filter">Filter classes
      <input id="class-filter" type="search" placeholder="e.g. en.Hero or level." autocomplete="off">
    </label>
    <label class="field" for="score-filter">Score range
      <select id="score-filter">
        <option value="all">All classes</option>
        <option value="low">Below 50%</option>
        <option value="mid">50% to 90%</option>
        <option value="high">90% and above</option>
        <option value="zero">0% only</option>
      </select>
    </label>
    <span class="table-count" id="table-count">__CLASS_COUNT__ classes</span>
  </div>
  <div class="table-wrap">
    <table id="class-table">
      <thead>
        <tr>
          <th scope="col" data-key="class" aria-sort="none"><button type="button" data-sort="class">Class</button></th>
          <th scope="col" data-key="methods" aria-sort="none"><button type="button" data-sort="methods">Methods</button></th>
          <th scope="col" data-key="score" aria-sort="ascending"><button type="button" data-sort="score">Score</button></th>
        </tr>
      </thead>
      <tbody>
__ROWS__
        <tr class="no-results hidden" id="no-results"><td colspan="3">No classes match this filter.</td></tr>
      </tbody>
    </table>
  </div>
</section>

<footer>
  Generated from <code>tools/build_site.py</code>. Score bars run from 0% to 100%; the list opens with the lowest-scoring classes.
</footer>

<script>
(function () {
  var body = document.querySelector('#class-table tbody');
  var table = document.getElementById('class-table');
  var rows = Array.prototype.slice.call(body.querySelectorAll('tr:not(#no-results)'));
  var emptyRow = document.getElementById('no-results');
  var filterInput = document.getElementById('class-filter');
  var scoreFilter = document.getElementById('score-filter');
  var count = document.getElementById('table-count');
  var total = rows.length;
  var sortKey = 'score';
  var sortDir = 1;

  rows.forEach(function (row) {
    row._name = row.getAttribute('data-name') || '';
    row._methods = Number(row.getAttribute('data-methods') || 0);
    row._score = Number(row.getAttribute('data-score') || 0);
  });

  function matches(row) {
    var q = filterInput.value.trim().toLowerCase();
    if (q && row._name.indexOf(q) === -1) return false;
    var bucket = scoreFilter.value;
    if (bucket === 'low') return row._score < 0.5;
    if (bucket === 'mid') return row._score >= 0.5 && row._score < 0.9;
    if (bucket === 'high') return row._score >= 0.9;
    if (bucket === 'zero') return row._score === 0;
    return true;
  }

  function apply() {
    var shown = 0;
    rows.forEach(function (row) {
      var visible = matches(row);
      row.classList.toggle('hidden', !visible);
      if (visible) shown++;
    });
    emptyRow.classList.toggle('hidden', shown !== 0);
    count.textContent = shown === total ? total + ' classes' : shown + ' of ' + total + ' classes';
  }

  function compare(a, b) {
    var av, bv;
    if (sortKey === 'class') { av = a._name; bv = b._name; return av < bv ? -sortDir : av > bv ? sortDir : 0; }
    if (sortKey === 'methods') { av = a._methods; bv = b._methods; }
    else { av = a._score; bv = b._score; }
    return (av - bv) * sortDir || a._name.localeCompare(b._name);
  }

  function sortRows(key) {
    if (sortKey === key) sortDir = -sortDir;
    else { sortKey = key; sortDir = key === 'score' || key === 'methods' ? 1 : 1; }
    rows.sort(compare);
    rows.forEach(function (row) { body.insertBefore(row, emptyRow); });
    Array.prototype.forEach.call(table.querySelectorAll('th'), function (th) {
      th.setAttribute('aria-sort', th.getAttribute('data-key') === sortKey ? (sortDir === 1 ? 'ascending' : 'descending') : 'none');
    });
    apply();
  }

  filterInput.addEventListener('input', apply);
  scoreFilter.addEventListener('change', apply);
  Array.prototype.forEach.call(table.querySelectorAll('button[data-sort]'), function (button) {
    button.addEventListener('click', function () { sortRows(button.getAttribute('data-sort')); });
  });
  apply();
})();
</script>
</body>
</html>
"""

ROW = """        <tr data-name="{name_attr}" data-methods="{methods}" data-score="{score_raw:.4f}">
          <td class="cls">{cls}</td>
          <td class="methods">{methods}</td>
          <td class="score"><div class="score-cell"><span class="bar" aria-hidden="true"><span class="bar-fill" style="width:{pct:.1f}%"></span></span><span class="score-text">{score:.1%}</span></div></td>
        </tr>"""


def build(
    out_dir: Path,
    original_path: str,
    recompiled_path: str,
    *,
    variant: str = "linux",
) -> None:
    cfg = VARIANTS[variant]
    results = compare(original_path, recompiled_path, windows=cfg["windows"])

    total_funcs = len(results)
    exact_funcs = sum(1 for r in results.values() if r["status"] == "matched")
    equiv_funcs = sum(1 for r in results.values() if r["status"] == "equivalent")
    matched_funcs = exact_funcs + equiv_funcs
    partial_funcs = sum(1 for r in results.values() if r["status"] == "partial")
    missing_funcs = sum(1 for r in results.values() if r["status"] == "missing")
    unsupported_funcs = sum(1 for r in results.values() if r.get("equivalence") == "unsupported")
    avg_score = sum(r["score"] for r in results.values()) / total_funcs if total_funcs else 0.0

    done_files, total_files = scan_decompiled_files()

    history = record_history(
        avg_score,
        matched_funcs,
        total_funcs,
        done_files,
        total_files,
        exact_funcs=exact_funcs,
        equivalent_funcs=equiv_funcs,
        partial_funcs=partial_funcs,
        unsupported_funcs=unsupported_funcs,
        missing_funcs=missing_funcs,
        history_file=Path(cfg["out"]) / "history.json",
    )
    history_svg = render_history_svg(history)

    classes = aggregate_by_class(results)
    rows = "\n".join(
        ROW.format(
            cls=html.escape(cls),
            name_attr=html.escape(cls.lower(), quote=True),
            methods=data["methods"],
            score=data["score"],
            score_raw=data["score"],
            pct=data["score"] * 100,
        )
        for cls, data in sorted(classes.items(), key=lambda kv: (kv[1]["score"], kv[0]))
    )

    unmatched = sorted(
        (name, r) for name, r in results.items() if r["status"] not in ("matched", "equivalent")
    )
    for name, r in unmatched:
        print(f"not equivalent: {name} ({r['status']}, opcode score {r['score']:.1%})")

    commit, dirty = git_commit()
    timestamp = history[-1]["timestamp"] if history else ""
    dirty_text = " (working tree dirty)" if dirty else ""
    # The Linux site only links to the Windows site if that site was generated.
    has_windows_site = (PROGRESS_DIR / "windows" / "index.html").exists()
    site_link = cfg["link"] if variant != "linux" or has_windows_site else ""
    pct_of_total = lambda n: (n / total_funcs * 100) if total_funcs else 0.0
    page = PAGE
    replacements = {
        "__TITLE__": cfg["title"],
        "__LEDE__": cfg["lede"],
        "__SITE_LINK__": site_link,
        "__COMMIT__": html.escape(commit),
        "__DIRTY__": html.escape(dirty_text),
        "__TIMESTAMP__": html.escape(timestamp),
        "__MATCH_PCT__": f"{(matched_funcs / total_funcs if total_funcs else 0):.1%}",
        "__MATCHED__": f"{matched_funcs:,}",
        "__TOTAL__": f"{total_funcs:,}",
        "__EXACT__": f"{exact_funcs:,}",
        "__EQUIV__": f"{equiv_funcs:,}",
        "__PARTIAL__": f"{partial_funcs:,}",
        "__MISSING__": f"{missing_funcs:,}",
        "__EXACT_PCT__": f"{pct_of_total(exact_funcs):.2f}",
        "__EQUIV_PCT__": f"{pct_of_total(equiv_funcs):.2f}",
        "__PARTIAL_PCT__": f"{pct_of_total(partial_funcs):.2f}",
        "__MISSING_PCT__": f"{pct_of_total(missing_funcs):.2f}",
        "__DONE_FILES__": f"{done_files:,}",
        "__TOTAL_FILES__": f"{total_files:,}",
        "__UNSUPPORTED__": f"{unsupported_funcs:,}",
        "__CLASS_COUNT__": f"{len(classes):,}",
        "__HISTORY_CHART__": history_svg,
        "__ROWS__": rows,
        "__UNMATCHED__": render_unmatched(unmatched),
    }
    for key, value in replacements.items():
        page = page.replace(key, value)
    for old, new in cfg["palette"].items():
        page = page.replace(old, new)

    out_dir.mkdir(parents=True, exist_ok=True)
    (out_dir / "index.html").write_text(page)
    print(f"wrote {out_dir / 'index.html'}")


def main() -> None:
    parser = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    parser.add_argument("--variant", choices=sorted(VARIANTS), default="linux")
    parser.add_argument("--out", default=None, help="output directory (default depends on --variant)")
    parser.add_argument("--original", default=str(ORIGINAL_HL))
    parser.add_argument("--recompiled", default=str(RECOMPILED_HL))
    args = parser.parse_args()

    out = Path(args.out) if args.out else Path(VARIANTS[args.variant]["out"])
    build(out, args.original, args.recompiled, variant=args.variant)


if __name__ == "__main__":
    main()
