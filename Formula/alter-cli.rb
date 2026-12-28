class AlterCli < Formula
  desc "CLI tool for multi-chain EVM address classification"
  homepage "https://github.com/VISIALIS/alter"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/VISIALIS/alter/releases/download/v2.29.0/alter-cli-macos-arm64.tar.gz"
      sha256 "a38802af52aa7a9b581c7b6ad51854ce86e76f2587207e66fa84bfb6af7c6778"
    end
    on_intel do
      url "https://github.com/VISIALIS/alter/releases/download/v2.29.0/alter-cli-macos-x64.tar.gz"
      sha256 "f69f9e6134e4a0b8fd2f0cec0bb2d97a4ef98d22724c1e30e973f3075e98a9cc"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/VISIALIS/alter/releases/download/v2.29.0/alter-cli-linux-arm64.tar.gz"
      sha256 "746c1d62bf2fc511f47a0e4054637f1f851f2cf63a5d85685f4c50223d2aadfc"
    end
    on_intel do
      url "https://github.com/VISIALIS/alter/releases/download/v2.29.0/alter-cli-linux-x64.tar.gz"
      sha256 "ba9544e59bc5a3f83bf16658c48b8b3422ef75391a800fdecc3983df92de9fc0"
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
