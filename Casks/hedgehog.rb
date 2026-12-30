cask "hedgehog" do
  version "0.3.138"
  sha256 "c2b43c251207a9511f9b968c565054e8b2ec9c04e11ba2807a4978cc51de0750"

  url "https://askhedgehog.com/downloads/Hedgehog-Desktop-#{version}.dmg"
  name "Ask Hedgehog"
  name "Hedgehog"
  desc "AI agent with project memory, its own browser and local models"
  homepage "https://askhedgehog.com/"

  livecheck do
    url "https://askhedgehog.com/downloads/latest-mac.yml"
    strategy :electron_builder
  end

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :monterey

  app "Hedgehog.app"

  zap trash: [
    "~/Library/Application Support/Hedgehog",
    "~/Library/Caches/com.hedgehog.desktop",
    "~/Library/Caches/com.hedgehog.desktop.ShipIt",
    "~/Library/Caches/hedgehog-desktop-updater",
    "~/Library/HTTPStorages/com.hedgehog.desktop",
    "~/Library/Preferences/com.hedgehog.desktop.plist",
    "~/Library/Saved Application State/com.hedgehog.desktop.savedState",
  ]
end
