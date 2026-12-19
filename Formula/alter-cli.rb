class AlterCli < Formula
  desc "CLI tool for multi-chain EVM address classification"
  homepage "https://github.com/VISIALIS/alter"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/VISIALIS/alter/releases/download/v2.24.2/alter-cli-macos-arm64.tar.gz"
      sha256 "2ad80b5f46db9c9453637dcfebeb599af020980ee6f805e6ed19034ae6c5f53c"
    end
    on_intel do
      url "https://github.com/VISIALIS/alter/releases/download/v2.24.2/alter-cli-macos-x64.tar.gz"
      sha256 "fda1e38c8c66a55368f4878c2e2dff6f4ec0abf0f588f2117b940125aaa65c6e"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/VISIALIS/alter/releases/download/v2.24.2/alter-cli-linux-arm64.tar.gz"
      sha256 "1f01e2203d55a52c0b1369b027d47b2847346cf44400ea904e7af47b878756ec"
    end
    on_intel do
      url "https://github.com/VISIALIS/alter/releases/download/v2.24.2/alter-cli-linux-x64.tar.gz"
      sha256 "e5a1be98271bbe52e20839952ee8b6b2b6e61bdfc38fbbe51054adbc10b484c7"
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
