# The formula template for riipandi/homebrew-tap (Formula/kiseri.rb). The release workflow fills its placeholders
# (the version and the four archives' SHA-256 sums), attaches the result to the release, and pushes it to the tap.
class Kiseri < Formula
  desc "Command-line tool for the Kiseri SQL query builder: migrations, seeds, and one-off queries"
  homepage "https://github.com/riipandi/kiseri"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/riipandi/kiseri/releases/download/v0.4.0/kiseri-0.4.0-aarch64-apple-darwin.tar.gz"
      sha256 "77368e14c8c7eb8c4cdf02d9c763845cc10472a589e39ea3cac1baa9deeb3663"
    end
    on_intel do
      url "https://github.com/riipandi/kiseri/releases/download/v0.4.0/kiseri-0.4.0-x86_64-apple-darwin.tar.gz"
      sha256 "bd7d8179a0ee17f7ae2a392c236494e6cf598ffb5c85debebfcbff28f8767f07"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/riipandi/kiseri/releases/download/v0.4.0/kiseri-0.4.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "6000ffbe0ea30f714415a3df0d55c6fa759098c6459e82a94c73e4b01688d29c"
    end
    on_intel do
      url "https://github.com/riipandi/kiseri/releases/download/v0.4.0/kiseri-0.4.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "099243aae5eabacbe9be4bf3e3ae89603d0a1518131a675cbad86d80d8125fb9"
    end
  end

  def install
    bin.install "kiseri"
  end

  test do
    assert_match "kiseri #{version}", shell_output("#{bin}/kiseri --version")
  end
end
