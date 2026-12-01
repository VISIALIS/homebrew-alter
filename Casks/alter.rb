cask "alter" do
  version "2.1.3"
  sha256 "88115ce08723229e839ef4c1331a656184a875bfbcd91288d35f9860e4b2eeb6"

  url "https://github.com/VISIALIS/alter/releases/download/v2.1.3/Alter-2.1.3-macOS-Notarized.dmg"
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
