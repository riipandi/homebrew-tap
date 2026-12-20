# The formula template for riipandi/homebrew-tap (Formula/kiseri.rb). The release workflow fills its placeholders
# (the version and the four archives' SHA-256 sums), attaches the result to the release, and pushes it to the tap.
class Kiseri < Formula
  desc "Command-line tool for the Kiseri SQL query builder: migrations, seeds, and one-off queries"
  homepage "https://github.com/riipandi/kiseri"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/riipandi/kiseri/releases/download/v0.3.0/kiseri-0.3.0-aarch64-apple-darwin.tar.gz"
      sha256 "c40444b285498d8d432ee132fbd10181b93492004918eb83bc9fb0f6653d5da0"
    end
    on_intel do
      url "https://github.com/riipandi/kiseri/releases/download/v0.3.0/kiseri-0.3.0-x86_64-apple-darwin.tar.gz"
      sha256 "90be98c946a8a9734dbaa22505902d18a79110f2901700bdd86551b6ce7594ee"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/riipandi/kiseri/releases/download/v0.3.0/kiseri-0.3.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "17136f28b90091bbf97603f7e842a088f5d3473b0496d2ffa25f7cd27e250b8f"
    end
    on_intel do
      url "https://github.com/riipandi/kiseri/releases/download/v0.3.0/kiseri-0.3.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "a5ba2729684f8d9849ee54d1858d45ec731e96cf3c4014b8f699a2fda67c4eab"
    end
  end

  def install
    bin.install "kiseri"
  end

  test do
    assert_match "kiseri #{version}", shell_output("#{bin}/kiseri --version")
  end
end
