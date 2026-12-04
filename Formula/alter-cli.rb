class AlterCli < Formula
  desc "CLI tool for multi-chain EVM address classification"
  homepage "https://github.com/VISIALIS/alter"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/VISIALIS/alter/releases/download/v2.4.5/alter-cli-macos-arm64.tar.gz"
      sha256 "957c56607bfff906cccd69f6cbbd0798a669131dd2cba9dd95db50c3c6cb4b06"
    end
    on_intel do
      url "https://github.com/VISIALIS/alter/releases/download/v2.4.5/alter-cli-macos-x64.tar.gz"
      sha256 "559e43977ab39ebfaa43ae68d3a84a96cb62c8c67c2c43f7d1cd13d2d450a8cc"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/VISIALIS/alter/releases/download/v2.4.5/alter-cli-linux-arm64.tar.gz"
      sha256 "8886d5c85bead8828d33ae3f1f523f3e19a6da078079c89e90dc70a2a0ef154d"
    end
    on_intel do
      url "https://github.com/VISIALIS/alter/releases/download/v2.4.5/alter-cli-linux-x64.tar.gz"
      sha256 "88f85e714a31d49f355815ddd18c621b39c60be9ff861cc2ab35b81561c5762b"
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
