# The formula template for riipandi/homebrew-tap (Formula/fmc.rb). The release workflow fills its placeholders:
# the version and the four archives' SHA-256 sums. The filled formula is attached to the release.
class Fmc < Formula
  desc "Terminal file viewer and manager with Markdown, code, image, and git diff views"
  homepage "https://github.com/riipandi/fmc"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/riipandi/fmc/releases/download/v0.14.0/fmc-0.14.0-aarch64-apple-darwin.tar.gz"
      sha256 "84067bea1bcecd765fc58af9b1d18277c4de30687fc3b0a0a23169ef3ab8f368"
    end
    on_intel do
      url "https://github.com/riipandi/fmc/releases/download/v0.14.0/fmc-0.14.0-x86_64-apple-darwin.tar.gz"
      sha256 "23e2e1469370cf3337284ef862392ea8e7ed5d91daa89700022764a997ea477b"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/riipandi/fmc/releases/download/v0.14.0/fmc-0.14.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "01e1b475b5032db9c57bf3795929234867b71be2e678e968c518900438200079"
    end
    on_intel do
      url "https://github.com/riipandi/fmc/releases/download/v0.14.0/fmc-0.14.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "197534a0256f0d426115438c8bbb6fb818a3046578097242f7e56a78eec29bfe"
    end
  end

  def install
    bin.install "fmc"
  end

  test do
    assert_match "fmc #{version}", shell_output("#{bin}/fmc --version")
  end
end
