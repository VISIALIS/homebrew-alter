class AlterCli < Formula
  desc "CLI tool for multi-chain EVM address classification"
  homepage "https://github.com/VISIALIS/alter"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/VISIALIS/alter/releases/download/v2.14.1/alter-cli-macos-arm64.tar.gz"
      sha256 "6ac6286e9867f416eaf6b6664f37a001dd9b3364a224ecc7d44a9966baec71fe"
    end
    on_intel do
      url "https://github.com/VISIALIS/alter/releases/download/v2.14.1/alter-cli-macos-x64.tar.gz"
      sha256 "cfa4368a2ebe0f22b77c3a89e244a60b4474c178548c55434e16251e94f49ce6"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/VISIALIS/alter/releases/download/v2.14.1/alter-cli-linux-arm64.tar.gz"
      sha256 "a0cc216984b03d240bb4b4f1b526c4fdbb7c7f5989f6c4ce1807d668226279dc"
    end
    on_intel do
      url "https://github.com/VISIALIS/alter/releases/download/v2.14.1/alter-cli-linux-x64.tar.gz"
      sha256 "fef88e32e5905c423e6b13c959a4b028d3398cb592d947d14028d3cf2bb057e0"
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
