class FluxCli < Formula
  desc "Native Flutter package manager and script runner"
  homepage "https://github.com/lynicis/flux"
  version "0.1.1"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/lynicis/flux/releases/download/v0.1.1/flux-0.1.1-aarch64-apple-darwin.tar.gz"
      sha256 "7bbcc1b034a30db25c9ce188f9c7bdc22e0d34067daabfe1c0524327ca6666b8"
    else
      url "https://github.com/lynicis/flux/releases/download/v0.1.1/flux-0.1.1-x86_64-apple-darwin.tar.gz"
      sha256 "7ce2fe4cefe2f537ff01ddb3836129ccba4c7b9c91441a02fcb033640ec8ec3c"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/lynicis/flux/releases/download/v0.1.1/flux-0.1.1-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "5a891fba1ad9e56850c01707d1da077ab832e7ac15df7a63ea63c468ae6402fa"
    else
      url "https://github.com/lynicis/flux/releases/download/v0.1.1/flux-0.1.1-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "76470f0207adb2f80acde7e9c60d325f607a8469c899c6139bd970f7c113c6a0"
    end
  end

  def install
    bin.install "flux"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/flux --version")
  end
end
