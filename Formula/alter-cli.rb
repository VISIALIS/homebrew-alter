class AlterCli < Formula
  desc "CLI tool for multi-chain EVM address classification"
  homepage "https://github.com/VISIALIS/alter"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/VISIALIS/alter/releases/download/v2.24.4/alter-cli-macos-arm64.tar.gz"
      sha256 "386aa0dc6e8e9e6fbc70f6465e5c69ec75b470111621778697df94a84da45e92"
    end
    on_intel do
      url "https://github.com/VISIALIS/alter/releases/download/v2.24.4/alter-cli-macos-x64.tar.gz"
      sha256 "1eb2f1e7130c5532406307e00bba749604190fb3c1e4dd222acccb493a58ba73"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/VISIALIS/alter/releases/download/v2.24.4/alter-cli-linux-arm64.tar.gz"
      sha256 "e91bdabf0c220c928699aead6826860ca4415ef658894d2b91ba127cc6b234a8"
    end
    on_intel do
      url "https://github.com/VISIALIS/alter/releases/download/v2.24.4/alter-cli-linux-x64.tar.gz"
      sha256 "1df6bc2ec03d55c509908d6cef4778ac9842d83c352ecc39eccdf13504d76886"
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
