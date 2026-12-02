cask "joxo" do
  arch arm: "aarch64", intel: "x64"

  version "1.0.12"
  sha256 arm:   "b1e8d0db117b5c540e17f276361f24090a419ee6afae66a79c7a2d00ea2d54ac",
         intel: "cea47305edc6b14916ec4b65818bda2c6b2892a6b0a984127ad4aaf3e1b71b0c"

  url "https://github.com/JoxoAI/joxo/releases/download/desktop-v#{version}/Joxo_#{version}_#{arch}.dmg",
      verified: "github.com/JoxoAI/joxo/"
  name "Joxo"
  desc "Shared workspace for teams and their coding agents"
  homepage "https://joxo.ai/"

  livecheck do
    url :url
    regex(/^desktop-v(\d+(?:\.\d+)+)$/i)
    strategy :github_latest
  end

  auto_updates true
  depends_on macos: ">= :monterey"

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
