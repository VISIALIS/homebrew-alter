class AlterCli < Formula
  desc "CLI tool for multi-chain EVM address classification"
  homepage "https://github.com/VISIALIS/alter"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/VISIALIS/alter/releases/download/v2.4.0/alter-cli-macos-arm64.tar.gz"
      sha256 "3054dcf272758ef51a8dee7a511bd360554e1ae0fd1f3922f9904c37ca90f303"
    end
    on_intel do
      url "https://github.com/VISIALIS/alter/releases/download/v2.4.0/alter-cli-macos-x64.tar.gz"
      sha256 "c0228de508a6282619654dd396ffdf426e35ab30774348190abc56093d549499"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/VISIALIS/alter/releases/download/v2.4.0/alter-cli-linux-arm64.tar.gz"
      sha256 "e56aaf637f6ddc3fd419684f2c3ed80e1e15e09400d9f22f41f3f70adf1c5f42"
    end
    on_intel do
      url "https://github.com/VISIALIS/alter/releases/download/v2.4.0/alter-cli-linux-x64.tar.gz"
      sha256 "a54f776c11d6387acac6082337d65b31dbe4a697c6fc02999cdbc416e837121e"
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
