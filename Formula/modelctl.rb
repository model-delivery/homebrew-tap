# Written by scripts/update.sh from the release's checksums.txt. Do not edit
# by hand: change the script, then run it.
class Modelctl < Formula
  desc "Self-hosted registry and Hugging Face mirror for AI models and datasets"
  homepage "https://model.delivery"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/model-delivery/registry/releases/download/v0.6.0/modelctl_0.6.0_darwin_arm64.tar.gz"
      sha256 "e8dd7e7cfec9c8ad3f17683555dbe5288acc802ded97da76f7e3feb26a7f59a9"
    end
    on_intel do
      url "https://github.com/model-delivery/registry/releases/download/v0.6.0/modelctl_0.6.0_darwin_amd64.tar.gz"
      sha256 "ca3edb056ab57e137c5a70730586f051bb8d863d430c6df40b4ea4089484bfc7"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/model-delivery/registry/releases/download/v0.6.0/modelctl_0.6.0_linux_arm64.tar.gz"
      sha256 "df29903c65c5e2319a26f173655519825a88e64b1d615f741dd0df0b1f5602b1"
    end
    on_intel do
      url "https://github.com/model-delivery/registry/releases/download/v0.6.0/modelctl_0.6.0_linux_amd64.tar.gz"
      sha256 "5b570f70761b9581d8ca972dc0ff91c4f34e62c30df0ca0b75ad04d48e0b0c8d"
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
