class AlterCli < Formula
  desc "CLI tool for multi-chain EVM address classification"
  homepage "https://github.com/VISIALIS/alter"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/VISIALIS/alter/releases/download/v2.4.12/alter-cli-macos-arm64.tar.gz"
      sha256 "42c94e00cb0c16825ddf214c04db4ccf3db9ff1a021dba6a2a9e1d2246b55f2a"
    end
    on_intel do
      url "https://github.com/VISIALIS/alter/releases/download/v2.4.12/alter-cli-macos-x64.tar.gz"
      sha256 "1dec68996d56f8224a63bb3df8e42e0db0615efe3f265de3626e8cdc12eb25c8"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/VISIALIS/alter/releases/download/v2.4.12/alter-cli-linux-arm64.tar.gz"
      sha256 "c51e106ac43accfd2fcd1a5fa555ce694a2fd1d39979914b00eefed13227c854"
    end
    on_intel do
      url "https://github.com/VISIALIS/alter/releases/download/v2.4.12/alter-cli-linux-x64.tar.gz"
      sha256 "cf0c0d6dffc874a8b359fb21e3f1b025957c147649decf14428975115aee80f6"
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
