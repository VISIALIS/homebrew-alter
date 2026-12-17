class AlterCli < Formula
  desc "CLI tool for multi-chain EVM address classification"
  homepage "https://github.com/VISIALIS/alter"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/VISIALIS/alter/releases/download/v2.22.3/alter-cli-macos-arm64.tar.gz"
      sha256 "6bcba6727f0fa400eaab46b45787747d24e48ed411d9daa530a48fe0e5743ea6"
    end
    on_intel do
      url "https://github.com/VISIALIS/alter/releases/download/v2.22.3/alter-cli-macos-x64.tar.gz"
      sha256 "6fe0d9a1aaadc06474d9335833ebea4a82d7b78304ddd6e75e7bdd0ab7503166"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/VISIALIS/alter/releases/download/v2.22.3/alter-cli-linux-arm64.tar.gz"
      sha256 "dcffb73d60ba994219a17324b8cfc82d23fa3bb6341633837b6bd52d423caf42"
    end
    on_intel do
      url "https://github.com/VISIALIS/alter/releases/download/v2.22.3/alter-cli-linux-x64.tar.gz"
      sha256 "485309f4991d6335c79cd22eb4a9bbbc06837a0466099c24a5767650d02eb277"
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
