# The formula template for riipandi/homebrew-tap (Formula/fmc.rb). The release workflow fills its placeholders:
# the version and the four archives' SHA-256 sums. The filled formula is attached to the release.
class Fmc < Formula
  desc "Terminal file viewer and manager with Markdown, code, image, and git diff views"
  homepage "https://github.com/riipandi/fmc"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/riipandi/fmc/releases/download/v0.21.0/fmc-0.21.0-aarch64-apple-darwin.tar.gz"
      sha256 "12fda2e6cce9a9d6f8a108e1b6d356219a2ec3199483a429a8754e8ff45fbc5a"
    end
    on_intel do
      url "https://github.com/riipandi/fmc/releases/download/v0.21.0/fmc-0.21.0-x86_64-apple-darwin.tar.gz"
      sha256 "f780fe4457881d72a8189541ca6cd326fcafb096598b95c9c47711c9cbd5d358"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/riipandi/fmc/releases/download/v0.21.0/fmc-0.21.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "5cdd876a3086834b3bb67904d67a0f3a1e1265b078063d627ed590a956159c28"
    end
    on_intel do
      url "https://github.com/riipandi/fmc/releases/download/v0.21.0/fmc-0.21.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "a707d3de0e8c6c154935b7985a62d8c42bda2ff435bde7d065cfbf462f783875"
    end
  end

  def install
    bin.install "fmc"
  end

  test do
    assert_match "fmc #{version}", shell_output("#{bin}/fmc --version")
  end
end
