class AlterCli < Formula
  desc "CLI tool for multi-chain EVM address classification"
  homepage "https://github.com/VISIALIS/alter"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/VISIALIS/alter/releases/download/v2.22.5/alter-cli-macos-arm64.tar.gz"
      sha256 "29f9a75b2fef2635162dd993e26f7af82b6f2a4c307a8ef8141acd449719429d"
    end
    on_intel do
      url "https://github.com/VISIALIS/alter/releases/download/v2.22.5/alter-cli-macos-x64.tar.gz"
      sha256 "d82271cc87f64f638b93b5f488c818cfb864fdd40450dcb5f857c883ce93ef3a"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/VISIALIS/alter/releases/download/v2.22.5/alter-cli-linux-arm64.tar.gz"
      sha256 "b23eda673b65f554f740e22142903b61bb368c420c9e67f7f6c327242acfa4c4"
    end
    on_intel do
      url "https://github.com/VISIALIS/alter/releases/download/v2.22.5/alter-cli-linux-x64.tar.gz"
      sha256 "b54a42a6c11ef0d2e244813488ea14221ce87790d1dfbfb446504a42e8f83d44"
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
