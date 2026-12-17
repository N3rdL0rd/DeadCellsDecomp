#!/usr/bin/env bash
# Run a command (normally `haxe build.opengl.hxml`) while holding one of N
# shared slots under /tmp/deadcells-haxe-slots.
#
# Parallel agent worktrees each compile the whole project (~1-4 GB RSS per
# haxe process). Without a shared cap, a large fan-out of agents can exhaust
# RAM and OOM the desktop session. All worktrees on the machine use the same
# slot directory, so the cap is global rather than per-agent.
#
# HAXE_GUARD_SLOTS defaults to 8 (well under 60% of a 125 GB host at ~4 GB per
# build). Set it lower on smaller machines.
set -euo pipefail

SLOTS="${HAXE_GUARD_SLOTS:-8}"
LOCKDIR="${HAXE_GUARD_DIR:-/tmp/deadcells-haxe-slots}"
mkdir -p "$LOCKDIR"

while :; do
  for i in $(seq 1 "$SLOTS"); do
    exec {fd}>"$LOCKDIR/slot-$i.lock"
    if flock -n "$fd"; then
      rc=0
      "$@" || rc=$?
      flock -u "$fd"
      exec {fd}>&-
      exit "$rc"
    fi
    exec {fd}>&-
  done
  sleep 0.25
done
