class Agx < Formula
  version "11.12.1"
  desc "Agent task orchestration CLI"
  homepage "https://github.com/fuyutarow/agx"

  on_macos do
    on_arm do
      url "https://github.com/fuyutarow/agx/releases/download/v11.12.1/agx-11.12.1-darwin-arm64.tar.gz"
      sha256 "dbf727b0026180add512cbfd72b16e4bc09b26d5221d9d3cd18c516e5204f10d"
    end
    on_intel do
      url "https://github.com/fuyutarow/agx/releases/download/v11.12.1/agx-11.12.1-darwin-x64.tar.gz"
      sha256 "4b100143a7a9c668a8a2025cb98abe1a6fa38c61c7c3e6a179351b916b1d2ea1"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/fuyutarow/agx/releases/download/v11.12.1/agx-11.12.1-linux-arm64.tar.gz"
      sha256 "125c15cea19f39791fe106be3edaffacbf473659972c7b7e35043041ba964e27"
    end
    on_intel do
      url "https://github.com/fuyutarow/agx/releases/download/v11.12.1/agx-11.12.1-linux-x64.tar.gz"
      sha256 "a90e079b0eab2898a0c36aa882761803385639daafae18677d73e51466b51a54"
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
