class AlterCli < Formula
  desc "CLI tool for multi-chain EVM address classification"
  homepage "https://github.com/VISIALIS/alter"
  license "MIT"

  bottle do
    root_url "https://github.com/VISIALIS/alter/releases/download/v2.3.0"
    sha256                               arm64_tahoe:   "8cc227407721dd1f9123bcaec65e4e2c82a141835b87f9eca9dc80719bc1da23"
    sha256                               arm64_sequoia: "906ce0b7734718e756657388cf851d27c02991f8a397b28c3a9cadb71c1288ba"
    sha256 cellar: :any_skip_relocation, tahoe:         "658741a9ede51c5eea060df21b43964a5bacb0b9ffef95b52be43890d88d3f59"
    sha256 cellar: :any_skip_relocation, sequoia:       "e0af32525ae578a3f9b6ef059612bf381f7245118d938ef751431f4cc956c4c8"
  end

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
