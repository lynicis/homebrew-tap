class FluxCli < Formula
  desc "Native Flutter package manager and script runner"
  homepage "https://github.com/lynicis/flux"
  version "0.2.1"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/lynicis/flux/releases/download/v0.2.1/flux-0.2.1-aarch64-apple-darwin.tar.gz"
      sha256 "5ac686e7c660f7408271dbe1d8ed7161c98e4f758fdb7d9254d1305269b86d88"
    else
      url "https://github.com/lynicis/flux/releases/download/v0.2.1/flux-0.2.1-x86_64-apple-darwin.tar.gz"
      sha256 "1bdc582f958615862ad3d59d4a19b0a3349124a51d3aa0cc442025071199bd63"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/lynicis/flux/releases/download/v0.2.1/flux-0.2.1-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "62132d2ceb8bb8d4d68c99e400d18bb82f4ac46ba975d98b1d377471eb1a4d09"
    else
      url "https://github.com/lynicis/flux/releases/download/v0.2.1/flux-0.2.1-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "ad4c7f2c765eb1998dab8bd0f8f1c521bb4dc5d9f2b45b36011df3bf3f3a6b0f"
    end
  end

  def install
    bin.install "flux"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/flux --version")
  end
end
