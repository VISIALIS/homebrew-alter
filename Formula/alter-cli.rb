class AlterCli < Formula
  desc "CLI tool for multi-chain EVM address classification"
  homepage "https://github.com/VISIALIS/alter"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/VISIALIS/alter/releases/download/v2.13.1/alter-cli-macos-arm64.tar.gz"
      sha256 "bafbb2336d06da1cac912cf3322405aaf27842bdbbcfa3197608f291414796af"
    end
    on_intel do
      url "https://github.com/VISIALIS/alter/releases/download/v2.13.1/alter-cli-macos-x64.tar.gz"
      sha256 "c9a98e909745e87d447baefdae9527283e8916596a08d3e213c5c9cac35f0bd0"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/VISIALIS/alter/releases/download/v2.13.1/alter-cli-linux-arm64.tar.gz"
      sha256 "0a6bcbca76c96fd885ce98a309379ad20e966ce4d2b38e98d0883738c6feef8d"
    end
    on_intel do
      url "https://github.com/VISIALIS/alter/releases/download/v2.13.1/alter-cli-linux-x64.tar.gz"
      sha256 "5711e65d876996fceab69f66a780a035897798dbe608bacd8bf5912a2aee4ae5"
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
