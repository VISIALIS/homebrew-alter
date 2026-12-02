class AlterCli < Formula
  desc "CLI tool for multi-chain EVM address classification"
  homepage "https://github.com/VISIALIS/alter"
  version "2.2.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/VISIALIS/alter/releases/download/v2.2.0/alter-cli-macos-arm64.tar.gz"
      sha256 "ae8667e4d5dce337ea7b45cdce4ea80cc83d67c0da5b68a7e10a3a5ce59e5d0a"
    end
    on_intel do
      url "https://github.com/VISIALIS/alter/releases/download/v2.2.0/alter-cli-macos-x64.tar.gz"
      sha256 "6c25fea275075132146e5cc75b53885793d438242245ec30872aad7fd9764480"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/VISIALIS/alter/releases/download/v2.2.0/alter-cli-linux-arm64.tar.gz"
      sha256 "cbeaf0a5021586300a70f7cc0f155d537557af3e5987209c8e54225d11ed464c"
    end
    on_intel do
      url "https://github.com/VISIALIS/alter/releases/download/v2.2.0/alter-cli-linux-x64.tar.gz"
      sha256 "5c04a7d44181e2982ed9d14543f5a9c5e0cb398ff118d849675b18ee73795b0b"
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
