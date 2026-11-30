# The formula template for riipandi/homebrew-tap (Formula/fmc.rb). The release workflow fills its placeholders:
# the version and the four archives' SHA-256 sums. The filled formula is attached to the release.
class Fmc < Formula
  desc "Terminal file viewer and manager with Markdown, code, image, and git diff views"
  homepage "https://github.com/riipandi/fmc"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/riipandi/fmc/releases/download/v0.20.0/fmc-0.20.0-aarch64-apple-darwin.tar.gz"
      sha256 "f639b6408a3cc0cd40d7399f000216396902d29e43b6ad19de5cac8f7f90be99"
    end
    on_intel do
      url "https://github.com/riipandi/fmc/releases/download/v0.20.0/fmc-0.20.0-x86_64-apple-darwin.tar.gz"
      sha256 "55bac748de6b872fd5084f3e8c139489b17a0abc018961e2f7c43a694d249330"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/riipandi/fmc/releases/download/v0.20.0/fmc-0.20.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "383213c088fb190a173f16898d53250c96d8dd1bbccc8800c05e545382e20207"
    end
    on_intel do
      url "https://github.com/riipandi/fmc/releases/download/v0.20.0/fmc-0.20.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "30a14e4b73222db2af691f1ab3c789492f1efe45e2c5ea47dc30619bc7ef3d6c"
    end
  end

  def install
    bin.install "fmc"
  end

  test do
    assert_match "fmc #{version}", shell_output("#{bin}/fmc --version")
  end
end
