cask "joxo" do
  arch arm: "aarch64", intel: "x64"

  version "1.0.17"
  sha256 arm:   "f4238e1ca2ce9a350db53f4319b6a84b8e77fcb3a47a2a3047fc8fe0d2f45098",
         intel: "65200f496e3ee7dee916b20c7294d9a1fb9234e74133d03eeb94e21fe077fef1"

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
