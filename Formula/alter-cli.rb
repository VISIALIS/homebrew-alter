class AlterCli < Formula
  desc "CLI tool for multi-chain EVM address classification"
  homepage "https://github.com/VISIALIS/alter"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/VISIALIS/alter/releases/download/v2.4.8/alter-cli-macos-arm64.tar.gz"
      sha256 "c9ba5a4e27259edf9d8a17437a6c3ffeeaddd56bf28545cb017cb97e30601d6d"
    end
    on_intel do
      url "https://github.com/VISIALIS/alter/releases/download/v2.4.8/alter-cli-macos-x64.tar.gz"
      sha256 "18bae3bbb08cb5ca5e6a1b400df6ff02a952cbb59e22229fc7ccabf255d6809c"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/VISIALIS/alter/releases/download/v2.4.8/alter-cli-linux-arm64.tar.gz"
      sha256 "2445d6270d0cef51a1c62f44e191d93052763e3b86325d6ff64eb763d70d100a"
    end
    on_intel do
      url "https://github.com/VISIALIS/alter/releases/download/v2.4.8/alter-cli-linux-x64.tar.gz"
      sha256 "f91ada32a101c07ed9b49b4fa0ff893abeb8fcbe0bef7fb56eae0f2b5f2b0c6f"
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
