#!/usr/bin/env bash
# Assemble deadcells/bin/run and build the debug image into it: the VM from
# upstream HashLink (downloaded on first use), the native libraries and assets
# from an installed copy of the game. The installation is only read.
#
# Usage: bash tools/prepare_run.sh [haxe arguments]
# Extra arguments go to the compiler, e.g. -D deadcells_no_steam.
# Set DEADCELLS_DIR if the game is not in the default Steam library, and
# DEADCELLS_RUN to assemble the directory somewhere else.
set -euo pipefail

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
GAME="${DEADCELLS_DIR:-$HOME/.local/share/Steam/steamapps/common/Dead Cells}"
RUN="${DEADCELLS_RUN:-$ROOT/deadcells/bin/run}"
HL_VERSION=1.16.0
HL_DIR="$ROOT/.hashlink-$HL_VERSION"

if [ ! -f "$GAME/res.pak" ]; then
  echo "error: no Dead Cells installation at '$GAME' (set DEADCELLS_DIR)" >&2
  exit 1
fi

if [ ! -x "$HL_DIR/hl" ]; then
  mkdir -p "$HL_DIR"
  curl -fsSL "https://github.com/HaxeFoundation/hashlink/releases/download/${HL_VERSION%.0}/hashlink-$HL_VERSION-linux-amd64.tar.gz" \
    | tar -xz -C "$HL_DIR" --strip-components=1
fi

mkdir -p "$RUN"
# --remove-destination replaces files instead of writing into them, so a game
# still running from this directory keeps the ones it has loaded.
cp -r --remove-destination "$GAME/lang" "$RUN"/
# The game's native libraries match the signatures the bytecode declares;
# current upstream builds of them do not. Only libhl comes from upstream.
find "$GAME" -maxdepth 1 \( -name '*.hdll' -o -name '*.so*' \) ! -name 'libhl.so*' \
  -exec cp --remove-destination {} "$RUN"/ \;
cp -a --remove-destination "$HL_DIR"/hl "$HL_DIR"/libhl.so* "$RUN"/
ln -sfn "$GAME/res.pak" "$RUN/res.pak"

# The launcher for the debugger: the game runs from this directory, while the
# debugger's working directory is deadcells/src/game to resolve source paths.
cat > "$RUN/run.sh" <<'EOF'
#!/bin/sh
cd "$(dirname "$0")" || exit 1
export LD_LIBRARY_PATH=. SteamAppId=588650
exec ./hl "$@"
EOF
chmod +x "$RUN/run.sh"

cd "$ROOT/deadcells"
"$ROOT/.haxe-4.0.5/haxe" build.debug.hxml -hl "$RUN/hlboot.dat" "$@"
