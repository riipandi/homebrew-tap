class Fmc < Formula
  desc "Read-only terminal file browser with Markdown, code, image, and git diff views"
  homepage "https://github.com/riipandi/fmc"
  url "https://github.com/riipandi/fmc/releases/download/v0.1.1/fmc-0.1.1-aarch64-apple-darwin.tar.gz"
  sha256 "b7f49d61491ba5da1c7aa4093fbbb9d94bb48237f5de810f84442fee1d33542c"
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
