class Agx < Formula
  version "11.13.1"
  desc "Agent task orchestration CLI"
  homepage "https://github.com/fuyutarow/agx"

  on_macos do
    on_arm do
      url "https://github.com/fuyutarow/agx/releases/download/v11.13.1/agx-11.13.1-darwin-arm64.tar.gz"
      sha256 "b67e020de6e647c74a8f05212c28b9db060eaae71c0a23a4f32406135d0c1652"
    end
    on_intel do
      url "https://github.com/fuyutarow/agx/releases/download/v11.13.1/agx-11.13.1-darwin-x64.tar.gz"
      sha256 "6fb2a8ab6f8c5ecd3225ba77a896de74dc8f4ccb76bb25f42522dc815f5bc987"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/fuyutarow/agx/releases/download/v11.13.1/agx-11.13.1-linux-arm64.tar.gz"
      sha256 "8531fd6d1a68c46e4e0b47e342793af9f845d2b66e1276b7f7aedd44667807a6"
    end
    on_intel do
      url "https://github.com/fuyutarow/agx/releases/download/v11.13.1/agx-11.13.1-linux-x64.tar.gz"
      sha256 "dac4e860b0fff65aff48ed39dd5d21f16347bac42a7dc5c7b3c537d49722bbdb"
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
