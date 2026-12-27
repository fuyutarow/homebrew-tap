class Agx < Formula
  version "11.14.0"
  desc "Agent task orchestration CLI"
  homepage "https://github.com/fuyutarow/agx"

  on_macos do
    on_arm do
      url "https://github.com/fuyutarow/agx/releases/download/v11.14.0/agx-11.14.0-darwin-arm64.tar.gz"
      sha256 "e6afa4f6afc1066ab408ba445987fbea021e745f5f194fb59de367321eaa8e9c"
    end
    on_intel do
      url "https://github.com/fuyutarow/agx/releases/download/v11.14.0/agx-11.14.0-darwin-x64.tar.gz"
      sha256 "16f0e70222fdd4d7312b827268392b5cba468d5219815c5f205014959e2e9495"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/fuyutarow/agx/releases/download/v11.14.0/agx-11.14.0-linux-arm64.tar.gz"
      sha256 "3b359cd546024d638c458a4f6027192ca41edc53a9aebad15171e240e7e6be5f"
    end
    on_intel do
      url "https://github.com/fuyutarow/agx/releases/download/v11.14.0/agx-11.14.0-linux-x64.tar.gz"
      sha256 "4ed4e7b32c4579af7b3ae23f64746cf04dd7a3c7d9e2c1eb4e47294bc6002aad"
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
