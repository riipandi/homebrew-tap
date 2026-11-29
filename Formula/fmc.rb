# The formula template for riipandi/homebrew-tap (Formula/fmc.rb). The release workflow fills the placeholders with the
# version and the four archives' SHA-256 sums; the filled formula is attached to the release.
class Fmc < Formula
  desc "A terminal file browser with Markdown, code, image, and git diff views"
  homepage "https://github.com/riipandi/fmc"
  version "0.12.0"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/riipandi/fmc/releases/download/v0.12.0/fmc-0.12.0-aarch64-apple-darwin.tar.gz"
      sha256 "7568bd7409d33d4638340e38d765960829adcc94b246c7f31500aa4e7f782fc3"
    end
    on_intel do
      url "https://github.com/riipandi/fmc/releases/download/v0.12.0/fmc-0.12.0-x86_64-apple-darwin.tar.gz"
      sha256 "9e0ac58b2a440ce2d5f6c2ebb9ee2525d8487bacd9cd6ee4b6fc978b327e18b6"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/riipandi/fmc/releases/download/v0.12.0/fmc-0.12.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "cfa576b18937239794ebb53782e6abebd2907ad3fdf5c04b8fa5b1fceece1741"
    end
    on_intel do
      url "https://github.com/riipandi/fmc/releases/download/v0.12.0/fmc-0.12.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "ecf58300d896b566e642a8fa67dafca13eaeac1aae3b85ad52c5aeb0cbb31d13"
    end
  end

  def install
    bin.install "fmc"
  end

  test do
    assert_match "fmc #{version}", shell_output("#{bin}/fmc --version")
  end
end
