class Agx < Formula
  version "11.12.0"
  desc "Agent task orchestration CLI"
  homepage "https://github.com/fuyutarow/agx"

  on_macos do
    on_arm do
      url "https://github.com/fuyutarow/agx/releases/download/v11.12.0/agx-11.12.0-darwin-arm64.tar.gz"
      sha256 "71714405fa448285661f2e2a0bbdf11edfb8be003c5f4fa0a455797373dc6682"
    end
    on_intel do
      url "https://github.com/fuyutarow/agx/releases/download/v11.12.0/agx-11.12.0-darwin-x64.tar.gz"
      sha256 "3646b319e94399a0a3ffad4eb9f9a53e7887ed6e3997e0b7255330128de1bc79"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/fuyutarow/agx/releases/download/v11.12.0/agx-11.12.0-linux-arm64.tar.gz"
      sha256 "5a716f97abef42d77a01e91ff0c1f2e739dec47b326038d91a73b8f4d6ac7522"
    end
    on_intel do
      url "https://github.com/fuyutarow/agx/releases/download/v11.12.0/agx-11.12.0-linux-x64.tar.gz"
      sha256 "fc6090db274f3160772430804510c4fe31d2026f94bdb8e1b31e15187edce43e"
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
