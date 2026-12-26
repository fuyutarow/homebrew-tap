class Agx < Formula
  version "11.13.2"
  desc "Agent task orchestration CLI"
  homepage "https://github.com/fuyutarow/agx"

  on_macos do
    on_arm do
      url "https://github.com/fuyutarow/agx/releases/download/v11.13.2/agx-11.13.2-darwin-arm64.tar.gz"
      sha256 "b9cb1efa5bcbbab400c798b4f7ee8dff6837b93d3183f93ce38276362b8aeb36"
    end
    on_intel do
      url "https://github.com/fuyutarow/agx/releases/download/v11.13.2/agx-11.13.2-darwin-x64.tar.gz"
      sha256 "2785eecd8b79abfca7a1d303caf6a817481de9f93e9c5f23015a208ec55c04fe"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/fuyutarow/agx/releases/download/v11.13.2/agx-11.13.2-linux-arm64.tar.gz"
      sha256 "6a44672876ad99ec3aaadc852c1858b1d9e5b25aaef7fd2ac8ad533d09ffe815"
    end
    on_intel do
      url "https://github.com/fuyutarow/agx/releases/download/v11.13.2/agx-11.13.2-linux-x64.tar.gz"
      sha256 "10af076a62a5ce77baa867fd33b8cdbf877d04790facaed37b19b654e364b4bb"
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
