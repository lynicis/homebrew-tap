class FluxCli < Formula
  desc "Native Flutter package manager and script runner"
  homepage "https://github.com/lynicis/flux"
  version "0.1.6"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/lynicis/flux/releases/download/v0.1.6/flux-0.1.6-aarch64-apple-darwin.tar.gz"
      sha256 "86dfbac42578d27f68794b3882a20f3e4e853841caaf2fd22cc871b363ed3f0e"
    else
      url "https://github.com/lynicis/flux/releases/download/v0.1.6/flux-0.1.6-x86_64-apple-darwin.tar.gz"
      sha256 "05b5b62888159d8a8a40f905c0c67410c111c29395b1dec92de17ab066369c3e"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/lynicis/flux/releases/download/v0.1.6/flux-0.1.6-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "57c27ad74376ffd840a8f7a88b5afe749d6d80b3d1f1076a75673289e8c6ea36"
    else
      url "https://github.com/lynicis/flux/releases/download/v0.1.6/flux-0.1.6-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "130cc8859f39682f608d364f73b240871537c3bc0dd99ddb3a745cbd27781bcb"
    end
  end

  def install
    bin.install "flux"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/flux --version")
  end
end
