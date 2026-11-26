#!/usr/bin/env bash
set -euo pipefail

# Installs the `chrome` wrapper and registers it as the default browser, so
# anything that opens URLs through xdg-open gets Chrome with the WSL2 flags.

HERE="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
BIN_DIR="$HOME/.local/bin"
APPS_DIR="${XDG_DATA_HOME:-$HOME/.local/share}/applications"

mkdir -p "$BIN_DIR" "$APPS_DIR"

ln -sfn "$HERE/chrome" "$BIN_DIR/chrome"
ln -sfn "$HERE/chrome.desktop" "$APPS_DIR/chrome.desktop"

xdg-mime default chrome.desktop x-scheme-handler/http x-scheme-handler/https text/html

echo "Default browser: $(xdg-mime query default x-scheme-handler/https)"
