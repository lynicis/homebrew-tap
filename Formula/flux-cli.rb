class FluxCli < Formula
  desc "Native Flutter package manager and script runner"
  homepage "https://github.com/lynicis/flux"
  version "0.1.8"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/lynicis/flux/releases/download/v0.1.8/flux-0.1.8-aarch64-apple-darwin.tar.gz"
      sha256 "dd8530f81149cb56d968063884dd5b60d4ee6560641b9b17547ec1e427cd13d2"
    else
      url "https://github.com/lynicis/flux/releases/download/v0.1.8/flux-0.1.8-x86_64-apple-darwin.tar.gz"
      sha256 "912507f89dfc8eae479a0da392e84e0d623fbf08369e9983c570f01d51b615f0"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/lynicis/flux/releases/download/v0.1.8/flux-0.1.8-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "bcb7f71aeafd61835b1cc79dc59402352a13c99bee99cd93394688069100cc9c"
    else
      url "https://github.com/lynicis/flux/releases/download/v0.1.8/flux-0.1.8-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "9282ee0a82357cf69ee65c5de64cab8a9fffd41c282be33b2a269880c1d467d2"
    end
  end

  def install
    bin.install "flux"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/flux --version")
  end
end
