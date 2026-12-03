class AlterCli < Formula
  desc "CLI tool for multi-chain EVM address classification"
  homepage "https://github.com/VISIALIS/alter"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/VISIALIS/alter/releases/download/v2.4.1/alter-cli-macos-arm64.tar.gz"
      sha256 "17b447d7a9a0ba96faab7260431e7637b9739a01e40f66cbf4f616f6f8b3816c"
    end
    on_intel do
      url "https://github.com/VISIALIS/alter/releases/download/v2.4.1/alter-cli-macos-x64.tar.gz"
      sha256 "ed3eaa4668a928f9469932d01cd55262a13051fbd4c4e7cce99b0cd9145013e1"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/VISIALIS/alter/releases/download/v2.4.1/alter-cli-linux-arm64.tar.gz"
      sha256 "3b2a0f68b65ac1e9a43f9669b05c62f609a92d4174ede5b87b75a3a87c1cab99"
    end
    on_intel do
      url "https://github.com/VISIALIS/alter/releases/download/v2.4.1/alter-cli-linux-x64.tar.gz"
      sha256 "fe71074f6c6bb440fe555188d439ccd7364a03c9ed126acaa407bcb70d655d57"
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
