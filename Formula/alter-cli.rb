class AlterCli < Formula
  desc "CLI tool for multi-chain EVM address classification"
  homepage "https://github.com/VISIALIS/alter"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/VISIALIS/alter/releases/download/v2.6.0/alter-cli-macos-arm64.tar.gz"
      sha256 "f632c76c086e5fc40ff2caebbb76b508380e467c610bf837193d25cd3ffc99e0"
    end
    on_intel do
      url "https://github.com/VISIALIS/alter/releases/download/v2.6.0/alter-cli-macos-x64.tar.gz"
      sha256 "2562ca2b6d49b1cd387a8cd8554381f44605f0b0a5c5432f87f1df95e7327f19"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/VISIALIS/alter/releases/download/v2.6.0/alter-cli-linux-arm64.tar.gz"
      sha256 "c1ccebe23a79e5bfd2f6d30eed915c65135f265da65c4f4d4862f35b9cdeb9e2"
    end
    on_intel do
      url "https://github.com/VISIALIS/alter/releases/download/v2.6.0/alter-cli-linux-x64.tar.gz"
      sha256 "e382d81c34e31f436fc8ddccf557c5ed0df8986f336277ebfd231b98a3074197"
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
