# The formula template for riipandi/homebrew-tap (Formula/kiseri.rb). The release workflow fills its placeholders
# (the version and the four archives' SHA-256 sums), attaches the result to the release, and pushes it to the tap.
class Kiseri < Formula
  desc "Command-line tool for the Kiseri SQL query builder: migrations, seeds, and one-off queries"
  homepage "https://github.com/riipandi/kiseri"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/riipandi/kiseri/releases/download/v0.5.0/kiseri-0.5.0-aarch64-apple-darwin.tar.gz"
      sha256 "4137f0bc73b725f6530d2079b9bb6cc1aa9e7ba4abd8e4d9d78289674a0c3db0"
    end
    on_intel do
      url "https://github.com/riipandi/kiseri/releases/download/v0.5.0/kiseri-0.5.0-x86_64-apple-darwin.tar.gz"
      sha256 "f08980ac86addbdddb4eb5e739082686fabdbcc5f3119852c487c65933892b38"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/riipandi/kiseri/releases/download/v0.5.0/kiseri-0.5.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "5e7ce41dfe2833395a878a12060fe16bff0e230f15a18c13860b94b27abeb4c5"
    end
    on_intel do
      url "https://github.com/riipandi/kiseri/releases/download/v0.5.0/kiseri-0.5.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "69f90e6860bc1f2da049f34c740cb7608568b1a4b6e74f3e2011bc6e0c3c56e5"
    end
  end

  def install
    bin.install "kiseri"
  end

  test do
    assert_match "kiseri #{version}", shell_output("#{bin}/kiseri --version")
  end
end
