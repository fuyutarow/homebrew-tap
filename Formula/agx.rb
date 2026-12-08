class Agx < Formula
  version "11.7.0"
  desc "Agent task orchestration CLI"
  homepage "https://github.com/fuyutarow/agx"

  on_macos do
    on_arm do
      url "https://github.com/fuyutarow/agx/releases/download/v11.7.0/agx-11.7.0-darwin-arm64.tar.gz"
      sha256 "8d425026fd1803c3cb76e09779dcb62d52e0342839366d23f8f3ef347f08e466"
    end
    on_intel do
      url "https://github.com/fuyutarow/agx/releases/download/v11.7.0/agx-11.7.0-darwin-x64.tar.gz"
      sha256 "96674b264cc6c3fd9817a4c318605d6ee890040f24efa8b4895c95e8a167b638"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/fuyutarow/agx/releases/download/v11.7.0/agx-11.7.0-linux-arm64.tar.gz"
      sha256 "59e55e0bf479384e82196b38117886246db253c466659b0a529967bd97110499"
    end
    on_intel do
      url "https://github.com/fuyutarow/agx/releases/download/v11.7.0/agx-11.7.0-linux-x64.tar.gz"
      sha256 "c00dd4a6219a579fe9a48baa6c28d9db34ba244240564ea60a6e71453454f3a8"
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
