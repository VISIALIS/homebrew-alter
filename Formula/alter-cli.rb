class AlterCli < Formula
  desc "CLI tool for multi-chain EVM address classification"
  homepage "https://github.com/VISIALIS/alter"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/VISIALIS/alter/releases/download/v2.15.0/alter-cli-macos-arm64.tar.gz"
      sha256 "52a1ee3ded2eed2e3c5715f18f5d47c35e0e791961e5ce1862246ea112393096"
    end
    on_intel do
      url "https://github.com/VISIALIS/alter/releases/download/v2.15.0/alter-cli-macos-x64.tar.gz"
      sha256 "43e7cf64d2623545166964138212e2f924bbcec91624f35c42ffa6525afc04ac"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/VISIALIS/alter/releases/download/v2.15.0/alter-cli-linux-arm64.tar.gz"
      sha256 "d33d6aa6bf9626a586a80b715874e141450a4a1d6fce1776ef355e3f61715645"
    end
    on_intel do
      url "https://github.com/VISIALIS/alter/releases/download/v2.15.0/alter-cli-linux-x64.tar.gz"
      sha256 "3cd69c5b15310ecffd7e17b05977aa395643264765a7325204734ee00f0638d3"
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
