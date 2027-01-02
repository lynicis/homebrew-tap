class Veilnet < Formula
  desc "Experimental macOS WireGuard client"
  homepage "https://github.com/lynicis/veilnet"
  version "0.1.0"
  license "MIT"
  url "https://github.com/lynicis/veilnet/releases/download/v0.1.0/veilnet-0.1.0-macos-arm64.tar.gz"
  sha256 "00f312bde2b65890a95dc9339259b7b0cb4484706e27995b5c4e9e64bdd7876a"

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
