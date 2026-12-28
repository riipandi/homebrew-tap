# The formula template for riipandi/homebrew-tap (Formula/fmc.rb). The release workflow fills its placeholders:
# the version and the four archives' SHA-256 sums. The filled formula is attached to the release.
class Fmc < Formula
  desc "Terminal file viewer and manager with Markdown, code, image, and git diff views"
  homepage "https://github.com/riipandi/fmc"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/riipandi/fmc/releases/download/v0.21.1/fmc-0.21.1-aarch64-apple-darwin.tar.gz"
      sha256 "11c628883e7ef30d0001767c4ad47ac64144e90bec62ca1abf3b72b09ffaa907"
    end
    on_intel do
      url "https://github.com/riipandi/fmc/releases/download/v0.21.1/fmc-0.21.1-x86_64-apple-darwin.tar.gz"
      sha256 "7fbe103db33c6a48c793a458529fb77f2354860bcad70cde0a52e24f56653b4a"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/riipandi/fmc/releases/download/v0.21.1/fmc-0.21.1-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "6f7943c1d4f7a17b61ff412eaaf4d29604fbceb5c6839c1e439be1fa51f8ad22"
    end
    on_intel do
      url "https://github.com/riipandi/fmc/releases/download/v0.21.1/fmc-0.21.1-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "b649077f17c396178d10030268878c74cbe77d4f3c25e63288bc958dd2b9dfbb"
    end
  end

  def install
    bin.install "fmc"
  end

  test do
    assert_match "fmc #{version}", shell_output("#{bin}/fmc --version")
  end
end
