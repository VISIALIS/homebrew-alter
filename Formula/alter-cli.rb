class AlterCli < Formula
  desc "CLI tool for multi-chain EVM address classification"
  homepage "https://github.com/VISIALIS/alter"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/VISIALIS/alter/releases/download/v2.22.4/alter-cli-macos-arm64.tar.gz"
      sha256 "dd230fa69860beffcaf333a8afa1dffb05ca361ba73a03b8bc643dfe2e6fbde9"
    end
    on_intel do
      url "https://github.com/VISIALIS/alter/releases/download/v2.22.4/alter-cli-macos-x64.tar.gz"
      sha256 "879b348e1cd6f1a2fde2d2a432efb0c5fa3fecb2ef58e482bf8efcfeed53856a"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/VISIALIS/alter/releases/download/v2.22.4/alter-cli-linux-arm64.tar.gz"
      sha256 "805f30b8398814033da57a914f3ed9a4b662f2116989b5f2a6f1aec7f213ab73"
    end
    on_intel do
      url "https://github.com/VISIALIS/alter/releases/download/v2.22.4/alter-cli-linux-x64.tar.gz"
      sha256 "e88907a704b2dd322ed8f6e55b8c03187e564ec24a9c791a83b3a67a9897ebfb"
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
