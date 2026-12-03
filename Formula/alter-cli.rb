class AlterCli < Formula
  desc "CLI tool for multi-chain EVM address classification"
  homepage "https://github.com/VISIALIS/alter"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/VISIALIS/alter/releases/download/v2.3.0/alter-cli-macos-arm64.tar.gz"
      sha256 "3cb60e28acd01b559559fd44b1bc8c8192d3f6e72806ed8e7e71360dfde99550"
    end
    on_intel do
      url "https://github.com/VISIALIS/alter/releases/download/v2.3.0/alter-cli-macos-x64.tar.gz"
      sha256 "2b6c3f3767737e3e1823d8f764557cffd4448d5c82e7dc01ce0caa5f012be336"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/VISIALIS/alter/releases/download/v2.3.0/alter-cli-linux-arm64.tar.gz"
      sha256 "7125a1b43b6ae36f5483ef5f7d0335fd836f343e1c85170c521ffe082af64606"
    end
    on_intel do
      url "https://github.com/VISIALIS/alter/releases/download/v2.3.0/alter-cli-linux-x64.tar.gz"
      sha256 "90f89e82ed78b2ec7242310c02e555d37eea8ce2b472916b2b8885983539de16"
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
