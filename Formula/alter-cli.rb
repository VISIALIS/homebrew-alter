class AlterCli < Formula
  desc "CLI tool for multi-chain EVM address classification"
  homepage "https://github.com/VISIALIS/alter"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/VISIALIS/alter/releases/download/v2.13.0/alter-cli-macos-arm64.tar.gz"
      sha256 "ac13fa3b765fa16ac623e84b751d38af7b465c12f469f4176984d244c2ababa5"
    end
    on_intel do
      url "https://github.com/VISIALIS/alter/releases/download/v2.13.0/alter-cli-macos-x64.tar.gz"
      sha256 "848c1469002998061ab390ae21af4081aa3ec1ffc0af2e3cddf050fdf7f1028f"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/VISIALIS/alter/releases/download/v2.13.0/alter-cli-linux-arm64.tar.gz"
      sha256 "d670dde1d0d00ef9f10a4af79954bf43d18ee306b7ea088aff553faecfcd3c0c"
    end
    on_intel do
      url "https://github.com/VISIALIS/alter/releases/download/v2.13.0/alter-cli-linux-x64.tar.gz"
      sha256 "ae846fc1cac06021a17fa514bb84a04853e7fffc914a80b918dac1e302013b12"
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
