cask "hedgehog" do
  version "0.3.134"
  sha256 "5297e7d925cd1cdcbc2576fb1d379e3b151b7112c700d53b7703db2cdcc1fe8e"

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
  depends_on macos: ">= :monterey"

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
