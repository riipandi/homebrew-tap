# The formula template for riipandi/homebrew-tap (Formula/fmc.rb). The release workflow fills its placeholders:
# the version and the four archives' SHA-256 sums. The filled formula is attached to the release.
class Fmc < Formula
  desc "Terminal file viewer and manager with Markdown, code, image, and git diff views"
  homepage "https://github.com/riipandi/fmc"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/riipandi/fmc/releases/download/v0.13.0/fmc-0.13.0-aarch64-apple-darwin.tar.gz"
      sha256 "aafad5742b3a3bb91ca9d9413eba94e914753ba814ad6523334b1426e41c209d"
    end
    on_intel do
      url "https://github.com/riipandi/fmc/releases/download/v0.13.0/fmc-0.13.0-x86_64-apple-darwin.tar.gz"
      sha256 "b588c5b9d8510803146bc50ebcfb49d041c812356a581341d50f2dad3bbbc7ec"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/riipandi/fmc/releases/download/v0.13.0/fmc-0.13.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "89b34f186ab844e89652b3d61e62a793686fed113b03e5f3f54c97634d72b226"
    end
    on_intel do
      url "https://github.com/riipandi/fmc/releases/download/v0.13.0/fmc-0.13.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "47f6b78d90d5decd47ca954b45c0dafde270429de6ea456971d2cf28dabbe01d"
    end
  end

  def install
    bin.install "fmc"
  end

  test do
    assert_match "fmc #{version}", shell_output("#{bin}/fmc --version")
  end
end
