class AlterCli < Formula
  desc "CLI tool for multi-chain EVM address classification"
  homepage "https://github.com/VISIALIS/alter"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/VISIALIS/alter/releases/download/v2.8.0/alter-cli-macos-arm64.tar.gz"
      sha256 "cce9e2856ac25ee266c9ddeccf317c9ce20ffb625ff35beee95057befe5e017f"
    end
    on_intel do
      url "https://github.com/VISIALIS/alter/releases/download/v2.8.0/alter-cli-macos-x64.tar.gz"
      sha256 "b9642d644bd253567d3af92b352a79529ca592496475d909d1d6498cdf4acf2b"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/VISIALIS/alter/releases/download/v2.8.0/alter-cli-linux-arm64.tar.gz"
      sha256 "22d365f35b39cbe54b84bc7ecc1762a30b52998f343506278e57421b827506a5"
    end
    on_intel do
      url "https://github.com/VISIALIS/alter/releases/download/v2.8.0/alter-cli-linux-x64.tar.gz"
      sha256 "8ecbf051ea1617168cbe850c5a1571c6ae403922136689bbd80b64a5fc304b06"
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
