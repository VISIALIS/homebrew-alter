class AlterCli < Formula
  desc "CLI tool for multi-chain EVM address classification"
  homepage "https://github.com/VISIALIS/alter"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/VISIALIS/alter/releases/download/v2.18.0/alter-cli-macos-arm64.tar.gz"
      sha256 "d5627a9d0304b5e3b8809ab109f1bd58a307fee3879bdb291ddde1c08833d053"
    end
    on_intel do
      url "https://github.com/VISIALIS/alter/releases/download/v2.18.0/alter-cli-macos-x64.tar.gz"
      sha256 "46ddaee1cc2f026e1617dea537859381aa89bb8af27393be6aa974e89f78be83"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/VISIALIS/alter/releases/download/v2.18.0/alter-cli-linux-arm64.tar.gz"
      sha256 "6a034d02bc47f3a131bc54a1ffd371e88cea608ff3a7e82490c701971052ff63"
    end
    on_intel do
      url "https://github.com/VISIALIS/alter/releases/download/v2.18.0/alter-cli-linux-x64.tar.gz"
      sha256 "0a58302deddcd45015923eaf3cab03d247a3f144ff579a58eed10339c9e7cc22"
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
