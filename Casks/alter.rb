cask "alter" do
  version "2.1.0"
  sha256 "173a525a36defe1c1977fd8cd4b4207919394a0a522fa9566a3c6f75728e67f2"

  url "https://github.com/VISIALIS/alter/releases/download/v2.1.0/Alter-2.1.0-macOS-Notarized.dmg"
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
