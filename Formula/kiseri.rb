# The formula template for riipandi/homebrew-tap (Formula/kiseri.rb). The release workflow fills its placeholders
# (the version and the four archives' SHA-256 sums), attaches the result to the release, and pushes it to the tap.
class Kiseri < Formula
  desc "Command-line tool for the Kiseri SQL query builder: migrations, seeds, and one-off queries"
  homepage "https://github.com/riipandi/kiseri"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/riipandi/kiseri/releases/download/v0.8.0/kiseri-0.8.0-aarch64-apple-darwin.tar.gz"
      sha256 "6e15e0fa4610af769491c5a8fe3310eccb990d72adf8651dbe6fd490886f9baf"
    end
    on_intel do
      url "https://github.com/riipandi/kiseri/releases/download/v0.8.0/kiseri-0.8.0-x86_64-apple-darwin.tar.gz"
      sha256 "0f0800c1222311c52d7a175503960fa66109838c23f077e52ae577312605dc1f"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/riipandi/kiseri/releases/download/v0.8.0/kiseri-0.8.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "82d6d09162a7492434841ed7f55f64d767bd5921f6d2bc25275eaf84f47b8656"
    end
    on_intel do
      url "https://github.com/riipandi/kiseri/releases/download/v0.8.0/kiseri-0.8.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "e775ccb67e98640bb9494d8bf517ab6783b5e849a09dabe8100ff7b93483875a"
    end
  end

  def install
    bin.install "kiseri"
  end

  test do
    assert_match "kiseri #{version}", shell_output("#{bin}/kiseri --version")
  end
end
