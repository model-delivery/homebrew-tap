#!/usr/bin/env bash
# Prints the version the committed formula installs, read from its first
# download address. (Homebrew reads the version from there too, so the
# formula has no version line of its own.)
set -euo pipefail
root="$(cd "$(dirname "$0")/.." && pwd)"
sed -n 's|.*/releases/download/v\([0-9.]*\)/.*|\1|p' "${1:-$root/Formula/modelctl.rb}" | head -n 1
