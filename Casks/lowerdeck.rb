cask "lowerdeck" do
  version "1.8.3"
  sha256 "49eb68369912b1f8a0f31bc3fbb9b2c6627563c3da01d7a344f7bc9b421f1c67"

  url "https://lowerdeck.app/downloads/LowerDeck-#{version}.dmg"
  name "LowerDeck"
  desc "Clipboard history with Pinboards and screenshot text search"
  homepage "https://lowerdeck.app/"

  livecheck do
    url "https://lowerdeck.app/appcast.xml"
    strategy :sparkle, &:short_version
  end

  auto_updates true
  depends_on macos: :sequoia

  app "LowerDeck.app"

  zap trash: [
    "~/Library/Application Support/LowerDeck",
    "~/Library/Caches/app.lowerdeck.LowerDeck",
    "~/Library/HTTPStorages/app.lowerdeck.LowerDeck",
    "~/Library/Preferences/app.lowerdeck.LowerDeck.plist",
    "~/Library/Saved Application State/app.lowerdeck.LowerDeck.savedState",
  ]
end
