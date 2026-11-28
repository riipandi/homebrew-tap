class Fmc < Formula
  desc "Terminal file manager with Markdown, code, image, and git diff views"
  homepage "https://github.com/riipandi/fmc"
  url "https://github.com/riipandi/fmc/releases/download/v0.8.0/fmc-0.8.0-aarch64-apple-darwin.tar.gz"
  sha256 "dc980ff329278bee9bfe14077fa1b40dd25a56e15bb0a94296f75568ba81f2b7"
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
