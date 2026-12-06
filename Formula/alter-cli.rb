class AlterCli < Formula
  desc "CLI tool for multi-chain EVM address classification"
  homepage "https://github.com/VISIALIS/alter"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/VISIALIS/alter/releases/download/v2.7.0/alter-cli-macos-arm64.tar.gz"
      sha256 "7570fe2194d3fe9a795070fd0591f61497d5a489c8d0b5ff151d66b6eb8a0a3c"
    end
    on_intel do
      url "https://github.com/VISIALIS/alter/releases/download/v2.7.0/alter-cli-macos-x64.tar.gz"
      sha256 "2e52988917ec326d67d887cc02fa5a9d08d54c727ee82ba5013fe9c9e5eea5df"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/VISIALIS/alter/releases/download/v2.7.0/alter-cli-linux-arm64.tar.gz"
      sha256 "5081139faa85618db5d90e4bb81738e8b292dfc8c0b1358002a45163c0c3512a"
    end
    on_intel do
      url "https://github.com/VISIALIS/alter/releases/download/v2.7.0/alter-cli-linux-x64.tar.gz"
      sha256 "0fb5662c3ae9569861bd52e8695c373e0213f9dc3fbf9dc2b2bb19e5dc819a88"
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
