#!/usr/bin/env bash
# Clone, pin, and patch the upstream libraries required to build the
# decompiled game with Haxe 4.0.5. Clones live in .haxe405-libs/ (gitignored).
set -euo pipefail

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
LIBS_ROOT="${HAXE405_LIBS_ROOT:-$ROOT/.haxe405-libs}"
LIBS_DIR="$LIBS_ROOT/libs"
HAXELIB_DIR="$LIBS_ROOT/haxelib"
mkdir -p "$LIBS_DIR" "$HAXELIB_DIR"

# The compiler, where CI and the editor settings (.vscode/settings.json) expect it.
HAXE_DIR="$ROOT/.haxe-4.0.5"
if [ ! -x "$HAXE_DIR/haxe" ]; then
  case "$(uname -s)" in
    Linux) haxe_archive=haxe-4.0.5-linux64.tar.gz ;;
    Darwin) haxe_archive=haxe-4.0.5-osx.tar.gz ;;
    *) haxe_archive="" ;;
  esac
  if [ -n "$haxe_archive" ]; then
    mkdir -p "$HAXE_DIR"
    curl -fsSL "https://github.com/HaxeFoundation/haxe/releases/download/4.0.5/$haxe_archive" \
      | tar -xz -C "$HAXE_DIR" --strip-components=1
  fi
fi

# haxelib treats a `.haxelib` directory in a parent folder as the local
# repository, so builds from this checkout need no HAXELIB_PATH.
if [ ! -e "$ROOT/.haxelib" ]; then
  ln -s "${HAXELIB_DIR#"$ROOT"/}" "$ROOT/.haxelib"
fi

# Check out `commit` of `repo` in $LIBS_DIR/<name>. An existing clone of another
# upstream (for example a fork) is reused and fetched from `repo`.
checkout() {
  local name="$1" repo="$2" commit="$3"
  local dir="$LIBS_DIR/$name"
  if [ ! -d "$dir/.git" ]; then
    git clone "$repo" "$dir"
  fi
  if ! git -C "$dir" cat-file -e "$commit^{commit}" 2>/dev/null; then
    git -C "$dir" fetch "$repo" '+refs/heads/*:refs/remotes/pinned/*' '+refs/tags/*:refs/tags/*'
  fi
  git -C "$dir" checkout --force "$commit"
}

# Make `-lib <name>` resolve to `dir`.
register() {
  local name="$1" dir="$2"
  mkdir -p "$HAXELIB_DIR/$name"
  printf '%s' "$dir" > "$HAXELIB_DIR/$name/.dev"
}

library() {
  checkout "$1" "$2" "$3"
  register "$1" "$LIBS_DIR/$1"
}

patched_library() {
  local name="$1" patch="$4"
  local dir="$LIBS_DIR/$name"
  library "$1" "$2" "$3"
  # The upstream repositories store some files with CRLF line endings. Normalize
  # them before applying the LF-based patches.
  find "$dir" -name '*.hx' -not -path '*/.git/*' -print0 | xargs -0 -r sed -i 's/\r$//'
  git -C "$dir" apply "$ROOT/patches/$patch"
  echo "$name: applied patches/$patch"
}

# The versions the game was built with. `libs/GitVersion.hx` records heaps,
# format, hxbit, castle and hlsteam; hscript and hashlink are matched against
# the original's debug line numbers.
library heaps   https://github.com/motion-twin/heaps.git        9bb88babfb4ba77a22c754ac038db010f48ccd27
library format  https://github.com/HaxeFoundation/format.git    ee49d81e03a5c07e29033ad5df3558514e4111d4
library hxbit   https://github.com/HeapsIO/hxbit.git            875ab3cfcb237e9ee5d56465264057decd698460
library hscript https://github.com/HaxeFoundation/hscript.git   bcd421b
patched_library spine-hx https://github.com/jeremyfa/spine-hx.git 25c2b738ad821e842ab22747a11312d9c743a380 spine-hx-haxe405.patch

# Windows flavour only: Razer Chroma and Discord Rich Presence bindings.
library hlchroma  https://github.com/motion-twin/hlchroma.git  f84c592
library hldiscord https://github.com/motion-twin/hldiscord.git 3bbd1f9

checkout hashlink https://github.com/HaxeFoundation/hashlink.git 1.11
register hlsdl    "$LIBS_DIR/hashlink/libs/sdl"
register hlopenal "$LIBS_DIR/hashlink/libs/openal"
register hldx     "$LIBS_DIR/hashlink/libs/directx"

patched_library castle  https://github.com/motion-twin/castle.git  413858b39e764c67c0379b97cc1d918913ea1af9 castle-haxe405.patch
patched_library hlsteam https://github.com/motion-twin/hlsteam.git e9b9a8c62880177cd96e94751396ba3695f1b124 hlsteam-haxe405.patch

echo "HAXE405_LIBS_ROOT=$LIBS_ROOT"
echo "export HAXELIB_PATH=\"$HAXELIB_DIR\""
