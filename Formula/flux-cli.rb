class FluxCli < Formula
  desc "Native Flutter package manager and script runner"
  homepage "https://github.com/lynicis/flux"
  version "0.2.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/lynicis/flux/releases/download/v0.2.0/flux-0.2.0-aarch64-apple-darwin.tar.gz"
      sha256 "2fa76a80db13a8cc0871f89497dd14ad5705eebb18026568c8cdc9ff4c48ca03"
    else
      url "https://github.com/lynicis/flux/releases/download/v0.2.0/flux-0.2.0-x86_64-apple-darwin.tar.gz"
      sha256 "3af1f33c72512cb6ca0e210deb64d6892af4d5d2aa17e328b1dc02dda870763f"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/lynicis/flux/releases/download/v0.2.0/flux-0.2.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "b67d86278505eca37f6baaf6e9aea2e82a8ef12d92a723d4a736b050c4052598"
    else
      url "https://github.com/lynicis/flux/releases/download/v0.2.0/flux-0.2.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "63ef1b2484832b6ddf1f05a00bcc0f59780cd4e228f97cd0ec3b4c13f8700ad5"
    end
  end

  def install
    bin.install "flux"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/flux --version")
  end
end
