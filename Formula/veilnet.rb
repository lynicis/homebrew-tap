class Veilnet < Formula
  desc "Experimental macOS WireGuard client"
  homepage "https://github.com/lynicis/veilnet"
  version "0.1.1"
  license "MIT"
  url "https://github.com/lynicis/veilnet/releases/download/v0.1.1/veilnet-0.1.1-macos-arm64.tar.gz"
  sha256 "f842239226c10d694f0cc1279e5adb14c4c58bc6a8760f01b20c7b0acaf17f5e"

  depends_on :macos
  depends_on arch: :arm64

  def install
    bin.install "veilnet"
  end

  def caveats
    <<~EOS
      Experimental preview. Not for production. macOS arm64 only.
      One peer and an IPv4 split tunnel. DNS, kill switch, and IPv6 are rejected.
    EOS
  end

  test do
    assert_match "Veilnet", shell_output("#{bin}/veilnet --help")
  end
end
