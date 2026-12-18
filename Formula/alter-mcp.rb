class AlterMcp < Formula
  desc "MCP server for Claude Desktop/Code - multi-chain EVM address classification"
  homepage "https://github.com/VISIALIS/alter"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/VISIALIS/alter/releases/download/v2.22.7/alter-mcp-macos-arm64.tar.gz"
      sha256 "9852140729378a299bdec28ee4de638b66693863007030d8bed595a6ba22d6e9"
    end
    on_intel do
      url "https://github.com/VISIALIS/alter/releases/download/v2.22.7/alter-mcp-macos-x64.tar.gz"
      sha256 "d1cea30097e151367c78f7c439425251c2f479cf61faa1b841c6607a15913d5f"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/VISIALIS/alter/releases/download/v2.22.7/alter-mcp-linux-arm64.tar.gz"
      sha256 "4b958e4343c7f6f4a8f97c8d08861de6f465a27bfcb6f765f284b6693632c268"
    end
    on_intel do
      url "https://github.com/VISIALIS/alter/releases/download/v2.22.7/alter-mcp-linux-x64.tar.gz"
      sha256 "dc4937b760fefb256b5d19be766b2632bd51733231246d2dd24316922a65ed60"
    end
  end

  def install
    bin.install "alter-mcp"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/alter-mcp --version")
  end
end
