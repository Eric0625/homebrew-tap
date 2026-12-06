cask "claude-monitor" do
  version "1.1.0"
  sha256 "75c7631ad34045e66b0967fa842fb92b0a7deb92c6c36cca3d72b8d247eeeda8"

  url "https://github.com/Eric0625/ClaudeMonitor/releases/download/v#{version}/ClaudeMonitor-#{version}.zip"
  name "Claude Monitor"
  desc "Menu bar monitor for Claude Code sessions in the Claude desktop app"
  homepage "https://github.com/Eric0625/ClaudeMonitor"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :sonoma

  app "ClaudeMonitor.app"

  uninstall quit: "com.ericyuan.ClaudeMonitor"

  zap trash: "~/Library/Preferences/com.ericyuan.ClaudeMonitor.plist"
end
