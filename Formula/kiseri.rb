# The formula template for riipandi/homebrew-tap (Formula/kiseri.rb). The release workflow fills its placeholders
# (the version and the four archives' SHA-256 sums), attaches the result to the release, and pushes it to the tap.
class Kiseri < Formula
  desc "Command-line tool for the kiseri SQL query builder: migrations, seeds, and one-off queries"
  homepage "https://github.com/riipandi/kiseri"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/riipandi/kiseri/releases/download/v0.0.0/kiseri-0.0.0-aarch64-apple-darwin.tar.gz"
      sha256 "760f7c189f0377256862ca2a4867921f8bdf7614d8692fd7b7030f62900e2bda"
    end
    on_intel do
      url "https://github.com/riipandi/kiseri/releases/download/v0.0.0/kiseri-0.0.0-x86_64-apple-darwin.tar.gz"
      sha256 "3c9ccc035250b692e3f1c0b5def1a0f18f0da9cbf76cbc4a92171c870698b9ba"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/riipandi/kiseri/releases/download/v0.0.0/kiseri-0.0.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "effe0eba9075ef24309c2d06bc7e5491a22b8b38ad9bba932165734c3fb8618d"
    end
    on_intel do
      url "https://github.com/riipandi/kiseri/releases/download/v0.0.0/kiseri-0.0.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "c55d8b59097ca0d954382b14c1304e993d7542970c466b15e157f8e9cf327431"
    end
  end

  def install
    bin.install "kiseri"
  end

  test do
    assert_match "kiseri #{version}", shell_output("#{bin}/kiseri --version")
  end
end
