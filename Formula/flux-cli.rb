class FluxCli < Formula
  desc "Native Flutter package manager and script runner"
  homepage "https://github.com/lynicis/flux"
  version "0.1.2"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/lynicis/flux/releases/download/v0.1.2/flux-0.1.2-aarch64-apple-darwin.tar.gz"
      sha256 "9b5e010baa147757daca61c0b96be486a0ffda8ff5144ea35554b3c25ee80e0a"
    else
      url "https://github.com/lynicis/flux/releases/download/v0.1.2/flux-0.1.2-x86_64-apple-darwin.tar.gz"
      sha256 "ee9da2c03bac8e04501e6f8ac32790c63c3a80e24bfaa3dc829bd0e5fa11bf62"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/lynicis/flux/releases/download/v0.1.2/flux-0.1.2-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "b4b741a9a82370b1b9c339a7a5a525fad99ef6f1d2c36ad7adf73b3d47b6f8d7"
    else
      url "https://github.com/lynicis/flux/releases/download/v0.1.2/flux-0.1.2-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "910a76302d2eb2426befc105e0c26d22c4ecf6bea3bdee79741fda69ba7f0f06"
    end
  end

  def install
    bin.install "flux"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/flux --version")
  end
end
