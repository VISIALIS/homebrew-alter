class AlterCli < Formula
  desc "CLI tool for multi-chain EVM address classification"
  homepage "https://github.com/VISIALIS/alter"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/VISIALIS/alter/releases/download/v2.11.1/alter-cli-macos-arm64.tar.gz"
      sha256 "97545b5256f91f738aac2016e2e878b5edf37c584970b57df4c967cc5ecdf159"
    end
    on_intel do
      url "https://github.com/VISIALIS/alter/releases/download/v2.11.1/alter-cli-macos-x64.tar.gz"
      sha256 "8f840a1af8841121603d51c02fa2124ae5327e87a1683f722b3159ff90a196fe"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/VISIALIS/alter/releases/download/v2.11.1/alter-cli-linux-arm64.tar.gz"
      sha256 "4916df6055917a6f78c8daa785a76a9e8818c1ee4ef16f1d30efff61e0439552"
    end
    on_intel do
      url "https://github.com/VISIALIS/alter/releases/download/v2.11.1/alter-cli-linux-x64.tar.gz"
      sha256 "2b4b7b66e868bb544081fba1cbb61e4e6c9015eccd8e7034c4997278e43994a5"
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
