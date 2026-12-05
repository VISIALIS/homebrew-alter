class AlterCli < Formula
  desc "CLI tool for multi-chain EVM address classification"
  homepage "https://github.com/VISIALIS/alter"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/VISIALIS/alter/releases/download/v2.5.0/alter-cli-macos-arm64.tar.gz"
      sha256 "0700fce2747a51facc25226ea6c33e91270832b2c8640ae86df28f085bc09ef4"
    end
    on_intel do
      url "https://github.com/VISIALIS/alter/releases/download/v2.5.0/alter-cli-macos-x64.tar.gz"
      sha256 "a26c4fd182a84fe3428f9ad415632f09fac60786edd7662e2790f844cb416a87"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/VISIALIS/alter/releases/download/v2.5.0/alter-cli-linux-arm64.tar.gz"
      sha256 "3a1b52a7b4b4fe7214181ff038f74b4fdb39f2f4ea2e9929fb2b7c1e27a53bf1"
    end
    on_intel do
      url "https://github.com/VISIALIS/alter/releases/download/v2.5.0/alter-cli-linux-x64.tar.gz"
      sha256 "520766c795bbaf04b39fcee234a19f109cb9c533ae16aa9639b6da0624ea1546"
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
