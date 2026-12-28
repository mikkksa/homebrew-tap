cask "hedgehog" do
  version "0.3.136"
  sha256 "42c5f1c1122e97c7c4e7dd5741e9a9bf6317b568a5226fb3d45592f5d92c2230"

  url "https://askhedgehog.com/downloads/Hedgehog-Desktop-#{version}.dmg"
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
