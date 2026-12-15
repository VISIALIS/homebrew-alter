class AlterCli < Formula
  desc "CLI tool for multi-chain EVM address classification"
  homepage "https://github.com/VISIALIS/alter"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/VISIALIS/alter/releases/download/v2.20.0/alter-cli-macos-arm64.tar.gz"
      sha256 "32497cf88fd6420a540f1cc60b1622a858e08dce6ac962ff17e254ede660d0a6"
    end
    on_intel do
      url "https://github.com/VISIALIS/alter/releases/download/v2.20.0/alter-cli-macos-x64.tar.gz"
      sha256 "3a85c0678123768580ad4fbae9382e69fc705879c1bfa5c556e1549b512820c7"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/VISIALIS/alter/releases/download/v2.20.0/alter-cli-linux-arm64.tar.gz"
      sha256 "aad4f3449febe52367f7606fd071277d1822370bdaec1eb929e0fe47e64e7626"
    end
    on_intel do
      url "https://github.com/VISIALIS/alter/releases/download/v2.20.0/alter-cli-linux-x64.tar.gz"
      sha256 "ad523bd110d9af47f4b00914e88b67132fe244c2b8d92a67b2e861dd1631130a"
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
