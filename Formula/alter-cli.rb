class AlterCli < Formula
  desc "CLI tool for multi-chain EVM address classification"
  homepage "https://github.com/VISIALIS/alter"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/VISIALIS/alter/releases/download/v2.4.4/alter-cli-macos-arm64.tar.gz"
      sha256 "135a6fc78719f17867f109b953dd27f9a4f573a75559489e3588c499ceb29314"
    end
    on_intel do
      url "https://github.com/VISIALIS/alter/releases/download/v2.4.4/alter-cli-macos-x64.tar.gz"
      sha256 "355cce29add495d40470d90aa3ea8240ce3239513f5ca51a12c68ae8c36442a6"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/VISIALIS/alter/releases/download/v2.4.4/alter-cli-linux-arm64.tar.gz"
      sha256 "fdacc0e79edc45762293af9a3195fd3c0ab23b15e3a9939424126238a7aaa75d"
    end
    on_intel do
      url "https://github.com/VISIALIS/alter/releases/download/v2.4.4/alter-cli-linux-x64.tar.gz"
      sha256 "35fbd84b754f22b2cd86fb9fe564f32eca918081c78c0a7a73afe8c7c904ec37"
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
