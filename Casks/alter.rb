cask "alter" do
  version "2.18.0"
  sha256 "7184348bed8bbd36c5b72fa6a1060dd3b246a8fe1f56f1236cce7b9d88300e22"

  url "https://github.com/VISIALIS/alter/releases/download/v#{version}/Alter-#{version}-macOS-Notarized.dmg"
  name "Alter"
  desc "Multi-chain EVM address classification desktop app"
  homepage "https://github.com/VISIALIS/alter"

  depends_on :macos

  app "Alter.app"

  # Reçu de provenance lié à l'instance installée. Il est écrit
  # sur l'artefact extrait avant tout déplacement ; une app déjà
  # présente (--adopt) n'est jamais marquée. L'identité du fichier
  # distingue cette installation d'une copie du même DMG.
  preflight do
    require "digest"
    require "json"

    staged = staged_path/"Alter.app/Contents/MacOS/Alter"
    installed = appdir/"Alter.app/Contents/MacOS/Alter"
    next unless staged.exist?

    stat = staged.stat
    receipt = {
      "schema"   => "1",
      "path"     => installed.to_s,
      "identity" => "#{stat.ino}:#{stat.birthtime.to_i}:#{stat.birthtime.nsec}",
      "version"  => version.to_s,
      "sha256"   => Digest::SHA256.file(staged).hexdigest,
    }
    system_command("/usr/bin/xattr",
                   args:         ["-w", "com.visialis.alter.homebrew-install", receipt.to_json, staged.to_s],
                   print_stderr: false)
  end

  zap trash: [
    "~/Library/Application Support/com.visialis.alter",
    "~/Library/Preferences/com.visialis.alter.plist",
  ]
end
