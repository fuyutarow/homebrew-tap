class Agx < Formula
  version "11.8.3"
  desc "Agent task orchestration CLI"
  homepage "https://github.com/fuyutarow/agx"

  on_macos do
    on_arm do
      url "https://github.com/fuyutarow/agx/releases/download/v11.8.3/agx-11.8.3-darwin-arm64.tar.gz"
      sha256 "32eec4258176c9e212e0039b614096df9cdb8ef5576579c27013e475a4d73a4d"
    end
    on_intel do
      url "https://github.com/fuyutarow/agx/releases/download/v11.8.3/agx-11.8.3-darwin-x64.tar.gz"
      sha256 "a1803b4ce3f90bc7b4d215efa5e7d0485afc96465b0e52b7c49fa7692724d04e"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/fuyutarow/agx/releases/download/v11.8.3/agx-11.8.3-linux-arm64.tar.gz"
      sha256 "629c121c3a183cce623d70a11712e75c8e3e76c8f72e6a3177f5fc21981f825b"
    end
    on_intel do
      url "https://github.com/fuyutarow/agx/releases/download/v11.8.3/agx-11.8.3-linux-x64.tar.gz"
      sha256 "2092a1de78a19b448174de5c73fab1f51a509cc913abe9ebc84958bda851a929"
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
