class Canitake < Formula
  desc "See whether you can take a name, at many places at once"
  homepage "https://canitake.dev"
  version "0.202612.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/fuyutarow/homebrew-tap/releases/download/canitake-0.202612.1/canitake-0.202612.1-darwin-arm64.tar.gz"
      sha256 "52b124a70248cc4ff43ba3d3e49b3a386b6836ee1a7011bd74cfea52f10da59e"
    end
    on_intel do
      url "https://github.com/fuyutarow/homebrew-tap/releases/download/canitake-0.202612.1/canitake-0.202612.1-darwin-x64.tar.gz"
      sha256 "168d9ff0c4af456fa93640945b9eeec71ebbfa2edcec737744471613b674d226"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/fuyutarow/homebrew-tap/releases/download/canitake-0.202612.1/canitake-0.202612.1-linux-arm64.tar.gz"
      sha256 "0da58713779a593e4b2e6a43a1c3528d72671019bc01f715bf47c0bc5a371135"
    end
    on_intel do
      url "https://github.com/fuyutarow/homebrew-tap/releases/download/canitake-0.202612.1/canitake-0.202612.1-linux-x64.tar.gz"
      sha256 "7afb27ab1b650a45771a70b4899e45a7864913aa3d2e07b11c275120d24da864"
    end
  end

  def install
    bin.install "canitake"
    prefix.install "THIRD-PARTY.txt"
  end

  test do
    assert_equal "canitake #{version}", shell_output("#{bin}/canitake --version").strip
  end
end
