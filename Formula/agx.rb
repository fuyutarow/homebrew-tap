class Agx < Formula
  version "11.13.0"
  desc "Agent task orchestration CLI"
  homepage "https://github.com/fuyutarow/agx"

  on_macos do
    on_arm do
      url "https://github.com/fuyutarow/agx/releases/download/v11.13.0/agx-11.13.0-darwin-arm64.tar.gz"
      sha256 "e2f63770e55b7921095561e2ecff8711f43274a48715f03f751c61d206546d14"
    end
    on_intel do
      url "https://github.com/fuyutarow/agx/releases/download/v11.13.0/agx-11.13.0-darwin-x64.tar.gz"
      sha256 "ef25e497e1ba1f583212929e52ae8202ab405f10395665262b746f8598d2ad35"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/fuyutarow/agx/releases/download/v11.13.0/agx-11.13.0-linux-arm64.tar.gz"
      sha256 "ed3859c1c7bdf20f412af864ba44a705622e179439ed9bc7c321afc3e69ed4f5"
    end
    on_intel do
      url "https://github.com/fuyutarow/agx/releases/download/v11.13.0/agx-11.13.0-linux-x64.tar.gz"
      sha256 "dbad710c668bc1a8e2f1c2dc9a9e772b0b2cd460299c73fbd0ab6453731b813a"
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
