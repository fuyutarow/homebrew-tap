class Agx < Formula
  version "11.15.0"
  desc "Agent task orchestration CLI"
  homepage "https://github.com/fuyutarow/agx"

  on_macos do
    on_arm do
      url "https://github.com/fuyutarow/agx/releases/download/v11.15.0/agx-11.15.0-darwin-arm64.tar.gz"
      sha256 "3ee252d8d4df535c444034b2d0f9bd0f6014ae0b4c676b75cd059f1b3aa395e8"
    end
    on_intel do
      url "https://github.com/fuyutarow/agx/releases/download/v11.15.0/agx-11.15.0-darwin-x64.tar.gz"
      sha256 "083377a1767c8b2d523a22c1c331c0e4fc4a9c252d7cf24c9d0eb5718a9a27fb"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/fuyutarow/agx/releases/download/v11.15.0/agx-11.15.0-linux-arm64.tar.gz"
      sha256 "9dc35237212d14faf9c12e3486072c897baf86b357d62dc3bb51ff54c9e9c68b"
    end
    on_intel do
      url "https://github.com/fuyutarow/agx/releases/download/v11.15.0/agx-11.15.0-linux-x64.tar.gz"
      sha256 "d2e477b6a822984d0e6dc63ff8c313b204dce26780923bda74b971b7df09f6bd"
    end
  end

  def install
    executables = Dir["*"].select { |path| File.file?(path) && File.executable?(path) }
    if executables.empty?
      executables = Dir["bin/*"].select { |path| File.file?(path) && File.executable?(path) }
    end
    raise "no executables found in archive" if executables.empty?

    bin.install executables.reject { |path| File.basename(path) == "xmsg" }
    bin.install_symlink "agx-msg" => "xmsg"
  end

  test do
    assert_equal "agx #{version}", shell_output("#{bin}/agx -V").strip
  end
end
