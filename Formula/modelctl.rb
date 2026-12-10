# Written by scripts/update.sh from the release's checksums.txt. Do not edit
# by hand: change the script, then run it.
class Modelctl < Formula
  desc "Self-hosted registry and Hugging Face mirror for AI models and datasets"
  homepage "https://model.delivery"
  version "0.5.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/model-delivery/registry/releases/download/v0.5.0/modelctl_0.5.0_darwin_arm64.tar.gz"
      sha256 "0cf867daaa574553a4f98c3ba5eb57a5174ce0e816c82b85bbf723e2d3f48432"
    end
    on_intel do
      url "https://github.com/model-delivery/registry/releases/download/v0.5.0/modelctl_0.5.0_darwin_amd64.tar.gz"
      sha256 "76389a45f0a05e08c42f7762f1e1e128a9d453b17849ce326f5eb394db15995e"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/model-delivery/registry/releases/download/v0.5.0/modelctl_0.5.0_linux_arm64.tar.gz"
      sha256 "609f2c1f2c05babc84a31b7979a4f411645b59040843f478c620770116540986"
    end
    on_intel do
      url "https://github.com/model-delivery/registry/releases/download/v0.5.0/modelctl_0.5.0_linux_amd64.tar.gz"
      sha256 "0276682863414dff447bc99a69c8538e399c0b99c9c67bc5345d14073f603e3e"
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
