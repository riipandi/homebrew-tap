# The formula template for riipandi/homebrew-tap (Formula/fmc.rb). The release workflow fills its placeholders:
# the version and the four archives' SHA-256 sums. The filled formula is attached to the release.
class Fmc < Formula
  desc "Terminal file viewer and manager with Markdown, code, image, and git diff views"
  homepage "https://github.com/riipandi/fmc"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/riipandi/fmc/releases/download/v0.15.0/fmc-0.15.0-aarch64-apple-darwin.tar.gz"
      sha256 "463f58ce1fa8a00fcd0433e36c9009e8b619d04aa53f4f6fc0a1323a40021054"
    end
    on_intel do
      url "https://github.com/riipandi/fmc/releases/download/v0.15.0/fmc-0.15.0-x86_64-apple-darwin.tar.gz"
      sha256 "01a6d74ae31ee1186a9d14d137655ea4f3a5138bd17e7d93436967c4f20fd5d2"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/riipandi/fmc/releases/download/v0.15.0/fmc-0.15.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "e08ba574618be19151bda25108f90ef3ab9e26fced263c708abcf9bb1137ed78"
    end
    on_intel do
      url "https://github.com/riipandi/fmc/releases/download/v0.15.0/fmc-0.15.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "802e19b3a5b4b68a077385133c12056c16d88115420d1be08b72abbfeb6cf376"
    end
  end

  def install
    bin.install "fmc"
  end

  test do
    assert_match "fmc #{version}", shell_output("#{bin}/fmc --version")
  end
end
