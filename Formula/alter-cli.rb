class AlterCli < Formula
  desc "CLI tool for multi-chain EVM address classification"
  homepage "https://github.com/VISIALIS/alter"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/VISIALIS/alter/releases/download/v2.22.2/alter-cli-macos-arm64.tar.gz"
      sha256 "b4561bf83d3b9f4d2cfec3300a760b43d064173293851878b0e786c42296c6de"
    end
    on_intel do
      url "https://github.com/VISIALIS/alter/releases/download/v2.22.2/alter-cli-macos-x64.tar.gz"
      sha256 "34ce2c39b108283cfd97b526b982ba723caa39687263b6a76b4e07702c09ea44"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/VISIALIS/alter/releases/download/v2.22.2/alter-cli-linux-arm64.tar.gz"
      sha256 "a261d8616231df467fe0ef027db8853038701a75dbf61cd31d724e9027079e27"
    end
    on_intel do
      url "https://github.com/VISIALIS/alter/releases/download/v2.22.2/alter-cli-linux-x64.tar.gz"
      sha256 "d52a863eda3061a85a6f6a31b509ce4d0d1bd9d236fcd261b1bc501cb07a7ba3"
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
