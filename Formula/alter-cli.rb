class AlterCli < Formula
  desc "CLI tool for multi-chain EVM address classification"
  homepage "https://github.com/VISIALIS/alter"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/VISIALIS/alter/releases/download/v2.4.3/alter-cli-macos-arm64.tar.gz"
      sha256 "4c2345fc68e2566a9a9c1e56ecd2560e6db8fdd4992d6e4f2ec53d8a37fd2489"
    end
    on_intel do
      url "https://github.com/VISIALIS/alter/releases/download/v2.4.3/alter-cli-macos-x64.tar.gz"
      sha256 "b25ccece923026d71063d024b0724d4d804e9e60a186c529be782a2f9671eec0"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/VISIALIS/alter/releases/download/v2.4.3/alter-cli-linux-arm64.tar.gz"
      sha256 "0e2416b5debc470d3b5d534a9fc40ae8b21736ff6f450a9a72efd3b452993805"
    end
    on_intel do
      url "https://github.com/VISIALIS/alter/releases/download/v2.4.3/alter-cli-linux-x64.tar.gz"
      sha256 "357e546f2be73b5b1580cd90038edc74662d32e9a4412467a35c46685c8e30ae"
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
