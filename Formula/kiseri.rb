# The formula template for riipandi/homebrew-tap (Formula/kiseri.rb). The release workflow fills its placeholders
# (the version and the four archives' SHA-256 sums), attaches the result to the release, and pushes it to the tap.
class Kiseri < Formula
  desc "Command-line tool for the Kiseri SQL query builder: migrations, seeds, and one-off queries"
  homepage "https://github.com/riipandi/kiseri"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/riipandi/kiseri/releases/download/v0.3.1/kiseri-0.3.1-aarch64-apple-darwin.tar.gz"
      sha256 "a183f403af32fcd167aadaae5b392714fa5d162b27fcd7ab9210b18ca17eee17"
    end
    on_intel do
      url "https://github.com/riipandi/kiseri/releases/download/v0.3.1/kiseri-0.3.1-x86_64-apple-darwin.tar.gz"
      sha256 "3595dfbae3be8ce86fb3c87be13b10c1d6a4b7ebed0e761324a337dcc002cb46"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/riipandi/kiseri/releases/download/v0.3.1/kiseri-0.3.1-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "635fba787aea5aac6d750ce82c5694a3725ff68320481a540d95d2ddf4a16700"
    end
    on_intel do
      url "https://github.com/riipandi/kiseri/releases/download/v0.3.1/kiseri-0.3.1-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "0094b76630bc090bcbea705ad4ae676cffb2b5eb50669e5a2b191887470abec9"
    end
  end

  def install
    bin.install "kiseri"
  end

  test do
    assert_match "kiseri #{version}", shell_output("#{bin}/kiseri --version")
  end
end
