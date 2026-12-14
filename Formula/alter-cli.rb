class AlterCli < Formula
  desc "CLI tool for multi-chain EVM address classification"
  homepage "https://github.com/VISIALIS/alter"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/VISIALIS/alter/releases/download/v2.13.6/alter-cli-macos-arm64.tar.gz"
      sha256 "c841e9bff5f0ab2392a17a5688c1e6927ecb5e9e356e51c978967410bc64d3e0"
    end
    on_intel do
      url "https://github.com/VISIALIS/alter/releases/download/v2.13.6/alter-cli-macos-x64.tar.gz"
      sha256 "f5c29510f39fcb834a767c90f89d43f3031e48a1446453dfcca5255ad95a0d91"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/VISIALIS/alter/releases/download/v2.13.6/alter-cli-linux-arm64.tar.gz"
      sha256 "b72df0b9245a6c1e6a4ab5be79f7c0f47c5ed302ee8134fabcafbb166bb16ea4"
    end
    on_intel do
      url "https://github.com/VISIALIS/alter/releases/download/v2.13.6/alter-cli-linux-x64.tar.gz"
      sha256 "284f437231fbe5292e31c384e9c7fb1fa47563ced61b39928f3c053638155b65"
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
