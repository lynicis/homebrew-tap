class Trbooksearch < Formula
  desc "Search and compare Turkish book listings from the terminal"
  homepage "https://github.com/lynicis/trbooksearch"
  version "2.0.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/lynicis/trbooksearch/releases/download/v2.0.0/trbooksearch_2.0.0_darwin_arm64.tar.gz"
      sha256 "fef0792aa4210f53b830ff637ebddef439ac0bbc1ee2f623b5c992b39b628d6d"
    end
    on_intel do
      url "https://github.com/lynicis/trbooksearch/releases/download/v2.0.0/trbooksearch_2.0.0_darwin_amd64.tar.gz"
      sha256 "cc5958be5d86ddb05539d7bfff30bafe4e2c20182efec52066ec40e7bb82d0f1"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/lynicis/trbooksearch/releases/download/v2.0.0/trbooksearch_2.0.0_linux_arm64.tar.gz"
      sha256 "6dc59e96cc484cc7596ae24880e75c85c955e76857210dc33f8365ccb4730805"
    end
    on_intel do
      url "https://github.com/lynicis/trbooksearch/releases/download/v2.0.0/trbooksearch_2.0.0_linux_amd64.tar.gz"
      sha256 "84c09ce45408921262e1c6c57c2189f03f32db4e0ea867d737dd8e6b27750b3d"
    end
  end

  def install
    bin.install "trbooksearch"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/trbooksearch version")
  end
end
