class AlterCli < Formula
  desc "CLI tool for multi-chain EVM address classification"
  homepage "https://github.com/VISIALIS/alter"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/VISIALIS/alter/releases/download/v2.23.2/alter-cli-macos-arm64.tar.gz"
      sha256 "be7458e36895e552e475f07b8c6f2ace5e6016fd1f5d395f06a718b3137263e4"
    end
    on_intel do
      url "https://github.com/VISIALIS/alter/releases/download/v2.23.2/alter-cli-macos-x64.tar.gz"
      sha256 "87287e08e0265054f964989676d6535da264ddf6b4cf6be3398fe59ed11cd051"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/VISIALIS/alter/releases/download/v2.23.2/alter-cli-linux-arm64.tar.gz"
      sha256 "7f9c9156c8610ae943b0efaec0f7112bcbf89920eb216493f4705430d13749fe"
    end
    on_intel do
      url "https://github.com/VISIALIS/alter/releases/download/v2.23.2/alter-cli-linux-x64.tar.gz"
      sha256 "69f5876b0d9f2f65e88b7ea69a68fe04476807aac280441e9bd7670f46674728"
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
