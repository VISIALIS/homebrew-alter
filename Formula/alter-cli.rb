class AlterCli < Formula
  desc "CLI tool for multi-chain EVM address classification"
  homepage "https://github.com/VISIALIS/alter"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/VISIALIS/alter/releases/download/v2.17.1/alter-cli-macos-arm64.tar.gz"
      sha256 "727fb542fe948be32f931f6666ad174da8030e1bd8ddae5b29fcd92b3f935ab8"
    end
    on_intel do
      url "https://github.com/VISIALIS/alter/releases/download/v2.17.1/alter-cli-macos-x64.tar.gz"
      sha256 "a9835343ef09cf5d9b3edc3ed758e2c0eb640980a877807ac2b2ab042d1b7471"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/VISIALIS/alter/releases/download/v2.17.1/alter-cli-linux-arm64.tar.gz"
      sha256 "c765096bb62723d12bffdbf559edce621ea8bc6734198e09b92b558bb2e7956a"
    end
    on_intel do
      url "https://github.com/VISIALIS/alter/releases/download/v2.17.1/alter-cli-linux-x64.tar.gz"
      sha256 "f593095c4d5b56af578e594cd6aeb91174e7f574af0018cb6a06ba960d3f22c2"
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
