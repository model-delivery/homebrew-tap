#!/usr/bin/env bash
# Writes Formula/modelctl.rb for one released version of the registry.
#
#   scripts/update.sh 0.5.0
#
# The checksums come from the release's own checksums.txt. Set CHECKSUMS to
# a local copy of that file to run without the network (the test does), and
# OUT to write somewhere other than Formula/modelctl.rb.
set -euo pipefail

version="${1:?usage: scripts/update.sh <version, such as 0.5.0>}"
version="${version#v}"
case "$version" in
  *[!0-9.]* | "") echo "not a release version: $version" >&2; exit 2 ;;
esac

root="$(cd "$(dirname "$0")/.." && pwd)"
out="${OUT:-$root/Formula/modelctl.rb}"
base="https://github.com/model-delivery/registry/releases/download/v${version}"

sums="${CHECKSUMS:-}"
if [ -z "$sums" ]; then
  sums="$(mktemp)"
  trap 'rm -f "$sums"' EXIT
  curl -fsSL --retry 3 "$base/checksums.txt" -o "$sums"
fi

# The checksum of one platform's archive, or a failure naming it.
sum() {
  local file="modelctl_${version}_$1.tar.gz" found
  found="$(awk -v f="$file" '$2 == f { print $1 }' "$sums")"
  if ! printf '%s' "$found" | grep -Eq '^[0-9a-f]{64}$'; then
    echo "checksums.txt has no SHA-256 for $file" >&2
    exit 1
  fi
  printf '%s' "$found"
}

darwin_arm64="$(sum darwin_arm64)"
darwin_amd64="$(sum darwin_amd64)"
linux_arm64="$(sum linux_arm64)"
linux_amd64="$(sum linux_amd64)"

cat > "$out" <<EOF
# Written by scripts/update.sh from the release's checksums.txt. Do not edit
# by hand: change the script, then run it.
class Modelctl < Formula
  desc "Self-hosted registry and Hugging Face mirror for AI models and datasets"
  homepage "https://model.delivery"
  version "${version}"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "${base}/modelctl_${version}_darwin_arm64.tar.gz"
      sha256 "${darwin_arm64}"
    end
    on_intel do
      url "${base}/modelctl_${version}_darwin_amd64.tar.gz"
      sha256 "${darwin_amd64}"
    end
  end

  on_linux do
    on_arm do
      url "${base}/modelctl_${version}_linux_arm64.tar.gz"
      sha256 "${linux_arm64}"
    end
    on_intel do
      url "${base}/modelctl_${version}_linux_amd64.tar.gz"
      sha256 "${linux_amd64}"
    end
  end

  def install
    bin.install "modelctl"
  end

  service do
    run [opt_bin/"modelctl", "serve", "--data", var/"modelctl"]
    keep_alive true
    log_path var/"log/modelctl.log"
    error_log_path var/"log/modelctl.log"
  end

  def caveats
    <<~EOS
      Run the registry in the foreground with:
        modelctl serve
      or in the background with:
        brew services start modelctl
      As a service it keeps its data in #{var}/modelctl and prints its admin
      token, on first start, to #{var}/log/modelctl.log.
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/modelctl version")
  end
end
EOF

echo "wrote $out for version $version"
