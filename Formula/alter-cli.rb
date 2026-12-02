class AlterCli < Formula
  desc "CLI tool for multi-chain EVM address classification"
  homepage "https://github.com/VISIALIS/alter"
  version "2.2.0"
  license "MIT"

  bottle do
    root_url "https://github.com/VISIALIS/alter/releases/download/v2.2.0"
    sha256                               arm64_tahoe:   "f8cc6441fef204caeca7024f6582ed10baaa2d8123324dd6e0249b9d0223725c"
    sha256                               arm64_sequoia: "7b0dbb8a634fcce85222297e463351a0308a2fabcb3f60d9bdc285e653b6724d"
    sha256 cellar: :any_skip_relocation, tahoe:         "715c8fc6c89158dba091c1d9fffc98854f0a33714fae3075308ffba688811765"
    sha256 cellar: :any_skip_relocation, sequoia:       "aaa59a6b30a796b355c8bb87aeff1a8f98d5b1fa9b25864dfe5183774b6e5878"
  end

  on_macos do
    on_arm do
      url "https://github.com/VISIALIS/alter/releases/download/v2.2.0/alter-cli-macos-arm64.tar.gz"
      sha256 "192bf46808a4599a136f10a5dfaf2725327b7827a220ba121702c50c585fcd43"
    end
    on_intel do
      url "https://github.com/VISIALIS/alter/releases/download/v2.2.0/alter-cli-macos-x64.tar.gz"
      sha256 "367cb7f258e8ebe37c1cf9376daaac0a33b53a62b0dd6a43dd4aaf7f8ddf7ccf"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/VISIALIS/alter/releases/download/v2.2.0/alter-cli-linux-arm64.tar.gz"
      sha256 "22e72d949479652c3e45be73f5c6c811c3b6ef893e8af646575fd8a2af55f7dc"
    end
    on_intel do
      url "https://github.com/VISIALIS/alter/releases/download/v2.2.0/alter-cli-linux-x64.tar.gz"
      sha256 "9bb6e117b64799dba0f9b086e3629f43b8d117004b37bfced37d212de5bdbe3c"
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
