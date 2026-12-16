class AlterCli < Formula
  desc "CLI tool for multi-chain EVM address classification"
  homepage "https://github.com/VISIALIS/alter"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/VISIALIS/alter/releases/download/v2.21.0/alter-cli-macos-arm64.tar.gz"
      sha256 "1c04dd9b0c31afc90a58c79b4fae9ef723bd394914dbd9b52fc7ee8456b92237"
    end
    on_intel do
      url "https://github.com/VISIALIS/alter/releases/download/v2.21.0/alter-cli-macos-x64.tar.gz"
      sha256 "e44781047d30aaa34461485a502e3d2cbaed68c38db78c5c508d494eb2e429ad"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/VISIALIS/alter/releases/download/v2.21.0/alter-cli-linux-arm64.tar.gz"
      sha256 "e6a9342536011d25ef59b6b53595908e344c17287326e6e63f60c8a31ac8bb9d"
    end
    on_intel do
      url "https://github.com/VISIALIS/alter/releases/download/v2.21.0/alter-cli-linux-x64.tar.gz"
      sha256 "453239876413af548387622a1bd7290386e90c8488f816e3ba5ea9b9d2a33209"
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
