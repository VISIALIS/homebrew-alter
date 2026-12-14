class AlterCli < Formula
  desc "CLI tool for multi-chain EVM address classification"
  homepage "https://github.com/VISIALIS/alter"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/VISIALIS/alter/releases/download/v2.16.0/alter-cli-macos-arm64.tar.gz"
      sha256 "6225c0569df72f3f85f9f2c92f5fcc5689f60d6e0cdae91f1fe30596be59c554"
    end
    on_intel do
      url "https://github.com/VISIALIS/alter/releases/download/v2.16.0/alter-cli-macos-x64.tar.gz"
      sha256 "3f740f612b1b40da1c13d345f34735f600e576b4c4da587a2ca8b32f6dbc7c40"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/VISIALIS/alter/releases/download/v2.16.0/alter-cli-linux-arm64.tar.gz"
      sha256 "6c7d277e777142291b7cbc58a0995de1c7d51635483c43d9b5040975b34e3e58"
    end
    on_intel do
      url "https://github.com/VISIALIS/alter/releases/download/v2.16.0/alter-cli-linux-x64.tar.gz"
      sha256 "4c3164acb8e607bd99bee0865983252e9a7bb13f5aa9c34d2576f9ed66832820"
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
