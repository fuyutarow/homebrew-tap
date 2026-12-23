class Agx < Formula
  version "11.8.1"
  desc "Agent task orchestration CLI"
  homepage "https://github.com/fuyutarow/agx"

  on_macos do
    on_arm do
      url "https://github.com/fuyutarow/agx/releases/download/v11.8.1/agx-11.8.1-darwin-arm64.tar.gz"
      sha256 "168acd79b5e84f1a79005bead62b2eb7639ff7ab5b8cb7ca5a8d842bec6210e3"
    end
    on_intel do
      url "https://github.com/fuyutarow/agx/releases/download/v11.8.1/agx-11.8.1-darwin-x64.tar.gz"
      sha256 "f41900f785dd2b03f0f07b03e97d8b42e9297e37302ccab7829654446f98d264"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/fuyutarow/agx/releases/download/v11.8.1/agx-11.8.1-linux-arm64.tar.gz"
      sha256 "b1ca2978d7c837d873ca1059f8fcb7e5736f231f40495393899f54d149d9dbdf"
    end
    on_intel do
      url "https://github.com/fuyutarow/agx/releases/download/v11.8.1/agx-11.8.1-linux-x64.tar.gz"
      sha256 "e7d22d27d69b57bc2ac984ddd6ff911c3eba249c7d515cd503ddf71ce7f34656"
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
