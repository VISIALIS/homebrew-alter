class AlterCli < Formula
  desc "CLI tool for multi-chain EVM address classification"
  homepage "https://github.com/VISIALIS/alter"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/VISIALIS/alter/releases/download/v2.24.3/alter-cli-macos-arm64.tar.gz"
      sha256 "8590f4bc4a5998a847767b14ab3c807d96372d6d4fa1899568203ac5c2c61566"
    end
    on_intel do
      url "https://github.com/VISIALIS/alter/releases/download/v2.24.3/alter-cli-macos-x64.tar.gz"
      sha256 "c93e84ffe3c4aa9c2763af409a9f44f88e9e31216cd5d90fe7bef162654933de"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/VISIALIS/alter/releases/download/v2.24.3/alter-cli-linux-arm64.tar.gz"
      sha256 "1a65ae11d8552484163a136dd63fd35dd20cf258c072073e74c621d9d20768c4"
    end
    on_intel do
      url "https://github.com/VISIALIS/alter/releases/download/v2.24.3/alter-cli-linux-x64.tar.gz"
      sha256 "011142882629895a42f1768a6013c563013188b03b5a8a208b3cc99a37827073"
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
