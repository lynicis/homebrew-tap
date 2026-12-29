class FluxCli < Formula
  desc "Native Flutter package manager and script runner"
  homepage "https://github.com/lynicis/flux"
  version "0.3.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/lynicis/flux/releases/download/v0.3.0/flux-0.3.0-aarch64-apple-darwin.tar.gz"
      sha256 "26e08d90d76657e1a1ec61e82ee917383034f62eecdb81ef505bda616344a020"
    else
      url "https://github.com/lynicis/flux/releases/download/v0.3.0/flux-0.3.0-x86_64-apple-darwin.tar.gz"
      sha256 "9386b20e6089b245664abb6ae343be3856809579aa054ab19e679a5ed54516ae"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/lynicis/flux/releases/download/v0.3.0/flux-0.3.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "af8c3c962627efd0bab85a3498d7aba43ab0d0bf0a6d308b03daea30331d7ec8"
    else
      url "https://github.com/lynicis/flux/releases/download/v0.3.0/flux-0.3.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "34ada434a1481489f1290f0dbbfabf01e66d8df1139332ad7d51abd8bd70026d"
    end
  end

  def install
    bin.install "flux"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/flux --version")
  end
end
