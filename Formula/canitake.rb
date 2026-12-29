class Canitake < Formula
  desc "See whether you can take a name, at many places at once"
  homepage "https://canitake.dev"
  url "https://registry.npmjs.org/canitake/-/canitake-0.202612.2.tgz"
  sha256 "272b77beebf367ebb11c842ea002212a552d2dccead63137fabee3cc655891d6"
  license "MIT"

  option "without-bun", "Run with the bun, or else the Node.js 22 or later, that you have"
  depends_on "bun" => :recommended

  def install
    libexec.install "canitake.js"
    prefix.install "THIRD-PARTY.txt"
    bun = "bun"
    bun = HOMEBREW_PREFIX/"opt/bun/bin/bun" if build.with? "bun"
    # Without these options bun reads the .env and runs the bunfig.toml of the folder where somebody calls it.
    (bin/"canitake").write <<~SH
      #!/bin/sh
      if command -v "#{bun}" >/dev/null; then
        exec "#{bun}" --no-env-file --config=/dev/null "#{libexec}/canitake.js" "$@"
      fi
      exec node "#{libexec}/canitake.js" "$@"
    SH
  end

  test do
    assert_equal "canitake #{version}", shell_output("#{bin}/canitake --version").strip
  end
end
