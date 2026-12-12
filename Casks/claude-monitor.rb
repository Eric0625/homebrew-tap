cask "claude-monitor" do
  version "1.2.1"
  sha256 "fc93396a29a410c443ca452aa82460a242a58ad2e22024da9beb9e8445166d6c"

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
