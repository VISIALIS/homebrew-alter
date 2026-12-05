class AlterCli < Formula
  desc "CLI tool for multi-chain EVM address classification"
  homepage "https://github.com/VISIALIS/alter"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/VISIALIS/alter/releases/download/v2.4.10/alter-cli-macos-arm64.tar.gz"
      sha256 "93ab4aed6b666a1703632c47699d4cbad02108ef604141dcd61668517cb7418d"
    end
    on_intel do
      url "https://github.com/VISIALIS/alter/releases/download/v2.4.10/alter-cli-macos-x64.tar.gz"
      sha256 "f0d74af573f6a3cd7aa4246f75bf783f998c6624ad42b0dd074384f015149c32"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/VISIALIS/alter/releases/download/v2.4.10/alter-cli-linux-arm64.tar.gz"
      sha256 "10f5276871a0260f4a062ddf31e4af9519e6629cd0227a8b555a246b80ed9947"
    end
    on_intel do
      url "https://github.com/VISIALIS/alter/releases/download/v2.4.10/alter-cli-linux-x64.tar.gz"
      sha256 "e0f2f76a5d167182b46cad633d23d824e1f1316d1a80d7c8e8cf92d2aad1fbaf"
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
