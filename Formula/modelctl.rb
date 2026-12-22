# Written by scripts/update.sh from the release's checksums.txt. Do not edit
# by hand: change the script, then run it.
class Modelctl < Formula
  desc "Self-hosted registry and Hugging Face mirror for AI models and datasets"
  homepage "https://model.delivery"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/model-delivery/registry/releases/download/v0.8.2/modelctl_0.8.2_darwin_arm64.tar.gz"
      sha256 "13915385407c137953f4faf343a7db3ce2bb76384e49f442d88a92c931b32eb1"
    end
    on_intel do
      url "https://github.com/model-delivery/registry/releases/download/v0.8.2/modelctl_0.8.2_darwin_amd64.tar.gz"
      sha256 "231b70f5119240e4c9b3caee3e70688d6b4e1dc4b5e290d3ba4042e05b0ade9c"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/model-delivery/registry/releases/download/v0.8.2/modelctl_0.8.2_linux_arm64.tar.gz"
      sha256 "64acbb969f014a2ef5fb806309156110db5f657d6ec411d620f953246b9f24c3"
    end
    on_intel do
      url "https://github.com/model-delivery/registry/releases/download/v0.8.2/modelctl_0.8.2_linux_amd64.tar.gz"
      sha256 "af79fa1ebdd069e78fa2379b19dd446cef55e2faef2c3ba7326e895bf05941b0"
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
