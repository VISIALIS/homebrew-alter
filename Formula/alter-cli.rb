class AlterCli < Formula
  desc "CLI tool for multi-chain EVM address classification"
  homepage "https://github.com/VISIALIS/alter"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/VISIALIS/alter/releases/download/v2.30.0/alter-cli-macos-arm64.tar.gz"
      sha256 "f52082969c42ec2262b1ed216bbebaed16a24c407c5580c246d5bad537ddcd4e"
    end
    on_intel do
      url "https://github.com/VISIALIS/alter/releases/download/v2.30.0/alter-cli-macos-x64.tar.gz"
      sha256 "6d89c9ea2c3629fad1ab96fe2ac82b2b2f4b93a00c45068999acf44c7c16e3f2"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/VISIALIS/alter/releases/download/v2.30.0/alter-cli-linux-arm64.tar.gz"
      sha256 "61a15cfbffe766ffcc70c07c1dbdf1410c739b45d082001c16e78e956c88f1b7"
    end
    on_intel do
      url "https://github.com/VISIALIS/alter/releases/download/v2.30.0/alter-cli-linux-x64.tar.gz"
      sha256 "3169cc0c92fc582b4a37702f07dcf474b813342cc7adb4a123a4c698007288c4"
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
