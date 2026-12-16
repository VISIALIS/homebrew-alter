class AlterCli < Formula
  desc "CLI tool for multi-chain EVM address classification"
  homepage "https://github.com/VISIALIS/alter"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/VISIALIS/alter/releases/download/v2.22.0/alter-cli-macos-arm64.tar.gz"
      sha256 "912e490761eff56614c5f7ac1ce2d145536f029d29843bf8bc21d5fca0e94f6f"
    end
    on_intel do
      url "https://github.com/VISIALIS/alter/releases/download/v2.22.0/alter-cli-macos-x64.tar.gz"
      sha256 "aa35d612ff8a8936d96e4c7e849e1235ac1d2e15483bd11606661d0e2be63862"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/VISIALIS/alter/releases/download/v2.22.0/alter-cli-linux-arm64.tar.gz"
      sha256 "fcfd0ae885a477ff399060dfe957630a773bc41d81925a37fc146f1ad4db0c8f"
    end
    on_intel do
      url "https://github.com/VISIALIS/alter/releases/download/v2.22.0/alter-cli-linux-x64.tar.gz"
      sha256 "16bedc9a514e5264ed0d6ec3bac4cb381361b347fbc418cf9dca7329ce397435"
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
