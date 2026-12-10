#!/usr/bin/env bash
# Installs, tests and audits the formula in this working copy with Homebrew,
# as a throwaway tap, then removes it. Needs Homebrew and the network.
set -euo pipefail

root="$(cd "$(dirname "$0")/.." && pwd)"
export HOMEBREW_NO_AUTO_UPDATE=1 HOMEBREW_NO_INSTALL_CLEANUP=1

tap="model-delivery/local-check"
dir="$(brew --repository)/Library/Taps/model-delivery/homebrew-local-check"
cleanup() {
  brew uninstall --force "$tap/modelctl" > /dev/null 2>&1 || true
  rm -rf "$dir"
}
trap cleanup EXIT

rm -rf "$dir"
mkdir -p "$dir"
cp -R "$root/Formula" "$dir/"
git -C "$dir" init -q
git -C "$dir" add Formula
git -C "$dir" -c user.name=check -c user.email=check@localhost commit -q -m "formula under test"

brew install "$tap/modelctl"
brew test "$tap/modelctl"
brew audit --strict "$tap/modelctl"
modelctl version
