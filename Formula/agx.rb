class Agx < Formula
  version "11.8.2"
  desc "Agent task orchestration CLI"
  homepage "https://github.com/fuyutarow/agx"

  on_macos do
    on_arm do
      url "https://github.com/fuyutarow/agx/releases/download/v11.8.2/agx-11.8.2-darwin-arm64.tar.gz"
      sha256 "2f6239feee343012d49664f856198e0a4f07c4db572760bd48527c370495e979"
    end
    on_intel do
      url "https://github.com/fuyutarow/agx/releases/download/v11.8.2/agx-11.8.2-darwin-x64.tar.gz"
      sha256 "bc962e1fd16c4b3faf4c27ed3c40c5fd2e918e5a31dfefe955dc4b2a9e071599"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/fuyutarow/agx/releases/download/v11.8.2/agx-11.8.2-linux-arm64.tar.gz"
      sha256 "f5313fda2e8d5bd35f660d883306aa2ff72d0b4621a453043c762fbc9c392be5"
    end
    on_intel do
      url "https://github.com/fuyutarow/agx/releases/download/v11.8.2/agx-11.8.2-linux-x64.tar.gz"
      sha256 "851daf3a187681f657f5d1879c4d0a983dc74bbe67b314daefda7d5feda0bcde"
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
