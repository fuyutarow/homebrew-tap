class Agx < Formula
  version "11.11.0"
  desc "Agent task orchestration CLI"
  homepage "https://github.com/fuyutarow/agx"

  on_macos do
    on_arm do
      url "https://github.com/fuyutarow/agx/releases/download/v11.11.0/agx-11.11.0-darwin-arm64.tar.gz"
      sha256 "c5f392d1b479bc5c02ff4740670ee3bbe099460945e65b1c276bc1ae433010a6"
    end
    on_intel do
      url "https://github.com/fuyutarow/agx/releases/download/v11.11.0/agx-11.11.0-darwin-x64.tar.gz"
      sha256 "022a7b4ab9dbbcf8ec56923abc08b85b353203fbf592fa56e8456c541a48a541"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/fuyutarow/agx/releases/download/v11.11.0/agx-11.11.0-linux-arm64.tar.gz"
      sha256 "107df6dc6a8c99b2806c1dec14b406082fa6bc83a1ae57a22a6bf38744fdec7c"
    end
    on_intel do
      url "https://github.com/fuyutarow/agx/releases/download/v11.11.0/agx-11.11.0-linux-x64.tar.gz"
      sha256 "a8b23a75ae202802a2f7561d180a3fe86ca13b2788f8acc464ea4a4dd114651a"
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
