class AlterCli < Formula
  desc "CLI tool for multi-chain EVM address classification"
  homepage "https://github.com/VISIALIS/alter"
  version "2.2.1"
  license "MIT"

  bottle do
    root_url "https://github.com/VISIALIS/alter/releases/download/v2.2.1"
    sha256                               arm64_tahoe:   "5e00304c884162501e6e47b0127e22b93caf2a7ae731045452b853969f3db483"
    sha256                               arm64_sequoia: "15c6023e42584300448d75cce6e617b4ed2649ab9ee964927834a015cba28690"
    sha256 cellar: :any_skip_relocation, tahoe:         "168ab72bcdb42efe247d54ab6be064d763c6d463f109fe2a20113ab8ac0cbc82"
    sha256 cellar: :any_skip_relocation, sequoia:       "2eeaa94f651a36e9d250d2b0d7625f6afd96124cd9abd6c7ecfc8e6169e8d3f1"
  end

  on_macos do
    on_arm do
      url "https://github.com/VISIALIS/alter/releases/download/v2.2.1/alter-cli-macos-arm64.tar.gz"
      sha256 "1732e9d38060b9e47c03dae899c3377db4ef3553461f1b0acf70578e5598de32"
    end
    on_intel do
      url "https://github.com/VISIALIS/alter/releases/download/v2.2.1/alter-cli-macos-x64.tar.gz"
      sha256 "481f54fda98492c98e9682d28191f750218861d7a9c0b4e370250fac73b08b13"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/VISIALIS/alter/releases/download/v2.2.1/alter-cli-linux-arm64.tar.gz"
      sha256 "b72f4aecef17f8d2c2895df4b2720810d34e4441431c24bfe177f96b39d0e9ab"
    end
    on_intel do
      url "https://github.com/VISIALIS/alter/releases/download/v2.2.1/alter-cli-linux-x64.tar.gz"
      sha256 "0a68173a1e3f05027e90d85984637c6e4d2e6f447c8353752dde701f05933f0b"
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
