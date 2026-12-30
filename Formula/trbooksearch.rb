class Trbooksearch < Formula
  desc "Search and compare Turkish book listings from the terminal"
  homepage "https://github.com/lynicis/trbooksearch"
  version "2.1.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/lynicis/trbooksearch/releases/download/v2.1.0/trbooksearch_2.1.0_darwin_arm64.tar.gz"
      sha256 "987b26b1996fde13ccf263eece6a59ada5c6fc30ce10190edd8ce458fdd714dc"
    end
    on_intel do
      url "https://github.com/lynicis/trbooksearch/releases/download/v2.1.0/trbooksearch_2.1.0_darwin_amd64.tar.gz"
      sha256 "28cdac938c2f18f04dfafa825bc7ba3d25ccba254e6f8ff13eba6b8b65ddee8e"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/lynicis/trbooksearch/releases/download/v2.1.0/trbooksearch_2.1.0_linux_arm64.tar.gz"
      sha256 "9ebf3feff7bd4c11deee48ee747634dcd707050b14107d92083d957785fe3174"
    end
    on_intel do
      url "https://github.com/lynicis/trbooksearch/releases/download/v2.1.0/trbooksearch_2.1.0_linux_amd64.tar.gz"
      sha256 "068f7b6dd013aebf0d2bb341c07fb155ccd9f8958072edc7edb81d27ef2b37f4"
    end
  end

  def install
    bin.install "trbooksearch"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/trbooksearch version")
  end
end
