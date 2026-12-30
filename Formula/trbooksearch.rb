class Trbooksearch < Formula
  desc "Search and compare Turkish book listings from the terminal"
  homepage "https://github.com/lynicis/trbooksearch"
  version "2.0.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/lynicis/trbooksearch/releases/download/v2.0.1/trbooksearch_2.0.1_darwin_arm64.tar.gz"
      sha256 "72440fc98acee0963526b45bbc48e47dc9e5e8ad26ecbcf87f0e9a0fb6f2df12"
    end
    on_intel do
      url "https://github.com/lynicis/trbooksearch/releases/download/v2.0.1/trbooksearch_2.0.1_darwin_amd64.tar.gz"
      sha256 "2a4cbb22efd225e53ff433fcb55c971c9723515d1d5aed50b5748b8ee250cecc"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/lynicis/trbooksearch/releases/download/v2.0.1/trbooksearch_2.0.1_linux_arm64.tar.gz"
      sha256 "0d31d5a99658fd4d375503b1a0131d60effcab7eed7f5a1a7f9289acfd127e54"
    end
    on_intel do
      url "https://github.com/lynicis/trbooksearch/releases/download/v2.0.1/trbooksearch_2.0.1_linux_amd64.tar.gz"
      sha256 "0c8c45bca664963b8c8db374158fce0013a7939717df1d2b0895c65d81aa1065"
    end
  end

  def install
    bin.install "trbooksearch"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/trbooksearch version")
  end
end
