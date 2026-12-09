class FluxCli < Formula
  desc "Native Flutter package manager and script runner"
  homepage "https://github.com/lynicis/flux"
  version "0.1.4"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/lynicis/flux/releases/download/v0.1.4/flux-0.1.4-aarch64-apple-darwin.tar.gz"
      sha256 "1f0b45f14f24a5a567e9ca7f3354cc6e8faaf28a2fd3cf54765dcb679e2c3326"
    else
      url "https://github.com/lynicis/flux/releases/download/v0.1.4/flux-0.1.4-x86_64-apple-darwin.tar.gz"
      sha256 "395752208d340abe414920b24abca4f218b6749938351d7d856368771ab7652d"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/lynicis/flux/releases/download/v0.1.4/flux-0.1.4-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "19036f921fb7177a59185309046b0a99f124fbae1659208f3ce5c08b77ad875e"
    else
      url "https://github.com/lynicis/flux/releases/download/v0.1.4/flux-0.1.4-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "02e0778f8b71228e5857d40ca54d831d026bf8251cbb2c18b6babafab157d8b4"
    end
  end

  def install
    bin.install "flux"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/flux --version")
  end
end
