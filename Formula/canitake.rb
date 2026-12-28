class Canitake < Formula
  desc "See whether you can take a name, at many places at once"
  homepage "https://canitake.dev"
  version "0.1.0"

  on_macos do
    on_arm do
      url "https://github.com/fuyutarow/homebrew-tap/releases/download/canitake-0.1.0/canitake-0.1.0-darwin-arm64.tar.gz"
      sha256 "ee5fb91223c3ebabf34b77818a0209872ab8e9014435078213a393d971dfa4a3"
    end
    on_intel do
      url "https://github.com/fuyutarow/homebrew-tap/releases/download/canitake-0.1.0/canitake-0.1.0-darwin-x64.tar.gz"
      sha256 "cdc988c3f6db3b311c5876238f088bd4f67c4a4f4dcdaaff5d8921b78f908136"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/fuyutarow/homebrew-tap/releases/download/canitake-0.1.0/canitake-0.1.0-linux-arm64.tar.gz"
      sha256 "c0c9a4a49fc61de3d992aacb84dc38da19aa28de866bf85553243a89537d252b"
    end
    on_intel do
      url "https://github.com/fuyutarow/homebrew-tap/releases/download/canitake-0.1.0/canitake-0.1.0-linux-x64.tar.gz"
      sha256 "e039032822b838c6cdce80a110664b944c715879fc98afcb5b750147851f94c5"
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
