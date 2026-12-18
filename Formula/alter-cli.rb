class AlterCli < Formula
  desc "CLI tool for multi-chain EVM address classification"
  homepage "https://github.com/VISIALIS/alter"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/VISIALIS/alter/releases/download/v2.23.0/alter-cli-macos-arm64.tar.gz"
      sha256 "589870d4566332be6ef595405e553e6641d856be4cc9542c7c8b1cde99663ef7"
    end
    on_intel do
      url "https://github.com/VISIALIS/alter/releases/download/v2.23.0/alter-cli-macos-x64.tar.gz"
      sha256 "11a6e05135c49c3c7b59221ede08392445038e1be3b83c94f093c3346e238f85"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/VISIALIS/alter/releases/download/v2.23.0/alter-cli-linux-arm64.tar.gz"
      sha256 "02ad3f50945fbfc76afab317c3e0bbf39be85d3b4f8eccc3aad4f2eb2e4fa4ad"
    end
    on_intel do
      url "https://github.com/VISIALIS/alter/releases/download/v2.23.0/alter-cli-linux-x64.tar.gz"
      sha256 "bebed27dc225b469867aebd67fc22dafda735bebc0011a49b572693b5801390e"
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
