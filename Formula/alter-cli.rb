class AlterCli < Formula
  desc "CLI tool for multi-chain EVM address classification"
  homepage "https://github.com/VISIALIS/alter"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/VISIALIS/alter/releases/download/v2.14.0/alter-cli-macos-arm64.tar.gz"
      sha256 "acdcab8d1a24b2f9fc218c6422af08faf5d7c5e3f8ce7efc0484f430d810e882"
    end
    on_intel do
      url "https://github.com/VISIALIS/alter/releases/download/v2.14.0/alter-cli-macos-x64.tar.gz"
      sha256 "6ded91931f508d90dba6f4e2b85996b01db002edb9e2fb5d1a966aa0b020cd53"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/VISIALIS/alter/releases/download/v2.14.0/alter-cli-linux-arm64.tar.gz"
      sha256 "dbb6e6d9b1f4d9ee0d153bff214b6e11ca3096cd2406e350ab9cc23489bb8896"
    end
    on_intel do
      url "https://github.com/VISIALIS/alter/releases/download/v2.14.0/alter-cli-linux-x64.tar.gz"
      sha256 "abb8d386084bc861ba34e526a0b33c9bd292c8db036decba2eaf002ae7b6c551"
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
