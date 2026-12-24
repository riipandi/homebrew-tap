# The formula template for riipandi/homebrew-tap (Formula/kiseri.rb). The release workflow fills its placeholders
# (the version and the four archives' SHA-256 sums), attaches the result to the release, and pushes it to the tap.
class Kiseri < Formula
  desc "Command-line tool for the Kiseri SQL query builder: migrations, seeds, and one-off queries"
  homepage "https://github.com/riipandi/kiseri"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/riipandi/kiseri/releases/download/v0.9.0/kiseri-0.9.0-aarch64-apple-darwin.tar.gz"
      sha256 "7533bb6903bf1c8fd29918ec2dddc72f6c1df18b3f003e2eefb2eb6cc0049273"
    end
    on_intel do
      url "https://github.com/riipandi/kiseri/releases/download/v0.9.0/kiseri-0.9.0-x86_64-apple-darwin.tar.gz"
      sha256 "8ff5c603f242d98d05458171b189b4d7c6024d1dcc78e026f43494eb85141a6a"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/riipandi/kiseri/releases/download/v0.9.0/kiseri-0.9.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "393192176522010624ddacae3a41e1e41f5b227c8f1aa7a413d4c51cb7bcef8b"
    end
    on_intel do
      url "https://github.com/riipandi/kiseri/releases/download/v0.9.0/kiseri-0.9.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "bd9b8c491732752021a4b869a8c1827d7768c65a47d9fcf6d81e1724140afb68"
    end
  end

  def install
    bin.install "kiseri"
  end

  test do
    assert_match "kiseri #{version}", shell_output("#{bin}/kiseri --version")
  end
end
