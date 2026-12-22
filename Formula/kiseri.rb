# The formula template for riipandi/homebrew-tap (Formula/kiseri.rb). The release workflow fills its placeholders
# (the version and the four archives' SHA-256 sums), attaches the result to the release, and pushes it to the tap.
class Kiseri < Formula
  desc "Command-line tool for the Kiseri SQL query builder: migrations, seeds, and one-off queries"
  homepage "https://github.com/riipandi/kiseri"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/riipandi/kiseri/releases/download/v0.7.0/kiseri-0.7.0-aarch64-apple-darwin.tar.gz"
      sha256 "665e6816afdf20030b9c206221a83f684bf1d585d38b4cd378b602b398261bad"
    end
    on_intel do
      url "https://github.com/riipandi/kiseri/releases/download/v0.7.0/kiseri-0.7.0-x86_64-apple-darwin.tar.gz"
      sha256 "4251225e068295ae91456cb82e70fef5f4e10fe314b4cda66786d95a0f974eb7"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/riipandi/kiseri/releases/download/v0.7.0/kiseri-0.7.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "e028aca5b1089d1aa02d8bb4ae82065d6c33e5609cac973d730ac859cf86c56f"
    end
    on_intel do
      url "https://github.com/riipandi/kiseri/releases/download/v0.7.0/kiseri-0.7.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "bf9db1dccef5084fe458f567b3578c407b2d0dec50931e72a42bdd7cea904631"
    end
  end

  def install
    bin.install "kiseri"
  end

  test do
    assert_match "kiseri #{version}", shell_output("#{bin}/kiseri --version")
  end
end
