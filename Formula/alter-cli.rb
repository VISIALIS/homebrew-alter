class AlterCli < Formula
  desc "CLI tool for multi-chain EVM address classification"
  homepage "https://github.com/VISIALIS/alter"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/VISIALIS/alter/releases/download/v2.22.6/alter-cli-macos-arm64.tar.gz"
      sha256 "0b5274de7cf7436efb1a9689154ec3288ebdcecc6f400354ebe3a3a812edd8a6"
    end
    on_intel do
      url "https://github.com/VISIALIS/alter/releases/download/v2.22.6/alter-cli-macos-x64.tar.gz"
      sha256 "cfb11afcdc2313bdb4ee6689ed51532b97d8e984f4d7a2170d58e1cb809aa047"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/VISIALIS/alter/releases/download/v2.22.6/alter-cli-linux-arm64.tar.gz"
      sha256 "ff9e599188f143d8a42c2254c2493a6ee416770720e3e37a4e3f43cdaef6f7e0"
    end
    on_intel do
      url "https://github.com/VISIALIS/alter/releases/download/v2.22.6/alter-cli-linux-x64.tar.gz"
      sha256 "fdaf283855963d899117d0d50b0c9ebfce41a6d3f30158a4594a322f09e5d384"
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
