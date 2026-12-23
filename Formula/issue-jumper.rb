class IssueJumper < Formula
  desc "Jump from the current Git branch to its issue page"
  homepage "https://github.com/weirdo-adam/issue-jumper"
  url "https://github.com/weirdo-adam/issue-jumper/archive/refs/tags/" \
      "v0.1.3.tar.gz"
  sha256 "b981cbe4def0b4a89a4888a6f918249dae677ba4556ce0a2dfdf3273540858a5"
  license "MIT"
  head "https://github.com/weirdo-adam/issue-jumper.git", branch: "main"

  bottle do
    root_url "https://github.com/weirdo-adam/homebrew-tap/releases/download/issue-jumper-0.1.3"
    sha256 cellar: :any_skip_relocation, arm64_tahoe: "0d5717974bdc29e0af7cedb55db07b1aee36b6962223c2a777becf1ac24d889e"
  end

  depends_on "rust" => :build

  def install
    system "cargo", "install", *std_cargo_args(path: ".")
  end

  def caveats
    installer_url = "https://raw.githubusercontent.com/weirdo-adam/" \
                    "issue-jumper/main/scripts/install.sh"

    <<~EOS
      To configure Zed:
        #{opt_bin}/issue-jumper install-zed --force

      If issue-jumper is not found in a new shell, add Homebrew to PATH:
        eval "$(#{HOMEBREW_PREFIX}/bin/brew shellenv)"

      If ~/.local/bin/issue-jumper from the one-command installer shadows Homebrew, remove it with:
        curl -fsSL #{installer_url} | sh -s -- --uninstall
    EOS
  end

  test do
    assert_match "issue-jumper #{version}", shell_output("#{bin}/issue-jumper --version")
  end
end
