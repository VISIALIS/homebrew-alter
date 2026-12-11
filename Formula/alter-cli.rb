class AlterCli < Formula
  desc "CLI tool for multi-chain EVM address classification"
  homepage "https://github.com/VISIALIS/alter"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/VISIALIS/alter/releases/download/v2.13.4/alter-cli-macos-arm64.tar.gz"
      sha256 "146df5e7cb6a3e24e86ffe238ad06daff11bfa0d540d8b006e618d29a15ac2bf"
    end
    on_intel do
      url "https://github.com/VISIALIS/alter/releases/download/v2.13.4/alter-cli-macos-x64.tar.gz"
      sha256 "05f0b1251ccbfca87ca154e600fec0efb272b7bb811f1c8923df81a86baade41"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/VISIALIS/alter/releases/download/v2.13.4/alter-cli-linux-arm64.tar.gz"
      sha256 "3b709133e2b600fa96f63e3361ecc4ca0c71d1ca530193b4f23516da37d9e2ce"
    end
    on_intel do
      url "https://github.com/VISIALIS/alter/releases/download/v2.13.4/alter-cli-linux-x64.tar.gz"
      sha256 "465e2d4110be1533b400e99f570c5a1f2d86eab78fcb4db95929e1d9ed68e489"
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
