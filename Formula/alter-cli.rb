class AlterCli < Formula
  desc "CLI tool for multi-chain EVM address classification"
  homepage "https://github.com/VISIALIS/alter"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/VISIALIS/alter/releases/download/v2.13.3/alter-cli-macos-arm64.tar.gz"
      sha256 "fd5f3fb7fc3db038c2ec635e7d58c2c71d1d42549798b465e399132eba3dd384"
    end
    on_intel do
      url "https://github.com/VISIALIS/alter/releases/download/v2.13.3/alter-cli-macos-x64.tar.gz"
      sha256 "8231519f903432c9758cd2cee9d26c63d3196d397aaa6eb38716bf5d8fec8755"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/VISIALIS/alter/releases/download/v2.13.3/alter-cli-linux-arm64.tar.gz"
      sha256 "53ae9fb78c7a1fa1208b4aa60c851e63d07a365da6241548dceb4b6dc9590942"
    end
    on_intel do
      url "https://github.com/VISIALIS/alter/releases/download/v2.13.3/alter-cli-linux-x64.tar.gz"
      sha256 "04ce91e8c96fe716c2206a8a2105a1ac51fcbf0c53fe7cb1e41433dede9e03db"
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
