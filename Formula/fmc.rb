class Fmc < Formula
  desc "Terminal file manager with Markdown, code, image, and git diff views"
  homepage "https://github.com/riipandi/fmc"
  url "https://github.com/riipandi/fmc/releases/download/v0.4.0/fmc-0.4.0-aarch64-apple-darwin.tar.gz"
  sha256 "0effbd1edc651ba9f06a45f84274ca2a7c9a7fb4dc697e91bd6e235539ee9b5f"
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
