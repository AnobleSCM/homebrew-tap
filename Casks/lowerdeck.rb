cask "lowerdeck" do
  version "1.7.3"
  sha256 "da5d12adfad16ad0f9306736cfdd9a08f216a2de4701b02023ba7f713c6450f5"

  url "https://lowerdeck.app/downloads/LowerDeck-#{version}.dmg"
  name "LowerDeck"
  desc "Local clipboard manager with Pinboards and offline OCR"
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
