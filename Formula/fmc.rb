class Fmc < Formula
  desc "Terminal file manager with Markdown, code, image, and git diff views"
  homepage "https://github.com/riipandi/fmc"
  url "https://github.com/riipandi/fmc/releases/download/v0.2.0/fmc-0.2.0-aarch64-apple-darwin.tar.gz"
  sha256 "4138cc9081f7a7ed28507f6b18aa0cb38364fd5fae32ebfc26a2ed785bec8eba"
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
