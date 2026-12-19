class AlterCli < Formula
  desc "CLI tool for multi-chain EVM address classification"
  homepage "https://github.com/VISIALIS/alter"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/VISIALIS/alter/releases/download/v2.23.1/alter-cli-macos-arm64.tar.gz"
      sha256 "ac4c4078b48415d2b158c383a8f2bbe4ec0a18c92c837cdfda0ee192e975b92e"
    end
    on_intel do
      url "https://github.com/VISIALIS/alter/releases/download/v2.23.1/alter-cli-macos-x64.tar.gz"
      sha256 "8576daec74c516e68090c1dc17f999e6f49adfe913fc00591302bf7331b11bee"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/VISIALIS/alter/releases/download/v2.23.1/alter-cli-linux-arm64.tar.gz"
      sha256 "fe31ab633fb1f49be3ad9d242c5445628c3634d53a3c0a0b93a2bbadeca763ca"
    end
    on_intel do
      url "https://github.com/VISIALIS/alter/releases/download/v2.23.1/alter-cli-linux-x64.tar.gz"
      sha256 "dcdc6ace3622fc7797f9d3b0dbfcc530c31e0026524013bae379feb488bc9df9"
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
