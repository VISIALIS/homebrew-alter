class AlterCli < Formula
  desc "CLI tool for multi-chain EVM address classification"
  homepage "https://github.com/VISIALIS/alter"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/VISIALIS/alter/releases/download/v2.17.0/alter-cli-macos-arm64.tar.gz"
      sha256 "ea44d2089a68beeb6211d0512c2e7202ef11c7cbb5146a9c87e756f7e06cc5f2"
    end
    on_intel do
      url "https://github.com/VISIALIS/alter/releases/download/v2.17.0/alter-cli-macos-x64.tar.gz"
      sha256 "29e4691c08345369c74c9573b83c6038974dee54ddc7f5bf77ae60332d0b53c7"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/VISIALIS/alter/releases/download/v2.17.0/alter-cli-linux-arm64.tar.gz"
      sha256 "7a9b79eb22ed43713afe48ce6261ca661a122065616cb6f847987c02666cf860"
    end
    on_intel do
      url "https://github.com/VISIALIS/alter/releases/download/v2.17.0/alter-cli-linux-x64.tar.gz"
      sha256 "d3145d7703ee33bb442992850cfce9fa153867162577f99e64814da1f611dd80"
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
