class Canitake < Formula
  desc "See whether you can take a name, at many places at once"
  homepage "https://canitake.dev"
  version "0.2.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/fuyutarow/homebrew-tap/releases/download/canitake-0.2.0/canitake-0.2.0-darwin-arm64.tar.gz"
      sha256 "b5c7476aad2f975ccd13baa2c4c9485b34863d67553b4df03ee7fb9f1e8f7fbd"
    end
    on_intel do
      url "https://github.com/fuyutarow/homebrew-tap/releases/download/canitake-0.2.0/canitake-0.2.0-darwin-x64.tar.gz"
      sha256 "f1c0323fbcef6275de3d6c4810f4974a246188cfd4e844de65bc5f610d79fe54"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/fuyutarow/homebrew-tap/releases/download/canitake-0.2.0/canitake-0.2.0-linux-arm64.tar.gz"
      sha256 "7ba53da04cdbb2d9f1a5b85b88e954d5d02e5d38711d517d7c282cf3fe817904"
    end
    on_intel do
      url "https://github.com/fuyutarow/homebrew-tap/releases/download/canitake-0.2.0/canitake-0.2.0-linux-x64.tar.gz"
      sha256 "35201ba6f8ef2fbd189692cb91ec0175e32466370dae70e3664c01fa9893e81c"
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
