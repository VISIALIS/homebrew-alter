class AlterCli < Formula
  desc "CLI tool for multi-chain EVM address classification"
  homepage "https://github.com/VISIALIS/alter"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/VISIALIS/alter/releases/download/v2.4.11/alter-cli-macos-arm64.tar.gz"
      sha256 "abc4d5fe0267a71e843b334743315281f093eb93981c576a1188885a02c47e5d"
    end
    on_intel do
      url "https://github.com/VISIALIS/alter/releases/download/v2.4.11/alter-cli-macos-x64.tar.gz"
      sha256 "e5c2e073a09e8760f08829bd793d46b45638a43129b5ff359e95f751819202e0"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/VISIALIS/alter/releases/download/v2.4.11/alter-cli-linux-arm64.tar.gz"
      sha256 "80bf29be3757794aae0d422610b403eafe66dd54e4f26b2b998ee7bc9be28ea9"
    end
    on_intel do
      url "https://github.com/VISIALIS/alter/releases/download/v2.4.11/alter-cli-linux-x64.tar.gz"
      sha256 "3c72eb1e8785897b5d050d766229390fe88eaa78fc27e762ade9e277423feb38"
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
