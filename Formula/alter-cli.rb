class AlterCli < Formula
  desc "CLI tool for multi-chain EVM address classification"
  homepage "https://github.com/VISIALIS/alter"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/VISIALIS/alter/releases/download/v2.17.2/alter-cli-macos-arm64.tar.gz"
      sha256 "08ae73e5fa24525260b87753a3e8765349f8dfbe6710591d303cb9c2fa6f0378"
    end
    on_intel do
      url "https://github.com/VISIALIS/alter/releases/download/v2.17.2/alter-cli-macos-x64.tar.gz"
      sha256 "53be492f33232ff79e5bf1f0019b7d5da74ecbb3f599549a543c090c36b538a7"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/VISIALIS/alter/releases/download/v2.17.2/alter-cli-linux-arm64.tar.gz"
      sha256 "475d8a12326932d10902ca1bbc5bc50da5e957261008e05f4898a21dcd10477f"
    end
    on_intel do
      url "https://github.com/VISIALIS/alter/releases/download/v2.17.2/alter-cli-linux-x64.tar.gz"
      sha256 "6dd8074bd3f2e1a216a69bae51b76ba2ede20d923eb7410529417d6ba8b25475"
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
