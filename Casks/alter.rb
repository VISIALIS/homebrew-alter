cask "alter" do
  version "2.1.2"
  sha256 "f4a9237d47bb1605e7b5245f859f717980b9c432e3b067026edb89e83ce3a62e"

  url "https://github.com/VISIALIS/alter/releases/download/v2.1.2/Alter-2.1.2-macOS-Notarized.dmg"
  name "Alter"
  desc "Multi-chain EVM address classification desktop app"
  homepage "https://github.com/VISIALIS/alter"

  depends_on :macos

  app "Alter.app"

  zap trash: [
    "~/Library/Application Support/com.visialis.alter",
    "~/Library/Preferences/com.visialis.alter.plist",
  ]
end
