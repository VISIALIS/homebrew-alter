class AlterCli < Formula
  desc "CLI tool for multi-chain EVM address classification"
  homepage "https://github.com/VISIALIS/alter"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/VISIALIS/alter/releases/download/v2.22.1/alter-cli-macos-arm64.tar.gz"
      sha256 "636a6931a475575ab677e40a1c851ae54db09cbd38ea06023147a7e4b170c045"
    end
    on_intel do
      url "https://github.com/VISIALIS/alter/releases/download/v2.22.1/alter-cli-macos-x64.tar.gz"
      sha256 "73d3b6fc93d47ef5a71289be29a9a2e109b3894dc1ce662555d2e5444611ea19"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/VISIALIS/alter/releases/download/v2.22.1/alter-cli-linux-arm64.tar.gz"
      sha256 "0df155d3eeda1e6ed22a41ead2acc70a5419e1fe76f53b947d16b291c867452d"
    end
    on_intel do
      url "https://github.com/VISIALIS/alter/releases/download/v2.22.1/alter-cli-linux-x64.tar.gz"
      sha256 "e3ccd2b673acc4c380a358800e58ceaeb2958d7e4b2024cc187817b843509790"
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
