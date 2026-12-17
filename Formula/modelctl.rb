# Written by scripts/update.sh from the release's checksums.txt. Do not edit
# by hand: change the script, then run it.
class Modelctl < Formula
  desc "Self-hosted registry and Hugging Face mirror for AI models and datasets"
  homepage "https://model.delivery"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/model-delivery/registry/releases/download/v0.7.1/modelctl_0.7.1_darwin_arm64.tar.gz"
      sha256 "efe072b94252a80ebc96fe797e49c2a8bd93c0e8c35a96068f88b651be3f0448"
    end
    on_intel do
      url "https://github.com/model-delivery/registry/releases/download/v0.7.1/modelctl_0.7.1_darwin_amd64.tar.gz"
      sha256 "c728ac09dbc415fd55ed506396a4c477830945a750201bbbd7e20de03252f01c"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/model-delivery/registry/releases/download/v0.7.1/modelctl_0.7.1_linux_arm64.tar.gz"
      sha256 "20b22a2a733b66c2dbf8a0b3499b487f0bea0f4099cd63dac3c3aa2bf0de1592"
    end
    on_intel do
      url "https://github.com/model-delivery/registry/releases/download/v0.7.1/modelctl_0.7.1_linux_amd64.tar.gz"
      sha256 "6b196a7c1d9590e579c5120d1e14033a69c4b669abe19039d493f09907ed61e4"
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
