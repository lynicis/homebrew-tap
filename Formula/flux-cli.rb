class FluxCli < Formula
  desc "Native Flutter package manager and script runner"
  homepage "https://github.com/lynicis/flux"
  version "0.1.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/lynicis/flux/releases/download/v0.1.0/flux-0.1.0-aarch64-apple-darwin.tar.gz"
      sha256 "e213a2a9c0f07d54e1ba1c2a0400064f0e190b5362f25616009c2708cd288cac"
    else
      url "https://github.com/lynicis/flux/releases/download/v0.1.0/flux-0.1.0-x86_64-apple-darwin.tar.gz"
      sha256 "dfac2dbb994c23bd472ef3a0c563de9d524dba301a1d7319652581fc66627acb"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/lynicis/flux/releases/download/v0.1.0/flux-0.1.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "59dbd9ff5d62ce7ebf9644c7518e5df3a714fe5cafa6ede1c9e3ba46a221f5af"
    else
      url "https://github.com/lynicis/flux/releases/download/v0.1.0/flux-0.1.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "fac5d3efc5415e3f9b5c55d79f3f62fda329ddcfdde8c2a3a77c8694b3345744"
    end
  end

  def install
    bin.install "flux"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/flux --version")
  end
end
