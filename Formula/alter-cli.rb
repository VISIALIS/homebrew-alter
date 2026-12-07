class AlterCli < Formula
  desc "CLI tool for multi-chain EVM address classification"
  homepage "https://github.com/VISIALIS/alter"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/VISIALIS/alter/releases/download/v2.10.0/alter-cli-macos-arm64.tar.gz"
      sha256 "36bb364e528f6999ecc0eab4ba5d409e21d437f93d7ee5162ac9d34bc22c45d2"
    end
    on_intel do
      url "https://github.com/VISIALIS/alter/releases/download/v2.10.0/alter-cli-macos-x64.tar.gz"
      sha256 "4c622c9adca0adc50ed609d1dbd3664061ecb4597981bcc9c98d8f3bca762370"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/VISIALIS/alter/releases/download/v2.10.0/alter-cli-linux-arm64.tar.gz"
      sha256 "4bac8be25c840583e3daff1bb6d1444130c0851b08a602484eea3cd59777cf2a"
    end
    on_intel do
      url "https://github.com/VISIALIS/alter/releases/download/v2.10.0/alter-cli-linux-x64.tar.gz"
      sha256 "614b734013ba93ec75a31bf9aa9bf1ae98dc459cf83cd5d071d062dd2b89d1a1"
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
