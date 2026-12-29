# The formula template for riipandi/homebrew-tap (Formula/kiseri.rb). The release workflow fills its placeholders
# (the version and the four archives' SHA-256 sums), attaches the result to the release, and pushes it to the tap.
class Kiseri < Formula
  desc "Command-line tool for the Kiseri SQL query builder: migrations, seeds, and one-off queries"
  homepage "https://github.com/riipandi/kiseri"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/riipandi/kiseri/releases/download/v0.10.0/kiseri-0.10.0-aarch64-apple-darwin.tar.gz"
      sha256 "484f47c16cc3d794c41f705828d01aef5a4a76b663aad543c1213430fee40562"
    end
    on_intel do
      url "https://github.com/riipandi/kiseri/releases/download/v0.10.0/kiseri-0.10.0-x86_64-apple-darwin.tar.gz"
      sha256 "1b56fbfbf7714ec426af1a12dd714e16204fb3e84ca6aabc6c6f10c64a81dc48"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/riipandi/kiseri/releases/download/v0.10.0/kiseri-0.10.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "895fb201d82a764f27255e2b611c5aa314a6a8313221d2e3c2a1065bc8ffef06"
    end
    on_intel do
      url "https://github.com/riipandi/kiseri/releases/download/v0.10.0/kiseri-0.10.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "05989d832a0117a9617d999835ab0aa6491ce9ae48e41dabc416b75130416681"
    end
  end

  def install
    bin.install "kiseri"
  end

  test do
    assert_match "kiseri #{version}", shell_output("#{bin}/kiseri --version")
  end
end
