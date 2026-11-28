class Fmc < Formula
  desc "Terminal file manager with Markdown, code, image, and git diff views"
  homepage "https://github.com/riipandi/fmc"
  url "https://github.com/riipandi/fmc/releases/download/v0.10.0/fmc-0.10.0-aarch64-apple-darwin.tar.gz"
  sha256 "fdab09d39aca6fe6c3a18b4ae1c901a02a72d2cdb5c592c8e49869340682467a"
  license any_of: ["MIT", "Apache-2.0"]

  depends_on arch: :arm64
  depends_on :macos

  def install
    bin.install "fmc"
    doc.install "README.md", "CHANGELOG.md", "THIRD_PARTY_LICENSES.html"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/fmc --version")
  end
end
