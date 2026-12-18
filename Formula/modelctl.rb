# Written by scripts/update.sh from the release's checksums.txt. Do not edit
# by hand: change the script, then run it.
class Modelctl < Formula
  desc "Self-hosted registry and Hugging Face mirror for AI models and datasets"
  homepage "https://model.delivery"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/model-delivery/registry/releases/download/v0.8.0/modelctl_0.8.0_darwin_arm64.tar.gz"
      sha256 "1e9be0378e5a9d8fe3964e7693a898f51fa7dbe6e90b5f0fb435db67b17259b3"
    end
    on_intel do
      url "https://github.com/model-delivery/registry/releases/download/v0.8.0/modelctl_0.8.0_darwin_amd64.tar.gz"
      sha256 "17649cc737f231fd62f49c090e286ad9dd535cd52633af0ac290a8241593a97c"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/model-delivery/registry/releases/download/v0.8.0/modelctl_0.8.0_linux_arm64.tar.gz"
      sha256 "7ab416a6d5077e016fad5f700ce9b290e097d749e6098da622f699087f2d4631"
    end
    on_intel do
      url "https://github.com/model-delivery/registry/releases/download/v0.8.0/modelctl_0.8.0_linux_amd64.tar.gz"
      sha256 "e6d2a960e16ef69359a5b4f9d5ee0f5601d0cc40b41258eeb3b6ece6cd99fd37"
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
