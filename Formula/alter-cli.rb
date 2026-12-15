class AlterCli < Formula
  desc "CLI tool for multi-chain EVM address classification"
  homepage "https://github.com/VISIALIS/alter"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/VISIALIS/alter/releases/download/v2.20.3/alter-cli-macos-arm64.tar.gz"
      sha256 "876e517d23cdab5c1e5a93a91055b4ddd53e2e0f50622b917a08cd36673f5d7f"
    end
    on_intel do
      url "https://github.com/VISIALIS/alter/releases/download/v2.20.3/alter-cli-macos-x64.tar.gz"
      sha256 "ed4fc7f8119ec511bfbefa833f0064005619718e29b19b0ebf2d57ed3800c238"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/VISIALIS/alter/releases/download/v2.20.3/alter-cli-linux-arm64.tar.gz"
      sha256 "b5ffd14b3ff5325112b39b4781adad09b13ca9b8dc5cbd58eddaed623ca89c2b"
    end
    on_intel do
      url "https://github.com/VISIALIS/alter/releases/download/v2.20.3/alter-cli-linux-x64.tar.gz"
      sha256 "823f2f4c2fc3ea1a2696418310c9aac3c2dd645525661798a9be10c7462804fd"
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
