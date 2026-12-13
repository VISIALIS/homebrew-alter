class AlterCli < Formula
  desc "CLI tool for multi-chain EVM address classification"
  homepage "https://github.com/VISIALIS/alter"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/VISIALIS/alter/releases/download/v2.13.5/alter-cli-macos-arm64.tar.gz"
      sha256 "7e6e3a4cd3448582788961142639d4c90a18bffc97e33a635c5b0396dd29e792"
    end
    on_intel do
      url "https://github.com/VISIALIS/alter/releases/download/v2.13.5/alter-cli-macos-x64.tar.gz"
      sha256 "9bbba32ba2d8c74f8e20f2e1825b4f95d8e887dca8564c6731048b97871fe759"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/VISIALIS/alter/releases/download/v2.13.5/alter-cli-linux-arm64.tar.gz"
      sha256 "9b62d7bc01f127647a4796c94972f492a714d985038952c8e91903425295480a"
    end
    on_intel do
      url "https://github.com/VISIALIS/alter/releases/download/v2.13.5/alter-cli-linux-x64.tar.gz"
      sha256 "f41241bb5dbe19dfa511ed848ce0128423ca8f6cadaa2cbfec362d956b0b090e"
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
