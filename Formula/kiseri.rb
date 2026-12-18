# The formula template for riipandi/homebrew-tap (Formula/kiseri.rb). The release workflow fills its placeholders
# (the version and the four archives' SHA-256 sums), attaches the result to the release, and pushes it to the tap.
class Kiseri < Formula
  desc "Command-line tool for the Kiseri SQL query builder: migrations, seeds, and one-off queries"
  homepage "https://github.com/riipandi/kiseri"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/riipandi/kiseri/releases/download/v0.2.0/kiseri-0.2.0-aarch64-apple-darwin.tar.gz"
      sha256 "62a0acbc4a9eb6e559f875d9dd1ed0af5ee985230158212d9e2ac499cee25576"
    end
    on_intel do
      url "https://github.com/riipandi/kiseri/releases/download/v0.2.0/kiseri-0.2.0-x86_64-apple-darwin.tar.gz"
      sha256 "f6eb916b5fcb20982c57344170de19d27223ea5d9905a5380d8faee21bc3cac6"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/riipandi/kiseri/releases/download/v0.2.0/kiseri-0.2.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "54010cdb7b65fd9df68b8255c11dd91bbd29ea8d0c7b5b4cb42cbf08d60856ac"
    end
    on_intel do
      url "https://github.com/riipandi/kiseri/releases/download/v0.2.0/kiseri-0.2.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "d1b151e489b3332114b496023ed248765250a22c82b7635e4638dce379db15fc"
    end
  end

  def install
    bin.install "kiseri"
  end

  test do
    assert_match "kiseri #{version}", shell_output("#{bin}/kiseri --version")
  end
end
