class AlterCli < Formula
  desc "CLI tool for multi-chain EVM address classification"
  homepage "https://github.com/VISIALIS/alter"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/VISIALIS/alter/releases/download/v2.26.0/alter-cli-macos-arm64.tar.gz"
      sha256 "2b227072fbac30ac56afca79d25698cfab029bab8f4ae4e64ccf28a47eafe4a0"
    end
    on_intel do
      url "https://github.com/VISIALIS/alter/releases/download/v2.26.0/alter-cli-macos-x64.tar.gz"
      sha256 "30fde549f60ed8e3ba3b32e27a186fe0f3a14677f8605767716e3d7acaff4409"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/VISIALIS/alter/releases/download/v2.26.0/alter-cli-linux-arm64.tar.gz"
      sha256 "db6b26fd2bd9dbf0dfca2eda08b970e6f9f2af001257a66eacb8ab85f3ce7129"
    end
    on_intel do
      url "https://github.com/VISIALIS/alter/releases/download/v2.26.0/alter-cli-linux-x64.tar.gz"
      sha256 "377975cf88e075fab7261a3230c4504775b2ebb40b09f2733b625d009e788927"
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
