cask "hedgehog" do
  version "0.3.135"
  sha256 "74be08cd969a7cb22529f4252f18dc1106e75af4b25be391d83d8f36d196f134"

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
