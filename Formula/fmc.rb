# The formula template for riipandi/homebrew-tap (Formula/fmc.rb). The release workflow fills its placeholders:
# the version and the four archives' SHA-256 sums. The filled formula is attached to the release.
class Fmc < Formula
  desc "Terminal file viewer and manager with Markdown, code, image, and git diff views"
  homepage "https://github.com/riipandi/fmc"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/riipandi/fmc/releases/download/v0.16.0/fmc-0.16.0-aarch64-apple-darwin.tar.gz"
      sha256 "fdec9cc5916f0c8df1daaccf70aa47169c4de6a611f4c1c6ff0c2e652bd8a938"
    end
    on_intel do
      url "https://github.com/riipandi/fmc/releases/download/v0.16.0/fmc-0.16.0-x86_64-apple-darwin.tar.gz"
      sha256 "a2e11dc95452558462ac6e8ee5b7f19adf0c70790477a0ec0edf1d03710e1619"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/riipandi/fmc/releases/download/v0.16.0/fmc-0.16.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "91a0b234aaccdac76f1c209f141e6d79ed1672ffecbd64a85372485cb86e4ae6"
    end
    on_intel do
      url "https://github.com/riipandi/fmc/releases/download/v0.16.0/fmc-0.16.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "9a7988d7a9374c75e5cf3176082484b7a025d2c90aa3a8d853f6e91bb6cadc16"
    end
  end

  def install
    bin.install "fmc"
  end

  test do
    assert_match "fmc #{version}", shell_output("#{bin}/fmc --version")
  end
end
