class AlterCli < Formula
  desc "CLI tool for multi-chain EVM address classification"
  homepage "https://github.com/VISIALIS/alter"
  version "2.2.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/VISIALIS/alter/releases/download/v2.2.0/alter-cli-macos-arm64.tar.gz"
      sha256 "0abe68fe54df213698b23bf2e362dedd106c648545440367825e703f8cac5ad1"
    end
    on_intel do
      url "https://github.com/VISIALIS/alter/releases/download/v2.2.0/alter-cli-macos-x64.tar.gz"
      sha256 "6bc0da6fcbec8419522b9aae4bd86717ed6f274824aca285b65a14c34e683800"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/VISIALIS/alter/releases/download/v2.2.0/alter-cli-linux-arm64.tar.gz"
      sha256 "bccb1dc5c640dda41cfa00eb0084b209a3096a5280953d36be45467319fbbfae"
    end
    on_intel do
      url "https://github.com/VISIALIS/alter/releases/download/v2.2.0/alter-cli-linux-x64.tar.gz"
      sha256 "dd68de6a0f4652157b7c58a035c171aaa72fe693d2da9e7fc0f5c3c65530cefe"
    end
  end

  def install
    bin.install "alter-cli"
    (bin/"alter").write <<~SH
      #!/bin/sh
      if [ "$1" = "mcp" ]; then
        if [ "$#" -eq 1 ] || [ "$2" = "--version" ] || [ "$2" = "-v" ] || [ "$2" = "--help" ] || [ "$2" = "-h" ] || [ "$2" = "update" ] || [ "$2" = "check-update" ]; then
          shift
          if command -v alter-mcp >/dev/null 2>&1; then
            exec alter-mcp "$@"
          fi
          echo "alter-mcp introuvable. Installez-le avec: brew install VISIALIS/alter/alter-mcp" >&2
          exit 127
        fi
      fi
      exec "#{bin}/alter-cli" "$@"
    SH
    chmod 0755, bin/"alter"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/alter-cli --version")
    assert_match version.to_s, shell_output("#{bin}/alter --version")
  end
end
