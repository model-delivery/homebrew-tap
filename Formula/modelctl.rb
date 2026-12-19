# Written by scripts/update.sh from the release's checksums.txt. Do not edit
# by hand: change the script, then run it.
class Modelctl < Formula
  desc "Self-hosted registry and Hugging Face mirror for AI models and datasets"
  homepage "https://model.delivery"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/model-delivery/registry/releases/download/v0.8.1/modelctl_0.8.1_darwin_arm64.tar.gz"
      sha256 "00e2b3fbf7a446c08ee2b4ecae35ff4b880a88dcad00a319a4af4d5468655d36"
    end
    on_intel do
      url "https://github.com/model-delivery/registry/releases/download/v0.8.1/modelctl_0.8.1_darwin_amd64.tar.gz"
      sha256 "74eccaaea4875503fa1a581b2bc0b41162e775f1454161385a73a67d234b5fb0"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/model-delivery/registry/releases/download/v0.8.1/modelctl_0.8.1_linux_arm64.tar.gz"
      sha256 "a849b95c0f0e74ed12139ed2771fb76a9465a44ec45567cea2e82712eb173cbf"
    end
    on_intel do
      url "https://github.com/model-delivery/registry/releases/download/v0.8.1/modelctl_0.8.1_linux_amd64.tar.gz"
      sha256 "ce0f2acf57df8a128ded475c94b93ac98f8a1fc0bc9aab28b15985cc64f25185"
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
