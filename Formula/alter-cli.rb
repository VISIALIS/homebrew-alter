class AlterCli < Formula
  desc "CLI tool for multi-chain EVM address classification"
  homepage "https://github.com/VISIALIS/alter"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/VISIALIS/alter/releases/download/v2.22.7/alter-cli-macos-arm64.tar.gz"
      sha256 "392c49e65d892c59a4450d114c145b797bf3d3f4323d8a543362eda359d4047e"
    end
    on_intel do
      url "https://github.com/VISIALIS/alter/releases/download/v2.22.7/alter-cli-macos-x64.tar.gz"
      sha256 "21653c125a09ee95088dae9ac90f4701bcd49db140ecb0859e198bf4e5a838cd"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/VISIALIS/alter/releases/download/v2.22.7/alter-cli-linux-arm64.tar.gz"
      sha256 "fd2858f75bce537791115c421bbd5afce2900c0a549dc5d807f4f84b43d646b7"
    end
    on_intel do
      url "https://github.com/VISIALIS/alter/releases/download/v2.22.7/alter-cli-linux-x64.tar.gz"
      sha256 "fa594f86c370abb00257994cb20a6db670a6756383ea8b99c5bbfb9817c20a85"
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
