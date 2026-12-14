cask "joxo" do
  arch arm: "aarch64", intel: "x64"

  version "1.0.26"
  sha256 arm:   "f9875ab21c95524a91bac884de5dab8d50a704001986a0fb093cdf3e9dce31cc",
         intel: "187b233c9a56f229a4a436337538a3e4ccabec75c6d073a7ee26e8db342e81bf"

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
