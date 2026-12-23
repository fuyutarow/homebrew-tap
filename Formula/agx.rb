class Agx < Formula
  version "11.9.0"
  desc "Agent task orchestration CLI"
  homepage "https://github.com/fuyutarow/agx"

  on_macos do
    on_arm do
      url "https://github.com/fuyutarow/agx/releases/download/v11.9.0/agx-11.9.0-darwin-arm64.tar.gz"
      sha256 "58fed0ca88cabb46a2113297f01c05030907d1bfb1b44f144d4ff9e0e807f7e3"
    end
    on_intel do
      url "https://github.com/fuyutarow/agx/releases/download/v11.9.0/agx-11.9.0-darwin-x64.tar.gz"
      sha256 "26469f5b5ebd177c046e9fc4a16d7eb6342c1d915938273c1d94c5a3c5c426d2"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/fuyutarow/agx/releases/download/v11.9.0/agx-11.9.0-linux-arm64.tar.gz"
      sha256 "155dd2e001dcd8a0ef5495cfa5528bc66409fe0fd083aa252bedddb998620979"
    end
    on_intel do
      url "https://github.com/fuyutarow/agx/releases/download/v11.9.0/agx-11.9.0-linux-x64.tar.gz"
      sha256 "b7dc3c8fd12b4b1539f066ecef1ccd0a00134491de171cf3758b406fb0446eac"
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
