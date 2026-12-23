# Written by scripts/update.sh from the release's checksums.txt. Do not edit
# by hand: change the script, then run it.
class Modelctl < Formula
  desc "Self-hosted registry and Hugging Face mirror for AI models and datasets"
  homepage "https://model.delivery"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/model-delivery/registry/releases/download/v0.9.0/modelctl_0.9.0_darwin_arm64.tar.gz"
      sha256 "d152d0526778ec3b5ce6db8255676d246690a9484900ae7ad6d2f2c89a51e7d7"
    end
    on_intel do
      url "https://github.com/model-delivery/registry/releases/download/v0.9.0/modelctl_0.9.0_darwin_amd64.tar.gz"
      sha256 "cb261bcb362943a47b79876e716fd977a5953d3efb22dfba41cc1c4ffc457dd9"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/model-delivery/registry/releases/download/v0.9.0/modelctl_0.9.0_linux_arm64.tar.gz"
      sha256 "4694e693537a203283c23d8842c66a131f1ca92f57bc77b6c9a5cfb7145837e2"
    end
    on_intel do
      url "https://github.com/model-delivery/registry/releases/download/v0.9.0/modelctl_0.9.0_linux_amd64.tar.gz"
      sha256 "4cb1517d6c30d50d17c2339e7cdfdd9d192f480e677486d573a8b1a7cbd098c1"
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
