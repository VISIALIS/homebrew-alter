class AlterCli < Formula
  desc "CLI tool for multi-chain EVM address classification"
  homepage "https://github.com/VISIALIS/alter"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/VISIALIS/alter/releases/download/v2.3.1/alter-cli-macos-arm64.tar.gz"
      sha256 "4cf784b0b3534483b098ac0ecacdd9dbdaaff3de6f6b27fcc97a086ef678b9e6"
    end
    on_intel do
      url "https://github.com/VISIALIS/alter/releases/download/v2.3.1/alter-cli-macos-x64.tar.gz"
      sha256 "a223eff906d1b91107b5dabad1f93ecf118cb0db9a350406de9bc32f52644ca9"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/VISIALIS/alter/releases/download/v2.3.1/alter-cli-linux-arm64.tar.gz"
      sha256 "4ce971febfafbb7b9dd121d5286238d6023ca43eeeae2cfb8da8138796475fcd"
    end
    on_intel do
      url "https://github.com/VISIALIS/alter/releases/download/v2.3.1/alter-cli-linux-x64.tar.gz"
      sha256 "78fbe0f94d1b2163323dba34da290fd33832a2bdb11db2771dfa2c2548e8d243"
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
