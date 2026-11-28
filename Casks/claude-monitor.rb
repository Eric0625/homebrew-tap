cask "claude-monitor" do
  version "1.0.0"
  sha256 "6bde83116ad3219bc3dc7c2892b2a9564e89c6a86ca815fc8eac74f1543e16d0"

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
