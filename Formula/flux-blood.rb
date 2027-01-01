class FluxBlood < Formula
  desc "Package manager and test runner for Flutter and Dart written in Blood"
  homepage "https://github.com/lynicis/flux-blood"
  version "0.3.1"
  license "MIT"

  on_macos do
    depends_on arch: :arm64
    url "https://github.com/lynicis/flux-blood/releases/download/v#{version}/flux-v#{version}-macos-arm64.tar.gz"
    sha256 "24043d080a9ad6b269a4feb5fbc5f0047ae1a14789bfdead71f5a45190c1ffb8"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/lynicis/flux-blood/releases/download/v#{version}/flux-v#{version}-linux-arm64.tar.gz"
      sha256 "ba7b140a269b394994a017601e9ebee2bb7840f2d74e2df45172c6618e348580"
    else
      url "https://github.com/lynicis/flux-blood/releases/download/v#{version}/flux-v#{version}-linux-x86_64.tar.gz"
      sha256 "301a5bb2dc45bb5ee7831beac9084f4361a73eb43217ad5f6aeaec6899a0831a"
    end
    depends_on "curl"
  end

  conflicts_with "flux-cli", "flux", because: "all install a flux executable"

  def install
    bin.install "flux"
  end

  test do
    assert_equal "flux #{version}", shell_output("#{bin}/flux --version").strip
  end
end
