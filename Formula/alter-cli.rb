class AlterCli < Formula
  desc "CLI tool for multi-chain EVM address classification"
  homepage "https://github.com/VISIALIS/alter"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/VISIALIS/alter/releases/download/v2.9.0/alter-cli-macos-arm64.tar.gz"
      sha256 "b5776bf2d9e97a791c636f96858f9778edafe6b6a1e5a4094327446c4c9eda8b"
    end
    on_intel do
      url "https://github.com/VISIALIS/alter/releases/download/v2.9.0/alter-cli-macos-x64.tar.gz"
      sha256 "817fd03c3d85239cc2e221ec846dc4602dc67b0d9a3d9bb035c7edea9a3ace86"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/VISIALIS/alter/releases/download/v2.9.0/alter-cli-linux-arm64.tar.gz"
      sha256 "98520f6b91142e3bcb8f25446723413b40e52ed3a1349bcbcf3eea5455e04b96"
    end
    on_intel do
      url "https://github.com/VISIALIS/alter/releases/download/v2.9.0/alter-cli-linux-x64.tar.gz"
      sha256 "b3e57335c0d575ac874d2ad7f3a367ffec2e4a7a542ddd58c6cf80e6d387c150"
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
