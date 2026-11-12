#!/usr/bin/env bash
set -euo pipefail

ATUIN_BIN="${ATUIN_BIN:-$HOME/.atuin/bin/atuin}"

if [[ -x "$ATUIN_BIN" ]] || command -v atuin >/dev/null 2>&1; then
  echo "atuin already installed, skipping"
  exit 0
fi

echo "Installing atuin..."
# Shell integration lives in user/shell/zsh/zshrc; keep the installer from
# editing rc files itself.
ATUIN_NO_MODIFY_PATH=1 \
  curl --proto '=https' --tlsv1.2 -LsSf https://setup.atuin.sh | sh

"$ATUIN_BIN" --version
