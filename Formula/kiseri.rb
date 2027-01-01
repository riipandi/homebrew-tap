# The formula template for riipandi/homebrew-tap (Formula/kiseri.rb). The release workflow fills its placeholders
# (the version and the four archives' SHA-256 sums), attaches the result to the release, and pushes it to the tap.
class Kiseri < Formula
  desc "Command-line tool for the Kiseri SQL query builder: migrations, seeds, and one-off queries"
  homepage "https://github.com/riipandi/kiseri"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/riipandi/kiseri/releases/download/v0.11.0/kiseri-0.11.0-aarch64-apple-darwin.tar.gz"
      sha256 "2b6f6c70968f1942143fecd5f88270073d044eef93c253535e493f1175b23a6d"
    end
    on_intel do
      url "https://github.com/riipandi/kiseri/releases/download/v0.11.0/kiseri-0.11.0-x86_64-apple-darwin.tar.gz"
      sha256 "8f056dc3c666efd0efbe46559027576b965f4b5a4d7b3198ba3d38dbead9054c"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/riipandi/kiseri/releases/download/v0.11.0/kiseri-0.11.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "dc77cd856a1c500c80c981bf572d75dd847efbc7859762fd7d6ee552fed67e65"
    end
    on_intel do
      url "https://github.com/riipandi/kiseri/releases/download/v0.11.0/kiseri-0.11.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "7e8822c4d5f80ad9eebb5e039147f60574ff2d05b8caef0c8432f5cff8ca0296"
    end
  end

  def install
    bin.install "kiseri"
  end

  test do
    assert_match "kiseri #{version}", shell_output("#{bin}/kiseri --version")
  end
end
