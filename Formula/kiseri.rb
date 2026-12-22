# The formula template for riipandi/homebrew-tap (Formula/kiseri.rb). The release workflow fills its placeholders
# (the version and the four archives' SHA-256 sums), attaches the result to the release, and pushes it to the tap.
class Kiseri < Formula
  desc "Command-line tool for the Kiseri SQL query builder: migrations, seeds, and one-off queries"
  homepage "https://github.com/riipandi/kiseri"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/riipandi/kiseri/releases/download/v0.6.0/kiseri-0.6.0-aarch64-apple-darwin.tar.gz"
      sha256 "458e5a512124892329b0a96e1e640b09b901fdb38075b534f8308c176aec5f98"
    end
    on_intel do
      url "https://github.com/riipandi/kiseri/releases/download/v0.6.0/kiseri-0.6.0-x86_64-apple-darwin.tar.gz"
      sha256 "8f85355df43f5cff885a3fc9a3eacdda56e0afd9d8b1dcc317dbff702206e637"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/riipandi/kiseri/releases/download/v0.6.0/kiseri-0.6.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "97900c9c504b6868cf4e08e6da96b7ea9f43275d65ec6e0c6137dd0c408a0a63"
    end
    on_intel do
      url "https://github.com/riipandi/kiseri/releases/download/v0.6.0/kiseri-0.6.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "fa998daa2623f9c573cd20df7ec39adcb20b9b4003428ae30f7d2dbb6d3a08cb"
    end
  end

  def install
    bin.install "kiseri"
  end

  test do
    assert_match "kiseri #{version}", shell_output("#{bin}/kiseri --version")
  end
end
