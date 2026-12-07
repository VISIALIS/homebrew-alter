class AlterCli < Formula
  desc "CLI tool for multi-chain EVM address classification"
  homepage "https://github.com/VISIALIS/alter"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/VISIALIS/alter/releases/download/v2.12.0/alter-cli-macos-arm64.tar.gz"
      sha256 "65635d64f9f0b0c695b8713d0a8f8fc691addf0a178005af5bb4572749495d5f"
    end
    on_intel do
      url "https://github.com/VISIALIS/alter/releases/download/v2.12.0/alter-cli-macos-x64.tar.gz"
      sha256 "2b0e9e6808fa1663a69453f33bd7437cd6cf663d502ed26c5cf5ecd582275e19"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/VISIALIS/alter/releases/download/v2.12.0/alter-cli-linux-arm64.tar.gz"
      sha256 "8d608a1a3d0fd91634ad9f2b01de077a64dfa811858c67442764b2beb156f26a"
    end
    on_intel do
      url "https://github.com/VISIALIS/alter/releases/download/v2.12.0/alter-cli-linux-x64.tar.gz"
      sha256 "dfb948effc83e19210f430ad41804704fb654cf96581112750d7926c76cd39a5"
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
