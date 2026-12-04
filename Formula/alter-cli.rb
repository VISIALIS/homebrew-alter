class AlterCli < Formula
  desc "CLI tool for multi-chain EVM address classification"
  homepage "https://github.com/VISIALIS/alter"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/VISIALIS/alter/releases/download/v2.4.6/alter-cli-macos-arm64.tar.gz"
      sha256 "7de0f8d522f67e77768a41a196aeb1b879104e6883898852e128c94868c72d34"
    end
    on_intel do
      url "https://github.com/VISIALIS/alter/releases/download/v2.4.6/alter-cli-macos-x64.tar.gz"
      sha256 "a77ce381e9809a4453e17f6239176469401cc3634256d7cdd57fcaba75010f2c"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/VISIALIS/alter/releases/download/v2.4.6/alter-cli-linux-arm64.tar.gz"
      sha256 "8de3e5370ef3b47b53fe0dad77861dca3cbefe758bf2cf6c49f195c977c64548"
    end
    on_intel do
      url "https://github.com/VISIALIS/alter/releases/download/v2.4.6/alter-cli-linux-x64.tar.gz"
      sha256 "213bdc6a6df05f284c8b74020f13fb0f0d3a42217e29aa2149a3a6b39c40d484"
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
