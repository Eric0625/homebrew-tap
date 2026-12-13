cask "claude-monitor" do
  version "1.2.2"
  sha256 "754e61b75fcea5b96bdc3b3504a63d18860df51e1a8dda485302e8d2cb224db5"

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
