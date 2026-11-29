# The formula template for riipandi/homebrew-tap (Formula/fmc.rb). The release workflow fills its placeholders:
# the version and the four archives' SHA-256 sums. The filled formula is attached to the release.
class Fmc < Formula
  desc "Terminal file viewer and manager with Markdown, code, image, and git diff views"
  homepage "https://github.com/riipandi/fmc"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/riipandi/fmc/releases/download/v0.18.0/fmc-0.18.0-aarch64-apple-darwin.tar.gz"
      sha256 "9707987b372e28f15180baeaf620cf99b0e5e319641b9fe107c9543a4a3c845d"
    end
    on_intel do
      url "https://github.com/riipandi/fmc/releases/download/v0.18.0/fmc-0.18.0-x86_64-apple-darwin.tar.gz"
      sha256 "c9820b5b2f0a62e04d38d72ce305c5b328e48a4694e98f0fb95c39b348c2d386"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/riipandi/fmc/releases/download/v0.18.0/fmc-0.18.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "3bdd8f4a20fde1828de98c46e491a3fa884949c86703a1c86db3e1c1a5eb6e28"
    end
    on_intel do
      url "https://github.com/riipandi/fmc/releases/download/v0.18.0/fmc-0.18.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "5bc9c29deff3552fc33fd34061c42dba2f44b470cd7b6de9445636783188c28c"
    end
  end

  def install
    bin.install "fmc"
  end

  test do
    assert_match "fmc #{version}", shell_output("#{bin}/fmc --version")
  end
end
