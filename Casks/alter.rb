cask "alter" do
  version "2.2.0"
  sha256 "767f70b822f8f25209c7f9c31ae585697506d92684700e157e4ea280657a8995"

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
  #
  # `preflight` est déprécié en faveur de `preflight_steps`, mais la
  # migration est impossible ici, mesurée le 2026-12-02 sur Homebrew
  # 7.0.18 : (1) `preflight_steps` ne liste que des étapes déclaratives
  # (mkdir_p, move, run…) sans accès à l'inode ni calcul de SHA-256 ;
  # (2) passer le dossier extrait à `run` échoue, `chdir: :staged_path`
  # n'est pas résolu et le `cwd` d'une étape est un répertoire
  # temporaire sans `Alter.app` (sonde : `/private/tmp/s-…`) ;
  # (3) une directive `# rubocop:disable` est elle-même refusée par
  # `Style/DisableCopsWithinSourceCodeDirective`. Le contrôle
  # `brew style` signale donc cette seule exception, sans bloquer le
  # CD ; dette consignée pour une issue dédiée. Ne pas « corriger » en
  # remplaçant `preflight` par `preflight_steps` : le reçu disparaît.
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
