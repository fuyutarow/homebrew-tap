class Agx < Formula
  version "11.9.1"
  desc "Agent task orchestration CLI"
  homepage "https://github.com/fuyutarow/agx"

  on_macos do
    on_arm do
      url "https://github.com/fuyutarow/agx/releases/download/v11.9.1/agx-11.9.1-darwin-arm64.tar.gz"
      sha256 "66f4843da31db06425fedb5ccdcbbf1122df6e73b1a6f7a806672b179a25f0a8"
    end
    on_intel do
      url "https://github.com/fuyutarow/agx/releases/download/v11.9.1/agx-11.9.1-darwin-x64.tar.gz"
      sha256 "f1165b416401798b990c4f4d60825960892acb51b851a874c6c7b2207168e18c"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/fuyutarow/agx/releases/download/v11.9.1/agx-11.9.1-linux-arm64.tar.gz"
      sha256 "4fe385c729b86e1209116afd564eee2e659e90c3816808c5a18e4f59a6878af6"
    end
    on_intel do
      url "https://github.com/fuyutarow/agx/releases/download/v11.9.1/agx-11.9.1-linux-x64.tar.gz"
      sha256 "86940048d9427e3d10e35d65684cf808c24bc047915093a8da900c33d08804f3"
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
