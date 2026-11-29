# The formula template for riipandi/homebrew-tap (Formula/fmc.rb). The release workflow fills its placeholders:
# the version and the four archives' SHA-256 sums. The filled formula is attached to the release.
class Fmc < Formula
  desc "Terminal file viewer and manager with Markdown, code, image, and git diff views"
  homepage "https://github.com/riipandi/fmc"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/riipandi/fmc/releases/download/v0.19.1/fmc-0.19.1-aarch64-apple-darwin.tar.gz"
      sha256 "0ffaf05c2e057b3196e132e869df7ad4ec7ace3597f27c5b7b14bf4d93e57268"
    end
    on_intel do
      url "https://github.com/riipandi/fmc/releases/download/v0.19.1/fmc-0.19.1-x86_64-apple-darwin.tar.gz"
      sha256 "ddd822e72b7973f3472e7d870296122ea943e6452f7568f9e65546d9129b2b4c"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/riipandi/fmc/releases/download/v0.19.1/fmc-0.19.1-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "15781f14cd285feeaa8a1c0999c4d8845b3f09b2a6a842476d4cb711146f6b25"
    end
    on_intel do
      url "https://github.com/riipandi/fmc/releases/download/v0.19.1/fmc-0.19.1-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "ccfb0b13fc657ec9ebc0aa1a6493607fc9d958ce3a4d1a8301c681210346788f"
    end
  end

  def install
    bin.install "fmc"
  end

  test do
    assert_match "fmc #{version}", shell_output("#{bin}/fmc --version")
  end
end
