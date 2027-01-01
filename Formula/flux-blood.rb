class FluxBlood < Formula
  desc "Package manager and test runner for Flutter and Dart written in Blood"
  homepage "https://github.com/lynicis/flux-blood"
  version "0.3.0"
  license "MIT"

  on_macos do
    depends_on arch: :arm64
    url "https://github.com/lynicis/flux-blood/releases/download/v#{version}/flux-v#{version}-macos-arm64.tar.gz"
    sha256 "7df40c9ed12aa7aac62c90862223a29263f380d893217b91d2bcc311519f78b5"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/lynicis/flux-blood/releases/download/v#{version}/flux-v#{version}-linux-arm64.tar.gz"
      sha256 "18c28ecfe6f33d8bf9bfeb7bad121e9e769c52da9597fc76928144aaf0cf6a44"
    else
      url "https://github.com/lynicis/flux-blood/releases/download/v#{version}/flux-v#{version}-linux-x86_64.tar.gz"
      sha256 "a57636d90ac44c310190d78647beaa088993ddab8302402428b0df89f4ef3278"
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
