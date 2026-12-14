#!/usr/bin/env bash
# Clone, pin, and patch the upstream libraries required to build the
# decompiled game with Haxe 4.0.5. Clones live in .haxe405-libs/ (gitignored).
set -euo pipefail

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
LIBS_ROOT="${HAXE405_LIBS_ROOT:-$ROOT/.haxe405-libs}"
LIBS_DIR="$LIBS_ROOT/libs"
HAXELIB_DIR="$LIBS_ROOT/haxelib"
mkdir -p "$LIBS_DIR" "$HAXELIB_DIR"

normalize_and_patch() {
  local name="$1" repo="$2" commit="$3" patch="$4"
  local dir="$LIBS_DIR/$name"
  if [ ! -d "$dir/.git" ]; then
    git clone "$repo" "$dir"
  fi
  git -C "$dir" checkout --force "$commit"
  # The upstream repositories store some files with CRLF line endings. Normalize
  # them before applying the LF-based patches.
  find "$dir" -name '*.hx' -not -path '*/.git/*' -print0 | xargs -0 -r sed -i 's/\r$//'
  if git -C "$dir" apply --reverse --check "$ROOT/patches/$patch" 2>/dev/null; then
    echo "$name: patch already applied"
  else
    git -C "$dir" apply "$ROOT/patches/$patch"
    echo "$name: applied patches/$patch"
  fi
  mkdir -p "$HAXELIB_DIR/$name"
  printf '%s' "$dir" > "$HAXELIB_DIR/$name/.dev"
}

normalize_and_patch castle   https://github.com/motion-twin/castle.git   413858b39e764c67c0379b97cc1d918913ea1af9 castle-haxe405.patch
normalize_and_patch hscript  https://github.com/motion-twin/hscript.git  1e20b98dc7ae37ea6545f08102db1cd4910bf493 hscript-haxe405.patch
normalize_and_patch hlsteam  https://github.com/motion-twin/hlsteam.git  e9b9a8c62880177cd96e94751396ba3695f1b124 hlsteam-haxe405.patch

echo "HAXE405_LIBS_ROOT=$LIBS_ROOT"
echo "export HAXELIB_PATH=\"$HAXELIB_DIR\""
