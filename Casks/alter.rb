cask "alter" do
  version "2.0.5"
  sha256 "abd6a1b210eba9e08eeebcc33b8d89280bfb121b9412fec6e9d3815f95ba790d"

  url "https://github.com/VISIALIS/alter/releases/download/v2.0.5/Alter-2.0.5-macOS-Notarized.dmg"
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
