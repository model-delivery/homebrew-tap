#!/usr/bin/env bash
# Checks scripts/update.sh without the network: it writes the formula from
# a saved checksums.txt, and refuses input it cannot use.
set -euo pipefail

root="$(cd "$(dirname "$0")/.." && pwd)"
tmp="$(mktemp -d)"
trap 'rm -rf "$tmp"' EXIT
fail() { echo "FAIL: $*" >&2; exit 1; }

export CHECKSUMS="$root/scripts/testdata/checksums.txt"
export OUT="$tmp/modelctl.rb"

# A leading v is accepted, and every platform gets its own archive and checksum.
"$root/scripts/update.sh" v0.5.0 > /dev/null
[ "$("$root/scripts/formula-version.sh" "$OUT")" = "0.5.0" ] || fail "the formula is not for 0.5.0"
if grep -q '^  version ' "$OUT"; then fail "a version line: brew audit rejects one that repeats the url"; fi
for platform in darwin_arm64 darwin_amd64 linux_arm64 linux_amd64; do
  want="$(awk -v f="modelctl_0.5.0_${platform}.tar.gz" '$2 == f { print $1 }' "$CHECKSUMS")"
  grep -A1 "modelctl_0.5.0_${platform}.tar.gz\"" "$OUT" | grep -q "sha256 \"${want}\"" ||
    fail "$platform: the checksum does not follow its url"
done
[ "$(grep -c 'sha256 "' "$OUT")" = 4 ] || fail "expected four checksums"

# A version the checksums file does not cover writes nothing and fails.
rm -f "$OUT"
if "$root/scripts/update.sh" 9.9.9 > /dev/null 2>&1; then fail "accepted a version with no checksums"; fi
[ ! -e "$OUT" ] || fail "wrote a formula for a version with no checksums"

# Something that is not a version is refused.
if "$root/scripts/update.sh" 'latest' > /dev/null 2>&1; then fail "accepted a version that is not one"; fi

# The committed formula is what the script writes for its own version.
committed="$("$root/scripts/formula-version.sh")"
if [ "$committed" = "0.5.0" ]; then
  "$root/scripts/update.sh" 0.5.0 > /dev/null
  diff -u "$root/Formula/modelctl.rb" "$OUT" || fail "Formula/modelctl.rb was edited by hand, or the script changed without being run"
fi

echo "ok"
