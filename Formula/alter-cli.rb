class AlterCli < Formula
  desc "CLI tool for multi-chain EVM address classification"
  homepage "https://github.com/VISIALIS/alter"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/VISIALIS/alter/releases/download/v2.24.1/alter-cli-macos-arm64.tar.gz"
      sha256 "289eaf73cdd1ce152370f10c531087fa3c3086bf1e2fad006415aa0c3fad8b74"
    end
    on_intel do
      url "https://github.com/VISIALIS/alter/releases/download/v2.24.1/alter-cli-macos-x64.tar.gz"
      sha256 "ca6d52302c32ee4eb88a83b118571ddb8c791a0eb2a169e25ba339845005b436"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/VISIALIS/alter/releases/download/v2.24.1/alter-cli-linux-arm64.tar.gz"
      sha256 "0c124f931cc0801239076a0ef75068585a3c2e1ab0057a8685d94ca11426e452"
    end
    on_intel do
      url "https://github.com/VISIALIS/alter/releases/download/v2.24.1/alter-cli-linux-x64.tar.gz"
      sha256 "97da891b5db13c77d5c4e5167b27ed575d3ec4c336a0e9f1e078779956a95418"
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
