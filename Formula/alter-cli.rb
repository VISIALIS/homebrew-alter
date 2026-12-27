class AlterCli < Formula
  desc "CLI tool for multi-chain EVM address classification"
  homepage "https://github.com/VISIALIS/alter"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/VISIALIS/alter/releases/download/v2.27.0/alter-cli-macos-arm64.tar.gz"
      sha256 "2ba9eee396c67fd02362f51540c5d8d698c798f5ce6053c35e29762efe9d2b85"
    end
    on_intel do
      url "https://github.com/VISIALIS/alter/releases/download/v2.27.0/alter-cli-macos-x64.tar.gz"
      sha256 "31bc763a6d9df626737b5a7f19626fb223ebd21ceafd9a10cec4cfa9c661740d"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/VISIALIS/alter/releases/download/v2.27.0/alter-cli-linux-arm64.tar.gz"
      sha256 "e8cdd126587be2c7f81c5846d16c0113b06ed585c81c20a8efa28bf201321698"
    end
    on_intel do
      url "https://github.com/VISIALIS/alter/releases/download/v2.27.0/alter-cli-linux-x64.tar.gz"
      sha256 "7aa98aa4775075ddf2804cea5e9829da3616e9789a8ae85914e7292d7125a896"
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
