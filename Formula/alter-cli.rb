class AlterCli < Formula
  desc "CLI tool for multi-chain EVM address classification"
  homepage "https://github.com/VISIALIS/alter"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/VISIALIS/alter/releases/download/v2.28.0/alter-cli-macos-arm64.tar.gz"
      sha256 "2fb2b4edf258cc3a1a779b082942602377dea8766a12350eb7b9c89990d6adc8"
    end
    on_intel do
      url "https://github.com/VISIALIS/alter/releases/download/v2.28.0/alter-cli-macos-x64.tar.gz"
      sha256 "f4c0f4797b13ab0795f728b60bf8b8fc2a4a550c88d3c3fc3d1e11b41859e002"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/VISIALIS/alter/releases/download/v2.28.0/alter-cli-linux-arm64.tar.gz"
      sha256 "fd409720bf245fb52e0aabeed1839d56103e9a1395c1608e77bc2c6816898ac9"
    end
    on_intel do
      url "https://github.com/VISIALIS/alter/releases/download/v2.28.0/alter-cli-linux-x64.tar.gz"
      sha256 "56a8027a24011e365fbc91e3c0f9957f62aeb3d8d2d3d06eaf215c98b9280999"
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
