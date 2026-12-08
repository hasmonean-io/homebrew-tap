#!/bin/bash
# Installs stateofmind:  curl -fsSL https://raw.githubusercontent.com/hasmonean-io/homebrew-tap/main/install.sh | bash
# Re-running it updates to the latest version.
set -euo pipefail
URL="${STATEOFMIND_URL:-https://github.com/hasmonean-io/homebrew-tap/releases/latest/download/StateOfMind.zip}"
NAME="stateofmind"

[[ "$(uname)" == Darwin ]] || { echo "stateofmind runs on macOS only." >&2; exit 1; }
major="$(sw_vers -productVersion | cut -d. -f1)"
(( major >= 13 )) || { echo "stateofmind needs macOS 13 or later." >&2; exit 1; }

DEST="/Applications"
[[ -w "$DEST" ]] || { DEST="$HOME/Applications"; mkdir -p "$DEST"; }

tmp="$(mktemp -d)"; trap 'rm -rf "$tmp"' EXIT
echo "Downloading ${NAME}…"
curl -fsSL "$URL" -o "$tmp/app.zip"
ditto -x -k "$tmp/app.zip" "$tmp/x"
[[ -d "$tmp/x/$NAME.app" ]] || { echo "The download didn't contain $NAME.app." >&2; exit 1; }

pkill -x stateofmind 2>/dev/null || true
rm -rf "$DEST/$NAME.app" "$DEST/State Of Mind.app"   # and the copy from before the rename
ditto "$tmp/x/$NAME.app" "$DEST/$NAME.app"
xattr -dr com.apple.quarantine "$DEST/$NAME.app" 2>/dev/null || true   # curl doesn't set it; belt and braces
echo "Installed $DEST/$NAME.app"
open "$DEST/$NAME.app"
echo "In the app, click \"Add to Claude\" to connect it to Claude Code."
