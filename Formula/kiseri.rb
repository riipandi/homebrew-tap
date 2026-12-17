# The formula template for riipandi/homebrew-tap (Formula/kiseri.rb). The release workflow fills its placeholders
# (the version and the four archives' SHA-256 sums), attaches the result to the release, and pushes it to the tap.
class Kiseri < Formula
  desc "Command-line tool for the Kiseri SQL query builder: migrations, seeds, and one-off queries"
  homepage "https://github.com/riipandi/kiseri"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/riipandi/kiseri/releases/download/v0.1.0/kiseri-0.1.0-aarch64-apple-darwin.tar.gz"
      sha256 "bc1b753eb3b1d468ff6706a5e1bf1ad566e3a2a89a37fb37887b13edf35a0e77"
    end
    on_intel do
      url "https://github.com/riipandi/kiseri/releases/download/v0.1.0/kiseri-0.1.0-x86_64-apple-darwin.tar.gz"
      sha256 "0bde1bd3591497f728cc006ae85b8bcc030cf5dcc52d922d593a34e14fdb1a2e"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/riipandi/kiseri/releases/download/v0.1.0/kiseri-0.1.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "7b0a2320f65887c21561254d89075136437af5d925c4070f9ec5b095fd5f6c4d"
    end
    on_intel do
      url "https://github.com/riipandi/kiseri/releases/download/v0.1.0/kiseri-0.1.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "0fca7661d62426646e20953b4de07dded7ec1d5eaefe07195bfc235fc0fddd86"
    end
  end

  def install
    bin.install "kiseri"
  end

  test do
    assert_match "kiseri #{version}", shell_output("#{bin}/kiseri --version")
  end
end
