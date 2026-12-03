class AlterCli < Formula
  desc "CLI tool for multi-chain EVM address classification"
  homepage "https://github.com/VISIALIS/alter"
  version "2.2.2"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/VISIALIS/alter/releases/download/v2.2.2/alter-cli-macos-arm64.tar.gz"
      sha256 "9efadaf25f22cde6eb6576858964317060fe5afa9aab36ea63b33ef7f926720e"
    end
    on_intel do
      url "https://github.com/VISIALIS/alter/releases/download/v2.2.2/alter-cli-macos-x64.tar.gz"
      sha256 "c3c63a8a9839c3e9cbb677d5c8a02f94caf28f44302aefa965e1491fe12514a9"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/VISIALIS/alter/releases/download/v2.2.2/alter-cli-linux-arm64.tar.gz"
      sha256 "93bff02a6f84df93bd3554891722bc2571462295edd400682372896caa55b943"
    end
    on_intel do
      url "https://github.com/VISIALIS/alter/releases/download/v2.2.2/alter-cli-linux-x64.tar.gz"
      sha256 "daf918c23a0297cb9a0006f682b8563a52157fdc2f3eee84c3ce99118c362b70"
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
