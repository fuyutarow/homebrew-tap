class Agx < Formula
  version "11.11.1"
  desc "Agent task orchestration CLI"
  homepage "https://github.com/fuyutarow/agx"

  on_macos do
    on_arm do
      url "https://github.com/fuyutarow/agx/releases/download/v11.11.1/agx-11.11.1-darwin-arm64.tar.gz"
      sha256 "451e7e827f8f596e1f4f96fc49b91aea54cebd941f73faaadf5b0d5db5a93a89"
    end
    on_intel do
      url "https://github.com/fuyutarow/agx/releases/download/v11.11.1/agx-11.11.1-darwin-x64.tar.gz"
      sha256 "ff82dfb126d408a5b734938d51ceb968de7fed3142b638580d06cc39113bbf28"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/fuyutarow/agx/releases/download/v11.11.1/agx-11.11.1-linux-arm64.tar.gz"
      sha256 "c1a8fff72f4b282272527ef90608e3d4350c7b59837cf7537a7d0c3c0c36c8aa"
    end
    on_intel do
      url "https://github.com/fuyutarow/agx/releases/download/v11.11.1/agx-11.11.1-linux-x64.tar.gz"
      sha256 "f29367aab1344a5217271de59d603812775fa544962db662e477325a2e222181"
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
