#!/usr/bin/env bash
set -euo pipefail

# go-grip: local GitHub-style markdown preview in the browser.
# Usage: go-grip README.md

BIN_DIR="${BIN_DIR:-$HOME/.local/bin}"
GO_GRIP_VERSION="${GO_GRIP_VERSION:-0.11.0}"
GO_GRIP_BIN="$BIN_DIR/go-grip"

if [[ -x "$GO_GRIP_BIN" ]]; then
  echo "go-grip already installed, skipping"
  exit 0
fi

go_grip__asset_arch() {
  case "$(uname -m)" in
    x86_64) printf 'linux-amd64' ;;
    aarch64|arm64) printf 'linux-arm64' ;;
    i686|i386) printf 'linux-386' ;;
    *)
      echo "unsupported architecture for go-grip: $(uname -m)" >&2
      return 1
      ;;
  esac
}

version_tag="v${GO_GRIP_VERSION#v}"
asset="go-grip-${version_tag}-$(go_grip__asset_arch).tar.gz"
url="https://github.com/chrishrb/go-grip/releases/download/${version_tag}/${asset}"

echo "Installing go-grip ${version_tag}..."
mkdir -p "$BIN_DIR"

tmp="$(mktemp -d)"
trap 'rm -rf "$tmp"' EXIT

curl -fsSL "$url" | tar -xz -C "$tmp" go-grip
chmod +x "$tmp/go-grip"
mv "$tmp/go-grip" "$GO_GRIP_BIN"

echo "Installed go-grip ${version_tag} → ${GO_GRIP_BIN}"
