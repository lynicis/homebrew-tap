class FluxCli < Formula
  desc "Native Flutter package manager and script runner"
  homepage "https://github.com/lynicis/flux"
  version "0.1.7"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/lynicis/flux/releases/download/v0.1.7/flux-0.1.7-aarch64-apple-darwin.tar.gz"
      sha256 "2b1aff6c78c8b5c6992b5509671ff9e8cde0c6f5893fa35c9be630424a222675"
    else
      url "https://github.com/lynicis/flux/releases/download/v0.1.7/flux-0.1.7-x86_64-apple-darwin.tar.gz"
      sha256 "3c95af6760bfa0b7bf61d4128f8790f7b3e044ec0bb5453df0207d07733cdd26"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/lynicis/flux/releases/download/v0.1.7/flux-0.1.7-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "965b178393c14a4d8e97e008b9e42494d0e34df1606c2af7dd8b7a79cbc11330"
    else
      url "https://github.com/lynicis/flux/releases/download/v0.1.7/flux-0.1.7-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "8cd2a7662cc523e6ebadcc8031fd0273f13628670172b6eb7ce10cf7cfb5a6d0"
    end
  end

  def install
    bin.install "flux"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/flux --version")
  end
end
