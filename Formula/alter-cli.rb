class AlterCli < Formula
  desc "CLI tool for multi-chain EVM address classification"
  homepage "https://github.com/VISIALIS/alter"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/VISIALIS/alter/releases/download/v2.13.2/alter-cli-macos-arm64.tar.gz"
      sha256 "fa57baa019d22334e7bfa9623269bb90ad10ae5812cb67a563be994151bad1da"
    end
    on_intel do
      url "https://github.com/VISIALIS/alter/releases/download/v2.13.2/alter-cli-macos-x64.tar.gz"
      sha256 "cd79277aa5dfcf597bab6460681cb343ebcda8d79d45596c8595482b757128f9"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/VISIALIS/alter/releases/download/v2.13.2/alter-cli-linux-arm64.tar.gz"
      sha256 "2b4432f71138ba6f28fce21ac0e722dfa9a9dcd2d5854510029d5dc81f4e9c33"
    end
    on_intel do
      url "https://github.com/VISIALIS/alter/releases/download/v2.13.2/alter-cli-linux-x64.tar.gz"
      sha256 "bc322dfc443f63e88383c9c9402e1a8d9c97130a5917e96876e149662c7c858f"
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
