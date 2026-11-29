# The formula template for riipandi/homebrew-tap (Formula/fmc.rb). The release workflow fills its placeholders:
# the version and the four archives' SHA-256 sums. The filled formula is attached to the release.
class Fmc < Formula
  desc "Terminal file viewer and manager with Markdown, code, image, and git diff views"
  homepage "https://github.com/riipandi/fmc"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/riipandi/fmc/releases/download/v0.19.0/fmc-0.19.0-aarch64-apple-darwin.tar.gz"
      sha256 "5060d3c8af345030af056ffc0431a980bfa32df82cdf9a01d2b44e86b3074449"
    end
    on_intel do
      url "https://github.com/riipandi/fmc/releases/download/v0.19.0/fmc-0.19.0-x86_64-apple-darwin.tar.gz"
      sha256 "5e09be729c08475646edc0ef5db2f08d51a7c8e956f057e542eea1192fc5f691"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/riipandi/fmc/releases/download/v0.19.0/fmc-0.19.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "e8b8169a3474d2fe22216ef5225e0a92a5830ab61df861ea7b9e69dce92c3ce0"
    end
    on_intel do
      url "https://github.com/riipandi/fmc/releases/download/v0.19.0/fmc-0.19.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "9e13f35d39aadaa79aeb9783c27189237760cce510a60f2ef2c7aa180132d704"
    end
  end

  def install
    bin.install "fmc"
  end

  test do
    assert_match "fmc #{version}", shell_output("#{bin}/fmc --version")
  end
end
