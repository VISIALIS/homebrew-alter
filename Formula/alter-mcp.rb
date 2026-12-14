class AlterMcp < Formula
  desc "MCP server for Claude Desktop/Code - multi-chain EVM address classification"
  homepage "https://github.com/VISIALIS/alter"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/VISIALIS/alter/releases/download/v2.16.0/alter-mcp-macos-arm64.tar.gz"
      sha256 "e49e4ecf446a2a351c02869fb3f9b9a9d5f88d0bbe86f1e9a94673c2311f5f8a"
    end
    on_intel do
      url "https://github.com/VISIALIS/alter/releases/download/v2.16.0/alter-mcp-macos-x64.tar.gz"
      sha256 "3e24e849bd9a25007ecb0959be29c10050ef1da631d65ee0a46b55bc633247ca"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/VISIALIS/alter/releases/download/v2.16.0/alter-mcp-linux-arm64.tar.gz"
      sha256 "348a72c42c5f6a6b1ef279c842a9f39123db0e83d2f70876dd2881d30c60a620"
    end
    on_intel do
      url "https://github.com/VISIALIS/alter/releases/download/v2.16.0/alter-mcp-linux-x64.tar.gz"
      sha256 "227e2d59a83b805ae8db36892ca83286cca808586b135a1d132d2706ea731e92"
    end
  end

  def install
    bin.install "alter-mcp"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/alter-mcp --version")
  end
end
