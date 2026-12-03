cask "joxo" do
  arch arm: "aarch64", intel: "x64"

  version "1.0.15"
  sha256 arm:   "ff3ae689a23775d547bdfc5fb52202d1278a423d95a947bbad0c443c8221acf6",
         intel: "4946c9c84ceb534556b69b0066ca4764489117c2fbf0ff0f6301736fc6587e36"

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
