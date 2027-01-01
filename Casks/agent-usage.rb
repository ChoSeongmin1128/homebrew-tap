cask "agent-usage" do
  version "1.0.0"
  sha256 "b0d01adb703422717fbd6f5ba840d2aecee8cf81638dc113d7b1500b36fba865"

  url "https://github.com/ChoSeongmin1128/agent-usage/releases/download/v#{version}/AgentUsage.dmg"
  name "AgentUsage"
  desc "Menu bar usage monitor for Claude, Codex, and Antigravity"
  homepage "https://github.com/ChoSeongmin1128/agent-usage"

  livecheck do
    url "https://choseongmin1128.github.io/agent-usage/appcast.xml"
    strategy :sparkle, &:short_version
  end

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :tahoe

  app "AgentUsage.app"
  binary "#{appdir}/AgentUsage.app/Contents/Resources/agentusage"
end
