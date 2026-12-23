class Agx < Formula
  version "11.9.2"
  desc "Agent task orchestration CLI"
  homepage "https://github.com/fuyutarow/agx"

  on_macos do
    on_arm do
      url "https://github.com/fuyutarow/agx/releases/download/v11.9.2/agx-11.9.2-darwin-arm64.tar.gz"
      sha256 "e2ce64cd89e3266b24a94d859066544591ed7deb5fdfbd777c71d015addb8047"
    end
    on_intel do
      url "https://github.com/fuyutarow/agx/releases/download/v11.9.2/agx-11.9.2-darwin-x64.tar.gz"
      sha256 "1e5c8a6a77e2fbeacbebb893097dc565cc2b962c985f3531187c4596811938d9"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/fuyutarow/agx/releases/download/v11.9.2/agx-11.9.2-linux-arm64.tar.gz"
      sha256 "fe205d10c3be909776365cc336c67d502a40d05f0be1dde6d23f4fd2b22e38b4"
    end
    on_intel do
      url "https://github.com/fuyutarow/agx/releases/download/v11.9.2/agx-11.9.2-linux-x64.tar.gz"
      sha256 "ef5fc6d619aaf3b91ff0e5841d064cccbb97395fdcc868a93400239720e9d3dc"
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
