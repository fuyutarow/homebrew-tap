class Agx < Formula
  version "11.6.0"
  desc "Agent task orchestration CLI"
  homepage "https://github.com/fuyutarow/agx"

  on_macos do
    on_arm do
      url "https://github.com/fuyutarow/agx/releases/download/v11.6.0/agx-11.6.0-darwin-arm64.tar.gz"
      sha256 "c96731798da801e93b07116626fa831f3013eaafaf8a2cf2409edd17e03ef9e3"
    end
    on_intel do
      url "https://github.com/fuyutarow/agx/releases/download/v11.6.0/agx-11.6.0-darwin-x64.tar.gz"
      sha256 "17c860bf85a371f27157d286d4534d893946d70054e65d8c7d1f26ec0e5b9a06"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/fuyutarow/agx/releases/download/v11.6.0/agx-11.6.0-linux-arm64.tar.gz"
      sha256 "1985bdb01d36338707800b1e749b31b04de6c5eee349358f7f171a9fff6a92ab"
    end
    on_intel do
      url "https://github.com/fuyutarow/agx/releases/download/v11.6.0/agx-11.6.0-linux-x64.tar.gz"
      sha256 "83b81f098459d1827c0e30229cf2b878f28a3a2484477d70b8cae3a73357d394"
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
