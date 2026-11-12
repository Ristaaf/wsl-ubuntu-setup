#!/usr/bin/env bash
set -euo pipefail

TUICR_INSTALL_DIR="${TUICR_INSTALL_DIR:-$HOME/.local/bin}"

if command -v tuicr >/dev/null 2>&1; then
  echo "tuicr already installed, skipping"
  exit 0
fi

echo "Installing tuicr..."
mkdir -p "$TUICR_INSTALL_DIR"

# Non-interactive: skip the installer's confirmation prompt.
export TUICR_INSTALL_DIR
TUICR_INSTALL_YES=1 curl -fsSL tuicr.dev/install.sh | sh

"$TUICR_INSTALL_DIR/tuicr" --version
