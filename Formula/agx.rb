class Agx < Formula
  version "11.10.0"
  desc "Agent task orchestration CLI"
  homepage "https://github.com/fuyutarow/agx"

  on_macos do
    on_arm do
      url "https://github.com/fuyutarow/agx/releases/download/v11.10.0/agx-11.10.0-darwin-arm64.tar.gz"
      sha256 "a515098a58c78cba07ab1abd705b013ecb4c802695af324bb2421e6d2a4211c4"
    end
    on_intel do
      url "https://github.com/fuyutarow/agx/releases/download/v11.10.0/agx-11.10.0-darwin-x64.tar.gz"
      sha256 "8f41ae33fc656ee83c6cc4f9af7b32f665ff42dc34a9e943ae5c830bc007b051"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/fuyutarow/agx/releases/download/v11.10.0/agx-11.10.0-linux-arm64.tar.gz"
      sha256 "0a5a491d3bd51d8a86d2a3289af031300072b21a89de630c4b399f2ca2cd9af4"
    end
    on_intel do
      url "https://github.com/fuyutarow/agx/releases/download/v11.10.0/agx-11.10.0-linux-x64.tar.gz"
      sha256 "0a805d94a783d939e61b66b6cfa01cf82125e5e92c2c545862d329e0d6a5ad0f"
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
