class AlterCli < Formula
  desc "CLI tool for multi-chain EVM address classification"
  homepage "https://github.com/VISIALIS/alter"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/VISIALIS/alter/releases/download/v2.11.0/alter-cli-macos-arm64.tar.gz"
      sha256 "ce2827ee8a711b52154cbf3bf71251410b544cbc080225d3722a3fd060b1e30f"
    end
    on_intel do
      url "https://github.com/VISIALIS/alter/releases/download/v2.11.0/alter-cli-macos-x64.tar.gz"
      sha256 "d216c24f7038b0ed9b03356d98c6e064599ecf1e2f43560ef261b20b3bc89357"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/VISIALIS/alter/releases/download/v2.11.0/alter-cli-linux-arm64.tar.gz"
      sha256 "215780cdd7886cab7115e88f7c45c2812befd677c7bab45b7f8cdc72784183bb"
    end
    on_intel do
      url "https://github.com/VISIALIS/alter/releases/download/v2.11.0/alter-cli-linux-x64.tar.gz"
      sha256 "5cae09ecce9a3b8530287f910d8116a8237257630877b72ef805783ea0e9778f"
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
