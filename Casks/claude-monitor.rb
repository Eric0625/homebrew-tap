cask "claude-monitor" do
  version "1.2.0"
  sha256 "1dc8d036467df39f3388af9a933582ae1ccbc016a06c6833607bedd548403666"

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
