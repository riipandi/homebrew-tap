class Fmc < Formula
  desc "Read-only terminal file browser with Markdown, code, image, and git diff views"
  homepage "https://github.com/riipandi/fmc"
  url "https://github.com/riipandi/fmc/releases/download/v0.1.0/fmc-0.1.0-aarch64-apple-darwin.tar.gz"
  sha256 "e7ba8d87171694d0325c43566e38a552f2aa64a3ae90db101e7df30013aab701"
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
