# The formula template for riipandi/homebrew-tap (Formula/kiseri.rb). The release workflow fills its placeholders
# (the version and the four archives' SHA-256 sums), attaches the result to the release, and pushes it to the tap.
class Kiseri < Formula
  desc "Command-line tool for the Kiseri SQL query builder: migrations, seeds, and one-off queries"
  homepage "https://github.com/riipandi/kiseri"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/riipandi/kiseri/releases/download/v0.9.1/kiseri-0.9.1-aarch64-apple-darwin.tar.gz"
      sha256 "1d827b67d02c031d45b5fb02240780aef998c3d55120b930c27a3b628e2203aa"
    end
    on_intel do
      url "https://github.com/riipandi/kiseri/releases/download/v0.9.1/kiseri-0.9.1-x86_64-apple-darwin.tar.gz"
      sha256 "dbabd7fe06cfc3d431caeef10a1e6719b148c6bccf7cf3f5ae10944d970bf6c1"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/riipandi/kiseri/releases/download/v0.9.1/kiseri-0.9.1-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "41d76e31cb50b503d74c87d92c731120abf2036de338bfc9d9a5372d733379f0"
    end
    on_intel do
      url "https://github.com/riipandi/kiseri/releases/download/v0.9.1/kiseri-0.9.1-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "8c4c133d0574754f8e95bb704833dc1545377e0981fa4895d4fd8a6dc51285ca"
    end
  end

  def install
    bin.install "kiseri"
  end

  test do
    assert_match "kiseri #{version}", shell_output("#{bin}/kiseri --version")
  end
end
