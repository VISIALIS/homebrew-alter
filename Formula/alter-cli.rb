class AlterCli < Formula
  desc "CLI tool for multi-chain EVM address classification"
  homepage "https://github.com/VISIALIS/alter"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/VISIALIS/alter/releases/download/v2.4.9/alter-cli-macos-arm64.tar.gz"
      sha256 "5fb0fbc24ec972a3babc80cb67ff169dce1bc537479eb514d04c116c39e6bb33"
    end
    on_intel do
      url "https://github.com/VISIALIS/alter/releases/download/v2.4.9/alter-cli-macos-x64.tar.gz"
      sha256 "d620c782ae3e0ac6182007454f628da9f2603a259880dd151bb76f715ece8894"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/VISIALIS/alter/releases/download/v2.4.9/alter-cli-linux-arm64.tar.gz"
      sha256 "2b135b634903b59cbfb160f898e63a1df9259b663b9aaa110527fda78f002ea1"
    end
    on_intel do
      url "https://github.com/VISIALIS/alter/releases/download/v2.4.9/alter-cli-linux-x64.tar.gz"
      sha256 "5c3fe696efdb401f59cf903ac54f63038731f1f9c2dc9bda6492952555fa9f79"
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
