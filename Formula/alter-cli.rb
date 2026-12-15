class AlterCli < Formula
  desc "CLI tool for multi-chain EVM address classification"
  homepage "https://github.com/VISIALIS/alter"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/VISIALIS/alter/releases/download/v2.18.1/alter-cli-macos-arm64.tar.gz"
      sha256 "7dc7c06fad0f06f4b353c46f900b8fde32c48fedec891883a3cb11fa201ecdd2"
    end
    on_intel do
      url "https://github.com/VISIALIS/alter/releases/download/v2.18.1/alter-cli-macos-x64.tar.gz"
      sha256 "51ebf5bc9f374e74084e4c0b1e99c3ab38f58f74dadac2b98b0d9a4dbcc55689"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/VISIALIS/alter/releases/download/v2.18.1/alter-cli-linux-arm64.tar.gz"
      sha256 "e1a68ac470b923cacd631a79d82ff954f6fc42fb6535427b50fc1206d9ca5b7c"
    end
    on_intel do
      url "https://github.com/VISIALIS/alter/releases/download/v2.18.1/alter-cli-linux-x64.tar.gz"
      sha256 "62bd33a1378970a154e59caca170185f93be2756a2faac84758c5254be21cb2f"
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
