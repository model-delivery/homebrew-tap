# Written by scripts/update.sh from the release's checksums.txt. Do not edit
# by hand: change the script, then run it.
class Modelctl < Formula
  desc "Self-hosted registry and Hugging Face mirror for AI models and datasets"
  homepage "https://model.delivery"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/model-delivery/registry/releases/download/v0.6.1/modelctl_0.6.1_darwin_arm64.tar.gz"
      sha256 "e4c62b96561df4d5ff1db68a74009cac5bc135cd4bc0380a23406719ea293230"
    end
    on_intel do
      url "https://github.com/model-delivery/registry/releases/download/v0.6.1/modelctl_0.6.1_darwin_amd64.tar.gz"
      sha256 "4bd12b4968ff61ca2802c6a620cbf8cb5afe66f84476a531060490e54a34c4fd"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/model-delivery/registry/releases/download/v0.6.1/modelctl_0.6.1_linux_arm64.tar.gz"
      sha256 "1c31fc4bc3afff51dab6cf650088e1f59b41c48f08b079cdcd9bbed4b71e1d31"
    end
    on_intel do
      url "https://github.com/model-delivery/registry/releases/download/v0.6.1/modelctl_0.6.1_linux_amd64.tar.gz"
      sha256 "9d49382c1c0de6b3eae934a3742e34f920bf9f6d9a3bcb47b4977c0b76e0b96c"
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
