cask "lowerdeck" do
  version "1.8.4"
  sha256 "17a693e5053abd1edb68bad454562bbc4a8182cf72686443b747f57c6afc849a"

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
