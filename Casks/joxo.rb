cask "joxo" do
  arch arm: "aarch64", intel: "x64"

  version "1.0.23"
  sha256 arm:   "9656483c4c4f23c3ab13f1dc658b34a04ca276d71250c0002f2bdde21e3ad6ad",
         intel: "963e783dca4554ee0dde45e68267bea6ea745cb1a86d92b9d401dc89a619e7e0"

  url "https://github.com/JoxoAI/joxo/releases/download/desktop-v#{version}/Joxo_#{version}_#{arch}.dmg"
  name "Joxo"
  desc "Shared workspace for teams and their coding agents"
  homepage "https://joxo.ai/"

  livecheck do
    url :url
    regex(/^desktop-v(\d+(?:\.\d+)+)$/i)
    strategy :github_latest
  end

  auto_updates true
  depends_on macos: :monterey

  app "Joxo.app"

  zap trash: [
    "~/Library/Application Support/ai.joxo.desktop",
    "~/Library/Caches/ai.joxo.desktop",
    "~/Library/Logs/ai.joxo.desktop",
    "~/Library/Preferences/ai.joxo.desktop.plist",
    "~/Library/Saved Application State/ai.joxo.desktop.savedState",
    "~/Library/WebKit/ai.joxo.desktop",
  ]
end
