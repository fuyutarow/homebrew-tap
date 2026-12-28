class Canitake < Formula
  desc "See whether you can take a name, at many places at once"
  homepage "https://canitake.dev"
  version "0.202612.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/fuyutarow/homebrew-tap/releases/download/canitake-0.202612.0/canitake-0.202612.0-darwin-arm64.tar.gz"
      sha256 "2dd02f88a287108aa40a2dfc4b0e0f673f0911b9bad9d72ff75625c98613acbb"
    end
    on_intel do
      url "https://github.com/fuyutarow/homebrew-tap/releases/download/canitake-0.202612.0/canitake-0.202612.0-darwin-x64.tar.gz"
      sha256 "a3ef18f8995e2dd80011926173a8ebc29625837ff26cda6c7141944ed00452ae"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/fuyutarow/homebrew-tap/releases/download/canitake-0.202612.0/canitake-0.202612.0-linux-arm64.tar.gz"
      sha256 "687b1e72f15dc3480ddfe41d27ea8817f8b6afa8485358dad2972b70cd303df7"
    end
    on_intel do
      url "https://github.com/fuyutarow/homebrew-tap/releases/download/canitake-0.202612.0/canitake-0.202612.0-linux-x64.tar.gz"
      sha256 "da9a7dca285a8e6626d1dcefff76baaa0b3356e29bf861adbf7899e6e5d0b2b2"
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
