class AlterCli < Formula
  desc "CLI tool for multi-chain EVM address classification"
  homepage "https://github.com/VISIALIS/alter"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/VISIALIS/alter/releases/download/v2.7.1/alter-cli-macos-arm64.tar.gz"
      sha256 "e525a650692c5c97a6b0f9e17f4559fc144b1fc75c6098e1029f61693636db3a"
    end
    on_intel do
      url "https://github.com/VISIALIS/alter/releases/download/v2.7.1/alter-cli-macos-x64.tar.gz"
      sha256 "15456a72995912a824aaf3b7abe7901a11d59b1e1406bd6a9db73bbe9882a13a"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/VISIALIS/alter/releases/download/v2.7.1/alter-cli-linux-arm64.tar.gz"
      sha256 "afb60a043f5f48a8959e726a45764783dbb66046dbd352b2e2b057540901f557"
    end
    on_intel do
      url "https://github.com/VISIALIS/alter/releases/download/v2.7.1/alter-cli-linux-x64.tar.gz"
      sha256 "eeaa28c385969f57cd63c2e6edaea2144678500be39516b155848a4ac7da38c0"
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
