# The formula template for riipandi/homebrew-tap (Formula/fmc.rb). The release workflow fills its placeholders:
# the version and the four archives' SHA-256 sums. The filled formula is attached to the release.
class Fmc < Formula
  desc "Terminal file viewer and manager with Markdown, code, image, and git diff views"
  homepage "https://github.com/riipandi/fmc"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/riipandi/fmc/releases/download/v0.17.0/fmc-0.17.0-aarch64-apple-darwin.tar.gz"
      sha256 "c5fd8f06906af7dc0d49ea15d8e0e6d6f4210ec4110563d36717317aff91e975"
    end
    on_intel do
      url "https://github.com/riipandi/fmc/releases/download/v0.17.0/fmc-0.17.0-x86_64-apple-darwin.tar.gz"
      sha256 "1ffa735de7ab98706d9af62843bde5ca22fe8c813c005aa5ff28864b6431e7bc"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/riipandi/fmc/releases/download/v0.17.0/fmc-0.17.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "fe4fd3e6f72883f6ae725fdcf28a2fc1c439811ef155e5224796135bb7b026d6"
    end
    on_intel do
      url "https://github.com/riipandi/fmc/releases/download/v0.17.0/fmc-0.17.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "1ff4d0761adeacbaa33853c9488cfdb6235afbcfb6a1f9a771c93a96768f7a0b"
    end
  end

  def install
    bin.install "fmc"
  end

  test do
    assert_match "fmc #{version}", shell_output("#{bin}/fmc --version")
  end
end
