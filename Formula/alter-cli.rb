class AlterCli < Formula
  desc "CLI tool for multi-chain EVM address classification"
  homepage "https://github.com/VISIALIS/alter"
  license "MIT"

  bottle do
    root_url "https://github.com/VISIALIS/alter/releases/download/v2.4.2"
    sha256                               arm64_tahoe:   "b1860f781c88817e68c7a67b350b3344d2448312fe069f41e70ee8f417829150"
    sha256                               arm64_sequoia: "dd3485d80dbe0ca65852c667abb322b03ee5da209afd45a3de6545c1779f1046"
    sha256 cellar: :any_skip_relocation, tahoe:         "15818f7157321312daae0c5264da62841ec9595234064c31f03b9db3906f19a1"
    sha256 cellar: :any_skip_relocation, sequoia:       "1c2293dc451488577c66c1d4d0035643f361f1e45b78fbb5a1b023030684b962"
  end

  on_macos do
    on_arm do
      url "https://github.com/VISIALIS/alter/releases/download/v2.4.2/alter-cli-macos-arm64.tar.gz"
      sha256 "0a4d2fa650e9bbd929069218058233e4b837cf3f0c0099c0028f1bf8e5a5f308"
    end
    on_intel do
      url "https://github.com/VISIALIS/alter/releases/download/v2.4.2/alter-cli-macos-x64.tar.gz"
      sha256 "135198ba4e0d85e02b06c3c5ac8fbff116199b3b4b4be230f2b608c6ed7d5cd9"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/VISIALIS/alter/releases/download/v2.4.2/alter-cli-linux-arm64.tar.gz"
      sha256 "1788f4e8d2212a9660fdcc5d1bd772c7b1c554efa6525657d2359bd899382f16"
    end
    on_intel do
      url "https://github.com/VISIALIS/alter/releases/download/v2.4.2/alter-cli-linux-x64.tar.gz"
      sha256 "b462567188b3c2b7827a3cd77982b54150b8b850aec44ae51f26651814294742"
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
