class FluxCli < Formula
  desc "Native Flutter package manager and script runner"
  homepage "https://github.com/lynicis/flux"
  version "0.1.3"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/lynicis/flux/releases/download/v0.1.3/flux-0.1.3-aarch64-apple-darwin.tar.gz"
      sha256 "28c946d33568f2fcd30314563bff8086625c37ea20d86df94251b2a68c483645"
    else
      url "https://github.com/lynicis/flux/releases/download/v0.1.3/flux-0.1.3-x86_64-apple-darwin.tar.gz"
      sha256 "8a846826bb7e2a84bc3274ff5b4b24a1794a7808e41ccc6f8839f956d5465bc6"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/lynicis/flux/releases/download/v0.1.3/flux-0.1.3-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "7c2bbedb0767f7f6dd61e65573ab95e5abd6570181be365c966c8bf0aac3aa74"
    else
      url "https://github.com/lynicis/flux/releases/download/v0.1.3/flux-0.1.3-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "926925729168ff5df1c86fc0671a283207838eb6ab349dc53ba1bba54b848ea1"
    end
  end

  def install
    bin.install "flux"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/flux --version")
  end
end
