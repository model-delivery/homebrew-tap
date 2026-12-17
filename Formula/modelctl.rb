# Written by scripts/update.sh from the release's checksums.txt. Do not edit
# by hand: change the script, then run it.
class Modelctl < Formula
  desc "Self-hosted registry and Hugging Face mirror for AI models and datasets"
  homepage "https://model.delivery"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/model-delivery/registry/releases/download/v0.7.0/modelctl_0.7.0_darwin_arm64.tar.gz"
      sha256 "6e04726211399c7d7501dad9741b25fc13cf67805d8dd06599859cf700b81b78"
    end
    on_intel do
      url "https://github.com/model-delivery/registry/releases/download/v0.7.0/modelctl_0.7.0_darwin_amd64.tar.gz"
      sha256 "b572bfbe94be01c1377a44df8f7a7578e2e9f95bc889ef78d48ff26f814d68d7"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/model-delivery/registry/releases/download/v0.7.0/modelctl_0.7.0_linux_arm64.tar.gz"
      sha256 "33edf684b5ca348b545bb5e53de10e6f3dd3cbb2cda68cef9a13218ec761d687"
    end
    on_intel do
      url "https://github.com/model-delivery/registry/releases/download/v0.7.0/modelctl_0.7.0_linux_amd64.tar.gz"
      sha256 "e54faa7c5d4df718b888640a7ebef970b41b6bf26026d64d68ce5ab4d6e55f7b"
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
