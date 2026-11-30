cask "alter" do
  version "2.1.1"
  sha256 "50d6c11b1bc35506311456d72470c7368856e6950b031b948220f98f07b0f2eb"

  url "https://github.com/VISIALIS/alter/releases/download/v2.1.1/Alter-2.1.1-macOS-Notarized.dmg"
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
