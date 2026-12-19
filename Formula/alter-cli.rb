class AlterCli < Formula
  desc "CLI tool for multi-chain EVM address classification"
  homepage "https://github.com/VISIALIS/alter"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/VISIALIS/alter/releases/download/v2.25.0/alter-cli-macos-arm64.tar.gz"
      sha256 "3db556d15bcfeb019701a8fb78b72882190ee4dc22b01e89ecf2269418b422cf"
    end
    on_intel do
      url "https://github.com/VISIALIS/alter/releases/download/v2.25.0/alter-cli-macos-x64.tar.gz"
      sha256 "e02090455869f02171d6f36c52951fadf3fa88093960b88a20cef436b0968e20"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/VISIALIS/alter/releases/download/v2.25.0/alter-cli-linux-arm64.tar.gz"
      sha256 "e909ed909fd4887767fb29807e6f9ee9e4f8c65072eb553cd4b126a8000f982e"
    end
    on_intel do
      url "https://github.com/VISIALIS/alter/releases/download/v2.25.0/alter-cli-linux-x64.tar.gz"
      sha256 "d95c34de7a07ce6f8c87751d5940f05af684eb557e9eff932427dacecd51d636"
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
