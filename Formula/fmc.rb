class Fmc < Formula
  desc "Terminal file manager with Markdown, code, image, and git diff views"
  homepage "https://github.com/riipandi/fmc"
  url "https://github.com/riipandi/fmc/releases/download/v0.3.0/fmc-0.3.0-aarch64-apple-darwin.tar.gz"
  sha256 "ef399342d0f51d21ef90a69b67875ea6ae41867c439029f77b26045835219756"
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
