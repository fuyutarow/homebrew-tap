class Agx < Formula
  version "11.9.3"
  desc "Agent task orchestration CLI"
  homepage "https://github.com/fuyutarow/agx"

  on_macos do
    on_arm do
      url "https://github.com/fuyutarow/agx/releases/download/v11.9.3/agx-11.9.3-darwin-arm64.tar.gz"
      sha256 "380f2d005c2441a6543e3f0be71b5348a97f90082b5f6ca2f0f5ca929b773115"
    end
    on_intel do
      url "https://github.com/fuyutarow/agx/releases/download/v11.9.3/agx-11.9.3-darwin-x64.tar.gz"
      sha256 "6fb6244466a4699684fe029397d368d5b6ca6b3bfc64bd8b5ca4d8d0c652fcc1"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/fuyutarow/agx/releases/download/v11.9.3/agx-11.9.3-linux-arm64.tar.gz"
      sha256 "567ab4d07ea20621d4871eb493de56a775d1580662ed39404e9988eadcb60741"
    end
    on_intel do
      url "https://github.com/fuyutarow/agx/releases/download/v11.9.3/agx-11.9.3-linux-x64.tar.gz"
      sha256 "31d0f0f0b913c425bd6c93a0cf57d2db93beee979b79a97cb6141c0f628e439c"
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
