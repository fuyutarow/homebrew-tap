class Agx < Formula
  version "11.8.0"
  desc "Agent task orchestration CLI"
  homepage "https://github.com/fuyutarow/agx"

  on_macos do
    on_arm do
      url "https://github.com/fuyutarow/agx/releases/download/v11.8.0/agx-11.8.0-darwin-arm64.tar.gz"
      sha256 "c5ef3c7075917afb919a7200ab08f035611f34e12211b8ff411c395d68cedcca"
    end
    on_intel do
      url "https://github.com/fuyutarow/agx/releases/download/v11.8.0/agx-11.8.0-darwin-x64.tar.gz"
      sha256 "1b6c76bcc1fed24836098ed49a89f22dd9e77395e7ad41ab05fb63336298fe57"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/fuyutarow/agx/releases/download/v11.8.0/agx-11.8.0-linux-arm64.tar.gz"
      sha256 "b402d565fb815eb9105effba1af4320cbe3439109e417482c071eacefd0fbb33"
    end
    on_intel do
      url "https://github.com/fuyutarow/agx/releases/download/v11.8.0/agx-11.8.0-linux-x64.tar.gz"
      sha256 "e2a11bfdf1bdf10a5111944915641d12873c46c0e65404cc08291f980ac3827c"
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
