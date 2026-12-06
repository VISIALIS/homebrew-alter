class AlterCli < Formula
  desc "CLI tool for multi-chain EVM address classification"
  homepage "https://github.com/VISIALIS/alter"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/VISIALIS/alter/releases/download/v2.6.1/alter-cli-macos-arm64.tar.gz"
      sha256 "7b0bc73278d957dcb4026cc67625f0501eb7f8937e758c3079f1fe893d079ab8"
    end
    on_intel do
      url "https://github.com/VISIALIS/alter/releases/download/v2.6.1/alter-cli-macos-x64.tar.gz"
      sha256 "69c90ed59a1c13730aae3fb809b062505fc547bff021c7f1b4be55d43e968386"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/VISIALIS/alter/releases/download/v2.6.1/alter-cli-linux-arm64.tar.gz"
      sha256 "0bb049cdfc1efeb58db695af550daf8ddd2a32cd55f95d0a7c157f1af94008e6"
    end
    on_intel do
      url "https://github.com/VISIALIS/alter/releases/download/v2.6.1/alter-cli-linux-x64.tar.gz"
      sha256 "452fb71c704b7f09dc192e5e3bb4b755df441607b031dff870b685caaa5e8220"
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
