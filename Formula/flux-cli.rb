class FluxCli < Formula
  desc "Native Flutter package manager and script runner"
  homepage "https://github.com/lynicis/flux"
  version "0.1.4"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/lynicis/flux/releases/download/v0.1.4/flux-0.1.4-aarch64-apple-darwin.tar.gz"
      sha256 "c545eb668da48a5405ae39f83c119018ac4e97424f878962d8964afd226b3e68"
    else
      url "https://github.com/lynicis/flux/releases/download/v0.1.4/flux-0.1.4-x86_64-apple-darwin.tar.gz"
      sha256 "0f1aecd16829cf90172663465dcbda2b99eee2065f05f7a1dfe96e82a9b784bd"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/lynicis/flux/releases/download/v0.1.4/flux-0.1.4-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "f41baf59878f9f35d6b3b36f1f9a1522de058989908fed8f05f1c1fb53c4075b"
    else
      url "https://github.com/lynicis/flux/releases/download/v0.1.4/flux-0.1.4-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "263f095718043c56d558f3d62a87577d55c5f52d98d3419acbf66bf225cc934e"
    end
  end

  def install
    bin.install "flux"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/flux --version")
  end
end
