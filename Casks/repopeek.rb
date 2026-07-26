cask "repopeek" do
  version "2026.07.26"
  sha256 "1f8314194415cc6ed1bbb826c2ef1ed8f95a8539fa0044433aa92f55b296202e"

  url "https://github.com/weirdo-adam/RepoPeek/releases/download/v#{version}/RepoPeek-#{version}.zip"
  name "RepoPeek"
  desc "GitLab repository status, local checkout state, and API limits in the macOS menu bar"
  homepage "https://github.com/weirdo-adam/RepoPeek"

  depends_on macos: ">= :sequoia"

  app "RepoPeek.app"

  auto_updates false

  livecheck do
    url :homepage
    regex(/v?(\d{4}\.\d{2}\.\d{2})/i)
    strategy :github_latest
  end

  zap trash: [
    "~/Library/Application Support/RepoPeek",
    "~/Library/Caches/RepoPeek",
    "~/Library/Logs/RepoPeek",
    "~/Library/Preferences/com.weirdoadam.repopeek.plist",
  ]
end
